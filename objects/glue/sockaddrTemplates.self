'$Revision: 30.1 $'

primitiveMaker reader copy staticLinking create: 'sockaddr' From: '

  -- Copyright 1992-2026 AUTHORS.
  -- See the legal/LICENSE file for license information and legal/AUTHORS for authors.

  -- Socket primitives that are neutral as to address family.
  -- A socket address is a byte vector laid out as a struct sockaddr
  -- of the platform. Self builds and decodes it.

  macroName: sockaddr
  glueLibraryName: sockaddr_glue.o

traits: traits unixFile

 visibility: privateSlot
  proxy_null int UnixFile_seal basicBindSockAddr: cbv_len char* = \
                                 int_or_errno -1 call bind_sockaddr_wrap

  proxy_null int UnixFile_seal basicConnectSockAddr: cbv_len char* = \
                                 int_or_errno -1 call connect_sockaddr_wrap

  -- The next three answer the number of bytes the kernel wrote.

  proxy_null int UnixFile_seal basicGetSockNameInto: bv_len char* = \
                                 int_or_errno -1 call getsockname_wrap

  proxy_null int UnixFile_seal basicGetPeerNameInto: bv_len char* = \
                                 int_or_errno -1 call getpeername_wrap

 visibility: publicSlot
  proxy_null int UnixFile_seal getsockoptLevel: int \
                                       OptName: int \
                                          Into: bv_len char* = \
                                 int_or_errno -1 call getsockopt_wrap

 visibility: privateSlot
  proxy_null int UnixFile_seal basicShutdown: int = \
                                 int_or_errno -1 call shutdown

  -- Datagrams. The receiver answers the number of bytes received and
  -- writes the address of the sender after a first byte giving its length.

  proxy_null int UnixFile_seal basicSend: cbv_len char* \
                                   Flags: int \
                                      To: cbv_len char* = \
                                 int_or_errno -1 call sendto_sockaddr_wrap

  proxy_null int UnixFile_seal basicReceiveInto: bv_len char* \
                                          Flags: int \
                                       FromInto: bv_len char* = \
                                 int_or_errno -1 call recvfrom_sockaddr_wrap

  -- Accepts a connection and writes the address of the peer as the
  -- datagram receiver does, after a first byte giving its length.

  proxy_null int UnixFile_seal basicAcceptAddressInto: bv_len char* = \
           proxy_or_errno int UnixFile_seal -1 {os_file deadCopy} \
           call accept_sockaddr_wrap
'
