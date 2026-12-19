 'Sun-$Revision: 30.17 $'
 '
Copyright 1992-2014 AUTHORS.
See the legal/LICENSE file for license information and legal/AUTHORS for authors.
'
["preFileIn" self] value


 '-- Module body'

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         unix = bootstrap define: bootstrap stub -> 'globals' -> 'modules' -> 'unix' -> () ToBe: bootstrap addSlotsTo: (
             bootstrap remove: 'comment' From:
             bootstrap remove: 'directory' From:
             bootstrap remove: 'fileInTimeString' From:
             bootstrap remove: 'myComment' From:
             bootstrap remove: 'postFileIn' From:
             bootstrap remove: 'revision' From:
             bootstrap remove: 'subpartNames' From:
             globals modules init copy ) From: bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'modules' -> 'unix' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals modules unix.

CopyDowns:
globals modules init. copy 
SlotsToOmit: comment directory fileInTimeString myComment postFileIn revision subpartNames.

\x7fIsComplete: '.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'unix' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         directory <- 'core'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'unix' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: InitializeToExpression: (_CurrentTimeString)\x7fVisibility: public'
        
         fileInTimeString <- _CurrentTimeString.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'unix' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         myComment <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'unix' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: InitializeToExpression: (\'Sun-$Revision: 30.17 $\')\x7fVisibility: public'
        
         revision <- 'Sun-$Revision: 30.17 $'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'unix' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         subpartNames <- 'unixPrims_wrappers
sockaddr_wrappers
subprocess_wrappers
unix_stdin
'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> () From: ( | {
         'Category: OS and filesystem interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         os = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( |
             {} = 'Comment: This object provides low level access to selected Unix calls.
Many Unix calls are provided through the indirect system call, but
files, sockets are opened/closed using specific direct primitives so
that the virtual machine can keep track of open files (necessary for
the select call).
A little philosophy: at the unix (os) level, every operation
takes a failure block to give the user the ability to handle
failures. The block gets one argument, a string with the error code--dmu\x7fModuleInfo: Creator: globals unixGlobals os.
\x7fIsComplete: '.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: sockets\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         acceptSocket: socketFile Info: info IfFail: errBlk = ( |
            | 
            while_EINTR_do: [|:errBlk|
                basicAcceptSocket: socketFile 
                             Info: info
                           IfFail: errBlk.
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: status\x7fComment: See access(2).  Returns the empty string
if access is allowed, a non-empty string
otherwise.
The mode should be one of the constants in accessModes.
\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         access: fileName Mode: mode = ( |
            | 
            fileName _Access: mode IfFail: [|:e| ^e].
            '').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: status\x7fComment: Modes for for access:Mode:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         accessModes = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'accessModes' -> () From: ( |
             {} = 'Comment: See /usr/include/unistd.h\x7fModuleInfo: Creator: globals unixGlobals os accessModes.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'accessModes' -> () From: ( | {
         'Comment: Does the file exist?\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_ok = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'accessModes' -> () From: ( | {
         'Comment: Is the file readable?\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         r_ok = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'accessModes' -> () From: ( | {
         'Comment: Is the file writable?\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         w_ok = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'accessModes' -> () From: ( | {
         'Comment: Is the file executable (searchable for directories)?\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         x_ok = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: sockets\x7fComment: Upon success, the bind call returns the port number
(if it is specified as 0, the system will chose one
for us). Agesen, june 1996.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         bindSocket: socket Family: family Port: port Address: address IfFail: errBlk = ( |
            | 
            while_EINTR_do: [|:errBlk|
              basicBindSocket: socket Family: family Port: port Address: address IfFail: errBlk.
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: commands with path checking\x7fComment: Execute cmd as a shell command.
If it fails, see if aFileName exists somewhere
in $PATH.  If not, prompt the user and try again.
-- dmu\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         command: cmd Executing: aFileName IfFail: failBlock = ( |
            | 
            command: cmd ExecutingAll: (vector copyAddFirst: aFileName) IfFail: failBlock).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: commands with path checking\x7fComment: Execute cmd as a shell command.
If it fails, see if all the fileNames exist somewhere
in $PATH.  If not, prompt the user and try again.
-- dmu\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         command: cmd ExecutingAll: fileNames IfFail: failBlock = ( |
             r.
            | 
            r: command: cmd IfFail: [|:e| ^ failBlock value: e].
            r = 0 ifTrue: [^ r].

            " failed: "

            fileNames do: [ | :fn. fullName | 
              fullName: os_file locate: fn InOrByExtendingPathNamed: 'PATH'.
            ].
            command: cmd IfFail: failBlock).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: sockets\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         connectSocket: socket Family: family Port: port Address: address IfFail: errBlk = ( |
            | 
            while_EINTR_do: [|:errBlk|
              basicConnectSocket: socket Family: family Port: port Address: address IfFail: errBlk.
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: syscall\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         convertSysCallResultToInt: byteVector = ( |
            | 
            convertSysCallResultToInt: byteVector 
                IfFail: [ |:e| error: e, ' syscall result overflow']).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: syscall\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         convertSysCallResultToInt: byteVector IfFail: errBlk = ( |
            | 
            byteVector cIntSize: (typeSizes bitSize: 'int') 
                         Signed: true At: 0 IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: OS variants\x7fComment: hooked up to an os variant in postFileIn\x7fModuleInfo: Module: unix InitialContents: InitializeToExpression: (())\x7fVisibility: public'
        
         currentOsVariant* = ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: OS variants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         currentOsVariant: variant = ( |
             cmir.
             vmir.
            | 
            cmir: (reflect: currentOsVariant).
            vmir: (reflect: variant).
            cmir = vmir ifTrue: [^ self]. "Only need to set if different."
            cmir isEmpty ifTrue: [
                "Currently the contents is the empty object.
                 We are in the process of filing in the world.
                 At this stage, the transporter module cache is
                 not working, so we cannot use the 'at:PutContents:' 
                 method to set the os variant. Instead use frozenDefine."
                cmir frozenDefine: vmir.
            ] False: [|uMir|
                uMir: (reflect: os).
                "Use frozenDefine to keep module cache clean."
                uMir frozenDefine: (uMir copyAt: 'currentOsVariant' 
                                    PutContents: vmir).
            ].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: status\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         fcntlFile: file Request: request With: arg IfFail: errBlk = ( |
            | 
            while_EINTR_do: [ |:errBlk|
                basicFcntlFile: file  Request: request  Arg: arg  IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: network and hosts\x7fComment: Convert host name to IP addresses.
Result is a vector of byte vectors (each byte vector is an IP address).
-- Ungar, 2/19/95, Agesen, 24/6/96.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         hostAddressesForName: name IfFail: errBlk = ( |
             res.
            | 
            [  res: (basicGetHostByName: name IfFail: [|:e|
                  ('NOERR' = e)  ||  ['EINTR' = e] ifFalse: [^ errBlk value: e].
                  nil
               ]).
               res isNil
            ] whileTrue.
            res).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: network and hosts\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         hostNameForAddr: addrByteVector IfFail: errBlk = ( |
            | 
            hostNameForAddr: addrByteVector
                       Type: os_file socketConstants af_inet
                     IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: OS variants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         initialize = ( |
            | 
            initializeOsVariant).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: OS variants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         initializeOsVariant = ( |
            | 
                 ( host osName = 'sunOS'  )
            || [ ( host osName = 'macOSX' )
            || [ ( host osName = 'linux'  )
            || [ ( host osName = 'freebsd')
            || [ ( host osName = 'netbsd' )]]]]
              ifTrue: [ currentOsVariant: host osVariantName sendTo: osVariants ].
            os_file initializeOsVariant.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: status\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         ioctlFile: file Request: request With: arg IfFail: errBlk = ( |
            | 
            file _Ioctl: request With: arg IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: sockets\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         listenSocket: socket Backlog: backlog IfFail: errBlk = ( |
            | 
            while_EINTR_do: [|:errBlk|
              basicListenSocket: socket Backlog: backlog IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: status\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         lseekFile: file Offset: offset Whence: whence IfFail: errBlk = ( |
            | 
            "Move file pointer. Return abs. index of pos. seeked to, zero-based."
            while_EINTR_do: [ |:errBlk|
                basicLseekFile: file  
                        Offset: offset  
                        Whence: whence  
                        IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: directories\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         mkdir: path Mode: mode IfFail: errBlk = ( |
            | 
            path _Mkdir: mode IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: opening and closing\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openFileName: name Flags: flags Mode: mode IfFail: errBlk = ( |
            | 
            "flags describe whether to open for reading, writing etc, and"
            "whether to create the file if it does not already exist."
            "If the file is created, permissions are set according to mode."
            "Filename is _not_ tilde-expanded here."
            while_EINTR_do: [ |:errBlk|
                basicOpenFileName: name  Flags: flags  Mode: mode  IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: OS variants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         osVariants = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os osVariants.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         bsd = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os osVariants bsd.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         bytesPerInt32 = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Comment: Interface to the gethostid(2) system call.
          Returns a unique identifier of the current host.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         gethostid = ( |
            | _GethostidIfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         machine = ( |
            | (utsname copyFrom: 92 UpTo: 101) shrinkwrapped).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         nodeext = ( |
            | (utsname copyFrom: 18 UpTo:  74) shrinkwrapped).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         nodename = ( |
            | (utsname copyFrom:  9 UpTo:  18) shrinkwrapped).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         release = ( |
            | (utsname copyFrom: 74 UpTo:  83) shrinkwrapped).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_access = 33.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fcntl = 92.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_gethostid = 142.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getpid = 20.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ioctl = 54.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lseek = 19.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mkdir = 136.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_read = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rename = 128.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rmdir = 137.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_uname = 189.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_unlink = 10.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_write = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sysname = ( |
            | (utsname copyFrom:  0 UpTo:   9) shrinkwrapped).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: uname interface\x7fComment: Interface to the uname system call; do a \'man 2 uname\' for details.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         utsname = ( |
            | 
            utsnameIfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: uname interface\x7fComment: Interface to the uname system call; do a \'man 2 uname\' for details.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         utsnameIfFail: fb = ( |
             buf <- ''.
             bufsize = 101.
            | 
            buf: buf copySize: bufsize.
            "uname(2) returns 0 for success and -1 for failure."
            "but sysCall checks for -1"
            syscall: sys_uname 
               With: buf And: 0 
             IfFail: [|:e| ^ fb value: e].
            buf mapBy: [ |:ch| ch = '\0' ifTrue: ' ' False: ch. ]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         version = ( |
            | (utsname copyFrom: 83 UpTo:  92) shrinkwrapped).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         freebsd = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'freebsd' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os osVariants freebsd.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Comment: A stub for now.  gethostid(3) is not a syscall in FreeBSD.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         gethostid = ( |
             bv.
            | 
            bv: byteVector copySize: 4.
            0 to: 3 Do: [| :i |
                bv at: i Put: 42
            ].
            ^bv).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_access = 33.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ioctl = 34.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mkdir = 136.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rename = 128.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rmdir = 137.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         unameInterface* = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os osVariants macOS_X unameInterface.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         unameInterface* = bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         linux = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os osVariants linux.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys__llseek = 140.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys__newselect = 142.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys__sysctl = 149.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_access = 33.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_acct = 51.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_add_key = 286.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_adjtimex = 124.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_afs_syscall = 137.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_alarm = 27.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_bdflush = 134.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_break = 17.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_brk = 45.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_capget = 184.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_capset = 185.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_chdir = 12.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_chmod = 15.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_chown = 182.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_chown32 = 212.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_chroot = 61.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_clock_getres = 266.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_clock_gettime = 265.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_clock_nanosleep = 267.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_clock_settime = 264.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_clone = 120.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_close = 6.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_creat = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_create_module = 127.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_delete_module = 129.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_dup = 41.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_dup2 = 63.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_epoll_create = 254.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_epoll_ctl = 255.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_epoll_pwait = 319.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_epoll_wait = 256.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_execve = 11.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_exit = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_exit_group = 252.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_faccessat = 307.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fadvise64 = 250.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fadvise64_64 = 272.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fchdir = 133.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fchmod = 94.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fchmodat = 306.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fchown = 95.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fchown32 = 207.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fchownat = 298.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fcntl = 55.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fcntl64 = 221.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fdatasync = 148.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fgetxattr = 231.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_flistxattr = 234.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_flock = 143.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fork = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fremovexattr = 237.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fsetxattr = 228.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fstat = 108.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fstat64 = 197.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fstatat64 = 300.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fstatfs = 100.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fstatfs64 = 269.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fsync = 118.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ftime = 35.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ftruncate = 93.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ftruncate64 = 194.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_futex = 240.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_futimesat = 299.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_get_kernel_syms = 130.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_get_mempolicy = 275.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_get_robust_list = 312.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_get_thread_area = 244.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getcpu = 318.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getcwd = 183.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getdents = 141.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getdents64 = 220.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getegid = 50.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getegid32 = 202.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_geteuid = 49.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_geteuid32 = 201.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getgid = 47.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getgid32 = 200.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getgroups = 80.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getgroups32 = 205.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getitimer = 105.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getpgid = 132.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getpgrp = 65.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getpid = 20.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getpmsg = 188.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getppid = 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getpriority = 96.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getresgid = 171.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getresgid32 = 211.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getresuid = 165.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getresuid32 = 209.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getrlimit = 76.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getrusage = 77.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getsid = 147.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_gettid = 224.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_gettimeofday = 78.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getuid = 24.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getuid32 = 199.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getxattr = 229.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_gtty = 32.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_idle = 112.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_init_module = 128.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_inotify_add_watch = 292.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_inotify_init = 291.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_inotify_rm_watch = 293.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_io_cancel = 249.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_io_destroy = 246.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_io_getevents = 247.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_io_setup = 245.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_io_submit = 248.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ioctl = 54.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ioperm = 101.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_iopl = 110.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ioprio_get = 290.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ioprio_set = 289.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ipc = 117.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_kexec_load = 283.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_keyctl = 288.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_kill = 37.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lchown = 16.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lchown32 = 198.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lgetxattr = 230.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_link = 9.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_linkat = 303.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_listxattr = 232.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_llistxattr = 233.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lock = 53.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lookup_dcookie = 253.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lremovexattr = 236.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lseek = 19.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lsetxattr = 227.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lstat = 107.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lstat64 = 196.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_madvise = 219.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_madvise1 = 219.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mbind = 274.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_migrate_pages = 294.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mincore = 218.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mkdir = 39.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mkdirat = 296.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mknod = 14.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mknodat = 297.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mlock = 150.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mlockall = 152.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mmap = 90.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mmap2 = 192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_modify_ldt = 123.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mount = 21.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_move_pages = 317.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mprotect = 125.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mpx = 56.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mq_getsetattr = 282.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mq_notify = 281.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mq_open = 277.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mq_timedreceive = 280.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mq_timedsend = 279.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mq_unlink = 278.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mremap = 163.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_msync = 144.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_munlock = 151.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_munlockall = 153.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_munmap = 91.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_nanosleep = 162.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_nfsservctl = 169.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_nice = 34.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_oldfstat = 28.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_oldlstat = 84.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_oldolduname = 59.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_oldstat = 18.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_olduname = 109.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_open = 5.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_openat = 295.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_pause = 29.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_personality = 136.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_pipe = 42.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_pivot_root = 217.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_poll = 168.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ppoll = 309.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_prctl = 172.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_pread64 = 180.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_prof = 44.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_profil = 98.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_pselect6 = 308.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_putpmsg = 189.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_pwrite64 = 181.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_query_module = 167.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_quotactl = 131.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_read = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_readahead = 225.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_readdir = 89.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_readlink = 85.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_readlinkat = 305.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_readv = 145.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_reboot = 88.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_remap_file_pages = 257.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_removexattr = 235.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rename = 38.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_renameat = 302.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_request_key = 287.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_restart_syscall = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rmdir = 40.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rt_sigaction = 174.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rt_sigpending = 176.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rt_sigprocmask = 175.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rt_sigqueueinfo = 178.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rt_sigreturn = 173.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rt_sigsuspend = 179.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rt_sigtimedwait = 177.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_get_priority_max = 159.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_get_priority_min = 160.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_getaffinity = 242.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_getparam = 155.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_getscheduler = 157.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_rr_get_interval = 161.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_setaffinity = 241.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_setparam = 154.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_setscheduler = 156.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sched_yield = 158.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_select = 82.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sendfile = 187.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sendfile64 = 239.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_set_mempolicy = 276.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_set_robust_list = 311.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_set_thread_area = 243.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_set_tid_address = 258.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setdomainname = 121.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setfsgid = 139.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setfsgid32 = 216.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setfsuid = 138.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setfsuid32 = 215.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setgid = 46.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setgid32 = 214.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setgroups = 81.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setgroups32 = 206.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sethostname = 74.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setitimer = 104.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setpgid = 57.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setpriority = 97.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setregid = 71.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setregid32 = 204.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setresgid = 170.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setresgid32 = 210.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setresuid = 164.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setresuid32 = 208.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setreuid = 70.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setreuid32 = 203.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setrlimit = 75.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setsid = 66.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_settimeofday = 79.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setuid = 23.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setuid32 = 213.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_setxattr = 226.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sgetmask = 68.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sigaction = 67.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sigaltstack = 186.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_signal = 48.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sigpending = 73.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sigprocmask = 126.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sigreturn = 119.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sigsuspend = 72.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_socketcall = 102.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_splice = 313.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ssetmask = 69.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_stat = 106.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_stat64 = 195.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_statfs = 99.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_statfs64 = 268.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_stime = 25.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_stty = 31.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_swapoff = 115.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_swapon = 87.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_symlink = 83.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_symlinkat = 304.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sync = 36.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sync_file_range = 314.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sysfs = 135.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_sysinfo = 116.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_syslog = 103.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_tee = 315.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_tgkill = 270.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_time = 13.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_timer_create = 259.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_timer_delete = 263.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_timer_getoverrun = 262.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_timer_gettime = 261.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_timer_settime = 260.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_times = 43.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_tkill = 238.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_truncate = 92.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_truncate64 = 193.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ugetrlimit = 191.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ulimit = 58.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_umask = 60.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_umount = 22.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_umount2 = 52.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_uname = 122.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_unlink = 10.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_unlinkat = 301.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_unshare = 310.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_uselib = 86.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ustat = 62.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_utime = 30.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_utimes = 271.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_vfork = 190.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_vhangup = 111.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_vm86 = 166.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_vm86old = 113.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_vmsplice = 316.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_vserver = 273.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_wait4 = 114.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_waitid = 284.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_waitpid = 7.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_write = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_writev = 146.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'linux' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         unameInterface* = bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         macOS_X = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os osVariants macOS_X.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         machine = ( |
            | 
            _Machine).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         nodeext = ( |
            | 
            error: 'no nodeext on MacOSX').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         nodename = ( |
            | 
            _NodeName).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         parent* = bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'bsd' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         release = ( |
            | 
            _Release).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sysname = ( |
            | 
            _SysName).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         machine = ( |
            | 
            _Machine).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         nodeext = ( |
            | 
            error: 'no nodeext on MacOSX').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         nodename = ( |
            | 
            _NodeName).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         release = ( |
            | 
            _Release).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sysname = ( |
            | 
            _SysName).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         utsNameIfFail: fb = ( |
            | 
            error: 'no utsName on MacOSX').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         version = ( |
            | 
            _Version).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         utsNameIfFail: fb = ( |
            | 
            error: 'no utsName on MacOSX').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         version = ( |
            | 
            _Version).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> () From: ( | {
         'Comment: In progress...\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         netbsd = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'netbsd' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os osVariants netbsd.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Comment: A stub for now.  gethostid(3) is not a syscall in NetBSD.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         gethostid = ( |
             bv.
            | 
            bv: byteVector copySize: 4.
            0 to: 3 Do: [| :i |
                bv at: i Put: 42
            ].
            ^bv).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_access = 33.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ioctl = 34.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mkdir = 136.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rename = 128.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rmdir = 137.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         unameInterface* = bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'macOS_X' -> 'unameInterface' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         solaris = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os osVariants solaris.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         getSubString: index = ( |
            | 
            (utsname copyFrom: index * sys_nmln UpTo: index succ * sys_nmln)
              shrinkwrapped).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         gethostid = ( | {
                 'ModuleInfo: Module: unix InitialContents: FollowSlot'
                
                 buf <- ''.
                }  {
                 'ModuleInfo: Module: unix InitialContents: FollowSlot'
                
                 buf_size = 256.
                }  {
                 'ModuleInfo: Module: unix InitialContents: FollowSlot'
                
                 bv.
                }  {
                 'ModuleInfo: Module: unix InitialContents: FollowSlot'
                
                 hostid.
                }  {
                 'ModuleInfo: Module: unix InitialContents: FollowSlot'
                
                 length.
                } 
            | 
            buf: buf copySize: buf_size.
            "sysinfo(2) returns if positiv the required number of bytes
             in the buffer or -1 for failure."
            length:  convertSysCallResultToInt:
                       syscall: sys_systeminfo 
                          With: system_info si_hw_serial And: 0
                          With: buf                      And: 0
                          With: buf_size                 And: 0
                          IfFail: raiseError.
             buf: buf copyAtMost: length pred.

             "Convert the result to a byteVector of size 4"
             hostid: buf asInteger hexPrintString.
             bv: byteVector copySize: 4.
             3 downTo: 0 Do: [| :index |
               hostid size > 2 ifTrue: [
                  bv at: index Put:
                    (hostid copyFrom: hostid size - 2)
                        hexAsInteger asByte.
                  hostid: hostid copyAtMost: hostid size - 2
                ] False: [
                  bv at: index Put: hostid hexAsInteger.
                  hostid: ''
                 ]
             ].
             bv).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         machine = ( |
            | getSubString: 4).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         nodename = ( |
            | getSubString: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         release = ( |
            | getSubString: 2).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_access = 33.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_fcntl = 62.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_getpid = 20.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_ioctl = 54.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_lseek = 19.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_mkdir = 80.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: uname interface\x7fComment: Size of each string field\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sys_nmln = 257.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_read = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_rename = 134.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_systeminfo = 139.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_uname = 135.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_unlink = 10.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: syscall constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sys_write = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sysname = ( |
            | getSubString: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Comment: system_info constants from /usr/include/sys/systeminfo.h\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         system_info = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os osVariants solaris system_info.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         si_architecture = 6.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         si_hostname = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         si_hw_provider = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         si_hw_serial = 7.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         si_machine = 5.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         si_release = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         si_srpc_domain = 9.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         si_sys_name = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> 'system_info' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         si_version = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: uname interface\x7fComment: Interface to the uname system call; do a \'man 2 uname\' for details.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         utsname = ( |
            | 
            utsnameIfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: uname interface\x7fComment: Interface to the uname system call; do a \'man 2 uname\' for details.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         utsnameIfFail: fb = ( |
             buf <- ''.
            | 
            buf: buf copySize: (sys_nmln * 5).
            "uname(2) returns 0 for success and -1 for failure."
            "sys call checks for -1"
            syscall: sys_uname With: buf And: 0 
             IfFail: [|:e| fb value: e]. 
            buf mapBy: [ |:ch| ch = '\0' ifTrue: ' ' False: ch. ]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: uname interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         version = ( |
            | getSubString: 3).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         parent* = bootstrap stub -> 'globals' -> 'abstract_OS' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: file naming\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         rename: path1 To: path2 IfFail: failBlk = ( |
            | 
            path1 _Rename: path2 IfFail: failBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: directories\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         rmdir: path IfFail: errBlk = ( |
            | 
            path _RmdirIfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: select\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         selectInto: selectVector MaxFiles: maxFiles IfFail: errBlk = ( |
            | 
            while_EINTR_do: [ |:errBlk|
                basicSelectInto: selectVector asVector
                           Size: maxFiles
                         IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: select\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         selectReadInto: selectVector MaxFiles: maxFiles IfFail: errBlk = ( |
            | 
            while_EINTR_do: [ |:errBlk|
                basicSelectReadInto: selectVector asVector
                           Size: maxFiles
                         IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: opening and closing\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         socketDomain: domain Type: type Protocol: protocol IfFail: errBlk = ( |
            | 
            while_EINTR_do: [|:errBlk|
              basicSocketDomain: domain Type: type Protocol: protocol IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: syscall\x7fComment: The indirect system call is provided through the following methods.
There are 5 different versions of the indirect system call taking
respectively 0, 1, 2, 3 or 4 arguments in addition to the syscall
number (cf. /usr/include/syscall.h).  Each argument can be a smallInt,
a float or a byte vector (including the string hierarchy).  If an 
argument is a smallInt, it is converted to the C type int, if an
argument is a self float, it is converted to the C type float, and if
an argument is a byte vector, it is converted to a pointer to the 
bytes part of this byte vector, i.e. the C type void *.  All arguments
to the syscall methods come in pairs:  (arg, off).  If the arg is a 
smallInt or a float, off is ignored.  If arg is a byte vector, off
must be a smallInt which is used as an index into the byte vector.
That is, the resulting void * pointer points to the byte given by
off.  The result of a syscall is a byte vector containing the result
of the unix syscall(2), which can be converted to an int using
convertSysCallresultToInt:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         syscall: callNo IfFail: errBlk = ( |
            | 
            while_EINTR_do: [ | :errBlk |
                callNo asSmallInteger _SyscallIfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: syscall\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         syscall: callNo With: arg0 And: off0 IfFail: errBlk = ( |
            | 
            while_EINTR_do: [ | :errBlk |
                callNo asSmallInteger _SyscallWith: arg0 And: off0 
                                            IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: syscall\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         syscall: callNo With: arg0 And: off0 With: arg1 And: off1 IfFail: errBlk = ( |
            | 
            while_EINTR_do: [ | :errBlk |
                callNo asSmallInteger _SyscallWith: arg0 And: off0
                                              With: arg1 And: off1 
                                            IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: syscall\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         syscall: callNo With: arg0 And: off0 With: arg1 And: off1 With: arg2 And: off2 IfFail: errBlk = ( |
            | 
            while_EINTR_do: [ | :errBlk |
                callNo asSmallInteger _SyscallWith: arg0 And: off0
                                              With: arg1 And: off1
                                              With: arg2 And: off2
                                            IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: syscall\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         syscall: callNo With: arg0 And: off0 With: arg1 And: off1 With: arg2 And: off2 With: arg3 And: off3 IfFail: errBlk = ( |
            | 
            while_EINTR_do: [ | :errBlk |
                callNo asSmallInteger _SyscallWith: arg0 And: off0
                                              With: arg1 And: off1
                                              With: arg2 And: off2
                                              With: arg3 And: off3
                                            IfFail: errBlk
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: file operations\x7fCategory: file naming\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         unlink: fileName IfFail: errBlk = ( |
            | 
            while_EINTR_do: [ |:errBlk| basicUnlink: fileName IfFail: errBlk]
                    IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: interrupt handling\x7fComment: Since many system calls can pseudo-fail with EINTR
     I check for that and retry.
     calls include: wait, msg*, sig* auditsvc, close,
     connect, creat, fcntl, getdents, getdirentries,
     getmsg, open, poll, putmsg, read, recv*, readv, select,
     semop, send*, write*, alowait*, lockf.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         while_EINTR_do: callBlock IfFail: errBlk = ( |
            | 
            [
                [ | :exit_inner_and_retry |
                    ^ callBlock value: [ | :error |
                         error = 'EINTR' ifTrue: exit_inner_and_retry.
                         errBlk value: error.
                    ].
                ] exit.
                scheduler isRunning ifTrue: [ process this yield ].
            ] loop).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> () From: ( | {
         'Category: OS and filesystem interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         os_file = bootstrap define: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_file' -> () ToBe: bootstrap addSlotsTo: (
             bootstrap remove: 'parent' From:
             globals proxy deadCopy ) From: bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_file' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os_file.

CopyDowns:
globals proxy. deadCopy 
SlotsToOmit: parent.

\x7fIsComplete: '.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: processes\x7fComment: The number the spawn primitive wants: -1 leaves the program with the VM\'s own.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         descriptorOf: file = ( |
            | 
            file isNil ifTrue: [-1] False: [file fileDescriptor]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: processes\x7fComment: Opens a pseudo terminal and evaluates blk with its master, a
file ready for reading and writing, and the name of its slave,
which a program is given as its terminal by spawn:... Terminal:.
Give the size to spawn: on macOS the master takes none until
the program has opened the slave.
See os_subprocess for the easy way.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openPtyInto: blk IfFail: errBlk = ( |
             buf.
             m.
             n <- 0.
            | 
            buf: byteVector copySize: 1024 FillingWith: 0.
            m: basicOpenPtyNameInto: buf IfFail: [|:e| ^ errBlk value: e].
            m initialize: 'pseudo terminal'
                  IfFail: [|:e| m closeIfFail: [].  ^ errBlk value: e].
            m ioPollInterval: ptyPollInterval.
            [0 != (buf byteAt: n)] whileTrue: [n: n succ].
            blk value: m With: (buf copySize: n) asString).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: processes\x7fComment: Makes a pipe and evaluates blk with its reading end and its
writing end. Both are plain files which block. Hand one to a
program with spawn:... and close it here afterwards; send
initialize: \'pipe\' to the one kept, so that reading or writing
it suspends only the Self process doing so.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         pipeInto: blk IfFail: errBlk = ( |
             buf.
             n.
            | 
            n: typeSizes byteSize: 'int'.
            buf: byteVector copySize: 2 * n FillingWith: 0.
            basicPipeInto: buf IfFail: [|:e| ^ errBlk value: e].
            blk value: ((os_file copyName: 'pipe') setFd:
                           buf cIntSize: 8 * n Signed: true At: 0)
                 With: ((os_file copyName: 'pipe') setFd:
                           buf cIntSize: 8 * n Signed: true At: n)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: processes\x7fComment: The ioPollInterval given to the master of a pseudo terminal,
in milliseconds. macOS raises no SIGIO for one, so a reader
has to look again of its own accord.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         ptyPollInterval = 20.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: processes\x7fComment: Asks whether a program started with spawn:... has ended.
Answers nil if it is still running, its exit code if it ended
of itself, and 256 more than the number of the signal if a
signal ended it. Once it has answered a number the process is
gone and must not be asked about again. With bool true it
waits, and every Self process waits with it.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         reapProcess: pid Block: bool IfFail: errBlk = ( |
             r.
            | 
            r: basicReap: pid Block: (bool ifTrue: 1 False: 0)
                  IfFail: [|:e| ^ errBlk value: e].
            512 = r ifTrue: [nil] False: [r]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: processes\x7fComment: Sends a signal, by number, to one process, at once. NetBSD
loses one sent to a program only just started: os_subprocess
signal: waits for that reason, and this does not.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         signalProcess: pid With: sig IfFail: errBlk = ( |
            | 
            basicKill: pid Signal: sig IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: processes\x7fComment: Starts a program and answers its process id. This is the
plain form: os_subprocess is easier to use.
program is a path, or a name to be found along PATH.
args are the strings after the program\'s own name.
env are strings which change the VM\'s environment for the
program: \'NAME=value\' sets a variable, \'NAME\' takes it away.
dir is where the program starts, or \'\' for where the VM is.
in, out and err are files, or nil to share the VM\'s.
tty is the name of the slave of a pseudo terminal, or \'\'.
With one, the program starts a session of its own with that as
its controlling terminal and its input and output, and in, out
and err are not looked at. The terminal is given the size rows
by cols unless either is 0.
The program gets none of the VM\'s other open files.
It fails with ENOENT if there is no such program, and with
the error of the system if the program cannot be run.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         spawn: program Arguments: args Environment: env Directory: dir Stdin: in Stdout: out Stderr: err Terminal: tty Rows: rows Columns: cols IfFail: errBlk = ( |
            | 
            basicSpawn: program
             Arguments: (zeroEnded: (vector copyAddLast: program), args asVector)
           Environment: (zeroEnded: env)
             Directory: dir
                 Stdin: (descriptorOf: in)
                Stdout: (descriptorOf: out)
                Stderr: (descriptorOf: err)
              Terminal: tty
                  Rows: rows
               Columns: cols
                IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> () From: ( | {
         'Category: processes\x7fComment: The strings one after another, each followed by a zero byte.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         zeroEnded: strings = ( |
             bv.
             i <- 0.
             n <- 0.
            | 
            strings do: [|:s| n: n + s size + 1].
            bv: byteVector copySize: n FillingWith: 0.
            strings do: [|:s|
                s size do: [|:k| bv at: i + k Put: (s byteAt: k)].
                i: i + s size + 1].
            bv).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> () From: ( | {
         'Category: OS and filesystem interface\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         os_subprocess = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> () From: ( |
             {} = 'Comment: A program started by the VM and running beside it.
    p: os_subprocess copyRunning: \'ls\' Arguments: (vector copyAddLast: \'-l\').
    p wait exitCode
To read what it writes, give it one end of a pipe:
    os pipeInto: [|:r. :w|
        p: os_subprocess copyRunning: \'date\' Arguments: vector
              Environment: vector Directory: \'\' Stdin: nil Stdout: w Stderr: nil.
        w close.
        (r initialize: \'pipe\') readLine] IfFail: raiseError
For a shell or anything else that wants a terminal:
    p: os_subprocess copyRunning: \'bash\' Arguments: vector
           OnTerminalRows: 25 Columns: 80.
    p terminal write: \'ls\\n\'.  p terminal read ...\x7fModuleInfo: Creator: globals unixGlobals os_subprocess.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         parent* = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals unixGlobals os_subprocess parent.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> () From: ( | {
         'Comment: The process id, or -1 for the prototype.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: publicReadPrivateWrite'
        
         pid <- -1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> () From: ( | {
         'Comment: When the program was started, as times real tells it, or 0 for the prototype.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         startTime <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> () From: ( | {
         'Comment: nil until the program is seen to have ended, then what os reapProcess:... answered.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         status <- bootstrap stub -> 'globals' -> 'nil' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> () From: ( | {
         'Comment: The master of the program\'s pseudo terminal, if it has one. Close it when done.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: publicReadPrivateWrite'
        
         terminal <- bootstrap stub -> 'globals' -> 'nil' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: starting\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         copyRunning: program Arguments: args = ( |
            | 
            copyRunning: program Arguments: args IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: starting\x7fComment: The program shares the input and output of the VM.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         copyRunning: program Arguments: args IfFail: errBlk = ( |
            | 
            copyRunning: program Arguments: args
                Environment: vector Directory: ''
                      Stdin: nil Stdout: nil Stderr: nil
                     IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: starting\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         copyRunning: program Arguments: args Environment: env Directory: dir OnTerminalRows: rows Columns: cols = ( |
            | 
            copyRunning: program Arguments: args Environment: env Directory: dir
             OnTerminalRows: rows Columns: cols IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: starting\x7fComment: Starts the program on a pseudo terminal of its own, of the
given size. terminal answers the file to write what is typed
to and to read what the program shows from; terminalRows:Columns:
on that file tells the program of a new size. For env and dir
see os spawn:...\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         copyRunning: program Arguments: args Environment: env Directory: dir OnTerminalRows: rows Columns: cols IfFail: errBlk = ( |
            | 
            os openPtyInto: [|:m. :name. p|
                p: copy.
                p pid: (os spawn: program Arguments: args Environment: env Directory: dir
                              Stdin: nil Stdout: nil Stderr: nil
                           Terminal: name Rows: rows Columns: cols
                             IfFail: [|:e| m closeIfFail: [].  ^ errBlk value: e]).
                p startTime: times real.
                p terminal: m.
                p
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: starting\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         copyRunning: program Arguments: args Environment: env Directory: dir Stdin: in Stdout: out Stderr: err = ( |
            | 
            copyRunning: program Arguments: args Environment: env Directory: dir
                      Stdin: in Stdout: out Stderr: err IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: starting\x7fComment: See os spawn:... for what each argument is.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         copyRunning: program Arguments: args Environment: env Directory: dir Stdin: in Stdout: out Stderr: err IfFail: errBlk = ( |
             p.
            | 
            p: copy.
            p pid: (os spawn: program Arguments: args Environment: env Directory: dir
                          Stdin: in Stdout: out Stderr: err
                       Terminal: '' Rows: 0 Columns: 0
                         IfFail: [|:e| ^ errBlk value: e]).
            p startTime: times real.
            p).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: starting\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         copyRunning: program Arguments: args OnTerminalRows: rows Columns: cols = ( |
            | 
            copyRunning: program Arguments: args Environment: vector Directory: ''
             OnTerminalRows: rows Columns: cols IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fComment: The exit code if the program has ended of itself, and nil otherwise.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         exitCode = ( |
            | 
            poll.
            status isNotNil && [status < 256] ifTrue: [status] False: [nil]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fComment: What a shell is sent when its terminal goes away.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         hangUp = ( |
            | 
            signal: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fComment: Waits until a signal sent to the program will reach it. It
waits only if the program was started less than signalHoldTime
ago, and then only for what is left of that time.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         holdEarlySignal = ( |
             hold.
             left.
            | 
            hold: signalHoldTime.
            left: (startTime + hold) - times real.
            (0 < hold) && [0 < left] ifTrue: [process this sleep: (left min: hold)].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         interrupt = ( |
            | 
            signal: 2).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         isRunning = ( |
            | 
            poll.
            status isNil).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fComment: Ends the program at once, with no chance to tidy up.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         kill = ( |
            | 
            signal: 9).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         poll = ( |
            | 
            status isNil && [pid > 0] ifTrue: [
                status: os reapProcess: pid Block: false IfFail: raiseError].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         signal: n = ( |
            | 
            signal: n IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fComment: Sends the program a signal, by number. It fails with ESRCH
once the program is known to have ended, because its process
id may by then belong to another. A signal for a program only
just started is held back for a moment where the system would
otherwise lose it: see signalHoldTime.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         signal: n IfFail: errBlk = ( |
            | 
            holdEarlySignal.
            isRunning ifFalse: [^ errBlk value: 'ESRCH'].
            os signalProcess: pid With: n IfFail: [|:e| ^ errBlk value: e].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fComment: How long after a program is started, in milliseconds, a
signal for it is held back. NetBSD 10.1 throws away a signal,
SIGKILL included, which is sent in the first moments after a
program starts: kill answers success and the program carries on.
Measured in two virtual machines, none was lost later than 11 ms
after the start. Nowhere else is one lost.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         signalHoldTime = ( |
            | 
            'netbsd' = host osName ifTrue: [20] False: [0]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fComment: Asks the program to end.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         terminate = ( |
            | 
            signal: 15).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fComment: The number of the signal which ended the program, and nil if none did.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         terminatingSignal = ( |
            | 
            poll.
            status isNotNil && [status >= 256] ifTrue: [status - 256] False: [nil]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'Category: ending\x7fComment: Waits until the program has ended. Other Self processes carry
on meanwhile, unless no scheduler is running.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         wait = ( |
            | 
            [isRunning] whileTrue: [
                process this isScheduled
                    ifTrue: [process this sleep: 20]
                     False: [status: os reapProcess: pid Block: true IfFail: raiseError]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_subprocess' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         parent* = bootstrap stub -> 'traits' -> 'clonable' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_file' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: publicReadPrivateWrite'
        
         atEOF <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_file' -> () From: ( | {
         'Comment: See traits abstractFile ioPollInterval. Set for vsock sockets.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: publicReadPrivateWrite'
        
         ioPollInterval <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_file' -> () From: ( | {
         'Comment: See traits abstractFile ioTimeout.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         ioTimeout <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_file' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: publicReadPrivateWrite'
        
         name <- 'I have never been opened.'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> () From: ( | {
         'Category: platform\x7fCategory: host and filesystem\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         unixFile = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_file' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         parent* = bootstrap stub -> 'traits' -> 'unixFile' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_file' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: InitializeToExpression: (semaphore copyCount: 0 Capacity: 1)\x7fVisibility: private'
        
         readSema <- semaphore copyCount: 0 Capacity: 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os_file' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: InitializeToExpression: (semaphore copyCount: 0 Capacity: 1)\x7fVisibility: private'
        
         writeSema <- semaphore copyCount: 0 Capacity: 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'abstractFile' -> 'abstractFlags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         writeAppendCreate = ( |
            | write || create || append).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'abstractFile' -> 'abstractFlags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         writeAppendCreateTruncate = ( |
            | 
            write || create || truncate || append).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'abstractFile' -> 'abstractFlags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         writeCreate = ( |
            | write || create).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'abstractFile' -> 'abstractFlags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         writeCreateTruncate = ( |
            | write || create || truncate).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: accepting\x7fComment: Returns a socket.
Accept returns NOERR if there is no connetion yet.
Before successful return, \'infoBlk\' is invoked with data about
the accepted connection: the port number (an integer), 
the family (an integer), and the address (a byteVector).
For a family other than af_inet they are what decodeSockAddr:Into:
answers: for af_unix a port of 0 and the path of the peer, which
is empty unless the peer bound itself, and for af_vsock the port
and CID of the peer.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         acceptConnectionInfo: infoBlk IfFail: errBlk = ( |
            | 
            acceptConnectionSockAddr: [|:addr|
                decodeSockAddr: addr Into: [|:family. :port. :address|
                    infoBlk value: port With: family With: address]]
            IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: accepting\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         acceptConnectionSockAddr: addrBlk = ( |
            | 
            acceptConnectionSockAddr: addrBlk IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: accepting\x7fComment: Waits for a connection and returns a socket for it. Before
returning, addrBlk is given the address of the peer, a byte vector
for decodeSockAddr:Into:. It is the same for a socket of any
family, and is empty when the peer has no address, as a client of
a Unix domain socket usually has not.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         acceptConnectionSockAddr: addrBlk IfFail: errBlk = ( |
             deadline.
             err.
             from.
             newSocket.
            | 
            from: byteVector copySize: sockaddrMaxSize succ FillingWith: 0.
            deadline: ioDeadline.
            readSema protectNoNLR: [   "Don't call 'errBlk' while holding lock!"
                [|:abort. :again|
                  newSocket: (basicAcceptAddressInto: from IfFail: [|:e|
                       ('NOERR'       = e) ||
                       ['EINTR'       = e] ||
                       ['EWOULDBLOCK' = e] ||
                       ['EAGAIN'      = e] ifFalse: [err: e. abort value].
                       suspendUntil: deadline IfTimedOut: [err: 'ETIMEDOUT'. abort value].
                       again value.
                  ]).
                  newSocket initialize: 'accepted connection'.
                  newSocket ioPollInterval: ioPollInterval.
                  abort value.   "Exit the loop successfully."
                ] loopExitContinue.
            ].
            err ifNotNil: [^ errBlk value: err].
            "The primitive puts the length of the address in the first byte."
            addrBlk value: (from copyFrom: 1 UpTo: 1 + (from byteAt: 0)).
            newSocket).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: binding\x7fComment: Upon success, the bind call returns the port number
(if it is specified as 0, the system will chose one
for us). Agesen, june 1996.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         bindFamily: family Port: port Address: address IfFail: errBlk = ( |
            | 
            [
              [ |:repeat|
                ^ os bindSocket: self
                         Family: socketConstants af_inet 
                           Port: port 
                        Address: inetConstants in_addr_any
                         IfFail: [|:err|
                                  case if: [err = 'EADDRNOTAVAIL'] Then: repeat
                                       If: [err = 'UNKNOWN 126'      ] Then: repeat
                                       If: [err = 'NOERR'      ] Then: repeat
                                     Else: [ errBlk value: err ].
                         ].
              ] exit.
            ] loop).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: binding\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         bindSockAddr: addr = ( |
            | 
            bindSockAddr: addr IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: binding\x7fComment: Binds to a socket address of any family. The address is a
byte vector made by one of the sockaddrFor... methods.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         bindSockAddr: addr IfFail: errBlk = ( |
            | 
            basicBindSockAddr: addr IfFail: [|:e| ^ errBlk value: e].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         bsdAndSolarisSharedSocketConstants = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( |
             {} = 'Comment: Constants that *happen* to have the same value
on solaris and bsd are defined here rather than
in the OS specific objects.\x7fModuleInfo: Creator: traits unixFile bsdAndSolarisSharedSocketConstants.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: address families\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_appletalk = 16.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: address families\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_inet = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: address families\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_unix = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: address families\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_unspec = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: protocol familes (same as address for now)\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         pf_appletalk = ( |
            | af_appletalk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fComment: The level for the IPv6 options. The same on every system.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         ipproto_ipv6 = 41.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         ipv6_v6only = 27.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: protocol familes (same as address for now)\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         pf_inet6 = ( |
            | af_inet6).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: protocol familes (same as address for now)\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         pf_inet = ( |
            | af_inet).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: protocol familes (same as address for now)\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         pf_unix = ( |
            | af_unix).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: protocol familes (same as address for now)\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         pf_unspec = ( |
            | af_unspec).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_acceptconn = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_broadcast = 32.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_debug = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_dontroute = 16.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_error = 4103.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_keepalive = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_linger = 128.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_oobinline = 256.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_reuseaddr = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_type = 4104.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_useloopback = 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sol_socket = 65535.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: connecting\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         connectFamily: family Port: port Address: address IfFail: errBlk = ( |
            | 
            connectRetrying: [|:fb|
                os connectSocket: self Family: family 
                           Port: port Address: address IfFail: fb
            ] IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: connecting\x7fComment: Evaluates connectBlk with a failure block until the connection
is made or fails for good. A socket that does not block answers
EINPROGRESS at first, so the process is suspended and tries again.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         connectRetrying: connectBlk IfFail: errBlk = ( |
             deadline.
             err.
             res.
            | 
            deadline: ioDeadline.
            readSema protectNoNLR: [
                | again |
                [
                    "Loop until we have a real error or a result."
                     again: false.
                     res: (connectBlk value: [|:e|
                          ('UNKNOWN 149' = e) || [('UNKNOWN 150' = e) ||
                         [('EINPROGRESS' = e) || [('EALREADY'    = e) ||
                         [('EAGAIN'      = e) || [('EWOULDBLOCK' = e) ||
                         [('NOERR'       = e)]]]]]] ifTrue: [
                             "Not a real error: retry after suspending." 
                             suspendUntil: deadline IfTimedOut: [err: 'ETIMEDOUT'].
                             again: err isNil.
                         ] False: [
                             ('EISCONN' = e) || ['UNKNOWN 133' = e] ifTrue: [0 "really OK"]
                                                                     False: [err: e].
                         ].
                     ]).
                ] untilFalse: [again].
            ].
            err ifNil:    [res]
                IfNotNil: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: connecting\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         connectSockAddr: addr = ( |
            | 
            connectSockAddr: addr IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: connecting\x7fComment: Connects to a socket address of any family. The address is a
byte vector made by one of the sockaddrFor... methods.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         connectSockAddr: addr IfFail: errBlk = ( |
            | 
            connectRetrying: [|:fb| basicConnectSockAddr: addr IfFail: fb]
                     IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: OS variants\x7fComment: hooked up to an os variant in postFileIn\x7fModuleInfo: Module: unix InitialContents: InitializeToExpression: (())\x7fVisibility: public'
        
         currentOsVariant* = ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: OS variants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         currentOsVariant: variant = ( |
             cmir.
             vmir.
            | 
            cmir: (reflect: traits unixFile currentOsVariant).
            vmir: (reflect: variant).
            cmir = vmir ifTrue: [^ self]. "Only need to set if different."
            cmir isEmpty ifTrue: [
                "Currently the contents is the empty object.
                 We are in the process of filing in the world.
                 At this stage, the transporter module cache is
                 not working, so we cannot use the 'at:PutContents:' 
                 method to set the os variant. Instead use frozenDefine."
                cmir frozenDefine: vmir.
            ] False: [|tufMir|
                tufMir: (reflect: traits unixFile).
                "Use frozenDefine to keep module cache clean."
                tufMir frozenDefine: (tufMir copyAt: 'currentOsVariant' 
                                        PutContents: vmir).
            ].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: asyncIO\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         dataReady = ( |
            | 
            (os selectReadInto: selectVec MaxFiles: maxFiles 
              IfFail: [ error: 'dataReady: select failed'. ])
                do: [|:i| fileDescriptor = (selectVec at: i) ifTrue: [^true]].
            ^false).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Takes apart a socket address and evaluates blk with the
family, the port and the address. The address is four bytes for
af_inet, sixteen bytes for af_inet6, the path (a string) for
af_unix, where the port is 0, and the CID (an integer) for
af_vsock. For any other family the port is 0 and the address is
addr itself.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         decodeSockAddr: addr Into: blk = ( |
             family.
            | 
            addr size < 2 ifTrue: [
                ^ blk value: socketConstants af_unspec With: 0 With: addr].
            family: sockaddrFamilyOf: addr.
            socketConstants af_inet = family ifTrue: [
                ^ blk value: family
                       With: (addr bigEndianIntSize: 16 Signed: false At: 2)
                       With: (addr copyFrom: 4 UpTo: 8)].
            (socketConstants af_inet6 = family) && [addr size >= 24] ifTrue: [
                ^ blk value: family
                       With: (addr bigEndianIntSize: 16 Signed: false At: 2)
                       With: (addr copyFrom: 8 UpTo: 24)].
            socketConstants af_unix = family ifTrue: [
                ^ blk value: family With: 0 With: sockaddrUnixPathOf: addr].
            (0 != sockaddrVsockSize) && [socketConstants af_vsock = family] ifTrue: [
                ^ blk value: family
                       With: (uint32At: 4 In: addr)
                       With: (uint32At: 8 In: addr)].
            blk value: family With: 0 With: addr).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: file naming\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         dirPath = ( |
            | _DirPath).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: file naming\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         dirPath: str = ( |
            | _DirPath: str asVMByteVector. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: file naming\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         directorySeparator = '/'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         getsockoptIntLevel: level OptName: optName = ( |
            | 
            getsockoptIntLevel: level OptName: optName IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fComment: Answers a socket option whose value is a C int, such as
so_type or so_error. For any other, use getsockoptLevel:OptName:Into:
with a byte vector of the right size.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         getsockoptIntLevel: level OptName: optName IfFail: errBlk = ( |
             buf.
             n.
            | 
            buf: byteVector copySize: (typeSizes byteSize: 'int') FillingWith: 0.
            n: getsockoptLevel: level OptName: optName Into: buf
                           IfFail: [|:e| ^ errBlk value: e].
            n < buf size ifTrue: [^ errBlk value: 'the option is not an int'].
            buf cIntSize: (typeSizes bitSize: 'int') Signed: true At: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: C types\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         hostIsBigEndian = ( |
             bv.
            | 
            bv: byteVector copySize: 2 FillingWith: 0.
            bv at: 1 Put: 1.
            1 = (bv cIntSize: 16 Signed: false At: 0)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: C types\x7fComment: b is the byte of a character.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         hexDigitValue: b IfFail: errBlk = ( |
            | 
            (b >= 48) && [b <= 57]  ifTrue: [^ b - 48].
            (b >= 97) && [b <= 102] ifTrue: [^ b - 87].
            (b >= 65) && [b <= 70]  ifTrue: [^ b - 55].
            errBlk value).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         inet6AddressFromString: str = ( |
            | 
            inet6AddressFromString: str IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Answers the sixteen bytes of an IPv6 address written as text,
such as \'::1\', \'2001:db8::8:800:200c:417a\' or \'::ffff:192.0.2.1\'.
A zone, as in \'fe80::1%en0\', is not understood: give its number
to sockaddrForInet6Address:Port:ScopeID:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         inet6AddressFromString: str IfFail: errBlk = ( |
             a.
             b.
             bad.
             digits <- 0.
             g.
             gapAt <- -1.
             groupStart <- 0.
             groups.
             i <- 0.
             n.
             p.
             tail.
             val <- 0.
            | 
            bad: [^ errBlk value: '\'', str, '\' is not an IPv6 address'].
            n: str size.
            groups: list copyRemoveAll.
            (n >= 2) && [(58 = (str byteAt: 0)) && [58 = (str byteAt: 1)]] ifTrue: [
                gapAt: 0.
                i: 2].
            [i < n] whileTrue: [
                b: str byteAt: i.
                58 = b ifTrue: [
                    "A colon ends a group. A second one straight after is
                     the gap, of which there can be only one."
                    0 = digits ifTrue: [bad value].
                    groups addLast: val.
                    val: 0.
                    digits: 0.
                    i: i succ.
                    i = n ifTrue: [bad value].
                    58 = (str byteAt: i) ifTrue: [
                        gapAt >= 0 ifTrue: [bad value].
                        gapAt: groups size.
                        i: i succ].
                ] False: [
                46 = b ifTrue: [
                    "The last four bytes written as an IPv4 address."
                    0 = digits ifTrue: [bad value].
                    tail: inetAddressFromString: (str copyFrom: groupStart UpTo: n)
                                         IfFail: [bad value].
                    groups addLast: ((tail byteAt: 0) * 256) + (tail byteAt: 1).
                    groups addLast: ((tail byteAt: 2) * 256) + (tail byteAt: 3).
                    digits: 0.
                    i: n.
                ] False: [
                    4 = digits ifTrue: [bad value].
                    0 = digits ifTrue: [groupStart: i].
                    val: (val * 16) + (hexDigitValue: b IfFail: [bad value]).
                    digits: digits succ.
                    i: i succ]]].
            0 < digits ifTrue: [groups addLast: val].
            g: groups asVector.
            gapAt < 0 ifTrue: [8 = g size ifFalse: [bad value].
                               gapAt: 8]
                       False: [g size > 7 ifTrue: [bad value]].
            a: byteVector copySize: 16 FillingWith: 0.
            g size do: [|:k|
                p: (k < gapAt ifTrue: [k] False: [(8 - g size) + k]).
                a at: 2 * p        Put: (g at: k) / 256.
                a at: (2 * p) succ Put: (g at: k) % 256].
            a).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Answers the usual text for the sixteen bytes of an IPv6
address: lower case, with the longest run of zero groups
written as \'::\'.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         inet6AddressPrintString: address = ( |
             bestLen <- 0.
             bestStart <- -1.
             g.
             i <- 0.
             run <- 0.
             s <- ''.
            | 
            g: vector copySize: 8.
            8 do: [|:k|
                g at: k Put: ((address byteAt: 2 * k) * 256) + (address byteAt: (2 * k) succ)].
            8 do: [|:k|
                0 = (g at: k) ifTrue: [
                    run: run succ.
                    run > bestLen ifTrue: [bestLen: run.
                                           bestStart: k succ - run].
                ] False: [run: 0]].
            bestLen < 2 ifTrue: [bestStart: -1].
            [i < 8] whileTrue: [
                i = bestStart ifTrue: [
                    s: s, '::'.
                    i: i + bestLen.
                ] False: [
                    s: s, ((g at: i) printStringBase: 16).
                    i: i succ.
                    (i < 8) && [i != bestStart] ifTrue: [s: s, ':']]].
            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         inetAddressFromString: str = ( |
            | 
            inetAddressFromString: str IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Answers the four bytes of an IPv4 address written as text,
such as \'192.0.2.1\'. It does not look up names: for that see
os hostAddressesForName:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         inetAddressFromString: str IfFail: errBlk = ( |
             a.
             b.
             bad.
             digits <- 0.
             k <- 0.
             val <- 0.
            | 
            bad: [^ errBlk value: '\'', str, '\' is not an IPv4 address'].
            a: byteVector copySize: 4 FillingWith: 0.
            str size do: [|:i|
                b: str byteAt: i.
                46 = b ifTrue: [
                    (0 = digits) || [3 = k] ifTrue: [bad value].
                    a at: k Put: val.
                    k: k succ.
                    val: 0.
                    digits: 0.
                ] False: [
                    (b < 48) || [b > 57] ifTrue: [bad value].
                    val: (val * 10) + (b - 48).
                    digits: digits succ.
                    val > 255 ifTrue: [bad value]]].
            (3 = k) && [0 < digits] ifFalse: [bad value].
            a at: 3 Put: val.
            a).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: constants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         inetConstants = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'inetConstants' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile inetConstants.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'inetConstants' -> () From: ( | {
         'Comment: From header file netinet/in.h\x7fModuleInfo: Module: unix InitialContents: InitializeToExpression: (byteVector copySize: 16 FillingWith: 0)\x7fVisibility: public'
        
         in6_addr_any = byteVector copySize: 16 FillingWith: 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'inetConstants' -> () From: ( | {
         'Comment: The address ::1.\x7fModuleInfo: Module: unix InitialContents: InitializeToExpression: ((byteVector copySize: 16 FillingWith: 0) at: 15 Put: 1)\x7fVisibility: public'
        
         in6_addr_loopback = (byteVector copySize: 16 FillingWith: 0) at: 15 Put: 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'inetConstants' -> () From: ( | {
         'Comment: From header file netinet/in.h\x7fModuleInfo: Module: unix InitialContents: InitializeToExpression: (byteVector copySize: 4 FillingWith: 0)\x7fVisibility: public'
        
         in_addr_any = byteVector copySize: 4 FillingWith: 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: OS variants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         initializeOsVariant = ( |
            | 
                 ( host osName = 'sunOS'  )
            || [ ( host osName = 'macOSX' )
            || [ ( host osName = 'linux'  )
            || [ ( host osName = 'freebsd')
            || [ ( host osName = 'netbsd' ) ]]]]
              ifTrue: [ currentOsVariant: host osVariantName sendTo: osVariants ]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: file naming\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         isAbsolutePath: path = ( |
            | directorySeparator = path first).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: constants\x7fComment: max. number of open files\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         maxFiles = 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: constants\x7fComment: Permissions to give file being opened.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         mode = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'mode' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile mode.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'mode' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         allRW = 438.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'mode' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         allRWX = 511.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: reading\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         noLockReadInto: buf Min: min Max: max At: start IfFail: fb = ( |
             deadline.
             transferred <- 0.
            | 
            deadline: ioDeadline.
            [| res <- 0. |
                res: (os basicReadFile: self Into: buf
                      Offset: start + transferred
                      Count: max - transferred IfFail: [|:e|
                          ('NOERR'  != e) && ['EINTR'       != e] &&
                          ['EAGAIN' != e] && ['EWOULDBLOCK' != e] ifTrue: [
                              ^ fb value: e.  "Real error!"
                          ].
                          "Not real error. Just retry."
                          suspendUntil: deadline IfTimedOut: [^ fb value: 'ETIMEDOUT'].
                          -1.   "Note can't use 0 to indicate this case,
                                 since 0 already indicates EOF."
                ]).
                -1 != res ifTrue: [
                    0 = res ifTrue: [
                      (transferred < min) ifTrue: [ 
                          atEOF: true.
                          ^ fb value: 'EOF reached before min transfer limit'
                      ].
                      atEOF: true. 
                      ^ transferred
                    ].
                    transferred: transferred + res.
                    deadline: ioDeadline.
                ].
                transferred < min.
            ] whileTrue.
            transferred).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: writing\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         noLockWriteFrom: buf Count: count Start: start IfFail: fb = ( |
             deadline.
             transferred <- 0.
            | 
            deadline: ioDeadline.
            [| res <- 0. |
                res: (os basicWriteFile: self Into: buf
                      Offset: start + transferred
                       Count: count - transferred IfFail: [|:e|
                          ('EINTR'  != e) &&
                          ['EAGAIN' != e] && ['EWOULDBLOCK' != e] ifTrue: [
                              ^ fb value: e.   "Real error."
                          ].
                          "EINTR: a signal (e.g. the preemption timer, which
                           is installed without SA_RESTART on NetBSD/FreeBSD)
                           interrupted the write; retry like the read path."
                          "Not real error. Just retry."
                          suspendUntil: deadline IfTimedOut: [^ fb value: 'ETIMEDOUT'].
                          0.               "Pretend nothing was written."
                ]).
                0 < res ifTrue: [deadline: ioDeadline].
                transferred: transferred + res.
                transferred < count.
            ] whileTrue.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openTCP6ListenerOnPort: port = ( |
            | 
            openTCP6ListenerOnPort: port IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: Listens on a TCP port on every IPv6 address of this machine.
It hears IPv6 only, on every system: for IPv4 as well, open a
second listener with openTCPListenerOnPort:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openTCP6ListenerOnPort: port IfFail: errBlk = ( |
             s.
            | 
            s: socketDomain: socketConstants pf_inet6 Type: socketConstants sock_stream Protocol: 0
               IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].

            s setInet6OnlyIfFail: [|:e|   s closeIfFail: [].  ^ errBlk value: 'setsockopt failed: ', e].

            s bindSockAddr: (sockaddrForInet6Address: inetConstants in6_addr_any Port: port)
                  IfFail: [|:err|   s closeIfFail: [].  ^ errBlk value: 'bind failed: ', err].

            s listenBacklog: 5
                     IfFail: [|:e|   s closeIfFail: [].  ^ errBlk value: 'listen failed: ', e].

            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: host is a name or an IPv4 address, either of which is looked
up and reached over IPv4, or an IPv6 address written as text,
such as \'::1\'. A name is never resolved to an IPv6 address.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openTCPHost: host Port: port IfFail: errBlk = ( |
            | 
            openTCPHost: host Port: port Timeout: 0 IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openTCPHost: host Port: port Timeout: ms = ( |
            | 
            openTCPHost: host Port: port Timeout: ms IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: As openTCPHost:Port:IfFail:, but gives up with
\'connect failed: ETIMEDOUT\' if the connection is not made
within ms milliseconds. The socket answered keeps ms as its
ioTimeout, which ioTimeout: changes. A name is looked up before
the connection is tried, and the limit does not cover that. With
no scheduler running there is no limit.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openTCPHost: host Port: port Timeout: ms IfFail: errBlk = ( |
             a.
             addrs.
             s.
            | 
            (isInet6Literal: host) ifTrue: [
                a: inet6AddressFromString: host IfFail: [|:e| ^ errBlk value: e].
                s: socketDomain: socketConstants pf_inet6 Type: socketConstants sock_stream Protocol: 0
                   IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].
                s ioTimeout: ms.
                s connectSockAddr: (sockaddrForInet6Address: a Port: port)
                   IfFail: [|:e|  s closeIfFail: [].   ^ errBlk value: 'connect failed: ', e].
                ^ s].

            addrs: (os hostAddressesForName: host IfFail: [|:err| 
                ^ errBlk value: 'hostAddressForName failed: ', err.
            ]).
            a: addrs first.    "Should perhaps be more careful here?"

            s: socketDomain: socketConstants pf_inet Type: socketConstants sock_stream Protocol: 0
               IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].
            s ioTimeout: ms.

            s connectFamily: socketConstants af_inet Port: port Address: a
               IfFail: [|:e|  s closeIfFail: [].   ^ errBlk value: 'connect failed: ', e].

            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openTCPListenerOnPort: port IfFail: errBlk = ( |
             s.
            | 
            s: socketDomain: socketConstants pf_inet Type: socketConstants sock_stream Protocol: 0
               IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].

            s bindFamily: socketConstants af_inet Port: port Address: inetConstants in_addr_any
                  IfFail: [|:err|   s closeIfFail: [].  ^ errBlk value: 'bind failed: ', err].

            s listenBacklog: 5  
                     IfFail: [|:e|   s closeIfFail: [].  ^ errBlk value: 'listen failed: ', e].

            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openUDP6OnPort: port = ( |
            | 
            openUDP6OnPort: port IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: As openUDPOnPort:, for IPv6. The socket sends and hears IPv6
only, on every system.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openUDP6OnPort: port IfFail: errBlk = ( |
             s.
            | 
            s: socketDomain: socketConstants pf_inet6 Type: socketConstants sock_dgram Protocol: 0
               IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].

            s setInet6OnlyIfFail: [|:e|   s closeIfFail: [].  ^ errBlk value: 'setsockopt failed: ', e].

            s bindSockAddr: (sockaddrForInet6Address: inetConstants in6_addr_any Port: port)
                  IfFail: [|:err|   s closeIfFail: [].  ^ errBlk value: 'bind failed: ', err].

            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openUDPOnPort: port = ( |
            | 
            openUDPOnPort: port IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: Opens a UDP socket bound to port on every address of this
machine. A port of 0 lets the kernel choose, which suits a
socket that only sends and hears replies; socketAddress then
tells which. Use sendDatagram:To: and receiveDatagramMax:Into:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openUDPOnPort: port IfFail: errBlk = ( |
             s.
            | 
            s: socketDomain: socketConstants pf_inet Type: socketConstants sock_dgram Protocol: 0
               IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].

            s bindSockAddr: (sockaddrForInetAddress: inetConstants in_addr_any Port: port)
                  IfFail: [|:err|   s closeIfFail: [].  ^ errBlk value: 'bind failed: ', err].

            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openUnixListenerOnPath: path = ( |
            | 
            openUnixListenerOnPath: path IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: Listens on a Unix domain socket at path. Binding makes a
file that outlives the socket, so one left behind by a listener
that has gone is removed first. Remove the file (os unlink:) after
closing the listener.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openUnixListenerOnPath: path IfFail: errBlk = ( |
             a.
             s.
            | 
            a: sockaddrForUnixPath: path IfFail: [|:e| ^ errBlk value: e].

            removeStaleUnixSocket: path.

            s: socketDomain: socketConstants pf_unix Type: socketConstants sock_stream Protocol: 0
               IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].

            s bindSockAddr: a
                  IfFail: [|:err|   s closeIfFail: [].  ^ errBlk value: 'bind failed: ', err].

            s listenBacklog: 5  
                     IfFail: [|:e|   s closeIfFail: [].  ^ errBlk value: 'listen failed: ', e].

            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openUnixPath: path = ( |
            | 
            openUnixPath: path IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: Connects to the Unix domain socket at path.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openUnixPath: path IfFail: errBlk = ( |
             a.
             s.
            | 
            a: sockaddrForUnixPath: path IfFail: [|:e| ^ errBlk value: e].

            s: socketDomain: socketConstants pf_unix Type: socketConstants sock_stream Protocol: 0
               IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].

            s connectSockAddr: a
               IfFail: [|:e|  s closeIfFail: [].   ^ errBlk value: 'connect failed: ', e].

            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openVsockCID: cid Port: port = ( |
            | 
            openVsockCID: cid Port: port IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: Connects to a vsock port. For a guest reaching its host the
CID is socketConstants vmaddr_cid_host.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openVsockCID: cid Port: port IfFail: errBlk = ( |
             a.
             s.
            | 
            a: sockaddrForVsockCID: cid Port: port IfFail: [|:e| ^ errBlk value: e].

            s: socketDomain: socketConstants pf_vsock Type: socketConstants sock_stream Protocol: 0
               IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].
            s ioPollInterval: vsockPollInterval.

            s connectSockAddr: a
               IfFail: [|:e|  s closeIfFail: [].   ^ errBlk value: 'connect failed: ', e].

            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openVsockListenerOnPort: port = ( |
            | 
            openVsockListenerOnPort: port IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: Listens on a vsock port, on every CID this machine has. A
port of -1 (vmaddr_port_any) lets the kernel choose; socketAddress
then tells which.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         openVsockListenerOnPort: port IfFail: errBlk = ( |
             a.
             s.
            | 
            a: sockaddrForVsockCID: -1 "vmaddr_cid_any" Port: port
                            IfFail: [|:e| ^ errBlk value: e].

            s: socketDomain: socketConstants pf_vsock Type: socketConstants sock_stream Protocol: 0
               IfFail: [|:e| ^ errBlk value: 'socket failed: ', e].
            s ioPollInterval: vsockPollInterval.

            s bindSockAddr: a
                  IfFail: [|:err|   s closeIfFail: [].  ^ errBlk value: 'bind failed: ', err].

            s listenBacklog: 5  
                     IfFail: [|:e|   s closeIfFail: [].  ^ errBlk value: 'listen failed: ', e].

            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: OS variants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         os = bootstrap stub -> 'globals' -> 'unixGlobals' -> 'os' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: OS variants\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         osVariants = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         bsd = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         fcntls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'fcntls' -> () From: ( |
             {} = 'Comment: These are all found in /usr/include/fcntl.h\x7fModuleInfo: Creator: traits unixFile osVariants bsd fcntls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         f_setfl = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         f_setown = 6.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         fasync = 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         fndelay = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Comment: What to do with the file being opened.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         flags = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'flags' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd flags.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         append = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         combinations* = bootstrap stub -> 'traits' -> 'abstractFile' -> 'abstractFlags' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         create = 512.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         nonblock = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         read = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         readWrite = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         truncate = 1024.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         write = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         ioctls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( |
             {} = 'Comment: Disabled: 
                ^ audio_get_info   = ( | high16Bits = 16r40XX.  low16Bits = 16r4101. | ).
                ^ audio_set_info   = ( | high16Bits = 16rc0XX.  low16Bits = 16r4102. | ).\x7fModuleInfo: Creator: traits unixFile osVariants bsd ioctls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_drain = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_drain' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls audio_drain.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_drain' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_drain' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 16643.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_get_qsize = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_get_qsize' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls audio_get_qsize.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_get_qsize' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 16388.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_get_qsize' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12553.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_pause = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_pause' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls audio_pause.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_pause' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_pause' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12549.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_read_start = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_read_start' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls audio_read_start.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_read_start' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_read_start' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12547.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_readq = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_readq' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls audio_readq.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_readq' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 16388.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_readq' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12551.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_resume = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_resume' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls audio_resume.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_resume' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_resume' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12550.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_set_qsize = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_set_qsize' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls audio_set_qsize.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_set_qsize' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_set_qsize' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12554.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_stop = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_stop' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls audio_stop.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_stop' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_stop' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12548.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_writeq = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_writeq' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls audio_writeq.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_writeq' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 16388.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'audio_writeq' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12552.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         clear = ( |
            | 
            byteVector copySize: (typeSizes byteSize: 'int')
              cIntSize: (typeSizes bitSize: 'int')
                Signed: true 
                    At: 0 
                   Put: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'Comment: set and clear can used when as the arg argument to ioctl\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         set = ( |
            | 
            byteVector copySize: (typeSizes byteSize: 'int')
              cIntSize: (typeSizes bitSize: 'int')
                Signed: true 
                    At: 0 
                   Put: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         siocspgrp = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'siocspgrp' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls siocspgrp.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'siocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'siocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 29448.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         tiocspgrp = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'tiocspgrp' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd ioctls tiocspgrp.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'tiocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'ioctls' -> 'tiocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 29814.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fComment: Answers who is at the other end of a Unix domain socket: an
object with uid, gid and pid slots.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         peerCredentialsIfFail: errBlk = ( |
             buf.
             c.
             n.
            | 
            "struct xucred: version, uid, short ngroups, gid_t groups[16]"
            buf: byteVector copySize: 128 FillingWith: 0.
            n: getsockoptLevel: socketConstants sol_local
                       OptName: socketConstants local_peercred
                          Into: buf
                        IfFail: [|:e| ^ errBlk value: e].
            n < 16 ifTrue: [^ errBlk value: 'the credentials are too short'].
            c: peerCredentialsProto copy.
            c uid: uint32At: 4 In: buf.
            0 < (buf cIntSize: 16 Signed: true At: 8) ifTrue: [
                c gid: uint32At: 12 In: buf].
            c pid: peerPidIfAbsent: nil.
            c).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fComment: local_peercred does not tell the process.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         peerPidIfAbsent: blk = ( |
            | 
            blk value).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Comment: Set asynchronous I/O and notification via SIGIO\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setAsyncIfFail: failBlock = ( |
            | 
             fcntl: fcntls f_setfl  
              With: fcntls fasync || fcntls fndelay  
            IfFail: [|:e| ^ failBlock value: e].
             setOwnerIfFail: nil.
             self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setNotifyEventsIfFail: failBlock = ( |
            | 
             fcntl: fcntls f_setfl  
              With: fcntls fasync
            IfFail: [|:e| ^ failBlock value: e].

            setOwnerIfFail: nil.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setOwnerIfFail: fb = ( |
            | 
            fcntl: fcntls f_setown With: os getpid IfFail: fb).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: A socket address starts with its length and its family,
one byte each.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddr: addr SetFamily: family = ( |
            | 
            addr at: 0 Put: (addr size min: 255).
            addr at: 1 Put: family.
            addr).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrFamilyOf: addr = ( |
            | 
            addr byteAt: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrUnixPathMax = 104.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: The size of a struct sockaddr_vm.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrVsockSize = 12.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         socketConstants = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants bsd socketConstants.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: address families\x7fComment: macOS. Every system has its own number.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_inet6 = 30.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: address families\x7fComment: The same on Linux and macOS.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_vsock = 40.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         bsdAndSolarisShared* = bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         local_peercred = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fComment: macOS only.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         local_peerpid = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: protocol familes (same as address for now)\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         pf_vsock = ( |
            | af_vsock).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_dgram = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_raw = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_rdm = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_seqpacket = 5.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_stream = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fComment: The level of the local_ options of Unix domain sockets.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sol_local = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: vsock\x7fComment: Stands for 16rFFFFFFFF, which is not a small integer
on the 32 bit VM. sockaddrForVsockCID:Port: takes -1 to mean it.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         vmaddr_cid_any = -1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: vsock\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         vmaddr_cid_host = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: vsock\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         vmaddr_cid_hypervisor = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: vsock\x7fComment: Loopback. Linux only.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         vmaddr_cid_local = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> () From: ( | {
         'Category: vsock\x7fComment: See vmaddr_cid_any.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         vmaddr_port_any = -1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         suspendIfAsyncAtMost: ms = ( |
            | 
            setOwnerIfFail: [process this yield. ^ self].
            suspendForIOAtMost: ms).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         freebsd = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants freebsd.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         fcntls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'fcntls' -> () From: ( |
             {} = 'Comment: These are all found in /usr/include/sys/fcntl.h\x7fModuleInfo: Creator: traits unixFile osVariants freebsd fcntls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         f_setfl = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         f_setown = 6.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         o_async = 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         o_nonblock = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Comment: What to do with the file being opened.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         flags = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'flags' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants freebsd flags.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         append = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         combinations* = bootstrap stub -> 'traits' -> 'abstractFile' -> 'abstractFlags' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         create = 512.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         nonblock = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         read = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         readWrite = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         truncate = 1024.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         write = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         ioctls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants freebsd ioctls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         clear = ( |
            | 
            byteVector copySize: (typeSizes byteSize: 'int')
              cIntSize: (typeSizes bitSize: 'int')
                Signed: true 
                    At: 0 
                   Put: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> () From: ( | {
         'Comment: set and clear can used when as the arg argument to ioctl\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         set = ( |
            | 
            byteVector copySize: (typeSizes byteSize: 'int')
              cIntSize: (typeSizes bitSize: 'int')
                Signed: true 
                    At: 0 
                   Put: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         siocspgrp = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> 'siocspgrp' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants freebsd ioctls siocspgrp.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> 'siocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> 'siocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 29448.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         tiocspgrp = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> 'tiocspgrp' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants freebsd ioctls tiocspgrp.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> 'tiocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'ioctls' -> 'tiocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 29814.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fComment: Answers who is at the other end of a Unix domain socket: an
object with uid, gid and pid slots. The pid is nil.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         peerCredentialsIfFail: errBlk = ( |
             buf.
             c.
             n.
            | 
            "struct xucred: version, uid, short ngroups, gid_t groups[16]"
            buf: byteVector copySize: 128 FillingWith: 0.
            n: getsockoptLevel: socketConstants sol_local
                       OptName: socketConstants local_peercred
                          Into: buf
                        IfFail: [|:e| ^ errBlk value: e].
            n < 16 ifTrue: [^ errBlk value: 'the credentials are too short'].
            c: peerCredentialsProto copy.
            c uid: uint32At: 4 In: buf.
            0 < (buf cIntSize: 16 Signed: true At: 8) ifTrue: [
                c gid: uint32At: 12 In: buf].
            c).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Comment: Set asynchronous I/O and notification via SIGIO\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setAsyncIfFail: failBlock = ( |
            | 
             fcntl: fcntls f_setfl
              With: fcntls o_async || fcntls o_nonblock
            IfFail: [|:e| ^ failBlock value: e].

            setOwnerIfFail: nil.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setNotifyEventsIfFail: failBlock = ( |
            | 
             fcntl: fcntls f_setfl
              With: fcntls o_async
            IfFail: [|:e| ^ failBlock value: e].

            setOwnerIfFail: nil.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setOwnerIfFail: fb = ( |
            | 
            fcntl: fcntls f_setown With: os getpid IfFail: fb).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: A socket address starts with its length and its family,
one byte each.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddr: addr SetFamily: family = ( |
            | 
            addr at: 0 Put: (addr size min: 255).
            addr at: 1 Put: family.
            addr).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrFamilyOf: addr = ( |
            | 
            addr byteAt: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrUnixPathMax = 104.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Zero: there are no vsock sockets here.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrVsockSize = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         socketConstants = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants freebsd socketConstants.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         bsdAndSolarisShared* = bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( | {
         'Category: address families\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_inet6 = 28.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         local_peercred = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_dgram = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_raw = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_rdm = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_seqpacket = 5.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_stream = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fComment: The level of the local_ options of Unix domain sockets.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sol_local = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'freebsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         suspendIfAsyncAtMost: ms = ( |
            | 
            setOwnerIfFail: [process this yield. ^ self].
            suspendForIOAtMost: ms).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         linux = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants linux.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         fcntls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants linux fcntls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_dupfd = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_exlck = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_getfd = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_getfl = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_getlk = 5.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_getown = 9.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_getsig = 11.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_inprogress = 16.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_linux_specific_base = 1024.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_rdlck = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_setfd = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_setfl = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_setlk = 6.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_setlkw = 7.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_setown = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_setsig = 10.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_shlck = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_unlck = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         f_wrlck = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         fasync = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         fd_cloexec = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         lock_ex = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         lock_mand = 32.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         lock_nb = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         lock_read = 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         lock_rw = 192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         lock_sh = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         lock_un = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         lock_write = 128.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_accmode = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_append = 1024.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_creat = 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_direct = 16384.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_directory = 65536.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_excl = 128.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_largefile = 32768.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_ndelay = 2048.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_noatime = 262144.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_noctty = 256.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_nofollow = 131072.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_nonblock = 2048.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_rdonly = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_rdwr = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_sync = 4096.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_trunc = 512.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'fcntls' -> () From: ( | {
         'Category: ioctls\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         o_wronly = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         flags = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'flags' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants linux flags.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         append = 1024.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         combinations* = bootstrap stub -> 'traits' -> 'abstractFile' -> 'abstractFlags' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         create = 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         nonblock = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         read = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         readWrite = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         truncate = 512.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         write = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         ioctls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants linux ioctls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         fioasync = 21586.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         fioclex = 21585.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         fionbio = 21537.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         fionclex = 21584.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         fionread = 21531.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         fioqsize = 21600.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcflsh = 21515.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcgeta = 21509.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcgets = 21505.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcsbrk = 21513.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcsbrkp = 21541.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcseta = 21510.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcsetaf = 21512.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcsetaw = 21511.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcsets = 21506.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcsetsf = 21508.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcsetsw = 21507.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tcxonc = 21514.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tioccbrk = 21544.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tioccons = 21533.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocexcl = 21516.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocgetd = 21540.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocghayesesp = 21598.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocgicount = 21597.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocglcktrmios = 21590.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocgpgrp = 21519.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocgserial = 21534.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocgsid = 21545.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocgsoftcar = 21529.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocgwinsz = 21523.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tioclinux = 21532.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocmbic = 21527.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocmbis = 21526.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocmget = 21525.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocmiwait = 21596.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocmset = 21528.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocnotty = 21538.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocnxcl = 21517.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocoutq = 21521.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocpkt = 21536.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocpkt_data = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocpkt_dostop = 32.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocpkt_flushread = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocpkt_flushwrite = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocpkt_nostop = 16.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocpkt_start = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocpkt_stop = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsbrk = 21543.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsctty = 21518.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocser_temt = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocserconfig = 21587.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsergetlsr = 21593.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsergetmulti = 21594.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsergstruct = 21592.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsergwild = 21588.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsersetmulti = 21595.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocserswild = 21589.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsetd = 21539.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocshayesesp = 21599.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocslcktrmios = 21591.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocspgrp = 21520.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsserial = 21535.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocssoftcar = 21530.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocsti = 21522.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         tiocswinsz = 21524.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fComment: Answers who is at the other end of a Unix domain socket: an
object with uid, gid and pid slots.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         peerCredentialsIfFail: errBlk = ( |
             buf.
             c.
             n.
            | 
            "struct ucred: pid, uid, gid"
            buf: byteVector copySize: 12 FillingWith: 0.
            n: getsockoptLevel: socketConstants sol_socket
                       OptName: socketConstants so_peercred
                          Into: buf
                        IfFail: [|:e| ^ errBlk value: e].
            n < 12 ifTrue: [^ errBlk value: 'the credentials are too short'].
            c: peerCredentialsProto copy.
            c pid: buf cIntSize: 32 Signed: true At: 0.
            c uid: uint32At: 4 In: buf.
            c gid: uint32At: 8 In: buf.
            c).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Comment: Set asynchronous I/O and notification via SIGIO\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setAsyncIfFail: failBlock = ( |
            | 
             fcntl: fcntls f_setfl  
              With: fcntls o_nonblock
            IfFail: [|:e| ^ failBlock value: e].

            setNotifyEventsIfFail: failBlock.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setNotifyEventsIfFail: failBlock = ( |
            | 
             fcntl: fcntls f_setfl  
              With: fcntls fasync || fcntls o_nonblock
            IfFail: [|:e| ^ failBlock value: e].

            setOwnerIfFail: nil.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setOwnerIfFail: fb = ( |
            | 
            fcntl: fcntls f_setown With: os getpid IfFail: fb).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: A socket address starts with its family, as two bytes in
the byte order of the machine.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddr: addr SetFamily: family = ( |
            | 
            addr cIntSize: 16 Signed: false At: 0 Put: family.
            addr).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrFamilyOf: addr = ( |
            | 
            addr cIntSize: 16 Signed: false At: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrUnixPathMax = 108.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: The size of a struct sockaddr_vm.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrVsockSize = 16.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         socketConstants = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants linux socketConstants.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         bsdShared* = bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> 'socketConstants' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: address families\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_inet6 = 10.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         ipv6_v6only = 26.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_acceptconn = 30.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_broadcast = 6.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_debug = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_dontroute = 5.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_error = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_keepalive = 9.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_linger = 13.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_oobinline = 10.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_peercred = 17.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_reuseaddr = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         so_type = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sol_socket = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'linux' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         suspendIfAsyncAtMost: ms = ( |
            | 
            setOwnerIfFail: [process this yield. ^ self].
            suspendForIOAtMost: ms).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         macOS_X = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'macOS_X' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants macOS_X.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'bsd' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         peerPidIfAbsent: blk = ( |
            | 
            getsockoptIntLevel: socketConstants sol_local
                       OptName: socketConstants local_peerpid
                        IfFail: [blk value]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'macOS_X' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         suspendIfAsyncAtMost: ms = ( |
            | 
            " On OSX, calling setOwnerIfFail: on the 
              standard streams (stdin etc) will fail
              with ENOTTY. However the streams still 
              cause SIGIO to be sent so work as async
              from Self's point of view. This isn't 
              documented anywhere I can see. So we 
              don't continually poll and peg a core, 
              we ignore this failure.

              Note that suspendIfAsync on OS X DOES
              NOT WORK for named pipes. This appears
              to be a OS X restriction not a Self one.
              - rca 2016-05-08"

            setOwnerIfFail: [|:e|
              'ENOTTY' = e 
                ifFalse: [process this yield. ^ self]].
            suspendForIOAtMost: ms).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         netbsd = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants netbsd.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         fcntls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'fcntls' -> () From: ( |
             {} = 'Comment: These are all found in /usr/include/sys/fcntl.h\x7fModuleInfo: Creator: traits unixFile osVariants netbsd fcntls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         f_setfl = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         f_setown = 6.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         o_async = 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'fcntls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         o_nonblock = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Comment: What to do with the file being opened.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         flags = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'flags' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants netbsd flags.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         append = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         combinations* = bootstrap stub -> 'traits' -> 'abstractFile' -> 'abstractFlags' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         create = 512.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         nonblock = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         read = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         readWrite = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         truncate = 1024.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         write = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         ioctls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants netbsd ioctls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         clear = ( |
            | 
            byteVector copySize: (typeSizes byteSize: 'int')
              cIntSize: (typeSizes bitSize: 'int')
                Signed: true 
                    At: 0 
                   Put: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> () From: ( | {
         'Comment: set and clear can used when as the arg argument to ioctl\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         set = ( |
            | 
            byteVector copySize: (typeSizes byteSize: 'int')
              cIntSize: (typeSizes bitSize: 'int')
                Signed: true 
                    At: 0 
                   Put: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         siocspgrp = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> 'siocspgrp' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants netbsd ioctls siocspgrp.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> 'siocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> 'siocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 29448.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         tiocspgrp = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> 'tiocspgrp' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants netbsd ioctls tiocspgrp.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> 'tiocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'ioctls' -> 'tiocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 29814.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fComment: Answers who is at the other end of a Unix domain socket: an
object with uid, gid and pid slots.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         peerCredentialsIfFail: errBlk = ( |
             buf.
             c.
             n.
            | 
            "struct unpcbid: pid, euid, egid"
            buf: byteVector copySize: 12 FillingWith: 0.
            n: getsockoptLevel: socketConstants sol_local
                       OptName: socketConstants local_peereid
                          Into: buf
                        IfFail: [|:e| ^ errBlk value: e].
            n < 12 ifTrue: [^ errBlk value: 'the credentials are too short'].
            c: peerCredentialsProto copy.
            c pid: buf cIntSize: 32 Signed: true At: 0.
            c uid: uint32At: 4 In: buf.
            c gid: uint32At: 8 In: buf.
            c).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Comment: Set asynchronous I/O and notification via SIGIO\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setAsyncIfFail: failBlock = ( |
            | 
             fcntl: fcntls f_setfl
              With: fcntls o_async || fcntls o_nonblock
            IfFail: [|:e| ^ failBlock value: e].

            setOwnerIfFail: nil.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setNotifyEventsIfFail: failBlock = ( |
            | 
             fcntl: fcntls f_setfl
              With: fcntls o_async
            IfFail: [|:e| ^ failBlock value: e].

            setOwnerIfFail: nil.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setOwnerIfFail: fb = ( |
            | 
            fcntl: fcntls f_setown With: os getpid IfFail: fb).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: A socket address starts with its length and its family,
one byte each.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddr: addr SetFamily: family = ( |
            | 
            addr at: 0 Put: (addr size min: 255).
            addr at: 1 Put: family.
            addr).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrFamilyOf: addr = ( |
            | 
            addr byteAt: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrUnixPathMax = 104.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Zero: there are no vsock sockets here.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrVsockSize = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         socketConstants = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants netbsd socketConstants.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         bsdAndSolarisShared* = bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( | {
         'Category: address families\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_inet6 = 24.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         local_peereid = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_dgram = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_raw = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_rdm = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_seqpacket = 5.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_stream = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fComment: The level of the local_ options of Unix domain sockets.\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sol_local = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'netbsd' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         suspendIfAsyncAtMost: ms = ( |
            | 
            setOwnerIfFail: [process this yield. ^ self].
            suspendForIOAtMost: ms).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         solaris = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         fcntls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'fcntls' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris fcntls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'fcntls' -> () From: ( | {
         'Comment: /usr/include/sys/fcntl.h\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         f_setfl = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'fcntls' -> () From: ( | {
         'Comment: /usr/include/sys/fcntl.h\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         o_nonblock = 128.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Comment: What to do with the file being opened.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         flags = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'flags' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris flags.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         append = 8.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         combinations* = bootstrap stub -> 'traits' -> 'abstractFile' -> 'abstractFlags' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         create = 256.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         read = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         readWrite = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         truncate = 512.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'flags' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         write = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         ioctls = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_drain = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_drain' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls audio_drain.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_drain' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_drain' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 16643.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_get_qsize = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_get_qsize' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls audio_get_qsize.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_get_qsize' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 16388.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_get_qsize' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12553.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_pause = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_pause' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls audio_pause.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_pause' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_pause' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12549.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_read_start = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_read_start' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls audio_read_start.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_read_start' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_read_start' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12547.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_readq = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_readq' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls audio_readq.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_readq' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 16388.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_readq' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12551.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_resume = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_resume' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls audio_resume.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_resume' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_resume' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12550.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_set_qsize = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_set_qsize' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls audio_set_qsize.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_set_qsize' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_set_qsize' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12554.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_stop = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_stop' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls audio_stop.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_stop' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 8192.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_stop' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12548.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         audio_writeq = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_writeq' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls audio_writeq.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_writeq' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 16388.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'audio_writeq' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 12552.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         clear = ( |
            | 
            byteVector copySize: (typeSizes byteSize: 'int')
              cIntSize: (typeSizes bitSize: 'int')
                Signed: true 
                    At: 0 
                   Put: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'Comment: set and clear can used when as the arg argument to ioctl\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         set = ( |
            | 
            byteVector copySize: (typeSizes byteSize: 'int')
              cIntSize: (typeSizes bitSize: 'int')
                Signed: true 
                    At: 0 
                   Put: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         setsig = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'setsig' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls setsig.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'setsig' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'setsig' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 21257.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         siocspgrp = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'siocspgrp' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls siocspgrp.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'siocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'siocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 29448.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         tiocspgrp = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'tiocspgrp' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris ioctls tiocspgrp.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'tiocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         high16Bits = 32772.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'ioctls' -> 'tiocspgrp' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot'
        
         low16Bits = 29814.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fComment: Solaris has getpeerucred(), which is not a socket option.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         peerCredentialsIfFail: errBlk = ( |
            | 
            errBlk value: 'peer credentials are not supported on this platform').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Comment: Set asynchronous I/O and notification via SIGIO\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setAsyncIfFail: failBlock = ( |
            | 
             fcntl: fcntls f_setfl  
              With: fcntls o_nonblock
            IfFail: [|:e| ^ failBlock value: e].

            setNotifyEventsIfFail: failBlock.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setNotifyEventsIfFail: failBlock = ( |
            | 
            "Signal with SIGPOLL (aka SIGIO) for important events.
             See streamio(7) and /usr/include/sys/stropt.h"
             ioctl: ioctls setsig 
              With: 1 || 2 || 4 || 8 || 16r40 "S_INPUT | S_HIPRI | S_OUTPUT | S_MSG | S_RDNORM"
            IfFail: [].

            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: A socket address starts with its family, as two bytes in
the byte order of the machine.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddr: addr SetFamily: family = ( |
            | 
            addr cIntSize: 16 Signed: false At: 0 Put: family.
            addr).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrFamilyOf: addr = ( |
            | 
            addr cIntSize: 16 Signed: false At: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrUnixPathMax = 108.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Zero: there are no vsock sockets here.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrVsockSize = 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         socketConstants = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'socketConstants' -> () From: ( |
             {} = 'ModuleInfo: Creator: traits unixFile osVariants solaris socketConstants.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'socketConstants' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         bsdAndSolarisShared* = bootstrap stub -> 'traits' -> 'unixFile' -> 'bsdAndSolarisSharedSocketConstants' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'socketConstants' -> () From: ( | {
         'Category: address families\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         af_inet6 = 26.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'socketConstants' -> () From: ( | {
         'Category: get/set sockopt\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         ipv6_v6only = 39.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_dgram = 1.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_raw = 4.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_rdm = 5.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_seqpacket = 6.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> 'socketConstants' -> () From: ( | {
         'Category: socket types\x7fModuleInfo: Module: unix InitialContents: FollowSlot'
        
         sock_stream = 2.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'osVariants' -> 'solaris' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         suspendIfAsyncAtMost: ms = ( |
            | 
            scheduler isRunning ifTrue: [suspendForIOAtMost: ms]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         parent* = bootstrap stub -> 'traits' -> 'abstractFile' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: file naming\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         pathSeparator = ':'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         peerAddress = ( |
            | 
            peerAddressIfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Answers the address of the socket at the other end, as a byte vector.
Use decodeSockAddr:Into: to take it apart.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         peerAddressIfFail: errBlk = ( |
             buf.
             n.
            | 
            buf: byteVector copySize: sockaddrMaxSize FillingWith: 0.
            n: basicGetPeerNameInto: buf IfFail: [|:e| ^ errBlk value: e].
            buf copySize: n).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         peerCredentials = ( |
            | 
            peerCredentialsIfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         peerCredentialsProto = bootstrap setObjectAnnotationOf: bootstrap stub -> 'traits' -> 'unixFile' -> 'peerCredentialsProto' -> () From: ( |
             {} = 'Comment: Who is at the other end of a Unix domain socket, as answered
by peerCredentialsIfFail:. A slot is nil where the operating
system does not tell.\x7fModuleInfo: Creator: traits unixFile peerCredentialsProto.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'peerCredentialsProto' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         gid <- bootstrap stub -> 'globals' -> 'nil' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'peerCredentialsProto' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         parent* = bootstrap stub -> 'traits' -> 'clonable' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'peerCredentialsProto' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         pid <- bootstrap stub -> 'globals' -> 'nil' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> 'peerCredentialsProto' -> () From: ( | {
         'ModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         uid <- bootstrap stub -> 'globals' -> 'nil' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: datagrams\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         receiveDatagramMax: max Into: blk = ( |
            | 
            receiveDatagramMax: max Into: blk IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: datagrams\x7fComment: Waits for one datagram, of which at most max bytes are kept,
and answers the result of blk, which is given the bytes (a byte
vector) and the address of the sender. Take the address apart
with decodeSockAddr:Into:, or pass it to sendDatagram:To: to
reply. It is empty if the sender has no address.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         receiveDatagramMax: max Into: blk IfFail: errBlk = ( |
             buf.
             deadline.
             err.
             from.
             n.
            | 
            buf:  byteVector copySize: max FillingWith: 0.
            from: byteVector copySize: sockaddrMaxSize succ FillingWith: 0.
            deadline: ioDeadline.
            readSema protectNoNLR: [   "Don't call 'errBlk' while holding lock!"
                [|:abort. :again|
                  n: (basicReceiveInto: buf Flags: 0 FromInto: from IfFail: [|:e|
                       ('NOERR'       = e) ||
                       ['EINTR'       = e] ||
                       ['EWOULDBLOCK' = e] ||
                       ['EAGAIN'      = e] ifFalse: [err: e. abort value].
                       suspendUntil: deadline IfTimedOut: [err: 'ETIMEDOUT'. abort value].
                       again value.
                  ]).
                  abort value.   "Exit the loop successfully."
                ] loopExitContinue.
            ].
            err ifNotNil: [^ errBlk value: err].
            "The primitive puts the length of the address in the first byte."
            blk value: (buf copySize: n)
                 With: (from copyFrom: 1 UpTo: 1 + (from byteAt: 0))).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: opening\x7fComment: Removes the file at path if it is a socket that nothing is
listening on. A socket that accepts a connection is in use and
is left alone, as is any other kind of file. Finding out takes
a connection, which a live listener will see open and close.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         removeStaleUnixSocket: path = ( |
             a.
             isSocket.
             s.
             st.
            | 
            0 = (path byteAt: 0) ifTrue: [^ self]. "abstract name: no file"
            st: os stat: path IfFail: [^ self].
            isSocket: st s_issock.
            st delete.
            isSocket ifFalse: [^ self].
            a: sockaddrForUnixPath: path IfFail: [^ self].
            s: socketDomain: socketConstants pf_unix Type: socketConstants sock_stream Protocol: 0
               IfFail: [^ self].
            s connectSockAddr: a IfFail: [|:e|
                s closeIfFail: [].
                'ECONNREFUSED' = e ifTrue: [os unlink: path IfFail: []].
                ^ self].
            s closeIfFail: [].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: asyncIO\x7fModuleInfo: Module: unix InitialContents: InitializeToExpression: (vector copySize: 64)\x7fVisibility: private'
        
         selectVec = vector copySize: 64.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: datagrams\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sendDatagram: bytes To: addr = ( |
            | 
            sendDatagram: bytes To: addr IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: datagrams\x7fComment: Sends bytes (a byte vector or string) as one datagram to a
socket address of any family, made by one of the sockaddrFor...
methods. Answers the number of bytes sent.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sendDatagram: bytes To: addr IfFail: errBlk = ( |
             deadline.
            | 
            deadline: ioDeadline.
            [| res |
                res: basicSend: bytes Flags: 0 To: addr IfFail: [|:e|
                    ('EINTR'  != e) &&
                    ['EAGAIN' != e] && ['EWOULDBLOCK' != e] ifTrue: [
                        ^ errBlk value: e.   "Real error."
                    ].
                    "Not real error. Just retry."
                    suspendUntil: deadline IfTimedOut: [^ errBlk value: 'ETIMEDOUT'].
                    -1].
                -1 != res ifTrue: [^ res].
            ] loop).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: asyncIO\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setSyncIfFail: failBlock = ( |
            | 
            fcntl: fcntls f_setfl 
             With: 0
            IfFail: [|:e| ^ failBlock value: e].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Whether str has a colon, which no host name or IPv4 address has.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         isInet6Literal: str = ( |
            | 
            str size do: [|:i| 58 = (str byteAt: i) ifTrue: [^ true]].
            false).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fComment: Stops an IPv6 socket taking IPv4 as well. Left alone, Linux
and macOS take both and FreeBSD and NetBSD do not.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         setInet6OnlyIfFail: errBlk = ( |
            | 
            setsockoptIntLevel: socketConstants ipproto_ipv6
                       OptName: socketConstants ipv6_v6only
                         Value: 1
                        IfFail: errBlk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         setsockoptIntLevel: level OptName: optName Value: n = ( |
            | 
            setsockoptIntLevel: level OptName: optName Value: n IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: options\x7fComment: Sets a socket option whose value is a C int, such as
so_reuseaddr. See getsockoptIntLevel:OptName:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         setsockoptIntLevel: level OptName: optName Value: n IfFail: errBlk = ( |
             buf.
            | 
            buf: byteVector copySize: (typeSizes byteSize: 'int') FillingWith: 0.
            buf cIntSize: (typeSizes bitSize: 'int') Signed: true At: 0 Put: n.
            setsockoptLevel: level OptName: optName OptVal: buf
                     IfFail: [|:e| ^ errBlk value: e].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: asyncIO\x7fComment: The time by which a wait that starts now must be over, or
nil if there is no limit. See ioTimeout.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         ioDeadline = ( |
            | 
            (0 = ioTimeout) || [process this isScheduled not] ifTrue: [^ nil].
            times real + ioTimeout).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: asyncIO\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         suspendIfAsync = ( |
            | 
            suspendIfAsyncAtMost: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: asyncIO\x7fComment: Suspends the process until the file may be ready, for a
caller which then tries again. deadline is what ioDeadline
answered when the caller began to wait. Once it has passed,
blk is evaluated in place of waiting: the caller has by then
tried once more.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         suspendUntil: deadline IfTimedOut: blk = ( |
             left.
            | 
            deadline ifNil: [suspendIfAsync. ^ self].
            left: deadline - times real.
            left <= 0 ifTrue: [^ blk value].
            suspendIfAsyncAtMost: left.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: shutting down\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         shutdownReading = ( |
            | 
            shutdownReadingIfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: shutting down\x7fComment: Says that this end will read no more. The socket stays open
for writing, and still has to be closed.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         shutdownReadingIfFail: errBlk = ( |
            | 
            basicShutdown: 0 IfFail: [|:e| ^ errBlk value: e].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: shutting down\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         shutdownWriting = ( |
            | 
            shutdownWritingIfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: shutting down\x7fComment: Says that this end will write no more, so that the other end
reads end of file. The socket stays open for reading, and still
has to be closed.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         shutdownWritingIfFail: errBlk = ( |
            | 
            basicShutdown: 1 IfFail: [|:e| ^ errBlk value: e].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: address is sixteen bytes, as answered by inet6AddressFromString:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sockaddrForInet6Address: address Port: port = ( |
            | 
            sockaddrForInet6Address: address Port: port ScopeID: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: scope is the number of the interface a link-local address
(fe80::...) belongs to, and 0 for any other address.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sockaddrForInet6Address: address Port: port ScopeID: scope = ( |
             a.
            | 
            a: sockaddrSize: 28 Family: socketConstants af_inet6.
            a bigEndianIntSize: 16 Signed: false At: 2 Put: port.
            16 do: [|:i| a at: 8 + i Put: (address byteAt: i)].
            uint32At: 24 In: a Put: scope IfFail: [|:e| ^ error: 'scope: ', e].
            a).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: address is four bytes, as answered by os hostAddressesForName:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sockaddrForInetAddress: address Port: port = ( |
             a.
            | 
            a: sockaddrSize: 16 Family: socketConstants af_inet.
            a bigEndianIntSize: 16 Signed: false At: 2 Put: port.
            4 do: [|:i| a at: 4 + i Put: (address byteAt: i)].
            a).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sockaddrForUnixPath: path = ( |
            | 
            sockaddrForUnixPath: path IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: The address is exactly as long as the path, with no
NUL after it, so that a Linux abstract name (a path that starts
with a NUL) keeps its length.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sockaddrForUnixPath: path IfFail: errBlk = ( |
             a.
            | 
            path isEmpty ifTrue: [^ errBlk value: 'the socket path is empty'].
            path size > sockaddrUnixPathMax ifTrue: [
                ^ errBlk value: 'the socket path is longer than ',
                                sockaddrUnixPathMax printString, ' bytes'].
            a: sockaddrSize: 2 + path size Family: socketConstants af_unix.
            path size do: [|:i| a at: 2 + i Put: (path byteAt: i)].
            a).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sockaddrForVsockCID: cid Port: port = ( |
            | 
            sockaddrForVsockCID: cid Port: port IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Either argument may be -1 (vmaddr_cid_any, vmaddr_port_any)
to mean any.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sockaddrForVsockCID: cid Port: port IfFail: errBlk = ( |
             a.
            | 
            0 = sockaddrVsockSize ifTrue: [
                ^ errBlk value: 'vsock is not supported on this platform'].
            a: sockaddrSize: sockaddrVsockSize Family: socketConstants af_vsock.
            uint32At: 4 In: a Put: port IfFail: [|:e| ^ errBlk value: 'port: ', e].
            uint32At: 8 In: a Put: cid  IfFail: [|:e| ^ errBlk value: 'CID: ',  e].
            a).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: The scope of an af_inet6 socket address: see sockaddrForInet6Address:Port:ScopeID:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         sockaddrInet6ScopeIDOf: addr = ( |
            | 
            addr size < 28 ifTrue: [^ 0].
            uint32At: 24 In: addr).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: The size of a struct sockaddr_storage.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrMaxSize = 128.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrSize: n Family: family = ( |
            | 
            sockaddr: (byteVector copySize: n FillingWith: 0) SetFamily: family).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         sockaddrUnixPathOf: addr = ( |
             end.
            | 
            end: addr size.
            end <= 2 ifTrue: [^ ''].
            0 = (addr byteAt: 2) ifTrue: [
                "Either a Linux abstract name, which starts with a NUL and
                 keeps every byte, or no name at all, which is all NULs."
                3 upTo: end Do: [|:i|
                    0 != (addr byteAt: i) ifTrue: [^ (addr copyFrom: 2 UpTo: end) asString]].
                ^ ''].
            "The kernel may count a NUL after the path."
            3 upTo: end Do: [|:i|
                0 = (addr byteAt: i) ifTrue: [^ (addr copyFrom: 2 UpTo: i) asString]].
            (addr copyFrom: 2 UpTo: end) asString).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         socketAddress = ( |
            | 
            socketAddressIfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: socket operations\x7fCategory: socket addresses\x7fComment: Answers the address this socket is bound to, as a byte vector.
Use decodeSockAddr:Into: to take it apart.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         socketAddressIfFail: errBlk = ( |
             buf.
             n.
            | 
            buf: byteVector copySize: sockaddrMaxSize FillingWith: 0.
            n: basicGetSockNameInto: buf IfFail: [|:e| ^ errBlk value: e].
            buf copySize: n).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: file naming\x7fComment: Come up with a unique temporary file name.
-- Ungar, 2/20/95\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         temporaryFileName = ( |
            | 
            "come up with a fairly unique file name"
            '/tmp/Self_temporary_file_', (time current msec printString)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: terminals\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         terminalRows: rows Columns: cols = ( |
            | 
            terminalRows: rows Columns: cols IfFail: raiseError).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: terminals\x7fComment: Sets the size of a terminal. On the master of a pseudo
terminal this tells the program running there, which is sent
SIGWINCH.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: public'
        
         terminalRows: rows Columns: cols IfFail: errBlk = ( |
            | 
            basicSetTerminalRows: rows Columns: cols IfFail: [|:e| ^ errBlk value: e].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: C types\x7fComment: Reads an unsigned 32 bit integer in the byte order of the
machine. It is read as two halves because on the 32 bit VM
cIntSize:Signed:At: fails for a value that is not a small integer.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         uint32At: i In: bv = ( |
             a.
             b.
            | 
            a: bv cIntSize: 16 Signed: false At: i.
            b: bv cIntSize: 16 Signed: false At: i + 2.
            hostIsBigEndian ifTrue: [(a * 65536) + b]
                             False: [(b * 65536) + a]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: C types\x7fComment: Stores an unsigned 32 bit integer in the byte order of the
machine; -1 stores all ones. See uint32At:In:.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         uint32At: i In: bv Put: n IfFail: errBlk = ( |
             hi.
             lo.
            | 
            -1 = n ifTrue: [hi: 65535. lo: 65535] False: [
                (n < 0) || [n >= (65536 * 65536)] ifTrue: [
                    ^ errBlk value: n printString, ' does not fit in 32 bits'].
                hi: (n / 65536) asSmallInteger.
                lo: (n % 65536) asSmallInteger].
            hostIsBigEndian ifTrue: [
                bv cIntSize: 16 Signed: false At: i     Put: hi.
                bv cIntSize: 16 Signed: false At: i + 2 Put: lo.
            ] False: [
                bv cIntSize: 16 Signed: false At: i     Put: lo.
                bv cIntSize: 16 Signed: false At: i + 2 Put: hi.
            ].
            bv).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'traits' -> 'unixFile' -> () From: ( | {
         'Category: asyncIO\x7fComment: On Linux a vsock socket raises no SIGIO when the other end
closes, so a process blocked on one looks again this often
(in milliseconds) and so finds the end of file.\x7fModuleInfo: Module: unix InitialContents: FollowSlot\x7fVisibility: private'
        
         vsockPollInterval = 1000.
        } | ) 



 '-- Sub parts'

 bootstrap read: 'unixPrims_wrappers' From: 'glue'
 bootstrap read: 'sockaddr_wrappers' From: 'glue'
 bootstrap read: 'subprocess_wrappers' From: 'glue'
 bootstrap read: 'unix_stdin' From: 'core'



 '-- Side effects'

 globals modules unix postFileIn
