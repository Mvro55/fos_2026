
obj/user/ipc1_2:     file format elf32-i386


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
  800031:	e8 93 02 00 00       	call   8002c9 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
 */
#include <inc/lib.h>
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec c8 01 00 00    	sub    $0x1c8,%esp
	printStats = 0;
  800041:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800048:	00 00 00 
	rsttst();
  80004b:	e8 37 1a 00 00       	call   801a87 <rsttst>
	int ret;

	//Env ID
	int envID = myEnv->env_id;
  800050:	a1 20 30 80 00       	mov    0x803020,%eax
  800055:	8b 00                	mov    (%eax),%eax
  800057:	89 45 f4             	mov    %eax,-0xc(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  80005a:	83 ec 08             	sub    $0x8,%esp
  80005d:	8d 45 a8             	lea    -0x58(%ebp),%eax
  800060:	50                   	push   %eax
  800061:	ff 75 f4             	pushl  -0xc(%ebp)
  800064:	e8 d8 13 00 00       	call   801441 <ltostr>
  800069:	83 c4 10             	add    $0x10,%esp

	//Load Sender & Receiver
	cprintf_colored(TEXT_cyan, "%~\n1. Load Sender & Receiver\n") ;
  80006c:	83 ec 08             	sub    $0x8,%esp
  80006f:	68 60 23 80 00       	push   $0x802360
  800074:	6a 03                	push   $0x3
  800076:	e8 c5 07 00 00       	call   800840 <cprintf_colored>
  80007b:	83 c4 10             	add    $0x10,%esp
	int32 envIdSender = sys_create_env("ipc1_sender1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  80007e:	a1 20 30 80 00       	mov    0x803020,%eax
  800083:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800089:	a1 20 30 80 00       	mov    0x803020,%eax
  80008e:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800094:	a1 20 30 80 00       	mov    0x803020,%eax
  800099:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80009f:	51                   	push   %ecx
  8000a0:	52                   	push   %edx
  8000a1:	50                   	push   %eax
  8000a2:	68 7e 23 80 00       	push   $0x80237e
  8000a7:	e8 c5 18 00 00       	call   801971 <sys_create_env>
  8000ac:	83 c4 10             	add    $0x10,%esp
  8000af:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int32 envIdReceiver = sys_create_env("ipc1_receiver1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  8000b2:	a1 20 30 80 00       	mov    0x803020,%eax
  8000b7:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8000bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8000c2:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8000c8:	a1 20 30 80 00       	mov    0x803020,%eax
  8000cd:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8000d3:	51                   	push   %ecx
  8000d4:	52                   	push   %edx
  8000d5:	50                   	push   %eax
  8000d6:	68 8b 23 80 00       	push   $0x80238b
  8000db:	e8 91 18 00 00       	call   801971 <sys_create_env>
  8000e0:	83 c4 10             	add    $0x10,%esp
  8000e3:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if (envIdSender == E_ENV_CREATION_ERROR || envIdReceiver == E_ENV_CREATION_ERROR)
  8000e6:	83 7d f0 ee          	cmpl   $0xffffffee,-0x10(%ebp)
  8000ea:	74 06                	je     8000f2 <_main+0xba>
  8000ec:	83 7d ec ee          	cmpl   $0xffffffee,-0x14(%ebp)
  8000f0:	75 14                	jne    800106 <_main+0xce>
		panic("NO AVAILABLE ENVs...");
  8000f2:	83 ec 04             	sub    $0x4,%esp
  8000f5:	68 9a 23 80 00       	push   $0x80239a
  8000fa:	6a 1a                	push   $0x1a
  8000fc:	68 af 23 80 00       	push   $0x8023af
  800101:	e8 3f 04 00 00       	call   800545 <_panic>

	//Run Receiver
	cprintf_colored(TEXT_cyan, "%~\n2. Run Receiver\n") ;
  800106:	83 ec 08             	sub    $0x8,%esp
  800109:	68 bd 23 80 00       	push   $0x8023bd
  80010e:	6a 03                	push   $0x3
  800110:	e8 2b 07 00 00       	call   800840 <cprintf_colored>
  800115:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdReceiver);
  800118:	83 ec 0c             	sub    $0xc,%esp
  80011b:	ff 75 ec             	pushl  -0x14(%ebp)
  80011e:	e8 6c 18 00 00       	call   80198f <sys_run_env>
  800123:	83 c4 10             	add    $0x10,%esp

	//Wait a while before running the sender to ensure that the receiver is blocked
	cprintf_colored(TEXT_cyan, "%~\n3. Wait a while before running the sender to ensure that the receiver is blocked\n") ;
  800126:	83 ec 08             	sub    $0x8,%esp
  800129:	68 d4 23 80 00       	push   $0x8023d4
  80012e:	6a 03                	push   $0x3
  800130:	e8 0b 07 00 00       	call   800840 <cprintf_colored>
  800135:	83 c4 10             	add    $0x10,%esp
	env_sleep(5000);
  800138:	83 ec 0c             	sub    $0xc,%esp
  80013b:	68 88 13 00 00       	push   $0x1388
  800140:	e8 26 1b 00 00       	call   801c6b <env_sleep>
  800145:	83 c4 10             	add    $0x10,%esp

	//Run Sender
	cprintf_colored(TEXT_cyan, "%~\n4. Run Sender\n") ;
  800148:	83 ec 08             	sub    $0x8,%esp
  80014b:	68 29 24 80 00       	push   $0x802429
  800150:	6a 03                	push   $0x3
  800152:	e8 e9 06 00 00       	call   800840 <cprintf_colored>
  800157:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdSender);
  80015a:	83 ec 0c             	sub    $0xc,%esp
  80015d:	ff 75 f0             	pushl  -0x10(%ebp)
  800160:	e8 2a 18 00 00       	call   80198f <sys_run_env>
  800165:	83 c4 10             	add    $0x10,%esp

	//Send receiverID to the sender
	cprintf_colored(TEXT_cyan, "%~\n5. Send receiverID to the sender\n") ;
  800168:	83 ec 08             	sub    $0x8,%esp
  80016b:	68 3c 24 80 00       	push   $0x80243c
  800170:	6a 03                	push   $0x3
  800172:	e8 c9 06 00 00       	call   800840 <cprintf_colored>
  800177:	83 c4 10             	add    $0x10,%esp
	char receiverID[NAMELEN];
	ltostr(envIdReceiver, receiverID);
  80017a:	83 ec 08             	sub    $0x8,%esp
  80017d:	8d 85 68 ff ff ff    	lea    -0x98(%ebp),%eax
  800183:	50                   	push   %eax
  800184:	ff 75 ec             	pushl  -0x14(%ebp)
  800187:	e8 b5 12 00 00       	call   801441 <ltostr>
  80018c:	83 c4 10             	add    $0x10,%esp
	struct Message msg1 ;
	ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
  80018f:	83 ec 0c             	sub    $0xc,%esp
  800192:	8d 85 68 ff ff ff    	lea    -0x98(%ebp),%eax
  800198:	50                   	push   %eax
  800199:	e8 4e 0d 00 00       	call   800eec <strlen>
  80019e:	83 c4 10             	add    $0x10,%esp
  8001a1:	0f b7 c0             	movzwl %ax,%eax
  8001a4:	83 ec 04             	sub    $0x4,%esp
  8001a7:	8d 95 d5 fe ff ff    	lea    -0x12b(%ebp),%edx
  8001ad:	52                   	push   %edx
  8001ae:	50                   	push   %eax
  8001af:	8d 85 68 ff ff ff    	lea    -0x98(%ebp),%eax
  8001b5:	50                   	push   %eax
  8001b6:	e8 6e 1b 00 00       	call   801d29 <ipc_create_data_message>
  8001bb:	83 c4 10             	add    $0x10,%esp
  8001be:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if (ret != 0)
  8001c1:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001c5:	74 14                	je     8001db <_main+0x1a3>
		panic("Failed to create the message");
  8001c7:	83 ec 04             	sub    $0x4,%esp
  8001ca:	68 61 24 80 00       	push   $0x802461
  8001cf:	6a 2f                	push   $0x2f
  8001d1:	68 af 23 80 00       	push   $0x8023af
  8001d6:	e8 6a 03 00 00       	call   800545 <_panic>
	msg1.senderID = envID;
  8001db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8001de:	89 85 d5 fe ff ff    	mov    %eax,-0x12b(%ebp)
	msg1.receiverID = envIdSender;
  8001e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001e7:	89 85 d9 fe ff ff    	mov    %eax,-0x127(%ebp)
	{
		ret = ipc_send(0, &msg1);
  8001ed:	83 ec 08             	sub    $0x8,%esp
  8001f0:	8d 85 d5 fe ff ff    	lea    -0x12b(%ebp),%eax
  8001f6:	50                   	push   %eax
  8001f7:	6a 00                	push   $0x0
  8001f9:	e8 a8 1b 00 00       	call   801da6 <ipc_send>
  8001fe:	83 c4 10             	add    $0x10,%esp
  800201:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (ret != 0)
  800204:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800208:	74 14                	je     80021e <_main+0x1e6>
			panic("Failed to send the message");
  80020a:	83 ec 04             	sub    $0x4,%esp
  80020d:	68 7e 24 80 00       	push   $0x80247e
  800212:	6a 35                	push   $0x35
  800214:	68 af 23 80 00       	push   $0x8023af
  800219:	e8 27 03 00 00       	call   800545 <_panic>
	}

	//Wait until the sender send message(s) to receiver
	cprintf_colored(TEXT_cyan, "%~\n6. Wait until the sender send message(s) to receiver\n") ;
  80021e:	83 ec 08             	sub    $0x8,%esp
  800221:	68 9c 24 80 00       	push   $0x80249c
  800226:	6a 03                	push   $0x3
  800228:	e8 13 06 00 00       	call   800840 <cprintf_colored>
  80022d:	83 c4 10             	add    $0x10,%esp
	while (gettst() != 1);
  800230:	90                   	nop
  800231:	e8 cb 18 00 00       	call   801b01 <gettst>
  800236:	83 f8 01             	cmp    $0x1,%eax
  800239:	75 f6                	jne    800231 <_main+0x1f9>

	//Send a NULL message to the receiver
	cprintf_colored(TEXT_cyan, "%~\n7. Send a NULL message to the receiver\n") ;
  80023b:	83 ec 08             	sub    $0x8,%esp
  80023e:	68 d8 24 80 00       	push   $0x8024d8
  800243:	6a 03                	push   $0x3
  800245:	e8 f6 05 00 00       	call   800840 <cprintf_colored>
  80024a:	83 c4 10             	add    $0x10,%esp
	struct Message msg2 ;
	msg2.type = MSG_NULL ;
  80024d:	c6 85 4a fe ff ff 02 	movb   $0x2,-0x1b6(%ebp)
	msg2.senderID = envID;
  800254:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800257:	89 85 42 fe ff ff    	mov    %eax,-0x1be(%ebp)
	msg2.receiverID = envIdReceiver;
  80025d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800260:	89 85 46 fe ff ff    	mov    %eax,-0x1ba(%ebp)
	{
		ret = ipc_send(0, &msg2);
  800266:	83 ec 08             	sub    $0x8,%esp
  800269:	8d 85 42 fe ff ff    	lea    -0x1be(%ebp),%eax
  80026f:	50                   	push   %eax
  800270:	6a 00                	push   $0x0
  800272:	e8 2f 1b 00 00       	call   801da6 <ipc_send>
  800277:	83 c4 10             	add    $0x10,%esp
  80027a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (ret != 0)
  80027d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800281:	74 14                	je     800297 <_main+0x25f>
			panic("Failed to send the message");
  800283:	83 ec 04             	sub    $0x4,%esp
  800286:	68 7e 24 80 00       	push   $0x80247e
  80028b:	6a 45                	push   $0x45
  80028d:	68 af 23 80 00       	push   $0x8023af
  800292:	e8 ae 02 00 00       	call   800545 <_panic>
	}

	//Wait until acknowledgment from the receiver
	cprintf_colored(TEXT_cyan, "%~\n8. Wait until acknowledgment from the receiver\n") ;
  800297:	83 ec 08             	sub    $0x8,%esp
  80029a:	68 04 25 80 00       	push   $0x802504
  80029f:	6a 03                	push   $0x3
  8002a1:	e8 9a 05 00 00       	call   800840 <cprintf_colored>
  8002a6:	83 c4 10             	add    $0x10,%esp
	while (gettst() != 2);
  8002a9:	90                   	nop
  8002aa:	e8 52 18 00 00       	call   801b01 <gettst>
  8002af:	83 f8 02             	cmp    $0x2,%eax
  8002b2:	75 f6                	jne    8002aa <_main+0x272>

	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#1 1-1 model with blocking receiver is completed successfully!!\n\n\n");
  8002b4:	83 ec 08             	sub    $0x8,%esp
  8002b7:	68 38 25 80 00       	push   $0x802538
  8002bc:	6a 0a                	push   $0xa
  8002be:	e8 7d 05 00 00       	call   800840 <cprintf_colored>
  8002c3:	83 c4 10             	add    $0x10,%esp

}
  8002c6:	90                   	nop
  8002c7:	c9                   	leave  
  8002c8:	c3                   	ret    

008002c9 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002c9:	55                   	push   %ebp
  8002ca:	89 e5                	mov    %esp,%ebp
  8002cc:	57                   	push   %edi
  8002cd:	56                   	push   %esi
  8002ce:	53                   	push   %ebx
  8002cf:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002d5:	e8 05 17 00 00       	call   8019df <sys_getenvindex>
  8002da:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002dd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002e0:	89 d0                	mov    %edx,%eax
  8002e2:	c1 e0 03             	shl    $0x3,%eax
  8002e5:	01 d0                	add    %edx,%eax
  8002e7:	c1 e0 06             	shl    $0x6,%eax
  8002ea:	01 d0                	add    %edx,%eax
  8002ec:	c1 e0 03             	shl    $0x3,%eax
  8002ef:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002f4:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002f9:	a1 20 30 80 00       	mov    0x803020,%eax
  8002fe:	8a 40 10             	mov    0x10(%eax),%al
  800301:	84 c0                	test   %al,%al
  800303:	74 0d                	je     800312 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800305:	a1 20 30 80 00       	mov    0x803020,%eax
  80030a:	83 c0 10             	add    $0x10,%eax
  80030d:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800312:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800316:	7e 0a                	jle    800322 <libmain+0x59>
		binaryname = argv[0];
  800318:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031b:	8b 00                	mov    (%eax),%eax
  80031d:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800322:	83 ec 08             	sub    $0x8,%esp
  800325:	ff 75 0c             	pushl  0xc(%ebp)
  800328:	ff 75 08             	pushl  0x8(%ebp)
  80032b:	e8 08 fd ff ff       	call   800038 <_main>
  800330:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800333:	a1 00 30 80 00       	mov    0x803000,%eax
  800338:	85 c0                	test   %eax,%eax
  80033a:	0f 84 d3 01 00 00    	je     800513 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800340:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800346:	bb 0b 27 80 00       	mov    $0x80270b,%ebx
  80034b:	ba 0e 00 00 00       	mov    $0xe,%edx
  800350:	89 c7                	mov    %eax,%edi
  800352:	89 de                	mov    %ebx,%esi
  800354:	89 d1                	mov    %edx,%ecx
  800356:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800358:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80035e:	b9 56 00 00 00       	mov    $0x56,%ecx
  800363:	b0 00                	mov    $0x0,%al
  800365:	89 d7                	mov    %edx,%edi
  800367:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800369:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800370:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800373:	83 ec 08             	sub    $0x8,%esp
  800376:	50                   	push   %eax
  800377:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80037d:	50                   	push   %eax
  80037e:	e8 5c 18 00 00       	call   801bdf <sys_utilities>
  800383:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800386:	e8 dc 13 00 00       	call   801767 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80038b:	83 ec 0c             	sub    $0xc,%esp
  80038e:	68 a8 25 80 00       	push   $0x8025a8
  800393:	e8 7b 04 00 00       	call   800813 <cprintf>
  800398:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80039b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80039e:	85 c0                	test   %eax,%eax
  8003a0:	74 58                	je     8003fa <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003a2:	e8 56 18 00 00       	call   801bfd <sys_get_optimal_num_faults>
  8003a7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003aa:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003b0:	bb 6f 27 80 00       	mov    $0x80276f,%ebx
  8003b5:	ba 11 00 00 00       	mov    $0x11,%edx
  8003ba:	89 c7                	mov    %eax,%edi
  8003bc:	89 de                	mov    %ebx,%esi
  8003be:	89 d1                	mov    %edx,%ecx
  8003c0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003c2:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003c5:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003ca:	b0 00                	mov    $0x0,%al
  8003cc:	89 d7                	mov    %edx,%edi
  8003ce:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003d0:	83 ec 08             	sub    $0x8,%esp
  8003d3:	ff 75 dc             	pushl  -0x24(%ebp)
  8003d6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003dc:	50                   	push   %eax
  8003dd:	e8 fd 17 00 00       	call   801bdf <sys_utilities>
  8003e2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003e5:	83 ec 08             	sub    $0x8,%esp
  8003e8:	ff 75 dc             	pushl  -0x24(%ebp)
  8003eb:	68 d0 25 80 00       	push   $0x8025d0
  8003f0:	e8 1e 04 00 00       	call   800813 <cprintf>
  8003f5:	83 c4 10             	add    $0x10,%esp
  8003f8:	eb 59                	jmp    800453 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003fa:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ff:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800405:	a1 20 30 80 00       	mov    0x803020,%eax
  80040a:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800410:	83 ec 04             	sub    $0x4,%esp
  800413:	52                   	push   %edx
  800414:	50                   	push   %eax
  800415:	68 f4 25 80 00       	push   $0x8025f4
  80041a:	e8 f4 03 00 00       	call   800813 <cprintf>
  80041f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800422:	a1 20 30 80 00       	mov    0x803020,%eax
  800427:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80042d:	a1 20 30 80 00       	mov    0x803020,%eax
  800432:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800438:	a1 20 30 80 00       	mov    0x803020,%eax
  80043d:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800443:	51                   	push   %ecx
  800444:	52                   	push   %edx
  800445:	50                   	push   %eax
  800446:	68 20 26 80 00       	push   $0x802620
  80044b:	e8 c3 03 00 00       	call   800813 <cprintf>
  800450:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800453:	a1 20 30 80 00       	mov    0x803020,%eax
  800458:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80045e:	83 ec 08             	sub    $0x8,%esp
  800461:	50                   	push   %eax
  800462:	68 7d 26 80 00       	push   $0x80267d
  800467:	e8 a7 03 00 00       	call   800813 <cprintf>
  80046c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80046f:	83 ec 0c             	sub    $0xc,%esp
  800472:	68 96 26 80 00       	push   $0x802696
  800477:	e8 97 03 00 00       	call   800813 <cprintf>
  80047c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80047f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800486:	eb 28                	jmp    8004b0 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800488:	a1 20 30 80 00       	mov    0x803020,%eax
  80048d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800490:	81 c2 74 04 00 00    	add    $0x474,%edx
  800496:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800499:	83 ec 04             	sub    $0x4,%esp
  80049c:	50                   	push   %eax
  80049d:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004a0:	68 b2 26 80 00       	push   $0x8026b2
  8004a5:	e8 69 03 00 00       	call   800813 <cprintf>
  8004aa:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ad:	ff 45 e4             	incl   -0x1c(%ebp)
  8004b0:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004b4:	7e d2                	jle    800488 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004b6:	83 ec 0c             	sub    $0xc,%esp
  8004b9:	68 c1 26 80 00       	push   $0x8026c1
  8004be:	e8 50 03 00 00       	call   800813 <cprintf>
  8004c3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004c6:	a1 20 30 80 00       	mov    0x803020,%eax
  8004cb:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004d1:	83 ec 08             	sub    $0x8,%esp
  8004d4:	50                   	push   %eax
  8004d5:	68 c8 26 80 00       	push   $0x8026c8
  8004da:	e8 34 03 00 00       	call   800813 <cprintf>
  8004df:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004e2:	a1 20 30 80 00       	mov    0x803020,%eax
  8004e7:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004ed:	83 ec 08             	sub    $0x8,%esp
  8004f0:	50                   	push   %eax
  8004f1:	68 e8 26 80 00       	push   $0x8026e8
  8004f6:	e8 18 03 00 00       	call   800813 <cprintf>
  8004fb:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004fe:	83 ec 0c             	sub    $0xc,%esp
  800501:	68 a8 25 80 00       	push   $0x8025a8
  800506:	e8 08 03 00 00       	call   800813 <cprintf>
  80050b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80050e:	e8 6e 12 00 00       	call   801781 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800513:	e8 1f 00 00 00       	call   800537 <exit>
}
  800518:	90                   	nop
  800519:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80051c:	5b                   	pop    %ebx
  80051d:	5e                   	pop    %esi
  80051e:	5f                   	pop    %edi
  80051f:	5d                   	pop    %ebp
  800520:	c3                   	ret    

00800521 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800521:	55                   	push   %ebp
  800522:	89 e5                	mov    %esp,%ebp
  800524:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800527:	83 ec 0c             	sub    $0xc,%esp
  80052a:	6a 00                	push   $0x0
  80052c:	e8 7a 14 00 00       	call   8019ab <sys_destroy_env>
  800531:	83 c4 10             	add    $0x10,%esp
}
  800534:	90                   	nop
  800535:	c9                   	leave  
  800536:	c3                   	ret    

00800537 <exit>:

void
exit(void)
{
  800537:	55                   	push   %ebp
  800538:	89 e5                	mov    %esp,%ebp
  80053a:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80053d:	e8 cf 14 00 00       	call   801a11 <sys_exit_env>
}
  800542:	90                   	nop
  800543:	c9                   	leave  
  800544:	c3                   	ret    

00800545 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800545:	55                   	push   %ebp
  800546:	89 e5                	mov    %esp,%ebp
  800548:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80054b:	8d 45 10             	lea    0x10(%ebp),%eax
  80054e:	83 c0 04             	add    $0x4,%eax
  800551:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800554:	a1 28 31 80 00       	mov    0x803128,%eax
  800559:	85 c0                	test   %eax,%eax
  80055b:	74 16                	je     800573 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80055d:	a1 28 31 80 00       	mov    0x803128,%eax
  800562:	83 ec 08             	sub    $0x8,%esp
  800565:	50                   	push   %eax
  800566:	68 d4 27 80 00       	push   $0x8027d4
  80056b:	e8 a3 02 00 00       	call   800813 <cprintf>
  800570:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800573:	a1 04 30 80 00       	mov    0x803004,%eax
  800578:	83 ec 0c             	sub    $0xc,%esp
  80057b:	ff 75 0c             	pushl  0xc(%ebp)
  80057e:	ff 75 08             	pushl  0x8(%ebp)
  800581:	50                   	push   %eax
  800582:	68 dc 27 80 00       	push   $0x8027dc
  800587:	6a 74                	push   $0x74
  800589:	e8 b2 02 00 00       	call   800840 <cprintf_colored>
  80058e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800591:	8b 45 10             	mov    0x10(%ebp),%eax
  800594:	83 ec 08             	sub    $0x8,%esp
  800597:	ff 75 f4             	pushl  -0xc(%ebp)
  80059a:	50                   	push   %eax
  80059b:	e8 04 02 00 00       	call   8007a4 <vcprintf>
  8005a0:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005a3:	83 ec 08             	sub    $0x8,%esp
  8005a6:	6a 00                	push   $0x0
  8005a8:	68 04 28 80 00       	push   $0x802804
  8005ad:	e8 f2 01 00 00       	call   8007a4 <vcprintf>
  8005b2:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005b5:	e8 7d ff ff ff       	call   800537 <exit>

	// should not return here
	while (1) ;
  8005ba:	eb fe                	jmp    8005ba <_panic+0x75>

008005bc <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005bc:	55                   	push   %ebp
  8005bd:	89 e5                	mov    %esp,%ebp
  8005bf:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005c2:	a1 20 30 80 00       	mov    0x803020,%eax
  8005c7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d0:	39 c2                	cmp    %eax,%edx
  8005d2:	74 14                	je     8005e8 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005d4:	83 ec 04             	sub    $0x4,%esp
  8005d7:	68 08 28 80 00       	push   $0x802808
  8005dc:	6a 26                	push   $0x26
  8005de:	68 54 28 80 00       	push   $0x802854
  8005e3:	e8 5d ff ff ff       	call   800545 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005e8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005ef:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005f6:	e9 c5 00 00 00       	jmp    8006c0 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005fe:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800605:	8b 45 08             	mov    0x8(%ebp),%eax
  800608:	01 d0                	add    %edx,%eax
  80060a:	8b 00                	mov    (%eax),%eax
  80060c:	85 c0                	test   %eax,%eax
  80060e:	75 08                	jne    800618 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800610:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800613:	e9 a5 00 00 00       	jmp    8006bd <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800618:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80061f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800626:	eb 69                	jmp    800691 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800628:	a1 20 30 80 00       	mov    0x803020,%eax
  80062d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800633:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800636:	89 d0                	mov    %edx,%eax
  800638:	01 c0                	add    %eax,%eax
  80063a:	01 d0                	add    %edx,%eax
  80063c:	c1 e0 03             	shl    $0x3,%eax
  80063f:	01 c8                	add    %ecx,%eax
  800641:	8a 40 04             	mov    0x4(%eax),%al
  800644:	84 c0                	test   %al,%al
  800646:	75 46                	jne    80068e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800648:	a1 20 30 80 00       	mov    0x803020,%eax
  80064d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800653:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800656:	89 d0                	mov    %edx,%eax
  800658:	01 c0                	add    %eax,%eax
  80065a:	01 d0                	add    %edx,%eax
  80065c:	c1 e0 03             	shl    $0x3,%eax
  80065f:	01 c8                	add    %ecx,%eax
  800661:	8b 00                	mov    (%eax),%eax
  800663:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800666:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800669:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80066e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800670:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800673:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80067a:	8b 45 08             	mov    0x8(%ebp),%eax
  80067d:	01 c8                	add    %ecx,%eax
  80067f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800681:	39 c2                	cmp    %eax,%edx
  800683:	75 09                	jne    80068e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800685:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80068c:	eb 15                	jmp    8006a3 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80068e:	ff 45 e8             	incl   -0x18(%ebp)
  800691:	a1 20 30 80 00       	mov    0x803020,%eax
  800696:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80069c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80069f:	39 c2                	cmp    %eax,%edx
  8006a1:	77 85                	ja     800628 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006a3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006a7:	75 14                	jne    8006bd <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006a9:	83 ec 04             	sub    $0x4,%esp
  8006ac:	68 60 28 80 00       	push   $0x802860
  8006b1:	6a 3a                	push   $0x3a
  8006b3:	68 54 28 80 00       	push   $0x802854
  8006b8:	e8 88 fe ff ff       	call   800545 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006bd:	ff 45 f0             	incl   -0x10(%ebp)
  8006c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006c3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006c6:	0f 8c 2f ff ff ff    	jl     8005fb <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006cc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006d3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006da:	eb 26                	jmp    800702 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8006e1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006e7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006ea:	89 d0                	mov    %edx,%eax
  8006ec:	01 c0                	add    %eax,%eax
  8006ee:	01 d0                	add    %edx,%eax
  8006f0:	c1 e0 03             	shl    $0x3,%eax
  8006f3:	01 c8                	add    %ecx,%eax
  8006f5:	8a 40 04             	mov    0x4(%eax),%al
  8006f8:	3c 01                	cmp    $0x1,%al
  8006fa:	75 03                	jne    8006ff <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006fc:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006ff:	ff 45 e0             	incl   -0x20(%ebp)
  800702:	a1 20 30 80 00       	mov    0x803020,%eax
  800707:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80070d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800710:	39 c2                	cmp    %eax,%edx
  800712:	77 c8                	ja     8006dc <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800714:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800717:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80071a:	74 14                	je     800730 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80071c:	83 ec 04             	sub    $0x4,%esp
  80071f:	68 b4 28 80 00       	push   $0x8028b4
  800724:	6a 44                	push   $0x44
  800726:	68 54 28 80 00       	push   $0x802854
  80072b:	e8 15 fe ff ff       	call   800545 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800730:	90                   	nop
  800731:	c9                   	leave  
  800732:	c3                   	ret    

00800733 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800733:	55                   	push   %ebp
  800734:	89 e5                	mov    %esp,%ebp
  800736:	53                   	push   %ebx
  800737:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80073a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80073d:	8b 00                	mov    (%eax),%eax
  80073f:	8d 48 01             	lea    0x1(%eax),%ecx
  800742:	8b 55 0c             	mov    0xc(%ebp),%edx
  800745:	89 0a                	mov    %ecx,(%edx)
  800747:	8b 55 08             	mov    0x8(%ebp),%edx
  80074a:	88 d1                	mov    %dl,%cl
  80074c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80074f:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800753:	8b 45 0c             	mov    0xc(%ebp),%eax
  800756:	8b 00                	mov    (%eax),%eax
  800758:	3d ff 00 00 00       	cmp    $0xff,%eax
  80075d:	75 30                	jne    80078f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80075f:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800765:	a0 40 30 80 00       	mov    0x803040,%al
  80076a:	0f b6 c0             	movzbl %al,%eax
  80076d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800770:	8b 09                	mov    (%ecx),%ecx
  800772:	89 cb                	mov    %ecx,%ebx
  800774:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800777:	83 c1 08             	add    $0x8,%ecx
  80077a:	52                   	push   %edx
  80077b:	50                   	push   %eax
  80077c:	53                   	push   %ebx
  80077d:	51                   	push   %ecx
  80077e:	e8 a0 0f 00 00       	call   801723 <sys_cputs>
  800783:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800786:	8b 45 0c             	mov    0xc(%ebp),%eax
  800789:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80078f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800792:	8b 40 04             	mov    0x4(%eax),%eax
  800795:	8d 50 01             	lea    0x1(%eax),%edx
  800798:	8b 45 0c             	mov    0xc(%ebp),%eax
  80079b:	89 50 04             	mov    %edx,0x4(%eax)
}
  80079e:	90                   	nop
  80079f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007a2:	c9                   	leave  
  8007a3:	c3                   	ret    

008007a4 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007a4:	55                   	push   %ebp
  8007a5:	89 e5                	mov    %esp,%ebp
  8007a7:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007ad:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007b4:	00 00 00 
	b.cnt = 0;
  8007b7:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007be:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007c1:	ff 75 0c             	pushl  0xc(%ebp)
  8007c4:	ff 75 08             	pushl  0x8(%ebp)
  8007c7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007cd:	50                   	push   %eax
  8007ce:	68 33 07 80 00       	push   $0x800733
  8007d3:	e8 5a 02 00 00       	call   800a32 <vprintfmt>
  8007d8:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007db:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007e1:	a0 40 30 80 00       	mov    0x803040,%al
  8007e6:	0f b6 c0             	movzbl %al,%eax
  8007e9:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007ef:	52                   	push   %edx
  8007f0:	50                   	push   %eax
  8007f1:	51                   	push   %ecx
  8007f2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007f8:	83 c0 08             	add    $0x8,%eax
  8007fb:	50                   	push   %eax
  8007fc:	e8 22 0f 00 00       	call   801723 <sys_cputs>
  800801:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800804:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80080b:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800811:	c9                   	leave  
  800812:	c3                   	ret    

00800813 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800813:	55                   	push   %ebp
  800814:	89 e5                	mov    %esp,%ebp
  800816:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800819:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800820:	8d 45 0c             	lea    0xc(%ebp),%eax
  800823:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800826:	8b 45 08             	mov    0x8(%ebp),%eax
  800829:	83 ec 08             	sub    $0x8,%esp
  80082c:	ff 75 f4             	pushl  -0xc(%ebp)
  80082f:	50                   	push   %eax
  800830:	e8 6f ff ff ff       	call   8007a4 <vcprintf>
  800835:	83 c4 10             	add    $0x10,%esp
  800838:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80083b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80083e:	c9                   	leave  
  80083f:	c3                   	ret    

00800840 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800840:	55                   	push   %ebp
  800841:	89 e5                	mov    %esp,%ebp
  800843:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800846:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80084d:	8b 45 08             	mov    0x8(%ebp),%eax
  800850:	c1 e0 08             	shl    $0x8,%eax
  800853:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800858:	8d 45 0c             	lea    0xc(%ebp),%eax
  80085b:	83 c0 04             	add    $0x4,%eax
  80085e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800861:	8b 45 0c             	mov    0xc(%ebp),%eax
  800864:	83 ec 08             	sub    $0x8,%esp
  800867:	ff 75 f4             	pushl  -0xc(%ebp)
  80086a:	50                   	push   %eax
  80086b:	e8 34 ff ff ff       	call   8007a4 <vcprintf>
  800870:	83 c4 10             	add    $0x10,%esp
  800873:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800876:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80087d:	07 00 00 

	return cnt;
  800880:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800883:	c9                   	leave  
  800884:	c3                   	ret    

00800885 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800885:	55                   	push   %ebp
  800886:	89 e5                	mov    %esp,%ebp
  800888:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80088b:	e8 d7 0e 00 00       	call   801767 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800890:	8d 45 0c             	lea    0xc(%ebp),%eax
  800893:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800896:	8b 45 08             	mov    0x8(%ebp),%eax
  800899:	83 ec 08             	sub    $0x8,%esp
  80089c:	ff 75 f4             	pushl  -0xc(%ebp)
  80089f:	50                   	push   %eax
  8008a0:	e8 ff fe ff ff       	call   8007a4 <vcprintf>
  8008a5:	83 c4 10             	add    $0x10,%esp
  8008a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008ab:	e8 d1 0e 00 00       	call   801781 <sys_unlock_cons>
	return cnt;
  8008b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008b3:	c9                   	leave  
  8008b4:	c3                   	ret    

008008b5 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008b5:	55                   	push   %ebp
  8008b6:	89 e5                	mov    %esp,%ebp
  8008b8:	53                   	push   %ebx
  8008b9:	83 ec 14             	sub    $0x14,%esp
  8008bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8008bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008c8:	8b 45 18             	mov    0x18(%ebp),%eax
  8008cb:	ba 00 00 00 00       	mov    $0x0,%edx
  8008d0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008d3:	77 55                	ja     80092a <printnum+0x75>
  8008d5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008d8:	72 05                	jb     8008df <printnum+0x2a>
  8008da:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008dd:	77 4b                	ja     80092a <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008df:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008e2:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008e5:	8b 45 18             	mov    0x18(%ebp),%eax
  8008e8:	ba 00 00 00 00       	mov    $0x0,%edx
  8008ed:	52                   	push   %edx
  8008ee:	50                   	push   %eax
  8008ef:	ff 75 f4             	pushl  -0xc(%ebp)
  8008f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8008f5:	e8 ee 17 00 00       	call   8020e8 <__udivdi3>
  8008fa:	83 c4 10             	add    $0x10,%esp
  8008fd:	83 ec 04             	sub    $0x4,%esp
  800900:	ff 75 20             	pushl  0x20(%ebp)
  800903:	53                   	push   %ebx
  800904:	ff 75 18             	pushl  0x18(%ebp)
  800907:	52                   	push   %edx
  800908:	50                   	push   %eax
  800909:	ff 75 0c             	pushl  0xc(%ebp)
  80090c:	ff 75 08             	pushl  0x8(%ebp)
  80090f:	e8 a1 ff ff ff       	call   8008b5 <printnum>
  800914:	83 c4 20             	add    $0x20,%esp
  800917:	eb 1a                	jmp    800933 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	ff 75 0c             	pushl  0xc(%ebp)
  80091f:	ff 75 20             	pushl  0x20(%ebp)
  800922:	8b 45 08             	mov    0x8(%ebp),%eax
  800925:	ff d0                	call   *%eax
  800927:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80092a:	ff 4d 1c             	decl   0x1c(%ebp)
  80092d:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800931:	7f e6                	jg     800919 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800933:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800936:	bb 00 00 00 00       	mov    $0x0,%ebx
  80093b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80093e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800941:	53                   	push   %ebx
  800942:	51                   	push   %ecx
  800943:	52                   	push   %edx
  800944:	50                   	push   %eax
  800945:	e8 ae 18 00 00       	call   8021f8 <__umoddi3>
  80094a:	83 c4 10             	add    $0x10,%esp
  80094d:	05 14 2b 80 00       	add    $0x802b14,%eax
  800952:	8a 00                	mov    (%eax),%al
  800954:	0f be c0             	movsbl %al,%eax
  800957:	83 ec 08             	sub    $0x8,%esp
  80095a:	ff 75 0c             	pushl  0xc(%ebp)
  80095d:	50                   	push   %eax
  80095e:	8b 45 08             	mov    0x8(%ebp),%eax
  800961:	ff d0                	call   *%eax
  800963:	83 c4 10             	add    $0x10,%esp
}
  800966:	90                   	nop
  800967:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80096a:	c9                   	leave  
  80096b:	c3                   	ret    

0080096c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80096c:	55                   	push   %ebp
  80096d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80096f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800973:	7e 1c                	jle    800991 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800975:	8b 45 08             	mov    0x8(%ebp),%eax
  800978:	8b 00                	mov    (%eax),%eax
  80097a:	8d 50 08             	lea    0x8(%eax),%edx
  80097d:	8b 45 08             	mov    0x8(%ebp),%eax
  800980:	89 10                	mov    %edx,(%eax)
  800982:	8b 45 08             	mov    0x8(%ebp),%eax
  800985:	8b 00                	mov    (%eax),%eax
  800987:	83 e8 08             	sub    $0x8,%eax
  80098a:	8b 50 04             	mov    0x4(%eax),%edx
  80098d:	8b 00                	mov    (%eax),%eax
  80098f:	eb 40                	jmp    8009d1 <getuint+0x65>
	else if (lflag)
  800991:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800995:	74 1e                	je     8009b5 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800997:	8b 45 08             	mov    0x8(%ebp),%eax
  80099a:	8b 00                	mov    (%eax),%eax
  80099c:	8d 50 04             	lea    0x4(%eax),%edx
  80099f:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a2:	89 10                	mov    %edx,(%eax)
  8009a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a7:	8b 00                	mov    (%eax),%eax
  8009a9:	83 e8 04             	sub    $0x4,%eax
  8009ac:	8b 00                	mov    (%eax),%eax
  8009ae:	ba 00 00 00 00       	mov    $0x0,%edx
  8009b3:	eb 1c                	jmp    8009d1 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	8b 00                	mov    (%eax),%eax
  8009ba:	8d 50 04             	lea    0x4(%eax),%edx
  8009bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c0:	89 10                	mov    %edx,(%eax)
  8009c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c5:	8b 00                	mov    (%eax),%eax
  8009c7:	83 e8 04             	sub    $0x4,%eax
  8009ca:	8b 00                	mov    (%eax),%eax
  8009cc:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009d1:	5d                   	pop    %ebp
  8009d2:	c3                   	ret    

008009d3 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009d3:	55                   	push   %ebp
  8009d4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009d6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009da:	7e 1c                	jle    8009f8 <getint+0x25>
		return va_arg(*ap, long long);
  8009dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009df:	8b 00                	mov    (%eax),%eax
  8009e1:	8d 50 08             	lea    0x8(%eax),%edx
  8009e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e7:	89 10                	mov    %edx,(%eax)
  8009e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ec:	8b 00                	mov    (%eax),%eax
  8009ee:	83 e8 08             	sub    $0x8,%eax
  8009f1:	8b 50 04             	mov    0x4(%eax),%edx
  8009f4:	8b 00                	mov    (%eax),%eax
  8009f6:	eb 38                	jmp    800a30 <getint+0x5d>
	else if (lflag)
  8009f8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009fc:	74 1a                	je     800a18 <getint+0x45>
		return va_arg(*ap, long);
  8009fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800a01:	8b 00                	mov    (%eax),%eax
  800a03:	8d 50 04             	lea    0x4(%eax),%edx
  800a06:	8b 45 08             	mov    0x8(%ebp),%eax
  800a09:	89 10                	mov    %edx,(%eax)
  800a0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0e:	8b 00                	mov    (%eax),%eax
  800a10:	83 e8 04             	sub    $0x4,%eax
  800a13:	8b 00                	mov    (%eax),%eax
  800a15:	99                   	cltd   
  800a16:	eb 18                	jmp    800a30 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a18:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1b:	8b 00                	mov    (%eax),%eax
  800a1d:	8d 50 04             	lea    0x4(%eax),%edx
  800a20:	8b 45 08             	mov    0x8(%ebp),%eax
  800a23:	89 10                	mov    %edx,(%eax)
  800a25:	8b 45 08             	mov    0x8(%ebp),%eax
  800a28:	8b 00                	mov    (%eax),%eax
  800a2a:	83 e8 04             	sub    $0x4,%eax
  800a2d:	8b 00                	mov    (%eax),%eax
  800a2f:	99                   	cltd   
}
  800a30:	5d                   	pop    %ebp
  800a31:	c3                   	ret    

00800a32 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a32:	55                   	push   %ebp
  800a33:	89 e5                	mov    %esp,%ebp
  800a35:	56                   	push   %esi
  800a36:	53                   	push   %ebx
  800a37:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a3a:	eb 17                	jmp    800a53 <vprintfmt+0x21>
			if (ch == '\0')
  800a3c:	85 db                	test   %ebx,%ebx
  800a3e:	0f 84 c1 03 00 00    	je     800e05 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a44:	83 ec 08             	sub    $0x8,%esp
  800a47:	ff 75 0c             	pushl  0xc(%ebp)
  800a4a:	53                   	push   %ebx
  800a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4e:	ff d0                	call   *%eax
  800a50:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a53:	8b 45 10             	mov    0x10(%ebp),%eax
  800a56:	8d 50 01             	lea    0x1(%eax),%edx
  800a59:	89 55 10             	mov    %edx,0x10(%ebp)
  800a5c:	8a 00                	mov    (%eax),%al
  800a5e:	0f b6 d8             	movzbl %al,%ebx
  800a61:	83 fb 25             	cmp    $0x25,%ebx
  800a64:	75 d6                	jne    800a3c <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a66:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a6a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a71:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a78:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a7f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a86:	8b 45 10             	mov    0x10(%ebp),%eax
  800a89:	8d 50 01             	lea    0x1(%eax),%edx
  800a8c:	89 55 10             	mov    %edx,0x10(%ebp)
  800a8f:	8a 00                	mov    (%eax),%al
  800a91:	0f b6 d8             	movzbl %al,%ebx
  800a94:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a97:	83 f8 5b             	cmp    $0x5b,%eax
  800a9a:	0f 87 3d 03 00 00    	ja     800ddd <vprintfmt+0x3ab>
  800aa0:	8b 04 85 38 2b 80 00 	mov    0x802b38(,%eax,4),%eax
  800aa7:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800aa9:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800aad:	eb d7                	jmp    800a86 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800aaf:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ab3:	eb d1                	jmp    800a86 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ab5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800abc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800abf:	89 d0                	mov    %edx,%eax
  800ac1:	c1 e0 02             	shl    $0x2,%eax
  800ac4:	01 d0                	add    %edx,%eax
  800ac6:	01 c0                	add    %eax,%eax
  800ac8:	01 d8                	add    %ebx,%eax
  800aca:	83 e8 30             	sub    $0x30,%eax
  800acd:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800ad0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ad3:	8a 00                	mov    (%eax),%al
  800ad5:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ad8:	83 fb 2f             	cmp    $0x2f,%ebx
  800adb:	7e 3e                	jle    800b1b <vprintfmt+0xe9>
  800add:	83 fb 39             	cmp    $0x39,%ebx
  800ae0:	7f 39                	jg     800b1b <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ae2:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800ae5:	eb d5                	jmp    800abc <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800ae7:	8b 45 14             	mov    0x14(%ebp),%eax
  800aea:	83 c0 04             	add    $0x4,%eax
  800aed:	89 45 14             	mov    %eax,0x14(%ebp)
  800af0:	8b 45 14             	mov    0x14(%ebp),%eax
  800af3:	83 e8 04             	sub    $0x4,%eax
  800af6:	8b 00                	mov    (%eax),%eax
  800af8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800afb:	eb 1f                	jmp    800b1c <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800afd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b01:	79 83                	jns    800a86 <vprintfmt+0x54>
				width = 0;
  800b03:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b0a:	e9 77 ff ff ff       	jmp    800a86 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b0f:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b16:	e9 6b ff ff ff       	jmp    800a86 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b1b:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b1c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b20:	0f 89 60 ff ff ff    	jns    800a86 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b29:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b2c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b33:	e9 4e ff ff ff       	jmp    800a86 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b38:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b3b:	e9 46 ff ff ff       	jmp    800a86 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b40:	8b 45 14             	mov    0x14(%ebp),%eax
  800b43:	83 c0 04             	add    $0x4,%eax
  800b46:	89 45 14             	mov    %eax,0x14(%ebp)
  800b49:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4c:	83 e8 04             	sub    $0x4,%eax
  800b4f:	8b 00                	mov    (%eax),%eax
  800b51:	83 ec 08             	sub    $0x8,%esp
  800b54:	ff 75 0c             	pushl  0xc(%ebp)
  800b57:	50                   	push   %eax
  800b58:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5b:	ff d0                	call   *%eax
  800b5d:	83 c4 10             	add    $0x10,%esp
			break;
  800b60:	e9 9b 02 00 00       	jmp    800e00 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b65:	8b 45 14             	mov    0x14(%ebp),%eax
  800b68:	83 c0 04             	add    $0x4,%eax
  800b6b:	89 45 14             	mov    %eax,0x14(%ebp)
  800b6e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b71:	83 e8 04             	sub    $0x4,%eax
  800b74:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b76:	85 db                	test   %ebx,%ebx
  800b78:	79 02                	jns    800b7c <vprintfmt+0x14a>
				err = -err;
  800b7a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b7c:	83 fb 64             	cmp    $0x64,%ebx
  800b7f:	7f 0b                	jg     800b8c <vprintfmt+0x15a>
  800b81:	8b 34 9d 80 29 80 00 	mov    0x802980(,%ebx,4),%esi
  800b88:	85 f6                	test   %esi,%esi
  800b8a:	75 19                	jne    800ba5 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b8c:	53                   	push   %ebx
  800b8d:	68 25 2b 80 00       	push   $0x802b25
  800b92:	ff 75 0c             	pushl  0xc(%ebp)
  800b95:	ff 75 08             	pushl  0x8(%ebp)
  800b98:	e8 70 02 00 00       	call   800e0d <printfmt>
  800b9d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ba0:	e9 5b 02 00 00       	jmp    800e00 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ba5:	56                   	push   %esi
  800ba6:	68 2e 2b 80 00       	push   $0x802b2e
  800bab:	ff 75 0c             	pushl  0xc(%ebp)
  800bae:	ff 75 08             	pushl  0x8(%ebp)
  800bb1:	e8 57 02 00 00       	call   800e0d <printfmt>
  800bb6:	83 c4 10             	add    $0x10,%esp
			break;
  800bb9:	e9 42 02 00 00       	jmp    800e00 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bbe:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc1:	83 c0 04             	add    $0x4,%eax
  800bc4:	89 45 14             	mov    %eax,0x14(%ebp)
  800bc7:	8b 45 14             	mov    0x14(%ebp),%eax
  800bca:	83 e8 04             	sub    $0x4,%eax
  800bcd:	8b 30                	mov    (%eax),%esi
  800bcf:	85 f6                	test   %esi,%esi
  800bd1:	75 05                	jne    800bd8 <vprintfmt+0x1a6>
				p = "(null)";
  800bd3:	be 31 2b 80 00       	mov    $0x802b31,%esi
			if (width > 0 && padc != '-')
  800bd8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bdc:	7e 6d                	jle    800c4b <vprintfmt+0x219>
  800bde:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800be2:	74 67                	je     800c4b <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800be4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800be7:	83 ec 08             	sub    $0x8,%esp
  800bea:	50                   	push   %eax
  800beb:	56                   	push   %esi
  800bec:	e8 1e 03 00 00       	call   800f0f <strnlen>
  800bf1:	83 c4 10             	add    $0x10,%esp
  800bf4:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bf7:	eb 16                	jmp    800c0f <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bf9:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bfd:	83 ec 08             	sub    $0x8,%esp
  800c00:	ff 75 0c             	pushl  0xc(%ebp)
  800c03:	50                   	push   %eax
  800c04:	8b 45 08             	mov    0x8(%ebp),%eax
  800c07:	ff d0                	call   *%eax
  800c09:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c0c:	ff 4d e4             	decl   -0x1c(%ebp)
  800c0f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c13:	7f e4                	jg     800bf9 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c15:	eb 34                	jmp    800c4b <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c17:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c1b:	74 1c                	je     800c39 <vprintfmt+0x207>
  800c1d:	83 fb 1f             	cmp    $0x1f,%ebx
  800c20:	7e 05                	jle    800c27 <vprintfmt+0x1f5>
  800c22:	83 fb 7e             	cmp    $0x7e,%ebx
  800c25:	7e 12                	jle    800c39 <vprintfmt+0x207>
					putch('?', putdat);
  800c27:	83 ec 08             	sub    $0x8,%esp
  800c2a:	ff 75 0c             	pushl  0xc(%ebp)
  800c2d:	6a 3f                	push   $0x3f
  800c2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c32:	ff d0                	call   *%eax
  800c34:	83 c4 10             	add    $0x10,%esp
  800c37:	eb 0f                	jmp    800c48 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c39:	83 ec 08             	sub    $0x8,%esp
  800c3c:	ff 75 0c             	pushl  0xc(%ebp)
  800c3f:	53                   	push   %ebx
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	ff d0                	call   *%eax
  800c45:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c48:	ff 4d e4             	decl   -0x1c(%ebp)
  800c4b:	89 f0                	mov    %esi,%eax
  800c4d:	8d 70 01             	lea    0x1(%eax),%esi
  800c50:	8a 00                	mov    (%eax),%al
  800c52:	0f be d8             	movsbl %al,%ebx
  800c55:	85 db                	test   %ebx,%ebx
  800c57:	74 24                	je     800c7d <vprintfmt+0x24b>
  800c59:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c5d:	78 b8                	js     800c17 <vprintfmt+0x1e5>
  800c5f:	ff 4d e0             	decl   -0x20(%ebp)
  800c62:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c66:	79 af                	jns    800c17 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c68:	eb 13                	jmp    800c7d <vprintfmt+0x24b>
				putch(' ', putdat);
  800c6a:	83 ec 08             	sub    $0x8,%esp
  800c6d:	ff 75 0c             	pushl  0xc(%ebp)
  800c70:	6a 20                	push   $0x20
  800c72:	8b 45 08             	mov    0x8(%ebp),%eax
  800c75:	ff d0                	call   *%eax
  800c77:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c7a:	ff 4d e4             	decl   -0x1c(%ebp)
  800c7d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c81:	7f e7                	jg     800c6a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c83:	e9 78 01 00 00       	jmp    800e00 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c88:	83 ec 08             	sub    $0x8,%esp
  800c8b:	ff 75 e8             	pushl  -0x18(%ebp)
  800c8e:	8d 45 14             	lea    0x14(%ebp),%eax
  800c91:	50                   	push   %eax
  800c92:	e8 3c fd ff ff       	call   8009d3 <getint>
  800c97:	83 c4 10             	add    $0x10,%esp
  800c9a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c9d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ca0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ca3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ca6:	85 d2                	test   %edx,%edx
  800ca8:	79 23                	jns    800ccd <vprintfmt+0x29b>
				putch('-', putdat);
  800caa:	83 ec 08             	sub    $0x8,%esp
  800cad:	ff 75 0c             	pushl  0xc(%ebp)
  800cb0:	6a 2d                	push   $0x2d
  800cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb5:	ff d0                	call   *%eax
  800cb7:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800cba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cbd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc0:	f7 d8                	neg    %eax
  800cc2:	83 d2 00             	adc    $0x0,%edx
  800cc5:	f7 da                	neg    %edx
  800cc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cca:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ccd:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cd4:	e9 bc 00 00 00       	jmp    800d95 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cd9:	83 ec 08             	sub    $0x8,%esp
  800cdc:	ff 75 e8             	pushl  -0x18(%ebp)
  800cdf:	8d 45 14             	lea    0x14(%ebp),%eax
  800ce2:	50                   	push   %eax
  800ce3:	e8 84 fc ff ff       	call   80096c <getuint>
  800ce8:	83 c4 10             	add    $0x10,%esp
  800ceb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cee:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cf1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cf8:	e9 98 00 00 00       	jmp    800d95 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cfd:	83 ec 08             	sub    $0x8,%esp
  800d00:	ff 75 0c             	pushl  0xc(%ebp)
  800d03:	6a 58                	push   $0x58
  800d05:	8b 45 08             	mov    0x8(%ebp),%eax
  800d08:	ff d0                	call   *%eax
  800d0a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d0d:	83 ec 08             	sub    $0x8,%esp
  800d10:	ff 75 0c             	pushl  0xc(%ebp)
  800d13:	6a 58                	push   $0x58
  800d15:	8b 45 08             	mov    0x8(%ebp),%eax
  800d18:	ff d0                	call   *%eax
  800d1a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d1d:	83 ec 08             	sub    $0x8,%esp
  800d20:	ff 75 0c             	pushl  0xc(%ebp)
  800d23:	6a 58                	push   $0x58
  800d25:	8b 45 08             	mov    0x8(%ebp),%eax
  800d28:	ff d0                	call   *%eax
  800d2a:	83 c4 10             	add    $0x10,%esp
			break;
  800d2d:	e9 ce 00 00 00       	jmp    800e00 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d32:	83 ec 08             	sub    $0x8,%esp
  800d35:	ff 75 0c             	pushl  0xc(%ebp)
  800d38:	6a 30                	push   $0x30
  800d3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3d:	ff d0                	call   *%eax
  800d3f:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d42:	83 ec 08             	sub    $0x8,%esp
  800d45:	ff 75 0c             	pushl  0xc(%ebp)
  800d48:	6a 78                	push   $0x78
  800d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4d:	ff d0                	call   *%eax
  800d4f:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d52:	8b 45 14             	mov    0x14(%ebp),%eax
  800d55:	83 c0 04             	add    $0x4,%eax
  800d58:	89 45 14             	mov    %eax,0x14(%ebp)
  800d5b:	8b 45 14             	mov    0x14(%ebp),%eax
  800d5e:	83 e8 04             	sub    $0x4,%eax
  800d61:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d63:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d66:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d6d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d74:	eb 1f                	jmp    800d95 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d76:	83 ec 08             	sub    $0x8,%esp
  800d79:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7c:	8d 45 14             	lea    0x14(%ebp),%eax
  800d7f:	50                   	push   %eax
  800d80:	e8 e7 fb ff ff       	call   80096c <getuint>
  800d85:	83 c4 10             	add    $0x10,%esp
  800d88:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d8b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d8e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d95:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d99:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d9c:	83 ec 04             	sub    $0x4,%esp
  800d9f:	52                   	push   %edx
  800da0:	ff 75 e4             	pushl  -0x1c(%ebp)
  800da3:	50                   	push   %eax
  800da4:	ff 75 f4             	pushl  -0xc(%ebp)
  800da7:	ff 75 f0             	pushl  -0x10(%ebp)
  800daa:	ff 75 0c             	pushl  0xc(%ebp)
  800dad:	ff 75 08             	pushl  0x8(%ebp)
  800db0:	e8 00 fb ff ff       	call   8008b5 <printnum>
  800db5:	83 c4 20             	add    $0x20,%esp
			break;
  800db8:	eb 46                	jmp    800e00 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800dba:	83 ec 08             	sub    $0x8,%esp
  800dbd:	ff 75 0c             	pushl  0xc(%ebp)
  800dc0:	53                   	push   %ebx
  800dc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc4:	ff d0                	call   *%eax
  800dc6:	83 c4 10             	add    $0x10,%esp
			break;
  800dc9:	eb 35                	jmp    800e00 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800dcb:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800dd2:	eb 2c                	jmp    800e00 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dd4:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800ddb:	eb 23                	jmp    800e00 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ddd:	83 ec 08             	sub    $0x8,%esp
  800de0:	ff 75 0c             	pushl  0xc(%ebp)
  800de3:	6a 25                	push   $0x25
  800de5:	8b 45 08             	mov    0x8(%ebp),%eax
  800de8:	ff d0                	call   *%eax
  800dea:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800ded:	ff 4d 10             	decl   0x10(%ebp)
  800df0:	eb 03                	jmp    800df5 <vprintfmt+0x3c3>
  800df2:	ff 4d 10             	decl   0x10(%ebp)
  800df5:	8b 45 10             	mov    0x10(%ebp),%eax
  800df8:	48                   	dec    %eax
  800df9:	8a 00                	mov    (%eax),%al
  800dfb:	3c 25                	cmp    $0x25,%al
  800dfd:	75 f3                	jne    800df2 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dff:	90                   	nop
		}
	}
  800e00:	e9 35 fc ff ff       	jmp    800a3a <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e05:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e06:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e09:	5b                   	pop    %ebx
  800e0a:	5e                   	pop    %esi
  800e0b:	5d                   	pop    %ebp
  800e0c:	c3                   	ret    

00800e0d <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e0d:	55                   	push   %ebp
  800e0e:	89 e5                	mov    %esp,%ebp
  800e10:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e13:	8d 45 10             	lea    0x10(%ebp),%eax
  800e16:	83 c0 04             	add    $0x4,%eax
  800e19:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e1c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1f:	ff 75 f4             	pushl  -0xc(%ebp)
  800e22:	50                   	push   %eax
  800e23:	ff 75 0c             	pushl  0xc(%ebp)
  800e26:	ff 75 08             	pushl  0x8(%ebp)
  800e29:	e8 04 fc ff ff       	call   800a32 <vprintfmt>
  800e2e:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e31:	90                   	nop
  800e32:	c9                   	leave  
  800e33:	c3                   	ret    

00800e34 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e34:	55                   	push   %ebp
  800e35:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3a:	8b 40 08             	mov    0x8(%eax),%eax
  800e3d:	8d 50 01             	lea    0x1(%eax),%edx
  800e40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e43:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e46:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e49:	8b 10                	mov    (%eax),%edx
  800e4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4e:	8b 40 04             	mov    0x4(%eax),%eax
  800e51:	39 c2                	cmp    %eax,%edx
  800e53:	73 12                	jae    800e67 <sprintputch+0x33>
		*b->buf++ = ch;
  800e55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e58:	8b 00                	mov    (%eax),%eax
  800e5a:	8d 48 01             	lea    0x1(%eax),%ecx
  800e5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e60:	89 0a                	mov    %ecx,(%edx)
  800e62:	8b 55 08             	mov    0x8(%ebp),%edx
  800e65:	88 10                	mov    %dl,(%eax)
}
  800e67:	90                   	nop
  800e68:	5d                   	pop    %ebp
  800e69:	c3                   	ret    

00800e6a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e6a:	55                   	push   %ebp
  800e6b:	89 e5                	mov    %esp,%ebp
  800e6d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e79:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7f:	01 d0                	add    %edx,%eax
  800e81:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e84:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e8b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e8f:	74 06                	je     800e97 <vsnprintf+0x2d>
  800e91:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e95:	7f 07                	jg     800e9e <vsnprintf+0x34>
		return -E_INVAL;
  800e97:	b8 03 00 00 00       	mov    $0x3,%eax
  800e9c:	eb 20                	jmp    800ebe <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e9e:	ff 75 14             	pushl  0x14(%ebp)
  800ea1:	ff 75 10             	pushl  0x10(%ebp)
  800ea4:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ea7:	50                   	push   %eax
  800ea8:	68 34 0e 80 00       	push   $0x800e34
  800ead:	e8 80 fb ff ff       	call   800a32 <vprintfmt>
  800eb2:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800eb5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800eb8:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ebb:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ebe:	c9                   	leave  
  800ebf:	c3                   	ret    

00800ec0 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ec0:	55                   	push   %ebp
  800ec1:	89 e5                	mov    %esp,%ebp
  800ec3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ec6:	8d 45 10             	lea    0x10(%ebp),%eax
  800ec9:	83 c0 04             	add    $0x4,%eax
  800ecc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ecf:	8b 45 10             	mov    0x10(%ebp),%eax
  800ed2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ed5:	50                   	push   %eax
  800ed6:	ff 75 0c             	pushl  0xc(%ebp)
  800ed9:	ff 75 08             	pushl  0x8(%ebp)
  800edc:	e8 89 ff ff ff       	call   800e6a <vsnprintf>
  800ee1:	83 c4 10             	add    $0x10,%esp
  800ee4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ee7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800eea:	c9                   	leave  
  800eeb:	c3                   	ret    

00800eec <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800eec:	55                   	push   %ebp
  800eed:	89 e5                	mov    %esp,%ebp
  800eef:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ef2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ef9:	eb 06                	jmp    800f01 <strlen+0x15>
		n++;
  800efb:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800efe:	ff 45 08             	incl   0x8(%ebp)
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
  800f04:	8a 00                	mov    (%eax),%al
  800f06:	84 c0                	test   %al,%al
  800f08:	75 f1                	jne    800efb <strlen+0xf>
		n++;
	return n;
  800f0a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f0d:	c9                   	leave  
  800f0e:	c3                   	ret    

00800f0f <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f0f:	55                   	push   %ebp
  800f10:	89 e5                	mov    %esp,%ebp
  800f12:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f15:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f1c:	eb 09                	jmp    800f27 <strnlen+0x18>
		n++;
  800f1e:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f21:	ff 45 08             	incl   0x8(%ebp)
  800f24:	ff 4d 0c             	decl   0xc(%ebp)
  800f27:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f2b:	74 09                	je     800f36 <strnlen+0x27>
  800f2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f30:	8a 00                	mov    (%eax),%al
  800f32:	84 c0                	test   %al,%al
  800f34:	75 e8                	jne    800f1e <strnlen+0xf>
		n++;
	return n;
  800f36:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f39:	c9                   	leave  
  800f3a:	c3                   	ret    

00800f3b <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f3b:	55                   	push   %ebp
  800f3c:	89 e5                	mov    %esp,%ebp
  800f3e:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f41:	8b 45 08             	mov    0x8(%ebp),%eax
  800f44:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f47:	90                   	nop
  800f48:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4b:	8d 50 01             	lea    0x1(%eax),%edx
  800f4e:	89 55 08             	mov    %edx,0x8(%ebp)
  800f51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f54:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f57:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f5a:	8a 12                	mov    (%edx),%dl
  800f5c:	88 10                	mov    %dl,(%eax)
  800f5e:	8a 00                	mov    (%eax),%al
  800f60:	84 c0                	test   %al,%al
  800f62:	75 e4                	jne    800f48 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f64:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f67:	c9                   	leave  
  800f68:	c3                   	ret    

00800f69 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f69:	55                   	push   %ebp
  800f6a:	89 e5                	mov    %esp,%ebp
  800f6c:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f75:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f7c:	eb 1f                	jmp    800f9d <strncpy+0x34>
		*dst++ = *src;
  800f7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f81:	8d 50 01             	lea    0x1(%eax),%edx
  800f84:	89 55 08             	mov    %edx,0x8(%ebp)
  800f87:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f8a:	8a 12                	mov    (%edx),%dl
  800f8c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f91:	8a 00                	mov    (%eax),%al
  800f93:	84 c0                	test   %al,%al
  800f95:	74 03                	je     800f9a <strncpy+0x31>
			src++;
  800f97:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f9a:	ff 45 fc             	incl   -0x4(%ebp)
  800f9d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fa0:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa3:	72 d9                	jb     800f7e <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fa5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fa8:	c9                   	leave  
  800fa9:	c3                   	ret    

00800faa <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800faa:	55                   	push   %ebp
  800fab:	89 e5                	mov    %esp,%ebp
  800fad:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fb6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fba:	74 30                	je     800fec <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fbc:	eb 16                	jmp    800fd4 <strlcpy+0x2a>
			*dst++ = *src++;
  800fbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc1:	8d 50 01             	lea    0x1(%eax),%edx
  800fc4:	89 55 08             	mov    %edx,0x8(%ebp)
  800fc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fca:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fcd:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fd0:	8a 12                	mov    (%edx),%dl
  800fd2:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fd4:	ff 4d 10             	decl   0x10(%ebp)
  800fd7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fdb:	74 09                	je     800fe6 <strlcpy+0x3c>
  800fdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe0:	8a 00                	mov    (%eax),%al
  800fe2:	84 c0                	test   %al,%al
  800fe4:	75 d8                	jne    800fbe <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe9:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fec:	8b 55 08             	mov    0x8(%ebp),%edx
  800fef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff2:	29 c2                	sub    %eax,%edx
  800ff4:	89 d0                	mov    %edx,%eax
}
  800ff6:	c9                   	leave  
  800ff7:	c3                   	ret    

00800ff8 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ff8:	55                   	push   %ebp
  800ff9:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ffb:	eb 06                	jmp    801003 <strcmp+0xb>
		p++, q++;
  800ffd:	ff 45 08             	incl   0x8(%ebp)
  801000:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801003:	8b 45 08             	mov    0x8(%ebp),%eax
  801006:	8a 00                	mov    (%eax),%al
  801008:	84 c0                	test   %al,%al
  80100a:	74 0e                	je     80101a <strcmp+0x22>
  80100c:	8b 45 08             	mov    0x8(%ebp),%eax
  80100f:	8a 10                	mov    (%eax),%dl
  801011:	8b 45 0c             	mov    0xc(%ebp),%eax
  801014:	8a 00                	mov    (%eax),%al
  801016:	38 c2                	cmp    %al,%dl
  801018:	74 e3                	je     800ffd <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80101a:	8b 45 08             	mov    0x8(%ebp),%eax
  80101d:	8a 00                	mov    (%eax),%al
  80101f:	0f b6 d0             	movzbl %al,%edx
  801022:	8b 45 0c             	mov    0xc(%ebp),%eax
  801025:	8a 00                	mov    (%eax),%al
  801027:	0f b6 c0             	movzbl %al,%eax
  80102a:	29 c2                	sub    %eax,%edx
  80102c:	89 d0                	mov    %edx,%eax
}
  80102e:	5d                   	pop    %ebp
  80102f:	c3                   	ret    

00801030 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801030:	55                   	push   %ebp
  801031:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801033:	eb 09                	jmp    80103e <strncmp+0xe>
		n--, p++, q++;
  801035:	ff 4d 10             	decl   0x10(%ebp)
  801038:	ff 45 08             	incl   0x8(%ebp)
  80103b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80103e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801042:	74 17                	je     80105b <strncmp+0x2b>
  801044:	8b 45 08             	mov    0x8(%ebp),%eax
  801047:	8a 00                	mov    (%eax),%al
  801049:	84 c0                	test   %al,%al
  80104b:	74 0e                	je     80105b <strncmp+0x2b>
  80104d:	8b 45 08             	mov    0x8(%ebp),%eax
  801050:	8a 10                	mov    (%eax),%dl
  801052:	8b 45 0c             	mov    0xc(%ebp),%eax
  801055:	8a 00                	mov    (%eax),%al
  801057:	38 c2                	cmp    %al,%dl
  801059:	74 da                	je     801035 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80105b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80105f:	75 07                	jne    801068 <strncmp+0x38>
		return 0;
  801061:	b8 00 00 00 00       	mov    $0x0,%eax
  801066:	eb 14                	jmp    80107c <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801068:	8b 45 08             	mov    0x8(%ebp),%eax
  80106b:	8a 00                	mov    (%eax),%al
  80106d:	0f b6 d0             	movzbl %al,%edx
  801070:	8b 45 0c             	mov    0xc(%ebp),%eax
  801073:	8a 00                	mov    (%eax),%al
  801075:	0f b6 c0             	movzbl %al,%eax
  801078:	29 c2                	sub    %eax,%edx
  80107a:	89 d0                	mov    %edx,%eax
}
  80107c:	5d                   	pop    %ebp
  80107d:	c3                   	ret    

0080107e <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80107e:	55                   	push   %ebp
  80107f:	89 e5                	mov    %esp,%ebp
  801081:	83 ec 04             	sub    $0x4,%esp
  801084:	8b 45 0c             	mov    0xc(%ebp),%eax
  801087:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80108a:	eb 12                	jmp    80109e <strchr+0x20>
		if (*s == c)
  80108c:	8b 45 08             	mov    0x8(%ebp),%eax
  80108f:	8a 00                	mov    (%eax),%al
  801091:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801094:	75 05                	jne    80109b <strchr+0x1d>
			return (char *) s;
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
  801099:	eb 11                	jmp    8010ac <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80109b:	ff 45 08             	incl   0x8(%ebp)
  80109e:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a1:	8a 00                	mov    (%eax),%al
  8010a3:	84 c0                	test   %al,%al
  8010a5:	75 e5                	jne    80108c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010a7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ac:	c9                   	leave  
  8010ad:	c3                   	ret    

008010ae <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010ae:	55                   	push   %ebp
  8010af:	89 e5                	mov    %esp,%ebp
  8010b1:	83 ec 04             	sub    $0x4,%esp
  8010b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b7:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010ba:	eb 0d                	jmp    8010c9 <strfind+0x1b>
		if (*s == c)
  8010bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bf:	8a 00                	mov    (%eax),%al
  8010c1:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010c4:	74 0e                	je     8010d4 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010c6:	ff 45 08             	incl   0x8(%ebp)
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cc:	8a 00                	mov    (%eax),%al
  8010ce:	84 c0                	test   %al,%al
  8010d0:	75 ea                	jne    8010bc <strfind+0xe>
  8010d2:	eb 01                	jmp    8010d5 <strfind+0x27>
		if (*s == c)
			break;
  8010d4:	90                   	nop
	return (char *) s;
  8010d5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d8:	c9                   	leave  
  8010d9:	c3                   	ret    

008010da <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010da:	55                   	push   %ebp
  8010db:	89 e5                	mov    %esp,%ebp
  8010dd:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010e6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010ea:	76 63                	jbe    80114f <memset+0x75>
		uint64 data_block = c;
  8010ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ef:	99                   	cltd   
  8010f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fc:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801100:	c1 e0 08             	shl    $0x8,%eax
  801103:	09 45 f0             	or     %eax,-0x10(%ebp)
  801106:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801109:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80110c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110f:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801113:	c1 e0 10             	shl    $0x10,%eax
  801116:	09 45 f0             	or     %eax,-0x10(%ebp)
  801119:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80111c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80111f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801122:	89 c2                	mov    %eax,%edx
  801124:	b8 00 00 00 00       	mov    $0x0,%eax
  801129:	09 45 f0             	or     %eax,-0x10(%ebp)
  80112c:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80112f:	eb 18                	jmp    801149 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801131:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801134:	8d 41 08             	lea    0x8(%ecx),%eax
  801137:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80113a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80113d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801140:	89 01                	mov    %eax,(%ecx)
  801142:	89 51 04             	mov    %edx,0x4(%ecx)
  801145:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801149:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80114d:	77 e2                	ja     801131 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80114f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801153:	74 23                	je     801178 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801155:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801158:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80115b:	eb 0e                	jmp    80116b <memset+0x91>
			*p8++ = (uint8)c;
  80115d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801160:	8d 50 01             	lea    0x1(%eax),%edx
  801163:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801166:	8b 55 0c             	mov    0xc(%ebp),%edx
  801169:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80116b:	8b 45 10             	mov    0x10(%ebp),%eax
  80116e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801171:	89 55 10             	mov    %edx,0x10(%ebp)
  801174:	85 c0                	test   %eax,%eax
  801176:	75 e5                	jne    80115d <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801178:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80117b:	c9                   	leave  
  80117c:	c3                   	ret    

0080117d <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80117d:	55                   	push   %ebp
  80117e:	89 e5                	mov    %esp,%ebp
  801180:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801183:	8b 45 0c             	mov    0xc(%ebp),%eax
  801186:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80118f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801193:	76 24                	jbe    8011b9 <memcpy+0x3c>
		while(n >= 8){
  801195:	eb 1c                	jmp    8011b3 <memcpy+0x36>
			*d64 = *s64;
  801197:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119a:	8b 50 04             	mov    0x4(%eax),%edx
  80119d:	8b 00                	mov    (%eax),%eax
  80119f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011a2:	89 01                	mov    %eax,(%ecx)
  8011a4:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011a7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011ab:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011af:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011b3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011b7:	77 de                	ja     801197 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011b9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011bd:	74 31                	je     8011f0 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011bf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011cb:	eb 16                	jmp    8011e3 <memcpy+0x66>
			*d8++ = *s8++;
  8011cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011d0:	8d 50 01             	lea    0x1(%eax),%edx
  8011d3:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011d6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011d9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011dc:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011df:	8a 12                	mov    (%edx),%dl
  8011e1:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011e9:	89 55 10             	mov    %edx,0x10(%ebp)
  8011ec:	85 c0                	test   %eax,%eax
  8011ee:	75 dd                	jne    8011cd <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011f0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011f3:	c9                   	leave  
  8011f4:	c3                   	ret    

008011f5 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011f5:	55                   	push   %ebp
  8011f6:	89 e5                	mov    %esp,%ebp
  8011f8:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011fe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801201:	8b 45 08             	mov    0x8(%ebp),%eax
  801204:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801207:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80120a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80120d:	73 50                	jae    80125f <memmove+0x6a>
  80120f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801212:	8b 45 10             	mov    0x10(%ebp),%eax
  801215:	01 d0                	add    %edx,%eax
  801217:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80121a:	76 43                	jbe    80125f <memmove+0x6a>
		s += n;
  80121c:	8b 45 10             	mov    0x10(%ebp),%eax
  80121f:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801222:	8b 45 10             	mov    0x10(%ebp),%eax
  801225:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801228:	eb 10                	jmp    80123a <memmove+0x45>
			*--d = *--s;
  80122a:	ff 4d f8             	decl   -0x8(%ebp)
  80122d:	ff 4d fc             	decl   -0x4(%ebp)
  801230:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801233:	8a 10                	mov    (%eax),%dl
  801235:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801238:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80123a:	8b 45 10             	mov    0x10(%ebp),%eax
  80123d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801240:	89 55 10             	mov    %edx,0x10(%ebp)
  801243:	85 c0                	test   %eax,%eax
  801245:	75 e3                	jne    80122a <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801247:	eb 23                	jmp    80126c <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801249:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124c:	8d 50 01             	lea    0x1(%eax),%edx
  80124f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801252:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801255:	8d 4a 01             	lea    0x1(%edx),%ecx
  801258:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80125b:	8a 12                	mov    (%edx),%dl
  80125d:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80125f:	8b 45 10             	mov    0x10(%ebp),%eax
  801262:	8d 50 ff             	lea    -0x1(%eax),%edx
  801265:	89 55 10             	mov    %edx,0x10(%ebp)
  801268:	85 c0                	test   %eax,%eax
  80126a:	75 dd                	jne    801249 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80126f:	c9                   	leave  
  801270:	c3                   	ret    

00801271 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801271:	55                   	push   %ebp
  801272:	89 e5                	mov    %esp,%ebp
  801274:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801277:	8b 45 08             	mov    0x8(%ebp),%eax
  80127a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80127d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801280:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801283:	eb 2a                	jmp    8012af <memcmp+0x3e>
		if (*s1 != *s2)
  801285:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801288:	8a 10                	mov    (%eax),%dl
  80128a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80128d:	8a 00                	mov    (%eax),%al
  80128f:	38 c2                	cmp    %al,%dl
  801291:	74 16                	je     8012a9 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801293:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801296:	8a 00                	mov    (%eax),%al
  801298:	0f b6 d0             	movzbl %al,%edx
  80129b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129e:	8a 00                	mov    (%eax),%al
  8012a0:	0f b6 c0             	movzbl %al,%eax
  8012a3:	29 c2                	sub    %eax,%edx
  8012a5:	89 d0                	mov    %edx,%eax
  8012a7:	eb 18                	jmp    8012c1 <memcmp+0x50>
		s1++, s2++;
  8012a9:	ff 45 fc             	incl   -0x4(%ebp)
  8012ac:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012af:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012b5:	89 55 10             	mov    %edx,0x10(%ebp)
  8012b8:	85 c0                	test   %eax,%eax
  8012ba:	75 c9                	jne    801285 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012bc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012c1:	c9                   	leave  
  8012c2:	c3                   	ret    

008012c3 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012c3:	55                   	push   %ebp
  8012c4:	89 e5                	mov    %esp,%ebp
  8012c6:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012c9:	8b 55 08             	mov    0x8(%ebp),%edx
  8012cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8012cf:	01 d0                	add    %edx,%eax
  8012d1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012d4:	eb 15                	jmp    8012eb <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d9:	8a 00                	mov    (%eax),%al
  8012db:	0f b6 d0             	movzbl %al,%edx
  8012de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e1:	0f b6 c0             	movzbl %al,%eax
  8012e4:	39 c2                	cmp    %eax,%edx
  8012e6:	74 0d                	je     8012f5 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012e8:	ff 45 08             	incl   0x8(%ebp)
  8012eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ee:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012f1:	72 e3                	jb     8012d6 <memfind+0x13>
  8012f3:	eb 01                	jmp    8012f6 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012f5:	90                   	nop
	return (void *) s;
  8012f6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012f9:	c9                   	leave  
  8012fa:	c3                   	ret    

008012fb <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012fb:	55                   	push   %ebp
  8012fc:	89 e5                	mov    %esp,%ebp
  8012fe:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801301:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801308:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80130f:	eb 03                	jmp    801314 <strtol+0x19>
		s++;
  801311:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801314:	8b 45 08             	mov    0x8(%ebp),%eax
  801317:	8a 00                	mov    (%eax),%al
  801319:	3c 20                	cmp    $0x20,%al
  80131b:	74 f4                	je     801311 <strtol+0x16>
  80131d:	8b 45 08             	mov    0x8(%ebp),%eax
  801320:	8a 00                	mov    (%eax),%al
  801322:	3c 09                	cmp    $0x9,%al
  801324:	74 eb                	je     801311 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801326:	8b 45 08             	mov    0x8(%ebp),%eax
  801329:	8a 00                	mov    (%eax),%al
  80132b:	3c 2b                	cmp    $0x2b,%al
  80132d:	75 05                	jne    801334 <strtol+0x39>
		s++;
  80132f:	ff 45 08             	incl   0x8(%ebp)
  801332:	eb 13                	jmp    801347 <strtol+0x4c>
	else if (*s == '-')
  801334:	8b 45 08             	mov    0x8(%ebp),%eax
  801337:	8a 00                	mov    (%eax),%al
  801339:	3c 2d                	cmp    $0x2d,%al
  80133b:	75 0a                	jne    801347 <strtol+0x4c>
		s++, neg = 1;
  80133d:	ff 45 08             	incl   0x8(%ebp)
  801340:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801347:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80134b:	74 06                	je     801353 <strtol+0x58>
  80134d:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801351:	75 20                	jne    801373 <strtol+0x78>
  801353:	8b 45 08             	mov    0x8(%ebp),%eax
  801356:	8a 00                	mov    (%eax),%al
  801358:	3c 30                	cmp    $0x30,%al
  80135a:	75 17                	jne    801373 <strtol+0x78>
  80135c:	8b 45 08             	mov    0x8(%ebp),%eax
  80135f:	40                   	inc    %eax
  801360:	8a 00                	mov    (%eax),%al
  801362:	3c 78                	cmp    $0x78,%al
  801364:	75 0d                	jne    801373 <strtol+0x78>
		s += 2, base = 16;
  801366:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80136a:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801371:	eb 28                	jmp    80139b <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801373:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801377:	75 15                	jne    80138e <strtol+0x93>
  801379:	8b 45 08             	mov    0x8(%ebp),%eax
  80137c:	8a 00                	mov    (%eax),%al
  80137e:	3c 30                	cmp    $0x30,%al
  801380:	75 0c                	jne    80138e <strtol+0x93>
		s++, base = 8;
  801382:	ff 45 08             	incl   0x8(%ebp)
  801385:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80138c:	eb 0d                	jmp    80139b <strtol+0xa0>
	else if (base == 0)
  80138e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801392:	75 07                	jne    80139b <strtol+0xa0>
		base = 10;
  801394:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80139b:	8b 45 08             	mov    0x8(%ebp),%eax
  80139e:	8a 00                	mov    (%eax),%al
  8013a0:	3c 2f                	cmp    $0x2f,%al
  8013a2:	7e 19                	jle    8013bd <strtol+0xc2>
  8013a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a7:	8a 00                	mov    (%eax),%al
  8013a9:	3c 39                	cmp    $0x39,%al
  8013ab:	7f 10                	jg     8013bd <strtol+0xc2>
			dig = *s - '0';
  8013ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b0:	8a 00                	mov    (%eax),%al
  8013b2:	0f be c0             	movsbl %al,%eax
  8013b5:	83 e8 30             	sub    $0x30,%eax
  8013b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013bb:	eb 42                	jmp    8013ff <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c0:	8a 00                	mov    (%eax),%al
  8013c2:	3c 60                	cmp    $0x60,%al
  8013c4:	7e 19                	jle    8013df <strtol+0xe4>
  8013c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c9:	8a 00                	mov    (%eax),%al
  8013cb:	3c 7a                	cmp    $0x7a,%al
  8013cd:	7f 10                	jg     8013df <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d2:	8a 00                	mov    (%eax),%al
  8013d4:	0f be c0             	movsbl %al,%eax
  8013d7:	83 e8 57             	sub    $0x57,%eax
  8013da:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013dd:	eb 20                	jmp    8013ff <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013df:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e2:	8a 00                	mov    (%eax),%al
  8013e4:	3c 40                	cmp    $0x40,%al
  8013e6:	7e 39                	jle    801421 <strtol+0x126>
  8013e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013eb:	8a 00                	mov    (%eax),%al
  8013ed:	3c 5a                	cmp    $0x5a,%al
  8013ef:	7f 30                	jg     801421 <strtol+0x126>
			dig = *s - 'A' + 10;
  8013f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f4:	8a 00                	mov    (%eax),%al
  8013f6:	0f be c0             	movsbl %al,%eax
  8013f9:	83 e8 37             	sub    $0x37,%eax
  8013fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801402:	3b 45 10             	cmp    0x10(%ebp),%eax
  801405:	7d 19                	jge    801420 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801407:	ff 45 08             	incl   0x8(%ebp)
  80140a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80140d:	0f af 45 10          	imul   0x10(%ebp),%eax
  801411:	89 c2                	mov    %eax,%edx
  801413:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801416:	01 d0                	add    %edx,%eax
  801418:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80141b:	e9 7b ff ff ff       	jmp    80139b <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801420:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801421:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801425:	74 08                	je     80142f <strtol+0x134>
		*endptr = (char *) s;
  801427:	8b 45 0c             	mov    0xc(%ebp),%eax
  80142a:	8b 55 08             	mov    0x8(%ebp),%edx
  80142d:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80142f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801433:	74 07                	je     80143c <strtol+0x141>
  801435:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801438:	f7 d8                	neg    %eax
  80143a:	eb 03                	jmp    80143f <strtol+0x144>
  80143c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80143f:	c9                   	leave  
  801440:	c3                   	ret    

00801441 <ltostr>:

void
ltostr(long value, char *str)
{
  801441:	55                   	push   %ebp
  801442:	89 e5                	mov    %esp,%ebp
  801444:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801447:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80144e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801455:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801459:	79 13                	jns    80146e <ltostr+0x2d>
	{
		neg = 1;
  80145b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801462:	8b 45 0c             	mov    0xc(%ebp),%eax
  801465:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801468:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80146b:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80146e:	8b 45 08             	mov    0x8(%ebp),%eax
  801471:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801476:	99                   	cltd   
  801477:	f7 f9                	idiv   %ecx
  801479:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80147c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80147f:	8d 50 01             	lea    0x1(%eax),%edx
  801482:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801485:	89 c2                	mov    %eax,%edx
  801487:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148a:	01 d0                	add    %edx,%eax
  80148c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80148f:	83 c2 30             	add    $0x30,%edx
  801492:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801494:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801497:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80149c:	f7 e9                	imul   %ecx
  80149e:	c1 fa 02             	sar    $0x2,%edx
  8014a1:	89 c8                	mov    %ecx,%eax
  8014a3:	c1 f8 1f             	sar    $0x1f,%eax
  8014a6:	29 c2                	sub    %eax,%edx
  8014a8:	89 d0                	mov    %edx,%eax
  8014aa:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014ad:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014b1:	75 bb                	jne    80146e <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014b3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014ba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014bd:	48                   	dec    %eax
  8014be:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014c1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014c5:	74 3d                	je     801504 <ltostr+0xc3>
		start = 1 ;
  8014c7:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014ce:	eb 34                	jmp    801504 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d6:	01 d0                	add    %edx,%eax
  8014d8:	8a 00                	mov    (%eax),%al
  8014da:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e3:	01 c2                	add    %eax,%edx
  8014e5:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014eb:	01 c8                	add    %ecx,%eax
  8014ed:	8a 00                	mov    (%eax),%al
  8014ef:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014f1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f7:	01 c2                	add    %eax,%edx
  8014f9:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014fc:	88 02                	mov    %al,(%edx)
		start++ ;
  8014fe:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801501:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801504:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801507:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80150a:	7c c4                	jl     8014d0 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80150c:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80150f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801512:	01 d0                	add    %edx,%eax
  801514:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801517:	90                   	nop
  801518:	c9                   	leave  
  801519:	c3                   	ret    

0080151a <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80151a:	55                   	push   %ebp
  80151b:	89 e5                	mov    %esp,%ebp
  80151d:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801520:	ff 75 08             	pushl  0x8(%ebp)
  801523:	e8 c4 f9 ff ff       	call   800eec <strlen>
  801528:	83 c4 04             	add    $0x4,%esp
  80152b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80152e:	ff 75 0c             	pushl  0xc(%ebp)
  801531:	e8 b6 f9 ff ff       	call   800eec <strlen>
  801536:	83 c4 04             	add    $0x4,%esp
  801539:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80153c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801543:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80154a:	eb 17                	jmp    801563 <strcconcat+0x49>
		final[s] = str1[s] ;
  80154c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80154f:	8b 45 10             	mov    0x10(%ebp),%eax
  801552:	01 c2                	add    %eax,%edx
  801554:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801557:	8b 45 08             	mov    0x8(%ebp),%eax
  80155a:	01 c8                	add    %ecx,%eax
  80155c:	8a 00                	mov    (%eax),%al
  80155e:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801560:	ff 45 fc             	incl   -0x4(%ebp)
  801563:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801566:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801569:	7c e1                	jl     80154c <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80156b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801572:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801579:	eb 1f                	jmp    80159a <strcconcat+0x80>
		final[s++] = str2[i] ;
  80157b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80157e:	8d 50 01             	lea    0x1(%eax),%edx
  801581:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801584:	89 c2                	mov    %eax,%edx
  801586:	8b 45 10             	mov    0x10(%ebp),%eax
  801589:	01 c2                	add    %eax,%edx
  80158b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80158e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801591:	01 c8                	add    %ecx,%eax
  801593:	8a 00                	mov    (%eax),%al
  801595:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801597:	ff 45 f8             	incl   -0x8(%ebp)
  80159a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80159d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015a0:	7c d9                	jl     80157b <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8015a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a8:	01 d0                	add    %edx,%eax
  8015aa:	c6 00 00             	movb   $0x0,(%eax)
}
  8015ad:	90                   	nop
  8015ae:	c9                   	leave  
  8015af:	c3                   	ret    

008015b0 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015b0:	55                   	push   %ebp
  8015b1:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8015b6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015bc:	8b 45 14             	mov    0x14(%ebp),%eax
  8015bf:	8b 00                	mov    (%eax),%eax
  8015c1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8015cb:	01 d0                	add    %edx,%eax
  8015cd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015d3:	eb 0c                	jmp    8015e1 <strsplit+0x31>
			*string++ = 0;
  8015d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d8:	8d 50 01             	lea    0x1(%eax),%edx
  8015db:	89 55 08             	mov    %edx,0x8(%ebp)
  8015de:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e4:	8a 00                	mov    (%eax),%al
  8015e6:	84 c0                	test   %al,%al
  8015e8:	74 18                	je     801602 <strsplit+0x52>
  8015ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ed:	8a 00                	mov    (%eax),%al
  8015ef:	0f be c0             	movsbl %al,%eax
  8015f2:	50                   	push   %eax
  8015f3:	ff 75 0c             	pushl  0xc(%ebp)
  8015f6:	e8 83 fa ff ff       	call   80107e <strchr>
  8015fb:	83 c4 08             	add    $0x8,%esp
  8015fe:	85 c0                	test   %eax,%eax
  801600:	75 d3                	jne    8015d5 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801602:	8b 45 08             	mov    0x8(%ebp),%eax
  801605:	8a 00                	mov    (%eax),%al
  801607:	84 c0                	test   %al,%al
  801609:	74 5a                	je     801665 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80160b:	8b 45 14             	mov    0x14(%ebp),%eax
  80160e:	8b 00                	mov    (%eax),%eax
  801610:	83 f8 0f             	cmp    $0xf,%eax
  801613:	75 07                	jne    80161c <strsplit+0x6c>
		{
			return 0;
  801615:	b8 00 00 00 00       	mov    $0x0,%eax
  80161a:	eb 66                	jmp    801682 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80161c:	8b 45 14             	mov    0x14(%ebp),%eax
  80161f:	8b 00                	mov    (%eax),%eax
  801621:	8d 48 01             	lea    0x1(%eax),%ecx
  801624:	8b 55 14             	mov    0x14(%ebp),%edx
  801627:	89 0a                	mov    %ecx,(%edx)
  801629:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801630:	8b 45 10             	mov    0x10(%ebp),%eax
  801633:	01 c2                	add    %eax,%edx
  801635:	8b 45 08             	mov    0x8(%ebp),%eax
  801638:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80163a:	eb 03                	jmp    80163f <strsplit+0x8f>
			string++;
  80163c:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80163f:	8b 45 08             	mov    0x8(%ebp),%eax
  801642:	8a 00                	mov    (%eax),%al
  801644:	84 c0                	test   %al,%al
  801646:	74 8b                	je     8015d3 <strsplit+0x23>
  801648:	8b 45 08             	mov    0x8(%ebp),%eax
  80164b:	8a 00                	mov    (%eax),%al
  80164d:	0f be c0             	movsbl %al,%eax
  801650:	50                   	push   %eax
  801651:	ff 75 0c             	pushl  0xc(%ebp)
  801654:	e8 25 fa ff ff       	call   80107e <strchr>
  801659:	83 c4 08             	add    $0x8,%esp
  80165c:	85 c0                	test   %eax,%eax
  80165e:	74 dc                	je     80163c <strsplit+0x8c>
			string++;
	}
  801660:	e9 6e ff ff ff       	jmp    8015d3 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801665:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801666:	8b 45 14             	mov    0x14(%ebp),%eax
  801669:	8b 00                	mov    (%eax),%eax
  80166b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801672:	8b 45 10             	mov    0x10(%ebp),%eax
  801675:	01 d0                	add    %edx,%eax
  801677:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80167d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801682:	c9                   	leave  
  801683:	c3                   	ret    

00801684 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801684:	55                   	push   %ebp
  801685:	89 e5                	mov    %esp,%ebp
  801687:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80168a:	8b 45 08             	mov    0x8(%ebp),%eax
  80168d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801690:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801697:	eb 4a                	jmp    8016e3 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801699:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80169c:	8b 45 08             	mov    0x8(%ebp),%eax
  80169f:	01 c2                	add    %eax,%edx
  8016a1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a7:	01 c8                	add    %ecx,%eax
  8016a9:	8a 00                	mov    (%eax),%al
  8016ab:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016ad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b3:	01 d0                	add    %edx,%eax
  8016b5:	8a 00                	mov    (%eax),%al
  8016b7:	3c 40                	cmp    $0x40,%al
  8016b9:	7e 25                	jle    8016e0 <str2lower+0x5c>
  8016bb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c1:	01 d0                	add    %edx,%eax
  8016c3:	8a 00                	mov    (%eax),%al
  8016c5:	3c 5a                	cmp    $0x5a,%al
  8016c7:	7f 17                	jg     8016e0 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016c9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cf:	01 d0                	add    %edx,%eax
  8016d1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016d4:	8b 55 08             	mov    0x8(%ebp),%edx
  8016d7:	01 ca                	add    %ecx,%edx
  8016d9:	8a 12                	mov    (%edx),%dl
  8016db:	83 c2 20             	add    $0x20,%edx
  8016de:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016e0:	ff 45 fc             	incl   -0x4(%ebp)
  8016e3:	ff 75 0c             	pushl  0xc(%ebp)
  8016e6:	e8 01 f8 ff ff       	call   800eec <strlen>
  8016eb:	83 c4 04             	add    $0x4,%esp
  8016ee:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016f1:	7f a6                	jg     801699 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016f6:	c9                   	leave  
  8016f7:	c3                   	ret    

008016f8 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016f8:	55                   	push   %ebp
  8016f9:	89 e5                	mov    %esp,%ebp
  8016fb:	57                   	push   %edi
  8016fc:	56                   	push   %esi
  8016fd:	53                   	push   %ebx
  8016fe:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801701:	8b 45 08             	mov    0x8(%ebp),%eax
  801704:	8b 55 0c             	mov    0xc(%ebp),%edx
  801707:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80170a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80170d:	8b 7d 18             	mov    0x18(%ebp),%edi
  801710:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801713:	cd 30                	int    $0x30
  801715:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801718:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80171b:	83 c4 10             	add    $0x10,%esp
  80171e:	5b                   	pop    %ebx
  80171f:	5e                   	pop    %esi
  801720:	5f                   	pop    %edi
  801721:	5d                   	pop    %ebp
  801722:	c3                   	ret    

00801723 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801723:	55                   	push   %ebp
  801724:	89 e5                	mov    %esp,%ebp
  801726:	83 ec 04             	sub    $0x4,%esp
  801729:	8b 45 10             	mov    0x10(%ebp),%eax
  80172c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80172f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801732:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801736:	8b 45 08             	mov    0x8(%ebp),%eax
  801739:	6a 00                	push   $0x0
  80173b:	51                   	push   %ecx
  80173c:	52                   	push   %edx
  80173d:	ff 75 0c             	pushl  0xc(%ebp)
  801740:	50                   	push   %eax
  801741:	6a 00                	push   $0x0
  801743:	e8 b0 ff ff ff       	call   8016f8 <syscall>
  801748:	83 c4 18             	add    $0x18,%esp
}
  80174b:	90                   	nop
  80174c:	c9                   	leave  
  80174d:	c3                   	ret    

0080174e <sys_cgetc>:

int
sys_cgetc(void)
{
  80174e:	55                   	push   %ebp
  80174f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	6a 00                	push   $0x0
  801757:	6a 00                	push   $0x0
  801759:	6a 00                	push   $0x0
  80175b:	6a 02                	push   $0x2
  80175d:	e8 96 ff ff ff       	call   8016f8 <syscall>
  801762:	83 c4 18             	add    $0x18,%esp
}
  801765:	c9                   	leave  
  801766:	c3                   	ret    

00801767 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801767:	55                   	push   %ebp
  801768:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	6a 03                	push   $0x3
  801776:	e8 7d ff ff ff       	call   8016f8 <syscall>
  80177b:	83 c4 18             	add    $0x18,%esp
}
  80177e:	90                   	nop
  80177f:	c9                   	leave  
  801780:	c3                   	ret    

00801781 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801781:	55                   	push   %ebp
  801782:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	6a 04                	push   $0x4
  801790:	e8 63 ff ff ff       	call   8016f8 <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
}
  801798:	90                   	nop
  801799:	c9                   	leave  
  80179a:	c3                   	ret    

0080179b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80179b:	55                   	push   %ebp
  80179c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80179e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	52                   	push   %edx
  8017ab:	50                   	push   %eax
  8017ac:	6a 08                	push   $0x8
  8017ae:	e8 45 ff ff ff       	call   8016f8 <syscall>
  8017b3:	83 c4 18             	add    $0x18,%esp
}
  8017b6:	c9                   	leave  
  8017b7:	c3                   	ret    

008017b8 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017b8:	55                   	push   %ebp
  8017b9:	89 e5                	mov    %esp,%ebp
  8017bb:	56                   	push   %esi
  8017bc:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017bd:	8b 75 18             	mov    0x18(%ebp),%esi
  8017c0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017c3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	56                   	push   %esi
  8017cd:	53                   	push   %ebx
  8017ce:	51                   	push   %ecx
  8017cf:	52                   	push   %edx
  8017d0:	50                   	push   %eax
  8017d1:	6a 09                	push   $0x9
  8017d3:	e8 20 ff ff ff       	call   8016f8 <syscall>
  8017d8:	83 c4 18             	add    $0x18,%esp
}
  8017db:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017de:	5b                   	pop    %ebx
  8017df:	5e                   	pop    %esi
  8017e0:	5d                   	pop    %ebp
  8017e1:	c3                   	ret    

008017e2 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017e2:	55                   	push   %ebp
  8017e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017e5:	6a 00                	push   $0x0
  8017e7:	6a 00                	push   $0x0
  8017e9:	6a 00                	push   $0x0
  8017eb:	6a 00                	push   $0x0
  8017ed:	ff 75 08             	pushl  0x8(%ebp)
  8017f0:	6a 0a                	push   $0xa
  8017f2:	e8 01 ff ff ff       	call   8016f8 <syscall>
  8017f7:	83 c4 18             	add    $0x18,%esp
}
  8017fa:	c9                   	leave  
  8017fb:	c3                   	ret    

008017fc <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017fc:	55                   	push   %ebp
  8017fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017ff:	6a 00                	push   $0x0
  801801:	6a 00                	push   $0x0
  801803:	6a 00                	push   $0x0
  801805:	ff 75 0c             	pushl  0xc(%ebp)
  801808:	ff 75 08             	pushl  0x8(%ebp)
  80180b:	6a 0b                	push   $0xb
  80180d:	e8 e6 fe ff ff       	call   8016f8 <syscall>
  801812:	83 c4 18             	add    $0x18,%esp
}
  801815:	c9                   	leave  
  801816:	c3                   	ret    

00801817 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801817:	55                   	push   %ebp
  801818:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	6a 00                	push   $0x0
  801824:	6a 0c                	push   $0xc
  801826:	e8 cd fe ff ff       	call   8016f8 <syscall>
  80182b:	83 c4 18             	add    $0x18,%esp
}
  80182e:	c9                   	leave  
  80182f:	c3                   	ret    

00801830 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801830:	55                   	push   %ebp
  801831:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801833:	6a 00                	push   $0x0
  801835:	6a 00                	push   $0x0
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 0d                	push   $0xd
  80183f:	e8 b4 fe ff ff       	call   8016f8 <syscall>
  801844:	83 c4 18             	add    $0x18,%esp
}
  801847:	c9                   	leave  
  801848:	c3                   	ret    

00801849 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801849:	55                   	push   %ebp
  80184a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 0e                	push   $0xe
  801858:	e8 9b fe ff ff       	call   8016f8 <syscall>
  80185d:	83 c4 18             	add    $0x18,%esp
}
  801860:	c9                   	leave  
  801861:	c3                   	ret    

00801862 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801862:	55                   	push   %ebp
  801863:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 0f                	push   $0xf
  801871:	e8 82 fe ff ff       	call   8016f8 <syscall>
  801876:	83 c4 18             	add    $0x18,%esp
}
  801879:	c9                   	leave  
  80187a:	c3                   	ret    

0080187b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80187b:	55                   	push   %ebp
  80187c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	ff 75 08             	pushl  0x8(%ebp)
  801889:	6a 10                	push   $0x10
  80188b:	e8 68 fe ff ff       	call   8016f8 <syscall>
  801890:	83 c4 18             	add    $0x18,%esp
}
  801893:	c9                   	leave  
  801894:	c3                   	ret    

00801895 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801895:	55                   	push   %ebp
  801896:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 11                	push   $0x11
  8018a4:	e8 4f fe ff ff       	call   8016f8 <syscall>
  8018a9:	83 c4 18             	add    $0x18,%esp
}
  8018ac:	90                   	nop
  8018ad:	c9                   	leave  
  8018ae:	c3                   	ret    

008018af <sys_cputc>:

void
sys_cputc(const char c)
{
  8018af:	55                   	push   %ebp
  8018b0:	89 e5                	mov    %esp,%ebp
  8018b2:	83 ec 04             	sub    $0x4,%esp
  8018b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018bb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018bf:	6a 00                	push   $0x0
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 00                	push   $0x0
  8018c5:	6a 00                	push   $0x0
  8018c7:	50                   	push   %eax
  8018c8:	6a 01                	push   $0x1
  8018ca:	e8 29 fe ff ff       	call   8016f8 <syscall>
  8018cf:	83 c4 18             	add    $0x18,%esp
}
  8018d2:	90                   	nop
  8018d3:	c9                   	leave  
  8018d4:	c3                   	ret    

008018d5 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018d5:	55                   	push   %ebp
  8018d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018d8:	6a 00                	push   $0x0
  8018da:	6a 00                	push   $0x0
  8018dc:	6a 00                	push   $0x0
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 14                	push   $0x14
  8018e4:	e8 0f fe ff ff       	call   8016f8 <syscall>
  8018e9:	83 c4 18             	add    $0x18,%esp
}
  8018ec:	90                   	nop
  8018ed:	c9                   	leave  
  8018ee:	c3                   	ret    

008018ef <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018ef:	55                   	push   %ebp
  8018f0:	89 e5                	mov    %esp,%ebp
  8018f2:	83 ec 04             	sub    $0x4,%esp
  8018f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8018f8:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018fb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018fe:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801902:	8b 45 08             	mov    0x8(%ebp),%eax
  801905:	6a 00                	push   $0x0
  801907:	51                   	push   %ecx
  801908:	52                   	push   %edx
  801909:	ff 75 0c             	pushl  0xc(%ebp)
  80190c:	50                   	push   %eax
  80190d:	6a 15                	push   $0x15
  80190f:	e8 e4 fd ff ff       	call   8016f8 <syscall>
  801914:	83 c4 18             	add    $0x18,%esp
}
  801917:	c9                   	leave  
  801918:	c3                   	ret    

00801919 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801919:	55                   	push   %ebp
  80191a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80191c:	8b 55 10             	mov    0x10(%ebp),%edx
  80191f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	52                   	push   %edx
  801927:	50                   	push   %eax
  801928:	ff 75 08             	pushl  0x8(%ebp)
  80192b:	6a 16                	push   $0x16
  80192d:	e8 c6 fd ff ff       	call   8016f8 <syscall>
  801932:	83 c4 18             	add    $0x18,%esp
}
  801935:	c9                   	leave  
  801936:	c3                   	ret    

00801937 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801937:	55                   	push   %ebp
  801938:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80193a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80193d:	8b 45 08             	mov    0x8(%ebp),%eax
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	6a 00                	push   $0x0
  801946:	52                   	push   %edx
  801947:	50                   	push   %eax
  801948:	6a 17                	push   $0x17
  80194a:	e8 a9 fd ff ff       	call   8016f8 <syscall>
  80194f:	83 c4 18             	add    $0x18,%esp
}
  801952:	c9                   	leave  
  801953:	c3                   	ret    

00801954 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801954:	55                   	push   %ebp
  801955:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801957:	8b 55 0c             	mov    0xc(%ebp),%edx
  80195a:	8b 45 08             	mov    0x8(%ebp),%eax
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	6a 00                	push   $0x0
  801963:	52                   	push   %edx
  801964:	50                   	push   %eax
  801965:	6a 18                	push   $0x18
  801967:	e8 8c fd ff ff       	call   8016f8 <syscall>
  80196c:	83 c4 18             	add    $0x18,%esp
}
  80196f:	c9                   	leave  
  801970:	c3                   	ret    

00801971 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801971:	55                   	push   %ebp
  801972:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801974:	8b 45 08             	mov    0x8(%ebp),%eax
  801977:	6a 00                	push   $0x0
  801979:	ff 75 14             	pushl  0x14(%ebp)
  80197c:	ff 75 10             	pushl  0x10(%ebp)
  80197f:	ff 75 0c             	pushl  0xc(%ebp)
  801982:	50                   	push   %eax
  801983:	6a 19                	push   $0x19
  801985:	e8 6e fd ff ff       	call   8016f8 <syscall>
  80198a:	83 c4 18             	add    $0x18,%esp
}
  80198d:	c9                   	leave  
  80198e:	c3                   	ret    

0080198f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80198f:	55                   	push   %ebp
  801990:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801992:	8b 45 08             	mov    0x8(%ebp),%eax
  801995:	6a 00                	push   $0x0
  801997:	6a 00                	push   $0x0
  801999:	6a 00                	push   $0x0
  80199b:	6a 00                	push   $0x0
  80199d:	50                   	push   %eax
  80199e:	6a 1a                	push   $0x1a
  8019a0:	e8 53 fd ff ff       	call   8016f8 <syscall>
  8019a5:	83 c4 18             	add    $0x18,%esp
}
  8019a8:	90                   	nop
  8019a9:	c9                   	leave  
  8019aa:	c3                   	ret    

008019ab <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019ab:	55                   	push   %ebp
  8019ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 00                	push   $0x0
  8019b7:	6a 00                	push   $0x0
  8019b9:	50                   	push   %eax
  8019ba:	6a 1b                	push   $0x1b
  8019bc:	e8 37 fd ff ff       	call   8016f8 <syscall>
  8019c1:	83 c4 18             	add    $0x18,%esp
}
  8019c4:	c9                   	leave  
  8019c5:	c3                   	ret    

008019c6 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019c6:	55                   	push   %ebp
  8019c7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019c9:	6a 00                	push   $0x0
  8019cb:	6a 00                	push   $0x0
  8019cd:	6a 00                	push   $0x0
  8019cf:	6a 00                	push   $0x0
  8019d1:	6a 00                	push   $0x0
  8019d3:	6a 05                	push   $0x5
  8019d5:	e8 1e fd ff ff       	call   8016f8 <syscall>
  8019da:	83 c4 18             	add    $0x18,%esp
}
  8019dd:	c9                   	leave  
  8019de:	c3                   	ret    

008019df <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019df:	55                   	push   %ebp
  8019e0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 00                	push   $0x0
  8019e6:	6a 00                	push   $0x0
  8019e8:	6a 00                	push   $0x0
  8019ea:	6a 00                	push   $0x0
  8019ec:	6a 06                	push   $0x6
  8019ee:	e8 05 fd ff ff       	call   8016f8 <syscall>
  8019f3:	83 c4 18             	add    $0x18,%esp
}
  8019f6:	c9                   	leave  
  8019f7:	c3                   	ret    

008019f8 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019f8:	55                   	push   %ebp
  8019f9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	6a 00                	push   $0x0
  801a01:	6a 00                	push   $0x0
  801a03:	6a 00                	push   $0x0
  801a05:	6a 07                	push   $0x7
  801a07:	e8 ec fc ff ff       	call   8016f8 <syscall>
  801a0c:	83 c4 18             	add    $0x18,%esp
}
  801a0f:	c9                   	leave  
  801a10:	c3                   	ret    

00801a11 <sys_exit_env>:


void sys_exit_env(void)
{
  801a11:	55                   	push   %ebp
  801a12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 00                	push   $0x0
  801a1e:	6a 1c                	push   $0x1c
  801a20:	e8 d3 fc ff ff       	call   8016f8 <syscall>
  801a25:	83 c4 18             	add    $0x18,%esp
}
  801a28:	90                   	nop
  801a29:	c9                   	leave  
  801a2a:	c3                   	ret    

00801a2b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a2b:	55                   	push   %ebp
  801a2c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a2e:	6a 00                	push   $0x0
  801a30:	6a 00                	push   $0x0
  801a32:	ff 75 10             	pushl  0x10(%ebp)
  801a35:	ff 75 0c             	pushl  0xc(%ebp)
  801a38:	ff 75 08             	pushl  0x8(%ebp)
  801a3b:	6a 13                	push   $0x13
  801a3d:	e8 b6 fc ff ff       	call   8016f8 <syscall>
  801a42:	83 c4 18             	add    $0x18,%esp
	return ;
  801a45:	90                   	nop
}
  801a46:	c9                   	leave  
  801a47:	c3                   	ret    

00801a48 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a48:	55                   	push   %ebp
  801a49:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a4b:	6a 00                	push   $0x0
  801a4d:	6a 00                	push   $0x0
  801a4f:	6a 00                	push   $0x0
  801a51:	6a 00                	push   $0x0
  801a53:	6a 00                	push   $0x0
  801a55:	6a 1e                	push   $0x1e
  801a57:	e8 9c fc ff ff       	call   8016f8 <syscall>
  801a5c:	83 c4 18             	add    $0x18,%esp
}
  801a5f:	c9                   	leave  
  801a60:	c3                   	ret    

00801a61 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a61:	55                   	push   %ebp
  801a62:	89 e5                	mov    %esp,%ebp
  801a64:	83 ec 04             	sub    $0x4,%esp
  801a67:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a6d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a71:	6a 00                	push   $0x0
  801a73:	6a 00                	push   $0x0
  801a75:	6a 00                	push   $0x0
  801a77:	6a 00                	push   $0x0
  801a79:	50                   	push   %eax
  801a7a:	6a 1f                	push   $0x1f
  801a7c:	e8 77 fc ff ff       	call   8016f8 <syscall>
  801a81:	83 c4 18             	add    $0x18,%esp
	return ;
  801a84:	90                   	nop
}
  801a85:	c9                   	leave  
  801a86:	c3                   	ret    

00801a87 <rsttst>:
void rsttst()
{
  801a87:	55                   	push   %ebp
  801a88:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a8a:	6a 00                	push   $0x0
  801a8c:	6a 00                	push   $0x0
  801a8e:	6a 00                	push   $0x0
  801a90:	6a 00                	push   $0x0
  801a92:	6a 00                	push   $0x0
  801a94:	6a 21                	push   $0x21
  801a96:	e8 5d fc ff ff       	call   8016f8 <syscall>
  801a9b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a9e:	90                   	nop
}
  801a9f:	c9                   	leave  
  801aa0:	c3                   	ret    

00801aa1 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801aa1:	55                   	push   %ebp
  801aa2:	89 e5                	mov    %esp,%ebp
  801aa4:	83 ec 04             	sub    $0x4,%esp
  801aa7:	8b 45 14             	mov    0x14(%ebp),%eax
  801aaa:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801aad:	8b 55 18             	mov    0x18(%ebp),%edx
  801ab0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ab4:	52                   	push   %edx
  801ab5:	50                   	push   %eax
  801ab6:	ff 75 10             	pushl  0x10(%ebp)
  801ab9:	ff 75 0c             	pushl  0xc(%ebp)
  801abc:	ff 75 08             	pushl  0x8(%ebp)
  801abf:	6a 20                	push   $0x20
  801ac1:	e8 32 fc ff ff       	call   8016f8 <syscall>
  801ac6:	83 c4 18             	add    $0x18,%esp
	return ;
  801ac9:	90                   	nop
}
  801aca:	c9                   	leave  
  801acb:	c3                   	ret    

00801acc <chktst>:
void chktst(uint32 n)
{
  801acc:	55                   	push   %ebp
  801acd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	6a 00                	push   $0x0
  801ad7:	ff 75 08             	pushl  0x8(%ebp)
  801ada:	6a 22                	push   $0x22
  801adc:	e8 17 fc ff ff       	call   8016f8 <syscall>
  801ae1:	83 c4 18             	add    $0x18,%esp
	return ;
  801ae4:	90                   	nop
}
  801ae5:	c9                   	leave  
  801ae6:	c3                   	ret    

00801ae7 <inctst>:

void inctst()
{
  801ae7:	55                   	push   %ebp
  801ae8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 00                	push   $0x0
  801af0:	6a 00                	push   $0x0
  801af2:	6a 00                	push   $0x0
  801af4:	6a 23                	push   $0x23
  801af6:	e8 fd fb ff ff       	call   8016f8 <syscall>
  801afb:	83 c4 18             	add    $0x18,%esp
	return ;
  801afe:	90                   	nop
}
  801aff:	c9                   	leave  
  801b00:	c3                   	ret    

00801b01 <gettst>:
uint32 gettst()
{
  801b01:	55                   	push   %ebp
  801b02:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b04:	6a 00                	push   $0x0
  801b06:	6a 00                	push   $0x0
  801b08:	6a 00                	push   $0x0
  801b0a:	6a 00                	push   $0x0
  801b0c:	6a 00                	push   $0x0
  801b0e:	6a 24                	push   $0x24
  801b10:	e8 e3 fb ff ff       	call   8016f8 <syscall>
  801b15:	83 c4 18             	add    $0x18,%esp
}
  801b18:	c9                   	leave  
  801b19:	c3                   	ret    

00801b1a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b1a:	55                   	push   %ebp
  801b1b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b1d:	6a 00                	push   $0x0
  801b1f:	6a 00                	push   $0x0
  801b21:	6a 00                	push   $0x0
  801b23:	6a 00                	push   $0x0
  801b25:	6a 00                	push   $0x0
  801b27:	6a 25                	push   $0x25
  801b29:	e8 ca fb ff ff       	call   8016f8 <syscall>
  801b2e:	83 c4 18             	add    $0x18,%esp
  801b31:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b36:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b3b:	c9                   	leave  
  801b3c:	c3                   	ret    

00801b3d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b3d:	55                   	push   %ebp
  801b3e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b40:	8b 45 08             	mov    0x8(%ebp),%eax
  801b43:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b48:	6a 00                	push   $0x0
  801b4a:	6a 00                	push   $0x0
  801b4c:	6a 00                	push   $0x0
  801b4e:	6a 00                	push   $0x0
  801b50:	ff 75 08             	pushl  0x8(%ebp)
  801b53:	6a 26                	push   $0x26
  801b55:	e8 9e fb ff ff       	call   8016f8 <syscall>
  801b5a:	83 c4 18             	add    $0x18,%esp
	return ;
  801b5d:	90                   	nop
}
  801b5e:	c9                   	leave  
  801b5f:	c3                   	ret    

00801b60 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b60:	55                   	push   %ebp
  801b61:	89 e5                	mov    %esp,%ebp
  801b63:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b64:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b67:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b70:	6a 00                	push   $0x0
  801b72:	53                   	push   %ebx
  801b73:	51                   	push   %ecx
  801b74:	52                   	push   %edx
  801b75:	50                   	push   %eax
  801b76:	6a 27                	push   $0x27
  801b78:	e8 7b fb ff ff       	call   8016f8 <syscall>
  801b7d:	83 c4 18             	add    $0x18,%esp
}
  801b80:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b83:	c9                   	leave  
  801b84:	c3                   	ret    

00801b85 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b85:	55                   	push   %ebp
  801b86:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b88:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8e:	6a 00                	push   $0x0
  801b90:	6a 00                	push   $0x0
  801b92:	6a 00                	push   $0x0
  801b94:	52                   	push   %edx
  801b95:	50                   	push   %eax
  801b96:	6a 28                	push   $0x28
  801b98:	e8 5b fb ff ff       	call   8016f8 <syscall>
  801b9d:	83 c4 18             	add    $0x18,%esp
}
  801ba0:	c9                   	leave  
  801ba1:	c3                   	ret    

00801ba2 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ba2:	55                   	push   %ebp
  801ba3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ba5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ba8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bab:	8b 45 08             	mov    0x8(%ebp),%eax
  801bae:	6a 00                	push   $0x0
  801bb0:	51                   	push   %ecx
  801bb1:	ff 75 10             	pushl  0x10(%ebp)
  801bb4:	52                   	push   %edx
  801bb5:	50                   	push   %eax
  801bb6:	6a 29                	push   $0x29
  801bb8:	e8 3b fb ff ff       	call   8016f8 <syscall>
  801bbd:	83 c4 18             	add    $0x18,%esp
}
  801bc0:	c9                   	leave  
  801bc1:	c3                   	ret    

00801bc2 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bc2:	55                   	push   %ebp
  801bc3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bc5:	6a 00                	push   $0x0
  801bc7:	6a 00                	push   $0x0
  801bc9:	ff 75 10             	pushl  0x10(%ebp)
  801bcc:	ff 75 0c             	pushl  0xc(%ebp)
  801bcf:	ff 75 08             	pushl  0x8(%ebp)
  801bd2:	6a 12                	push   $0x12
  801bd4:	e8 1f fb ff ff       	call   8016f8 <syscall>
  801bd9:	83 c4 18             	add    $0x18,%esp
	return ;
  801bdc:	90                   	nop
}
  801bdd:	c9                   	leave  
  801bde:	c3                   	ret    

00801bdf <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bdf:	55                   	push   %ebp
  801be0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801be2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801be5:	8b 45 08             	mov    0x8(%ebp),%eax
  801be8:	6a 00                	push   $0x0
  801bea:	6a 00                	push   $0x0
  801bec:	6a 00                	push   $0x0
  801bee:	52                   	push   %edx
  801bef:	50                   	push   %eax
  801bf0:	6a 2a                	push   $0x2a
  801bf2:	e8 01 fb ff ff       	call   8016f8 <syscall>
  801bf7:	83 c4 18             	add    $0x18,%esp
	return;
  801bfa:	90                   	nop
}
  801bfb:	c9                   	leave  
  801bfc:	c3                   	ret    

00801bfd <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bfd:	55                   	push   %ebp
  801bfe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c00:	6a 00                	push   $0x0
  801c02:	6a 00                	push   $0x0
  801c04:	6a 00                	push   $0x0
  801c06:	6a 00                	push   $0x0
  801c08:	6a 00                	push   $0x0
  801c0a:	6a 2b                	push   $0x2b
  801c0c:	e8 e7 fa ff ff       	call   8016f8 <syscall>
  801c11:	83 c4 18             	add    $0x18,%esp
}
  801c14:	c9                   	leave  
  801c15:	c3                   	ret    

00801c16 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c16:	55                   	push   %ebp
  801c17:	89 e5                	mov    %esp,%ebp
  801c19:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c1c:	83 ec 04             	sub    $0x4,%esp
  801c1f:	68 a8 2c 80 00       	push   $0x802ca8
  801c24:	68 0a 01 00 00       	push   $0x10a
  801c29:	68 b8 2c 80 00       	push   $0x802cb8
  801c2e:	e8 12 e9 ff ff       	call   800545 <_panic>

00801c33 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c33:	55                   	push   %ebp
  801c34:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c36:	6a 00                	push   $0x0
  801c38:	6a 00                	push   $0x0
  801c3a:	6a 00                	push   $0x0
  801c3c:	ff 75 0c             	pushl  0xc(%ebp)
  801c3f:	ff 75 08             	pushl  0x8(%ebp)
  801c42:	6a 33                	push   $0x33
  801c44:	e8 af fa ff ff       	call   8016f8 <syscall>
  801c49:	83 c4 18             	add    $0x18,%esp
	return;
  801c4c:	90                   	nop
}
  801c4d:	c9                   	leave  
  801c4e:	c3                   	ret    

00801c4f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c4f:	55                   	push   %ebp
  801c50:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c52:	6a 00                	push   $0x0
  801c54:	6a 00                	push   $0x0
  801c56:	6a 00                	push   $0x0
  801c58:	ff 75 0c             	pushl  0xc(%ebp)
  801c5b:	ff 75 08             	pushl  0x8(%ebp)
  801c5e:	6a 34                	push   $0x34
  801c60:	e8 93 fa ff ff       	call   8016f8 <syscall>
  801c65:	83 c4 18             	add    $0x18,%esp
	return ;
  801c68:	90                   	nop
}
  801c69:	c9                   	leave  
  801c6a:	c3                   	ret    

00801c6b <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c6b:	55                   	push   %ebp
  801c6c:	89 e5                	mov    %esp,%ebp
  801c6e:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c71:	8b 55 08             	mov    0x8(%ebp),%edx
  801c74:	89 d0                	mov    %edx,%eax
  801c76:	c1 e0 02             	shl    $0x2,%eax
  801c79:	01 d0                	add    %edx,%eax
  801c7b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c82:	01 d0                	add    %edx,%eax
  801c84:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c8b:	01 d0                	add    %edx,%eax
  801c8d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c94:	01 d0                	add    %edx,%eax
  801c96:	c1 e0 04             	shl    $0x4,%eax
  801c99:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c9c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801ca3:	0f 31                	rdtsc  
  801ca5:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ca8:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801cab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cae:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801cb1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801cb4:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cb7:	eb 46                	jmp    801cff <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801cb9:	0f 31                	rdtsc  
  801cbb:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801cbe:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801cc1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cc4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801cc7:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801cca:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801ccd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801cd0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cd3:	29 c2                	sub    %eax,%edx
  801cd5:	89 d0                	mov    %edx,%eax
  801cd7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801cda:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cdd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce0:	89 d1                	mov    %edx,%ecx
  801ce2:	29 c1                	sub    %eax,%ecx
  801ce4:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801ce7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cea:	39 c2                	cmp    %eax,%edx
  801cec:	0f 97 c0             	seta   %al
  801cef:	0f b6 c0             	movzbl %al,%eax
  801cf2:	29 c1                	sub    %eax,%ecx
  801cf4:	89 c8                	mov    %ecx,%eax
  801cf6:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801cf9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cfc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d02:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801d05:	72 b2                	jb     801cb9 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801d07:	90                   	nop
  801d08:	c9                   	leave  
  801d09:	c3                   	ret    

00801d0a <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801d0a:	55                   	push   %ebp
  801d0b:	89 e5                	mov    %esp,%ebp
  801d0d:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801d10:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801d17:	eb 03                	jmp    801d1c <busy_wait+0x12>
  801d19:	ff 45 fc             	incl   -0x4(%ebp)
  801d1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d1f:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d22:	72 f5                	jb     801d19 <busy_wait+0xf>
	return i;
  801d24:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801d27:	c9                   	leave  
  801d28:	c3                   	ret    

00801d29 <ipc_create_data_message>:

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg)
{
  801d29:	55                   	push   %ebp
  801d2a:	89 e5                	mov    %esp,%ebp
  801d2c:	83 ec 18             	sub    $0x18,%esp
  801d2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d32:	66 89 45 f4          	mov    %ax,-0xc(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if (msg == NULL || length > MSG_MAX_SIZE || (length > 0 && data == NULL))
  801d36:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801d3a:	74 15                	je     801d51 <ipc_create_data_message+0x28>
  801d3c:	66 81 7d f4 80 00    	cmpw   $0x80,-0xc(%ebp)
  801d42:	77 0d                	ja     801d51 <ipc_create_data_message+0x28>
  801d44:	66 83 7d f4 00       	cmpw   $0x0,-0xc(%ebp)
  801d49:	74 0d                	je     801d58 <ipc_create_data_message+0x2f>
  801d4b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d4f:	75 07                	jne    801d58 <ipc_create_data_message+0x2f>
			return E_MB_INV_MSG;
  801d51:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801d56:	eb 4c                	jmp    801da4 <ipc_create_data_message+0x7b>

		msg->type = MSG_DATA;
  801d58:	8b 45 10             	mov    0x10(%ebp),%eax
  801d5b:	c6 40 08 01          	movb   $0x1,0x8(%eax)
		msg->length = length;
  801d5f:	8b 55 10             	mov    0x10(%ebp),%edx
  801d62:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d65:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
		memset(msg->data, 0, MSG_MAX_SIZE);
  801d6c:	8b 45 10             	mov    0x10(%ebp),%eax
  801d6f:	83 c0 09             	add    $0x9,%eax
  801d72:	83 ec 04             	sub    $0x4,%esp
  801d75:	68 80 00 00 00       	push   $0x80
  801d7a:	6a 00                	push   $0x0
  801d7c:	50                   	push   %eax
  801d7d:	e8 58 f3 ff ff       	call   8010da <memset>
  801d82:	83 c4 10             	add    $0x10,%esp
		memcpy(msg->data, data, length);
  801d85:	0f b7 45 f4          	movzwl -0xc(%ebp),%eax
  801d89:	8b 55 10             	mov    0x10(%ebp),%edx
  801d8c:	83 c2 09             	add    $0x9,%edx
  801d8f:	83 ec 04             	sub    $0x4,%esp
  801d92:	50                   	push   %eax
  801d93:	ff 75 08             	pushl  0x8(%ebp)
  801d96:	52                   	push   %edx
  801d97:	e8 e1 f3 ff ff       	call   80117d <memcpy>
  801d9c:	83 c4 10             	add    $0x10,%esp
	return 0;
  801d9f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801da4:	c9                   	leave  
  801da5:	c3                   	ret    

00801da6 <ipc_send>:
int ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801da6:	55                   	push   %ebp
  801da7:	89 e5                	mov    %esp,%ebp
  801da9:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if (msg == NULL)
  801dac:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801db0:	75 07                	jne    801db9 <ipc_send+0x13>
			return E_MB_OPER_FAILED;
  801db2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801db7:	eb 69                	jmp    801e22 <ipc_send+0x7c>
		if (msg->senderID != (uint32)myEnv->env_id)
  801db9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dbc:	8b 10                	mov    (%eax),%edx
  801dbe:	a1 20 30 80 00       	mov    0x803020,%eax
  801dc3:	8b 00                	mov    (%eax),%eax
  801dc5:	39 c2                	cmp    %eax,%edx
  801dc7:	74 07                	je     801dd0 <ipc_send+0x2a>
			return E_MB_OPER_FAILED;
  801dc9:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dce:	eb 52                	jmp    801e22 <ipc_send+0x7c>
		if (msg->type == MSG_DATA && msg->length > MSG_MAX_SIZE)
  801dd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd3:	8a 40 08             	mov    0x8(%eax),%al
  801dd6:	3c 01                	cmp    $0x1,%al
  801dd8:	75 17                	jne    801df1 <ipc_send+0x4b>
  801dda:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ddd:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801de4:	66 3d 80 00          	cmp    $0x80,%ax
  801de8:	76 07                	jbe    801df1 <ipc_send+0x4b>
			return E_MB_OPER_FAILED;
  801dea:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801def:	eb 31                	jmp    801e22 <ipc_send+0x7c>

		int ret = sys_ipc_send(destMailboxHandle, msg);
  801df1:	83 ec 08             	sub    $0x8,%esp
  801df4:	ff 75 0c             	pushl  0xc(%ebp)
  801df7:	ff 75 08             	pushl  0x8(%ebp)
  801dfa:	e8 83 02 00 00       	call   802082 <sys_ipc_send>
  801dff:	83 c4 10             	add    $0x10,%esp
  801e02:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (ret < 0)
  801e05:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e09:	79 14                	jns    801e1f <ipc_send+0x79>
			panic("ipc_send: sys_ipc_send failed with error %d", ret);
  801e0b:	ff 75 f4             	pushl  -0xc(%ebp)
  801e0e:	68 c8 2c 80 00       	push   $0x802cc8
  801e13:	6a 27                	push   $0x27
  801e15:	68 f4 2c 80 00       	push   $0x802cf4
  801e1a:	e8 26 e7 ff ff       	call   800545 <_panic>
		return ret;
  801e1f:	8b 45 f4             	mov    -0xc(%ebp),%eax

}
  801e22:	c9                   	leave  
  801e23:	c3                   	ret    

00801e24 <ipc_receive>:
int ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801e24:	55                   	push   %ebp
  801e25:	89 e5                	mov    %esp,%ebp
  801e27:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if (msg == NULL || msg->length > MSG_MAX_SIZE)
  801e2a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e2e:	74 10                	je     801e40 <ipc_receive+0x1c>
  801e30:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e33:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801e3a:	66 3d 80 00          	cmp    $0x80,%ax
  801e3e:	76 07                	jbe    801e47 <ipc_receive+0x23>
			return E_MB_OPER_FAILED;
  801e40:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e45:	eb 54                	jmp    801e9b <ipc_receive+0x77>
		if (msg->receiverID != (uint32)myEnv->env_id && msg->receiverID != UINT_MAX)
  801e47:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e4a:	8b 50 04             	mov    0x4(%eax),%edx
  801e4d:	a1 20 30 80 00       	mov    0x803020,%eax
  801e52:	8b 00                	mov    (%eax),%eax
  801e54:	39 c2                	cmp    %eax,%edx
  801e56:	74 12                	je     801e6a <ipc_receive+0x46>
  801e58:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e5b:	8b 40 04             	mov    0x4(%eax),%eax
  801e5e:	83 f8 ff             	cmp    $0xffffffff,%eax
  801e61:	74 07                	je     801e6a <ipc_receive+0x46>
			return E_MB_OPER_FAILED;
  801e63:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e68:	eb 31                	jmp    801e9b <ipc_receive+0x77>

		int ret = sys_ipc_receive(srcMailboxHandle, msg);
  801e6a:	83 ec 08             	sub    $0x8,%esp
  801e6d:	ff 75 0c             	pushl  0xc(%ebp)
  801e70:	ff 75 08             	pushl  0x8(%ebp)
  801e73:	e8 2c 02 00 00       	call   8020a4 <sys_ipc_receive>
  801e78:	83 c4 10             	add    $0x10,%esp
  801e7b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (ret < 0)
  801e7e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e82:	79 14                	jns    801e98 <ipc_receive+0x74>
			panic("ipc_receive: sys_ipc_receive failed with error %d", ret);
  801e84:	ff 75 f4             	pushl  -0xc(%ebp)
  801e87:	68 00 2d 80 00       	push   $0x802d00
  801e8c:	6a 38                	push   $0x38
  801e8e:	68 f4 2c 80 00       	push   $0x802cf4
  801e93:	e8 ad e6 ff ff       	call   800545 <_panic>
		return ret;
  801e98:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e9b:	c9                   	leave  
  801e9c:	c3                   	ret    

00801e9d <ipc_broadcast>:
int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801e9d:	55                   	push   %ebp
  801e9e:	89 e5                	mov    %esp,%ebp
  801ea0:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	panic("ipc_broadcast() is not implemented yet...!!");
  801ea3:	83 ec 04             	sub    $0x4,%esp
  801ea6:	68 34 2d 80 00       	push   $0x802d34
  801eab:	6a 40                	push   $0x40
  801ead:	68 f4 2c 80 00       	push   $0x802cf4
  801eb2:	e8 8e e6 ff ff       	call   800545 <_panic>

00801eb7 <ipc_create_mailbox>:
}

/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801eb7:	55                   	push   %ebp
  801eb8:	89 e5                	mov    %esp,%ebp
  801eba:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801ebd:	a1 20 30 80 00       	mov    0x803020,%eax
  801ec2:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801ec8:	83 f8 20             	cmp    $0x20,%eax
  801ecb:	75 21                	jne    801eee <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801ecd:	a1 20 30 80 00       	mov    0x803020,%eax
  801ed2:	8b 00                	mov    (%eax),%eax
  801ed4:	83 ec 04             	sub    $0x4,%esp
  801ed7:	50                   	push   %eax
  801ed8:	68 60 2d 80 00       	push   $0x802d60
  801edd:	6a 7c                	push   $0x7c
  801edf:	e8 5c e9 ff ff       	call   800840 <cprintf_colored>
  801ee4:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801ee7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801eec:	eb 21                	jmp    801f0f <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801eee:	83 ec 0c             	sub    $0xc,%esp
  801ef1:	ff 75 08             	pushl  0x8(%ebp)
  801ef4:	e8 48 01 00 00       	call   802041 <sys_ipc_create_mailbox>
  801ef9:	83 c4 10             	add    $0x10,%esp
  801efc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801eff:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f03:	79 07                	jns    801f0c <ipc_create_mailbox+0x55>
  801f05:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f0a:	eb 03                	jmp    801f0f <ipc_create_mailbox+0x58>
	return ret;
  801f0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f0f:	c9                   	leave  
  801f10:	c3                   	ret    

00801f11 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801f11:	55                   	push   %ebp
  801f12:	89 e5                	mov    %esp,%ebp
  801f14:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801f17:	83 ec 0c             	sub    $0xc,%esp
  801f1a:	ff 75 08             	pushl  0x8(%ebp)
  801f1d:	e8 40 01 00 00       	call   802062 <sys_ipc_delete_mailbox>
  801f22:	83 c4 10             	add    $0x10,%esp
  801f25:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801f28:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f2c:	79 07                	jns    801f35 <ipc_delete_mailbox+0x24>
  801f2e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f33:	eb 05                	jmp    801f3a <ipc_delete_mailbox+0x29>
	return 0;
  801f35:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801f3a:	c9                   	leave  
  801f3b:	c3                   	ret    

00801f3c <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801f3c:	55                   	push   %ebp
  801f3d:	89 e5                	mov    %esp,%ebp
  801f3f:	83 ec 28             	sub    $0x28,%esp
  801f42:	8b 45 10             	mov    0x10(%ebp),%eax
  801f45:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801f48:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801f4c:	75 21                	jne    801f6f <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801f4e:	a1 20 30 80 00       	mov    0x803020,%eax
  801f53:	8b 00                	mov    (%eax),%eax
  801f55:	ff 75 0c             	pushl  0xc(%ebp)
  801f58:	50                   	push   %eax
  801f59:	68 94 2d 80 00       	push   $0x802d94
  801f5e:	6a 7c                	push   $0x7c
  801f60:	e8 db e8 ff ff       	call   800840 <cprintf_colored>
  801f65:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f68:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f6d:	eb 5a                	jmp    801fc9 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801f6f:	a1 20 30 80 00       	mov    0x803020,%eax
  801f74:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801f7a:	83 f8 20             	cmp    $0x20,%eax
  801f7d:	75 21                	jne    801fa0 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801f7f:	a1 20 30 80 00       	mov    0x803020,%eax
  801f84:	8b 00                	mov    (%eax),%eax
  801f86:	83 ec 04             	sub    $0x4,%esp
  801f89:	50                   	push   %eax
  801f8a:	68 d4 2d 80 00       	push   $0x802dd4
  801f8f:	6a 7c                	push   $0x7c
  801f91:	e8 aa e8 ff ff       	call   800840 <cprintf_colored>
  801f96:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801f99:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801f9e:	eb 29                	jmp    801fc9 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801fa0:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801fa4:	83 ec 04             	sub    $0x4,%esp
  801fa7:	50                   	push   %eax
  801fa8:	ff 75 0c             	pushl  0xc(%ebp)
  801fab:	ff 75 08             	pushl  0x8(%ebp)
  801fae:	e8 43 00 00 00       	call   801ff6 <sys_ipc_connect>
  801fb3:	83 c4 10             	add    $0x10,%esp
  801fb6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801fb9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fbd:	79 07                	jns    801fc6 <ipc_connect+0x8a>
  801fbf:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fc4:	eb 03                	jmp    801fc9 <ipc_connect+0x8d>
		return ret;
  801fc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801fc9:	c9                   	leave  
  801fca:	c3                   	ret    

00801fcb <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801fcb:	55                   	push   %ebp
  801fcc:	89 e5                	mov    %esp,%ebp
  801fce:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801fd1:	83 ec 0c             	sub    $0xc,%esp
  801fd4:	ff 75 08             	pushl  0x8(%ebp)
  801fd7:	e8 45 00 00 00       	call   802021 <sys_ipc_disconnect>
  801fdc:	83 c4 10             	add    $0x10,%esp
  801fdf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801fe2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fe6:	79 07                	jns    801fef <ipc_disconnect+0x24>
  801fe8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801fed:	eb 05                	jmp    801ff4 <ipc_disconnect+0x29>
	return 0;
  801fef:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ff4:	c9                   	leave  
  801ff5:	c3                   	ret    

00801ff6 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801ff6:	55                   	push   %ebp
  801ff7:	89 e5                	mov    %esp,%ebp
  801ff9:	83 ec 18             	sub    $0x18,%esp
  801ffc:	8b 45 10             	mov    0x10(%ebp),%eax
  801fff:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  802002:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  802006:	8b 45 0c             	mov    0xc(%ebp),%eax
  802009:	83 ec 08             	sub    $0x8,%esp
  80200c:	6a 00                	push   $0x0
  80200e:	6a 00                	push   $0x0
  802010:	52                   	push   %edx
  802011:	50                   	push   %eax
  802012:	ff 75 08             	pushl  0x8(%ebp)
  802015:	6a 2c                	push   $0x2c
  802017:	e8 dc f6 ff ff       	call   8016f8 <syscall>
  80201c:	83 c4 20             	add    $0x20,%esp
}
  80201f:	c9                   	leave  
  802020:	c3                   	ret    

00802021 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  802021:	55                   	push   %ebp
  802022:	89 e5                	mov    %esp,%ebp
  802024:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  802027:	83 ec 08             	sub    $0x8,%esp
  80202a:	6a 00                	push   $0x0
  80202c:	6a 00                	push   $0x0
  80202e:	6a 00                	push   $0x0
  802030:	6a 00                	push   $0x0
  802032:	ff 75 08             	pushl  0x8(%ebp)
  802035:	6a 2d                	push   $0x2d
  802037:	e8 bc f6 ff ff       	call   8016f8 <syscall>
  80203c:	83 c4 20             	add    $0x20,%esp
}
  80203f:	c9                   	leave  
  802040:	c3                   	ret    

00802041 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  802041:	55                   	push   %ebp
  802042:	89 e5                	mov    %esp,%ebp
  802044:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  802047:	8b 45 08             	mov    0x8(%ebp),%eax
  80204a:	83 ec 08             	sub    $0x8,%esp
  80204d:	6a 00                	push   $0x0
  80204f:	6a 00                	push   $0x0
  802051:	6a 00                	push   $0x0
  802053:	6a 00                	push   $0x0
  802055:	50                   	push   %eax
  802056:	6a 2e                	push   $0x2e
  802058:	e8 9b f6 ff ff       	call   8016f8 <syscall>
  80205d:	83 c4 20             	add    $0x20,%esp
}
  802060:	c9                   	leave  
  802061:	c3                   	ret    

00802062 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  802062:	55                   	push   %ebp
  802063:	89 e5                	mov    %esp,%ebp
  802065:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  802068:	83 ec 08             	sub    $0x8,%esp
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	6a 00                	push   $0x0
  802071:	6a 00                	push   $0x0
  802073:	ff 75 08             	pushl  0x8(%ebp)
  802076:	6a 2f                	push   $0x2f
  802078:	e8 7b f6 ff ff       	call   8016f8 <syscall>
  80207d:	83 c4 20             	add    $0x20,%esp
}
  802080:	c9                   	leave  
  802081:	c3                   	ret    

00802082 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  802082:	55                   	push   %ebp
  802083:	89 e5                	mov    %esp,%ebp
  802085:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  802088:	8b 45 0c             	mov    0xc(%ebp),%eax
  80208b:	83 ec 08             	sub    $0x8,%esp
  80208e:	6a 00                	push   $0x0
  802090:	6a 00                	push   $0x0
  802092:	6a 00                	push   $0x0
  802094:	50                   	push   %eax
  802095:	ff 75 08             	pushl  0x8(%ebp)
  802098:	6a 30                	push   $0x30
  80209a:	e8 59 f6 ff ff       	call   8016f8 <syscall>
  80209f:	83 c4 20             	add    $0x20,%esp
}
  8020a2:	c9                   	leave  
  8020a3:	c3                   	ret    

008020a4 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8020a4:	55                   	push   %ebp
  8020a5:	89 e5                	mov    %esp,%ebp
  8020a7:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8020aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020ad:	83 ec 08             	sub    $0x8,%esp
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	50                   	push   %eax
  8020b7:	ff 75 08             	pushl  0x8(%ebp)
  8020ba:	6a 31                	push   $0x31
  8020bc:	e8 37 f6 ff ff       	call   8016f8 <syscall>
  8020c1:	83 c4 20             	add    $0x20,%esp
}
  8020c4:	c9                   	leave  
  8020c5:	c3                   	ret    

008020c6 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8020c6:	55                   	push   %ebp
  8020c7:	89 e5                	mov    %esp,%ebp
  8020c9:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8020cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020cf:	83 ec 08             	sub    $0x8,%esp
  8020d2:	6a 00                	push   $0x0
  8020d4:	6a 00                	push   $0x0
  8020d6:	6a 00                	push   $0x0
  8020d8:	50                   	push   %eax
  8020d9:	ff 75 08             	pushl  0x8(%ebp)
  8020dc:	6a 32                	push   $0x32
  8020de:	e8 15 f6 ff ff       	call   8016f8 <syscall>
  8020e3:	83 c4 20             	add    $0x20,%esp
}
  8020e6:	c9                   	leave  
  8020e7:	c3                   	ret    

008020e8 <__udivdi3>:
  8020e8:	55                   	push   %ebp
  8020e9:	57                   	push   %edi
  8020ea:	56                   	push   %esi
  8020eb:	53                   	push   %ebx
  8020ec:	83 ec 1c             	sub    $0x1c,%esp
  8020ef:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8020f3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8020f7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020fb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8020ff:	89 ca                	mov    %ecx,%edx
  802101:	89 f8                	mov    %edi,%eax
  802103:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802107:	85 f6                	test   %esi,%esi
  802109:	75 2d                	jne    802138 <__udivdi3+0x50>
  80210b:	39 cf                	cmp    %ecx,%edi
  80210d:	77 65                	ja     802174 <__udivdi3+0x8c>
  80210f:	89 fd                	mov    %edi,%ebp
  802111:	85 ff                	test   %edi,%edi
  802113:	75 0b                	jne    802120 <__udivdi3+0x38>
  802115:	b8 01 00 00 00       	mov    $0x1,%eax
  80211a:	31 d2                	xor    %edx,%edx
  80211c:	f7 f7                	div    %edi
  80211e:	89 c5                	mov    %eax,%ebp
  802120:	31 d2                	xor    %edx,%edx
  802122:	89 c8                	mov    %ecx,%eax
  802124:	f7 f5                	div    %ebp
  802126:	89 c1                	mov    %eax,%ecx
  802128:	89 d8                	mov    %ebx,%eax
  80212a:	f7 f5                	div    %ebp
  80212c:	89 cf                	mov    %ecx,%edi
  80212e:	89 fa                	mov    %edi,%edx
  802130:	83 c4 1c             	add    $0x1c,%esp
  802133:	5b                   	pop    %ebx
  802134:	5e                   	pop    %esi
  802135:	5f                   	pop    %edi
  802136:	5d                   	pop    %ebp
  802137:	c3                   	ret    
  802138:	39 ce                	cmp    %ecx,%esi
  80213a:	77 28                	ja     802164 <__udivdi3+0x7c>
  80213c:	0f bd fe             	bsr    %esi,%edi
  80213f:	83 f7 1f             	xor    $0x1f,%edi
  802142:	75 40                	jne    802184 <__udivdi3+0x9c>
  802144:	39 ce                	cmp    %ecx,%esi
  802146:	72 0a                	jb     802152 <__udivdi3+0x6a>
  802148:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80214c:	0f 87 9e 00 00 00    	ja     8021f0 <__udivdi3+0x108>
  802152:	b8 01 00 00 00       	mov    $0x1,%eax
  802157:	89 fa                	mov    %edi,%edx
  802159:	83 c4 1c             	add    $0x1c,%esp
  80215c:	5b                   	pop    %ebx
  80215d:	5e                   	pop    %esi
  80215e:	5f                   	pop    %edi
  80215f:	5d                   	pop    %ebp
  802160:	c3                   	ret    
  802161:	8d 76 00             	lea    0x0(%esi),%esi
  802164:	31 ff                	xor    %edi,%edi
  802166:	31 c0                	xor    %eax,%eax
  802168:	89 fa                	mov    %edi,%edx
  80216a:	83 c4 1c             	add    $0x1c,%esp
  80216d:	5b                   	pop    %ebx
  80216e:	5e                   	pop    %esi
  80216f:	5f                   	pop    %edi
  802170:	5d                   	pop    %ebp
  802171:	c3                   	ret    
  802172:	66 90                	xchg   %ax,%ax
  802174:	89 d8                	mov    %ebx,%eax
  802176:	f7 f7                	div    %edi
  802178:	31 ff                	xor    %edi,%edi
  80217a:	89 fa                	mov    %edi,%edx
  80217c:	83 c4 1c             	add    $0x1c,%esp
  80217f:	5b                   	pop    %ebx
  802180:	5e                   	pop    %esi
  802181:	5f                   	pop    %edi
  802182:	5d                   	pop    %ebp
  802183:	c3                   	ret    
  802184:	bd 20 00 00 00       	mov    $0x20,%ebp
  802189:	89 eb                	mov    %ebp,%ebx
  80218b:	29 fb                	sub    %edi,%ebx
  80218d:	89 f9                	mov    %edi,%ecx
  80218f:	d3 e6                	shl    %cl,%esi
  802191:	89 c5                	mov    %eax,%ebp
  802193:	88 d9                	mov    %bl,%cl
  802195:	d3 ed                	shr    %cl,%ebp
  802197:	89 e9                	mov    %ebp,%ecx
  802199:	09 f1                	or     %esi,%ecx
  80219b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80219f:	89 f9                	mov    %edi,%ecx
  8021a1:	d3 e0                	shl    %cl,%eax
  8021a3:	89 c5                	mov    %eax,%ebp
  8021a5:	89 d6                	mov    %edx,%esi
  8021a7:	88 d9                	mov    %bl,%cl
  8021a9:	d3 ee                	shr    %cl,%esi
  8021ab:	89 f9                	mov    %edi,%ecx
  8021ad:	d3 e2                	shl    %cl,%edx
  8021af:	8b 44 24 08          	mov    0x8(%esp),%eax
  8021b3:	88 d9                	mov    %bl,%cl
  8021b5:	d3 e8                	shr    %cl,%eax
  8021b7:	09 c2                	or     %eax,%edx
  8021b9:	89 d0                	mov    %edx,%eax
  8021bb:	89 f2                	mov    %esi,%edx
  8021bd:	f7 74 24 0c          	divl   0xc(%esp)
  8021c1:	89 d6                	mov    %edx,%esi
  8021c3:	89 c3                	mov    %eax,%ebx
  8021c5:	f7 e5                	mul    %ebp
  8021c7:	39 d6                	cmp    %edx,%esi
  8021c9:	72 19                	jb     8021e4 <__udivdi3+0xfc>
  8021cb:	74 0b                	je     8021d8 <__udivdi3+0xf0>
  8021cd:	89 d8                	mov    %ebx,%eax
  8021cf:	31 ff                	xor    %edi,%edi
  8021d1:	e9 58 ff ff ff       	jmp    80212e <__udivdi3+0x46>
  8021d6:	66 90                	xchg   %ax,%ax
  8021d8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8021dc:	89 f9                	mov    %edi,%ecx
  8021de:	d3 e2                	shl    %cl,%edx
  8021e0:	39 c2                	cmp    %eax,%edx
  8021e2:	73 e9                	jae    8021cd <__udivdi3+0xe5>
  8021e4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8021e7:	31 ff                	xor    %edi,%edi
  8021e9:	e9 40 ff ff ff       	jmp    80212e <__udivdi3+0x46>
  8021ee:	66 90                	xchg   %ax,%ax
  8021f0:	31 c0                	xor    %eax,%eax
  8021f2:	e9 37 ff ff ff       	jmp    80212e <__udivdi3+0x46>
  8021f7:	90                   	nop

008021f8 <__umoddi3>:
  8021f8:	55                   	push   %ebp
  8021f9:	57                   	push   %edi
  8021fa:	56                   	push   %esi
  8021fb:	53                   	push   %ebx
  8021fc:	83 ec 1c             	sub    $0x1c,%esp
  8021ff:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802203:	8b 74 24 34          	mov    0x34(%esp),%esi
  802207:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80220b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80220f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802213:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802217:	89 f3                	mov    %esi,%ebx
  802219:	89 fa                	mov    %edi,%edx
  80221b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80221f:	89 34 24             	mov    %esi,(%esp)
  802222:	85 c0                	test   %eax,%eax
  802224:	75 1a                	jne    802240 <__umoddi3+0x48>
  802226:	39 f7                	cmp    %esi,%edi
  802228:	0f 86 a2 00 00 00    	jbe    8022d0 <__umoddi3+0xd8>
  80222e:	89 c8                	mov    %ecx,%eax
  802230:	89 f2                	mov    %esi,%edx
  802232:	f7 f7                	div    %edi
  802234:	89 d0                	mov    %edx,%eax
  802236:	31 d2                	xor    %edx,%edx
  802238:	83 c4 1c             	add    $0x1c,%esp
  80223b:	5b                   	pop    %ebx
  80223c:	5e                   	pop    %esi
  80223d:	5f                   	pop    %edi
  80223e:	5d                   	pop    %ebp
  80223f:	c3                   	ret    
  802240:	39 f0                	cmp    %esi,%eax
  802242:	0f 87 ac 00 00 00    	ja     8022f4 <__umoddi3+0xfc>
  802248:	0f bd e8             	bsr    %eax,%ebp
  80224b:	83 f5 1f             	xor    $0x1f,%ebp
  80224e:	0f 84 ac 00 00 00    	je     802300 <__umoddi3+0x108>
  802254:	bf 20 00 00 00       	mov    $0x20,%edi
  802259:	29 ef                	sub    %ebp,%edi
  80225b:	89 fe                	mov    %edi,%esi
  80225d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802261:	89 e9                	mov    %ebp,%ecx
  802263:	d3 e0                	shl    %cl,%eax
  802265:	89 d7                	mov    %edx,%edi
  802267:	89 f1                	mov    %esi,%ecx
  802269:	d3 ef                	shr    %cl,%edi
  80226b:	09 c7                	or     %eax,%edi
  80226d:	89 e9                	mov    %ebp,%ecx
  80226f:	d3 e2                	shl    %cl,%edx
  802271:	89 14 24             	mov    %edx,(%esp)
  802274:	89 d8                	mov    %ebx,%eax
  802276:	d3 e0                	shl    %cl,%eax
  802278:	89 c2                	mov    %eax,%edx
  80227a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80227e:	d3 e0                	shl    %cl,%eax
  802280:	89 44 24 04          	mov    %eax,0x4(%esp)
  802284:	8b 44 24 08          	mov    0x8(%esp),%eax
  802288:	89 f1                	mov    %esi,%ecx
  80228a:	d3 e8                	shr    %cl,%eax
  80228c:	09 d0                	or     %edx,%eax
  80228e:	d3 eb                	shr    %cl,%ebx
  802290:	89 da                	mov    %ebx,%edx
  802292:	f7 f7                	div    %edi
  802294:	89 d3                	mov    %edx,%ebx
  802296:	f7 24 24             	mull   (%esp)
  802299:	89 c6                	mov    %eax,%esi
  80229b:	89 d1                	mov    %edx,%ecx
  80229d:	39 d3                	cmp    %edx,%ebx
  80229f:	0f 82 87 00 00 00    	jb     80232c <__umoddi3+0x134>
  8022a5:	0f 84 91 00 00 00    	je     80233c <__umoddi3+0x144>
  8022ab:	8b 54 24 04          	mov    0x4(%esp),%edx
  8022af:	29 f2                	sub    %esi,%edx
  8022b1:	19 cb                	sbb    %ecx,%ebx
  8022b3:	89 d8                	mov    %ebx,%eax
  8022b5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8022b9:	d3 e0                	shl    %cl,%eax
  8022bb:	89 e9                	mov    %ebp,%ecx
  8022bd:	d3 ea                	shr    %cl,%edx
  8022bf:	09 d0                	or     %edx,%eax
  8022c1:	89 e9                	mov    %ebp,%ecx
  8022c3:	d3 eb                	shr    %cl,%ebx
  8022c5:	89 da                	mov    %ebx,%edx
  8022c7:	83 c4 1c             	add    $0x1c,%esp
  8022ca:	5b                   	pop    %ebx
  8022cb:	5e                   	pop    %esi
  8022cc:	5f                   	pop    %edi
  8022cd:	5d                   	pop    %ebp
  8022ce:	c3                   	ret    
  8022cf:	90                   	nop
  8022d0:	89 fd                	mov    %edi,%ebp
  8022d2:	85 ff                	test   %edi,%edi
  8022d4:	75 0b                	jne    8022e1 <__umoddi3+0xe9>
  8022d6:	b8 01 00 00 00       	mov    $0x1,%eax
  8022db:	31 d2                	xor    %edx,%edx
  8022dd:	f7 f7                	div    %edi
  8022df:	89 c5                	mov    %eax,%ebp
  8022e1:	89 f0                	mov    %esi,%eax
  8022e3:	31 d2                	xor    %edx,%edx
  8022e5:	f7 f5                	div    %ebp
  8022e7:	89 c8                	mov    %ecx,%eax
  8022e9:	f7 f5                	div    %ebp
  8022eb:	89 d0                	mov    %edx,%eax
  8022ed:	e9 44 ff ff ff       	jmp    802236 <__umoddi3+0x3e>
  8022f2:	66 90                	xchg   %ax,%ax
  8022f4:	89 c8                	mov    %ecx,%eax
  8022f6:	89 f2                	mov    %esi,%edx
  8022f8:	83 c4 1c             	add    $0x1c,%esp
  8022fb:	5b                   	pop    %ebx
  8022fc:	5e                   	pop    %esi
  8022fd:	5f                   	pop    %edi
  8022fe:	5d                   	pop    %ebp
  8022ff:	c3                   	ret    
  802300:	3b 04 24             	cmp    (%esp),%eax
  802303:	72 06                	jb     80230b <__umoddi3+0x113>
  802305:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802309:	77 0f                	ja     80231a <__umoddi3+0x122>
  80230b:	89 f2                	mov    %esi,%edx
  80230d:	29 f9                	sub    %edi,%ecx
  80230f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802313:	89 14 24             	mov    %edx,(%esp)
  802316:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80231a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80231e:	8b 14 24             	mov    (%esp),%edx
  802321:	83 c4 1c             	add    $0x1c,%esp
  802324:	5b                   	pop    %ebx
  802325:	5e                   	pop    %esi
  802326:	5f                   	pop    %edi
  802327:	5d                   	pop    %ebp
  802328:	c3                   	ret    
  802329:	8d 76 00             	lea    0x0(%esi),%esi
  80232c:	2b 04 24             	sub    (%esp),%eax
  80232f:	19 fa                	sbb    %edi,%edx
  802331:	89 d1                	mov    %edx,%ecx
  802333:	89 c6                	mov    %eax,%esi
  802335:	e9 71 ff ff ff       	jmp    8022ab <__umoddi3+0xb3>
  80233a:	66 90                	xchg   %ax,%ax
  80233c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802340:	72 ea                	jb     80232c <__umoddi3+0x134>
  802342:	89 d9                	mov    %ebx,%ecx
  802344:	e9 62 ff ff ff       	jmp    8022ab <__umoddi3+0xb3>
