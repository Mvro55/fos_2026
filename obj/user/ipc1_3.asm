
obj/user/ipc1_3:     file format elf32-i386


Disassembly of section .text:

00800020 <_start>:
// starts us running when we are initially loaded into a new environment.
.text
.globl _start
_start:
	// See if we were started with arguments on the stack
	mov $0, %eax
  800020:	b8 00 00 00 00       	mov    $0x0,%eax
	cmpl $USTACKTOP, %esp
  800025:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
	jne args_exist
  80002b:	75 04                	jne    800031 <args_exist>

	// If not, push dummy argc/argv arguments.
	// This happens when we are loaded by the kernel,
	// because the kernel does not know about passing arguments.
	pushl $0
  80002d:	6a 00                	push   $0x0
	pushl $0
  80002f:	6a 00                	push   $0x0

00800031 <args_exist>:

args_exist:
	call libmain
  800031:	e8 dc 02 00 00       	call   800312 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
extern volatile bool printStats;

#define NUM_OF_SENDERS 20
void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 02 00 00    	sub    $0x218,%esp
	printStats = 0;
  800041:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800048:	00 00 00 
	rsttst();
  80004b:	e8 80 1a 00 00       	call   801ad0 <rsttst>
	int ret;

	//Env ID
	int envID = myEnv->env_id;
  800050:	a1 20 30 80 00       	mov    0x803020,%eax
  800055:	8b 00                	mov    (%eax),%eax
  800057:	89 45 e8             	mov    %eax,-0x18(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005a:	83 ec 08             	sub    $0x8,%esp
  80005d:	8d 45 a0             	lea    -0x60(%ebp),%eax
  800060:	50                   	push   %eax
  800061:	ff 75 e8             	pushl  -0x18(%ebp)
  800064:	e8 21 14 00 00       	call   80148a <ltostr>
  800069:	83 c4 10             	add    $0x10,%esp

	//Load Many Senders & One Receiver
	cprintf_colored(TEXT_cyan, "%~\n1. Load Many Senders & One Receiver\n") ;
  80006c:	83 ec 08             	sub    $0x8,%esp
  80006f:	68 e0 22 80 00       	push   $0x8022e0
  800074:	6a 03                	push   $0x3
  800076:	e8 0e 08 00 00       	call   800889 <cprintf_colored>
  80007b:	83 c4 10             	add    $0x10,%esp
	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  80007e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800085:	eb 63                	jmp    8000ea <_main+0xb2>
	{
		envIdSenders[i] = sys_create_env("ipc1_sender1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  800087:	a1 20 30 80 00       	mov    0x803020,%eax
  80008c:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800092:	a1 20 30 80 00       	mov    0x803020,%eax
  800097:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80009d:	a1 20 30 80 00       	mov    0x803020,%eax
  8000a2:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8000a8:	51                   	push   %ecx
  8000a9:	52                   	push   %edx
  8000aa:	50                   	push   %eax
  8000ab:	68 08 23 80 00       	push   $0x802308
  8000b0:	e8 05 19 00 00       	call   8019ba <sys_create_env>
  8000b5:	83 c4 10             	add    $0x10,%esp
  8000b8:	89 c2                	mov    %eax,%edx
  8000ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000bd:	89 94 85 50 ff ff ff 	mov    %edx,-0xb0(%ebp,%eax,4)
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
  8000c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000c7:	8b 84 85 50 ff ff ff 	mov    -0xb0(%ebp,%eax,4),%eax
  8000ce:	83 f8 ee             	cmp    $0xffffffee,%eax
  8000d1:	75 14                	jne    8000e7 <_main+0xaf>
			panic("NO AVAILABLE ENVs...");
  8000d3:	83 ec 04             	sub    $0x4,%esp
  8000d6:	68 15 23 80 00       	push   $0x802315
  8000db:	6a 1d                	push   $0x1d
  8000dd:	68 2a 23 80 00       	push   $0x80232a
  8000e2:	e8 a7 04 00 00       	call   80058e <_panic>
	ltostr(envID, myID);

	//Load Many Senders & One Receiver
	cprintf_colored(TEXT_cyan, "%~\n1. Load Many Senders & One Receiver\n") ;
	int32 envIdSenders[NUM_OF_SENDERS];
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8000e7:	ff 45 f4             	incl   -0xc(%ebp)
  8000ea:	83 7d f4 13          	cmpl   $0x13,-0xc(%ebp)
  8000ee:	7e 97                	jle    800087 <_main+0x4f>
	{
		envIdSenders[i] = sys_create_env("ipc1_sender1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
		if (envIdSenders[i] == E_ENV_CREATION_ERROR)
			panic("NO AVAILABLE ENVs...");
	}
	int32 envIdReceiver = sys_create_env("ipc1_receiver1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  8000f0:	a1 20 30 80 00       	mov    0x803020,%eax
  8000f5:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8000fb:	a1 20 30 80 00       	mov    0x803020,%eax
  800100:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800106:	a1 20 30 80 00       	mov    0x803020,%eax
  80010b:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800111:	51                   	push   %ecx
  800112:	52                   	push   %edx
  800113:	50                   	push   %eax
  800114:	68 38 23 80 00       	push   $0x802338
  800119:	e8 9c 18 00 00       	call   8019ba <sys_create_env>
  80011e:	83 c4 10             	add    $0x10,%esp
  800121:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (envIdReceiver == E_ENV_CREATION_ERROR)
  800124:	83 7d e4 ee          	cmpl   $0xffffffee,-0x1c(%ebp)
  800128:	75 14                	jne    80013e <_main+0x106>
		panic("NO AVAILABLE ENVs...");
  80012a:	83 ec 04             	sub    $0x4,%esp
  80012d:	68 15 23 80 00       	push   $0x802315
  800132:	6a 21                	push   $0x21
  800134:	68 2a 23 80 00       	push   $0x80232a
  800139:	e8 50 04 00 00       	call   80058e <_panic>

	//Send receiverID to all senders before starting them [non-blocking]
	cprintf_colored(TEXT_cyan, "%~\n2. Send receiverID to all senders before starting them [non-blocking]\n") ;
  80013e:	83 ec 08             	sub    $0x8,%esp
  800141:	68 48 23 80 00       	push   $0x802348
  800146:	6a 03                	push   $0x3
  800148:	e8 3c 07 00 00       	call   800889 <cprintf_colored>
  80014d:	83 c4 10             	add    $0x10,%esp
	char receiverID[NAMELEN];
	ltostr(envIdReceiver, receiverID);
  800150:	83 ec 08             	sub    $0x8,%esp
  800153:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800159:	50                   	push   %eax
  80015a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80015d:	e8 28 13 00 00       	call   80148a <ltostr>
  800162:	83 c4 10             	add    $0x10,%esp
	struct Message msg1 ;
	ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
  800165:	83 ec 0c             	sub    $0xc,%esp
  800168:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80016e:	50                   	push   %eax
  80016f:	e8 c1 0d 00 00       	call   800f35 <strlen>
  800174:	83 c4 10             	add    $0x10,%esp
  800177:	0f b7 c0             	movzwl %ax,%eax
  80017a:	83 ec 04             	sub    $0x4,%esp
  80017d:	8d 95 7d fe ff ff    	lea    -0x183(%ebp),%edx
  800183:	52                   	push   %edx
  800184:	50                   	push   %eax
  800185:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80018b:	50                   	push   %eax
  80018c:	e8 23 1b 00 00       	call   801cb4 <ipc_create_data_message>
  800191:	83 c4 10             	add    $0x10,%esp
  800194:	89 45 e0             	mov    %eax,-0x20(%ebp)
	if (ret != 0)
  800197:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80019b:	74 14                	je     8001b1 <_main+0x179>
		panic("Failed to create the message");
  80019d:	83 ec 04             	sub    $0x4,%esp
  8001a0:	68 92 23 80 00       	push   $0x802392
  8001a5:	6a 2a                	push   $0x2a
  8001a7:	68 2a 23 80 00       	push   $0x80232a
  8001ac:	e8 dd 03 00 00       	call   80058e <_panic>

	msg1.senderID = envID;
  8001b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8001b4:	89 85 7d fe ff ff    	mov    %eax,-0x183(%ebp)
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  8001ba:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001c1:	eb 44                	jmp    800207 <_main+0x1cf>
	{
		msg1.receiverID = envIdSenders[i];
  8001c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001c6:	8b 84 85 50 ff ff ff 	mov    -0xb0(%ebp,%eax,4),%eax
  8001cd:	89 85 81 fe ff ff    	mov    %eax,-0x17f(%ebp)
		ret = ipc_send(0, &msg1);
  8001d3:	83 ec 08             	sub    $0x8,%esp
  8001d6:	8d 85 7d fe ff ff    	lea    -0x183(%ebp),%eax
  8001dc:	50                   	push   %eax
  8001dd:	6a 00                	push   $0x0
  8001df:	e8 4d 1b 00 00       	call   801d31 <ipc_send>
  8001e4:	83 c4 10             	add    $0x10,%esp
  8001e7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if (ret != 0)
  8001ea:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8001ee:	74 14                	je     800204 <_main+0x1cc>
			panic("Failed to send the message");
  8001f0:	83 ec 04             	sub    $0x4,%esp
  8001f3:	68 af 23 80 00       	push   $0x8023af
  8001f8:	6a 32                	push   $0x32
  8001fa:	68 2a 23 80 00       	push   $0x80232a
  8001ff:	e8 8a 03 00 00       	call   80058e <_panic>
	ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
	if (ret != 0)
		panic("Failed to create the message");

	msg1.senderID = envID;
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  800204:	ff 45 f0             	incl   -0x10(%ebp)
  800207:	83 7d f0 13          	cmpl   $0x13,-0x10(%ebp)
  80020b:	7e b6                	jle    8001c3 <_main+0x18b>
		ret = ipc_send(0, &msg1);
		if (ret != 0)
			panic("Failed to send the message");
	}
	//Run ALL Senders
	cprintf_colored(TEXT_cyan, "%~\n3. Run ALL Senders\n") ;
  80020d:	83 ec 08             	sub    $0x8,%esp
  800210:	68 ca 23 80 00       	push   $0x8023ca
  800215:	6a 03                	push   $0x3
  800217:	e8 6d 06 00 00       	call   800889 <cprintf_colored>
  80021c:	83 c4 10             	add    $0x10,%esp
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  80021f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800226:	eb 19                	jmp    800241 <_main+0x209>
	{
		sys_run_env(envIdSenders[i]);
  800228:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80022b:	8b 84 85 50 ff ff ff 	mov    -0xb0(%ebp,%eax,4),%eax
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	50                   	push   %eax
  800236:	e8 9d 17 00 00       	call   8019d8 <sys_run_env>
  80023b:	83 c4 10             	add    $0x10,%esp
		if (ret != 0)
			panic("Failed to send the message");
	}
	//Run ALL Senders
	cprintf_colored(TEXT_cyan, "%~\n3. Run ALL Senders\n") ;
	for (int i = 0; i < NUM_OF_SENDERS; ++i)
  80023e:	ff 45 ec             	incl   -0x14(%ebp)
  800241:	83 7d ec 13          	cmpl   $0x13,-0x14(%ebp)
  800245:	7e e1                	jle    800228 <_main+0x1f0>
	{
		sys_run_env(envIdSenders[i]);
	}

	//Wait until ALL senders send message(s) to receiver (non-blocking)
	cprintf_colored(TEXT_cyan, "%~\n4. Wait until ALL senders send message(s) to receiver (non-blocking)\n") ;
  800247:	83 ec 08             	sub    $0x8,%esp
  80024a:	68 e4 23 80 00       	push   $0x8023e4
  80024f:	6a 03                	push   $0x3
  800251:	e8 33 06 00 00       	call   800889 <cprintf_colored>
  800256:	83 c4 10             	add    $0x10,%esp
	while (gettst() != NUM_OF_SENDERS);
  800259:	90                   	nop
  80025a:	e8 eb 18 00 00       	call   801b4a <gettst>
  80025f:	83 f8 14             	cmp    $0x14,%eax
  800262:	75 f6                	jne    80025a <_main+0x222>

	//Run Receiver
	cprintf_colored(TEXT_cyan, "%~\n5. Run Receiver\n") ;
  800264:	83 ec 08             	sub    $0x8,%esp
  800267:	68 2d 24 80 00       	push   $0x80242d
  80026c:	6a 03                	push   $0x3
  80026e:	e8 16 06 00 00       	call   800889 <cprintf_colored>
  800273:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdReceiver);
  800276:	83 ec 0c             	sub    $0xc,%esp
  800279:	ff 75 e4             	pushl  -0x1c(%ebp)
  80027c:	e8 57 17 00 00       	call   8019d8 <sys_run_env>
  800281:	83 c4 10             	add    $0x10,%esp

	//Send a NULL message to the receiver
	cprintf_colored(TEXT_cyan, "%~\n6. Send a NULL message to the receiver\n") ;
  800284:	83 ec 08             	sub    $0x8,%esp
  800287:	68 44 24 80 00       	push   $0x802444
  80028c:	6a 03                	push   $0x3
  80028e:	e8 f6 05 00 00       	call   800889 <cprintf_colored>
  800293:	83 c4 10             	add    $0x10,%esp
	struct Message msg2 ;
	msg2.type = MSG_NULL ;
  800296:	c6 85 f2 fd ff ff 02 	movb   $0x2,-0x20e(%ebp)
	msg2.senderID = envID;
  80029d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8002a0:	89 85 ea fd ff ff    	mov    %eax,-0x216(%ebp)
	msg2.receiverID = envIdReceiver;
  8002a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8002a9:	89 85 ee fd ff ff    	mov    %eax,-0x212(%ebp)
	{
		ret = ipc_send(0, &msg2);
  8002af:	83 ec 08             	sub    $0x8,%esp
  8002b2:	8d 85 ea fd ff ff    	lea    -0x216(%ebp),%eax
  8002b8:	50                   	push   %eax
  8002b9:	6a 00                	push   $0x0
  8002bb:	e8 71 1a 00 00       	call   801d31 <ipc_send>
  8002c0:	83 c4 10             	add    $0x10,%esp
  8002c3:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if (ret != 0)
  8002c6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8002ca:	74 14                	je     8002e0 <_main+0x2a8>
			panic("Failed to send the message");
  8002cc:	83 ec 04             	sub    $0x4,%esp
  8002cf:	68 af 23 80 00       	push   $0x8023af
  8002d4:	6a 4c                	push   $0x4c
  8002d6:	68 2a 23 80 00       	push   $0x80232a
  8002db:	e8 ae 02 00 00       	call   80058e <_panic>
	}

	//Wait until acknowledgment from the receiver
	cprintf_colored(TEXT_cyan, "%~\n7. Wait until acknowledgment from the receiver\n") ;
  8002e0:	83 ec 08             	sub    $0x8,%esp
  8002e3:	68 70 24 80 00       	push   $0x802470
  8002e8:	6a 03                	push   $0x3
  8002ea:	e8 9a 05 00 00       	call   800889 <cprintf_colored>
  8002ef:	83 c4 10             	add    $0x10,%esp
	while (gettst() != NUM_OF_SENDERS + 1);
  8002f2:	90                   	nop
  8002f3:	e8 52 18 00 00       	call   801b4a <gettst>
  8002f8:	83 f8 15             	cmp    $0x15,%eax
  8002fb:	75 f6                	jne    8002f3 <_main+0x2bb>

	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#1 M-1 non-blocking model is completed successfully!!\n\n\n");
  8002fd:	83 ec 08             	sub    $0x8,%esp
  800300:	68 a4 24 80 00       	push   $0x8024a4
  800305:	6a 0a                	push   $0xa
  800307:	e8 7d 05 00 00       	call   800889 <cprintf_colored>
  80030c:	83 c4 10             	add    $0x10,%esp

}
  80030f:	90                   	nop
  800310:	c9                   	leave  
  800311:	c3                   	ret    

00800312 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800312:	55                   	push   %ebp
  800313:	89 e5                	mov    %esp,%ebp
  800315:	57                   	push   %edi
  800316:	56                   	push   %esi
  800317:	53                   	push   %ebx
  800318:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80031e:	e8 05 17 00 00       	call   801a28 <sys_getenvindex>
  800323:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800326:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800329:	89 d0                	mov    %edx,%eax
  80032b:	c1 e0 03             	shl    $0x3,%eax
  80032e:	01 d0                	add    %edx,%eax
  800330:	c1 e0 06             	shl    $0x6,%eax
  800333:	01 d0                	add    %edx,%eax
  800335:	c1 e0 03             	shl    $0x3,%eax
  800338:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80033d:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800342:	a1 20 30 80 00       	mov    0x803020,%eax
  800347:	8a 40 10             	mov    0x10(%eax),%al
  80034a:	84 c0                	test   %al,%al
  80034c:	74 0d                	je     80035b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80034e:	a1 20 30 80 00       	mov    0x803020,%eax
  800353:	83 c0 10             	add    $0x10,%eax
  800356:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80035b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80035f:	7e 0a                	jle    80036b <libmain+0x59>
		binaryname = argv[0];
  800361:	8b 45 0c             	mov    0xc(%ebp),%eax
  800364:	8b 00                	mov    (%eax),%eax
  800366:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80036b:	83 ec 08             	sub    $0x8,%esp
  80036e:	ff 75 0c             	pushl  0xc(%ebp)
  800371:	ff 75 08             	pushl  0x8(%ebp)
  800374:	e8 bf fc ff ff       	call   800038 <_main>
  800379:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80037c:	a1 00 30 80 00       	mov    0x803000,%eax
  800381:	85 c0                	test   %eax,%eax
  800383:	0f 84 d3 01 00 00    	je     80055c <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800389:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80038f:	bb 6f 26 80 00       	mov    $0x80266f,%ebx
  800394:	ba 0e 00 00 00       	mov    $0xe,%edx
  800399:	89 c7                	mov    %eax,%edi
  80039b:	89 de                	mov    %ebx,%esi
  80039d:	89 d1                	mov    %edx,%ecx
  80039f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003a1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8003a7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8003ac:	b0 00                	mov    $0x0,%al
  8003ae:	89 d7                	mov    %edx,%edi
  8003b0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8003b2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8003b9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8003bc:	83 ec 08             	sub    $0x8,%esp
  8003bf:	50                   	push   %eax
  8003c0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8003c6:	50                   	push   %eax
  8003c7:	e8 5c 18 00 00       	call   801c28 <sys_utilities>
  8003cc:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003cf:	e8 dc 13 00 00       	call   8017b0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003d4:	83 ec 0c             	sub    $0xc,%esp
  8003d7:	68 0c 25 80 00       	push   $0x80250c
  8003dc:	e8 7b 04 00 00       	call   80085c <cprintf>
  8003e1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003e7:	85 c0                	test   %eax,%eax
  8003e9:	74 58                	je     800443 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003eb:	e8 56 18 00 00       	call   801c46 <sys_get_optimal_num_faults>
  8003f0:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003f3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003f9:	bb d3 26 80 00       	mov    $0x8026d3,%ebx
  8003fe:	ba 11 00 00 00       	mov    $0x11,%edx
  800403:	89 c7                	mov    %eax,%edi
  800405:	89 de                	mov    %ebx,%esi
  800407:	89 d1                	mov    %edx,%ecx
  800409:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80040b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80040e:	b9 53 00 00 00       	mov    $0x53,%ecx
  800413:	b0 00                	mov    $0x0,%al
  800415:	89 d7                	mov    %edx,%edi
  800417:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800419:	83 ec 08             	sub    $0x8,%esp
  80041c:	ff 75 dc             	pushl  -0x24(%ebp)
  80041f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800425:	50                   	push   %eax
  800426:	e8 fd 17 00 00       	call   801c28 <sys_utilities>
  80042b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80042e:	83 ec 08             	sub    $0x8,%esp
  800431:	ff 75 dc             	pushl  -0x24(%ebp)
  800434:	68 34 25 80 00       	push   $0x802534
  800439:	e8 1e 04 00 00       	call   80085c <cprintf>
  80043e:	83 c4 10             	add    $0x10,%esp
  800441:	eb 59                	jmp    80049c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800443:	a1 20 30 80 00       	mov    0x803020,%eax
  800448:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80044e:	a1 20 30 80 00       	mov    0x803020,%eax
  800453:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800459:	83 ec 04             	sub    $0x4,%esp
  80045c:	52                   	push   %edx
  80045d:	50                   	push   %eax
  80045e:	68 58 25 80 00       	push   $0x802558
  800463:	e8 f4 03 00 00       	call   80085c <cprintf>
  800468:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80046b:	a1 20 30 80 00       	mov    0x803020,%eax
  800470:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800476:	a1 20 30 80 00       	mov    0x803020,%eax
  80047b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800481:	a1 20 30 80 00       	mov    0x803020,%eax
  800486:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80048c:	51                   	push   %ecx
  80048d:	52                   	push   %edx
  80048e:	50                   	push   %eax
  80048f:	68 84 25 80 00       	push   $0x802584
  800494:	e8 c3 03 00 00       	call   80085c <cprintf>
  800499:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80049c:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8004a7:	83 ec 08             	sub    $0x8,%esp
  8004aa:	50                   	push   %eax
  8004ab:	68 e1 25 80 00       	push   $0x8025e1
  8004b0:	e8 a7 03 00 00       	call   80085c <cprintf>
  8004b5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8004b8:	83 ec 0c             	sub    $0xc,%esp
  8004bb:	68 fa 25 80 00       	push   $0x8025fa
  8004c0:	e8 97 03 00 00       	call   80085c <cprintf>
  8004c5:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004c8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004cf:	eb 28                	jmp    8004f9 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004d1:	a1 20 30 80 00       	mov    0x803020,%eax
  8004d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004d9:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004df:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8004e2:	83 ec 04             	sub    $0x4,%esp
  8004e5:	50                   	push   %eax
  8004e6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004e9:	68 16 26 80 00       	push   $0x802616
  8004ee:	e8 69 03 00 00       	call   80085c <cprintf>
  8004f3:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004f6:	ff 45 e4             	incl   -0x1c(%ebp)
  8004f9:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004fd:	7e d2                	jle    8004d1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004ff:	83 ec 0c             	sub    $0xc,%esp
  800502:	68 25 26 80 00       	push   $0x802625
  800507:	e8 50 03 00 00       	call   80085c <cprintf>
  80050c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80050f:	a1 20 30 80 00       	mov    0x803020,%eax
  800514:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80051a:	83 ec 08             	sub    $0x8,%esp
  80051d:	50                   	push   %eax
  80051e:	68 2c 26 80 00       	push   $0x80262c
  800523:	e8 34 03 00 00       	call   80085c <cprintf>
  800528:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80052b:	a1 20 30 80 00       	mov    0x803020,%eax
  800530:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800536:	83 ec 08             	sub    $0x8,%esp
  800539:	50                   	push   %eax
  80053a:	68 4c 26 80 00       	push   $0x80264c
  80053f:	e8 18 03 00 00       	call   80085c <cprintf>
  800544:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800547:	83 ec 0c             	sub    $0xc,%esp
  80054a:	68 0c 25 80 00       	push   $0x80250c
  80054f:	e8 08 03 00 00       	call   80085c <cprintf>
  800554:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800557:	e8 6e 12 00 00       	call   8017ca <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80055c:	e8 1f 00 00 00       	call   800580 <exit>
}
  800561:	90                   	nop
  800562:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800565:	5b                   	pop    %ebx
  800566:	5e                   	pop    %esi
  800567:	5f                   	pop    %edi
  800568:	5d                   	pop    %ebp
  800569:	c3                   	ret    

0080056a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80056a:	55                   	push   %ebp
  80056b:	89 e5                	mov    %esp,%ebp
  80056d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800570:	83 ec 0c             	sub    $0xc,%esp
  800573:	6a 00                	push   $0x0
  800575:	e8 7a 14 00 00       	call   8019f4 <sys_destroy_env>
  80057a:	83 c4 10             	add    $0x10,%esp
}
  80057d:	90                   	nop
  80057e:	c9                   	leave  
  80057f:	c3                   	ret    

00800580 <exit>:

void
exit(void)
{
  800580:	55                   	push   %ebp
  800581:	89 e5                	mov    %esp,%ebp
  800583:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800586:	e8 cf 14 00 00       	call   801a5a <sys_exit_env>
}
  80058b:	90                   	nop
  80058c:	c9                   	leave  
  80058d:	c3                   	ret    

0080058e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80058e:	55                   	push   %ebp
  80058f:	89 e5                	mov    %esp,%ebp
  800591:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800594:	8d 45 10             	lea    0x10(%ebp),%eax
  800597:	83 c0 04             	add    $0x4,%eax
  80059a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80059d:	a1 28 31 80 00       	mov    0x803128,%eax
  8005a2:	85 c0                	test   %eax,%eax
  8005a4:	74 16                	je     8005bc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8005a6:	a1 28 31 80 00       	mov    0x803128,%eax
  8005ab:	83 ec 08             	sub    $0x8,%esp
  8005ae:	50                   	push   %eax
  8005af:	68 38 27 80 00       	push   $0x802738
  8005b4:	e8 a3 02 00 00       	call   80085c <cprintf>
  8005b9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8005bc:	a1 04 30 80 00       	mov    0x803004,%eax
  8005c1:	83 ec 0c             	sub    $0xc,%esp
  8005c4:	ff 75 0c             	pushl  0xc(%ebp)
  8005c7:	ff 75 08             	pushl  0x8(%ebp)
  8005ca:	50                   	push   %eax
  8005cb:	68 40 27 80 00       	push   $0x802740
  8005d0:	6a 74                	push   $0x74
  8005d2:	e8 b2 02 00 00       	call   800889 <cprintf_colored>
  8005d7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8005da:	8b 45 10             	mov    0x10(%ebp),%eax
  8005dd:	83 ec 08             	sub    $0x8,%esp
  8005e0:	ff 75 f4             	pushl  -0xc(%ebp)
  8005e3:	50                   	push   %eax
  8005e4:	e8 04 02 00 00       	call   8007ed <vcprintf>
  8005e9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005ec:	83 ec 08             	sub    $0x8,%esp
  8005ef:	6a 00                	push   $0x0
  8005f1:	68 68 27 80 00       	push   $0x802768
  8005f6:	e8 f2 01 00 00       	call   8007ed <vcprintf>
  8005fb:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005fe:	e8 7d ff ff ff       	call   800580 <exit>

	// should not return here
	while (1) ;
  800603:	eb fe                	jmp    800603 <_panic+0x75>

00800605 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800605:	55                   	push   %ebp
  800606:	89 e5                	mov    %esp,%ebp
  800608:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80060b:	a1 20 30 80 00       	mov    0x803020,%eax
  800610:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800616:	8b 45 0c             	mov    0xc(%ebp),%eax
  800619:	39 c2                	cmp    %eax,%edx
  80061b:	74 14                	je     800631 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80061d:	83 ec 04             	sub    $0x4,%esp
  800620:	68 6c 27 80 00       	push   $0x80276c
  800625:	6a 26                	push   $0x26
  800627:	68 b8 27 80 00       	push   $0x8027b8
  80062c:	e8 5d ff ff ff       	call   80058e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800631:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800638:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80063f:	e9 c5 00 00 00       	jmp    800709 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800644:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800647:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80064e:	8b 45 08             	mov    0x8(%ebp),%eax
  800651:	01 d0                	add    %edx,%eax
  800653:	8b 00                	mov    (%eax),%eax
  800655:	85 c0                	test   %eax,%eax
  800657:	75 08                	jne    800661 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800659:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80065c:	e9 a5 00 00 00       	jmp    800706 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800661:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800668:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80066f:	eb 69                	jmp    8006da <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800671:	a1 20 30 80 00       	mov    0x803020,%eax
  800676:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80067c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80067f:	89 d0                	mov    %edx,%eax
  800681:	01 c0                	add    %eax,%eax
  800683:	01 d0                	add    %edx,%eax
  800685:	c1 e0 03             	shl    $0x3,%eax
  800688:	01 c8                	add    %ecx,%eax
  80068a:	8a 40 04             	mov    0x4(%eax),%al
  80068d:	84 c0                	test   %al,%al
  80068f:	75 46                	jne    8006d7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800691:	a1 20 30 80 00       	mov    0x803020,%eax
  800696:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80069c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80069f:	89 d0                	mov    %edx,%eax
  8006a1:	01 c0                	add    %eax,%eax
  8006a3:	01 d0                	add    %edx,%eax
  8006a5:	c1 e0 03             	shl    $0x3,%eax
  8006a8:	01 c8                	add    %ecx,%eax
  8006aa:	8b 00                	mov    (%eax),%eax
  8006ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8006af:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8006b2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8006b7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8006b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006bc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8006c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c6:	01 c8                	add    %ecx,%eax
  8006c8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8006ca:	39 c2                	cmp    %eax,%edx
  8006cc:	75 09                	jne    8006d7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8006ce:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8006d5:	eb 15                	jmp    8006ec <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006d7:	ff 45 e8             	incl   -0x18(%ebp)
  8006da:	a1 20 30 80 00       	mov    0x803020,%eax
  8006df:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006e5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006e8:	39 c2                	cmp    %eax,%edx
  8006ea:	77 85                	ja     800671 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006ec:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006f0:	75 14                	jne    800706 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006f2:	83 ec 04             	sub    $0x4,%esp
  8006f5:	68 c4 27 80 00       	push   $0x8027c4
  8006fa:	6a 3a                	push   $0x3a
  8006fc:	68 b8 27 80 00       	push   $0x8027b8
  800701:	e8 88 fe ff ff       	call   80058e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800706:	ff 45 f0             	incl   -0x10(%ebp)
  800709:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80070c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80070f:	0f 8c 2f ff ff ff    	jl     800644 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800715:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80071c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800723:	eb 26                	jmp    80074b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800725:	a1 20 30 80 00       	mov    0x803020,%eax
  80072a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800730:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800733:	89 d0                	mov    %edx,%eax
  800735:	01 c0                	add    %eax,%eax
  800737:	01 d0                	add    %edx,%eax
  800739:	c1 e0 03             	shl    $0x3,%eax
  80073c:	01 c8                	add    %ecx,%eax
  80073e:	8a 40 04             	mov    0x4(%eax),%al
  800741:	3c 01                	cmp    $0x1,%al
  800743:	75 03                	jne    800748 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800745:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800748:	ff 45 e0             	incl   -0x20(%ebp)
  80074b:	a1 20 30 80 00       	mov    0x803020,%eax
  800750:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800756:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800759:	39 c2                	cmp    %eax,%edx
  80075b:	77 c8                	ja     800725 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80075d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800760:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800763:	74 14                	je     800779 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800765:	83 ec 04             	sub    $0x4,%esp
  800768:	68 18 28 80 00       	push   $0x802818
  80076d:	6a 44                	push   $0x44
  80076f:	68 b8 27 80 00       	push   $0x8027b8
  800774:	e8 15 fe ff ff       	call   80058e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800779:	90                   	nop
  80077a:	c9                   	leave  
  80077b:	c3                   	ret    

0080077c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80077c:	55                   	push   %ebp
  80077d:	89 e5                	mov    %esp,%ebp
  80077f:	53                   	push   %ebx
  800780:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800783:	8b 45 0c             	mov    0xc(%ebp),%eax
  800786:	8b 00                	mov    (%eax),%eax
  800788:	8d 48 01             	lea    0x1(%eax),%ecx
  80078b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80078e:	89 0a                	mov    %ecx,(%edx)
  800790:	8b 55 08             	mov    0x8(%ebp),%edx
  800793:	88 d1                	mov    %dl,%cl
  800795:	8b 55 0c             	mov    0xc(%ebp),%edx
  800798:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80079c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80079f:	8b 00                	mov    (%eax),%eax
  8007a1:	3d ff 00 00 00       	cmp    $0xff,%eax
  8007a6:	75 30                	jne    8007d8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8007a8:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007ae:	a0 40 30 80 00       	mov    0x803040,%al
  8007b3:	0f b6 c0             	movzbl %al,%eax
  8007b6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007b9:	8b 09                	mov    (%ecx),%ecx
  8007bb:	89 cb                	mov    %ecx,%ebx
  8007bd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007c0:	83 c1 08             	add    $0x8,%ecx
  8007c3:	52                   	push   %edx
  8007c4:	50                   	push   %eax
  8007c5:	53                   	push   %ebx
  8007c6:	51                   	push   %ecx
  8007c7:	e8 a0 0f 00 00       	call   80176c <sys_cputs>
  8007cc:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8007cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007d2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8007d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007db:	8b 40 04             	mov    0x4(%eax),%eax
  8007de:	8d 50 01             	lea    0x1(%eax),%edx
  8007e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007e4:	89 50 04             	mov    %edx,0x4(%eax)
}
  8007e7:	90                   	nop
  8007e8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007eb:	c9                   	leave  
  8007ec:	c3                   	ret    

008007ed <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007ed:	55                   	push   %ebp
  8007ee:	89 e5                	mov    %esp,%ebp
  8007f0:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007f6:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007fd:	00 00 00 
	b.cnt = 0;
  800800:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800807:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80080a:	ff 75 0c             	pushl  0xc(%ebp)
  80080d:	ff 75 08             	pushl  0x8(%ebp)
  800810:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800816:	50                   	push   %eax
  800817:	68 7c 07 80 00       	push   $0x80077c
  80081c:	e8 5a 02 00 00       	call   800a7b <vprintfmt>
  800821:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800824:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80082a:	a0 40 30 80 00       	mov    0x803040,%al
  80082f:	0f b6 c0             	movzbl %al,%eax
  800832:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800838:	52                   	push   %edx
  800839:	50                   	push   %eax
  80083a:	51                   	push   %ecx
  80083b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800841:	83 c0 08             	add    $0x8,%eax
  800844:	50                   	push   %eax
  800845:	e8 22 0f 00 00       	call   80176c <sys_cputs>
  80084a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80084d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800854:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80085a:	c9                   	leave  
  80085b:	c3                   	ret    

0080085c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80085c:	55                   	push   %ebp
  80085d:	89 e5                	mov    %esp,%ebp
  80085f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800862:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800869:	8d 45 0c             	lea    0xc(%ebp),%eax
  80086c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80086f:	8b 45 08             	mov    0x8(%ebp),%eax
  800872:	83 ec 08             	sub    $0x8,%esp
  800875:	ff 75 f4             	pushl  -0xc(%ebp)
  800878:	50                   	push   %eax
  800879:	e8 6f ff ff ff       	call   8007ed <vcprintf>
  80087e:	83 c4 10             	add    $0x10,%esp
  800881:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800884:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800887:	c9                   	leave  
  800888:	c3                   	ret    

00800889 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800889:	55                   	push   %ebp
  80088a:	89 e5                	mov    %esp,%ebp
  80088c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80088f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800896:	8b 45 08             	mov    0x8(%ebp),%eax
  800899:	c1 e0 08             	shl    $0x8,%eax
  80089c:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8008a1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008a4:	83 c0 04             	add    $0x4,%eax
  8008a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8008aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008ad:	83 ec 08             	sub    $0x8,%esp
  8008b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8008b3:	50                   	push   %eax
  8008b4:	e8 34 ff ff ff       	call   8007ed <vcprintf>
  8008b9:	83 c4 10             	add    $0x10,%esp
  8008bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8008bf:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8008c6:	07 00 00 

	return cnt;
  8008c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008cc:	c9                   	leave  
  8008cd:	c3                   	ret    

008008ce <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8008ce:	55                   	push   %ebp
  8008cf:	89 e5                	mov    %esp,%ebp
  8008d1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8008d4:	e8 d7 0e 00 00       	call   8017b0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8008d9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8008df:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e2:	83 ec 08             	sub    $0x8,%esp
  8008e5:	ff 75 f4             	pushl  -0xc(%ebp)
  8008e8:	50                   	push   %eax
  8008e9:	e8 ff fe ff ff       	call   8007ed <vcprintf>
  8008ee:	83 c4 10             	add    $0x10,%esp
  8008f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008f4:	e8 d1 0e 00 00       	call   8017ca <sys_unlock_cons>
	return cnt;
  8008f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008fc:	c9                   	leave  
  8008fd:	c3                   	ret    

008008fe <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008fe:	55                   	push   %ebp
  8008ff:	89 e5                	mov    %esp,%ebp
  800901:	53                   	push   %ebx
  800902:	83 ec 14             	sub    $0x14,%esp
  800905:	8b 45 10             	mov    0x10(%ebp),%eax
  800908:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80090b:	8b 45 14             	mov    0x14(%ebp),%eax
  80090e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800911:	8b 45 18             	mov    0x18(%ebp),%eax
  800914:	ba 00 00 00 00       	mov    $0x0,%edx
  800919:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80091c:	77 55                	ja     800973 <printnum+0x75>
  80091e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800921:	72 05                	jb     800928 <printnum+0x2a>
  800923:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800926:	77 4b                	ja     800973 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800928:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80092b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80092e:	8b 45 18             	mov    0x18(%ebp),%eax
  800931:	ba 00 00 00 00       	mov    $0x0,%edx
  800936:	52                   	push   %edx
  800937:	50                   	push   %eax
  800938:	ff 75 f4             	pushl  -0xc(%ebp)
  80093b:	ff 75 f0             	pushl  -0x10(%ebp)
  80093e:	e8 31 17 00 00       	call   802074 <__udivdi3>
  800943:	83 c4 10             	add    $0x10,%esp
  800946:	83 ec 04             	sub    $0x4,%esp
  800949:	ff 75 20             	pushl  0x20(%ebp)
  80094c:	53                   	push   %ebx
  80094d:	ff 75 18             	pushl  0x18(%ebp)
  800950:	52                   	push   %edx
  800951:	50                   	push   %eax
  800952:	ff 75 0c             	pushl  0xc(%ebp)
  800955:	ff 75 08             	pushl  0x8(%ebp)
  800958:	e8 a1 ff ff ff       	call   8008fe <printnum>
  80095d:	83 c4 20             	add    $0x20,%esp
  800960:	eb 1a                	jmp    80097c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800962:	83 ec 08             	sub    $0x8,%esp
  800965:	ff 75 0c             	pushl  0xc(%ebp)
  800968:	ff 75 20             	pushl  0x20(%ebp)
  80096b:	8b 45 08             	mov    0x8(%ebp),%eax
  80096e:	ff d0                	call   *%eax
  800970:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800973:	ff 4d 1c             	decl   0x1c(%ebp)
  800976:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80097a:	7f e6                	jg     800962 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80097c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80097f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800984:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800987:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80098a:	53                   	push   %ebx
  80098b:	51                   	push   %ecx
  80098c:	52                   	push   %edx
  80098d:	50                   	push   %eax
  80098e:	e8 f1 17 00 00       	call   802184 <__umoddi3>
  800993:	83 c4 10             	add    $0x10,%esp
  800996:	05 94 2a 80 00       	add    $0x802a94,%eax
  80099b:	8a 00                	mov    (%eax),%al
  80099d:	0f be c0             	movsbl %al,%eax
  8009a0:	83 ec 08             	sub    $0x8,%esp
  8009a3:	ff 75 0c             	pushl  0xc(%ebp)
  8009a6:	50                   	push   %eax
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	ff d0                	call   *%eax
  8009ac:	83 c4 10             	add    $0x10,%esp
}
  8009af:	90                   	nop
  8009b0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8009b3:	c9                   	leave  
  8009b4:	c3                   	ret    

008009b5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8009b5:	55                   	push   %ebp
  8009b6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009b8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009bc:	7e 1c                	jle    8009da <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8009be:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c1:	8b 00                	mov    (%eax),%eax
  8009c3:	8d 50 08             	lea    0x8(%eax),%edx
  8009c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c9:	89 10                	mov    %edx,(%eax)
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	8b 00                	mov    (%eax),%eax
  8009d0:	83 e8 08             	sub    $0x8,%eax
  8009d3:	8b 50 04             	mov    0x4(%eax),%edx
  8009d6:	8b 00                	mov    (%eax),%eax
  8009d8:	eb 40                	jmp    800a1a <getuint+0x65>
	else if (lflag)
  8009da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009de:	74 1e                	je     8009fe <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8009e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e3:	8b 00                	mov    (%eax),%eax
  8009e5:	8d 50 04             	lea    0x4(%eax),%edx
  8009e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009eb:	89 10                	mov    %edx,(%eax)
  8009ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f0:	8b 00                	mov    (%eax),%eax
  8009f2:	83 e8 04             	sub    $0x4,%eax
  8009f5:	8b 00                	mov    (%eax),%eax
  8009f7:	ba 00 00 00 00       	mov    $0x0,%edx
  8009fc:	eb 1c                	jmp    800a1a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800a01:	8b 00                	mov    (%eax),%eax
  800a03:	8d 50 04             	lea    0x4(%eax),%edx
  800a06:	8b 45 08             	mov    0x8(%ebp),%eax
  800a09:	89 10                	mov    %edx,(%eax)
  800a0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0e:	8b 00                	mov    (%eax),%eax
  800a10:	83 e8 04             	sub    $0x4,%eax
  800a13:	8b 00                	mov    (%eax),%eax
  800a15:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800a1a:	5d                   	pop    %ebp
  800a1b:	c3                   	ret    

00800a1c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800a1c:	55                   	push   %ebp
  800a1d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a1f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a23:	7e 1c                	jle    800a41 <getint+0x25>
		return va_arg(*ap, long long);
  800a25:	8b 45 08             	mov    0x8(%ebp),%eax
  800a28:	8b 00                	mov    (%eax),%eax
  800a2a:	8d 50 08             	lea    0x8(%eax),%edx
  800a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a30:	89 10                	mov    %edx,(%eax)
  800a32:	8b 45 08             	mov    0x8(%ebp),%eax
  800a35:	8b 00                	mov    (%eax),%eax
  800a37:	83 e8 08             	sub    $0x8,%eax
  800a3a:	8b 50 04             	mov    0x4(%eax),%edx
  800a3d:	8b 00                	mov    (%eax),%eax
  800a3f:	eb 38                	jmp    800a79 <getint+0x5d>
	else if (lflag)
  800a41:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a45:	74 1a                	je     800a61 <getint+0x45>
		return va_arg(*ap, long);
  800a47:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4a:	8b 00                	mov    (%eax),%eax
  800a4c:	8d 50 04             	lea    0x4(%eax),%edx
  800a4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a52:	89 10                	mov    %edx,(%eax)
  800a54:	8b 45 08             	mov    0x8(%ebp),%eax
  800a57:	8b 00                	mov    (%eax),%eax
  800a59:	83 e8 04             	sub    $0x4,%eax
  800a5c:	8b 00                	mov    (%eax),%eax
  800a5e:	99                   	cltd   
  800a5f:	eb 18                	jmp    800a79 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a61:	8b 45 08             	mov    0x8(%ebp),%eax
  800a64:	8b 00                	mov    (%eax),%eax
  800a66:	8d 50 04             	lea    0x4(%eax),%edx
  800a69:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6c:	89 10                	mov    %edx,(%eax)
  800a6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a71:	8b 00                	mov    (%eax),%eax
  800a73:	83 e8 04             	sub    $0x4,%eax
  800a76:	8b 00                	mov    (%eax),%eax
  800a78:	99                   	cltd   
}
  800a79:	5d                   	pop    %ebp
  800a7a:	c3                   	ret    

00800a7b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a7b:	55                   	push   %ebp
  800a7c:	89 e5                	mov    %esp,%ebp
  800a7e:	56                   	push   %esi
  800a7f:	53                   	push   %ebx
  800a80:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a83:	eb 17                	jmp    800a9c <vprintfmt+0x21>
			if (ch == '\0')
  800a85:	85 db                	test   %ebx,%ebx
  800a87:	0f 84 c1 03 00 00    	je     800e4e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a8d:	83 ec 08             	sub    $0x8,%esp
  800a90:	ff 75 0c             	pushl  0xc(%ebp)
  800a93:	53                   	push   %ebx
  800a94:	8b 45 08             	mov    0x8(%ebp),%eax
  800a97:	ff d0                	call   *%eax
  800a99:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a9c:	8b 45 10             	mov    0x10(%ebp),%eax
  800a9f:	8d 50 01             	lea    0x1(%eax),%edx
  800aa2:	89 55 10             	mov    %edx,0x10(%ebp)
  800aa5:	8a 00                	mov    (%eax),%al
  800aa7:	0f b6 d8             	movzbl %al,%ebx
  800aaa:	83 fb 25             	cmp    $0x25,%ebx
  800aad:	75 d6                	jne    800a85 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800aaf:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ab3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800aba:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ac1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ac8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800acf:	8b 45 10             	mov    0x10(%ebp),%eax
  800ad2:	8d 50 01             	lea    0x1(%eax),%edx
  800ad5:	89 55 10             	mov    %edx,0x10(%ebp)
  800ad8:	8a 00                	mov    (%eax),%al
  800ada:	0f b6 d8             	movzbl %al,%ebx
  800add:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ae0:	83 f8 5b             	cmp    $0x5b,%eax
  800ae3:	0f 87 3d 03 00 00    	ja     800e26 <vprintfmt+0x3ab>
  800ae9:	8b 04 85 b8 2a 80 00 	mov    0x802ab8(,%eax,4),%eax
  800af0:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800af2:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800af6:	eb d7                	jmp    800acf <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800af8:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800afc:	eb d1                	jmp    800acf <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800afe:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800b05:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b08:	89 d0                	mov    %edx,%eax
  800b0a:	c1 e0 02             	shl    $0x2,%eax
  800b0d:	01 d0                	add    %edx,%eax
  800b0f:	01 c0                	add    %eax,%eax
  800b11:	01 d8                	add    %ebx,%eax
  800b13:	83 e8 30             	sub    $0x30,%eax
  800b16:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800b19:	8b 45 10             	mov    0x10(%ebp),%eax
  800b1c:	8a 00                	mov    (%eax),%al
  800b1e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800b21:	83 fb 2f             	cmp    $0x2f,%ebx
  800b24:	7e 3e                	jle    800b64 <vprintfmt+0xe9>
  800b26:	83 fb 39             	cmp    $0x39,%ebx
  800b29:	7f 39                	jg     800b64 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b2b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800b2e:	eb d5                	jmp    800b05 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800b30:	8b 45 14             	mov    0x14(%ebp),%eax
  800b33:	83 c0 04             	add    $0x4,%eax
  800b36:	89 45 14             	mov    %eax,0x14(%ebp)
  800b39:	8b 45 14             	mov    0x14(%ebp),%eax
  800b3c:	83 e8 04             	sub    $0x4,%eax
  800b3f:	8b 00                	mov    (%eax),%eax
  800b41:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800b44:	eb 1f                	jmp    800b65 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800b46:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b4a:	79 83                	jns    800acf <vprintfmt+0x54>
				width = 0;
  800b4c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b53:	e9 77 ff ff ff       	jmp    800acf <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b58:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b5f:	e9 6b ff ff ff       	jmp    800acf <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b64:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b65:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b69:	0f 89 60 ff ff ff    	jns    800acf <vprintfmt+0x54>
				width = precision, precision = -1;
  800b6f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b72:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b75:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b7c:	e9 4e ff ff ff       	jmp    800acf <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b81:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b84:	e9 46 ff ff ff       	jmp    800acf <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b89:	8b 45 14             	mov    0x14(%ebp),%eax
  800b8c:	83 c0 04             	add    $0x4,%eax
  800b8f:	89 45 14             	mov    %eax,0x14(%ebp)
  800b92:	8b 45 14             	mov    0x14(%ebp),%eax
  800b95:	83 e8 04             	sub    $0x4,%eax
  800b98:	8b 00                	mov    (%eax),%eax
  800b9a:	83 ec 08             	sub    $0x8,%esp
  800b9d:	ff 75 0c             	pushl  0xc(%ebp)
  800ba0:	50                   	push   %eax
  800ba1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba4:	ff d0                	call   *%eax
  800ba6:	83 c4 10             	add    $0x10,%esp
			break;
  800ba9:	e9 9b 02 00 00       	jmp    800e49 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800bae:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb1:	83 c0 04             	add    $0x4,%eax
  800bb4:	89 45 14             	mov    %eax,0x14(%ebp)
  800bb7:	8b 45 14             	mov    0x14(%ebp),%eax
  800bba:	83 e8 04             	sub    $0x4,%eax
  800bbd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800bbf:	85 db                	test   %ebx,%ebx
  800bc1:	79 02                	jns    800bc5 <vprintfmt+0x14a>
				err = -err;
  800bc3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800bc5:	83 fb 64             	cmp    $0x64,%ebx
  800bc8:	7f 0b                	jg     800bd5 <vprintfmt+0x15a>
  800bca:	8b 34 9d 00 29 80 00 	mov    0x802900(,%ebx,4),%esi
  800bd1:	85 f6                	test   %esi,%esi
  800bd3:	75 19                	jne    800bee <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800bd5:	53                   	push   %ebx
  800bd6:	68 a5 2a 80 00       	push   $0x802aa5
  800bdb:	ff 75 0c             	pushl  0xc(%ebp)
  800bde:	ff 75 08             	pushl  0x8(%ebp)
  800be1:	e8 70 02 00 00       	call   800e56 <printfmt>
  800be6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800be9:	e9 5b 02 00 00       	jmp    800e49 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800bee:	56                   	push   %esi
  800bef:	68 ae 2a 80 00       	push   $0x802aae
  800bf4:	ff 75 0c             	pushl  0xc(%ebp)
  800bf7:	ff 75 08             	pushl  0x8(%ebp)
  800bfa:	e8 57 02 00 00       	call   800e56 <printfmt>
  800bff:	83 c4 10             	add    $0x10,%esp
			break;
  800c02:	e9 42 02 00 00       	jmp    800e49 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800c07:	8b 45 14             	mov    0x14(%ebp),%eax
  800c0a:	83 c0 04             	add    $0x4,%eax
  800c0d:	89 45 14             	mov    %eax,0x14(%ebp)
  800c10:	8b 45 14             	mov    0x14(%ebp),%eax
  800c13:	83 e8 04             	sub    $0x4,%eax
  800c16:	8b 30                	mov    (%eax),%esi
  800c18:	85 f6                	test   %esi,%esi
  800c1a:	75 05                	jne    800c21 <vprintfmt+0x1a6>
				p = "(null)";
  800c1c:	be b1 2a 80 00       	mov    $0x802ab1,%esi
			if (width > 0 && padc != '-')
  800c21:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c25:	7e 6d                	jle    800c94 <vprintfmt+0x219>
  800c27:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800c2b:	74 67                	je     800c94 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800c2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c30:	83 ec 08             	sub    $0x8,%esp
  800c33:	50                   	push   %eax
  800c34:	56                   	push   %esi
  800c35:	e8 1e 03 00 00       	call   800f58 <strnlen>
  800c3a:	83 c4 10             	add    $0x10,%esp
  800c3d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800c40:	eb 16                	jmp    800c58 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800c42:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800c46:	83 ec 08             	sub    $0x8,%esp
  800c49:	ff 75 0c             	pushl  0xc(%ebp)
  800c4c:	50                   	push   %eax
  800c4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c50:	ff d0                	call   *%eax
  800c52:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c55:	ff 4d e4             	decl   -0x1c(%ebp)
  800c58:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c5c:	7f e4                	jg     800c42 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c5e:	eb 34                	jmp    800c94 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c60:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c64:	74 1c                	je     800c82 <vprintfmt+0x207>
  800c66:	83 fb 1f             	cmp    $0x1f,%ebx
  800c69:	7e 05                	jle    800c70 <vprintfmt+0x1f5>
  800c6b:	83 fb 7e             	cmp    $0x7e,%ebx
  800c6e:	7e 12                	jle    800c82 <vprintfmt+0x207>
					putch('?', putdat);
  800c70:	83 ec 08             	sub    $0x8,%esp
  800c73:	ff 75 0c             	pushl  0xc(%ebp)
  800c76:	6a 3f                	push   $0x3f
  800c78:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7b:	ff d0                	call   *%eax
  800c7d:	83 c4 10             	add    $0x10,%esp
  800c80:	eb 0f                	jmp    800c91 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c82:	83 ec 08             	sub    $0x8,%esp
  800c85:	ff 75 0c             	pushl  0xc(%ebp)
  800c88:	53                   	push   %ebx
  800c89:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8c:	ff d0                	call   *%eax
  800c8e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c91:	ff 4d e4             	decl   -0x1c(%ebp)
  800c94:	89 f0                	mov    %esi,%eax
  800c96:	8d 70 01             	lea    0x1(%eax),%esi
  800c99:	8a 00                	mov    (%eax),%al
  800c9b:	0f be d8             	movsbl %al,%ebx
  800c9e:	85 db                	test   %ebx,%ebx
  800ca0:	74 24                	je     800cc6 <vprintfmt+0x24b>
  800ca2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ca6:	78 b8                	js     800c60 <vprintfmt+0x1e5>
  800ca8:	ff 4d e0             	decl   -0x20(%ebp)
  800cab:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800caf:	79 af                	jns    800c60 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800cb1:	eb 13                	jmp    800cc6 <vprintfmt+0x24b>
				putch(' ', putdat);
  800cb3:	83 ec 08             	sub    $0x8,%esp
  800cb6:	ff 75 0c             	pushl  0xc(%ebp)
  800cb9:	6a 20                	push   $0x20
  800cbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbe:	ff d0                	call   *%eax
  800cc0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800cc3:	ff 4d e4             	decl   -0x1c(%ebp)
  800cc6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cca:	7f e7                	jg     800cb3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ccc:	e9 78 01 00 00       	jmp    800e49 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800cd1:	83 ec 08             	sub    $0x8,%esp
  800cd4:	ff 75 e8             	pushl  -0x18(%ebp)
  800cd7:	8d 45 14             	lea    0x14(%ebp),%eax
  800cda:	50                   	push   %eax
  800cdb:	e8 3c fd ff ff       	call   800a1c <getint>
  800ce0:	83 c4 10             	add    $0x10,%esp
  800ce3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ce9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cef:	85 d2                	test   %edx,%edx
  800cf1:	79 23                	jns    800d16 <vprintfmt+0x29b>
				putch('-', putdat);
  800cf3:	83 ec 08             	sub    $0x8,%esp
  800cf6:	ff 75 0c             	pushl  0xc(%ebp)
  800cf9:	6a 2d                	push   $0x2d
  800cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfe:	ff d0                	call   *%eax
  800d00:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800d03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d06:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d09:	f7 d8                	neg    %eax
  800d0b:	83 d2 00             	adc    $0x0,%edx
  800d0e:	f7 da                	neg    %edx
  800d10:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d13:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800d16:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d1d:	e9 bc 00 00 00       	jmp    800dde <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800d22:	83 ec 08             	sub    $0x8,%esp
  800d25:	ff 75 e8             	pushl  -0x18(%ebp)
  800d28:	8d 45 14             	lea    0x14(%ebp),%eax
  800d2b:	50                   	push   %eax
  800d2c:	e8 84 fc ff ff       	call   8009b5 <getuint>
  800d31:	83 c4 10             	add    $0x10,%esp
  800d34:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d37:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800d3a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d41:	e9 98 00 00 00       	jmp    800dde <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800d46:	83 ec 08             	sub    $0x8,%esp
  800d49:	ff 75 0c             	pushl  0xc(%ebp)
  800d4c:	6a 58                	push   $0x58
  800d4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d51:	ff d0                	call   *%eax
  800d53:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d56:	83 ec 08             	sub    $0x8,%esp
  800d59:	ff 75 0c             	pushl  0xc(%ebp)
  800d5c:	6a 58                	push   $0x58
  800d5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d61:	ff d0                	call   *%eax
  800d63:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d66:	83 ec 08             	sub    $0x8,%esp
  800d69:	ff 75 0c             	pushl  0xc(%ebp)
  800d6c:	6a 58                	push   $0x58
  800d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d71:	ff d0                	call   *%eax
  800d73:	83 c4 10             	add    $0x10,%esp
			break;
  800d76:	e9 ce 00 00 00       	jmp    800e49 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d7b:	83 ec 08             	sub    $0x8,%esp
  800d7e:	ff 75 0c             	pushl  0xc(%ebp)
  800d81:	6a 30                	push   $0x30
  800d83:	8b 45 08             	mov    0x8(%ebp),%eax
  800d86:	ff d0                	call   *%eax
  800d88:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d8b:	83 ec 08             	sub    $0x8,%esp
  800d8e:	ff 75 0c             	pushl  0xc(%ebp)
  800d91:	6a 78                	push   $0x78
  800d93:	8b 45 08             	mov    0x8(%ebp),%eax
  800d96:	ff d0                	call   *%eax
  800d98:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d9b:	8b 45 14             	mov    0x14(%ebp),%eax
  800d9e:	83 c0 04             	add    $0x4,%eax
  800da1:	89 45 14             	mov    %eax,0x14(%ebp)
  800da4:	8b 45 14             	mov    0x14(%ebp),%eax
  800da7:	83 e8 04             	sub    $0x4,%eax
  800daa:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800dac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800daf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800db6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800dbd:	eb 1f                	jmp    800dde <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800dbf:	83 ec 08             	sub    $0x8,%esp
  800dc2:	ff 75 e8             	pushl  -0x18(%ebp)
  800dc5:	8d 45 14             	lea    0x14(%ebp),%eax
  800dc8:	50                   	push   %eax
  800dc9:	e8 e7 fb ff ff       	call   8009b5 <getuint>
  800dce:	83 c4 10             	add    $0x10,%esp
  800dd1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dd4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800dd7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800dde:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800de2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800de5:	83 ec 04             	sub    $0x4,%esp
  800de8:	52                   	push   %edx
  800de9:	ff 75 e4             	pushl  -0x1c(%ebp)
  800dec:	50                   	push   %eax
  800ded:	ff 75 f4             	pushl  -0xc(%ebp)
  800df0:	ff 75 f0             	pushl  -0x10(%ebp)
  800df3:	ff 75 0c             	pushl  0xc(%ebp)
  800df6:	ff 75 08             	pushl  0x8(%ebp)
  800df9:	e8 00 fb ff ff       	call   8008fe <printnum>
  800dfe:	83 c4 20             	add    $0x20,%esp
			break;
  800e01:	eb 46                	jmp    800e49 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800e03:	83 ec 08             	sub    $0x8,%esp
  800e06:	ff 75 0c             	pushl  0xc(%ebp)
  800e09:	53                   	push   %ebx
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	ff d0                	call   *%eax
  800e0f:	83 c4 10             	add    $0x10,%esp
			break;
  800e12:	eb 35                	jmp    800e49 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800e14:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800e1b:	eb 2c                	jmp    800e49 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800e1d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800e24:	eb 23                	jmp    800e49 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800e26:	83 ec 08             	sub    $0x8,%esp
  800e29:	ff 75 0c             	pushl  0xc(%ebp)
  800e2c:	6a 25                	push   $0x25
  800e2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e31:	ff d0                	call   *%eax
  800e33:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800e36:	ff 4d 10             	decl   0x10(%ebp)
  800e39:	eb 03                	jmp    800e3e <vprintfmt+0x3c3>
  800e3b:	ff 4d 10             	decl   0x10(%ebp)
  800e3e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e41:	48                   	dec    %eax
  800e42:	8a 00                	mov    (%eax),%al
  800e44:	3c 25                	cmp    $0x25,%al
  800e46:	75 f3                	jne    800e3b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800e48:	90                   	nop
		}
	}
  800e49:	e9 35 fc ff ff       	jmp    800a83 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e4e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e4f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e52:	5b                   	pop    %ebx
  800e53:	5e                   	pop    %esi
  800e54:	5d                   	pop    %ebp
  800e55:	c3                   	ret    

00800e56 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e56:	55                   	push   %ebp
  800e57:	89 e5                	mov    %esp,%ebp
  800e59:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e5c:	8d 45 10             	lea    0x10(%ebp),%eax
  800e5f:	83 c0 04             	add    $0x4,%eax
  800e62:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e65:	8b 45 10             	mov    0x10(%ebp),%eax
  800e68:	ff 75 f4             	pushl  -0xc(%ebp)
  800e6b:	50                   	push   %eax
  800e6c:	ff 75 0c             	pushl  0xc(%ebp)
  800e6f:	ff 75 08             	pushl  0x8(%ebp)
  800e72:	e8 04 fc ff ff       	call   800a7b <vprintfmt>
  800e77:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e7a:	90                   	nop
  800e7b:	c9                   	leave  
  800e7c:	c3                   	ret    

00800e7d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e7d:	55                   	push   %ebp
  800e7e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e83:	8b 40 08             	mov    0x8(%eax),%eax
  800e86:	8d 50 01             	lea    0x1(%eax),%edx
  800e89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e92:	8b 10                	mov    (%eax),%edx
  800e94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e97:	8b 40 04             	mov    0x4(%eax),%eax
  800e9a:	39 c2                	cmp    %eax,%edx
  800e9c:	73 12                	jae    800eb0 <sprintputch+0x33>
		*b->buf++ = ch;
  800e9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea1:	8b 00                	mov    (%eax),%eax
  800ea3:	8d 48 01             	lea    0x1(%eax),%ecx
  800ea6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ea9:	89 0a                	mov    %ecx,(%edx)
  800eab:	8b 55 08             	mov    0x8(%ebp),%edx
  800eae:	88 10                	mov    %dl,(%eax)
}
  800eb0:	90                   	nop
  800eb1:	5d                   	pop    %ebp
  800eb2:	c3                   	ret    

00800eb3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800eb3:	55                   	push   %ebp
  800eb4:	89 e5                	mov    %esp,%ebp
  800eb6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ebf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec8:	01 d0                	add    %edx,%eax
  800eca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ecd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ed4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ed8:	74 06                	je     800ee0 <vsnprintf+0x2d>
  800eda:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ede:	7f 07                	jg     800ee7 <vsnprintf+0x34>
		return -E_INVAL;
  800ee0:	b8 03 00 00 00       	mov    $0x3,%eax
  800ee5:	eb 20                	jmp    800f07 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ee7:	ff 75 14             	pushl  0x14(%ebp)
  800eea:	ff 75 10             	pushl  0x10(%ebp)
  800eed:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ef0:	50                   	push   %eax
  800ef1:	68 7d 0e 80 00       	push   $0x800e7d
  800ef6:	e8 80 fb ff ff       	call   800a7b <vprintfmt>
  800efb:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800efe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800f01:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800f04:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800f07:	c9                   	leave  
  800f08:	c3                   	ret    

00800f09 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800f09:	55                   	push   %ebp
  800f0a:	89 e5                	mov    %esp,%ebp
  800f0c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800f0f:	8d 45 10             	lea    0x10(%ebp),%eax
  800f12:	83 c0 04             	add    $0x4,%eax
  800f15:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800f18:	8b 45 10             	mov    0x10(%ebp),%eax
  800f1b:	ff 75 f4             	pushl  -0xc(%ebp)
  800f1e:	50                   	push   %eax
  800f1f:	ff 75 0c             	pushl  0xc(%ebp)
  800f22:	ff 75 08             	pushl  0x8(%ebp)
  800f25:	e8 89 ff ff ff       	call   800eb3 <vsnprintf>
  800f2a:	83 c4 10             	add    $0x10,%esp
  800f2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800f30:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f33:	c9                   	leave  
  800f34:	c3                   	ret    

00800f35 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800f35:	55                   	push   %ebp
  800f36:	89 e5                	mov    %esp,%ebp
  800f38:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800f3b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f42:	eb 06                	jmp    800f4a <strlen+0x15>
		n++;
  800f44:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800f47:	ff 45 08             	incl   0x8(%ebp)
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	84 c0                	test   %al,%al
  800f51:	75 f1                	jne    800f44 <strlen+0xf>
		n++;
	return n;
  800f53:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f56:	c9                   	leave  
  800f57:	c3                   	ret    

00800f58 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f58:	55                   	push   %ebp
  800f59:	89 e5                	mov    %esp,%ebp
  800f5b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f5e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f65:	eb 09                	jmp    800f70 <strnlen+0x18>
		n++;
  800f67:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f6a:	ff 45 08             	incl   0x8(%ebp)
  800f6d:	ff 4d 0c             	decl   0xc(%ebp)
  800f70:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f74:	74 09                	je     800f7f <strnlen+0x27>
  800f76:	8b 45 08             	mov    0x8(%ebp),%eax
  800f79:	8a 00                	mov    (%eax),%al
  800f7b:	84 c0                	test   %al,%al
  800f7d:	75 e8                	jne    800f67 <strnlen+0xf>
		n++;
	return n;
  800f7f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f82:	c9                   	leave  
  800f83:	c3                   	ret    

00800f84 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f84:	55                   	push   %ebp
  800f85:	89 e5                	mov    %esp,%ebp
  800f87:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f90:	90                   	nop
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	8d 50 01             	lea    0x1(%eax),%edx
  800f97:	89 55 08             	mov    %edx,0x8(%ebp)
  800f9a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f9d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fa0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fa3:	8a 12                	mov    (%edx),%dl
  800fa5:	88 10                	mov    %dl,(%eax)
  800fa7:	8a 00                	mov    (%eax),%al
  800fa9:	84 c0                	test   %al,%al
  800fab:	75 e4                	jne    800f91 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800fad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800fb0:	c9                   	leave  
  800fb1:	c3                   	ret    

00800fb2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800fb2:	55                   	push   %ebp
  800fb3:	89 e5                	mov    %esp,%ebp
  800fb5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800fb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800fbe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800fc5:	eb 1f                	jmp    800fe6 <strncpy+0x34>
		*dst++ = *src;
  800fc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fca:	8d 50 01             	lea    0x1(%eax),%edx
  800fcd:	89 55 08             	mov    %edx,0x8(%ebp)
  800fd0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fd3:	8a 12                	mov    (%edx),%dl
  800fd5:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800fd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fda:	8a 00                	mov    (%eax),%al
  800fdc:	84 c0                	test   %al,%al
  800fde:	74 03                	je     800fe3 <strncpy+0x31>
			src++;
  800fe0:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800fe3:	ff 45 fc             	incl   -0x4(%ebp)
  800fe6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe9:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fec:	72 d9                	jb     800fc7 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fee:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800ff1:	c9                   	leave  
  800ff2:	c3                   	ret    

00800ff3 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800ff3:	55                   	push   %ebp
  800ff4:	89 e5                	mov    %esp,%ebp
  800ff6:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800ff9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fff:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801003:	74 30                	je     801035 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801005:	eb 16                	jmp    80101d <strlcpy+0x2a>
			*dst++ = *src++;
  801007:	8b 45 08             	mov    0x8(%ebp),%eax
  80100a:	8d 50 01             	lea    0x1(%eax),%edx
  80100d:	89 55 08             	mov    %edx,0x8(%ebp)
  801010:	8b 55 0c             	mov    0xc(%ebp),%edx
  801013:	8d 4a 01             	lea    0x1(%edx),%ecx
  801016:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801019:	8a 12                	mov    (%edx),%dl
  80101b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80101d:	ff 4d 10             	decl   0x10(%ebp)
  801020:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801024:	74 09                	je     80102f <strlcpy+0x3c>
  801026:	8b 45 0c             	mov    0xc(%ebp),%eax
  801029:	8a 00                	mov    (%eax),%al
  80102b:	84 c0                	test   %al,%al
  80102d:	75 d8                	jne    801007 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80102f:	8b 45 08             	mov    0x8(%ebp),%eax
  801032:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801035:	8b 55 08             	mov    0x8(%ebp),%edx
  801038:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80103b:	29 c2                	sub    %eax,%edx
  80103d:	89 d0                	mov    %edx,%eax
}
  80103f:	c9                   	leave  
  801040:	c3                   	ret    

00801041 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801041:	55                   	push   %ebp
  801042:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801044:	eb 06                	jmp    80104c <strcmp+0xb>
		p++, q++;
  801046:	ff 45 08             	incl   0x8(%ebp)
  801049:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80104c:	8b 45 08             	mov    0x8(%ebp),%eax
  80104f:	8a 00                	mov    (%eax),%al
  801051:	84 c0                	test   %al,%al
  801053:	74 0e                	je     801063 <strcmp+0x22>
  801055:	8b 45 08             	mov    0x8(%ebp),%eax
  801058:	8a 10                	mov    (%eax),%dl
  80105a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80105d:	8a 00                	mov    (%eax),%al
  80105f:	38 c2                	cmp    %al,%dl
  801061:	74 e3                	je     801046 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801063:	8b 45 08             	mov    0x8(%ebp),%eax
  801066:	8a 00                	mov    (%eax),%al
  801068:	0f b6 d0             	movzbl %al,%edx
  80106b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106e:	8a 00                	mov    (%eax),%al
  801070:	0f b6 c0             	movzbl %al,%eax
  801073:	29 c2                	sub    %eax,%edx
  801075:	89 d0                	mov    %edx,%eax
}
  801077:	5d                   	pop    %ebp
  801078:	c3                   	ret    

00801079 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801079:	55                   	push   %ebp
  80107a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80107c:	eb 09                	jmp    801087 <strncmp+0xe>
		n--, p++, q++;
  80107e:	ff 4d 10             	decl   0x10(%ebp)
  801081:	ff 45 08             	incl   0x8(%ebp)
  801084:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801087:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80108b:	74 17                	je     8010a4 <strncmp+0x2b>
  80108d:	8b 45 08             	mov    0x8(%ebp),%eax
  801090:	8a 00                	mov    (%eax),%al
  801092:	84 c0                	test   %al,%al
  801094:	74 0e                	je     8010a4 <strncmp+0x2b>
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
  801099:	8a 10                	mov    (%eax),%dl
  80109b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109e:	8a 00                	mov    (%eax),%al
  8010a0:	38 c2                	cmp    %al,%dl
  8010a2:	74 da                	je     80107e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8010a4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010a8:	75 07                	jne    8010b1 <strncmp+0x38>
		return 0;
  8010aa:	b8 00 00 00 00       	mov    $0x0,%eax
  8010af:	eb 14                	jmp    8010c5 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8010b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b4:	8a 00                	mov    (%eax),%al
  8010b6:	0f b6 d0             	movzbl %al,%edx
  8010b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010bc:	8a 00                	mov    (%eax),%al
  8010be:	0f b6 c0             	movzbl %al,%eax
  8010c1:	29 c2                	sub    %eax,%edx
  8010c3:	89 d0                	mov    %edx,%eax
}
  8010c5:	5d                   	pop    %ebp
  8010c6:	c3                   	ret    

008010c7 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8010c7:	55                   	push   %ebp
  8010c8:	89 e5                	mov    %esp,%ebp
  8010ca:	83 ec 04             	sub    $0x4,%esp
  8010cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010d3:	eb 12                	jmp    8010e7 <strchr+0x20>
		if (*s == c)
  8010d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d8:	8a 00                	mov    (%eax),%al
  8010da:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010dd:	75 05                	jne    8010e4 <strchr+0x1d>
			return (char *) s;
  8010df:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e2:	eb 11                	jmp    8010f5 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8010e4:	ff 45 08             	incl   0x8(%ebp)
  8010e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ea:	8a 00                	mov    (%eax),%al
  8010ec:	84 c0                	test   %al,%al
  8010ee:	75 e5                	jne    8010d5 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010f0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010f5:	c9                   	leave  
  8010f6:	c3                   	ret    

008010f7 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010f7:	55                   	push   %ebp
  8010f8:	89 e5                	mov    %esp,%ebp
  8010fa:	83 ec 04             	sub    $0x4,%esp
  8010fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801100:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801103:	eb 0d                	jmp    801112 <strfind+0x1b>
		if (*s == c)
  801105:	8b 45 08             	mov    0x8(%ebp),%eax
  801108:	8a 00                	mov    (%eax),%al
  80110a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80110d:	74 0e                	je     80111d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80110f:	ff 45 08             	incl   0x8(%ebp)
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
  801115:	8a 00                	mov    (%eax),%al
  801117:	84 c0                	test   %al,%al
  801119:	75 ea                	jne    801105 <strfind+0xe>
  80111b:	eb 01                	jmp    80111e <strfind+0x27>
		if (*s == c)
			break;
  80111d:	90                   	nop
	return (char *) s;
  80111e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801121:	c9                   	leave  
  801122:	c3                   	ret    

00801123 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801123:	55                   	push   %ebp
  801124:	89 e5                	mov    %esp,%ebp
  801126:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801129:	8b 45 08             	mov    0x8(%ebp),%eax
  80112c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80112f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801133:	76 63                	jbe    801198 <memset+0x75>
		uint64 data_block = c;
  801135:	8b 45 0c             	mov    0xc(%ebp),%eax
  801138:	99                   	cltd   
  801139:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80113f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801142:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801145:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801149:	c1 e0 08             	shl    $0x8,%eax
  80114c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80114f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801155:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801158:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80115c:	c1 e0 10             	shl    $0x10,%eax
  80115f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801162:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801165:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801168:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80116b:	89 c2                	mov    %eax,%edx
  80116d:	b8 00 00 00 00       	mov    $0x0,%eax
  801172:	09 45 f0             	or     %eax,-0x10(%ebp)
  801175:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801178:	eb 18                	jmp    801192 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80117a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80117d:	8d 41 08             	lea    0x8(%ecx),%eax
  801180:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801183:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801186:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801189:	89 01                	mov    %eax,(%ecx)
  80118b:	89 51 04             	mov    %edx,0x4(%ecx)
  80118e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801192:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801196:	77 e2                	ja     80117a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801198:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80119c:	74 23                	je     8011c1 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80119e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011a1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011a4:	eb 0e                	jmp    8011b4 <memset+0x91>
			*p8++ = (uint8)c;
  8011a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a9:	8d 50 01             	lea    0x1(%eax),%edx
  8011ac:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8011b2:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8011b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011ba:	89 55 10             	mov    %edx,0x10(%ebp)
  8011bd:	85 c0                	test   %eax,%eax
  8011bf:	75 e5                	jne    8011a6 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011c4:	c9                   	leave  
  8011c5:	c3                   	ret    

008011c6 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8011c6:	55                   	push   %ebp
  8011c7:	89 e5                	mov    %esp,%ebp
  8011c9:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8011cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011cf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8011d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8011d8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011dc:	76 24                	jbe    801202 <memcpy+0x3c>
		while(n >= 8){
  8011de:	eb 1c                	jmp    8011fc <memcpy+0x36>
			*d64 = *s64;
  8011e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e3:	8b 50 04             	mov    0x4(%eax),%edx
  8011e6:	8b 00                	mov    (%eax),%eax
  8011e8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011eb:	89 01                	mov    %eax,(%ecx)
  8011ed:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011f0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011f4:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011f8:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011fc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801200:	77 de                	ja     8011e0 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801202:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801206:	74 31                	je     801239 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801208:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80120b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80120e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801211:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801214:	eb 16                	jmp    80122c <memcpy+0x66>
			*d8++ = *s8++;
  801216:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801219:	8d 50 01             	lea    0x1(%eax),%edx
  80121c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80121f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801222:	8d 4a 01             	lea    0x1(%edx),%ecx
  801225:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801228:	8a 12                	mov    (%edx),%dl
  80122a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80122c:	8b 45 10             	mov    0x10(%ebp),%eax
  80122f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801232:	89 55 10             	mov    %edx,0x10(%ebp)
  801235:	85 c0                	test   %eax,%eax
  801237:	75 dd                	jne    801216 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801239:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80123c:	c9                   	leave  
  80123d:	c3                   	ret    

0080123e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80123e:	55                   	push   %ebp
  80123f:	89 e5                	mov    %esp,%ebp
  801241:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801244:	8b 45 0c             	mov    0xc(%ebp),%eax
  801247:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80124a:	8b 45 08             	mov    0x8(%ebp),%eax
  80124d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801250:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801253:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801256:	73 50                	jae    8012a8 <memmove+0x6a>
  801258:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80125b:	8b 45 10             	mov    0x10(%ebp),%eax
  80125e:	01 d0                	add    %edx,%eax
  801260:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801263:	76 43                	jbe    8012a8 <memmove+0x6a>
		s += n;
  801265:	8b 45 10             	mov    0x10(%ebp),%eax
  801268:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80126b:	8b 45 10             	mov    0x10(%ebp),%eax
  80126e:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801271:	eb 10                	jmp    801283 <memmove+0x45>
			*--d = *--s;
  801273:	ff 4d f8             	decl   -0x8(%ebp)
  801276:	ff 4d fc             	decl   -0x4(%ebp)
  801279:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80127c:	8a 10                	mov    (%eax),%dl
  80127e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801281:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801283:	8b 45 10             	mov    0x10(%ebp),%eax
  801286:	8d 50 ff             	lea    -0x1(%eax),%edx
  801289:	89 55 10             	mov    %edx,0x10(%ebp)
  80128c:	85 c0                	test   %eax,%eax
  80128e:	75 e3                	jne    801273 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801290:	eb 23                	jmp    8012b5 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801292:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801295:	8d 50 01             	lea    0x1(%eax),%edx
  801298:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80129b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80129e:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012a1:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8012a4:	8a 12                	mov    (%edx),%dl
  8012a6:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8012a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012ab:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012ae:	89 55 10             	mov    %edx,0x10(%ebp)
  8012b1:	85 c0                	test   %eax,%eax
  8012b3:	75 dd                	jne    801292 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8012b5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012b8:	c9                   	leave  
  8012b9:	c3                   	ret    

008012ba <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8012ba:	55                   	push   %ebp
  8012bb:	89 e5                	mov    %esp,%ebp
  8012bd:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8012c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c9:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8012cc:	eb 2a                	jmp    8012f8 <memcmp+0x3e>
		if (*s1 != *s2)
  8012ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012d1:	8a 10                	mov    (%eax),%dl
  8012d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d6:	8a 00                	mov    (%eax),%al
  8012d8:	38 c2                	cmp    %al,%dl
  8012da:	74 16                	je     8012f2 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8012dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012df:	8a 00                	mov    (%eax),%al
  8012e1:	0f b6 d0             	movzbl %al,%edx
  8012e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e7:	8a 00                	mov    (%eax),%al
  8012e9:	0f b6 c0             	movzbl %al,%eax
  8012ec:	29 c2                	sub    %eax,%edx
  8012ee:	89 d0                	mov    %edx,%eax
  8012f0:	eb 18                	jmp    80130a <memcmp+0x50>
		s1++, s2++;
  8012f2:	ff 45 fc             	incl   -0x4(%ebp)
  8012f5:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012fb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012fe:	89 55 10             	mov    %edx,0x10(%ebp)
  801301:	85 c0                	test   %eax,%eax
  801303:	75 c9                	jne    8012ce <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801305:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80130a:	c9                   	leave  
  80130b:	c3                   	ret    

0080130c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80130c:	55                   	push   %ebp
  80130d:	89 e5                	mov    %esp,%ebp
  80130f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801312:	8b 55 08             	mov    0x8(%ebp),%edx
  801315:	8b 45 10             	mov    0x10(%ebp),%eax
  801318:	01 d0                	add    %edx,%eax
  80131a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80131d:	eb 15                	jmp    801334 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80131f:	8b 45 08             	mov    0x8(%ebp),%eax
  801322:	8a 00                	mov    (%eax),%al
  801324:	0f b6 d0             	movzbl %al,%edx
  801327:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132a:	0f b6 c0             	movzbl %al,%eax
  80132d:	39 c2                	cmp    %eax,%edx
  80132f:	74 0d                	je     80133e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801331:	ff 45 08             	incl   0x8(%ebp)
  801334:	8b 45 08             	mov    0x8(%ebp),%eax
  801337:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80133a:	72 e3                	jb     80131f <memfind+0x13>
  80133c:	eb 01                	jmp    80133f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80133e:	90                   	nop
	return (void *) s;
  80133f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801342:	c9                   	leave  
  801343:	c3                   	ret    

00801344 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801344:	55                   	push   %ebp
  801345:	89 e5                	mov    %esp,%ebp
  801347:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80134a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801351:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801358:	eb 03                	jmp    80135d <strtol+0x19>
		s++;
  80135a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80135d:	8b 45 08             	mov    0x8(%ebp),%eax
  801360:	8a 00                	mov    (%eax),%al
  801362:	3c 20                	cmp    $0x20,%al
  801364:	74 f4                	je     80135a <strtol+0x16>
  801366:	8b 45 08             	mov    0x8(%ebp),%eax
  801369:	8a 00                	mov    (%eax),%al
  80136b:	3c 09                	cmp    $0x9,%al
  80136d:	74 eb                	je     80135a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80136f:	8b 45 08             	mov    0x8(%ebp),%eax
  801372:	8a 00                	mov    (%eax),%al
  801374:	3c 2b                	cmp    $0x2b,%al
  801376:	75 05                	jne    80137d <strtol+0x39>
		s++;
  801378:	ff 45 08             	incl   0x8(%ebp)
  80137b:	eb 13                	jmp    801390 <strtol+0x4c>
	else if (*s == '-')
  80137d:	8b 45 08             	mov    0x8(%ebp),%eax
  801380:	8a 00                	mov    (%eax),%al
  801382:	3c 2d                	cmp    $0x2d,%al
  801384:	75 0a                	jne    801390 <strtol+0x4c>
		s++, neg = 1;
  801386:	ff 45 08             	incl   0x8(%ebp)
  801389:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801390:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801394:	74 06                	je     80139c <strtol+0x58>
  801396:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80139a:	75 20                	jne    8013bc <strtol+0x78>
  80139c:	8b 45 08             	mov    0x8(%ebp),%eax
  80139f:	8a 00                	mov    (%eax),%al
  8013a1:	3c 30                	cmp    $0x30,%al
  8013a3:	75 17                	jne    8013bc <strtol+0x78>
  8013a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a8:	40                   	inc    %eax
  8013a9:	8a 00                	mov    (%eax),%al
  8013ab:	3c 78                	cmp    $0x78,%al
  8013ad:	75 0d                	jne    8013bc <strtol+0x78>
		s += 2, base = 16;
  8013af:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8013b3:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8013ba:	eb 28                	jmp    8013e4 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8013bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013c0:	75 15                	jne    8013d7 <strtol+0x93>
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c5:	8a 00                	mov    (%eax),%al
  8013c7:	3c 30                	cmp    $0x30,%al
  8013c9:	75 0c                	jne    8013d7 <strtol+0x93>
		s++, base = 8;
  8013cb:	ff 45 08             	incl   0x8(%ebp)
  8013ce:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8013d5:	eb 0d                	jmp    8013e4 <strtol+0xa0>
	else if (base == 0)
  8013d7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013db:	75 07                	jne    8013e4 <strtol+0xa0>
		base = 10;
  8013dd:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8013e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e7:	8a 00                	mov    (%eax),%al
  8013e9:	3c 2f                	cmp    $0x2f,%al
  8013eb:	7e 19                	jle    801406 <strtol+0xc2>
  8013ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f0:	8a 00                	mov    (%eax),%al
  8013f2:	3c 39                	cmp    $0x39,%al
  8013f4:	7f 10                	jg     801406 <strtol+0xc2>
			dig = *s - '0';
  8013f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f9:	8a 00                	mov    (%eax),%al
  8013fb:	0f be c0             	movsbl %al,%eax
  8013fe:	83 e8 30             	sub    $0x30,%eax
  801401:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801404:	eb 42                	jmp    801448 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801406:	8b 45 08             	mov    0x8(%ebp),%eax
  801409:	8a 00                	mov    (%eax),%al
  80140b:	3c 60                	cmp    $0x60,%al
  80140d:	7e 19                	jle    801428 <strtol+0xe4>
  80140f:	8b 45 08             	mov    0x8(%ebp),%eax
  801412:	8a 00                	mov    (%eax),%al
  801414:	3c 7a                	cmp    $0x7a,%al
  801416:	7f 10                	jg     801428 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801418:	8b 45 08             	mov    0x8(%ebp),%eax
  80141b:	8a 00                	mov    (%eax),%al
  80141d:	0f be c0             	movsbl %al,%eax
  801420:	83 e8 57             	sub    $0x57,%eax
  801423:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801426:	eb 20                	jmp    801448 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801428:	8b 45 08             	mov    0x8(%ebp),%eax
  80142b:	8a 00                	mov    (%eax),%al
  80142d:	3c 40                	cmp    $0x40,%al
  80142f:	7e 39                	jle    80146a <strtol+0x126>
  801431:	8b 45 08             	mov    0x8(%ebp),%eax
  801434:	8a 00                	mov    (%eax),%al
  801436:	3c 5a                	cmp    $0x5a,%al
  801438:	7f 30                	jg     80146a <strtol+0x126>
			dig = *s - 'A' + 10;
  80143a:	8b 45 08             	mov    0x8(%ebp),%eax
  80143d:	8a 00                	mov    (%eax),%al
  80143f:	0f be c0             	movsbl %al,%eax
  801442:	83 e8 37             	sub    $0x37,%eax
  801445:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801448:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80144b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80144e:	7d 19                	jge    801469 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801450:	ff 45 08             	incl   0x8(%ebp)
  801453:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801456:	0f af 45 10          	imul   0x10(%ebp),%eax
  80145a:	89 c2                	mov    %eax,%edx
  80145c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80145f:	01 d0                	add    %edx,%eax
  801461:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801464:	e9 7b ff ff ff       	jmp    8013e4 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801469:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80146a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80146e:	74 08                	je     801478 <strtol+0x134>
		*endptr = (char *) s;
  801470:	8b 45 0c             	mov    0xc(%ebp),%eax
  801473:	8b 55 08             	mov    0x8(%ebp),%edx
  801476:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801478:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80147c:	74 07                	je     801485 <strtol+0x141>
  80147e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801481:	f7 d8                	neg    %eax
  801483:	eb 03                	jmp    801488 <strtol+0x144>
  801485:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801488:	c9                   	leave  
  801489:	c3                   	ret    

0080148a <ltostr>:

void
ltostr(long value, char *str)
{
  80148a:	55                   	push   %ebp
  80148b:	89 e5                	mov    %esp,%ebp
  80148d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801490:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801497:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80149e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014a2:	79 13                	jns    8014b7 <ltostr+0x2d>
	{
		neg = 1;
  8014a4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8014ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ae:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8014b1:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8014b4:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8014b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ba:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8014bf:	99                   	cltd   
  8014c0:	f7 f9                	idiv   %ecx
  8014c2:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8014c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014c8:	8d 50 01             	lea    0x1(%eax),%edx
  8014cb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8014ce:	89 c2                	mov    %eax,%edx
  8014d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d3:	01 d0                	add    %edx,%eax
  8014d5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014d8:	83 c2 30             	add    $0x30,%edx
  8014db:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8014dd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8014e0:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8014e5:	f7 e9                	imul   %ecx
  8014e7:	c1 fa 02             	sar    $0x2,%edx
  8014ea:	89 c8                	mov    %ecx,%eax
  8014ec:	c1 f8 1f             	sar    $0x1f,%eax
  8014ef:	29 c2                	sub    %eax,%edx
  8014f1:	89 d0                	mov    %edx,%eax
  8014f3:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014f6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014fa:	75 bb                	jne    8014b7 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014fc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801503:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801506:	48                   	dec    %eax
  801507:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80150a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80150e:	74 3d                	je     80154d <ltostr+0xc3>
		start = 1 ;
  801510:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801517:	eb 34                	jmp    80154d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801519:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80151c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151f:	01 d0                	add    %edx,%eax
  801521:	8a 00                	mov    (%eax),%al
  801523:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801526:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801529:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152c:	01 c2                	add    %eax,%edx
  80152e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801531:	8b 45 0c             	mov    0xc(%ebp),%eax
  801534:	01 c8                	add    %ecx,%eax
  801536:	8a 00                	mov    (%eax),%al
  801538:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80153a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80153d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801540:	01 c2                	add    %eax,%edx
  801542:	8a 45 eb             	mov    -0x15(%ebp),%al
  801545:	88 02                	mov    %al,(%edx)
		start++ ;
  801547:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80154a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80154d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801550:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801553:	7c c4                	jl     801519 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801555:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801558:	8b 45 0c             	mov    0xc(%ebp),%eax
  80155b:	01 d0                	add    %edx,%eax
  80155d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801560:	90                   	nop
  801561:	c9                   	leave  
  801562:	c3                   	ret    

00801563 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801563:	55                   	push   %ebp
  801564:	89 e5                	mov    %esp,%ebp
  801566:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801569:	ff 75 08             	pushl  0x8(%ebp)
  80156c:	e8 c4 f9 ff ff       	call   800f35 <strlen>
  801571:	83 c4 04             	add    $0x4,%esp
  801574:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801577:	ff 75 0c             	pushl  0xc(%ebp)
  80157a:	e8 b6 f9 ff ff       	call   800f35 <strlen>
  80157f:	83 c4 04             	add    $0x4,%esp
  801582:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801585:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80158c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801593:	eb 17                	jmp    8015ac <strcconcat+0x49>
		final[s] = str1[s] ;
  801595:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801598:	8b 45 10             	mov    0x10(%ebp),%eax
  80159b:	01 c2                	add    %eax,%edx
  80159d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a3:	01 c8                	add    %ecx,%eax
  8015a5:	8a 00                	mov    (%eax),%al
  8015a7:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8015a9:	ff 45 fc             	incl   -0x4(%ebp)
  8015ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015af:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8015b2:	7c e1                	jl     801595 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8015b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8015bb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8015c2:	eb 1f                	jmp    8015e3 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8015c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015c7:	8d 50 01             	lea    0x1(%eax),%edx
  8015ca:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8015cd:	89 c2                	mov    %eax,%edx
  8015cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d2:	01 c2                	add    %eax,%edx
  8015d4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015da:	01 c8                	add    %ecx,%eax
  8015dc:	8a 00                	mov    (%eax),%al
  8015de:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8015e0:	ff 45 f8             	incl   -0x8(%ebp)
  8015e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015e6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015e9:	7c d9                	jl     8015c4 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8015eb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f1:	01 d0                	add    %edx,%eax
  8015f3:	c6 00 00             	movb   $0x0,(%eax)
}
  8015f6:	90                   	nop
  8015f7:	c9                   	leave  
  8015f8:	c3                   	ret    

008015f9 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015f9:	55                   	push   %ebp
  8015fa:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015fc:	8b 45 14             	mov    0x14(%ebp),%eax
  8015ff:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801605:	8b 45 14             	mov    0x14(%ebp),%eax
  801608:	8b 00                	mov    (%eax),%eax
  80160a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801611:	8b 45 10             	mov    0x10(%ebp),%eax
  801614:	01 d0                	add    %edx,%eax
  801616:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80161c:	eb 0c                	jmp    80162a <strsplit+0x31>
			*string++ = 0;
  80161e:	8b 45 08             	mov    0x8(%ebp),%eax
  801621:	8d 50 01             	lea    0x1(%eax),%edx
  801624:	89 55 08             	mov    %edx,0x8(%ebp)
  801627:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80162a:	8b 45 08             	mov    0x8(%ebp),%eax
  80162d:	8a 00                	mov    (%eax),%al
  80162f:	84 c0                	test   %al,%al
  801631:	74 18                	je     80164b <strsplit+0x52>
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	8a 00                	mov    (%eax),%al
  801638:	0f be c0             	movsbl %al,%eax
  80163b:	50                   	push   %eax
  80163c:	ff 75 0c             	pushl  0xc(%ebp)
  80163f:	e8 83 fa ff ff       	call   8010c7 <strchr>
  801644:	83 c4 08             	add    $0x8,%esp
  801647:	85 c0                	test   %eax,%eax
  801649:	75 d3                	jne    80161e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80164b:	8b 45 08             	mov    0x8(%ebp),%eax
  80164e:	8a 00                	mov    (%eax),%al
  801650:	84 c0                	test   %al,%al
  801652:	74 5a                	je     8016ae <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801654:	8b 45 14             	mov    0x14(%ebp),%eax
  801657:	8b 00                	mov    (%eax),%eax
  801659:	83 f8 0f             	cmp    $0xf,%eax
  80165c:	75 07                	jne    801665 <strsplit+0x6c>
		{
			return 0;
  80165e:	b8 00 00 00 00       	mov    $0x0,%eax
  801663:	eb 66                	jmp    8016cb <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801665:	8b 45 14             	mov    0x14(%ebp),%eax
  801668:	8b 00                	mov    (%eax),%eax
  80166a:	8d 48 01             	lea    0x1(%eax),%ecx
  80166d:	8b 55 14             	mov    0x14(%ebp),%edx
  801670:	89 0a                	mov    %ecx,(%edx)
  801672:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801679:	8b 45 10             	mov    0x10(%ebp),%eax
  80167c:	01 c2                	add    %eax,%edx
  80167e:	8b 45 08             	mov    0x8(%ebp),%eax
  801681:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801683:	eb 03                	jmp    801688 <strsplit+0x8f>
			string++;
  801685:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801688:	8b 45 08             	mov    0x8(%ebp),%eax
  80168b:	8a 00                	mov    (%eax),%al
  80168d:	84 c0                	test   %al,%al
  80168f:	74 8b                	je     80161c <strsplit+0x23>
  801691:	8b 45 08             	mov    0x8(%ebp),%eax
  801694:	8a 00                	mov    (%eax),%al
  801696:	0f be c0             	movsbl %al,%eax
  801699:	50                   	push   %eax
  80169a:	ff 75 0c             	pushl  0xc(%ebp)
  80169d:	e8 25 fa ff ff       	call   8010c7 <strchr>
  8016a2:	83 c4 08             	add    $0x8,%esp
  8016a5:	85 c0                	test   %eax,%eax
  8016a7:	74 dc                	je     801685 <strsplit+0x8c>
			string++;
	}
  8016a9:	e9 6e ff ff ff       	jmp    80161c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8016ae:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8016af:	8b 45 14             	mov    0x14(%ebp),%eax
  8016b2:	8b 00                	mov    (%eax),%eax
  8016b4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8016be:	01 d0                	add    %edx,%eax
  8016c0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8016c6:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8016cb:	c9                   	leave  
  8016cc:	c3                   	ret    

008016cd <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8016cd:	55                   	push   %ebp
  8016ce:	89 e5                	mov    %esp,%ebp
  8016d0:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8016d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8016d9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016e0:	eb 4a                	jmp    80172c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8016e2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e8:	01 c2                	add    %eax,%edx
  8016ea:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f0:	01 c8                	add    %ecx,%eax
  8016f2:	8a 00                	mov    (%eax),%al
  8016f4:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016f6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016fc:	01 d0                	add    %edx,%eax
  8016fe:	8a 00                	mov    (%eax),%al
  801700:	3c 40                	cmp    $0x40,%al
  801702:	7e 25                	jle    801729 <str2lower+0x5c>
  801704:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801707:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170a:	01 d0                	add    %edx,%eax
  80170c:	8a 00                	mov    (%eax),%al
  80170e:	3c 5a                	cmp    $0x5a,%al
  801710:	7f 17                	jg     801729 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801712:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801715:	8b 45 08             	mov    0x8(%ebp),%eax
  801718:	01 d0                	add    %edx,%eax
  80171a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80171d:	8b 55 08             	mov    0x8(%ebp),%edx
  801720:	01 ca                	add    %ecx,%edx
  801722:	8a 12                	mov    (%edx),%dl
  801724:	83 c2 20             	add    $0x20,%edx
  801727:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801729:	ff 45 fc             	incl   -0x4(%ebp)
  80172c:	ff 75 0c             	pushl  0xc(%ebp)
  80172f:	e8 01 f8 ff ff       	call   800f35 <strlen>
  801734:	83 c4 04             	add    $0x4,%esp
  801737:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80173a:	7f a6                	jg     8016e2 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80173c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80173f:	c9                   	leave  
  801740:	c3                   	ret    

00801741 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801741:	55                   	push   %ebp
  801742:	89 e5                	mov    %esp,%ebp
  801744:	57                   	push   %edi
  801745:	56                   	push   %esi
  801746:	53                   	push   %ebx
  801747:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80174a:	8b 45 08             	mov    0x8(%ebp),%eax
  80174d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801750:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801753:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801756:	8b 7d 18             	mov    0x18(%ebp),%edi
  801759:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80175c:	cd 30                	int    $0x30
  80175e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801761:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801764:	83 c4 10             	add    $0x10,%esp
  801767:	5b                   	pop    %ebx
  801768:	5e                   	pop    %esi
  801769:	5f                   	pop    %edi
  80176a:	5d                   	pop    %ebp
  80176b:	c3                   	ret    

0080176c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80176c:	55                   	push   %ebp
  80176d:	89 e5                	mov    %esp,%ebp
  80176f:	83 ec 04             	sub    $0x4,%esp
  801772:	8b 45 10             	mov    0x10(%ebp),%eax
  801775:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801778:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80177b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80177f:	8b 45 08             	mov    0x8(%ebp),%eax
  801782:	6a 00                	push   $0x0
  801784:	51                   	push   %ecx
  801785:	52                   	push   %edx
  801786:	ff 75 0c             	pushl  0xc(%ebp)
  801789:	50                   	push   %eax
  80178a:	6a 00                	push   $0x0
  80178c:	e8 b0 ff ff ff       	call   801741 <syscall>
  801791:	83 c4 18             	add    $0x18,%esp
}
  801794:	90                   	nop
  801795:	c9                   	leave  
  801796:	c3                   	ret    

00801797 <sys_cgetc>:

int
sys_cgetc(void)
{
  801797:	55                   	push   %ebp
  801798:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80179a:	6a 00                	push   $0x0
  80179c:	6a 00                	push   $0x0
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 02                	push   $0x2
  8017a6:	e8 96 ff ff ff       	call   801741 <syscall>
  8017ab:	83 c4 18             	add    $0x18,%esp
}
  8017ae:	c9                   	leave  
  8017af:	c3                   	ret    

008017b0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8017b0:	55                   	push   %ebp
  8017b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8017b3:	6a 00                	push   $0x0
  8017b5:	6a 00                	push   $0x0
  8017b7:	6a 00                	push   $0x0
  8017b9:	6a 00                	push   $0x0
  8017bb:	6a 00                	push   $0x0
  8017bd:	6a 03                	push   $0x3
  8017bf:	e8 7d ff ff ff       	call   801741 <syscall>
  8017c4:	83 c4 18             	add    $0x18,%esp
}
  8017c7:	90                   	nop
  8017c8:	c9                   	leave  
  8017c9:	c3                   	ret    

008017ca <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8017ca:	55                   	push   %ebp
  8017cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8017cd:	6a 00                	push   $0x0
  8017cf:	6a 00                	push   $0x0
  8017d1:	6a 00                	push   $0x0
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 04                	push   $0x4
  8017d9:	e8 63 ff ff ff       	call   801741 <syscall>
  8017de:	83 c4 18             	add    $0x18,%esp
}
  8017e1:	90                   	nop
  8017e2:	c9                   	leave  
  8017e3:	c3                   	ret    

008017e4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8017e4:	55                   	push   %ebp
  8017e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8017e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ed:	6a 00                	push   $0x0
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	52                   	push   %edx
  8017f4:	50                   	push   %eax
  8017f5:	6a 08                	push   $0x8
  8017f7:	e8 45 ff ff ff       	call   801741 <syscall>
  8017fc:	83 c4 18             	add    $0x18,%esp
}
  8017ff:	c9                   	leave  
  801800:	c3                   	ret    

00801801 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801801:	55                   	push   %ebp
  801802:	89 e5                	mov    %esp,%ebp
  801804:	56                   	push   %esi
  801805:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801806:	8b 75 18             	mov    0x18(%ebp),%esi
  801809:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80180c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80180f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801812:	8b 45 08             	mov    0x8(%ebp),%eax
  801815:	56                   	push   %esi
  801816:	53                   	push   %ebx
  801817:	51                   	push   %ecx
  801818:	52                   	push   %edx
  801819:	50                   	push   %eax
  80181a:	6a 09                	push   $0x9
  80181c:	e8 20 ff ff ff       	call   801741 <syscall>
  801821:	83 c4 18             	add    $0x18,%esp
}
  801824:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801827:	5b                   	pop    %ebx
  801828:	5e                   	pop    %esi
  801829:	5d                   	pop    %ebp
  80182a:	c3                   	ret    

0080182b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80182b:	55                   	push   %ebp
  80182c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 00                	push   $0x0
  801834:	6a 00                	push   $0x0
  801836:	ff 75 08             	pushl  0x8(%ebp)
  801839:	6a 0a                	push   $0xa
  80183b:	e8 01 ff ff ff       	call   801741 <syscall>
  801840:	83 c4 18             	add    $0x18,%esp
}
  801843:	c9                   	leave  
  801844:	c3                   	ret    

00801845 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801845:	55                   	push   %ebp
  801846:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	ff 75 0c             	pushl  0xc(%ebp)
  801851:	ff 75 08             	pushl  0x8(%ebp)
  801854:	6a 0b                	push   $0xb
  801856:	e8 e6 fe ff ff       	call   801741 <syscall>
  80185b:	83 c4 18             	add    $0x18,%esp
}
  80185e:	c9                   	leave  
  80185f:	c3                   	ret    

00801860 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801860:	55                   	push   %ebp
  801861:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 0c                	push   $0xc
  80186f:	e8 cd fe ff ff       	call   801741 <syscall>
  801874:	83 c4 18             	add    $0x18,%esp
}
  801877:	c9                   	leave  
  801878:	c3                   	ret    

00801879 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801879:	55                   	push   %ebp
  80187a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	6a 0d                	push   $0xd
  801888:	e8 b4 fe ff ff       	call   801741 <syscall>
  80188d:	83 c4 18             	add    $0x18,%esp
}
  801890:	c9                   	leave  
  801891:	c3                   	ret    

00801892 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801892:	55                   	push   %ebp
  801893:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801895:	6a 00                	push   $0x0
  801897:	6a 00                	push   $0x0
  801899:	6a 00                	push   $0x0
  80189b:	6a 00                	push   $0x0
  80189d:	6a 00                	push   $0x0
  80189f:	6a 0e                	push   $0xe
  8018a1:	e8 9b fe ff ff       	call   801741 <syscall>
  8018a6:	83 c4 18             	add    $0x18,%esp
}
  8018a9:	c9                   	leave  
  8018aa:	c3                   	ret    

008018ab <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8018ab:	55                   	push   %ebp
  8018ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8018ae:	6a 00                	push   $0x0
  8018b0:	6a 00                	push   $0x0
  8018b2:	6a 00                	push   $0x0
  8018b4:	6a 00                	push   $0x0
  8018b6:	6a 00                	push   $0x0
  8018b8:	6a 0f                	push   $0xf
  8018ba:	e8 82 fe ff ff       	call   801741 <syscall>
  8018bf:	83 c4 18             	add    $0x18,%esp
}
  8018c2:	c9                   	leave  
  8018c3:	c3                   	ret    

008018c4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8018c4:	55                   	push   %ebp
  8018c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8018c7:	6a 00                	push   $0x0
  8018c9:	6a 00                	push   $0x0
  8018cb:	6a 00                	push   $0x0
  8018cd:	6a 00                	push   $0x0
  8018cf:	ff 75 08             	pushl  0x8(%ebp)
  8018d2:	6a 10                	push   $0x10
  8018d4:	e8 68 fe ff ff       	call   801741 <syscall>
  8018d9:	83 c4 18             	add    $0x18,%esp
}
  8018dc:	c9                   	leave  
  8018dd:	c3                   	ret    

008018de <sys_scarce_memory>:

void sys_scarce_memory()
{
  8018de:	55                   	push   %ebp
  8018df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 11                	push   $0x11
  8018ed:	e8 4f fe ff ff       	call   801741 <syscall>
  8018f2:	83 c4 18             	add    $0x18,%esp
}
  8018f5:	90                   	nop
  8018f6:	c9                   	leave  
  8018f7:	c3                   	ret    

008018f8 <sys_cputc>:

void
sys_cputc(const char c)
{
  8018f8:	55                   	push   %ebp
  8018f9:	89 e5                	mov    %esp,%ebp
  8018fb:	83 ec 04             	sub    $0x4,%esp
  8018fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801901:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801904:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	6a 00                	push   $0x0
  80190e:	6a 00                	push   $0x0
  801910:	50                   	push   %eax
  801911:	6a 01                	push   $0x1
  801913:	e8 29 fe ff ff       	call   801741 <syscall>
  801918:	83 c4 18             	add    $0x18,%esp
}
  80191b:	90                   	nop
  80191c:	c9                   	leave  
  80191d:	c3                   	ret    

0080191e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80191e:	55                   	push   %ebp
  80191f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801921:	6a 00                	push   $0x0
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	6a 00                	push   $0x0
  801929:	6a 00                	push   $0x0
  80192b:	6a 14                	push   $0x14
  80192d:	e8 0f fe ff ff       	call   801741 <syscall>
  801932:	83 c4 18             	add    $0x18,%esp
}
  801935:	90                   	nop
  801936:	c9                   	leave  
  801937:	c3                   	ret    

00801938 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801938:	55                   	push   %ebp
  801939:	89 e5                	mov    %esp,%ebp
  80193b:	83 ec 04             	sub    $0x4,%esp
  80193e:	8b 45 10             	mov    0x10(%ebp),%eax
  801941:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801944:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801947:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80194b:	8b 45 08             	mov    0x8(%ebp),%eax
  80194e:	6a 00                	push   $0x0
  801950:	51                   	push   %ecx
  801951:	52                   	push   %edx
  801952:	ff 75 0c             	pushl  0xc(%ebp)
  801955:	50                   	push   %eax
  801956:	6a 15                	push   $0x15
  801958:	e8 e4 fd ff ff       	call   801741 <syscall>
  80195d:	83 c4 18             	add    $0x18,%esp
}
  801960:	c9                   	leave  
  801961:	c3                   	ret    

00801962 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801962:	55                   	push   %ebp
  801963:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801965:	8b 55 10             	mov    0x10(%ebp),%edx
  801968:	8b 45 0c             	mov    0xc(%ebp),%eax
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	52                   	push   %edx
  801970:	50                   	push   %eax
  801971:	ff 75 08             	pushl  0x8(%ebp)
  801974:	6a 16                	push   $0x16
  801976:	e8 c6 fd ff ff       	call   801741 <syscall>
  80197b:	83 c4 18             	add    $0x18,%esp
}
  80197e:	c9                   	leave  
  80197f:	c3                   	ret    

00801980 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801980:	55                   	push   %ebp
  801981:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801983:	8b 55 0c             	mov    0xc(%ebp),%edx
  801986:	8b 45 08             	mov    0x8(%ebp),%eax
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	52                   	push   %edx
  801990:	50                   	push   %eax
  801991:	6a 17                	push   $0x17
  801993:	e8 a9 fd ff ff       	call   801741 <syscall>
  801998:	83 c4 18             	add    $0x18,%esp
}
  80199b:	c9                   	leave  
  80199c:	c3                   	ret    

0080199d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80199d:	55                   	push   %ebp
  80199e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8019a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	52                   	push   %edx
  8019ad:	50                   	push   %eax
  8019ae:	6a 18                	push   $0x18
  8019b0:	e8 8c fd ff ff       	call   801741 <syscall>
  8019b5:	83 c4 18             	add    $0x18,%esp
}
  8019b8:	c9                   	leave  
  8019b9:	c3                   	ret    

008019ba <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8019ba:	55                   	push   %ebp
  8019bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8019bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c0:	6a 00                	push   $0x0
  8019c2:	ff 75 14             	pushl  0x14(%ebp)
  8019c5:	ff 75 10             	pushl  0x10(%ebp)
  8019c8:	ff 75 0c             	pushl  0xc(%ebp)
  8019cb:	50                   	push   %eax
  8019cc:	6a 19                	push   $0x19
  8019ce:	e8 6e fd ff ff       	call   801741 <syscall>
  8019d3:	83 c4 18             	add    $0x18,%esp
}
  8019d6:	c9                   	leave  
  8019d7:	c3                   	ret    

008019d8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8019d8:	55                   	push   %ebp
  8019d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8019db:	8b 45 08             	mov    0x8(%ebp),%eax
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 00                	push   $0x0
  8019e6:	50                   	push   %eax
  8019e7:	6a 1a                	push   $0x1a
  8019e9:	e8 53 fd ff ff       	call   801741 <syscall>
  8019ee:	83 c4 18             	add    $0x18,%esp
}
  8019f1:	90                   	nop
  8019f2:	c9                   	leave  
  8019f3:	c3                   	ret    

008019f4 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019f4:	55                   	push   %ebp
  8019f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 00                	push   $0x0
  801a02:	50                   	push   %eax
  801a03:	6a 1b                	push   $0x1b
  801a05:	e8 37 fd ff ff       	call   801741 <syscall>
  801a0a:	83 c4 18             	add    $0x18,%esp
}
  801a0d:	c9                   	leave  
  801a0e:	c3                   	ret    

00801a0f <sys_getenvid>:

int32 sys_getenvid(void)
{
  801a0f:	55                   	push   %ebp
  801a10:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 05                	push   $0x5
  801a1e:	e8 1e fd ff ff       	call   801741 <syscall>
  801a23:	83 c4 18             	add    $0x18,%esp
}
  801a26:	c9                   	leave  
  801a27:	c3                   	ret    

00801a28 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801a28:	55                   	push   %ebp
  801a29:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 00                	push   $0x0
  801a35:	6a 06                	push   $0x6
  801a37:	e8 05 fd ff ff       	call   801741 <syscall>
  801a3c:	83 c4 18             	add    $0x18,%esp
}
  801a3f:	c9                   	leave  
  801a40:	c3                   	ret    

00801a41 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a41:	55                   	push   %ebp
  801a42:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 00                	push   $0x0
  801a4e:	6a 07                	push   $0x7
  801a50:	e8 ec fc ff ff       	call   801741 <syscall>
  801a55:	83 c4 18             	add    $0x18,%esp
}
  801a58:	c9                   	leave  
  801a59:	c3                   	ret    

00801a5a <sys_exit_env>:


void sys_exit_env(void)
{
  801a5a:	55                   	push   %ebp
  801a5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a5d:	6a 00                	push   $0x0
  801a5f:	6a 00                	push   $0x0
  801a61:	6a 00                	push   $0x0
  801a63:	6a 00                	push   $0x0
  801a65:	6a 00                	push   $0x0
  801a67:	6a 1c                	push   $0x1c
  801a69:	e8 d3 fc ff ff       	call   801741 <syscall>
  801a6e:	83 c4 18             	add    $0x18,%esp
}
  801a71:	90                   	nop
  801a72:	c9                   	leave  
  801a73:	c3                   	ret    

00801a74 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a74:	55                   	push   %ebp
  801a75:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a77:	6a 00                	push   $0x0
  801a79:	6a 00                	push   $0x0
  801a7b:	ff 75 10             	pushl  0x10(%ebp)
  801a7e:	ff 75 0c             	pushl  0xc(%ebp)
  801a81:	ff 75 08             	pushl  0x8(%ebp)
  801a84:	6a 13                	push   $0x13
  801a86:	e8 b6 fc ff ff       	call   801741 <syscall>
  801a8b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8e:	90                   	nop
}
  801a8f:	c9                   	leave  
  801a90:	c3                   	ret    

00801a91 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a91:	55                   	push   %ebp
  801a92:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a94:	6a 00                	push   $0x0
  801a96:	6a 00                	push   $0x0
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 1e                	push   $0x1e
  801aa0:	e8 9c fc ff ff       	call   801741 <syscall>
  801aa5:	83 c4 18             	add    $0x18,%esp
}
  801aa8:	c9                   	leave  
  801aa9:	c3                   	ret    

00801aaa <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801aaa:	55                   	push   %ebp
  801aab:	89 e5                	mov    %esp,%ebp
  801aad:	83 ec 04             	sub    $0x4,%esp
  801ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801ab6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801aba:	6a 00                	push   $0x0
  801abc:	6a 00                	push   $0x0
  801abe:	6a 00                	push   $0x0
  801ac0:	6a 00                	push   $0x0
  801ac2:	50                   	push   %eax
  801ac3:	6a 1f                	push   $0x1f
  801ac5:	e8 77 fc ff ff       	call   801741 <syscall>
  801aca:	83 c4 18             	add    $0x18,%esp
	return ;
  801acd:	90                   	nop
}
  801ace:	c9                   	leave  
  801acf:	c3                   	ret    

00801ad0 <rsttst>:
void rsttst()
{
  801ad0:	55                   	push   %ebp
  801ad1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ad3:	6a 00                	push   $0x0
  801ad5:	6a 00                	push   $0x0
  801ad7:	6a 00                	push   $0x0
  801ad9:	6a 00                	push   $0x0
  801adb:	6a 00                	push   $0x0
  801add:	6a 21                	push   $0x21
  801adf:	e8 5d fc ff ff       	call   801741 <syscall>
  801ae4:	83 c4 18             	add    $0x18,%esp
	return ;
  801ae7:	90                   	nop
}
  801ae8:	c9                   	leave  
  801ae9:	c3                   	ret    

00801aea <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801aea:	55                   	push   %ebp
  801aeb:	89 e5                	mov    %esp,%ebp
  801aed:	83 ec 04             	sub    $0x4,%esp
  801af0:	8b 45 14             	mov    0x14(%ebp),%eax
  801af3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801af6:	8b 55 18             	mov    0x18(%ebp),%edx
  801af9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801afd:	52                   	push   %edx
  801afe:	50                   	push   %eax
  801aff:	ff 75 10             	pushl  0x10(%ebp)
  801b02:	ff 75 0c             	pushl  0xc(%ebp)
  801b05:	ff 75 08             	pushl  0x8(%ebp)
  801b08:	6a 20                	push   $0x20
  801b0a:	e8 32 fc ff ff       	call   801741 <syscall>
  801b0f:	83 c4 18             	add    $0x18,%esp
	return ;
  801b12:	90                   	nop
}
  801b13:	c9                   	leave  
  801b14:	c3                   	ret    

00801b15 <chktst>:
void chktst(uint32 n)
{
  801b15:	55                   	push   %ebp
  801b16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 00                	push   $0x0
  801b20:	ff 75 08             	pushl  0x8(%ebp)
  801b23:	6a 22                	push   $0x22
  801b25:	e8 17 fc ff ff       	call   801741 <syscall>
  801b2a:	83 c4 18             	add    $0x18,%esp
	return ;
  801b2d:	90                   	nop
}
  801b2e:	c9                   	leave  
  801b2f:	c3                   	ret    

00801b30 <inctst>:

void inctst()
{
  801b30:	55                   	push   %ebp
  801b31:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801b33:	6a 00                	push   $0x0
  801b35:	6a 00                	push   $0x0
  801b37:	6a 00                	push   $0x0
  801b39:	6a 00                	push   $0x0
  801b3b:	6a 00                	push   $0x0
  801b3d:	6a 23                	push   $0x23
  801b3f:	e8 fd fb ff ff       	call   801741 <syscall>
  801b44:	83 c4 18             	add    $0x18,%esp
	return ;
  801b47:	90                   	nop
}
  801b48:	c9                   	leave  
  801b49:	c3                   	ret    

00801b4a <gettst>:
uint32 gettst()
{
  801b4a:	55                   	push   %ebp
  801b4b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b4d:	6a 00                	push   $0x0
  801b4f:	6a 00                	push   $0x0
  801b51:	6a 00                	push   $0x0
  801b53:	6a 00                	push   $0x0
  801b55:	6a 00                	push   $0x0
  801b57:	6a 24                	push   $0x24
  801b59:	e8 e3 fb ff ff       	call   801741 <syscall>
  801b5e:	83 c4 18             	add    $0x18,%esp
}
  801b61:	c9                   	leave  
  801b62:	c3                   	ret    

00801b63 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b63:	55                   	push   %ebp
  801b64:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b66:	6a 00                	push   $0x0
  801b68:	6a 00                	push   $0x0
  801b6a:	6a 00                	push   $0x0
  801b6c:	6a 00                	push   $0x0
  801b6e:	6a 00                	push   $0x0
  801b70:	6a 25                	push   $0x25
  801b72:	e8 ca fb ff ff       	call   801741 <syscall>
  801b77:	83 c4 18             	add    $0x18,%esp
  801b7a:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b7f:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b84:	c9                   	leave  
  801b85:	c3                   	ret    

00801b86 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b86:	55                   	push   %ebp
  801b87:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b89:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8c:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b91:	6a 00                	push   $0x0
  801b93:	6a 00                	push   $0x0
  801b95:	6a 00                	push   $0x0
  801b97:	6a 00                	push   $0x0
  801b99:	ff 75 08             	pushl  0x8(%ebp)
  801b9c:	6a 26                	push   $0x26
  801b9e:	e8 9e fb ff ff       	call   801741 <syscall>
  801ba3:	83 c4 18             	add    $0x18,%esp
	return ;
  801ba6:	90                   	nop
}
  801ba7:	c9                   	leave  
  801ba8:	c3                   	ret    

00801ba9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801ba9:	55                   	push   %ebp
  801baa:	89 e5                	mov    %esp,%ebp
  801bac:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801bad:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801bb0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801bb3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bb6:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb9:	6a 00                	push   $0x0
  801bbb:	53                   	push   %ebx
  801bbc:	51                   	push   %ecx
  801bbd:	52                   	push   %edx
  801bbe:	50                   	push   %eax
  801bbf:	6a 27                	push   $0x27
  801bc1:	e8 7b fb ff ff       	call   801741 <syscall>
  801bc6:	83 c4 18             	add    $0x18,%esp
}
  801bc9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801bcc:	c9                   	leave  
  801bcd:	c3                   	ret    

00801bce <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801bce:	55                   	push   %ebp
  801bcf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801bd1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bd4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd7:	6a 00                	push   $0x0
  801bd9:	6a 00                	push   $0x0
  801bdb:	6a 00                	push   $0x0
  801bdd:	52                   	push   %edx
  801bde:	50                   	push   %eax
  801bdf:	6a 28                	push   $0x28
  801be1:	e8 5b fb ff ff       	call   801741 <syscall>
  801be6:	83 c4 18             	add    $0x18,%esp
}
  801be9:	c9                   	leave  
  801bea:	c3                   	ret    

00801beb <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801beb:	55                   	push   %ebp
  801bec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801bee:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bf1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bf4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf7:	6a 00                	push   $0x0
  801bf9:	51                   	push   %ecx
  801bfa:	ff 75 10             	pushl  0x10(%ebp)
  801bfd:	52                   	push   %edx
  801bfe:	50                   	push   %eax
  801bff:	6a 29                	push   $0x29
  801c01:	e8 3b fb ff ff       	call   801741 <syscall>
  801c06:	83 c4 18             	add    $0x18,%esp
}
  801c09:	c9                   	leave  
  801c0a:	c3                   	ret    

00801c0b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801c0b:	55                   	push   %ebp
  801c0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801c0e:	6a 00                	push   $0x0
  801c10:	6a 00                	push   $0x0
  801c12:	ff 75 10             	pushl  0x10(%ebp)
  801c15:	ff 75 0c             	pushl  0xc(%ebp)
  801c18:	ff 75 08             	pushl  0x8(%ebp)
  801c1b:	6a 12                	push   $0x12
  801c1d:	e8 1f fb ff ff       	call   801741 <syscall>
  801c22:	83 c4 18             	add    $0x18,%esp
	return ;
  801c25:	90                   	nop
}
  801c26:	c9                   	leave  
  801c27:	c3                   	ret    

00801c28 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801c28:	55                   	push   %ebp
  801c29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801c2b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c31:	6a 00                	push   $0x0
  801c33:	6a 00                	push   $0x0
  801c35:	6a 00                	push   $0x0
  801c37:	52                   	push   %edx
  801c38:	50                   	push   %eax
  801c39:	6a 2a                	push   $0x2a
  801c3b:	e8 01 fb ff ff       	call   801741 <syscall>
  801c40:	83 c4 18             	add    $0x18,%esp
	return;
  801c43:	90                   	nop
}
  801c44:	c9                   	leave  
  801c45:	c3                   	ret    

00801c46 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c46:	55                   	push   %ebp
  801c47:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c49:	6a 00                	push   $0x0
  801c4b:	6a 00                	push   $0x0
  801c4d:	6a 00                	push   $0x0
  801c4f:	6a 00                	push   $0x0
  801c51:	6a 00                	push   $0x0
  801c53:	6a 2b                	push   $0x2b
  801c55:	e8 e7 fa ff ff       	call   801741 <syscall>
  801c5a:	83 c4 18             	add    $0x18,%esp
}
  801c5d:	c9                   	leave  
  801c5e:	c3                   	ret    

00801c5f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c5f:	55                   	push   %ebp
  801c60:	89 e5                	mov    %esp,%ebp
  801c62:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c65:	83 ec 04             	sub    $0x4,%esp
  801c68:	68 28 2c 80 00       	push   $0x802c28
  801c6d:	68 0a 01 00 00       	push   $0x10a
  801c72:	68 38 2c 80 00       	push   $0x802c38
  801c77:	e8 12 e9 ff ff       	call   80058e <_panic>

00801c7c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c7c:	55                   	push   %ebp
  801c7d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c7f:	6a 00                	push   $0x0
  801c81:	6a 00                	push   $0x0
  801c83:	6a 00                	push   $0x0
  801c85:	ff 75 0c             	pushl  0xc(%ebp)
  801c88:	ff 75 08             	pushl  0x8(%ebp)
  801c8b:	6a 33                	push   $0x33
  801c8d:	e8 af fa ff ff       	call   801741 <syscall>
  801c92:	83 c4 18             	add    $0x18,%esp
	return;
  801c95:	90                   	nop
}
  801c96:	c9                   	leave  
  801c97:	c3                   	ret    

00801c98 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c98:	55                   	push   %ebp
  801c99:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c9b:	6a 00                	push   $0x0
  801c9d:	6a 00                	push   $0x0
  801c9f:	6a 00                	push   $0x0
  801ca1:	ff 75 0c             	pushl  0xc(%ebp)
  801ca4:	ff 75 08             	pushl  0x8(%ebp)
  801ca7:	6a 34                	push   $0x34
  801ca9:	e8 93 fa ff ff       	call   801741 <syscall>
  801cae:	83 c4 18             	add    $0x18,%esp
	return ;
  801cb1:	90                   	nop
}
  801cb2:	c9                   	leave  
  801cb3:	c3                   	ret    

00801cb4 <ipc_create_data_message>:

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg)
{
  801cb4:	55                   	push   %ebp
  801cb5:	89 e5                	mov    %esp,%ebp
  801cb7:	83 ec 18             	sub    $0x18,%esp
  801cba:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cbd:	66 89 45 f4          	mov    %ax,-0xc(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if (msg == NULL || length > MSG_MAX_SIZE || (length > 0 && data == NULL))
  801cc1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801cc5:	74 15                	je     801cdc <ipc_create_data_message+0x28>
  801cc7:	66 81 7d f4 80 00    	cmpw   $0x80,-0xc(%ebp)
  801ccd:	77 0d                	ja     801cdc <ipc_create_data_message+0x28>
  801ccf:	66 83 7d f4 00       	cmpw   $0x0,-0xc(%ebp)
  801cd4:	74 0d                	je     801ce3 <ipc_create_data_message+0x2f>
  801cd6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cda:	75 07                	jne    801ce3 <ipc_create_data_message+0x2f>
			return E_MB_INV_MSG;
  801cdc:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801ce1:	eb 4c                	jmp    801d2f <ipc_create_data_message+0x7b>

		msg->type = MSG_DATA;
  801ce3:	8b 45 10             	mov    0x10(%ebp),%eax
  801ce6:	c6 40 08 01          	movb   $0x1,0x8(%eax)
		msg->length = length;
  801cea:	8b 55 10             	mov    0x10(%ebp),%edx
  801ced:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cf0:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
		memset(msg->data, 0, MSG_MAX_SIZE);
  801cf7:	8b 45 10             	mov    0x10(%ebp),%eax
  801cfa:	83 c0 09             	add    $0x9,%eax
  801cfd:	83 ec 04             	sub    $0x4,%esp
  801d00:	68 80 00 00 00       	push   $0x80
  801d05:	6a 00                	push   $0x0
  801d07:	50                   	push   %eax
  801d08:	e8 16 f4 ff ff       	call   801123 <memset>
  801d0d:	83 c4 10             	add    $0x10,%esp
		memcpy(msg->data, data, length);
  801d10:	0f b7 45 f4          	movzwl -0xc(%ebp),%eax
  801d14:	8b 55 10             	mov    0x10(%ebp),%edx
  801d17:	83 c2 09             	add    $0x9,%edx
  801d1a:	83 ec 04             	sub    $0x4,%esp
  801d1d:	50                   	push   %eax
  801d1e:	ff 75 08             	pushl  0x8(%ebp)
  801d21:	52                   	push   %edx
  801d22:	e8 9f f4 ff ff       	call   8011c6 <memcpy>
  801d27:	83 c4 10             	add    $0x10,%esp
	return 0;
  801d2a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d2f:	c9                   	leave  
  801d30:	c3                   	ret    

00801d31 <ipc_send>:
int ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801d31:	55                   	push   %ebp
  801d32:	89 e5                	mov    %esp,%ebp
  801d34:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if (msg == NULL)
  801d37:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d3b:	75 07                	jne    801d44 <ipc_send+0x13>
			return E_MB_OPER_FAILED;
  801d3d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d42:	eb 69                	jmp    801dad <ipc_send+0x7c>
		if (msg->senderID != (uint32)myEnv->env_id)
  801d44:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d47:	8b 10                	mov    (%eax),%edx
  801d49:	a1 20 30 80 00       	mov    0x803020,%eax
  801d4e:	8b 00                	mov    (%eax),%eax
  801d50:	39 c2                	cmp    %eax,%edx
  801d52:	74 07                	je     801d5b <ipc_send+0x2a>
			return E_MB_OPER_FAILED;
  801d54:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d59:	eb 52                	jmp    801dad <ipc_send+0x7c>
		if (msg->type == MSG_DATA && msg->length > MSG_MAX_SIZE)
  801d5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d5e:	8a 40 08             	mov    0x8(%eax),%al
  801d61:	3c 01                	cmp    $0x1,%al
  801d63:	75 17                	jne    801d7c <ipc_send+0x4b>
  801d65:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d68:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d6f:	66 3d 80 00          	cmp    $0x80,%ax
  801d73:	76 07                	jbe    801d7c <ipc_send+0x4b>
			return E_MB_OPER_FAILED;
  801d75:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d7a:	eb 31                	jmp    801dad <ipc_send+0x7c>

		int ret = sys_ipc_send(destMailboxHandle, msg);
  801d7c:	83 ec 08             	sub    $0x8,%esp
  801d7f:	ff 75 0c             	pushl  0xc(%ebp)
  801d82:	ff 75 08             	pushl  0x8(%ebp)
  801d85:	e8 83 02 00 00       	call   80200d <sys_ipc_send>
  801d8a:	83 c4 10             	add    $0x10,%esp
  801d8d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (ret < 0)
  801d90:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d94:	79 14                	jns    801daa <ipc_send+0x79>
			panic("ipc_send: sys_ipc_send failed with error %d", ret);
  801d96:	ff 75 f4             	pushl  -0xc(%ebp)
  801d99:	68 48 2c 80 00       	push   $0x802c48
  801d9e:	6a 27                	push   $0x27
  801da0:	68 74 2c 80 00       	push   $0x802c74
  801da5:	e8 e4 e7 ff ff       	call   80058e <_panic>
		return ret;
  801daa:	8b 45 f4             	mov    -0xc(%ebp),%eax

}
  801dad:	c9                   	leave  
  801dae:	c3                   	ret    

00801daf <ipc_receive>:
int ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801daf:	55                   	push   %ebp
  801db0:	89 e5                	mov    %esp,%ebp
  801db2:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if (msg == NULL || msg->length > MSG_MAX_SIZE)
  801db5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801db9:	74 10                	je     801dcb <ipc_receive+0x1c>
  801dbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dbe:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801dc5:	66 3d 80 00          	cmp    $0x80,%ax
  801dc9:	76 07                	jbe    801dd2 <ipc_receive+0x23>
			return E_MB_OPER_FAILED;
  801dcb:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dd0:	eb 54                	jmp    801e26 <ipc_receive+0x77>
		if (msg->receiverID != (uint32)myEnv->env_id && msg->receiverID != UINT_MAX)
  801dd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd5:	8b 50 04             	mov    0x4(%eax),%edx
  801dd8:	a1 20 30 80 00       	mov    0x803020,%eax
  801ddd:	8b 00                	mov    (%eax),%eax
  801ddf:	39 c2                	cmp    %eax,%edx
  801de1:	74 12                	je     801df5 <ipc_receive+0x46>
  801de3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801de6:	8b 40 04             	mov    0x4(%eax),%eax
  801de9:	83 f8 ff             	cmp    $0xffffffff,%eax
  801dec:	74 07                	je     801df5 <ipc_receive+0x46>
			return E_MB_OPER_FAILED;
  801dee:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801df3:	eb 31                	jmp    801e26 <ipc_receive+0x77>

		int ret = sys_ipc_receive(srcMailboxHandle, msg);
  801df5:	83 ec 08             	sub    $0x8,%esp
  801df8:	ff 75 0c             	pushl  0xc(%ebp)
  801dfb:	ff 75 08             	pushl  0x8(%ebp)
  801dfe:	e8 2c 02 00 00       	call   80202f <sys_ipc_receive>
  801e03:	83 c4 10             	add    $0x10,%esp
  801e06:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (ret < 0)
  801e09:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e0d:	79 14                	jns    801e23 <ipc_receive+0x74>
			panic("ipc_receive: sys_ipc_receive failed with error %d", ret);
  801e0f:	ff 75 f4             	pushl  -0xc(%ebp)
  801e12:	68 80 2c 80 00       	push   $0x802c80
  801e17:	6a 38                	push   $0x38
  801e19:	68 74 2c 80 00       	push   $0x802c74
  801e1e:	e8 6b e7 ff ff       	call   80058e <_panic>
		return ret;
  801e23:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e26:	c9                   	leave  
  801e27:	c3                   	ret    

00801e28 <ipc_broadcast>:
int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801e28:	55                   	push   %ebp
  801e29:	89 e5                	mov    %esp,%ebp
  801e2b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	panic("ipc_broadcast() is not implemented yet...!!");
  801e2e:	83 ec 04             	sub    $0x4,%esp
  801e31:	68 b4 2c 80 00       	push   $0x802cb4
  801e36:	6a 40                	push   $0x40
  801e38:	68 74 2c 80 00       	push   $0x802c74
  801e3d:	e8 4c e7 ff ff       	call   80058e <_panic>

00801e42 <ipc_create_mailbox>:
}

/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801e42:	55                   	push   %ebp
  801e43:	89 e5                	mov    %esp,%ebp
  801e45:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801e48:	a1 20 30 80 00       	mov    0x803020,%eax
  801e4d:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801e53:	83 f8 20             	cmp    $0x20,%eax
  801e56:	75 21                	jne    801e79 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801e58:	a1 20 30 80 00       	mov    0x803020,%eax
  801e5d:	8b 00                	mov    (%eax),%eax
  801e5f:	83 ec 04             	sub    $0x4,%esp
  801e62:	50                   	push   %eax
  801e63:	68 e0 2c 80 00       	push   $0x802ce0
  801e68:	6a 7c                	push   $0x7c
  801e6a:	e8 1a ea ff ff       	call   800889 <cprintf_colored>
  801e6f:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801e72:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e77:	eb 21                	jmp    801e9a <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801e79:	83 ec 0c             	sub    $0xc,%esp
  801e7c:	ff 75 08             	pushl  0x8(%ebp)
  801e7f:	e8 48 01 00 00       	call   801fcc <sys_ipc_create_mailbox>
  801e84:	83 c4 10             	add    $0x10,%esp
  801e87:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801e8a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e8e:	79 07                	jns    801e97 <ipc_create_mailbox+0x55>
  801e90:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e95:	eb 03                	jmp    801e9a <ipc_create_mailbox+0x58>
	return ret;
  801e97:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e9a:	c9                   	leave  
  801e9b:	c3                   	ret    

00801e9c <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801e9c:	55                   	push   %ebp
  801e9d:	89 e5                	mov    %esp,%ebp
  801e9f:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801ea2:	83 ec 0c             	sub    $0xc,%esp
  801ea5:	ff 75 08             	pushl  0x8(%ebp)
  801ea8:	e8 40 01 00 00       	call   801fed <sys_ipc_delete_mailbox>
  801ead:	83 c4 10             	add    $0x10,%esp
  801eb0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801eb3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801eb7:	79 07                	jns    801ec0 <ipc_delete_mailbox+0x24>
  801eb9:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ebe:	eb 05                	jmp    801ec5 <ipc_delete_mailbox+0x29>
	return 0;
  801ec0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ec5:	c9                   	leave  
  801ec6:	c3                   	ret    

00801ec7 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801ec7:	55                   	push   %ebp
  801ec8:	89 e5                	mov    %esp,%ebp
  801eca:	83 ec 28             	sub    $0x28,%esp
  801ecd:	8b 45 10             	mov    0x10(%ebp),%eax
  801ed0:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801ed3:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801ed7:	75 21                	jne    801efa <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801ed9:	a1 20 30 80 00       	mov    0x803020,%eax
  801ede:	8b 00                	mov    (%eax),%eax
  801ee0:	ff 75 0c             	pushl  0xc(%ebp)
  801ee3:	50                   	push   %eax
  801ee4:	68 14 2d 80 00       	push   $0x802d14
  801ee9:	6a 7c                	push   $0x7c
  801eeb:	e8 99 e9 ff ff       	call   800889 <cprintf_colored>
  801ef0:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801ef3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ef8:	eb 5a                	jmp    801f54 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801efa:	a1 20 30 80 00       	mov    0x803020,%eax
  801eff:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801f05:	83 f8 20             	cmp    $0x20,%eax
  801f08:	75 21                	jne    801f2b <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801f0a:	a1 20 30 80 00       	mov    0x803020,%eax
  801f0f:	8b 00                	mov    (%eax),%eax
  801f11:	83 ec 04             	sub    $0x4,%esp
  801f14:	50                   	push   %eax
  801f15:	68 54 2d 80 00       	push   $0x802d54
  801f1a:	6a 7c                	push   $0x7c
  801f1c:	e8 68 e9 ff ff       	call   800889 <cprintf_colored>
  801f21:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f24:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f29:	eb 29                	jmp    801f54 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801f2b:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801f2f:	83 ec 04             	sub    $0x4,%esp
  801f32:	50                   	push   %eax
  801f33:	ff 75 0c             	pushl  0xc(%ebp)
  801f36:	ff 75 08             	pushl  0x8(%ebp)
  801f39:	e8 43 00 00 00       	call   801f81 <sys_ipc_connect>
  801f3e:	83 c4 10             	add    $0x10,%esp
  801f41:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801f44:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f48:	79 07                	jns    801f51 <ipc_connect+0x8a>
  801f4a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f4f:	eb 03                	jmp    801f54 <ipc_connect+0x8d>
		return ret;
  801f51:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f54:	c9                   	leave  
  801f55:	c3                   	ret    

00801f56 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801f56:	55                   	push   %ebp
  801f57:	89 e5                	mov    %esp,%ebp
  801f59:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801f5c:	83 ec 0c             	sub    $0xc,%esp
  801f5f:	ff 75 08             	pushl  0x8(%ebp)
  801f62:	e8 45 00 00 00       	call   801fac <sys_ipc_disconnect>
  801f67:	83 c4 10             	add    $0x10,%esp
  801f6a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801f6d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f71:	79 07                	jns    801f7a <ipc_disconnect+0x24>
  801f73:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f78:	eb 05                	jmp    801f7f <ipc_disconnect+0x29>
	return 0;
  801f7a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801f7f:	c9                   	leave  
  801f80:	c3                   	ret    

00801f81 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801f81:	55                   	push   %ebp
  801f82:	89 e5                	mov    %esp,%ebp
  801f84:	83 ec 18             	sub    $0x18,%esp
  801f87:	8b 45 10             	mov    0x10(%ebp),%eax
  801f8a:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801f8d:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801f91:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f94:	83 ec 08             	sub    $0x8,%esp
  801f97:	6a 00                	push   $0x0
  801f99:	6a 00                	push   $0x0
  801f9b:	52                   	push   %edx
  801f9c:	50                   	push   %eax
  801f9d:	ff 75 08             	pushl  0x8(%ebp)
  801fa0:	6a 2c                	push   $0x2c
  801fa2:	e8 9a f7 ff ff       	call   801741 <syscall>
  801fa7:	83 c4 20             	add    $0x20,%esp
}
  801faa:	c9                   	leave  
  801fab:	c3                   	ret    

00801fac <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801fac:	55                   	push   %ebp
  801fad:	89 e5                	mov    %esp,%ebp
  801faf:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801fb2:	83 ec 08             	sub    $0x8,%esp
  801fb5:	6a 00                	push   $0x0
  801fb7:	6a 00                	push   $0x0
  801fb9:	6a 00                	push   $0x0
  801fbb:	6a 00                	push   $0x0
  801fbd:	ff 75 08             	pushl  0x8(%ebp)
  801fc0:	6a 2d                	push   $0x2d
  801fc2:	e8 7a f7 ff ff       	call   801741 <syscall>
  801fc7:	83 c4 20             	add    $0x20,%esp
}
  801fca:	c9                   	leave  
  801fcb:	c3                   	ret    

00801fcc <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  801fcc:	55                   	push   %ebp
  801fcd:	89 e5                	mov    %esp,%ebp
  801fcf:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  801fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd5:	83 ec 08             	sub    $0x8,%esp
  801fd8:	6a 00                	push   $0x0
  801fda:	6a 00                	push   $0x0
  801fdc:	6a 00                	push   $0x0
  801fde:	6a 00                	push   $0x0
  801fe0:	50                   	push   %eax
  801fe1:	6a 2e                	push   $0x2e
  801fe3:	e8 59 f7 ff ff       	call   801741 <syscall>
  801fe8:	83 c4 20             	add    $0x20,%esp
}
  801feb:	c9                   	leave  
  801fec:	c3                   	ret    

00801fed <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  801fed:	55                   	push   %ebp
  801fee:	89 e5                	mov    %esp,%ebp
  801ff0:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  801ff3:	83 ec 08             	sub    $0x8,%esp
  801ff6:	6a 00                	push   $0x0
  801ff8:	6a 00                	push   $0x0
  801ffa:	6a 00                	push   $0x0
  801ffc:	6a 00                	push   $0x0
  801ffe:	ff 75 08             	pushl  0x8(%ebp)
  802001:	6a 2f                	push   $0x2f
  802003:	e8 39 f7 ff ff       	call   801741 <syscall>
  802008:	83 c4 20             	add    $0x20,%esp
}
  80200b:	c9                   	leave  
  80200c:	c3                   	ret    

0080200d <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  80200d:	55                   	push   %ebp
  80200e:	89 e5                	mov    %esp,%ebp
  802010:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802013:	8b 45 0c             	mov    0xc(%ebp),%eax
  802016:	83 ec 08             	sub    $0x8,%esp
  802019:	6a 00                	push   $0x0
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	50                   	push   %eax
  802020:	ff 75 08             	pushl  0x8(%ebp)
  802023:	6a 30                	push   $0x30
  802025:	e8 17 f7 ff ff       	call   801741 <syscall>
  80202a:	83 c4 20             	add    $0x20,%esp
}
  80202d:	c9                   	leave  
  80202e:	c3                   	ret    

0080202f <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  80202f:	55                   	push   %ebp
  802030:	89 e5                	mov    %esp,%ebp
  802032:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  802035:	8b 45 0c             	mov    0xc(%ebp),%eax
  802038:	83 ec 08             	sub    $0x8,%esp
  80203b:	6a 00                	push   $0x0
  80203d:	6a 00                	push   $0x0
  80203f:	6a 00                	push   $0x0
  802041:	50                   	push   %eax
  802042:	ff 75 08             	pushl  0x8(%ebp)
  802045:	6a 31                	push   $0x31
  802047:	e8 f5 f6 ff ff       	call   801741 <syscall>
  80204c:	83 c4 20             	add    $0x20,%esp
}
  80204f:	c9                   	leave  
  802050:	c3                   	ret    

00802051 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  802051:	55                   	push   %ebp
  802052:	89 e5                	mov    %esp,%ebp
  802054:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802057:	8b 45 0c             	mov    0xc(%ebp),%eax
  80205a:	83 ec 08             	sub    $0x8,%esp
  80205d:	6a 00                	push   $0x0
  80205f:	6a 00                	push   $0x0
  802061:	6a 00                	push   $0x0
  802063:	50                   	push   %eax
  802064:	ff 75 08             	pushl  0x8(%ebp)
  802067:	6a 32                	push   $0x32
  802069:	e8 d3 f6 ff ff       	call   801741 <syscall>
  80206e:	83 c4 20             	add    $0x20,%esp
}
  802071:	c9                   	leave  
  802072:	c3                   	ret    
  802073:	90                   	nop

00802074 <__udivdi3>:
  802074:	55                   	push   %ebp
  802075:	57                   	push   %edi
  802076:	56                   	push   %esi
  802077:	53                   	push   %ebx
  802078:	83 ec 1c             	sub    $0x1c,%esp
  80207b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80207f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802083:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802087:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80208b:	89 ca                	mov    %ecx,%edx
  80208d:	89 f8                	mov    %edi,%eax
  80208f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802093:	85 f6                	test   %esi,%esi
  802095:	75 2d                	jne    8020c4 <__udivdi3+0x50>
  802097:	39 cf                	cmp    %ecx,%edi
  802099:	77 65                	ja     802100 <__udivdi3+0x8c>
  80209b:	89 fd                	mov    %edi,%ebp
  80209d:	85 ff                	test   %edi,%edi
  80209f:	75 0b                	jne    8020ac <__udivdi3+0x38>
  8020a1:	b8 01 00 00 00       	mov    $0x1,%eax
  8020a6:	31 d2                	xor    %edx,%edx
  8020a8:	f7 f7                	div    %edi
  8020aa:	89 c5                	mov    %eax,%ebp
  8020ac:	31 d2                	xor    %edx,%edx
  8020ae:	89 c8                	mov    %ecx,%eax
  8020b0:	f7 f5                	div    %ebp
  8020b2:	89 c1                	mov    %eax,%ecx
  8020b4:	89 d8                	mov    %ebx,%eax
  8020b6:	f7 f5                	div    %ebp
  8020b8:	89 cf                	mov    %ecx,%edi
  8020ba:	89 fa                	mov    %edi,%edx
  8020bc:	83 c4 1c             	add    $0x1c,%esp
  8020bf:	5b                   	pop    %ebx
  8020c0:	5e                   	pop    %esi
  8020c1:	5f                   	pop    %edi
  8020c2:	5d                   	pop    %ebp
  8020c3:	c3                   	ret    
  8020c4:	39 ce                	cmp    %ecx,%esi
  8020c6:	77 28                	ja     8020f0 <__udivdi3+0x7c>
  8020c8:	0f bd fe             	bsr    %esi,%edi
  8020cb:	83 f7 1f             	xor    $0x1f,%edi
  8020ce:	75 40                	jne    802110 <__udivdi3+0x9c>
  8020d0:	39 ce                	cmp    %ecx,%esi
  8020d2:	72 0a                	jb     8020de <__udivdi3+0x6a>
  8020d4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8020d8:	0f 87 9e 00 00 00    	ja     80217c <__udivdi3+0x108>
  8020de:	b8 01 00 00 00       	mov    $0x1,%eax
  8020e3:	89 fa                	mov    %edi,%edx
  8020e5:	83 c4 1c             	add    $0x1c,%esp
  8020e8:	5b                   	pop    %ebx
  8020e9:	5e                   	pop    %esi
  8020ea:	5f                   	pop    %edi
  8020eb:	5d                   	pop    %ebp
  8020ec:	c3                   	ret    
  8020ed:	8d 76 00             	lea    0x0(%esi),%esi
  8020f0:	31 ff                	xor    %edi,%edi
  8020f2:	31 c0                	xor    %eax,%eax
  8020f4:	89 fa                	mov    %edi,%edx
  8020f6:	83 c4 1c             	add    $0x1c,%esp
  8020f9:	5b                   	pop    %ebx
  8020fa:	5e                   	pop    %esi
  8020fb:	5f                   	pop    %edi
  8020fc:	5d                   	pop    %ebp
  8020fd:	c3                   	ret    
  8020fe:	66 90                	xchg   %ax,%ax
  802100:	89 d8                	mov    %ebx,%eax
  802102:	f7 f7                	div    %edi
  802104:	31 ff                	xor    %edi,%edi
  802106:	89 fa                	mov    %edi,%edx
  802108:	83 c4 1c             	add    $0x1c,%esp
  80210b:	5b                   	pop    %ebx
  80210c:	5e                   	pop    %esi
  80210d:	5f                   	pop    %edi
  80210e:	5d                   	pop    %ebp
  80210f:	c3                   	ret    
  802110:	bd 20 00 00 00       	mov    $0x20,%ebp
  802115:	89 eb                	mov    %ebp,%ebx
  802117:	29 fb                	sub    %edi,%ebx
  802119:	89 f9                	mov    %edi,%ecx
  80211b:	d3 e6                	shl    %cl,%esi
  80211d:	89 c5                	mov    %eax,%ebp
  80211f:	88 d9                	mov    %bl,%cl
  802121:	d3 ed                	shr    %cl,%ebp
  802123:	89 e9                	mov    %ebp,%ecx
  802125:	09 f1                	or     %esi,%ecx
  802127:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80212b:	89 f9                	mov    %edi,%ecx
  80212d:	d3 e0                	shl    %cl,%eax
  80212f:	89 c5                	mov    %eax,%ebp
  802131:	89 d6                	mov    %edx,%esi
  802133:	88 d9                	mov    %bl,%cl
  802135:	d3 ee                	shr    %cl,%esi
  802137:	89 f9                	mov    %edi,%ecx
  802139:	d3 e2                	shl    %cl,%edx
  80213b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80213f:	88 d9                	mov    %bl,%cl
  802141:	d3 e8                	shr    %cl,%eax
  802143:	09 c2                	or     %eax,%edx
  802145:	89 d0                	mov    %edx,%eax
  802147:	89 f2                	mov    %esi,%edx
  802149:	f7 74 24 0c          	divl   0xc(%esp)
  80214d:	89 d6                	mov    %edx,%esi
  80214f:	89 c3                	mov    %eax,%ebx
  802151:	f7 e5                	mul    %ebp
  802153:	39 d6                	cmp    %edx,%esi
  802155:	72 19                	jb     802170 <__udivdi3+0xfc>
  802157:	74 0b                	je     802164 <__udivdi3+0xf0>
  802159:	89 d8                	mov    %ebx,%eax
  80215b:	31 ff                	xor    %edi,%edi
  80215d:	e9 58 ff ff ff       	jmp    8020ba <__udivdi3+0x46>
  802162:	66 90                	xchg   %ax,%ax
  802164:	8b 54 24 08          	mov    0x8(%esp),%edx
  802168:	89 f9                	mov    %edi,%ecx
  80216a:	d3 e2                	shl    %cl,%edx
  80216c:	39 c2                	cmp    %eax,%edx
  80216e:	73 e9                	jae    802159 <__udivdi3+0xe5>
  802170:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802173:	31 ff                	xor    %edi,%edi
  802175:	e9 40 ff ff ff       	jmp    8020ba <__udivdi3+0x46>
  80217a:	66 90                	xchg   %ax,%ax
  80217c:	31 c0                	xor    %eax,%eax
  80217e:	e9 37 ff ff ff       	jmp    8020ba <__udivdi3+0x46>
  802183:	90                   	nop

00802184 <__umoddi3>:
  802184:	55                   	push   %ebp
  802185:	57                   	push   %edi
  802186:	56                   	push   %esi
  802187:	53                   	push   %ebx
  802188:	83 ec 1c             	sub    $0x1c,%esp
  80218b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80218f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802193:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802197:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80219b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80219f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8021a3:	89 f3                	mov    %esi,%ebx
  8021a5:	89 fa                	mov    %edi,%edx
  8021a7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021ab:	89 34 24             	mov    %esi,(%esp)
  8021ae:	85 c0                	test   %eax,%eax
  8021b0:	75 1a                	jne    8021cc <__umoddi3+0x48>
  8021b2:	39 f7                	cmp    %esi,%edi
  8021b4:	0f 86 a2 00 00 00    	jbe    80225c <__umoddi3+0xd8>
  8021ba:	89 c8                	mov    %ecx,%eax
  8021bc:	89 f2                	mov    %esi,%edx
  8021be:	f7 f7                	div    %edi
  8021c0:	89 d0                	mov    %edx,%eax
  8021c2:	31 d2                	xor    %edx,%edx
  8021c4:	83 c4 1c             	add    $0x1c,%esp
  8021c7:	5b                   	pop    %ebx
  8021c8:	5e                   	pop    %esi
  8021c9:	5f                   	pop    %edi
  8021ca:	5d                   	pop    %ebp
  8021cb:	c3                   	ret    
  8021cc:	39 f0                	cmp    %esi,%eax
  8021ce:	0f 87 ac 00 00 00    	ja     802280 <__umoddi3+0xfc>
  8021d4:	0f bd e8             	bsr    %eax,%ebp
  8021d7:	83 f5 1f             	xor    $0x1f,%ebp
  8021da:	0f 84 ac 00 00 00    	je     80228c <__umoddi3+0x108>
  8021e0:	bf 20 00 00 00       	mov    $0x20,%edi
  8021e5:	29 ef                	sub    %ebp,%edi
  8021e7:	89 fe                	mov    %edi,%esi
  8021e9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8021ed:	89 e9                	mov    %ebp,%ecx
  8021ef:	d3 e0                	shl    %cl,%eax
  8021f1:	89 d7                	mov    %edx,%edi
  8021f3:	89 f1                	mov    %esi,%ecx
  8021f5:	d3 ef                	shr    %cl,%edi
  8021f7:	09 c7                	or     %eax,%edi
  8021f9:	89 e9                	mov    %ebp,%ecx
  8021fb:	d3 e2                	shl    %cl,%edx
  8021fd:	89 14 24             	mov    %edx,(%esp)
  802200:	89 d8                	mov    %ebx,%eax
  802202:	d3 e0                	shl    %cl,%eax
  802204:	89 c2                	mov    %eax,%edx
  802206:	8b 44 24 08          	mov    0x8(%esp),%eax
  80220a:	d3 e0                	shl    %cl,%eax
  80220c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802210:	8b 44 24 08          	mov    0x8(%esp),%eax
  802214:	89 f1                	mov    %esi,%ecx
  802216:	d3 e8                	shr    %cl,%eax
  802218:	09 d0                	or     %edx,%eax
  80221a:	d3 eb                	shr    %cl,%ebx
  80221c:	89 da                	mov    %ebx,%edx
  80221e:	f7 f7                	div    %edi
  802220:	89 d3                	mov    %edx,%ebx
  802222:	f7 24 24             	mull   (%esp)
  802225:	89 c6                	mov    %eax,%esi
  802227:	89 d1                	mov    %edx,%ecx
  802229:	39 d3                	cmp    %edx,%ebx
  80222b:	0f 82 87 00 00 00    	jb     8022b8 <__umoddi3+0x134>
  802231:	0f 84 91 00 00 00    	je     8022c8 <__umoddi3+0x144>
  802237:	8b 54 24 04          	mov    0x4(%esp),%edx
  80223b:	29 f2                	sub    %esi,%edx
  80223d:	19 cb                	sbb    %ecx,%ebx
  80223f:	89 d8                	mov    %ebx,%eax
  802241:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802245:	d3 e0                	shl    %cl,%eax
  802247:	89 e9                	mov    %ebp,%ecx
  802249:	d3 ea                	shr    %cl,%edx
  80224b:	09 d0                	or     %edx,%eax
  80224d:	89 e9                	mov    %ebp,%ecx
  80224f:	d3 eb                	shr    %cl,%ebx
  802251:	89 da                	mov    %ebx,%edx
  802253:	83 c4 1c             	add    $0x1c,%esp
  802256:	5b                   	pop    %ebx
  802257:	5e                   	pop    %esi
  802258:	5f                   	pop    %edi
  802259:	5d                   	pop    %ebp
  80225a:	c3                   	ret    
  80225b:	90                   	nop
  80225c:	89 fd                	mov    %edi,%ebp
  80225e:	85 ff                	test   %edi,%edi
  802260:	75 0b                	jne    80226d <__umoddi3+0xe9>
  802262:	b8 01 00 00 00       	mov    $0x1,%eax
  802267:	31 d2                	xor    %edx,%edx
  802269:	f7 f7                	div    %edi
  80226b:	89 c5                	mov    %eax,%ebp
  80226d:	89 f0                	mov    %esi,%eax
  80226f:	31 d2                	xor    %edx,%edx
  802271:	f7 f5                	div    %ebp
  802273:	89 c8                	mov    %ecx,%eax
  802275:	f7 f5                	div    %ebp
  802277:	89 d0                	mov    %edx,%eax
  802279:	e9 44 ff ff ff       	jmp    8021c2 <__umoddi3+0x3e>
  80227e:	66 90                	xchg   %ax,%ax
  802280:	89 c8                	mov    %ecx,%eax
  802282:	89 f2                	mov    %esi,%edx
  802284:	83 c4 1c             	add    $0x1c,%esp
  802287:	5b                   	pop    %ebx
  802288:	5e                   	pop    %esi
  802289:	5f                   	pop    %edi
  80228a:	5d                   	pop    %ebp
  80228b:	c3                   	ret    
  80228c:	3b 04 24             	cmp    (%esp),%eax
  80228f:	72 06                	jb     802297 <__umoddi3+0x113>
  802291:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802295:	77 0f                	ja     8022a6 <__umoddi3+0x122>
  802297:	89 f2                	mov    %esi,%edx
  802299:	29 f9                	sub    %edi,%ecx
  80229b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80229f:	89 14 24             	mov    %edx,(%esp)
  8022a2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8022a6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8022aa:	8b 14 24             	mov    (%esp),%edx
  8022ad:	83 c4 1c             	add    $0x1c,%esp
  8022b0:	5b                   	pop    %ebx
  8022b1:	5e                   	pop    %esi
  8022b2:	5f                   	pop    %edi
  8022b3:	5d                   	pop    %ebp
  8022b4:	c3                   	ret    
  8022b5:	8d 76 00             	lea    0x0(%esi),%esi
  8022b8:	2b 04 24             	sub    (%esp),%eax
  8022bb:	19 fa                	sbb    %edi,%edx
  8022bd:	89 d1                	mov    %edx,%ecx
  8022bf:	89 c6                	mov    %eax,%esi
  8022c1:	e9 71 ff ff ff       	jmp    802237 <__umoddi3+0xb3>
  8022c6:	66 90                	xchg   %ax,%ax
  8022c8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8022cc:	72 ea                	jb     8022b8 <__umoddi3+0x134>
  8022ce:	89 d9                	mov    %ebx,%ecx
  8022d0:	e9 62 ff ff ff       	jmp    802237 <__umoddi3+0xb3>
