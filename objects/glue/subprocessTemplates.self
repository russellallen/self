'$Revision: 30.1 $'

primitiveMaker reader copy staticLinking create: 'subprocess' From: '

  -- Copyright 1992-2026 AUTHORS.
  -- See the legal/LICENSE file for license information and legal/AUTHORS for authors.

  -- Starting and following other programs: pseudo terminals, pipes,
  -- spawn, signal and reap. See subprocess_glue.cpp.

  macroName: subprocess
  glueLibraryName: subprocess_glue.o

traits: globals unixGlobals os

 visibility: privateSlot

  -- Answers the master of a new pseudo terminal and writes the name of
  -- its slave, ending in a zero byte.

  void basicOpenPtyNameInto: bv_len char* = \
           proxy_or_errno int UnixFile_seal -1 {os_file deadCopy} \
           call openpty_wrap

  -- Writes the descriptors of the reading and the writing end, two C ints.

  void basicPipeInto: bv_len char* = int_or_errno -1 call pipe_wrap

  -- Arguments and Environment are strings one after another, each
  -- ending in a zero byte. Rows and Columns are the size to give the
  -- terminal, if they are not zero. Answers the process id.

  void basicSpawn: string \
        Arguments: cbv_len char* \
      Environment: cbv_len char* \
        Directory: string \
            Stdin: int \
           Stdout: int \
           Stderr: int \
         Terminal: string \
             Rows: int \
          Columns: int = int_or_errno -1 call spawn_wrap

  void basicKill: int Signal: int = int_or_errno -1 call kill_wrap

  -- Answers the exit code, 256 more than the signal which ended the
  -- process, or 512 if it is still running.

  void basicReap: int Block: int = int_or_errno -1 call reap_wrap

traits: traits unixFile

 visibility: privateSlot
  proxy_null int UnixFile_seal basicSetTerminalRows: int Columns: int = \
                                 int_or_errno -1 call set_winsize_wrap
'
