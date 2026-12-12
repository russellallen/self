/* Sun-$Revision: 30.32 $ */

/* Copyright 1992-2012 AUTHORS.
   See the LICENSE file for license information. */

/* There used to be a TARGET_OS_VERSION == MACOSX_VERSION check instead of __APPLE__.
 * However, the TARGET_OS_VERSION test only works after the header files are included,
 * but we need to have the Carbon header included before the other headers.
 * So we have to make an exception and not use the TARGET_OS_VERSION macro. -ma and dmu 4/02 */
# if defined(__APPLE__) && !defined(__aarch64__)
  // ARM64 uses Cocoa compatibility types from quartzWindow.hh instead of Carbon
  #  undef ASSEMBLER
  #  undef Alloc
  #  include <Carbon/Carbon.h>

  // remove Carbon macros to avoid name collisions
  #  undef assert
  #  undef assert_type
  #  undef assert_smi
  #  undef assert_byteVector
  #  undef assert_objVector

  #  include "asserts.hh"
  #  undef verify
  #  undef check
  #  undef XLIB
# endif

# include "_os_unix.cpp.incl"


# if TARGET_OS_VERSION != MACOSX_VERSION 

  bool OS::is_directed_allocation_supported() { return true; } // should return desiredAddress

  // MAP_FIXED replaces whatever is already mapped at the address, without
  // complaint.  The heap and zones go at fixed addresses (spaceSize.hh), so
  // if the system had put anything there the two would share the memory and
  // each would wreck the other's data (this is what happened on macOS).  So
  // before mapping, claim the range with a flag that fails if any of it is
  // taken.  The VM's own mappings are let through: every request maps align
  // bytes more than asked for, so neighbours (new and old space, a heap
  // extension) overlap, and a snapshot may be read over an existing space.
  // Where the system has no such flag, nothing is checked.
# if defined(MAP_FIXED_NOREPLACE)
  static const int claim_flags = MAP_FIXED_NOREPLACE;       // Linux 4.17+
# elif defined(MAP_EXCL)
  static const int claim_flags = MAP_FIXED | MAP_EXCL;      // FreeBSD
# else
  static const int claim_flags = 0;
# endif

  static const int max_own_ranges = 256;
  static char* own_start[max_own_ranges];
  static char* own_end  [max_own_ranges];
  static int   n_own_ranges = 0;

  // Note that the VM now has [start, end).  Neighbouring ranges are joined
  // up (successive heap expansions adjoin), so the table holds one entry per
  // separate stretch of address space.  False if the table is full.
  static bool record_own_range(char* start, char* end) {
    int at = -1;
    for (int i = 0;  i < n_own_ranges;  i++) {
      if (own_end[i] == start) { own_end[i]   = end;    at = i;  break; }
      if (own_start[i] == end) { own_start[i] = start;  at = i;  break; }
    }
    if (at < 0) {
      if (n_own_ranges == max_own_ranges) return false;
      own_start[n_own_ranges] = start;
      own_end  [n_own_ranges] = end;
      n_own_ranges++;
      return true;
    }
    // the grown entry may now meet another one (a gap was filled)
    for (int i = 0;  i < n_own_ranges;  i++) {
      if (i == at) continue;
      if      (own_end[i] == own_start[at]) own_start[at] = own_start[i];
      else if (own_start[i] == own_end[at]) own_end  [at] = own_end  [i];
      else continue;
      n_own_ranges--;
      own_start[i] = own_start[n_own_ranges];
      own_end  [i] = own_end  [n_own_ranges];
      break;
    }
    return true;
  }

  // Claim the parts of [start, end) that the VM has not already mapped;
  // false if something else is there.
  static bool claim_address_range(char* start, char* end) {
    if (claim_flags == 0) return true;
    char* cur = start;
    while (cur < end) {
      char* next = end;
      bool  mine = false;
      for (int i = 0;  i < n_own_ranges;  i++) {
        if (own_start[i] <= cur  &&  cur < own_end[i]) {
          mine = true;  next = own_end[i];  break;
        }
        if (cur < own_start[i]  &&  own_start[i] < next)
          next = own_start[i];
      }
      if (!mine) {
        char* p = (char*)mmap(cur, next - cur, PROT_NONE,
                              MAP_PRIVATE | MAP_ANONYMOUS | claim_flags, -1, 0);
        if (p != cur) {
          // a kernel that does not know the flag treats the address as a hint
          if (p != (char*)MAP_FAILED) munmap(p, next - cur);
          return false;
        }
        if (!record_own_range(cur, next)) {
          // an unrecorded range would be taken for somebody else's the
          // next time a request overlapped it, so do not keep it
          munmap(cur, next - cur);
          warning("too many separate address ranges to keep track of");
          return false;
        }
      }
      cur = next;
    }
    return true;
  }

  char* OS::allocate_heap_aligned(caddr_t desiredAddress,
                                  smi size, smi align, const char* name,
                                  bool mustAllocate) {
      if ( desiredAddress != NULL
      &&   !claim_address_range((char*)desiredAddress,
                                (char*)desiredAddress + size + align)) {
        if (mustAllocate)
          fatal3("cannot allocate %s: part of the address range %#lx to %#lx "
                 "is already in use by something else",
                 name, (unsigned long)desiredAddress,
                 (unsigned long)desiredAddress + size + align);
        desiredAddress = NULL;  // as when the mmap below fails
      }
      if ( desiredAddress != NULL
      &&   desiredAddress ==
                 mmap(desiredAddress,
                      size + align,
                      PROT_READ|PROT_WRITE|PROT_EXEC,
                      MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS,
                      -1, 0))
        return desiredAddress;

#if TARGET_OS_VERSION == NETBSD_VERSION || TARGET_OS_VERSION == FREEBSD_VERSION
      char *b = NULL;
      posix_memalign((void **)&b, align, size);
#else
      char* b = (char*)memalign(align, size);
#endif
      if (b == NULL && mustAllocate)  allocate_failed(name);
      return b;
  }


# else
  // Modern macOS supports mmap for directed allocation.
  // This ensures heap generations are contiguous, which the rSet requires.

  bool OS::is_directed_allocation_supported() { return true; }

  // The block of address space the heap and zones are mapped into.
  // MAP_FIXED replaces whatever is at the address without complaint, so
  // it is only ever used inside this block, which the kernel chose and
  // which therefore overlaps nothing (in particular not the ranges macOS
  // sets aside for malloc; see spaceSize.hh).
  static char* reserved_low=  NULL;
  static char* reserved_high= NULL;

  char* OS::reserve_address_range(size_t size, size_t align, size_t slackBelow) {
    size_t total= slackBelow + size + align;
    char* p= (char*)mmap(NULL, total, PROT_NONE, MAP_PRIVATE|MAP_ANON, -1, 0);
    if (p == MAP_FAILED)
      fatal1("could not reserve %ld bytes of address space for the heap and zones",
             (long)total);
    reserved_low=  p;
    reserved_high= p + total;
    char* base= p + slackBelow;
    base= (char*)(((size_t)base + align - 1) / align * align);
    return base;
  }

  char* OS::allocate_heap_aligned(caddr_t desiredAddress,
                                  smi size, smi align, const char* name,
                                  bool mustAllocate) {
    if ( desiredAddress != NULL) {
      // Use MAP_FIXED to guarantee allocation at the desired address
      // (the kernel ignores mmap hints up here, and the heap has to be
      // contiguous).  Refuse anything outside the block we reserved:
      // there MAP_FIXED could land on top of somebody else's memory.
      if (reserved_low != NULL
      &&  (  (char*)desiredAddress        <  reserved_low
          || (char*)desiredAddress + size >  reserved_high)) {
        if (mustAllocate) allocate_failed(name);
        return NULL;
      }
      char* p = (char*)mmap(desiredAddress,
                            size,
                            PROT_READ|PROT_WRITE,
                            MAP_PRIVATE|MAP_ANON|MAP_FIXED,
                            -1, 0);
      if (p == desiredAddress)
        return desiredAddress;
      // MAP_FIXED failed — non-contiguous addresses will be rejected
      // by the caller anyway, so don't fall through to posix_memalign.
      if (mustAllocate) allocate_failed(name);
      return NULL;
    }

    // No desired address — system-chosen aligned allocation
    char *b = NULL;
    posix_memalign((void **)&b, align, size);
    if (b == NULL && mustAllocate)  allocate_failed(name);
    return b;
  }



# endif

  
# ifdef EXPERIMENT_WITH_APPLE_EVENTS
  
  static OSErr handle_open_app_event(const AppleEvent *theAppleEvent, AppleEvent *reply, long /*handlerRefcon*/) {
    lprintf("handle_open_app_event\n");
    long int n = -1;
    if (AECountItems(theAppleEvent, &n) != noErr) {warning("AECountItems failed"); return noErr;}
    lprintf("n = %d\n", n);
    return noErr;
  }
  static OSErr handle_open_document_event(const AppleEvent *theAppleEvent, AppleEvent *reply, long /*handlerRefcon*/) {
    lprintf("handle_open_document_event\n");
    long int n = -1;
    if (AECountItems(theAppleEvent, &n) != noErr) {warning("AECountItems failed"); return noErr;}
    lprintf("n = %d\n", n);
    AEDesc theAEDesc;
    OSErr e = AEGetParamDesc ( theAppleEvent, keyDirectObject, typeFSRef, &theAEDesc);
    if (e != noErr) {warning("AEGetParemDesc"); return noErr;}
    
    AppleEvent newAppleEvent;
    // e = AECreateAppleEvent(kCoreEventClass, kAEOpenApplication, 
    e =  AESendMessage (&newAppleEvent, NULL, kAENoReply, 0);
    if (e != noErr) {warning1("AESend %d", e); return noErr;}

    return noErr;
  }

  void handle_dropped_snapshot() {
    lprintf("handle_dropped_snapshot\n");
    OSErr e;
    e = AEInstallEventHandler ( kCoreEventClass,  kAEOpenApplication, handle_open_app_event, 0, false );
    if (e != noErr) {
      warning1("could not install event handler: %d", (int)e);
      return;
    }
    e = AEInstallEventHandler ( kCoreEventClass,  kAEOpenDocuments, handle_open_document_event, 0, false );
    if (e != noErr) {
      warning1("could not install event handler: %d", (int)e);
      return;
    }
    EventRecord evt;
    do {
      WaitNextEvent( highLevelEventMask, &evt, 0, NULL ); // was 1 instead of zero but buttons sluggish
        if ( evt.what == kHighLevelEvent ) {
          OSErr r = AEProcessAppleEvent(&evt);
          if (r != noErr)
            warning1("ignoring failed Apple event:, %d", (int)r);
        }
    } while ( evt.what != nullEvent ); 
  }  
  
  # endif // EXPERIMENT_WITH_APPLE_EVENTS


char* OS::get_user_directory(const char* user) {
  struct passwd* p = getpwnam(user);
  return  p == NULL  ?  NULL  :  p->pw_dir;
}


bool OS::is_fifo(mode_t m) {  return S_ISFIFO(m); }

time_t OS::combine_time(smi day, smi msec) {
  return  day * seconds_per_day + msec / 1000;
}


void OS::init() {

  SignalInterface::initialize(false);           // everything except ^C

# if  TARGET_OS_VERSION == SOLARIS_VERSION 

  real_mem_size=
    get_page_size() * (sysconf(_SC_PHYS_PAGES) - sysconf(_SC_AVPHYS_PAGES));

# elif  TARGET_OS_VERSION == SUNOS_VERSION
  // can't get this from SunOS without being super user, so do the
  // next best thing (which is pretty disgusting)
  {
    void (*old_h)(int, void*)= signal(SIGCHLD, SIG_IGN);
    bool ok= false;
    // assume 32Mb machine - 12Mb for Unix and X
    real_mem_size= 20 * 1024 * 1024; 
    FILE *p= popen("/etc/dmesg | /usr/bin/grep '^mem = '", "r");
    if (p) {
      if (fscanf(p, "mem = %dK", &real_mem_size) == 1) {
        real_mem_size *= 1024;  ok= true;
      }
      pclose(p);
    }
    if (!ok) {
      p= popen("/usr/bin/sed -n '/.*mem = \\([0-9]*\\)K.*/s//\\1/p' /var/adm/messages*", "r");
      if (p) {
        if (fscanf(p, "%d", &real_mem_size) == 1) {
          real_mem_size *= 1024;  ok= true;
        }
        pclose(p);
      }
    }
    signal(SIGCHLD, old_h);
  }
# elif  TARGET_OS_VERSION ==  MACOSX_VERSION \
    ||  TARGET_OS_VERSION ==  NETBSD_VERSION \
    ||  TARGET_OS_VERSION == FREEBSD_VERSION

  int mib[2], mem_size;
  size_t len;

  mib[0] = CTL_HW;
  mib[1] = HW_USERMEM;
  len = sizeof(mem_size);
  sysctl(mib, 2, &mem_size, &len, NULL, 0);
  real_mem_size = mem_size;
# elif TARGET_OS_VERSION == LINUX_VERSION
  real_mem_size = 0x40000000; // punt for now
# else
  # error which?
# endif

# if TARGET_OS_VERSION == SUNOS_VERSION
  { // don't run SunOS 4 VM under Solaris!
    struct utsname name;
    uname(&name);
    if (name.release[0] == '5') {
      lprintf("This version of the Self virtual machine is for SunOS 4\n"
             "and cannot be used under SunOS 5 (aka Solaris 2).  Sorry!\n\n");
      exit(1);
    }
  }
#endif
}


void OS::terminate(int code) {
   prepare_to_exit_self();
   ::exit(code);
}


void OS::handle_suspend_and_resume(bool stopping) {
  static int  stdinFlags = 0;
  if (stopping) {
    stdinFlags = fcntl(0, F_GETFL, 0);
    if (stdinFlags == -1)                        perror("fcntl");
    if (fcntl(0, F_SETFL, 0) == -1)          perror("fcntl");
  } else {
    if (fcntl(0, F_SETFL, stdinFlags) == -1) perror("fcntl");
  }
}


void OS::Mmap(void *start, void *fin, FILE *file)
{
  long int len= (char*)fin - (char*)start;
  if (len == 0) return;
# if defined(__aarch64__)
  // On ARM64, the OS page size may be 16KB (macOS) or 4K/16K/64K (Linux)
  // but snapshot data may be 8KB-aligned.  mmap(MAP_FIXED) from a file
  // requires the file offset to be a multiple of the OS page size, so
  // just use fread instead.
  if (fread(start, 1, len, file) != (size_t)len) {
    perror("cannot read from file");
    fatal("read error");
  }
# else
  if (mmap((char*)start,
           len,
           PROT_READ|PROT_WRITE,
           MAP_PRIVATE|MAP_FIXED,
           fileno(file),
           ftell(file)) != start) {
    // mmap with MAP_FIXED failed; fall back to fread
    if (fread(start, 1, len, file) != (size_t)len) {
      perror("cannot read from file");
      fatal("read error");
    }
  } else {
    if (fseek(file, len, SEEK_CUR) < 0) {
      perror("cannot read from file");
      fatal("seek error");
    }
  }
# endif
}

void OS::do_not_buffer(FILE* stream) { ::setbuf(stream, NULL); }


# if TARGET_OS_VERSION == SUNOS_VERSION
extern "C" {
  int munmap(caddr_t addr, int len);
}
# endif

char* OS::map_or_read_source_file(FILE* source_file, int32 length) {
  return (char*) mmap(0, length, PROT_READ, MAP_PRIVATE, fileno(source_file), 0);
}


void OS::unmap_source_file(caddr_t first, int length) {
  munmap(first, length);
}


bool OS::is_non_unix_path(const char* s) {
  Unused((char*)s);
  return false;
}


# if TARGET_OS_VERSION != MACOSX_VERSION

bool OS::setup_snapshot_to_run(const char* fileName) {
  // make executable
  struct stat stb;
  if (stat(fileName, &stb)) return false;
  mode_t old_perms= stb.st_mode;
  mode_t mask= umask(0);
  (void)umask(mask);
  if (chmod(fileName,
       old_perms | (~mask & (S_IXUSR | S_IXGRP | S_IXOTH))))
    return false;
  return true;
}

# else




#if defined(__aarch64__)
// Carbon File Manager (FSRef, FSCatalogInfo) is not available on ARM64.
// Type/creator codes are obsolete on modern macOS, so this is a no-op.
bool OS::setup_snapshot_to_run(const char* /* fileName */) {
  return true;
}
#else
/* The following two functions were written by Kristen McIntyre,
 changed by Tobias Pape because of deprecation warnings. */
static bool path_to_fsref(const char *path, FSRef *fref)
{
    if (FSPathMakeRef((UInt8*) path, fref, NULL) == noErr)
        return true;
    return false;
}

static bool set_type_creator(const char *path, const char *type, const char *creator)
{
  FileInfo* finfo;
  FSRef fsr;
  FSCatalogInfo cinfo;

  if (path_to_fsref(path, &fsr) == false) {
    return false;
  }
  if (FSGetCatalogInfo(&fsr, kFSCatInfoFinderInfo | kFSCatInfoFinderInfo, &cinfo, NULL, NULL, NULL) != noErr) {
    return false;
  }

  finfo = (FileInfo*) &cinfo.finderInfo;

  finfo->fileType = 0;
  if (type != NULL) {
    for (int i = 0; i < 4; i++) {
        finfo->fileType |= ((unsigned char)type[i]) << ((3 - i) * 8);
    }
  }

  finfo->fileCreator = 0;
  if (creator != NULL) {
    for (int i = 0; i < 4; i++) {
       finfo->fileCreator |= (unsigned char)creator[i] << ((3 - i) * 8);
    }
  }

  return FSSetCatalogInfo(&fsr, kFSCatInfoFinderInfo, &cinfo) == noErr;
}

bool OS::setup_snapshot_to_run(const char* fileName) {
  return set_type_creator(fileName, "Snap", "Self");
}
#endif

# endif


void OS::set_log_buf(FILE* f, char* buf, int bs) {    
# if  TARGET_OS_VERSION == SOLARIS_VERSION \
  ||  TARGET_OS_VERSION ==  MACOSX_VERSION \
  ||  TARGET_OS_VERSION ==  NETBSD_VERSION \
  ||  TARGET_OS_VERSION == FREEBSD_VERSION \
  ||  TARGET_OS_VERSION ==   LINUX_VERSION
  setvbuf(f, buf, _IOFBF, bs);
  
# elif  TARGET_OS_VERSION == SUNOS_VERSION
  extern "C" void setbuffer(FILE *stream, char *buf, int size);
  setbuffer(f, buf, bs);

# else
  error NO OS VERSION
# endif
}


const char* OS::log_file_name() {
  static char fname[100];
  sprintf(fname, "/tmp/Self.vmlog.%ld", long(getpid()));
  assert(strlen(fname) < sizeof(fname), "");
  return fname;
}

void OS::set_args(int& , char**& ) {}


# if  TARGET_OS_VERSION == SOLARIS_VERSION

extern "C" int swapctl(int cmd, void *arg);


bool OS::get_swap_space_info(int &totalK, int &freeK) {
  struct anoninfo ai;

  // documentation for this syscall is a little, ermm, sparse..
  if (swapctl(SC_AINFO, &ai) == -1) return false;

  // allocated = anon memory not free
  // reserved = anon memory reserved but not allocated
  // available = anon memory not reserved
  int allocated= ai.ani_max - ai.ani_free;
  int reserved= ai.ani_resv - allocated;
  int available= ai.ani_max - ai.ani_resv;

  int pageSize= get_page_size();
  if (pageSize >= K) {
    totalK= (allocated + reserved) * (pageSize / K);
    freeK= available * (pageSize / K);
  } else {
    totalK= (allocated + reserved) / (K / pageSize);
    freeK= available / (K / pageSize);
  }
  return true;
}

# elif  TARGET_OS_VERSION == NETBSD_VERSION

bool OS::get_swap_space_info(int &totalK, int &freeK) {
  /* XXX: uwe: TODO: use swapctl(2) */
  return false;
}

# elif  TARGET_OS_VERSION ==  SUNOS_VERSION \
    ||  TARGET_OS_VERSION == MACOSX_VERSION \
    ||  TARGET_OS_VERSION == FREEBSD_VERSION \
    ||  TARGET_OS_VERSION ==  LINUX_VERSION

bool OS::get_swap_space_info(int &, int &) {
  return false;
}

# endif


void OS::core_dump() {
  SignalBlocker sb; // ensure nothing is lost on OS X -- dmu 2/03
  IntervalTimer::disable_all(true); // a shotgun attempt to remedy MacOSX coredump/crash bug -- dmu 5/03
  lprintf("\nForcing core dump (and disabling IntervalTimer)...\n");
  SignalInterface::install_signal(SIGABRT, Signal_Handler_t(SIG_DFL));
  abort(); // will signal SIGABRT
}


void OS::enable_core_dumps() {
  // lprintf("\nSetting core limit to maximum value...\n");
  struct rlimit corelim;
  if (getrlimit(RLIMIT_CORE, &corelim) == -1)
    perror("getting core limit");
  corelim.rlim_cur = corelim.rlim_max;
  if (setrlimit(RLIMIT_CORE, &corelim) == -1)
    perror("setting core limit");
}


void OS::discard_pages(char *start, char *end) {
  # if TARGET_OS_VERSION == MACOSX_VERSION \
    || TARGET_OS_VERSION == LINUX_VERSION
    return; // mmap of /dev/zero just fails on OSX -- dmu 6/04
        // and just punt for now in Linux - dmu 12/07
  # endif

  if (end - start < 2 * dont_bother) return;

  char *ps= real_page_end  (start);
  char *pe= real_page_start(end  );
  if (mmap(ps, pe - ps,
           PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS,
           -1, 0) != ps)
    warning("MAP_ANON mmap failed");
}


int OS::get_page_size() {
# if  TARGET_OS_VERSION == SOLARIS_VERSION
    static int p= sysconf(_SC_PAGESIZE);
    return p;
# else
    return getpagesize();
# endif 
}


int OS::min_core(caddr_t addr, size_t len, char *vec) {
  # if TARGET_OS_VERSION == LINUX_VERSION
    return  mincore(addr, len, (unsigned char*)vec);
  # else
    return  mincore(addr, len, vec);
  # endif
}


# if TARGET_OS_VERSION == SOLARIS_VERSION // decl wont come it!
  extern "C" {int madvise(caddr_t, size_t, int);}
# endif

#if  TARGET_OS_VERSION == SOLARIS_VERSION \
 ||  TARGET_OS_VERSION ==  MACOSX_VERSION \
 ||  TARGET_OS_VERSION ==  NETBSD_VERSION \
 ||  TARGET_OS_VERSION == FREEBSD_VERSION
  void OS::setPageAdvisory(char *start, char *end, int code) {
    if (end - start < OS::dont_bother) return;
    char *ps= real_page_start(start);
    char *pe= real_page_end  (end  );
    if (madvise(ps, pe - ps, code) != 0) {
      // Solaris 2.4 returns -1 for no apparent reason sometimes
      // warning("madvise() returned unexpected value");
    }
  }


  void OS::random_access(char *start, char *end) {
    setPageAdvisory(start, end, MADV_RANDOM); 
  }

  void OS::sequential_access(char *start, char *end) {
    setPageAdvisory(start, end, MADV_SEQUENTIAL); 
  }
   
  void OS::normal_access(char *start, char *end) {
    setPageAdvisory(start, end, MADV_NORMAL); 
  }

  void OS::will_need_pages(char *start, char *end) {
    setPageAdvisory(start, end, MADV_WILLNEED); 
  }

  void OS::dont_need_pages(char *start, char *end) {
    setPageAdvisory(start + get_page_size(),
                    end - get_page_size(),
                    MADV_DONTNEED); }

  void OS::set_bytes(char* start, char* end, int filler) {
    OS::  will_need_pages(start, end);
    OS::sequential_access(start, end);
    memset(start, filler, end-start);
    OS::random_access(start, end);
  }


  void  OS::set_access_before_writing_space(void* /* objs_bottom*/, void* /* objs_top*/, 
                                            void* /*bytes_bottom*/, void* /*bytes_top*/) {
    // disabled until I figure out why it pages everything out
    // OS::sequential_access((char*)objs_bottom, (char*)objs_top);
    // OS::sequential_access((char*)bytes_bottom, (char*)bytes_top);
  }

  void  OS::reset_access_after_writing_space(void* /* objs_bottom*/, void* /* objs_top*/, 
                                             void* /*bytes_bottom*/, void* /*bytes_top*/) {
    //  OS::normal_access((char*) objs_bottom,  (char*) objs_top);
    //  OS::normal_access((char*)bytes_bottom,  (char*)bytes_top);
  }

  void OS::set_sequential_access_before_writing_snapshot() {}
  void OS::set_normal_access_after_writing_snapshot() {}


# elif  TARGET_OS_VERSION == SUNOS_VERSION

  void OS::    random_access(char*, char*) { vadvise(VA_ANOM); }
  void OS::sequential_access(char*, char*) { vadvise(VA_SEQL); }
  void OS::    normal_access(char*, char*) { vadvise(VA_NORM); }
  void OS::  will_need_pages(char*, char*) {}
  void OS::  dont_need_pages(char*, char*) {}
    

  void OS::set_bytes(char* start, char* end, int filler) {
    OS::sequential_access(start, end);
    memset(start, filler, end-start);
    OS::normal_access(start, end);
  }
    
  void  OS::set_access_before_writing_space( void*, void*, void*, void*) {}
  void  OS::reset_access_after_writing_space(void*, void*, void*, void*) {}


  void OS::set_sequential_access_before_writing_snapshot() {
    sequential_access((char*)0, (char*)~0);
  }
  
  void OS::set_normal_access_after_writing_snapshot() {
    normal_access((char*)0, (char*)~0);
  }

# elif  TARGET_OS_VERSION == LINUX_VERSION
  void OS::setPageAdvisory(char *start, char *end, int code) {
    if (end - start < OS::dont_bother) return;
    char *ps= real_page_start(start);
    char *pe= real_page_end  (end  );
    if (madvise(ps, pe - ps, code) != 0) {
      // Solaris 2.4 returns -1 for no apparent reason sometimes
      // warning("madvise() returned unexpected value");
    }
  }

  void OS::random_access(char *start, char *end) {
    setPageAdvisory(start, end, MADV_RANDOM);
  }

  void OS::sequential_access(char *start, char *end) {
    setPageAdvisory(start, end, MADV_SEQUENTIAL);
  }

  void OS::normal_access(char *start, char *end) {
    setPageAdvisory(start, end, MADV_NORMAL);
  }

  void OS::will_need_pages(char *start, char *end) {
    setPageAdvisory(start, end, MADV_WILLNEED);
  }

  void OS::dont_need_pages(char *start, char *end) {
    setPageAdvisory(start + get_page_size(),
                    end - get_page_size(),
                    MADV_DONTNEED); }

  void OS::set_bytes(char* start, char* end, int filler) {
    OS::  will_need_pages(start, end);
    OS::sequential_access(start, end);
    memset(start, filler, end-start);
    OS::random_access(start, end);
  }


  void  OS::set_access_before_writing_space(void* /* objs_bottom*/, void* /* objs_top*/,
                                            void* /*bytes_bottom*/, void* /*bytes_top*/) {
    // disabled until I figure out why it pages everything out
    // OS::sequential_access((char*)objs_bottom, (char*)objs_top);
    // OS::sequential_access((char*)bytes_bottom, (char*)bytes_top);
  }

  void  OS::reset_access_after_writing_space(void* /* objs_bottom*/, void* /* objs_top*/,
                                             void* /*bytes_bottom*/, void* /*bytes_top*/) {
    //  OS::normal_access((char*) objs_bottom,  (char*) objs_top);
    //  OS::normal_access((char*)bytes_bottom,  (char*)bytes_top);
  }

  void OS::set_sequential_access_before_writing_snapshot() {}
  void OS::set_normal_access_after_writing_snapshot() {}
# else
  # error which?
#endif


void OS::real_time(smi buf[]) {
  struct timeval t;
  gettimeofday(&t, 0); // changed for OS X, maybe should use unix headers after all?
  buf[0] = t.tv_sec / seconds_per_day;                               //days
  buf[1] = (t.tv_sec % seconds_per_day) * 1000 + (t.tv_usec / 1000); //msecs    
}


// Returns a string containing the current time in same format
// as the Self level time printString.
char* OS::current_time_string() {
  char*  buffer  = NEW_RESOURCE_ARRAY(char, 100);
  
  struct timeval t;
  gettimeofday(&t, 0);
# if TARGET_OS_VERSION == MACOSX_VERSION
  time_t sec = t.tv_sec;
  strftime(buffer, 100, "%A, %d %B %Y, %T", localtime(&sec));
# else
  strftime(buffer, 100, "%A, %d %B %Y, %T", localtime(&t.tv_sec));
# endif

  return buffer;
}


char* OS::strdup(const char* s) { return ::strdup(s); }


// Convert the (local) time specified in the objVector to days and ms
// Return boolean: true => success, false => failure.
bool OS::time_to_day_and_ms(objVectorOop timeVector, smi* msAndDays) {
  struct tm tod;
  tod.tm_year  = ((smiOop) timeVector->obj_at(0))->value() - 1900;
  tod.tm_mon   = ((smiOop) timeVector->obj_at(1))->value() - 1;
  tod.tm_mday  = ((smiOop) timeVector->obj_at(2))->value();
  tod.tm_wday  = ((smiOop) timeVector->obj_at(3))->value();
  tod.tm_hour  = ((smiOop) timeVector->obj_at(4))->value();
  tod.tm_min   = ((smiOop) timeVector->obj_at(5))->value();
  tod.tm_sec   = ((smiOop) timeVector->obj_at(6))->value();
  tod.tm_isdst = ((smiOop) timeVector->obj_at(7))->value();  // often -1.
  
  time_t t = mktime(&tod);
  if (t == -1) return false;
  msAndDays[0] = t / seconds_per_day;          //days
  msAndDays[1] = (t % seconds_per_day) * 1000; //msecs
  return true;
}


# if  TARGET_OS_VERSION == SUNOS_VERSION
  extern "C" {
    int gethostname(char *n, int len);
  }
# endif


char* OS::get_host_name() {
  char* b = NEW_RESOURCE_ARRAY( char, 255); // mac needs 255
  gethostname(b, 255);
  return b;
}


const char* OS::get_user_name() {
  static struct passwd* p = getpwuid (getuid());
  const char *username= p ? p->pw_name : "the user with no name";
  return username;
};


void OS::convert_unix_filename(const char* src, char* dst) {
  if (strlen(src) >= MAXPATHLEN)
    fatal("path too long");
  strcpy( dst, src);
}


FILE*  OS::start_compressing_snapshot(const char* compression_f, const char* fullFileName, SignalBlocker*& sb) {
  char *cmd= new char[strlen(compression_f) + 4 +
                      strlen(fullFileName)  + 1];
  strcpy(cmd, compression_f);
  strcat(cmd, " >> ");
  strcat(cmd, fullFileName);
  sb= new SignalBlocker;
  FILE* snapFile= popen(cmd, "w");
  delete [] cmd;
  return snapFile;
}


int OS::end_compressing_snapshot(FILE* f) { return pclose(f); }


// Force everything written to fd onto the storage device itself.
// On macOS fsync only hands the data to the drive, which may keep it in a
// volatile cache; F_FULLFSYNC makes the drive flush too.  Elsewhere fsync
// already means that.  F_FULLFSYNC is tested for by name rather than by
// target so that any other system providing it gets it as well, and since
// not every filesystem implements it, fsync is the fallback.
static bool sync_to_device(int fd) {
  int r;
# ifdef F_FULLFSYNC
  do r = fcntl(fd, F_FULLFSYNC); while (r == -1 && errno == EINTR);
  if (r != -1) return true;
# endif
  do r = fsync(fd); while (r == -1 && errno == EINTR);
  if (r == 0) return true;
  // Things that cannot be synced at all (a pipe, a device, some network
  // mounts) say so with one of these; that is not a failed snapshot.
  if (errno == EINVAL) return true;
# ifdef ENOTSUP
  if (errno == ENOTSUP) return true;
# endif
# ifdef EOPNOTSUPP
  if (errno == EOPNOTSUPP) return true;
# endif
  return false;
}


// Make a just-written snapshot durable: once this returns true the snapshot
// survives a power failure or system crash.
// Pass the still-open stream if the VM wrote the file itself.  Pass NULL if
// a compression filter wrote it (and has exited); the file is then reopened
// by name, since syncing through any descriptor flushes the whole file.
// Returns false with errno set if the snapshot could not be flushed.
bool OS::sync_snapshot(FILE* snapFile, const char* fullFileName) {
  if (snapFile != NULL) {
    if (fflush(snapFile) != 0  ||  !sync_to_device(fileno(snapFile)))
      return false;
  } else {
    // write-only: some systems refuse to fsync a read-only descriptor
    int fd= open(fullFileName, O_WRONLY);
    if (fd < 0) return false;
    bool ok= sync_to_device(fd);
    int e= errno;
    close(fd);
    errno= e;
    if (!ok) return false;
  }

  // Also flush the directory, so that the snapshot's name (and the rename
  // of the previous snapshot to its backup) is on disk too.  Best effort:
  // the directory may be unreadable, and some systems cannot sync one.
  size_t len= strlen(fullFileName);
  char* dir= new char[len + 2];
  strcpy(dir, fullFileName);
  char* slash= strrchr(dir, '/');
  if      (slash == NULL)  strcpy(dir, ".");
  else if (slash == dir)   dir[1]= '\0';
  else                     *slash= '\0';
  int dfd= open(dir, O_RDONLY);
  delete [] dir;
  if (dfd >= 0) {
    (void) sync_to_device(dfd);
    close(dfd);
  }
  return true;
}


static pid_t child;

# if TARGET_OS_VERSION == SUNOS_VERSION
extern "C" {
  int seteuid(uid_t euid);
  int setegid(gid_t egid);
}
# endif

// Spawn off a decompression program reading from snap at the current offset
// and return a stream reading from the decompression program.
FILE* OS::start_decompressing_snapshot(FILE *snap, const char* decompression_filter)
{
  // The trick here is get the decompression program started in the
  // right place in the file...were it not for this, we could just
  // use popen(). 

  int p[2];
  if (pipe(p))
    fatal("Couldn't open pipe to do snapshot decompression");
  
  pid_t pid= FORK();
  if (pid == (pid_t)-1)
    fatal("Couldn't fork process to do snapshot decompression");

  if (pid == 0) { // this is the child
    long offset= ftell(snap);
    int fd= fileno(snap);
    if (lseek(fd, (off_t)offset, SEEK_SET) != (off_t)offset)
      fatal("lseek failed!");
    if (   dup2(fd, 0) < 0
        || dup2(p[1], 1) < 0)
      fatal("dup2 failed!");
    seteuid(getuid()); // just in case someone makes Self setuid...
    setegid(getgid());
    execlp(decompression_filter, decompression_filter, (char*)0);
    fatal("exec failed!");
  }
  child= pid;
  // this is the parent
  return fdopen(p[0], "r");
}


void OS::end_decompressing_snapshot() {
  int status;
  if (    wait(&status) != child
      ||  !WIFEXITED(status)
      ||  WEXITSTATUS(status))
    fatal("Decompression of snapshot failed");
}


void OS::snapshot_failed(FILE* snapFile, bool compressed_snapshot, SignalBlocker* sb) {
  if (errno == EINTR)
    lprintf("fwrite has failed. If you are writing to a Sun OS 4.1.1 machine\n"
            "the problem is most likely a known kernel bug. You can get\n"
            "a patch to fix the write problem from Sun (bug ID 1052649).\n"
            "Or, try using adb to clear ufs_WRITES in the kernel.\n");

  if (compressed_snapshot) {
    pclose(snapFile); delete sb;
  } else
    fclose(snapFile);
}

const char* OS::get_manufacturer_name() { return "sun"; }

void OS::print_memory() {
  Indent++;
  # if TARGET_OS_VERSION == MACOSX_VERSION
    warning("OS::print_memory unimp for OSX");
  # else
    printIndent();
    lprintf("Text: 0x%lx (%ld) bytes\n", (long)&etext, (long)&etext);
    printIndent();
    lprintf("Data: 0x%lx (%ld) bytes\n\n",
           (long)&end - (long)&etext,  (long)&end - (long)&etext);
  # endif
  Indent--;
}

const char* OS::mode_for_binary(const char* m)  { return m; }


# if TARGET_OS_VERSION == SUNOS_VERSION
  extern "C" {
    int getopt(int argc, char *const *argv, const char *optstring);
    extern char *optarg;
    extern int opterr, optind;
  }
# endif


# if    COMPILER != GCC_COMPILER  &&  TARGET_OS_VERSION == SUNOS_VERSION
  typedef const char* const*  argv_t;
# elif  COMPILER == GCC_COMPILER  ||  TARGET_OS_VERSION == SUNOS_VERSION
  typedef       char* const*  argv_t;
# endif

  
int     OS::getopt(int argc,  char* const* argv,  const char* optstring) {
  ::optarg = optarg;
  ::optopt = optopt;
  ::opterr = opterr;
  ::optind = optind;
  
  int r = ::getopt(argc, (argv_t)argv, optstring);
  
  optarg = ::optarg;
  optopt = ::optopt;
  opterr = ::opterr;
  optind = ::optind;
  
  return r;
}


void OS::check_events() { 
  # if defined(QUARTZ_LIB)
    QuartzWindow::check_carbon_events();
  # endif
} 


# if  TARGET_OS_VERSION == SOLARIS_VERSION \
  ||  TARGET_OS_VERSION ==  MACOSX_VERSION \
  ||  TARGET_OS_VERSION ==  NETBSD_VERSION \
  ||  TARGET_OS_VERSION == FREEBSD_VERSION \
  ||  TARGET_OS_VERSION ==  LINUX_VERSION
extern "C" {
  int malloc_verify() { return 1; }
}
# endif


# if TARGET_OS_VERSION == MACOSX_VERSION && defined(__aarch64__)

static bool zone_is_map_jit = false;
static int  jit_write_depth = 0;

// counted so JITWriteScopes nest; thread default is EXECUTE.  The depth
// is tracked even before the JIT mapping exists, so a scope already open
// when allocate_jit_area runs takes effect immediately.
void OS::set_jit_writable(bool writable) {
  if (writable) {
    if (jit_write_depth++ == 0 && zone_is_map_jit)
      pthread_jit_write_protect_np(0);
  } else {
    assert(jit_write_depth > 0, "unbalanced jit write scope");
    if (--jit_write_depth == 0 && zone_is_map_jit)
      pthread_jit_write_protect_np(1);
  }
}

// Apple Silicon W^X: MAP_JIT regions execute, but the kernel refuses
// MAP_FIXED for them and ignores address hints, so the code zone lives
// at a kernel-chosen address (zone code only ever uses its `bottom`
// pointer, never the NMethodStart constant, so this is fine).  The
// per-thread toggle in set_jit_writable selects write vs execute.
char* OS::allocate_jit_area(smi &size, const char* name) {
  smi align = idealized_page_size;
  if (get_page_size() > align) align = get_page_size();
  size = roundTo(size, align);
  char* p = (char*)mmap(NULL, size,
                        PROT_READ|PROT_WRITE|PROT_EXEC,
                        MAP_PRIVATE|MAP_ANON|MAP_JIT,
                        -1, 0);
  if (p == MAP_FAILED) {
    allocate_failed(name);
    return NULL;
  }
  zone_is_map_jit = true;
  // honor any JITWriteScope already open (e.g. the zone constructor's)
  pthread_jit_write_protect_np(jit_write_depth > 0 ? 0 : 1);
  return p;
}

int OS::make_memory_executable(void* addr, size_t len) {
  if (zone_is_map_jit) return 0;   // already executable via MAP_JIT
  Unused(addr); Unused(len);
  warning("zone is writable but NOT executable (no MAP_JIT region)");
  return 0;
}

# else

char* OS::allocate_jit_area(smi &size, const char* name) {
  // non-Apple platforms allow RWX; use the normal fixed-address path
  return allocate_idealized_page_aligned(size, name, NMethodStart);
}

int OS::make_memory_executable(void* addr, size_t len) {
  return mprotect(addr, len, PROT_READ|PROT_WRITE|PROT_EXEC);
}

# endif
