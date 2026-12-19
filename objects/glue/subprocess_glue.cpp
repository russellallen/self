/* $Revision: 30.1 $ */

/* Copyright 1992-2026 AUTHORS.
   See the legal/LICENSE file for license information and legal/AUTHORS for authors. */

// Starting and following other programs.
//
// A program is started with fork and exec in one primitive. Self never
// runs in the child: with other threads in the VM only the forking
// thread exists there, and a lock that another thread held, such as the
// allocator's, would stay locked for ever. So everything is prepared
// before the fork, and between the fork and the exec the child calls
// only functions which are safe in a signal handler.

# include "_glueDefs.cpp.incl"
# include "subprocess.primMaker.hh"

# include <sys/types.h>
# include <sys/param.h>
# include <sys/ioctl.h>
# include <sys/resource.h>
# include <sys/stat.h>
# include <sys/wait.h>
# include <errno.h>
# include <fcntl.h>
# include <signal.h>
# include <stdlib.h>
# include <string.h>
# include <termios.h>
# include <unistd.h>

#ifdef DYNAMIC
VERIFYCHECKSUM
#endif

// also declared in unixPrims.hh
// (but unixPrims.hh cannot be included here without including other files)
extern const char *UnixFile_seal;

// also declared in unixPrims.hh: adds a descriptor to those the
// scheduler's select looks at
extern "C" void register_file_descriptor(int fd);

extern char** environ;


static void close_on_exec(int fd) {
  int flags = fcntl(fd, F_GETFD);
  if (flags != -1)  fcntl(fd, F_SETFD, flags | FD_CLOEXEC);
}


// Answers the master. The slave is opened by name in the child, so that
// it becomes the child's controlling terminal.

int openpty_wrap(char* name_buf, int name_len) {
  int master = posix_openpt(O_RDWR | O_NOCTTY);
  if (master == -1)  return -1;
  const char* name = NULL;
  if (grantpt(master) == -1  ||  unlockpt(master) == -1
  ||  (name = ptsname(master)) == NULL) {
    int e = errno;  close(master);  errno = e;
    return -1;
  }
  if ((int)strlen(name) >= name_len) {
    close(master);  errno = ENAMETOOLONG;
    return -1;
  }
  strcpy(name_buf, name);
  close_on_exec(master);
  register_file_descriptor(master);   // so that select will check it
  return master;
}


int pipe_wrap(char* buf, int buf_len) {
  int fds[2];
  if (buf_len < (int)sizeof(fds)) { errno = EINVAL;  return -1; }
  if (pipe(fds) == -1)  return -1;
  close_on_exec(fds[0]);
  close_on_exec(fds[1]);
  register_file_descriptor(fds[0]);
  register_file_descriptor(fds[1]);
  memcpy(buf, fds, sizeof(fds));
  return 0;
}


int set_winsize_wrap(int fd, int rows, int cols) {
  struct winsize w;
  memset(&w, 0, sizeof(w));
  w.ws_row = (unsigned short)rows;
  w.ws_col = (unsigned short)cols;
  return ioctl(fd, TIOCSWINSZ, &w);
}


int kill_wrap(int pid, int sig) {
  // 0 and negative ids mean whole groups of processes, the VM's own
  // among them
  if (pid <= 0) { errno = EINVAL;  return -1; }
  return kill((pid_t)pid, sig);
}


int reap_wrap(int pid, int block) {
  if (pid <= 0) { errno = EINVAL;  return -1; }
  int status = 0;
  pid_t r;
  do  r = waitpid((pid_t)pid, &status, block ? 0 : WNOHANG);
  while (r == -1  &&  errno == EINTR);
  if (r == -1)  return -1;
  if (r ==  0)  return 512;
  if (WIFEXITED(status))    return WEXITSTATUS(status);
  if (WIFSIGNALED(status))  return 256 + WTERMSIG(status);
  return 512;
}


// The strings of a block, one after another and each ending in a zero
// byte, as an array ending in NULL with room for extra more.

static char** strings_of(char* block, int len, int extra, int* count) {
  int n = 0;
  for (int i = 0;  i < len;  ++i)  if (block[i] == 0)  ++n;
  char** v = (char**)malloc((n + extra + 1) * sizeof(char*));
  if (v == NULL)  return NULL;
  int k = 0;
  for (int i = 0;  i < len;  i += (int)strlen(block + i) + 1)  v[k++] = block + i;
  v[k] = NULL;
  *count = k;
  return v;
}


static bool same_name(const char* a, const char* b) {
  for (;;  ++a, ++b) {
    bool a_ends = *a == 0  ||  *a == '=';
    bool b_ends = *b == 0  ||  *b == '=';
    if (a_ends  ||  b_ends)  return a_ends && b_ends;
    if (*a != *b)            return false;
  }
}


// The environment of the VM, changed by the given strings: NAME=value
// sets a variable and NAME alone takes it away.

static char** environment_with(char** changes, int n_changes) {
  int n = 0;
  while (environ[n] != NULL)  ++n;
  char** v = (char**)malloc((n + n_changes + 1) * sizeof(char*));
  if (v == NULL)  return NULL;
  int k = 0;
  for (int i = 0;  i < n;  ++i) {
    bool changed = false;
    for (int j = 0;  j < n_changes && !changed;  ++j)
      changed = same_name(environ[i], changes[j]);
    if (!changed)  v[k++] = environ[i];
  }
  for (int j = 0;  j < n_changes;  ++j)
    if (strchr(changes[j], '=') != NULL)  v[k++] = changes[j];
  v[k] = NULL;
  return v;
}


// Whether there is a file at path which may be run. A directory may
// not be, though access() lets one through: for a directory X_OK means
// that it may be searched.

static bool is_program(const char* path) {
  struct stat st;
  return stat(path, &st) == 0  &&  S_ISREG(st.st_mode)  &&  access(path, X_OK) == 0;
}


// Finds a program with no slash in its name along PATH, as execvp
// would, but before the fork. The child changes to dir before the
// exec, so a relative entry of PATH is looked at from dir, as the exec
// itself looks at a relative name with a slash in it.

static bool find_program(const char* name, const char* dir, char* out, size_t out_len) {
  if (strchr(name, '/') != NULL) {
    if (strlen(name) >= out_len)  return false;
    strcpy(out, name);
    return true;
  }
  const char* path = getenv("PATH");
  if (path == NULL)  path = "/usr/bin:/bin";
  char from_dir[MAXPATHLEN];
  size_t dir_len = strlen(dir);
  while (*path != 0) {
    const char* end = strchr(path, ':');
    size_t len = end == NULL  ?  strlen(path)  :  (size_t)(end - path);
    if (len + 1 + strlen(name) < out_len) {
      if (len == 0) { strcpy(out, name); }
      else          { memcpy(out, path, len);  out[len] = '/';  strcpy(out + len + 1, name); }
      if (out[0] == '/'  ||  dir_len == 0) {
        if (is_program(out))  return true;
      }
      else if (dir_len + 1 + strlen(out) < sizeof(from_dir)) {
        memcpy(from_dir, dir, dir_len);
        from_dir[dir_len] = '/';
        strcpy(from_dir + dir_len + 1, out);
        if (is_program(from_dir))  return true;
      }
    }
    path += len;
    if (*path == ':')  ++path;
  }
  return false;
}


// Makes a pipe with both ends above descriptor 2. The child sets up
// descriptors 0 to 2 before the exec, and a VM which has one of them
// closed would otherwise be given it for the pipe.

static int pipe_above_stdio(int* p) {
  if (pipe(p) == -1)  return -1;
  for (int i = 0;  i < 2;  ++i) {
    if (p[i] > 2)  continue;
    int fd = fcntl(p[i], F_DUPFD, 3);
    if (fd == -1) {
      int e = errno;
      close(p[0]);  close(p[1]);
      errno = e;
      return -1;
    }
    close(p[i]);
    p[i] = fd;
  }
  return 0;
}


// In the child. Nothing here may allocate or take a lock.

static void exec_in_child(const char* program, char** argv, char** envp,
                          const char* dir, int* fds, const char* tty,
                          int rows, int cols,
                          int report_fd, int max_fd) {
  struct sigaction sa;
  memset(&sa, 0, sizeof(sa));
  sa.sa_handler = SIG_DFL;
  sigemptyset(&sa.sa_mask);
  for (int s = 1;  s < NSIG;  ++s)  sigaction(s, &sa, NULL);
  sigset_t none;
  sigemptyset(&none);
  sigprocmask(SIG_SETMASK, &none, NULL);

  if (tty[0] != 0) {
    // a new session, with the terminal as its controlling terminal
    if (setsid() == -1)  goto failed;
    int t = open(tty, O_RDWR);
    if (t == -1)  goto failed;
# ifdef TIOCSCTTY
    if (ioctl(t, TIOCSCTTY, 0) == -1)  goto failed;
# endif
    // macOS will not take a size on the master until the slave is open
    if (rows > 0  &&  cols > 0  &&  set_winsize_wrap(t, rows, cols) == -1)  goto failed;
    for (int i = 0;  i < 3;  ++i)
      if (t != i  &&  dup2(t, i) == -1)  goto failed;
    if (t > 2)  close(t);
  }
  else {
    // first move them out of the way of each other
    int moved[3];
    for (int i = 0;  i < 3;  ++i) {
      moved[i] = -1;
      if (fds[i] >= 0  &&  (moved[i] = fcntl(fds[i], F_DUPFD, 3)) == -1)  goto failed;
    }
    for (int i = 0;  i < 3;  ++i)
      if (moved[i] >= 0) {
        if (dup2(moved[i], i) == -1)  goto failed;
        close(moved[i]);
      }
  }
  if (dir[0] != 0  &&  chdir(dir) == -1)  goto failed;

  for (int fd = 3;  fd < max_fd;  ++fd)
    if (fd != report_fd)  close(fd);

  execve(program, argv, envp);

 failed:
  int e = errno;
  ssize_t ignored = write(report_fd, &e, sizeof(e));
  (void)ignored;
  _exit(127);
}


// Answers the process id. A descriptor of -1 leaves the child with the
// VM's own. With a terminal, which is the name of the slave of a pseudo
// terminal, the three descriptors are not looked at, and the terminal is
// given the size rows by cols if neither is zero.

int spawn_wrap(char* program,
               char* args, int args_len,
               char* env,  int env_len,
               char* dir,
               int in, int out, int err,
               char* tty, int rows, int cols) {
  if (args_len < 1  ||  args[args_len - 1] != 0
  ||  (env_len > 0  &&  env[env_len - 1] != 0)) {
    errno = EINVAL;
    return -1;
  }
  char found[MAXPATHLEN];
  if (!find_program(program, dir, found, sizeof(found))) {
    errno = ENOENT;
    return -1;
  }

  int n_args = 0, n_changes = 0;
  char** argv    = strings_of(args, args_len, 0, &n_args);
  char** changes = strings_of(env,  env_len,  0, &n_changes);
  char** envp    = changes == NULL  ?  NULL  :  environment_with(changes, n_changes);
  int report[2] = { -1, -1 };
  if (argv == NULL  ||  envp == NULL  ||  pipe_above_stdio(report) == -1) {
    int e = argv == NULL || envp == NULL  ?  ENOMEM  :  errno;
    free(argv);  free(changes);  free(envp);
    errno = e;
    return -1;
  }
  close_on_exec(report[0]);
  close_on_exec(report[1]);

  int max_fd = 1024;
  struct rlimit rl;
  if (getrlimit(RLIMIT_NOFILE, &rl) == 0  &&  rl.rlim_cur != RLIM_INFINITY)
    max_fd = rl.rlim_cur > 65536  ?  65536  :  (int)rl.rlim_cur;
  int fds[3] = { in, out, err };

  // no signal handler of the VM may run in the child
  sigset_t all, old;
  sigfillset(&all);
  sigprocmask(SIG_SETMASK, &all, &old);
  pid_t pid = fork();
  if (pid == 0)
    exec_in_child(found, argv, envp, dir, fds, tty, rows, cols, report[1], max_fd);
  int fork_errno = errno;
  sigprocmask(SIG_SETMASK, &old, NULL);

  free(argv);  free(changes);  free(envp);
  close(report[1]);
  if (pid == -1) {
    close(report[0]);
    errno = fork_errno;
    return -1;
  }

  // The exec closes the other end. If the child could not get that
  // far it has written why.
  int child_errno = 0;
  ssize_t n;
  do  n = read(report[0], &child_errno, sizeof(child_errno));
  while (n == -1  &&  errno == EINTR);
  close(report[0]);
  if (n == (ssize_t)sizeof(child_errno)) {
    int status;
    while (waitpid(pid, &status, 0) == -1  &&  errno == EINTR)  ;
    errno = child_errno;
    return -1;
  }
  return (int)pid;
}


# define WHAT_GLUE FUNCTIONS
    subprocess_glue
# undef WHAT_GLUE
