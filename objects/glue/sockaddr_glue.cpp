/* $Revision: 30.1 $ */

/* Copyright 1992-2026 AUTHORS.
   See the legal/LICENSE file for license information and legal/AUTHORS for authors. */

// Socket primitives that are neutral as to address family.
// A socket address arrives as the bytes of a Self byte vector, laid out
// as the platform's struct sockaddr, and is passed to the kernel as is.
// Self builds and decodes the bytes, so a new address family needs no
// change here.

# include "_glueDefs.cpp.incl"
# include "sockaddr.primMaker.hh"

# include <sys/types.h>
# include <sys/socket.h>

#ifdef DYNAMIC
VERIFYCHECKSUM
#endif

// also declared in unixPrims.hh
// (but unixPrims.hh cannot be included here without including other files)
extern const char *UnixFile_seal;


int bind_sockaddr_wrap(int fd, char* addr, int addr_len) {
  return bind(fd, (struct sockaddr*)addr, (socklen_t)addr_len);
}

int connect_sockaddr_wrap(int fd, char* addr, int addr_len) {
  return connect(fd, (struct sockaddr*)addr, (socklen_t)addr_len);
}


// The kernel writes at most buf_len bytes, but reports the full length
// of the address or option even when that is longer. Answer the number
// of bytes actually written.

static int bytes_written(socklen_t reported, int buf_len) {
  return reported > (socklen_t)buf_len  ?  buf_len  :  (int)reported;
}

int getsockname_wrap(int fd, char* buf, int buf_len) {
  socklen_t len = (socklen_t)buf_len;
  if (getsockname(fd, (struct sockaddr*)buf, &len) == -1)  return -1;
  return bytes_written(len, buf_len);
}

int getpeername_wrap(int fd, char* buf, int buf_len) {
  socklen_t len = (socklen_t)buf_len;
  if (getpeername(fd, (struct sockaddr*)buf, &len) == -1)  return -1;
  return bytes_written(len, buf_len);
}

int getsockopt_wrap(int fd, int level, int optname, char* buf, int buf_len) {
  socklen_t len = (socklen_t)buf_len;
  if (getsockopt(fd, level, optname, buf, &len) == -1)  return -1;
  return bytes_written(len, buf_len);
}


# define WHAT_GLUE FUNCTIONS
    sockaddr_glue
# undef WHAT_GLUE
