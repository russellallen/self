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
# include <string.h>

#ifdef DYNAMIC
VERIFYCHECKSUM
#endif

// also declared in unixPrims.hh
// (but unixPrims.hh cannot be included here without including other files)
extern const char *UnixFile_seal;

// also declared in unixPrims.hh: adds a descriptor to those the
// scheduler's select looks at
extern "C" void register_file_descriptor(int fd);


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


int sendto_sockaddr_wrap(int fd, char* buf, int buf_len, int flags,
                         char* addr, int addr_len) {
  return (int)sendto(fd, buf, (size_t)buf_len, flags,
                     (struct sockaddr*)addr, (socklen_t)addr_len);
}


// The address of a peer goes into addr_buf after a first byte which
// gives its length, because the length cannot be told from the bytes on
// every platform. The length is zero when the peer has no address.

static void put_peer_address(struct sockaddr_storage* from, socklen_t len,
                             char* addr_buf, int addr_buf_len) {
  if (addr_buf_len < 1)  return;
  if (len > sizeof(*from))                  len = sizeof(*from);
  if (len > (socklen_t)(addr_buf_len - 1))  len = (socklen_t)(addr_buf_len - 1);
  if (len > 255)                            len = 255;
  addr_buf[0] = (char)len;
  memcpy(addr_buf + 1, from, len);
}


// Answers the number of bytes received.

int recvfrom_sockaddr_wrap(int fd, char* buf, int buf_len, int flags,
                           char* addr_buf, int addr_buf_len) {
  struct sockaddr_storage from;
  socklen_t len = sizeof(from);
  memset(&from, 0, sizeof(from));
  ssize_t n = recvfrom(fd, buf, (size_t)buf_len, flags,
                       (struct sockaddr*)&from, &len);
  if (n == -1)  return -1;
  put_peer_address(&from, len, addr_buf, addr_buf_len);
  return (int)n;
}


// Answers the descriptor of the accepted connection.

int accept_sockaddr_wrap(int fd, char* addr_buf, int addr_buf_len) {
  struct sockaddr_storage from;
  socklen_t len = sizeof(from);
  memset(&from, 0, sizeof(from));
  int result = accept(fd, (struct sockaddr*)&from, &len);
  if (result == -1)  return -1;
  register_file_descriptor(result);   // so that select will check it
  put_peer_address(&from, len, addr_buf, addr_buf_len);
  return result;
}


# define WHAT_GLUE FUNCTIONS
    sockaddr_glue
# undef WHAT_GLUE
