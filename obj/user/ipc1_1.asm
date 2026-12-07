
obj/user/ipc1_1:     file format elf32-i386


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
  800031:	e8 4d 02 00 00       	call   800283 <libmain>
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
  80004b:	e8 f1 19 00 00       	call   801a41 <rsttst>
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
  800064:	e8 92 13 00 00       	call   8013fb <ltostr>
  800069:	83 c4 10             	add    $0x10,%esp

	//Load Sender & Receiver
	cprintf_colored(TEXT_cyan, "%~\n1. Load Sender & Receiver\n") ;
  80006c:	83 ec 08             	sub    $0x8,%esp
  80006f:	68 60 22 80 00       	push   $0x802260
  800074:	6a 03                	push   $0x3
  800076:	e8 7f 07 00 00       	call   8007fa <cprintf_colored>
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
  8000a2:	68 7e 22 80 00       	push   $0x80227e
  8000a7:	e8 7f 18 00 00       	call   80192b <sys_create_env>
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
  8000d6:	68 8b 22 80 00       	push   $0x80228b
  8000db:	e8 4b 18 00 00       	call   80192b <sys_create_env>
  8000e0:	83 c4 10             	add    $0x10,%esp
  8000e3:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if (envIdSender == E_ENV_CREATION_ERROR || envIdReceiver == E_ENV_CREATION_ERROR)
  8000e6:	83 7d f0 ee          	cmpl   $0xffffffee,-0x10(%ebp)
  8000ea:	74 06                	je     8000f2 <_main+0xba>
  8000ec:	83 7d ec ee          	cmpl   $0xffffffee,-0x14(%ebp)
  8000f0:	75 14                	jne    800106 <_main+0xce>
		panic("NO AVAILABLE ENVs...");
  8000f2:	83 ec 04             	sub    $0x4,%esp
  8000f5:	68 9a 22 80 00       	push   $0x80229a
  8000fa:	6a 1b                	push   $0x1b
  8000fc:	68 af 22 80 00       	push   $0x8022af
  800101:	e8 f9 03 00 00       	call   8004ff <_panic>

	//Send receiverID to the sender before starting it [non-blocking]
	cprintf_colored(TEXT_cyan, "%~\n2. Send receiverID to the sender before starting it [non-blocking]\n") ;
  800106:	83 ec 08             	sub    $0x8,%esp
  800109:	68 c0 22 80 00       	push   $0x8022c0
  80010e:	6a 03                	push   $0x3
  800110:	e8 e5 06 00 00       	call   8007fa <cprintf_colored>
  800115:	83 c4 10             	add    $0x10,%esp
	char receiverID[NAMELEN];
	ltostr(envIdReceiver, receiverID);
  800118:	83 ec 08             	sub    $0x8,%esp
  80011b:	8d 85 68 ff ff ff    	lea    -0x98(%ebp),%eax
  800121:	50                   	push   %eax
  800122:	ff 75 ec             	pushl  -0x14(%ebp)
  800125:	e8 d1 12 00 00       	call   8013fb <ltostr>
  80012a:	83 c4 10             	add    $0x10,%esp
	struct Message msg1 ;
	ret = ipc_create_data_message((uint8*)receiverID, strlen(receiverID), &msg1);
  80012d:	83 ec 0c             	sub    $0xc,%esp
  800130:	8d 85 68 ff ff ff    	lea    -0x98(%ebp),%eax
  800136:	50                   	push   %eax
  800137:	e8 6a 0d 00 00       	call   800ea6 <strlen>
  80013c:	83 c4 10             	add    $0x10,%esp
  80013f:	0f b7 c0             	movzwl %ax,%eax
  800142:	83 ec 04             	sub    $0x4,%esp
  800145:	8d 95 d5 fe ff ff    	lea    -0x12b(%ebp),%edx
  80014b:	52                   	push   %edx
  80014c:	50                   	push   %eax
  80014d:	8d 85 68 ff ff ff    	lea    -0x98(%ebp),%eax
  800153:	50                   	push   %eax
  800154:	e8 cc 1a 00 00       	call   801c25 <ipc_create_data_message>
  800159:	83 c4 10             	add    $0x10,%esp
  80015c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if (ret != 0)
  80015f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800163:	74 14                	je     800179 <_main+0x141>
		panic("Failed to create the message");
  800165:	83 ec 04             	sub    $0x4,%esp
  800168:	68 07 23 80 00       	push   $0x802307
  80016d:	6a 24                	push   $0x24
  80016f:	68 af 22 80 00       	push   $0x8022af
  800174:	e8 86 03 00 00       	call   8004ff <_panic>
	msg1.senderID = envID;
  800179:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80017c:	89 85 d5 fe ff ff    	mov    %eax,-0x12b(%ebp)
	msg1.receiverID = envIdSender;
  800182:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800185:	89 85 d9 fe ff ff    	mov    %eax,-0x127(%ebp)
	{
		ret = ipc_send(0, &msg1);
  80018b:	83 ec 08             	sub    $0x8,%esp
  80018e:	8d 85 d5 fe ff ff    	lea    -0x12b(%ebp),%eax
  800194:	50                   	push   %eax
  800195:	6a 00                	push   $0x0
  800197:	e8 06 1b 00 00       	call   801ca2 <ipc_send>
  80019c:	83 c4 10             	add    $0x10,%esp
  80019f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (ret != 0)
  8001a2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001a6:	74 14                	je     8001bc <_main+0x184>
			panic("Failed to send the message");
  8001a8:	83 ec 04             	sub    $0x4,%esp
  8001ab:	68 24 23 80 00       	push   $0x802324
  8001b0:	6a 2a                	push   $0x2a
  8001b2:	68 af 22 80 00       	push   $0x8022af
  8001b7:	e8 43 03 00 00       	call   8004ff <_panic>
	}

	//Run Sender

	//Wait until the sender send message(s) to receiver (non-blocking)
	cprintf_colored(TEXT_cyan, "%~\n3. Wait until the sender send message(s) to receiver (non-blocking)\n") ;
  8001bc:	83 ec 08             	sub    $0x8,%esp
  8001bf:	68 40 23 80 00       	push   $0x802340
  8001c4:	6a 03                	push   $0x3
  8001c6:	e8 2f 06 00 00       	call   8007fa <cprintf_colored>
  8001cb:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdSender);
  8001ce:	83 ec 0c             	sub    $0xc,%esp
  8001d1:	ff 75 f0             	pushl  -0x10(%ebp)
  8001d4:	e8 70 17 00 00       	call   801949 <sys_run_env>
  8001d9:	83 c4 10             	add    $0x10,%esp
	while (gettst() != 1);
  8001dc:	90                   	nop
  8001dd:	e8 d9 18 00 00       	call   801abb <gettst>
  8001e2:	83 f8 01             	cmp    $0x1,%eax
  8001e5:	75 f6                	jne    8001dd <_main+0x1a5>

	//Send a NULL message to the receiver
	cprintf_colored(TEXT_cyan, "%~\n4. Send a NULL message to the receiver\n") ;
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	68 88 23 80 00       	push   $0x802388
  8001ef:	6a 03                	push   $0x3
  8001f1:	e8 04 06 00 00       	call   8007fa <cprintf_colored>
  8001f6:	83 c4 10             	add    $0x10,%esp
	struct Message msg2 ;
	msg2.type = MSG_NULL ;
  8001f9:	c6 85 4a fe ff ff 02 	movb   $0x2,-0x1b6(%ebp)
	msg2.senderID = envID;
  800200:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800203:	89 85 42 fe ff ff    	mov    %eax,-0x1be(%ebp)
	msg2.receiverID = envIdReceiver;
  800209:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80020c:	89 85 46 fe ff ff    	mov    %eax,-0x1ba(%ebp)
	{
		ret = ipc_send(0, &msg2);
  800212:	83 ec 08             	sub    $0x8,%esp
  800215:	8d 85 42 fe ff ff    	lea    -0x1be(%ebp),%eax
  80021b:	50                   	push   %eax
  80021c:	6a 00                	push   $0x0
  80021e:	e8 7f 1a 00 00       	call   801ca2 <ipc_send>
  800223:	83 c4 10             	add    $0x10,%esp
  800226:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (ret != 0)
  800229:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80022d:	74 14                	je     800243 <_main+0x20b>
			panic("Failed to send the message");
  80022f:	83 ec 04             	sub    $0x4,%esp
  800232:	68 24 23 80 00       	push   $0x802324
  800237:	6a 3d                	push   $0x3d
  800239:	68 af 22 80 00       	push   $0x8022af
  80023e:	e8 bc 02 00 00       	call   8004ff <_panic>
	}

	//Run Receiver
	//Wait until acknowledgment from the receiver
	cprintf_colored(TEXT_cyan, "%~\n5. Wait until acknowledgment from the receiver\n") ;
  800243:	83 ec 08             	sub    $0x8,%esp
  800246:	68 b4 23 80 00       	push   $0x8023b4
  80024b:	6a 03                	push   $0x3
  80024d:	e8 a8 05 00 00       	call   8007fa <cprintf_colored>
  800252:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdReceiver);
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	ff 75 ec             	pushl  -0x14(%ebp)
  80025b:	e8 e9 16 00 00       	call   801949 <sys_run_env>
  800260:	83 c4 10             	add    $0x10,%esp
	while (gettst() != 2);
  800263:	90                   	nop
  800264:	e8 52 18 00 00       	call   801abb <gettst>
  800269:	83 f8 02             	cmp    $0x2,%eax
  80026c:	75 f6                	jne    800264 <_main+0x22c>

	cprintf_colored(TEXT_light_green, "Congratulations!! IPC#1 1-1 non-blocking model is completed successfully!!\n\n\n");
  80026e:	83 ec 08             	sub    $0x8,%esp
  800271:	68 e8 23 80 00       	push   $0x8023e8
  800276:	6a 0a                	push   $0xa
  800278:	e8 7d 05 00 00       	call   8007fa <cprintf_colored>
  80027d:	83 c4 10             	add    $0x10,%esp

}
  800280:	90                   	nop
  800281:	c9                   	leave  
  800282:	c3                   	ret    

00800283 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800283:	55                   	push   %ebp
  800284:	89 e5                	mov    %esp,%ebp
  800286:	57                   	push   %edi
  800287:	56                   	push   %esi
  800288:	53                   	push   %ebx
  800289:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80028f:	e8 05 17 00 00       	call   801999 <sys_getenvindex>
  800294:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800297:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80029a:	89 d0                	mov    %edx,%eax
  80029c:	c1 e0 03             	shl    $0x3,%eax
  80029f:	01 d0                	add    %edx,%eax
  8002a1:	c1 e0 06             	shl    $0x6,%eax
  8002a4:	01 d0                	add    %edx,%eax
  8002a6:	c1 e0 03             	shl    $0x3,%eax
  8002a9:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002ae:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002b3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b8:	8a 40 10             	mov    0x10(%eax),%al
  8002bb:	84 c0                	test   %al,%al
  8002bd:	74 0d                	je     8002cc <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002bf:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c4:	83 c0 10             	add    $0x10,%eax
  8002c7:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002cc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002d0:	7e 0a                	jle    8002dc <libmain+0x59>
		binaryname = argv[0];
  8002d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d5:	8b 00                	mov    (%eax),%eax
  8002d7:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8002dc:	83 ec 08             	sub    $0x8,%esp
  8002df:	ff 75 0c             	pushl  0xc(%ebp)
  8002e2:	ff 75 08             	pushl  0x8(%ebp)
  8002e5:	e8 4e fd ff ff       	call   800038 <_main>
  8002ea:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002ed:	a1 00 30 80 00       	mov    0x803000,%eax
  8002f2:	85 c0                	test   %eax,%eax
  8002f4:	0f 84 d3 01 00 00    	je     8004cd <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002fa:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800300:	bb b3 25 80 00       	mov    $0x8025b3,%ebx
  800305:	ba 0e 00 00 00       	mov    $0xe,%edx
  80030a:	89 c7                	mov    %eax,%edi
  80030c:	89 de                	mov    %ebx,%esi
  80030e:	89 d1                	mov    %edx,%ecx
  800310:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800312:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800318:	b9 56 00 00 00       	mov    $0x56,%ecx
  80031d:	b0 00                	mov    $0x0,%al
  80031f:	89 d7                	mov    %edx,%edi
  800321:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800323:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80032a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80032d:	83 ec 08             	sub    $0x8,%esp
  800330:	50                   	push   %eax
  800331:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800337:	50                   	push   %eax
  800338:	e8 5c 18 00 00       	call   801b99 <sys_utilities>
  80033d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800340:	e8 dc 13 00 00       	call   801721 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800345:	83 ec 0c             	sub    $0xc,%esp
  800348:	68 50 24 80 00       	push   $0x802450
  80034d:	e8 7b 04 00 00       	call   8007cd <cprintf>
  800352:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800355:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800358:	85 c0                	test   %eax,%eax
  80035a:	74 58                	je     8003b4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80035c:	e8 56 18 00 00       	call   801bb7 <sys_get_optimal_num_faults>
  800361:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800364:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80036a:	bb 17 26 80 00       	mov    $0x802617,%ebx
  80036f:	ba 11 00 00 00       	mov    $0x11,%edx
  800374:	89 c7                	mov    %eax,%edi
  800376:	89 de                	mov    %ebx,%esi
  800378:	89 d1                	mov    %edx,%ecx
  80037a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80037c:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80037f:	b9 53 00 00 00       	mov    $0x53,%ecx
  800384:	b0 00                	mov    $0x0,%al
  800386:	89 d7                	mov    %edx,%edi
  800388:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80038a:	83 ec 08             	sub    $0x8,%esp
  80038d:	ff 75 dc             	pushl  -0x24(%ebp)
  800390:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800396:	50                   	push   %eax
  800397:	e8 fd 17 00 00       	call   801b99 <sys_utilities>
  80039c:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80039f:	83 ec 08             	sub    $0x8,%esp
  8003a2:	ff 75 dc             	pushl  -0x24(%ebp)
  8003a5:	68 78 24 80 00       	push   $0x802478
  8003aa:	e8 1e 04 00 00       	call   8007cd <cprintf>
  8003af:	83 c4 10             	add    $0x10,%esp
  8003b2:	eb 59                	jmp    80040d <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003b4:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b9:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003bf:	a1 20 30 80 00       	mov    0x803020,%eax
  8003c4:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003ca:	83 ec 04             	sub    $0x4,%esp
  8003cd:	52                   	push   %edx
  8003ce:	50                   	push   %eax
  8003cf:	68 9c 24 80 00       	push   $0x80249c
  8003d4:	e8 f4 03 00 00       	call   8007cd <cprintf>
  8003d9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e1:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8003e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ec:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8003f2:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f7:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8003fd:	51                   	push   %ecx
  8003fe:	52                   	push   %edx
  8003ff:	50                   	push   %eax
  800400:	68 c8 24 80 00       	push   $0x8024c8
  800405:	e8 c3 03 00 00       	call   8007cd <cprintf>
  80040a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80040d:	a1 20 30 80 00       	mov    0x803020,%eax
  800412:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800418:	83 ec 08             	sub    $0x8,%esp
  80041b:	50                   	push   %eax
  80041c:	68 25 25 80 00       	push   $0x802525
  800421:	e8 a7 03 00 00       	call   8007cd <cprintf>
  800426:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800429:	83 ec 0c             	sub    $0xc,%esp
  80042c:	68 3e 25 80 00       	push   $0x80253e
  800431:	e8 97 03 00 00       	call   8007cd <cprintf>
  800436:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800439:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800440:	eb 28                	jmp    80046a <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800442:	a1 20 30 80 00       	mov    0x803020,%eax
  800447:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80044a:	81 c2 74 04 00 00    	add    $0x474,%edx
  800450:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800453:	83 ec 04             	sub    $0x4,%esp
  800456:	50                   	push   %eax
  800457:	ff 75 e4             	pushl  -0x1c(%ebp)
  80045a:	68 5a 25 80 00       	push   $0x80255a
  80045f:	e8 69 03 00 00       	call   8007cd <cprintf>
  800464:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800467:	ff 45 e4             	incl   -0x1c(%ebp)
  80046a:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80046e:	7e d2                	jle    800442 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800470:	83 ec 0c             	sub    $0xc,%esp
  800473:	68 69 25 80 00       	push   $0x802569
  800478:	e8 50 03 00 00       	call   8007cd <cprintf>
  80047d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800480:	a1 20 30 80 00       	mov    0x803020,%eax
  800485:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80048b:	83 ec 08             	sub    $0x8,%esp
  80048e:	50                   	push   %eax
  80048f:	68 70 25 80 00       	push   $0x802570
  800494:	e8 34 03 00 00       	call   8007cd <cprintf>
  800499:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80049c:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a1:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004a7:	83 ec 08             	sub    $0x8,%esp
  8004aa:	50                   	push   %eax
  8004ab:	68 90 25 80 00       	push   $0x802590
  8004b0:	e8 18 03 00 00       	call   8007cd <cprintf>
  8004b5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004b8:	83 ec 0c             	sub    $0xc,%esp
  8004bb:	68 50 24 80 00       	push   $0x802450
  8004c0:	e8 08 03 00 00       	call   8007cd <cprintf>
  8004c5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004c8:	e8 6e 12 00 00       	call   80173b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004cd:	e8 1f 00 00 00       	call   8004f1 <exit>
}
  8004d2:	90                   	nop
  8004d3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004d6:	5b                   	pop    %ebx
  8004d7:	5e                   	pop    %esi
  8004d8:	5f                   	pop    %edi
  8004d9:	5d                   	pop    %ebp
  8004da:	c3                   	ret    

008004db <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004db:	55                   	push   %ebp
  8004dc:	89 e5                	mov    %esp,%ebp
  8004de:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004e1:	83 ec 0c             	sub    $0xc,%esp
  8004e4:	6a 00                	push   $0x0
  8004e6:	e8 7a 14 00 00       	call   801965 <sys_destroy_env>
  8004eb:	83 c4 10             	add    $0x10,%esp
}
  8004ee:	90                   	nop
  8004ef:	c9                   	leave  
  8004f0:	c3                   	ret    

008004f1 <exit>:

void
exit(void)
{
  8004f1:	55                   	push   %ebp
  8004f2:	89 e5                	mov    %esp,%ebp
  8004f4:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004f7:	e8 cf 14 00 00       	call   8019cb <sys_exit_env>
}
  8004fc:	90                   	nop
  8004fd:	c9                   	leave  
  8004fe:	c3                   	ret    

008004ff <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004ff:	55                   	push   %ebp
  800500:	89 e5                	mov    %esp,%ebp
  800502:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800505:	8d 45 10             	lea    0x10(%ebp),%eax
  800508:	83 c0 04             	add    $0x4,%eax
  80050b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80050e:	a1 28 31 80 00       	mov    0x803128,%eax
  800513:	85 c0                	test   %eax,%eax
  800515:	74 16                	je     80052d <_panic+0x2e>
		cprintf("%s: ", argv0);
  800517:	a1 28 31 80 00       	mov    0x803128,%eax
  80051c:	83 ec 08             	sub    $0x8,%esp
  80051f:	50                   	push   %eax
  800520:	68 7c 26 80 00       	push   $0x80267c
  800525:	e8 a3 02 00 00       	call   8007cd <cprintf>
  80052a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80052d:	a1 04 30 80 00       	mov    0x803004,%eax
  800532:	83 ec 0c             	sub    $0xc,%esp
  800535:	ff 75 0c             	pushl  0xc(%ebp)
  800538:	ff 75 08             	pushl  0x8(%ebp)
  80053b:	50                   	push   %eax
  80053c:	68 84 26 80 00       	push   $0x802684
  800541:	6a 74                	push   $0x74
  800543:	e8 b2 02 00 00       	call   8007fa <cprintf_colored>
  800548:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80054b:	8b 45 10             	mov    0x10(%ebp),%eax
  80054e:	83 ec 08             	sub    $0x8,%esp
  800551:	ff 75 f4             	pushl  -0xc(%ebp)
  800554:	50                   	push   %eax
  800555:	e8 04 02 00 00       	call   80075e <vcprintf>
  80055a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80055d:	83 ec 08             	sub    $0x8,%esp
  800560:	6a 00                	push   $0x0
  800562:	68 ac 26 80 00       	push   $0x8026ac
  800567:	e8 f2 01 00 00       	call   80075e <vcprintf>
  80056c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80056f:	e8 7d ff ff ff       	call   8004f1 <exit>

	// should not return here
	while (1) ;
  800574:	eb fe                	jmp    800574 <_panic+0x75>

00800576 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800576:	55                   	push   %ebp
  800577:	89 e5                	mov    %esp,%ebp
  800579:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80057c:	a1 20 30 80 00       	mov    0x803020,%eax
  800581:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800587:	8b 45 0c             	mov    0xc(%ebp),%eax
  80058a:	39 c2                	cmp    %eax,%edx
  80058c:	74 14                	je     8005a2 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80058e:	83 ec 04             	sub    $0x4,%esp
  800591:	68 b0 26 80 00       	push   $0x8026b0
  800596:	6a 26                	push   $0x26
  800598:	68 fc 26 80 00       	push   $0x8026fc
  80059d:	e8 5d ff ff ff       	call   8004ff <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005a2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005a9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005b0:	e9 c5 00 00 00       	jmp    80067a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c2:	01 d0                	add    %edx,%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	85 c0                	test   %eax,%eax
  8005c8:	75 08                	jne    8005d2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005ca:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005cd:	e9 a5 00 00 00       	jmp    800677 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005d2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005d9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005e0:	eb 69                	jmp    80064b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005e2:	a1 20 30 80 00       	mov    0x803020,%eax
  8005e7:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005ed:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005f0:	89 d0                	mov    %edx,%eax
  8005f2:	01 c0                	add    %eax,%eax
  8005f4:	01 d0                	add    %edx,%eax
  8005f6:	c1 e0 03             	shl    $0x3,%eax
  8005f9:	01 c8                	add    %ecx,%eax
  8005fb:	8a 40 04             	mov    0x4(%eax),%al
  8005fe:	84 c0                	test   %al,%al
  800600:	75 46                	jne    800648 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800602:	a1 20 30 80 00       	mov    0x803020,%eax
  800607:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80060d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800610:	89 d0                	mov    %edx,%eax
  800612:	01 c0                	add    %eax,%eax
  800614:	01 d0                	add    %edx,%eax
  800616:	c1 e0 03             	shl    $0x3,%eax
  800619:	01 c8                	add    %ecx,%eax
  80061b:	8b 00                	mov    (%eax),%eax
  80061d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800620:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800623:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800628:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80062a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80062d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800634:	8b 45 08             	mov    0x8(%ebp),%eax
  800637:	01 c8                	add    %ecx,%eax
  800639:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80063b:	39 c2                	cmp    %eax,%edx
  80063d:	75 09                	jne    800648 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80063f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800646:	eb 15                	jmp    80065d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800648:	ff 45 e8             	incl   -0x18(%ebp)
  80064b:	a1 20 30 80 00       	mov    0x803020,%eax
  800650:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800656:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800659:	39 c2                	cmp    %eax,%edx
  80065b:	77 85                	ja     8005e2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80065d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800661:	75 14                	jne    800677 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800663:	83 ec 04             	sub    $0x4,%esp
  800666:	68 08 27 80 00       	push   $0x802708
  80066b:	6a 3a                	push   $0x3a
  80066d:	68 fc 26 80 00       	push   $0x8026fc
  800672:	e8 88 fe ff ff       	call   8004ff <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800677:	ff 45 f0             	incl   -0x10(%ebp)
  80067a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80067d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800680:	0f 8c 2f ff ff ff    	jl     8005b5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800686:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80068d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800694:	eb 26                	jmp    8006bc <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800696:	a1 20 30 80 00       	mov    0x803020,%eax
  80069b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006a1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006a4:	89 d0                	mov    %edx,%eax
  8006a6:	01 c0                	add    %eax,%eax
  8006a8:	01 d0                	add    %edx,%eax
  8006aa:	c1 e0 03             	shl    $0x3,%eax
  8006ad:	01 c8                	add    %ecx,%eax
  8006af:	8a 40 04             	mov    0x4(%eax),%al
  8006b2:	3c 01                	cmp    $0x1,%al
  8006b4:	75 03                	jne    8006b9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006b6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006b9:	ff 45 e0             	incl   -0x20(%ebp)
  8006bc:	a1 20 30 80 00       	mov    0x803020,%eax
  8006c1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006ca:	39 c2                	cmp    %eax,%edx
  8006cc:	77 c8                	ja     800696 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006d1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006d4:	74 14                	je     8006ea <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006d6:	83 ec 04             	sub    $0x4,%esp
  8006d9:	68 5c 27 80 00       	push   $0x80275c
  8006de:	6a 44                	push   $0x44
  8006e0:	68 fc 26 80 00       	push   $0x8026fc
  8006e5:	e8 15 fe ff ff       	call   8004ff <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006ea:	90                   	nop
  8006eb:	c9                   	leave  
  8006ec:	c3                   	ret    

008006ed <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006ed:	55                   	push   %ebp
  8006ee:	89 e5                	mov    %esp,%ebp
  8006f0:	53                   	push   %ebx
  8006f1:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006f7:	8b 00                	mov    (%eax),%eax
  8006f9:	8d 48 01             	lea    0x1(%eax),%ecx
  8006fc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006ff:	89 0a                	mov    %ecx,(%edx)
  800701:	8b 55 08             	mov    0x8(%ebp),%edx
  800704:	88 d1                	mov    %dl,%cl
  800706:	8b 55 0c             	mov    0xc(%ebp),%edx
  800709:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80070d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800710:	8b 00                	mov    (%eax),%eax
  800712:	3d ff 00 00 00       	cmp    $0xff,%eax
  800717:	75 30                	jne    800749 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800719:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80071f:	a0 40 30 80 00       	mov    0x803040,%al
  800724:	0f b6 c0             	movzbl %al,%eax
  800727:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80072a:	8b 09                	mov    (%ecx),%ecx
  80072c:	89 cb                	mov    %ecx,%ebx
  80072e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800731:	83 c1 08             	add    $0x8,%ecx
  800734:	52                   	push   %edx
  800735:	50                   	push   %eax
  800736:	53                   	push   %ebx
  800737:	51                   	push   %ecx
  800738:	e8 a0 0f 00 00       	call   8016dd <sys_cputs>
  80073d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800740:	8b 45 0c             	mov    0xc(%ebp),%eax
  800743:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800749:	8b 45 0c             	mov    0xc(%ebp),%eax
  80074c:	8b 40 04             	mov    0x4(%eax),%eax
  80074f:	8d 50 01             	lea    0x1(%eax),%edx
  800752:	8b 45 0c             	mov    0xc(%ebp),%eax
  800755:	89 50 04             	mov    %edx,0x4(%eax)
}
  800758:	90                   	nop
  800759:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80075c:	c9                   	leave  
  80075d:	c3                   	ret    

0080075e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80075e:	55                   	push   %ebp
  80075f:	89 e5                	mov    %esp,%ebp
  800761:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800767:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80076e:	00 00 00 
	b.cnt = 0;
  800771:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800778:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80077b:	ff 75 0c             	pushl  0xc(%ebp)
  80077e:	ff 75 08             	pushl  0x8(%ebp)
  800781:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800787:	50                   	push   %eax
  800788:	68 ed 06 80 00       	push   $0x8006ed
  80078d:	e8 5a 02 00 00       	call   8009ec <vprintfmt>
  800792:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800795:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80079b:	a0 40 30 80 00       	mov    0x803040,%al
  8007a0:	0f b6 c0             	movzbl %al,%eax
  8007a3:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007a9:	52                   	push   %edx
  8007aa:	50                   	push   %eax
  8007ab:	51                   	push   %ecx
  8007ac:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007b2:	83 c0 08             	add    $0x8,%eax
  8007b5:	50                   	push   %eax
  8007b6:	e8 22 0f 00 00       	call   8016dd <sys_cputs>
  8007bb:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007be:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007c5:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007cb:	c9                   	leave  
  8007cc:	c3                   	ret    

008007cd <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007cd:	55                   	push   %ebp
  8007ce:	89 e5                	mov    %esp,%ebp
  8007d0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007d3:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007da:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e3:	83 ec 08             	sub    $0x8,%esp
  8007e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8007e9:	50                   	push   %eax
  8007ea:	e8 6f ff ff ff       	call   80075e <vcprintf>
  8007ef:	83 c4 10             	add    $0x10,%esp
  8007f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007f8:	c9                   	leave  
  8007f9:	c3                   	ret    

008007fa <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007fa:	55                   	push   %ebp
  8007fb:	89 e5                	mov    %esp,%ebp
  8007fd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800800:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800807:	8b 45 08             	mov    0x8(%ebp),%eax
  80080a:	c1 e0 08             	shl    $0x8,%eax
  80080d:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800812:	8d 45 0c             	lea    0xc(%ebp),%eax
  800815:	83 c0 04             	add    $0x4,%eax
  800818:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80081b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80081e:	83 ec 08             	sub    $0x8,%esp
  800821:	ff 75 f4             	pushl  -0xc(%ebp)
  800824:	50                   	push   %eax
  800825:	e8 34 ff ff ff       	call   80075e <vcprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
  80082d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800830:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800837:	07 00 00 

	return cnt;
  80083a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80083d:	c9                   	leave  
  80083e:	c3                   	ret    

0080083f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80083f:	55                   	push   %ebp
  800840:	89 e5                	mov    %esp,%ebp
  800842:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800845:	e8 d7 0e 00 00       	call   801721 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80084a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80084d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800850:	8b 45 08             	mov    0x8(%ebp),%eax
  800853:	83 ec 08             	sub    $0x8,%esp
  800856:	ff 75 f4             	pushl  -0xc(%ebp)
  800859:	50                   	push   %eax
  80085a:	e8 ff fe ff ff       	call   80075e <vcprintf>
  80085f:	83 c4 10             	add    $0x10,%esp
  800862:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800865:	e8 d1 0e 00 00       	call   80173b <sys_unlock_cons>
	return cnt;
  80086a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80086d:	c9                   	leave  
  80086e:	c3                   	ret    

0080086f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80086f:	55                   	push   %ebp
  800870:	89 e5                	mov    %esp,%ebp
  800872:	53                   	push   %ebx
  800873:	83 ec 14             	sub    $0x14,%esp
  800876:	8b 45 10             	mov    0x10(%ebp),%eax
  800879:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80087c:	8b 45 14             	mov    0x14(%ebp),%eax
  80087f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800882:	8b 45 18             	mov    0x18(%ebp),%eax
  800885:	ba 00 00 00 00       	mov    $0x0,%edx
  80088a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80088d:	77 55                	ja     8008e4 <printnum+0x75>
  80088f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800892:	72 05                	jb     800899 <printnum+0x2a>
  800894:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800897:	77 4b                	ja     8008e4 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800899:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80089c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80089f:	8b 45 18             	mov    0x18(%ebp),%eax
  8008a2:	ba 00 00 00 00       	mov    $0x0,%edx
  8008a7:	52                   	push   %edx
  8008a8:	50                   	push   %eax
  8008a9:	ff 75 f4             	pushl  -0xc(%ebp)
  8008ac:	ff 75 f0             	pushl  -0x10(%ebp)
  8008af:	e8 30 17 00 00       	call   801fe4 <__udivdi3>
  8008b4:	83 c4 10             	add    $0x10,%esp
  8008b7:	83 ec 04             	sub    $0x4,%esp
  8008ba:	ff 75 20             	pushl  0x20(%ebp)
  8008bd:	53                   	push   %ebx
  8008be:	ff 75 18             	pushl  0x18(%ebp)
  8008c1:	52                   	push   %edx
  8008c2:	50                   	push   %eax
  8008c3:	ff 75 0c             	pushl  0xc(%ebp)
  8008c6:	ff 75 08             	pushl  0x8(%ebp)
  8008c9:	e8 a1 ff ff ff       	call   80086f <printnum>
  8008ce:	83 c4 20             	add    $0x20,%esp
  8008d1:	eb 1a                	jmp    8008ed <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008d3:	83 ec 08             	sub    $0x8,%esp
  8008d6:	ff 75 0c             	pushl  0xc(%ebp)
  8008d9:	ff 75 20             	pushl  0x20(%ebp)
  8008dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008df:	ff d0                	call   *%eax
  8008e1:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008e4:	ff 4d 1c             	decl   0x1c(%ebp)
  8008e7:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008eb:	7f e6                	jg     8008d3 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008ed:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008f0:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008fb:	53                   	push   %ebx
  8008fc:	51                   	push   %ecx
  8008fd:	52                   	push   %edx
  8008fe:	50                   	push   %eax
  8008ff:	e8 f0 17 00 00       	call   8020f4 <__umoddi3>
  800904:	83 c4 10             	add    $0x10,%esp
  800907:	05 d4 29 80 00       	add    $0x8029d4,%eax
  80090c:	8a 00                	mov    (%eax),%al
  80090e:	0f be c0             	movsbl %al,%eax
  800911:	83 ec 08             	sub    $0x8,%esp
  800914:	ff 75 0c             	pushl  0xc(%ebp)
  800917:	50                   	push   %eax
  800918:	8b 45 08             	mov    0x8(%ebp),%eax
  80091b:	ff d0                	call   *%eax
  80091d:	83 c4 10             	add    $0x10,%esp
}
  800920:	90                   	nop
  800921:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800924:	c9                   	leave  
  800925:	c3                   	ret    

00800926 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800926:	55                   	push   %ebp
  800927:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800929:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80092d:	7e 1c                	jle    80094b <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80092f:	8b 45 08             	mov    0x8(%ebp),%eax
  800932:	8b 00                	mov    (%eax),%eax
  800934:	8d 50 08             	lea    0x8(%eax),%edx
  800937:	8b 45 08             	mov    0x8(%ebp),%eax
  80093a:	89 10                	mov    %edx,(%eax)
  80093c:	8b 45 08             	mov    0x8(%ebp),%eax
  80093f:	8b 00                	mov    (%eax),%eax
  800941:	83 e8 08             	sub    $0x8,%eax
  800944:	8b 50 04             	mov    0x4(%eax),%edx
  800947:	8b 00                	mov    (%eax),%eax
  800949:	eb 40                	jmp    80098b <getuint+0x65>
	else if (lflag)
  80094b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80094f:	74 1e                	je     80096f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800951:	8b 45 08             	mov    0x8(%ebp),%eax
  800954:	8b 00                	mov    (%eax),%eax
  800956:	8d 50 04             	lea    0x4(%eax),%edx
  800959:	8b 45 08             	mov    0x8(%ebp),%eax
  80095c:	89 10                	mov    %edx,(%eax)
  80095e:	8b 45 08             	mov    0x8(%ebp),%eax
  800961:	8b 00                	mov    (%eax),%eax
  800963:	83 e8 04             	sub    $0x4,%eax
  800966:	8b 00                	mov    (%eax),%eax
  800968:	ba 00 00 00 00       	mov    $0x0,%edx
  80096d:	eb 1c                	jmp    80098b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80096f:	8b 45 08             	mov    0x8(%ebp),%eax
  800972:	8b 00                	mov    (%eax),%eax
  800974:	8d 50 04             	lea    0x4(%eax),%edx
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	89 10                	mov    %edx,(%eax)
  80097c:	8b 45 08             	mov    0x8(%ebp),%eax
  80097f:	8b 00                	mov    (%eax),%eax
  800981:	83 e8 04             	sub    $0x4,%eax
  800984:	8b 00                	mov    (%eax),%eax
  800986:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80098b:	5d                   	pop    %ebp
  80098c:	c3                   	ret    

0080098d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80098d:	55                   	push   %ebp
  80098e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800990:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800994:	7e 1c                	jle    8009b2 <getint+0x25>
		return va_arg(*ap, long long);
  800996:	8b 45 08             	mov    0x8(%ebp),%eax
  800999:	8b 00                	mov    (%eax),%eax
  80099b:	8d 50 08             	lea    0x8(%eax),%edx
  80099e:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a1:	89 10                	mov    %edx,(%eax)
  8009a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a6:	8b 00                	mov    (%eax),%eax
  8009a8:	83 e8 08             	sub    $0x8,%eax
  8009ab:	8b 50 04             	mov    0x4(%eax),%edx
  8009ae:	8b 00                	mov    (%eax),%eax
  8009b0:	eb 38                	jmp    8009ea <getint+0x5d>
	else if (lflag)
  8009b2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009b6:	74 1a                	je     8009d2 <getint+0x45>
		return va_arg(*ap, long);
  8009b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bb:	8b 00                	mov    (%eax),%eax
  8009bd:	8d 50 04             	lea    0x4(%eax),%edx
  8009c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c3:	89 10                	mov    %edx,(%eax)
  8009c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c8:	8b 00                	mov    (%eax),%eax
  8009ca:	83 e8 04             	sub    $0x4,%eax
  8009cd:	8b 00                	mov    (%eax),%eax
  8009cf:	99                   	cltd   
  8009d0:	eb 18                	jmp    8009ea <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d5:	8b 00                	mov    (%eax),%eax
  8009d7:	8d 50 04             	lea    0x4(%eax),%edx
  8009da:	8b 45 08             	mov    0x8(%ebp),%eax
  8009dd:	89 10                	mov    %edx,(%eax)
  8009df:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e2:	8b 00                	mov    (%eax),%eax
  8009e4:	83 e8 04             	sub    $0x4,%eax
  8009e7:	8b 00                	mov    (%eax),%eax
  8009e9:	99                   	cltd   
}
  8009ea:	5d                   	pop    %ebp
  8009eb:	c3                   	ret    

008009ec <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009ec:	55                   	push   %ebp
  8009ed:	89 e5                	mov    %esp,%ebp
  8009ef:	56                   	push   %esi
  8009f0:	53                   	push   %ebx
  8009f1:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009f4:	eb 17                	jmp    800a0d <vprintfmt+0x21>
			if (ch == '\0')
  8009f6:	85 db                	test   %ebx,%ebx
  8009f8:	0f 84 c1 03 00 00    	je     800dbf <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009fe:	83 ec 08             	sub    $0x8,%esp
  800a01:	ff 75 0c             	pushl  0xc(%ebp)
  800a04:	53                   	push   %ebx
  800a05:	8b 45 08             	mov    0x8(%ebp),%eax
  800a08:	ff d0                	call   *%eax
  800a0a:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a0d:	8b 45 10             	mov    0x10(%ebp),%eax
  800a10:	8d 50 01             	lea    0x1(%eax),%edx
  800a13:	89 55 10             	mov    %edx,0x10(%ebp)
  800a16:	8a 00                	mov    (%eax),%al
  800a18:	0f b6 d8             	movzbl %al,%ebx
  800a1b:	83 fb 25             	cmp    $0x25,%ebx
  800a1e:	75 d6                	jne    8009f6 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a20:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a24:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a2b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a32:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a39:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a40:	8b 45 10             	mov    0x10(%ebp),%eax
  800a43:	8d 50 01             	lea    0x1(%eax),%edx
  800a46:	89 55 10             	mov    %edx,0x10(%ebp)
  800a49:	8a 00                	mov    (%eax),%al
  800a4b:	0f b6 d8             	movzbl %al,%ebx
  800a4e:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a51:	83 f8 5b             	cmp    $0x5b,%eax
  800a54:	0f 87 3d 03 00 00    	ja     800d97 <vprintfmt+0x3ab>
  800a5a:	8b 04 85 f8 29 80 00 	mov    0x8029f8(,%eax,4),%eax
  800a61:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a63:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a67:	eb d7                	jmp    800a40 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a69:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a6d:	eb d1                	jmp    800a40 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a6f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a76:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a79:	89 d0                	mov    %edx,%eax
  800a7b:	c1 e0 02             	shl    $0x2,%eax
  800a7e:	01 d0                	add    %edx,%eax
  800a80:	01 c0                	add    %eax,%eax
  800a82:	01 d8                	add    %ebx,%eax
  800a84:	83 e8 30             	sub    $0x30,%eax
  800a87:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a8a:	8b 45 10             	mov    0x10(%ebp),%eax
  800a8d:	8a 00                	mov    (%eax),%al
  800a8f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a92:	83 fb 2f             	cmp    $0x2f,%ebx
  800a95:	7e 3e                	jle    800ad5 <vprintfmt+0xe9>
  800a97:	83 fb 39             	cmp    $0x39,%ebx
  800a9a:	7f 39                	jg     800ad5 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a9c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a9f:	eb d5                	jmp    800a76 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800aa1:	8b 45 14             	mov    0x14(%ebp),%eax
  800aa4:	83 c0 04             	add    $0x4,%eax
  800aa7:	89 45 14             	mov    %eax,0x14(%ebp)
  800aaa:	8b 45 14             	mov    0x14(%ebp),%eax
  800aad:	83 e8 04             	sub    $0x4,%eax
  800ab0:	8b 00                	mov    (%eax),%eax
  800ab2:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ab5:	eb 1f                	jmp    800ad6 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ab7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800abb:	79 83                	jns    800a40 <vprintfmt+0x54>
				width = 0;
  800abd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ac4:	e9 77 ff ff ff       	jmp    800a40 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ac9:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800ad0:	e9 6b ff ff ff       	jmp    800a40 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800ad5:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800ad6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ada:	0f 89 60 ff ff ff    	jns    800a40 <vprintfmt+0x54>
				width = precision, precision = -1;
  800ae0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ae3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800ae6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800aed:	e9 4e ff ff ff       	jmp    800a40 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800af2:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800af5:	e9 46 ff ff ff       	jmp    800a40 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800afa:	8b 45 14             	mov    0x14(%ebp),%eax
  800afd:	83 c0 04             	add    $0x4,%eax
  800b00:	89 45 14             	mov    %eax,0x14(%ebp)
  800b03:	8b 45 14             	mov    0x14(%ebp),%eax
  800b06:	83 e8 04             	sub    $0x4,%eax
  800b09:	8b 00                	mov    (%eax),%eax
  800b0b:	83 ec 08             	sub    $0x8,%esp
  800b0e:	ff 75 0c             	pushl  0xc(%ebp)
  800b11:	50                   	push   %eax
  800b12:	8b 45 08             	mov    0x8(%ebp),%eax
  800b15:	ff d0                	call   *%eax
  800b17:	83 c4 10             	add    $0x10,%esp
			break;
  800b1a:	e9 9b 02 00 00       	jmp    800dba <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b1f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b22:	83 c0 04             	add    $0x4,%eax
  800b25:	89 45 14             	mov    %eax,0x14(%ebp)
  800b28:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2b:	83 e8 04             	sub    $0x4,%eax
  800b2e:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b30:	85 db                	test   %ebx,%ebx
  800b32:	79 02                	jns    800b36 <vprintfmt+0x14a>
				err = -err;
  800b34:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b36:	83 fb 64             	cmp    $0x64,%ebx
  800b39:	7f 0b                	jg     800b46 <vprintfmt+0x15a>
  800b3b:	8b 34 9d 40 28 80 00 	mov    0x802840(,%ebx,4),%esi
  800b42:	85 f6                	test   %esi,%esi
  800b44:	75 19                	jne    800b5f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b46:	53                   	push   %ebx
  800b47:	68 e5 29 80 00       	push   $0x8029e5
  800b4c:	ff 75 0c             	pushl  0xc(%ebp)
  800b4f:	ff 75 08             	pushl  0x8(%ebp)
  800b52:	e8 70 02 00 00       	call   800dc7 <printfmt>
  800b57:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b5a:	e9 5b 02 00 00       	jmp    800dba <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b5f:	56                   	push   %esi
  800b60:	68 ee 29 80 00       	push   $0x8029ee
  800b65:	ff 75 0c             	pushl  0xc(%ebp)
  800b68:	ff 75 08             	pushl  0x8(%ebp)
  800b6b:	e8 57 02 00 00       	call   800dc7 <printfmt>
  800b70:	83 c4 10             	add    $0x10,%esp
			break;
  800b73:	e9 42 02 00 00       	jmp    800dba <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b78:	8b 45 14             	mov    0x14(%ebp),%eax
  800b7b:	83 c0 04             	add    $0x4,%eax
  800b7e:	89 45 14             	mov    %eax,0x14(%ebp)
  800b81:	8b 45 14             	mov    0x14(%ebp),%eax
  800b84:	83 e8 04             	sub    $0x4,%eax
  800b87:	8b 30                	mov    (%eax),%esi
  800b89:	85 f6                	test   %esi,%esi
  800b8b:	75 05                	jne    800b92 <vprintfmt+0x1a6>
				p = "(null)";
  800b8d:	be f1 29 80 00       	mov    $0x8029f1,%esi
			if (width > 0 && padc != '-')
  800b92:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b96:	7e 6d                	jle    800c05 <vprintfmt+0x219>
  800b98:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b9c:	74 67                	je     800c05 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b9e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ba1:	83 ec 08             	sub    $0x8,%esp
  800ba4:	50                   	push   %eax
  800ba5:	56                   	push   %esi
  800ba6:	e8 1e 03 00 00       	call   800ec9 <strnlen>
  800bab:	83 c4 10             	add    $0x10,%esp
  800bae:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bb1:	eb 16                	jmp    800bc9 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bb3:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bb7:	83 ec 08             	sub    $0x8,%esp
  800bba:	ff 75 0c             	pushl  0xc(%ebp)
  800bbd:	50                   	push   %eax
  800bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc1:	ff d0                	call   *%eax
  800bc3:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bc6:	ff 4d e4             	decl   -0x1c(%ebp)
  800bc9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bcd:	7f e4                	jg     800bb3 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bcf:	eb 34                	jmp    800c05 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bd1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bd5:	74 1c                	je     800bf3 <vprintfmt+0x207>
  800bd7:	83 fb 1f             	cmp    $0x1f,%ebx
  800bda:	7e 05                	jle    800be1 <vprintfmt+0x1f5>
  800bdc:	83 fb 7e             	cmp    $0x7e,%ebx
  800bdf:	7e 12                	jle    800bf3 <vprintfmt+0x207>
					putch('?', putdat);
  800be1:	83 ec 08             	sub    $0x8,%esp
  800be4:	ff 75 0c             	pushl  0xc(%ebp)
  800be7:	6a 3f                	push   $0x3f
  800be9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bec:	ff d0                	call   *%eax
  800bee:	83 c4 10             	add    $0x10,%esp
  800bf1:	eb 0f                	jmp    800c02 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bf3:	83 ec 08             	sub    $0x8,%esp
  800bf6:	ff 75 0c             	pushl  0xc(%ebp)
  800bf9:	53                   	push   %ebx
  800bfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfd:	ff d0                	call   *%eax
  800bff:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c02:	ff 4d e4             	decl   -0x1c(%ebp)
  800c05:	89 f0                	mov    %esi,%eax
  800c07:	8d 70 01             	lea    0x1(%eax),%esi
  800c0a:	8a 00                	mov    (%eax),%al
  800c0c:	0f be d8             	movsbl %al,%ebx
  800c0f:	85 db                	test   %ebx,%ebx
  800c11:	74 24                	je     800c37 <vprintfmt+0x24b>
  800c13:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c17:	78 b8                	js     800bd1 <vprintfmt+0x1e5>
  800c19:	ff 4d e0             	decl   -0x20(%ebp)
  800c1c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c20:	79 af                	jns    800bd1 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c22:	eb 13                	jmp    800c37 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c24:	83 ec 08             	sub    $0x8,%esp
  800c27:	ff 75 0c             	pushl  0xc(%ebp)
  800c2a:	6a 20                	push   $0x20
  800c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2f:	ff d0                	call   *%eax
  800c31:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c34:	ff 4d e4             	decl   -0x1c(%ebp)
  800c37:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c3b:	7f e7                	jg     800c24 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c3d:	e9 78 01 00 00       	jmp    800dba <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c42:	83 ec 08             	sub    $0x8,%esp
  800c45:	ff 75 e8             	pushl  -0x18(%ebp)
  800c48:	8d 45 14             	lea    0x14(%ebp),%eax
  800c4b:	50                   	push   %eax
  800c4c:	e8 3c fd ff ff       	call   80098d <getint>
  800c51:	83 c4 10             	add    $0x10,%esp
  800c54:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c57:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c5d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c60:	85 d2                	test   %edx,%edx
  800c62:	79 23                	jns    800c87 <vprintfmt+0x29b>
				putch('-', putdat);
  800c64:	83 ec 08             	sub    $0x8,%esp
  800c67:	ff 75 0c             	pushl  0xc(%ebp)
  800c6a:	6a 2d                	push   $0x2d
  800c6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6f:	ff d0                	call   *%eax
  800c71:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c77:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7a:	f7 d8                	neg    %eax
  800c7c:	83 d2 00             	adc    $0x0,%edx
  800c7f:	f7 da                	neg    %edx
  800c81:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c84:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c87:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c8e:	e9 bc 00 00 00       	jmp    800d4f <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c93:	83 ec 08             	sub    $0x8,%esp
  800c96:	ff 75 e8             	pushl  -0x18(%ebp)
  800c99:	8d 45 14             	lea    0x14(%ebp),%eax
  800c9c:	50                   	push   %eax
  800c9d:	e8 84 fc ff ff       	call   800926 <getuint>
  800ca2:	83 c4 10             	add    $0x10,%esp
  800ca5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ca8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cab:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cb2:	e9 98 00 00 00       	jmp    800d4f <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cb7:	83 ec 08             	sub    $0x8,%esp
  800cba:	ff 75 0c             	pushl  0xc(%ebp)
  800cbd:	6a 58                	push   $0x58
  800cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc2:	ff d0                	call   *%eax
  800cc4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cc7:	83 ec 08             	sub    $0x8,%esp
  800cca:	ff 75 0c             	pushl  0xc(%ebp)
  800ccd:	6a 58                	push   $0x58
  800ccf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd2:	ff d0                	call   *%eax
  800cd4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cd7:	83 ec 08             	sub    $0x8,%esp
  800cda:	ff 75 0c             	pushl  0xc(%ebp)
  800cdd:	6a 58                	push   $0x58
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	ff d0                	call   *%eax
  800ce4:	83 c4 10             	add    $0x10,%esp
			break;
  800ce7:	e9 ce 00 00 00       	jmp    800dba <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cec:	83 ec 08             	sub    $0x8,%esp
  800cef:	ff 75 0c             	pushl  0xc(%ebp)
  800cf2:	6a 30                	push   $0x30
  800cf4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf7:	ff d0                	call   *%eax
  800cf9:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800cfc:	83 ec 08             	sub    $0x8,%esp
  800cff:	ff 75 0c             	pushl  0xc(%ebp)
  800d02:	6a 78                	push   $0x78
  800d04:	8b 45 08             	mov    0x8(%ebp),%eax
  800d07:	ff d0                	call   *%eax
  800d09:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d0c:	8b 45 14             	mov    0x14(%ebp),%eax
  800d0f:	83 c0 04             	add    $0x4,%eax
  800d12:	89 45 14             	mov    %eax,0x14(%ebp)
  800d15:	8b 45 14             	mov    0x14(%ebp),%eax
  800d18:	83 e8 04             	sub    $0x4,%eax
  800d1b:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d20:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d27:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d2e:	eb 1f                	jmp    800d4f <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d30:	83 ec 08             	sub    $0x8,%esp
  800d33:	ff 75 e8             	pushl  -0x18(%ebp)
  800d36:	8d 45 14             	lea    0x14(%ebp),%eax
  800d39:	50                   	push   %eax
  800d3a:	e8 e7 fb ff ff       	call   800926 <getuint>
  800d3f:	83 c4 10             	add    $0x10,%esp
  800d42:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d45:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d48:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d4f:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d56:	83 ec 04             	sub    $0x4,%esp
  800d59:	52                   	push   %edx
  800d5a:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d5d:	50                   	push   %eax
  800d5e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d61:	ff 75 f0             	pushl  -0x10(%ebp)
  800d64:	ff 75 0c             	pushl  0xc(%ebp)
  800d67:	ff 75 08             	pushl  0x8(%ebp)
  800d6a:	e8 00 fb ff ff       	call   80086f <printnum>
  800d6f:	83 c4 20             	add    $0x20,%esp
			break;
  800d72:	eb 46                	jmp    800dba <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d74:	83 ec 08             	sub    $0x8,%esp
  800d77:	ff 75 0c             	pushl  0xc(%ebp)
  800d7a:	53                   	push   %ebx
  800d7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7e:	ff d0                	call   *%eax
  800d80:	83 c4 10             	add    $0x10,%esp
			break;
  800d83:	eb 35                	jmp    800dba <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d85:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d8c:	eb 2c                	jmp    800dba <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d8e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d95:	eb 23                	jmp    800dba <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d97:	83 ec 08             	sub    $0x8,%esp
  800d9a:	ff 75 0c             	pushl  0xc(%ebp)
  800d9d:	6a 25                	push   $0x25
  800d9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800da2:	ff d0                	call   *%eax
  800da4:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800da7:	ff 4d 10             	decl   0x10(%ebp)
  800daa:	eb 03                	jmp    800daf <vprintfmt+0x3c3>
  800dac:	ff 4d 10             	decl   0x10(%ebp)
  800daf:	8b 45 10             	mov    0x10(%ebp),%eax
  800db2:	48                   	dec    %eax
  800db3:	8a 00                	mov    (%eax),%al
  800db5:	3c 25                	cmp    $0x25,%al
  800db7:	75 f3                	jne    800dac <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800db9:	90                   	nop
		}
	}
  800dba:	e9 35 fc ff ff       	jmp    8009f4 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800dbf:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800dc0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800dc3:	5b                   	pop    %ebx
  800dc4:	5e                   	pop    %esi
  800dc5:	5d                   	pop    %ebp
  800dc6:	c3                   	ret    

00800dc7 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800dc7:	55                   	push   %ebp
  800dc8:	89 e5                	mov    %esp,%ebp
  800dca:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dcd:	8d 45 10             	lea    0x10(%ebp),%eax
  800dd0:	83 c0 04             	add    $0x4,%eax
  800dd3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800dd6:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd9:	ff 75 f4             	pushl  -0xc(%ebp)
  800ddc:	50                   	push   %eax
  800ddd:	ff 75 0c             	pushl  0xc(%ebp)
  800de0:	ff 75 08             	pushl  0x8(%ebp)
  800de3:	e8 04 fc ff ff       	call   8009ec <vprintfmt>
  800de8:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800deb:	90                   	nop
  800dec:	c9                   	leave  
  800ded:	c3                   	ret    

00800dee <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800dee:	55                   	push   %ebp
  800def:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800df1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df4:	8b 40 08             	mov    0x8(%eax),%eax
  800df7:	8d 50 01             	lea    0x1(%eax),%edx
  800dfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dfd:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e03:	8b 10                	mov    (%eax),%edx
  800e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e08:	8b 40 04             	mov    0x4(%eax),%eax
  800e0b:	39 c2                	cmp    %eax,%edx
  800e0d:	73 12                	jae    800e21 <sprintputch+0x33>
		*b->buf++ = ch;
  800e0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e12:	8b 00                	mov    (%eax),%eax
  800e14:	8d 48 01             	lea    0x1(%eax),%ecx
  800e17:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1a:	89 0a                	mov    %ecx,(%edx)
  800e1c:	8b 55 08             	mov    0x8(%ebp),%edx
  800e1f:	88 10                	mov    %dl,(%eax)
}
  800e21:	90                   	nop
  800e22:	5d                   	pop    %ebp
  800e23:	c3                   	ret    

00800e24 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e24:	55                   	push   %ebp
  800e25:	89 e5                	mov    %esp,%ebp
  800e27:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e30:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e33:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e36:	8b 45 08             	mov    0x8(%ebp),%eax
  800e39:	01 d0                	add    %edx,%eax
  800e3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e3e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e45:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e49:	74 06                	je     800e51 <vsnprintf+0x2d>
  800e4b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e4f:	7f 07                	jg     800e58 <vsnprintf+0x34>
		return -E_INVAL;
  800e51:	b8 03 00 00 00       	mov    $0x3,%eax
  800e56:	eb 20                	jmp    800e78 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e58:	ff 75 14             	pushl  0x14(%ebp)
  800e5b:	ff 75 10             	pushl  0x10(%ebp)
  800e5e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e61:	50                   	push   %eax
  800e62:	68 ee 0d 80 00       	push   $0x800dee
  800e67:	e8 80 fb ff ff       	call   8009ec <vprintfmt>
  800e6c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e6f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e72:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e75:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e78:	c9                   	leave  
  800e79:	c3                   	ret    

00800e7a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e7a:	55                   	push   %ebp
  800e7b:	89 e5                	mov    %esp,%ebp
  800e7d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e80:	8d 45 10             	lea    0x10(%ebp),%eax
  800e83:	83 c0 04             	add    $0x4,%eax
  800e86:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e89:	8b 45 10             	mov    0x10(%ebp),%eax
  800e8c:	ff 75 f4             	pushl  -0xc(%ebp)
  800e8f:	50                   	push   %eax
  800e90:	ff 75 0c             	pushl  0xc(%ebp)
  800e93:	ff 75 08             	pushl  0x8(%ebp)
  800e96:	e8 89 ff ff ff       	call   800e24 <vsnprintf>
  800e9b:	83 c4 10             	add    $0x10,%esp
  800e9e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ea1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ea4:	c9                   	leave  
  800ea5:	c3                   	ret    

00800ea6 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ea6:	55                   	push   %ebp
  800ea7:	89 e5                	mov    %esp,%ebp
  800ea9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800eac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800eb3:	eb 06                	jmp    800ebb <strlen+0x15>
		n++;
  800eb5:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800eb8:	ff 45 08             	incl   0x8(%ebp)
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 00                	mov    (%eax),%al
  800ec0:	84 c0                	test   %al,%al
  800ec2:	75 f1                	jne    800eb5 <strlen+0xf>
		n++;
	return n;
  800ec4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ec7:	c9                   	leave  
  800ec8:	c3                   	ret    

00800ec9 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ec9:	55                   	push   %ebp
  800eca:	89 e5                	mov    %esp,%ebp
  800ecc:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ecf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ed6:	eb 09                	jmp    800ee1 <strnlen+0x18>
		n++;
  800ed8:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800edb:	ff 45 08             	incl   0x8(%ebp)
  800ede:	ff 4d 0c             	decl   0xc(%ebp)
  800ee1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ee5:	74 09                	je     800ef0 <strnlen+0x27>
  800ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eea:	8a 00                	mov    (%eax),%al
  800eec:	84 c0                	test   %al,%al
  800eee:	75 e8                	jne    800ed8 <strnlen+0xf>
		n++;
	return n;
  800ef0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ef3:	c9                   	leave  
  800ef4:	c3                   	ret    

00800ef5 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ef5:	55                   	push   %ebp
  800ef6:	89 e5                	mov    %esp,%ebp
  800ef8:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800efb:	8b 45 08             	mov    0x8(%ebp),%eax
  800efe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f01:	90                   	nop
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
  800f05:	8d 50 01             	lea    0x1(%eax),%edx
  800f08:	89 55 08             	mov    %edx,0x8(%ebp)
  800f0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f0e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f11:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f14:	8a 12                	mov    (%edx),%dl
  800f16:	88 10                	mov    %dl,(%eax)
  800f18:	8a 00                	mov    (%eax),%al
  800f1a:	84 c0                	test   %al,%al
  800f1c:	75 e4                	jne    800f02 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f21:	c9                   	leave  
  800f22:	c3                   	ret    

00800f23 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f23:	55                   	push   %ebp
  800f24:	89 e5                	mov    %esp,%ebp
  800f26:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f29:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f2f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f36:	eb 1f                	jmp    800f57 <strncpy+0x34>
		*dst++ = *src;
  800f38:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3b:	8d 50 01             	lea    0x1(%eax),%edx
  800f3e:	89 55 08             	mov    %edx,0x8(%ebp)
  800f41:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f44:	8a 12                	mov    (%edx),%dl
  800f46:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4b:	8a 00                	mov    (%eax),%al
  800f4d:	84 c0                	test   %al,%al
  800f4f:	74 03                	je     800f54 <strncpy+0x31>
			src++;
  800f51:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f54:	ff 45 fc             	incl   -0x4(%ebp)
  800f57:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f5a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f5d:	72 d9                	jb     800f38 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f5f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f62:	c9                   	leave  
  800f63:	c3                   	ret    

00800f64 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f64:	55                   	push   %ebp
  800f65:	89 e5                	mov    %esp,%ebp
  800f67:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f70:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f74:	74 30                	je     800fa6 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f76:	eb 16                	jmp    800f8e <strlcpy+0x2a>
			*dst++ = *src++;
  800f78:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7b:	8d 50 01             	lea    0x1(%eax),%edx
  800f7e:	89 55 08             	mov    %edx,0x8(%ebp)
  800f81:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f84:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f87:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f8a:	8a 12                	mov    (%edx),%dl
  800f8c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f8e:	ff 4d 10             	decl   0x10(%ebp)
  800f91:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f95:	74 09                	je     800fa0 <strlcpy+0x3c>
  800f97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9a:	8a 00                	mov    (%eax),%al
  800f9c:	84 c0                	test   %al,%al
  800f9e:	75 d8                	jne    800f78 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa3:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fa6:	8b 55 08             	mov    0x8(%ebp),%edx
  800fa9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fac:	29 c2                	sub    %eax,%edx
  800fae:	89 d0                	mov    %edx,%eax
}
  800fb0:	c9                   	leave  
  800fb1:	c3                   	ret    

00800fb2 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fb2:	55                   	push   %ebp
  800fb3:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fb5:	eb 06                	jmp    800fbd <strcmp+0xb>
		p++, q++;
  800fb7:	ff 45 08             	incl   0x8(%ebp)
  800fba:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc0:	8a 00                	mov    (%eax),%al
  800fc2:	84 c0                	test   %al,%al
  800fc4:	74 0e                	je     800fd4 <strcmp+0x22>
  800fc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc9:	8a 10                	mov    (%eax),%dl
  800fcb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fce:	8a 00                	mov    (%eax),%al
  800fd0:	38 c2                	cmp    %al,%dl
  800fd2:	74 e3                	je     800fb7 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd7:	8a 00                	mov    (%eax),%al
  800fd9:	0f b6 d0             	movzbl %al,%edx
  800fdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fdf:	8a 00                	mov    (%eax),%al
  800fe1:	0f b6 c0             	movzbl %al,%eax
  800fe4:	29 c2                	sub    %eax,%edx
  800fe6:	89 d0                	mov    %edx,%eax
}
  800fe8:	5d                   	pop    %ebp
  800fe9:	c3                   	ret    

00800fea <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fea:	55                   	push   %ebp
  800feb:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fed:	eb 09                	jmp    800ff8 <strncmp+0xe>
		n--, p++, q++;
  800fef:	ff 4d 10             	decl   0x10(%ebp)
  800ff2:	ff 45 08             	incl   0x8(%ebp)
  800ff5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ff8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ffc:	74 17                	je     801015 <strncmp+0x2b>
  800ffe:	8b 45 08             	mov    0x8(%ebp),%eax
  801001:	8a 00                	mov    (%eax),%al
  801003:	84 c0                	test   %al,%al
  801005:	74 0e                	je     801015 <strncmp+0x2b>
  801007:	8b 45 08             	mov    0x8(%ebp),%eax
  80100a:	8a 10                	mov    (%eax),%dl
  80100c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100f:	8a 00                	mov    (%eax),%al
  801011:	38 c2                	cmp    %al,%dl
  801013:	74 da                	je     800fef <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801015:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801019:	75 07                	jne    801022 <strncmp+0x38>
		return 0;
  80101b:	b8 00 00 00 00       	mov    $0x0,%eax
  801020:	eb 14                	jmp    801036 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801022:	8b 45 08             	mov    0x8(%ebp),%eax
  801025:	8a 00                	mov    (%eax),%al
  801027:	0f b6 d0             	movzbl %al,%edx
  80102a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102d:	8a 00                	mov    (%eax),%al
  80102f:	0f b6 c0             	movzbl %al,%eax
  801032:	29 c2                	sub    %eax,%edx
  801034:	89 d0                	mov    %edx,%eax
}
  801036:	5d                   	pop    %ebp
  801037:	c3                   	ret    

00801038 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801038:	55                   	push   %ebp
  801039:	89 e5                	mov    %esp,%ebp
  80103b:	83 ec 04             	sub    $0x4,%esp
  80103e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801041:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801044:	eb 12                	jmp    801058 <strchr+0x20>
		if (*s == c)
  801046:	8b 45 08             	mov    0x8(%ebp),%eax
  801049:	8a 00                	mov    (%eax),%al
  80104b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80104e:	75 05                	jne    801055 <strchr+0x1d>
			return (char *) s;
  801050:	8b 45 08             	mov    0x8(%ebp),%eax
  801053:	eb 11                	jmp    801066 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801055:	ff 45 08             	incl   0x8(%ebp)
  801058:	8b 45 08             	mov    0x8(%ebp),%eax
  80105b:	8a 00                	mov    (%eax),%al
  80105d:	84 c0                	test   %al,%al
  80105f:	75 e5                	jne    801046 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801061:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801066:	c9                   	leave  
  801067:	c3                   	ret    

00801068 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801068:	55                   	push   %ebp
  801069:	89 e5                	mov    %esp,%ebp
  80106b:	83 ec 04             	sub    $0x4,%esp
  80106e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801071:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801074:	eb 0d                	jmp    801083 <strfind+0x1b>
		if (*s == c)
  801076:	8b 45 08             	mov    0x8(%ebp),%eax
  801079:	8a 00                	mov    (%eax),%al
  80107b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80107e:	74 0e                	je     80108e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801080:	ff 45 08             	incl   0x8(%ebp)
  801083:	8b 45 08             	mov    0x8(%ebp),%eax
  801086:	8a 00                	mov    (%eax),%al
  801088:	84 c0                	test   %al,%al
  80108a:	75 ea                	jne    801076 <strfind+0xe>
  80108c:	eb 01                	jmp    80108f <strfind+0x27>
		if (*s == c)
			break;
  80108e:	90                   	nop
	return (char *) s;
  80108f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801092:	c9                   	leave  
  801093:	c3                   	ret    

00801094 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801094:	55                   	push   %ebp
  801095:	89 e5                	mov    %esp,%ebp
  801097:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80109a:	8b 45 08             	mov    0x8(%ebp),%eax
  80109d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010a0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010a4:	76 63                	jbe    801109 <memset+0x75>
		uint64 data_block = c;
  8010a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a9:	99                   	cltd   
  8010aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010ad:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b6:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010ba:	c1 e0 08             	shl    $0x8,%eax
  8010bd:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010c0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c9:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010cd:	c1 e0 10             	shl    $0x10,%eax
  8010d0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010d3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010dc:	89 c2                	mov    %eax,%edx
  8010de:	b8 00 00 00 00       	mov    $0x0,%eax
  8010e3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010e6:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010e9:	eb 18                	jmp    801103 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010eb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010ee:	8d 41 08             	lea    0x8(%ecx),%eax
  8010f1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fa:	89 01                	mov    %eax,(%ecx)
  8010fc:	89 51 04             	mov    %edx,0x4(%ecx)
  8010ff:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801103:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801107:	77 e2                	ja     8010eb <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801109:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80110d:	74 23                	je     801132 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80110f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801112:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801115:	eb 0e                	jmp    801125 <memset+0x91>
			*p8++ = (uint8)c;
  801117:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80111a:	8d 50 01             	lea    0x1(%eax),%edx
  80111d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801120:	8b 55 0c             	mov    0xc(%ebp),%edx
  801123:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801125:	8b 45 10             	mov    0x10(%ebp),%eax
  801128:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112b:	89 55 10             	mov    %edx,0x10(%ebp)
  80112e:	85 c0                	test   %eax,%eax
  801130:	75 e5                	jne    801117 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801132:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801135:	c9                   	leave  
  801136:	c3                   	ret    

00801137 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801137:	55                   	push   %ebp
  801138:	89 e5                	mov    %esp,%ebp
  80113a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80113d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801140:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801143:	8b 45 08             	mov    0x8(%ebp),%eax
  801146:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801149:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80114d:	76 24                	jbe    801173 <memcpy+0x3c>
		while(n >= 8){
  80114f:	eb 1c                	jmp    80116d <memcpy+0x36>
			*d64 = *s64;
  801151:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801154:	8b 50 04             	mov    0x4(%eax),%edx
  801157:	8b 00                	mov    (%eax),%eax
  801159:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80115c:	89 01                	mov    %eax,(%ecx)
  80115e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801161:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801165:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801169:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80116d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801171:	77 de                	ja     801151 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801173:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801177:	74 31                	je     8011aa <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801179:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80117c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80117f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801182:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801185:	eb 16                	jmp    80119d <memcpy+0x66>
			*d8++ = *s8++;
  801187:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80118a:	8d 50 01             	lea    0x1(%eax),%edx
  80118d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801190:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801193:	8d 4a 01             	lea    0x1(%edx),%ecx
  801196:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801199:	8a 12                	mov    (%edx),%dl
  80119b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80119d:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011a3:	89 55 10             	mov    %edx,0x10(%ebp)
  8011a6:	85 c0                	test   %eax,%eax
  8011a8:	75 dd                	jne    801187 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011ad:	c9                   	leave  
  8011ae:	c3                   	ret    

008011af <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011af:	55                   	push   %ebp
  8011b0:	89 e5                	mov    %esp,%ebp
  8011b2:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011be:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011c7:	73 50                	jae    801219 <memmove+0x6a>
  8011c9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011cf:	01 d0                	add    %edx,%eax
  8011d1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011d4:	76 43                	jbe    801219 <memmove+0x6a>
		s += n;
  8011d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011df:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011e2:	eb 10                	jmp    8011f4 <memmove+0x45>
			*--d = *--s;
  8011e4:	ff 4d f8             	decl   -0x8(%ebp)
  8011e7:	ff 4d fc             	decl   -0x4(%ebp)
  8011ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ed:	8a 10                	mov    (%eax),%dl
  8011ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8011fd:	85 c0                	test   %eax,%eax
  8011ff:	75 e3                	jne    8011e4 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801201:	eb 23                	jmp    801226 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801203:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801206:	8d 50 01             	lea    0x1(%eax),%edx
  801209:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80120c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80120f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801212:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801215:	8a 12                	mov    (%edx),%dl
  801217:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801219:	8b 45 10             	mov    0x10(%ebp),%eax
  80121c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80121f:	89 55 10             	mov    %edx,0x10(%ebp)
  801222:	85 c0                	test   %eax,%eax
  801224:	75 dd                	jne    801203 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801226:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801229:	c9                   	leave  
  80122a:	c3                   	ret    

0080122b <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80122b:	55                   	push   %ebp
  80122c:	89 e5                	mov    %esp,%ebp
  80122e:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801231:	8b 45 08             	mov    0x8(%ebp),%eax
  801234:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801237:	8b 45 0c             	mov    0xc(%ebp),%eax
  80123a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80123d:	eb 2a                	jmp    801269 <memcmp+0x3e>
		if (*s1 != *s2)
  80123f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801242:	8a 10                	mov    (%eax),%dl
  801244:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801247:	8a 00                	mov    (%eax),%al
  801249:	38 c2                	cmp    %al,%dl
  80124b:	74 16                	je     801263 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80124d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801250:	8a 00                	mov    (%eax),%al
  801252:	0f b6 d0             	movzbl %al,%edx
  801255:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801258:	8a 00                	mov    (%eax),%al
  80125a:	0f b6 c0             	movzbl %al,%eax
  80125d:	29 c2                	sub    %eax,%edx
  80125f:	89 d0                	mov    %edx,%eax
  801261:	eb 18                	jmp    80127b <memcmp+0x50>
		s1++, s2++;
  801263:	ff 45 fc             	incl   -0x4(%ebp)
  801266:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801269:	8b 45 10             	mov    0x10(%ebp),%eax
  80126c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80126f:	89 55 10             	mov    %edx,0x10(%ebp)
  801272:	85 c0                	test   %eax,%eax
  801274:	75 c9                	jne    80123f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801276:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80127b:	c9                   	leave  
  80127c:	c3                   	ret    

0080127d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80127d:	55                   	push   %ebp
  80127e:	89 e5                	mov    %esp,%ebp
  801280:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801283:	8b 55 08             	mov    0x8(%ebp),%edx
  801286:	8b 45 10             	mov    0x10(%ebp),%eax
  801289:	01 d0                	add    %edx,%eax
  80128b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80128e:	eb 15                	jmp    8012a5 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801290:	8b 45 08             	mov    0x8(%ebp),%eax
  801293:	8a 00                	mov    (%eax),%al
  801295:	0f b6 d0             	movzbl %al,%edx
  801298:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129b:	0f b6 c0             	movzbl %al,%eax
  80129e:	39 c2                	cmp    %eax,%edx
  8012a0:	74 0d                	je     8012af <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012a2:	ff 45 08             	incl   0x8(%ebp)
  8012a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012ab:	72 e3                	jb     801290 <memfind+0x13>
  8012ad:	eb 01                	jmp    8012b0 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012af:	90                   	nop
	return (void *) s;
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012b3:	c9                   	leave  
  8012b4:	c3                   	ret    

008012b5 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012b5:	55                   	push   %ebp
  8012b6:	89 e5                	mov    %esp,%ebp
  8012b8:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012bb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012c2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012c9:	eb 03                	jmp    8012ce <strtol+0x19>
		s++;
  8012cb:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d1:	8a 00                	mov    (%eax),%al
  8012d3:	3c 20                	cmp    $0x20,%al
  8012d5:	74 f4                	je     8012cb <strtol+0x16>
  8012d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012da:	8a 00                	mov    (%eax),%al
  8012dc:	3c 09                	cmp    $0x9,%al
  8012de:	74 eb                	je     8012cb <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e3:	8a 00                	mov    (%eax),%al
  8012e5:	3c 2b                	cmp    $0x2b,%al
  8012e7:	75 05                	jne    8012ee <strtol+0x39>
		s++;
  8012e9:	ff 45 08             	incl   0x8(%ebp)
  8012ec:	eb 13                	jmp    801301 <strtol+0x4c>
	else if (*s == '-')
  8012ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f1:	8a 00                	mov    (%eax),%al
  8012f3:	3c 2d                	cmp    $0x2d,%al
  8012f5:	75 0a                	jne    801301 <strtol+0x4c>
		s++, neg = 1;
  8012f7:	ff 45 08             	incl   0x8(%ebp)
  8012fa:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801301:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801305:	74 06                	je     80130d <strtol+0x58>
  801307:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80130b:	75 20                	jne    80132d <strtol+0x78>
  80130d:	8b 45 08             	mov    0x8(%ebp),%eax
  801310:	8a 00                	mov    (%eax),%al
  801312:	3c 30                	cmp    $0x30,%al
  801314:	75 17                	jne    80132d <strtol+0x78>
  801316:	8b 45 08             	mov    0x8(%ebp),%eax
  801319:	40                   	inc    %eax
  80131a:	8a 00                	mov    (%eax),%al
  80131c:	3c 78                	cmp    $0x78,%al
  80131e:	75 0d                	jne    80132d <strtol+0x78>
		s += 2, base = 16;
  801320:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801324:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80132b:	eb 28                	jmp    801355 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80132d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801331:	75 15                	jne    801348 <strtol+0x93>
  801333:	8b 45 08             	mov    0x8(%ebp),%eax
  801336:	8a 00                	mov    (%eax),%al
  801338:	3c 30                	cmp    $0x30,%al
  80133a:	75 0c                	jne    801348 <strtol+0x93>
		s++, base = 8;
  80133c:	ff 45 08             	incl   0x8(%ebp)
  80133f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801346:	eb 0d                	jmp    801355 <strtol+0xa0>
	else if (base == 0)
  801348:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80134c:	75 07                	jne    801355 <strtol+0xa0>
		base = 10;
  80134e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801355:	8b 45 08             	mov    0x8(%ebp),%eax
  801358:	8a 00                	mov    (%eax),%al
  80135a:	3c 2f                	cmp    $0x2f,%al
  80135c:	7e 19                	jle    801377 <strtol+0xc2>
  80135e:	8b 45 08             	mov    0x8(%ebp),%eax
  801361:	8a 00                	mov    (%eax),%al
  801363:	3c 39                	cmp    $0x39,%al
  801365:	7f 10                	jg     801377 <strtol+0xc2>
			dig = *s - '0';
  801367:	8b 45 08             	mov    0x8(%ebp),%eax
  80136a:	8a 00                	mov    (%eax),%al
  80136c:	0f be c0             	movsbl %al,%eax
  80136f:	83 e8 30             	sub    $0x30,%eax
  801372:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801375:	eb 42                	jmp    8013b9 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801377:	8b 45 08             	mov    0x8(%ebp),%eax
  80137a:	8a 00                	mov    (%eax),%al
  80137c:	3c 60                	cmp    $0x60,%al
  80137e:	7e 19                	jle    801399 <strtol+0xe4>
  801380:	8b 45 08             	mov    0x8(%ebp),%eax
  801383:	8a 00                	mov    (%eax),%al
  801385:	3c 7a                	cmp    $0x7a,%al
  801387:	7f 10                	jg     801399 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801389:	8b 45 08             	mov    0x8(%ebp),%eax
  80138c:	8a 00                	mov    (%eax),%al
  80138e:	0f be c0             	movsbl %al,%eax
  801391:	83 e8 57             	sub    $0x57,%eax
  801394:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801397:	eb 20                	jmp    8013b9 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801399:	8b 45 08             	mov    0x8(%ebp),%eax
  80139c:	8a 00                	mov    (%eax),%al
  80139e:	3c 40                	cmp    $0x40,%al
  8013a0:	7e 39                	jle    8013db <strtol+0x126>
  8013a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a5:	8a 00                	mov    (%eax),%al
  8013a7:	3c 5a                	cmp    $0x5a,%al
  8013a9:	7f 30                	jg     8013db <strtol+0x126>
			dig = *s - 'A' + 10;
  8013ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ae:	8a 00                	mov    (%eax),%al
  8013b0:	0f be c0             	movsbl %al,%eax
  8013b3:	83 e8 37             	sub    $0x37,%eax
  8013b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013bc:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013bf:	7d 19                	jge    8013da <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013c1:	ff 45 08             	incl   0x8(%ebp)
  8013c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c7:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013cb:	89 c2                	mov    %eax,%edx
  8013cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013d0:	01 d0                	add    %edx,%eax
  8013d2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013d5:	e9 7b ff ff ff       	jmp    801355 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013da:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013df:	74 08                	je     8013e9 <strtol+0x134>
		*endptr = (char *) s;
  8013e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e4:	8b 55 08             	mov    0x8(%ebp),%edx
  8013e7:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013e9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013ed:	74 07                	je     8013f6 <strtol+0x141>
  8013ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013f2:	f7 d8                	neg    %eax
  8013f4:	eb 03                	jmp    8013f9 <strtol+0x144>
  8013f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013f9:	c9                   	leave  
  8013fa:	c3                   	ret    

008013fb <ltostr>:

void
ltostr(long value, char *str)
{
  8013fb:	55                   	push   %ebp
  8013fc:	89 e5                	mov    %esp,%ebp
  8013fe:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801401:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801408:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80140f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801413:	79 13                	jns    801428 <ltostr+0x2d>
	{
		neg = 1;
  801415:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80141c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141f:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801422:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801425:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801428:	8b 45 08             	mov    0x8(%ebp),%eax
  80142b:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801430:	99                   	cltd   
  801431:	f7 f9                	idiv   %ecx
  801433:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801436:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801439:	8d 50 01             	lea    0x1(%eax),%edx
  80143c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80143f:	89 c2                	mov    %eax,%edx
  801441:	8b 45 0c             	mov    0xc(%ebp),%eax
  801444:	01 d0                	add    %edx,%eax
  801446:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801449:	83 c2 30             	add    $0x30,%edx
  80144c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80144e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801451:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801456:	f7 e9                	imul   %ecx
  801458:	c1 fa 02             	sar    $0x2,%edx
  80145b:	89 c8                	mov    %ecx,%eax
  80145d:	c1 f8 1f             	sar    $0x1f,%eax
  801460:	29 c2                	sub    %eax,%edx
  801462:	89 d0                	mov    %edx,%eax
  801464:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801467:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80146b:	75 bb                	jne    801428 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80146d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801474:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801477:	48                   	dec    %eax
  801478:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80147b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80147f:	74 3d                	je     8014be <ltostr+0xc3>
		start = 1 ;
  801481:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801488:	eb 34                	jmp    8014be <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80148a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80148d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801490:	01 d0                	add    %edx,%eax
  801492:	8a 00                	mov    (%eax),%al
  801494:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801497:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80149a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149d:	01 c2                	add    %eax,%edx
  80149f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a5:	01 c8                	add    %ecx,%eax
  8014a7:	8a 00                	mov    (%eax),%al
  8014a9:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014ab:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b1:	01 c2                	add    %eax,%edx
  8014b3:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014b6:	88 02                	mov    %al,(%edx)
		start++ ;
  8014b8:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014bb:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014c1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014c4:	7c c4                	jl     80148a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014c6:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cc:	01 d0                	add    %edx,%eax
  8014ce:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014d1:	90                   	nop
  8014d2:	c9                   	leave  
  8014d3:	c3                   	ret    

008014d4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014d4:	55                   	push   %ebp
  8014d5:	89 e5                	mov    %esp,%ebp
  8014d7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014da:	ff 75 08             	pushl  0x8(%ebp)
  8014dd:	e8 c4 f9 ff ff       	call   800ea6 <strlen>
  8014e2:	83 c4 04             	add    $0x4,%esp
  8014e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014e8:	ff 75 0c             	pushl  0xc(%ebp)
  8014eb:	e8 b6 f9 ff ff       	call   800ea6 <strlen>
  8014f0:	83 c4 04             	add    $0x4,%esp
  8014f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014fd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801504:	eb 17                	jmp    80151d <strcconcat+0x49>
		final[s] = str1[s] ;
  801506:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801509:	8b 45 10             	mov    0x10(%ebp),%eax
  80150c:	01 c2                	add    %eax,%edx
  80150e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	01 c8                	add    %ecx,%eax
  801516:	8a 00                	mov    (%eax),%al
  801518:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80151a:	ff 45 fc             	incl   -0x4(%ebp)
  80151d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801520:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801523:	7c e1                	jl     801506 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801525:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80152c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801533:	eb 1f                	jmp    801554 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801535:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801538:	8d 50 01             	lea    0x1(%eax),%edx
  80153b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80153e:	89 c2                	mov    %eax,%edx
  801540:	8b 45 10             	mov    0x10(%ebp),%eax
  801543:	01 c2                	add    %eax,%edx
  801545:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801548:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154b:	01 c8                	add    %ecx,%eax
  80154d:	8a 00                	mov    (%eax),%al
  80154f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801551:	ff 45 f8             	incl   -0x8(%ebp)
  801554:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801557:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80155a:	7c d9                	jl     801535 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80155c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155f:	8b 45 10             	mov    0x10(%ebp),%eax
  801562:	01 d0                	add    %edx,%eax
  801564:	c6 00 00             	movb   $0x0,(%eax)
}
  801567:	90                   	nop
  801568:	c9                   	leave  
  801569:	c3                   	ret    

0080156a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80156a:	55                   	push   %ebp
  80156b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80156d:	8b 45 14             	mov    0x14(%ebp),%eax
  801570:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801576:	8b 45 14             	mov    0x14(%ebp),%eax
  801579:	8b 00                	mov    (%eax),%eax
  80157b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801582:	8b 45 10             	mov    0x10(%ebp),%eax
  801585:	01 d0                	add    %edx,%eax
  801587:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80158d:	eb 0c                	jmp    80159b <strsplit+0x31>
			*string++ = 0;
  80158f:	8b 45 08             	mov    0x8(%ebp),%eax
  801592:	8d 50 01             	lea    0x1(%eax),%edx
  801595:	89 55 08             	mov    %edx,0x8(%ebp)
  801598:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80159b:	8b 45 08             	mov    0x8(%ebp),%eax
  80159e:	8a 00                	mov    (%eax),%al
  8015a0:	84 c0                	test   %al,%al
  8015a2:	74 18                	je     8015bc <strsplit+0x52>
  8015a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a7:	8a 00                	mov    (%eax),%al
  8015a9:	0f be c0             	movsbl %al,%eax
  8015ac:	50                   	push   %eax
  8015ad:	ff 75 0c             	pushl  0xc(%ebp)
  8015b0:	e8 83 fa ff ff       	call   801038 <strchr>
  8015b5:	83 c4 08             	add    $0x8,%esp
  8015b8:	85 c0                	test   %eax,%eax
  8015ba:	75 d3                	jne    80158f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015bf:	8a 00                	mov    (%eax),%al
  8015c1:	84 c0                	test   %al,%al
  8015c3:	74 5a                	je     80161f <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015c8:	8b 00                	mov    (%eax),%eax
  8015ca:	83 f8 0f             	cmp    $0xf,%eax
  8015cd:	75 07                	jne    8015d6 <strsplit+0x6c>
		{
			return 0;
  8015cf:	b8 00 00 00 00       	mov    $0x0,%eax
  8015d4:	eb 66                	jmp    80163c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8015d9:	8b 00                	mov    (%eax),%eax
  8015db:	8d 48 01             	lea    0x1(%eax),%ecx
  8015de:	8b 55 14             	mov    0x14(%ebp),%edx
  8015e1:	89 0a                	mov    %ecx,(%edx)
  8015e3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ed:	01 c2                	add    %eax,%edx
  8015ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015f4:	eb 03                	jmp    8015f9 <strsplit+0x8f>
			string++;
  8015f6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fc:	8a 00                	mov    (%eax),%al
  8015fe:	84 c0                	test   %al,%al
  801600:	74 8b                	je     80158d <strsplit+0x23>
  801602:	8b 45 08             	mov    0x8(%ebp),%eax
  801605:	8a 00                	mov    (%eax),%al
  801607:	0f be c0             	movsbl %al,%eax
  80160a:	50                   	push   %eax
  80160b:	ff 75 0c             	pushl  0xc(%ebp)
  80160e:	e8 25 fa ff ff       	call   801038 <strchr>
  801613:	83 c4 08             	add    $0x8,%esp
  801616:	85 c0                	test   %eax,%eax
  801618:	74 dc                	je     8015f6 <strsplit+0x8c>
			string++;
	}
  80161a:	e9 6e ff ff ff       	jmp    80158d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80161f:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801620:	8b 45 14             	mov    0x14(%ebp),%eax
  801623:	8b 00                	mov    (%eax),%eax
  801625:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80162c:	8b 45 10             	mov    0x10(%ebp),%eax
  80162f:	01 d0                	add    %edx,%eax
  801631:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801637:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80163c:	c9                   	leave  
  80163d:	c3                   	ret    

0080163e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80163e:	55                   	push   %ebp
  80163f:	89 e5                	mov    %esp,%ebp
  801641:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80164a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801651:	eb 4a                	jmp    80169d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801653:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801656:	8b 45 08             	mov    0x8(%ebp),%eax
  801659:	01 c2                	add    %eax,%edx
  80165b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80165e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801661:	01 c8                	add    %ecx,%eax
  801663:	8a 00                	mov    (%eax),%al
  801665:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801667:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80166a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166d:	01 d0                	add    %edx,%eax
  80166f:	8a 00                	mov    (%eax),%al
  801671:	3c 40                	cmp    $0x40,%al
  801673:	7e 25                	jle    80169a <str2lower+0x5c>
  801675:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801678:	8b 45 0c             	mov    0xc(%ebp),%eax
  80167b:	01 d0                	add    %edx,%eax
  80167d:	8a 00                	mov    (%eax),%al
  80167f:	3c 5a                	cmp    $0x5a,%al
  801681:	7f 17                	jg     80169a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801683:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801686:	8b 45 08             	mov    0x8(%ebp),%eax
  801689:	01 d0                	add    %edx,%eax
  80168b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80168e:	8b 55 08             	mov    0x8(%ebp),%edx
  801691:	01 ca                	add    %ecx,%edx
  801693:	8a 12                	mov    (%edx),%dl
  801695:	83 c2 20             	add    $0x20,%edx
  801698:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80169a:	ff 45 fc             	incl   -0x4(%ebp)
  80169d:	ff 75 0c             	pushl  0xc(%ebp)
  8016a0:	e8 01 f8 ff ff       	call   800ea6 <strlen>
  8016a5:	83 c4 04             	add    $0x4,%esp
  8016a8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016ab:	7f a6                	jg     801653 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016b0:	c9                   	leave  
  8016b1:	c3                   	ret    

008016b2 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016b2:	55                   	push   %ebp
  8016b3:	89 e5                	mov    %esp,%ebp
  8016b5:	57                   	push   %edi
  8016b6:	56                   	push   %esi
  8016b7:	53                   	push   %ebx
  8016b8:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016c4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016c7:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016ca:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016cd:	cd 30                	int    $0x30
  8016cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016d5:	83 c4 10             	add    $0x10,%esp
  8016d8:	5b                   	pop    %ebx
  8016d9:	5e                   	pop    %esi
  8016da:	5f                   	pop    %edi
  8016db:	5d                   	pop    %ebp
  8016dc:	c3                   	ret    

008016dd <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016dd:	55                   	push   %ebp
  8016de:	89 e5                	mov    %esp,%ebp
  8016e0:	83 ec 04             	sub    $0x4,%esp
  8016e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8016e6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016e9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016ec:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f3:	6a 00                	push   $0x0
  8016f5:	51                   	push   %ecx
  8016f6:	52                   	push   %edx
  8016f7:	ff 75 0c             	pushl  0xc(%ebp)
  8016fa:	50                   	push   %eax
  8016fb:	6a 00                	push   $0x0
  8016fd:	e8 b0 ff ff ff       	call   8016b2 <syscall>
  801702:	83 c4 18             	add    $0x18,%esp
}
  801705:	90                   	nop
  801706:	c9                   	leave  
  801707:	c3                   	ret    

00801708 <sys_cgetc>:

int
sys_cgetc(void)
{
  801708:	55                   	push   %ebp
  801709:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80170b:	6a 00                	push   $0x0
  80170d:	6a 00                	push   $0x0
  80170f:	6a 00                	push   $0x0
  801711:	6a 00                	push   $0x0
  801713:	6a 00                	push   $0x0
  801715:	6a 02                	push   $0x2
  801717:	e8 96 ff ff ff       	call   8016b2 <syscall>
  80171c:	83 c4 18             	add    $0x18,%esp
}
  80171f:	c9                   	leave  
  801720:	c3                   	ret    

00801721 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801721:	55                   	push   %ebp
  801722:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	6a 00                	push   $0x0
  80172a:	6a 00                	push   $0x0
  80172c:	6a 00                	push   $0x0
  80172e:	6a 03                	push   $0x3
  801730:	e8 7d ff ff ff       	call   8016b2 <syscall>
  801735:	83 c4 18             	add    $0x18,%esp
}
  801738:	90                   	nop
  801739:	c9                   	leave  
  80173a:	c3                   	ret    

0080173b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80173b:	55                   	push   %ebp
  80173c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80173e:	6a 00                	push   $0x0
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	6a 00                	push   $0x0
  801746:	6a 00                	push   $0x0
  801748:	6a 04                	push   $0x4
  80174a:	e8 63 ff ff ff       	call   8016b2 <syscall>
  80174f:	83 c4 18             	add    $0x18,%esp
}
  801752:	90                   	nop
  801753:	c9                   	leave  
  801754:	c3                   	ret    

00801755 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801755:	55                   	push   %ebp
  801756:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801758:	8b 55 0c             	mov    0xc(%ebp),%edx
  80175b:	8b 45 08             	mov    0x8(%ebp),%eax
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	52                   	push   %edx
  801765:	50                   	push   %eax
  801766:	6a 08                	push   $0x8
  801768:	e8 45 ff ff ff       	call   8016b2 <syscall>
  80176d:	83 c4 18             	add    $0x18,%esp
}
  801770:	c9                   	leave  
  801771:	c3                   	ret    

00801772 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
  801775:	56                   	push   %esi
  801776:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801777:	8b 75 18             	mov    0x18(%ebp),%esi
  80177a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80177d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801780:	8b 55 0c             	mov    0xc(%ebp),%edx
  801783:	8b 45 08             	mov    0x8(%ebp),%eax
  801786:	56                   	push   %esi
  801787:	53                   	push   %ebx
  801788:	51                   	push   %ecx
  801789:	52                   	push   %edx
  80178a:	50                   	push   %eax
  80178b:	6a 09                	push   $0x9
  80178d:	e8 20 ff ff ff       	call   8016b2 <syscall>
  801792:	83 c4 18             	add    $0x18,%esp
}
  801795:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801798:	5b                   	pop    %ebx
  801799:	5e                   	pop    %esi
  80179a:	5d                   	pop    %ebp
  80179b:	c3                   	ret    

0080179c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80179c:	55                   	push   %ebp
  80179d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	ff 75 08             	pushl  0x8(%ebp)
  8017aa:	6a 0a                	push   $0xa
  8017ac:	e8 01 ff ff ff       	call   8016b2 <syscall>
  8017b1:	83 c4 18             	add    $0x18,%esp
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017b9:	6a 00                	push   $0x0
  8017bb:	6a 00                	push   $0x0
  8017bd:	6a 00                	push   $0x0
  8017bf:	ff 75 0c             	pushl  0xc(%ebp)
  8017c2:	ff 75 08             	pushl  0x8(%ebp)
  8017c5:	6a 0b                	push   $0xb
  8017c7:	e8 e6 fe ff ff       	call   8016b2 <syscall>
  8017cc:	83 c4 18             	add    $0x18,%esp
}
  8017cf:	c9                   	leave  
  8017d0:	c3                   	ret    

008017d1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017d1:	55                   	push   %ebp
  8017d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 0c                	push   $0xc
  8017e0:	e8 cd fe ff ff       	call   8016b2 <syscall>
  8017e5:	83 c4 18             	add    $0x18,%esp
}
  8017e8:	c9                   	leave  
  8017e9:	c3                   	ret    

008017ea <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017ea:	55                   	push   %ebp
  8017eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017ed:	6a 00                	push   $0x0
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 0d                	push   $0xd
  8017f9:	e8 b4 fe ff ff       	call   8016b2 <syscall>
  8017fe:	83 c4 18             	add    $0x18,%esp
}
  801801:	c9                   	leave  
  801802:	c3                   	ret    

00801803 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801803:	55                   	push   %ebp
  801804:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801806:	6a 00                	push   $0x0
  801808:	6a 00                	push   $0x0
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 0e                	push   $0xe
  801812:	e8 9b fe ff ff       	call   8016b2 <syscall>
  801817:	83 c4 18             	add    $0x18,%esp
}
  80181a:	c9                   	leave  
  80181b:	c3                   	ret    

0080181c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80181c:	55                   	push   %ebp
  80181d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80181f:	6a 00                	push   $0x0
  801821:	6a 00                	push   $0x0
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 0f                	push   $0xf
  80182b:	e8 82 fe ff ff       	call   8016b2 <syscall>
  801830:	83 c4 18             	add    $0x18,%esp
}
  801833:	c9                   	leave  
  801834:	c3                   	ret    

00801835 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801835:	55                   	push   %ebp
  801836:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801838:	6a 00                	push   $0x0
  80183a:	6a 00                	push   $0x0
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	ff 75 08             	pushl  0x8(%ebp)
  801843:	6a 10                	push   $0x10
  801845:	e8 68 fe ff ff       	call   8016b2 <syscall>
  80184a:	83 c4 18             	add    $0x18,%esp
}
  80184d:	c9                   	leave  
  80184e:	c3                   	ret    

0080184f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80184f:	55                   	push   %ebp
  801850:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 11                	push   $0x11
  80185e:	e8 4f fe ff ff       	call   8016b2 <syscall>
  801863:	83 c4 18             	add    $0x18,%esp
}
  801866:	90                   	nop
  801867:	c9                   	leave  
  801868:	c3                   	ret    

00801869 <sys_cputc>:

void
sys_cputc(const char c)
{
  801869:	55                   	push   %ebp
  80186a:	89 e5                	mov    %esp,%ebp
  80186c:	83 ec 04             	sub    $0x4,%esp
  80186f:	8b 45 08             	mov    0x8(%ebp),%eax
  801872:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801875:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801879:	6a 00                	push   $0x0
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	50                   	push   %eax
  801882:	6a 01                	push   $0x1
  801884:	e8 29 fe ff ff       	call   8016b2 <syscall>
  801889:	83 c4 18             	add    $0x18,%esp
}
  80188c:	90                   	nop
  80188d:	c9                   	leave  
  80188e:	c3                   	ret    

0080188f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80188f:	55                   	push   %ebp
  801890:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801892:	6a 00                	push   $0x0
  801894:	6a 00                	push   $0x0
  801896:	6a 00                	push   $0x0
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 14                	push   $0x14
  80189e:	e8 0f fe ff ff       	call   8016b2 <syscall>
  8018a3:	83 c4 18             	add    $0x18,%esp
}
  8018a6:	90                   	nop
  8018a7:	c9                   	leave  
  8018a8:	c3                   	ret    

008018a9 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018a9:	55                   	push   %ebp
  8018aa:	89 e5                	mov    %esp,%ebp
  8018ac:	83 ec 04             	sub    $0x4,%esp
  8018af:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b2:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018b5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018b8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bf:	6a 00                	push   $0x0
  8018c1:	51                   	push   %ecx
  8018c2:	52                   	push   %edx
  8018c3:	ff 75 0c             	pushl  0xc(%ebp)
  8018c6:	50                   	push   %eax
  8018c7:	6a 15                	push   $0x15
  8018c9:	e8 e4 fd ff ff       	call   8016b2 <syscall>
  8018ce:	83 c4 18             	add    $0x18,%esp
}
  8018d1:	c9                   	leave  
  8018d2:	c3                   	ret    

008018d3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018d3:	55                   	push   %ebp
  8018d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018d6:	8b 55 10             	mov    0x10(%ebp),%edx
  8018d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018dc:	6a 00                	push   $0x0
  8018de:	6a 00                	push   $0x0
  8018e0:	52                   	push   %edx
  8018e1:	50                   	push   %eax
  8018e2:	ff 75 08             	pushl  0x8(%ebp)
  8018e5:	6a 16                	push   $0x16
  8018e7:	e8 c6 fd ff ff       	call   8016b2 <syscall>
  8018ec:	83 c4 18             	add    $0x18,%esp
}
  8018ef:	c9                   	leave  
  8018f0:	c3                   	ret    

008018f1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018f1:	55                   	push   %ebp
  8018f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fa:	6a 00                	push   $0x0
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	52                   	push   %edx
  801901:	50                   	push   %eax
  801902:	6a 17                	push   $0x17
  801904:	e8 a9 fd ff ff       	call   8016b2 <syscall>
  801909:	83 c4 18             	add    $0x18,%esp
}
  80190c:	c9                   	leave  
  80190d:	c3                   	ret    

0080190e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80190e:	55                   	push   %ebp
  80190f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801911:	8b 55 0c             	mov    0xc(%ebp),%edx
  801914:	8b 45 08             	mov    0x8(%ebp),%eax
  801917:	6a 00                	push   $0x0
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	52                   	push   %edx
  80191e:	50                   	push   %eax
  80191f:	6a 18                	push   $0x18
  801921:	e8 8c fd ff ff       	call   8016b2 <syscall>
  801926:	83 c4 18             	add    $0x18,%esp
}
  801929:	c9                   	leave  
  80192a:	c3                   	ret    

0080192b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80192b:	55                   	push   %ebp
  80192c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80192e:	8b 45 08             	mov    0x8(%ebp),%eax
  801931:	6a 00                	push   $0x0
  801933:	ff 75 14             	pushl  0x14(%ebp)
  801936:	ff 75 10             	pushl  0x10(%ebp)
  801939:	ff 75 0c             	pushl  0xc(%ebp)
  80193c:	50                   	push   %eax
  80193d:	6a 19                	push   $0x19
  80193f:	e8 6e fd ff ff       	call   8016b2 <syscall>
  801944:	83 c4 18             	add    $0x18,%esp
}
  801947:	c9                   	leave  
  801948:	c3                   	ret    

00801949 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801949:	55                   	push   %ebp
  80194a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80194c:	8b 45 08             	mov    0x8(%ebp),%eax
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	50                   	push   %eax
  801958:	6a 1a                	push   $0x1a
  80195a:	e8 53 fd ff ff       	call   8016b2 <syscall>
  80195f:	83 c4 18             	add    $0x18,%esp
}
  801962:	90                   	nop
  801963:	c9                   	leave  
  801964:	c3                   	ret    

00801965 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801965:	55                   	push   %ebp
  801966:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801968:	8b 45 08             	mov    0x8(%ebp),%eax
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	50                   	push   %eax
  801974:	6a 1b                	push   $0x1b
  801976:	e8 37 fd ff ff       	call   8016b2 <syscall>
  80197b:	83 c4 18             	add    $0x18,%esp
}
  80197e:	c9                   	leave  
  80197f:	c3                   	ret    

00801980 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801980:	55                   	push   %ebp
  801981:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 05                	push   $0x5
  80198f:	e8 1e fd ff ff       	call   8016b2 <syscall>
  801994:	83 c4 18             	add    $0x18,%esp
}
  801997:	c9                   	leave  
  801998:	c3                   	ret    

00801999 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801999:	55                   	push   %ebp
  80199a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80199c:	6a 00                	push   $0x0
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 06                	push   $0x6
  8019a8:	e8 05 fd ff ff       	call   8016b2 <syscall>
  8019ad:	83 c4 18             	add    $0x18,%esp
}
  8019b0:	c9                   	leave  
  8019b1:	c3                   	ret    

008019b2 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019b2:	55                   	push   %ebp
  8019b3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019b5:	6a 00                	push   $0x0
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 07                	push   $0x7
  8019c1:	e8 ec fc ff ff       	call   8016b2 <syscall>
  8019c6:	83 c4 18             	add    $0x18,%esp
}
  8019c9:	c9                   	leave  
  8019ca:	c3                   	ret    

008019cb <sys_exit_env>:


void sys_exit_env(void)
{
  8019cb:	55                   	push   %ebp
  8019cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019ce:	6a 00                	push   $0x0
  8019d0:	6a 00                	push   $0x0
  8019d2:	6a 00                	push   $0x0
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 1c                	push   $0x1c
  8019da:	e8 d3 fc ff ff       	call   8016b2 <syscall>
  8019df:	83 c4 18             	add    $0x18,%esp
}
  8019e2:	90                   	nop
  8019e3:	c9                   	leave  
  8019e4:	c3                   	ret    

008019e5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019e5:	55                   	push   %ebp
  8019e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019e8:	6a 00                	push   $0x0
  8019ea:	6a 00                	push   $0x0
  8019ec:	ff 75 10             	pushl  0x10(%ebp)
  8019ef:	ff 75 0c             	pushl  0xc(%ebp)
  8019f2:	ff 75 08             	pushl  0x8(%ebp)
  8019f5:	6a 13                	push   $0x13
  8019f7:	e8 b6 fc ff ff       	call   8016b2 <syscall>
  8019fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ff:	90                   	nop
}
  801a00:	c9                   	leave  
  801a01:	c3                   	ret    

00801a02 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a02:	55                   	push   %ebp
  801a03:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a05:	6a 00                	push   $0x0
  801a07:	6a 00                	push   $0x0
  801a09:	6a 00                	push   $0x0
  801a0b:	6a 00                	push   $0x0
  801a0d:	6a 00                	push   $0x0
  801a0f:	6a 1e                	push   $0x1e
  801a11:	e8 9c fc ff ff       	call   8016b2 <syscall>
  801a16:	83 c4 18             	add    $0x18,%esp
}
  801a19:	c9                   	leave  
  801a1a:	c3                   	ret    

00801a1b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a1b:	55                   	push   %ebp
  801a1c:	89 e5                	mov    %esp,%ebp
  801a1e:	83 ec 04             	sub    $0x4,%esp
  801a21:	8b 45 08             	mov    0x8(%ebp),%eax
  801a24:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a27:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	50                   	push   %eax
  801a34:	6a 1f                	push   $0x1f
  801a36:	e8 77 fc ff ff       	call   8016b2 <syscall>
  801a3b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a3e:	90                   	nop
}
  801a3f:	c9                   	leave  
  801a40:	c3                   	ret    

00801a41 <rsttst>:
void rsttst()
{
  801a41:	55                   	push   %ebp
  801a42:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 00                	push   $0x0
  801a4e:	6a 21                	push   $0x21
  801a50:	e8 5d fc ff ff       	call   8016b2 <syscall>
  801a55:	83 c4 18             	add    $0x18,%esp
	return ;
  801a58:	90                   	nop
}
  801a59:	c9                   	leave  
  801a5a:	c3                   	ret    

00801a5b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a5b:	55                   	push   %ebp
  801a5c:	89 e5                	mov    %esp,%ebp
  801a5e:	83 ec 04             	sub    $0x4,%esp
  801a61:	8b 45 14             	mov    0x14(%ebp),%eax
  801a64:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a67:	8b 55 18             	mov    0x18(%ebp),%edx
  801a6a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a6e:	52                   	push   %edx
  801a6f:	50                   	push   %eax
  801a70:	ff 75 10             	pushl  0x10(%ebp)
  801a73:	ff 75 0c             	pushl  0xc(%ebp)
  801a76:	ff 75 08             	pushl  0x8(%ebp)
  801a79:	6a 20                	push   $0x20
  801a7b:	e8 32 fc ff ff       	call   8016b2 <syscall>
  801a80:	83 c4 18             	add    $0x18,%esp
	return ;
  801a83:	90                   	nop
}
  801a84:	c9                   	leave  
  801a85:	c3                   	ret    

00801a86 <chktst>:
void chktst(uint32 n)
{
  801a86:	55                   	push   %ebp
  801a87:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a89:	6a 00                	push   $0x0
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	ff 75 08             	pushl  0x8(%ebp)
  801a94:	6a 22                	push   $0x22
  801a96:	e8 17 fc ff ff       	call   8016b2 <syscall>
  801a9b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a9e:	90                   	nop
}
  801a9f:	c9                   	leave  
  801aa0:	c3                   	ret    

00801aa1 <inctst>:

void inctst()
{
  801aa1:	55                   	push   %ebp
  801aa2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801aa4:	6a 00                	push   $0x0
  801aa6:	6a 00                	push   $0x0
  801aa8:	6a 00                	push   $0x0
  801aaa:	6a 00                	push   $0x0
  801aac:	6a 00                	push   $0x0
  801aae:	6a 23                	push   $0x23
  801ab0:	e8 fd fb ff ff       	call   8016b2 <syscall>
  801ab5:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab8:	90                   	nop
}
  801ab9:	c9                   	leave  
  801aba:	c3                   	ret    

00801abb <gettst>:
uint32 gettst()
{
  801abb:	55                   	push   %ebp
  801abc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801abe:	6a 00                	push   $0x0
  801ac0:	6a 00                	push   $0x0
  801ac2:	6a 00                	push   $0x0
  801ac4:	6a 00                	push   $0x0
  801ac6:	6a 00                	push   $0x0
  801ac8:	6a 24                	push   $0x24
  801aca:	e8 e3 fb ff ff       	call   8016b2 <syscall>
  801acf:	83 c4 18             	add    $0x18,%esp
}
  801ad2:	c9                   	leave  
  801ad3:	c3                   	ret    

00801ad4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801ad4:	55                   	push   %ebp
  801ad5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801ad7:	6a 00                	push   $0x0
  801ad9:	6a 00                	push   $0x0
  801adb:	6a 00                	push   $0x0
  801add:	6a 00                	push   $0x0
  801adf:	6a 00                	push   $0x0
  801ae1:	6a 25                	push   $0x25
  801ae3:	e8 ca fb ff ff       	call   8016b2 <syscall>
  801ae8:	83 c4 18             	add    $0x18,%esp
  801aeb:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801af0:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801af5:	c9                   	leave  
  801af6:	c3                   	ret    

00801af7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801af7:	55                   	push   %ebp
  801af8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801afa:	8b 45 08             	mov    0x8(%ebp),%eax
  801afd:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b02:	6a 00                	push   $0x0
  801b04:	6a 00                	push   $0x0
  801b06:	6a 00                	push   $0x0
  801b08:	6a 00                	push   $0x0
  801b0a:	ff 75 08             	pushl  0x8(%ebp)
  801b0d:	6a 26                	push   $0x26
  801b0f:	e8 9e fb ff ff       	call   8016b2 <syscall>
  801b14:	83 c4 18             	add    $0x18,%esp
	return ;
  801b17:	90                   	nop
}
  801b18:	c9                   	leave  
  801b19:	c3                   	ret    

00801b1a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b1a:	55                   	push   %ebp
  801b1b:	89 e5                	mov    %esp,%ebp
  801b1d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b1e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b21:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b24:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b27:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2a:	6a 00                	push   $0x0
  801b2c:	53                   	push   %ebx
  801b2d:	51                   	push   %ecx
  801b2e:	52                   	push   %edx
  801b2f:	50                   	push   %eax
  801b30:	6a 27                	push   $0x27
  801b32:	e8 7b fb ff ff       	call   8016b2 <syscall>
  801b37:	83 c4 18             	add    $0x18,%esp
}
  801b3a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b3d:	c9                   	leave  
  801b3e:	c3                   	ret    

00801b3f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b3f:	55                   	push   %ebp
  801b40:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b42:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b45:	8b 45 08             	mov    0x8(%ebp),%eax
  801b48:	6a 00                	push   $0x0
  801b4a:	6a 00                	push   $0x0
  801b4c:	6a 00                	push   $0x0
  801b4e:	52                   	push   %edx
  801b4f:	50                   	push   %eax
  801b50:	6a 28                	push   $0x28
  801b52:	e8 5b fb ff ff       	call   8016b2 <syscall>
  801b57:	83 c4 18             	add    $0x18,%esp
}
  801b5a:	c9                   	leave  
  801b5b:	c3                   	ret    

00801b5c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b5c:	55                   	push   %ebp
  801b5d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b5f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b62:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b65:	8b 45 08             	mov    0x8(%ebp),%eax
  801b68:	6a 00                	push   $0x0
  801b6a:	51                   	push   %ecx
  801b6b:	ff 75 10             	pushl  0x10(%ebp)
  801b6e:	52                   	push   %edx
  801b6f:	50                   	push   %eax
  801b70:	6a 29                	push   $0x29
  801b72:	e8 3b fb ff ff       	call   8016b2 <syscall>
  801b77:	83 c4 18             	add    $0x18,%esp
}
  801b7a:	c9                   	leave  
  801b7b:	c3                   	ret    

00801b7c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b7c:	55                   	push   %ebp
  801b7d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b7f:	6a 00                	push   $0x0
  801b81:	6a 00                	push   $0x0
  801b83:	ff 75 10             	pushl  0x10(%ebp)
  801b86:	ff 75 0c             	pushl  0xc(%ebp)
  801b89:	ff 75 08             	pushl  0x8(%ebp)
  801b8c:	6a 12                	push   $0x12
  801b8e:	e8 1f fb ff ff       	call   8016b2 <syscall>
  801b93:	83 c4 18             	add    $0x18,%esp
	return ;
  801b96:	90                   	nop
}
  801b97:	c9                   	leave  
  801b98:	c3                   	ret    

00801b99 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b99:	55                   	push   %ebp
  801b9a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b9c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba2:	6a 00                	push   $0x0
  801ba4:	6a 00                	push   $0x0
  801ba6:	6a 00                	push   $0x0
  801ba8:	52                   	push   %edx
  801ba9:	50                   	push   %eax
  801baa:	6a 2a                	push   $0x2a
  801bac:	e8 01 fb ff ff       	call   8016b2 <syscall>
  801bb1:	83 c4 18             	add    $0x18,%esp
	return;
  801bb4:	90                   	nop
}
  801bb5:	c9                   	leave  
  801bb6:	c3                   	ret    

00801bb7 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bb7:	55                   	push   %ebp
  801bb8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bba:	6a 00                	push   $0x0
  801bbc:	6a 00                	push   $0x0
  801bbe:	6a 00                	push   $0x0
  801bc0:	6a 00                	push   $0x0
  801bc2:	6a 00                	push   $0x0
  801bc4:	6a 2b                	push   $0x2b
  801bc6:	e8 e7 fa ff ff       	call   8016b2 <syscall>
  801bcb:	83 c4 18             	add    $0x18,%esp
}
  801bce:	c9                   	leave  
  801bcf:	c3                   	ret    

00801bd0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bd0:	55                   	push   %ebp
  801bd1:	89 e5                	mov    %esp,%ebp
  801bd3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bd6:	83 ec 04             	sub    $0x4,%esp
  801bd9:	68 68 2b 80 00       	push   $0x802b68
  801bde:	68 0a 01 00 00       	push   $0x10a
  801be3:	68 78 2b 80 00       	push   $0x802b78
  801be8:	e8 12 e9 ff ff       	call   8004ff <_panic>

00801bed <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bed:	55                   	push   %ebp
  801bee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bf0:	6a 00                	push   $0x0
  801bf2:	6a 00                	push   $0x0
  801bf4:	6a 00                	push   $0x0
  801bf6:	ff 75 0c             	pushl  0xc(%ebp)
  801bf9:	ff 75 08             	pushl  0x8(%ebp)
  801bfc:	6a 33                	push   $0x33
  801bfe:	e8 af fa ff ff       	call   8016b2 <syscall>
  801c03:	83 c4 18             	add    $0x18,%esp
	return;
  801c06:	90                   	nop
}
  801c07:	c9                   	leave  
  801c08:	c3                   	ret    

00801c09 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c09:	55                   	push   %ebp
  801c0a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c0c:	6a 00                	push   $0x0
  801c0e:	6a 00                	push   $0x0
  801c10:	6a 00                	push   $0x0
  801c12:	ff 75 0c             	pushl  0xc(%ebp)
  801c15:	ff 75 08             	pushl  0x8(%ebp)
  801c18:	6a 34                	push   $0x34
  801c1a:	e8 93 fa ff ff       	call   8016b2 <syscall>
  801c1f:	83 c4 18             	add    $0x18,%esp
	return ;
  801c22:	90                   	nop
}
  801c23:	c9                   	leave  
  801c24:	c3                   	ret    

00801c25 <ipc_create_data_message>:

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg)
{
  801c25:	55                   	push   %ebp
  801c26:	89 e5                	mov    %esp,%ebp
  801c28:	83 ec 18             	sub    $0x18,%esp
  801c2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c2e:	66 89 45 f4          	mov    %ax,-0xc(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if (msg == NULL || length > MSG_MAX_SIZE || (length > 0 && data == NULL))
  801c32:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801c36:	74 15                	je     801c4d <ipc_create_data_message+0x28>
  801c38:	66 81 7d f4 80 00    	cmpw   $0x80,-0xc(%ebp)
  801c3e:	77 0d                	ja     801c4d <ipc_create_data_message+0x28>
  801c40:	66 83 7d f4 00       	cmpw   $0x0,-0xc(%ebp)
  801c45:	74 0d                	je     801c54 <ipc_create_data_message+0x2f>
  801c47:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c4b:	75 07                	jne    801c54 <ipc_create_data_message+0x2f>
			return E_MB_INV_MSG;
  801c4d:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801c52:	eb 4c                	jmp    801ca0 <ipc_create_data_message+0x7b>

		msg->type = MSG_DATA;
  801c54:	8b 45 10             	mov    0x10(%ebp),%eax
  801c57:	c6 40 08 01          	movb   $0x1,0x8(%eax)
		msg->length = length;
  801c5b:	8b 55 10             	mov    0x10(%ebp),%edx
  801c5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c61:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
		memset(msg->data, 0, MSG_MAX_SIZE);
  801c68:	8b 45 10             	mov    0x10(%ebp),%eax
  801c6b:	83 c0 09             	add    $0x9,%eax
  801c6e:	83 ec 04             	sub    $0x4,%esp
  801c71:	68 80 00 00 00       	push   $0x80
  801c76:	6a 00                	push   $0x0
  801c78:	50                   	push   %eax
  801c79:	e8 16 f4 ff ff       	call   801094 <memset>
  801c7e:	83 c4 10             	add    $0x10,%esp
		memcpy(msg->data, data, length);
  801c81:	0f b7 45 f4          	movzwl -0xc(%ebp),%eax
  801c85:	8b 55 10             	mov    0x10(%ebp),%edx
  801c88:	83 c2 09             	add    $0x9,%edx
  801c8b:	83 ec 04             	sub    $0x4,%esp
  801c8e:	50                   	push   %eax
  801c8f:	ff 75 08             	pushl  0x8(%ebp)
  801c92:	52                   	push   %edx
  801c93:	e8 9f f4 ff ff       	call   801137 <memcpy>
  801c98:	83 c4 10             	add    $0x10,%esp
	return 0;
  801c9b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ca0:	c9                   	leave  
  801ca1:	c3                   	ret    

00801ca2 <ipc_send>:
int ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801ca2:	55                   	push   %ebp
  801ca3:	89 e5                	mov    %esp,%ebp
  801ca5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if (msg == NULL)
  801ca8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801cac:	75 07                	jne    801cb5 <ipc_send+0x13>
			return E_MB_OPER_FAILED;
  801cae:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cb3:	eb 69                	jmp    801d1e <ipc_send+0x7c>
		if (msg->senderID != (uint32)myEnv->env_id)
  801cb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb8:	8b 10                	mov    (%eax),%edx
  801cba:	a1 20 30 80 00       	mov    0x803020,%eax
  801cbf:	8b 00                	mov    (%eax),%eax
  801cc1:	39 c2                	cmp    %eax,%edx
  801cc3:	74 07                	je     801ccc <ipc_send+0x2a>
			return E_MB_OPER_FAILED;
  801cc5:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cca:	eb 52                	jmp    801d1e <ipc_send+0x7c>
		if (msg->type == MSG_DATA && msg->length > MSG_MAX_SIZE)
  801ccc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ccf:	8a 40 08             	mov    0x8(%eax),%al
  801cd2:	3c 01                	cmp    $0x1,%al
  801cd4:	75 17                	jne    801ced <ipc_send+0x4b>
  801cd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cd9:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801ce0:	66 3d 80 00          	cmp    $0x80,%ax
  801ce4:	76 07                	jbe    801ced <ipc_send+0x4b>
			return E_MB_OPER_FAILED;
  801ce6:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ceb:	eb 31                	jmp    801d1e <ipc_send+0x7c>

		int ret = sys_ipc_send(destMailboxHandle, msg);
  801ced:	83 ec 08             	sub    $0x8,%esp
  801cf0:	ff 75 0c             	pushl  0xc(%ebp)
  801cf3:	ff 75 08             	pushl  0x8(%ebp)
  801cf6:	e8 83 02 00 00       	call   801f7e <sys_ipc_send>
  801cfb:	83 c4 10             	add    $0x10,%esp
  801cfe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (ret < 0)
  801d01:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d05:	79 14                	jns    801d1b <ipc_send+0x79>
			panic("ipc_send: sys_ipc_send failed with error %d", ret);
  801d07:	ff 75 f4             	pushl  -0xc(%ebp)
  801d0a:	68 88 2b 80 00       	push   $0x802b88
  801d0f:	6a 27                	push   $0x27
  801d11:	68 b4 2b 80 00       	push   $0x802bb4
  801d16:	e8 e4 e7 ff ff       	call   8004ff <_panic>
		return ret;
  801d1b:	8b 45 f4             	mov    -0xc(%ebp),%eax

}
  801d1e:	c9                   	leave  
  801d1f:	c3                   	ret    

00801d20 <ipc_receive>:
int ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801d20:	55                   	push   %ebp
  801d21:	89 e5                	mov    %esp,%ebp
  801d23:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if (msg == NULL || msg->length > MSG_MAX_SIZE)
  801d26:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d2a:	74 10                	je     801d3c <ipc_receive+0x1c>
  801d2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d2f:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801d36:	66 3d 80 00          	cmp    $0x80,%ax
  801d3a:	76 07                	jbe    801d43 <ipc_receive+0x23>
			return E_MB_OPER_FAILED;
  801d3c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d41:	eb 54                	jmp    801d97 <ipc_receive+0x77>
		if (msg->receiverID != (uint32)myEnv->env_id && msg->receiverID != UINT_MAX)
  801d43:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d46:	8b 50 04             	mov    0x4(%eax),%edx
  801d49:	a1 20 30 80 00       	mov    0x803020,%eax
  801d4e:	8b 00                	mov    (%eax),%eax
  801d50:	39 c2                	cmp    %eax,%edx
  801d52:	74 12                	je     801d66 <ipc_receive+0x46>
  801d54:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d57:	8b 40 04             	mov    0x4(%eax),%eax
  801d5a:	83 f8 ff             	cmp    $0xffffffff,%eax
  801d5d:	74 07                	je     801d66 <ipc_receive+0x46>
			return E_MB_OPER_FAILED;
  801d5f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d64:	eb 31                	jmp    801d97 <ipc_receive+0x77>

		int ret = sys_ipc_receive(srcMailboxHandle, msg);
  801d66:	83 ec 08             	sub    $0x8,%esp
  801d69:	ff 75 0c             	pushl  0xc(%ebp)
  801d6c:	ff 75 08             	pushl  0x8(%ebp)
  801d6f:	e8 2c 02 00 00       	call   801fa0 <sys_ipc_receive>
  801d74:	83 c4 10             	add    $0x10,%esp
  801d77:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (ret < 0)
  801d7a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d7e:	79 14                	jns    801d94 <ipc_receive+0x74>
			panic("ipc_receive: sys_ipc_receive failed with error %d", ret);
  801d80:	ff 75 f4             	pushl  -0xc(%ebp)
  801d83:	68 c0 2b 80 00       	push   $0x802bc0
  801d88:	6a 38                	push   $0x38
  801d8a:	68 b4 2b 80 00       	push   $0x802bb4
  801d8f:	e8 6b e7 ff ff       	call   8004ff <_panic>
		return ret;
  801d94:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d97:	c9                   	leave  
  801d98:	c3                   	ret    

00801d99 <ipc_broadcast>:
int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801d99:	55                   	push   %ebp
  801d9a:	89 e5                	mov    %esp,%ebp
  801d9c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	panic("ipc_broadcast() is not implemented yet...!!");
  801d9f:	83 ec 04             	sub    $0x4,%esp
  801da2:	68 f4 2b 80 00       	push   $0x802bf4
  801da7:	6a 40                	push   $0x40
  801da9:	68 b4 2b 80 00       	push   $0x802bb4
  801dae:	e8 4c e7 ff ff       	call   8004ff <_panic>

00801db3 <ipc_create_mailbox>:
}

/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801db3:	55                   	push   %ebp
  801db4:	89 e5                	mov    %esp,%ebp
  801db6:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801db9:	a1 20 30 80 00       	mov    0x803020,%eax
  801dbe:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801dc4:	83 f8 20             	cmp    $0x20,%eax
  801dc7:	75 21                	jne    801dea <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801dc9:	a1 20 30 80 00       	mov    0x803020,%eax
  801dce:	8b 00                	mov    (%eax),%eax
  801dd0:	83 ec 04             	sub    $0x4,%esp
  801dd3:	50                   	push   %eax
  801dd4:	68 20 2c 80 00       	push   $0x802c20
  801dd9:	6a 7c                	push   $0x7c
  801ddb:	e8 1a ea ff ff       	call   8007fa <cprintf_colored>
  801de0:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801de3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801de8:	eb 21                	jmp    801e0b <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801dea:	83 ec 0c             	sub    $0xc,%esp
  801ded:	ff 75 08             	pushl  0x8(%ebp)
  801df0:	e8 48 01 00 00       	call   801f3d <sys_ipc_create_mailbox>
  801df5:	83 c4 10             	add    $0x10,%esp
  801df8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801dfb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dff:	79 07                	jns    801e08 <ipc_create_mailbox+0x55>
  801e01:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e06:	eb 03                	jmp    801e0b <ipc_create_mailbox+0x58>
	return ret;
  801e08:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e0b:	c9                   	leave  
  801e0c:	c3                   	ret    

00801e0d <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801e0d:	55                   	push   %ebp
  801e0e:	89 e5                	mov    %esp,%ebp
  801e10:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801e13:	83 ec 0c             	sub    $0xc,%esp
  801e16:	ff 75 08             	pushl  0x8(%ebp)
  801e19:	e8 40 01 00 00       	call   801f5e <sys_ipc_delete_mailbox>
  801e1e:	83 c4 10             	add    $0x10,%esp
  801e21:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801e24:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e28:	79 07                	jns    801e31 <ipc_delete_mailbox+0x24>
  801e2a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e2f:	eb 05                	jmp    801e36 <ipc_delete_mailbox+0x29>
	return 0;
  801e31:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e36:	c9                   	leave  
  801e37:	c3                   	ret    

00801e38 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801e38:	55                   	push   %ebp
  801e39:	89 e5                	mov    %esp,%ebp
  801e3b:	83 ec 28             	sub    $0x28,%esp
  801e3e:	8b 45 10             	mov    0x10(%ebp),%eax
  801e41:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801e44:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801e48:	75 21                	jne    801e6b <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801e4a:	a1 20 30 80 00       	mov    0x803020,%eax
  801e4f:	8b 00                	mov    (%eax),%eax
  801e51:	ff 75 0c             	pushl  0xc(%ebp)
  801e54:	50                   	push   %eax
  801e55:	68 54 2c 80 00       	push   $0x802c54
  801e5a:	6a 7c                	push   $0x7c
  801e5c:	e8 99 e9 ff ff       	call   8007fa <cprintf_colored>
  801e61:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801e64:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e69:	eb 5a                	jmp    801ec5 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801e6b:	a1 20 30 80 00       	mov    0x803020,%eax
  801e70:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801e76:	83 f8 20             	cmp    $0x20,%eax
  801e79:	75 21                	jne    801e9c <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801e7b:	a1 20 30 80 00       	mov    0x803020,%eax
  801e80:	8b 00                	mov    (%eax),%eax
  801e82:	83 ec 04             	sub    $0x4,%esp
  801e85:	50                   	push   %eax
  801e86:	68 94 2c 80 00       	push   $0x802c94
  801e8b:	6a 7c                	push   $0x7c
  801e8d:	e8 68 e9 ff ff       	call   8007fa <cprintf_colored>
  801e92:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801e95:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801e9a:	eb 29                	jmp    801ec5 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801e9c:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801ea0:	83 ec 04             	sub    $0x4,%esp
  801ea3:	50                   	push   %eax
  801ea4:	ff 75 0c             	pushl  0xc(%ebp)
  801ea7:	ff 75 08             	pushl  0x8(%ebp)
  801eaa:	e8 43 00 00 00       	call   801ef2 <sys_ipc_connect>
  801eaf:	83 c4 10             	add    $0x10,%esp
  801eb2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801eb5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801eb9:	79 07                	jns    801ec2 <ipc_connect+0x8a>
  801ebb:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ec0:	eb 03                	jmp    801ec5 <ipc_connect+0x8d>
		return ret;
  801ec2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ec5:	c9                   	leave  
  801ec6:	c3                   	ret    

00801ec7 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801ec7:	55                   	push   %ebp
  801ec8:	89 e5                	mov    %esp,%ebp
  801eca:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801ecd:	83 ec 0c             	sub    $0xc,%esp
  801ed0:	ff 75 08             	pushl  0x8(%ebp)
  801ed3:	e8 45 00 00 00       	call   801f1d <sys_ipc_disconnect>
  801ed8:	83 c4 10             	add    $0x10,%esp
  801edb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801ede:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ee2:	79 07                	jns    801eeb <ipc_disconnect+0x24>
  801ee4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ee9:	eb 05                	jmp    801ef0 <ipc_disconnect+0x29>
	return 0;
  801eeb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ef0:	c9                   	leave  
  801ef1:	c3                   	ret    

00801ef2 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801ef2:	55                   	push   %ebp
  801ef3:	89 e5                	mov    %esp,%ebp
  801ef5:	83 ec 18             	sub    $0x18,%esp
  801ef8:	8b 45 10             	mov    0x10(%ebp),%eax
  801efb:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801efe:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801f02:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f05:	83 ec 08             	sub    $0x8,%esp
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	52                   	push   %edx
  801f0d:	50                   	push   %eax
  801f0e:	ff 75 08             	pushl  0x8(%ebp)
  801f11:	6a 2c                	push   $0x2c
  801f13:	e8 9a f7 ff ff       	call   8016b2 <syscall>
  801f18:	83 c4 20             	add    $0x20,%esp
}
  801f1b:	c9                   	leave  
  801f1c:	c3                   	ret    

00801f1d <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801f1d:	55                   	push   %ebp
  801f1e:	89 e5                	mov    %esp,%ebp
  801f20:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801f23:	83 ec 08             	sub    $0x8,%esp
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	6a 00                	push   $0x0
  801f2e:	ff 75 08             	pushl  0x8(%ebp)
  801f31:	6a 2d                	push   $0x2d
  801f33:	e8 7a f7 ff ff       	call   8016b2 <syscall>
  801f38:	83 c4 20             	add    $0x20,%esp
}
  801f3b:	c9                   	leave  
  801f3c:	c3                   	ret    

00801f3d <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  801f3d:	55                   	push   %ebp
  801f3e:	89 e5                	mov    %esp,%ebp
  801f40:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  801f43:	8b 45 08             	mov    0x8(%ebp),%eax
  801f46:	83 ec 08             	sub    $0x8,%esp
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 00                	push   $0x0
  801f4f:	6a 00                	push   $0x0
  801f51:	50                   	push   %eax
  801f52:	6a 2e                	push   $0x2e
  801f54:	e8 59 f7 ff ff       	call   8016b2 <syscall>
  801f59:	83 c4 20             	add    $0x20,%esp
}
  801f5c:	c9                   	leave  
  801f5d:	c3                   	ret    

00801f5e <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  801f5e:	55                   	push   %ebp
  801f5f:	89 e5                	mov    %esp,%ebp
  801f61:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  801f64:	83 ec 08             	sub    $0x8,%esp
  801f67:	6a 00                	push   $0x0
  801f69:	6a 00                	push   $0x0
  801f6b:	6a 00                	push   $0x0
  801f6d:	6a 00                	push   $0x0
  801f6f:	ff 75 08             	pushl  0x8(%ebp)
  801f72:	6a 2f                	push   $0x2f
  801f74:	e8 39 f7 ff ff       	call   8016b2 <syscall>
  801f79:	83 c4 20             	add    $0x20,%esp
}
  801f7c:	c9                   	leave  
  801f7d:	c3                   	ret    

00801f7e <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801f7e:	55                   	push   %ebp
  801f7f:	89 e5                	mov    %esp,%ebp
  801f81:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801f84:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f87:	83 ec 08             	sub    $0x8,%esp
  801f8a:	6a 00                	push   $0x0
  801f8c:	6a 00                	push   $0x0
  801f8e:	6a 00                	push   $0x0
  801f90:	50                   	push   %eax
  801f91:	ff 75 08             	pushl  0x8(%ebp)
  801f94:	6a 30                	push   $0x30
  801f96:	e8 17 f7 ff ff       	call   8016b2 <syscall>
  801f9b:	83 c4 20             	add    $0x20,%esp
}
  801f9e:	c9                   	leave  
  801f9f:	c3                   	ret    

00801fa0 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801fa0:	55                   	push   %ebp
  801fa1:	89 e5                	mov    %esp,%ebp
  801fa3:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  801fa6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa9:	83 ec 08             	sub    $0x8,%esp
  801fac:	6a 00                	push   $0x0
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	50                   	push   %eax
  801fb3:	ff 75 08             	pushl  0x8(%ebp)
  801fb6:	6a 31                	push   $0x31
  801fb8:	e8 f5 f6 ff ff       	call   8016b2 <syscall>
  801fbd:	83 c4 20             	add    $0x20,%esp
}
  801fc0:	c9                   	leave  
  801fc1:	c3                   	ret    

00801fc2 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801fc2:	55                   	push   %ebp
  801fc3:	89 e5                	mov    %esp,%ebp
  801fc5:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801fc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fcb:	83 ec 08             	sub    $0x8,%esp
  801fce:	6a 00                	push   $0x0
  801fd0:	6a 00                	push   $0x0
  801fd2:	6a 00                	push   $0x0
  801fd4:	50                   	push   %eax
  801fd5:	ff 75 08             	pushl  0x8(%ebp)
  801fd8:	6a 32                	push   $0x32
  801fda:	e8 d3 f6 ff ff       	call   8016b2 <syscall>
  801fdf:	83 c4 20             	add    $0x20,%esp
}
  801fe2:	c9                   	leave  
  801fe3:	c3                   	ret    

00801fe4 <__udivdi3>:
  801fe4:	55                   	push   %ebp
  801fe5:	57                   	push   %edi
  801fe6:	56                   	push   %esi
  801fe7:	53                   	push   %ebx
  801fe8:	83 ec 1c             	sub    $0x1c,%esp
  801feb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801fef:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ff3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801ff7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801ffb:	89 ca                	mov    %ecx,%edx
  801ffd:	89 f8                	mov    %edi,%eax
  801fff:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802003:	85 f6                	test   %esi,%esi
  802005:	75 2d                	jne    802034 <__udivdi3+0x50>
  802007:	39 cf                	cmp    %ecx,%edi
  802009:	77 65                	ja     802070 <__udivdi3+0x8c>
  80200b:	89 fd                	mov    %edi,%ebp
  80200d:	85 ff                	test   %edi,%edi
  80200f:	75 0b                	jne    80201c <__udivdi3+0x38>
  802011:	b8 01 00 00 00       	mov    $0x1,%eax
  802016:	31 d2                	xor    %edx,%edx
  802018:	f7 f7                	div    %edi
  80201a:	89 c5                	mov    %eax,%ebp
  80201c:	31 d2                	xor    %edx,%edx
  80201e:	89 c8                	mov    %ecx,%eax
  802020:	f7 f5                	div    %ebp
  802022:	89 c1                	mov    %eax,%ecx
  802024:	89 d8                	mov    %ebx,%eax
  802026:	f7 f5                	div    %ebp
  802028:	89 cf                	mov    %ecx,%edi
  80202a:	89 fa                	mov    %edi,%edx
  80202c:	83 c4 1c             	add    $0x1c,%esp
  80202f:	5b                   	pop    %ebx
  802030:	5e                   	pop    %esi
  802031:	5f                   	pop    %edi
  802032:	5d                   	pop    %ebp
  802033:	c3                   	ret    
  802034:	39 ce                	cmp    %ecx,%esi
  802036:	77 28                	ja     802060 <__udivdi3+0x7c>
  802038:	0f bd fe             	bsr    %esi,%edi
  80203b:	83 f7 1f             	xor    $0x1f,%edi
  80203e:	75 40                	jne    802080 <__udivdi3+0x9c>
  802040:	39 ce                	cmp    %ecx,%esi
  802042:	72 0a                	jb     80204e <__udivdi3+0x6a>
  802044:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802048:	0f 87 9e 00 00 00    	ja     8020ec <__udivdi3+0x108>
  80204e:	b8 01 00 00 00       	mov    $0x1,%eax
  802053:	89 fa                	mov    %edi,%edx
  802055:	83 c4 1c             	add    $0x1c,%esp
  802058:	5b                   	pop    %ebx
  802059:	5e                   	pop    %esi
  80205a:	5f                   	pop    %edi
  80205b:	5d                   	pop    %ebp
  80205c:	c3                   	ret    
  80205d:	8d 76 00             	lea    0x0(%esi),%esi
  802060:	31 ff                	xor    %edi,%edi
  802062:	31 c0                	xor    %eax,%eax
  802064:	89 fa                	mov    %edi,%edx
  802066:	83 c4 1c             	add    $0x1c,%esp
  802069:	5b                   	pop    %ebx
  80206a:	5e                   	pop    %esi
  80206b:	5f                   	pop    %edi
  80206c:	5d                   	pop    %ebp
  80206d:	c3                   	ret    
  80206e:	66 90                	xchg   %ax,%ax
  802070:	89 d8                	mov    %ebx,%eax
  802072:	f7 f7                	div    %edi
  802074:	31 ff                	xor    %edi,%edi
  802076:	89 fa                	mov    %edi,%edx
  802078:	83 c4 1c             	add    $0x1c,%esp
  80207b:	5b                   	pop    %ebx
  80207c:	5e                   	pop    %esi
  80207d:	5f                   	pop    %edi
  80207e:	5d                   	pop    %ebp
  80207f:	c3                   	ret    
  802080:	bd 20 00 00 00       	mov    $0x20,%ebp
  802085:	89 eb                	mov    %ebp,%ebx
  802087:	29 fb                	sub    %edi,%ebx
  802089:	89 f9                	mov    %edi,%ecx
  80208b:	d3 e6                	shl    %cl,%esi
  80208d:	89 c5                	mov    %eax,%ebp
  80208f:	88 d9                	mov    %bl,%cl
  802091:	d3 ed                	shr    %cl,%ebp
  802093:	89 e9                	mov    %ebp,%ecx
  802095:	09 f1                	or     %esi,%ecx
  802097:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80209b:	89 f9                	mov    %edi,%ecx
  80209d:	d3 e0                	shl    %cl,%eax
  80209f:	89 c5                	mov    %eax,%ebp
  8020a1:	89 d6                	mov    %edx,%esi
  8020a3:	88 d9                	mov    %bl,%cl
  8020a5:	d3 ee                	shr    %cl,%esi
  8020a7:	89 f9                	mov    %edi,%ecx
  8020a9:	d3 e2                	shl    %cl,%edx
  8020ab:	8b 44 24 08          	mov    0x8(%esp),%eax
  8020af:	88 d9                	mov    %bl,%cl
  8020b1:	d3 e8                	shr    %cl,%eax
  8020b3:	09 c2                	or     %eax,%edx
  8020b5:	89 d0                	mov    %edx,%eax
  8020b7:	89 f2                	mov    %esi,%edx
  8020b9:	f7 74 24 0c          	divl   0xc(%esp)
  8020bd:	89 d6                	mov    %edx,%esi
  8020bf:	89 c3                	mov    %eax,%ebx
  8020c1:	f7 e5                	mul    %ebp
  8020c3:	39 d6                	cmp    %edx,%esi
  8020c5:	72 19                	jb     8020e0 <__udivdi3+0xfc>
  8020c7:	74 0b                	je     8020d4 <__udivdi3+0xf0>
  8020c9:	89 d8                	mov    %ebx,%eax
  8020cb:	31 ff                	xor    %edi,%edi
  8020cd:	e9 58 ff ff ff       	jmp    80202a <__udivdi3+0x46>
  8020d2:	66 90                	xchg   %ax,%ax
  8020d4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8020d8:	89 f9                	mov    %edi,%ecx
  8020da:	d3 e2                	shl    %cl,%edx
  8020dc:	39 c2                	cmp    %eax,%edx
  8020de:	73 e9                	jae    8020c9 <__udivdi3+0xe5>
  8020e0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8020e3:	31 ff                	xor    %edi,%edi
  8020e5:	e9 40 ff ff ff       	jmp    80202a <__udivdi3+0x46>
  8020ea:	66 90                	xchg   %ax,%ax
  8020ec:	31 c0                	xor    %eax,%eax
  8020ee:	e9 37 ff ff ff       	jmp    80202a <__udivdi3+0x46>
  8020f3:	90                   	nop

008020f4 <__umoddi3>:
  8020f4:	55                   	push   %ebp
  8020f5:	57                   	push   %edi
  8020f6:	56                   	push   %esi
  8020f7:	53                   	push   %ebx
  8020f8:	83 ec 1c             	sub    $0x1c,%esp
  8020fb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8020ff:	8b 74 24 34          	mov    0x34(%esp),%esi
  802103:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802107:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80210b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80210f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802113:	89 f3                	mov    %esi,%ebx
  802115:	89 fa                	mov    %edi,%edx
  802117:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80211b:	89 34 24             	mov    %esi,(%esp)
  80211e:	85 c0                	test   %eax,%eax
  802120:	75 1a                	jne    80213c <__umoddi3+0x48>
  802122:	39 f7                	cmp    %esi,%edi
  802124:	0f 86 a2 00 00 00    	jbe    8021cc <__umoddi3+0xd8>
  80212a:	89 c8                	mov    %ecx,%eax
  80212c:	89 f2                	mov    %esi,%edx
  80212e:	f7 f7                	div    %edi
  802130:	89 d0                	mov    %edx,%eax
  802132:	31 d2                	xor    %edx,%edx
  802134:	83 c4 1c             	add    $0x1c,%esp
  802137:	5b                   	pop    %ebx
  802138:	5e                   	pop    %esi
  802139:	5f                   	pop    %edi
  80213a:	5d                   	pop    %ebp
  80213b:	c3                   	ret    
  80213c:	39 f0                	cmp    %esi,%eax
  80213e:	0f 87 ac 00 00 00    	ja     8021f0 <__umoddi3+0xfc>
  802144:	0f bd e8             	bsr    %eax,%ebp
  802147:	83 f5 1f             	xor    $0x1f,%ebp
  80214a:	0f 84 ac 00 00 00    	je     8021fc <__umoddi3+0x108>
  802150:	bf 20 00 00 00       	mov    $0x20,%edi
  802155:	29 ef                	sub    %ebp,%edi
  802157:	89 fe                	mov    %edi,%esi
  802159:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80215d:	89 e9                	mov    %ebp,%ecx
  80215f:	d3 e0                	shl    %cl,%eax
  802161:	89 d7                	mov    %edx,%edi
  802163:	89 f1                	mov    %esi,%ecx
  802165:	d3 ef                	shr    %cl,%edi
  802167:	09 c7                	or     %eax,%edi
  802169:	89 e9                	mov    %ebp,%ecx
  80216b:	d3 e2                	shl    %cl,%edx
  80216d:	89 14 24             	mov    %edx,(%esp)
  802170:	89 d8                	mov    %ebx,%eax
  802172:	d3 e0                	shl    %cl,%eax
  802174:	89 c2                	mov    %eax,%edx
  802176:	8b 44 24 08          	mov    0x8(%esp),%eax
  80217a:	d3 e0                	shl    %cl,%eax
  80217c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802180:	8b 44 24 08          	mov    0x8(%esp),%eax
  802184:	89 f1                	mov    %esi,%ecx
  802186:	d3 e8                	shr    %cl,%eax
  802188:	09 d0                	or     %edx,%eax
  80218a:	d3 eb                	shr    %cl,%ebx
  80218c:	89 da                	mov    %ebx,%edx
  80218e:	f7 f7                	div    %edi
  802190:	89 d3                	mov    %edx,%ebx
  802192:	f7 24 24             	mull   (%esp)
  802195:	89 c6                	mov    %eax,%esi
  802197:	89 d1                	mov    %edx,%ecx
  802199:	39 d3                	cmp    %edx,%ebx
  80219b:	0f 82 87 00 00 00    	jb     802228 <__umoddi3+0x134>
  8021a1:	0f 84 91 00 00 00    	je     802238 <__umoddi3+0x144>
  8021a7:	8b 54 24 04          	mov    0x4(%esp),%edx
  8021ab:	29 f2                	sub    %esi,%edx
  8021ad:	19 cb                	sbb    %ecx,%ebx
  8021af:	89 d8                	mov    %ebx,%eax
  8021b1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8021b5:	d3 e0                	shl    %cl,%eax
  8021b7:	89 e9                	mov    %ebp,%ecx
  8021b9:	d3 ea                	shr    %cl,%edx
  8021bb:	09 d0                	or     %edx,%eax
  8021bd:	89 e9                	mov    %ebp,%ecx
  8021bf:	d3 eb                	shr    %cl,%ebx
  8021c1:	89 da                	mov    %ebx,%edx
  8021c3:	83 c4 1c             	add    $0x1c,%esp
  8021c6:	5b                   	pop    %ebx
  8021c7:	5e                   	pop    %esi
  8021c8:	5f                   	pop    %edi
  8021c9:	5d                   	pop    %ebp
  8021ca:	c3                   	ret    
  8021cb:	90                   	nop
  8021cc:	89 fd                	mov    %edi,%ebp
  8021ce:	85 ff                	test   %edi,%edi
  8021d0:	75 0b                	jne    8021dd <__umoddi3+0xe9>
  8021d2:	b8 01 00 00 00       	mov    $0x1,%eax
  8021d7:	31 d2                	xor    %edx,%edx
  8021d9:	f7 f7                	div    %edi
  8021db:	89 c5                	mov    %eax,%ebp
  8021dd:	89 f0                	mov    %esi,%eax
  8021df:	31 d2                	xor    %edx,%edx
  8021e1:	f7 f5                	div    %ebp
  8021e3:	89 c8                	mov    %ecx,%eax
  8021e5:	f7 f5                	div    %ebp
  8021e7:	89 d0                	mov    %edx,%eax
  8021e9:	e9 44 ff ff ff       	jmp    802132 <__umoddi3+0x3e>
  8021ee:	66 90                	xchg   %ax,%ax
  8021f0:	89 c8                	mov    %ecx,%eax
  8021f2:	89 f2                	mov    %esi,%edx
  8021f4:	83 c4 1c             	add    $0x1c,%esp
  8021f7:	5b                   	pop    %ebx
  8021f8:	5e                   	pop    %esi
  8021f9:	5f                   	pop    %edi
  8021fa:	5d                   	pop    %ebp
  8021fb:	c3                   	ret    
  8021fc:	3b 04 24             	cmp    (%esp),%eax
  8021ff:	72 06                	jb     802207 <__umoddi3+0x113>
  802201:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802205:	77 0f                	ja     802216 <__umoddi3+0x122>
  802207:	89 f2                	mov    %esi,%edx
  802209:	29 f9                	sub    %edi,%ecx
  80220b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80220f:	89 14 24             	mov    %edx,(%esp)
  802212:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802216:	8b 44 24 04          	mov    0x4(%esp),%eax
  80221a:	8b 14 24             	mov    (%esp),%edx
  80221d:	83 c4 1c             	add    $0x1c,%esp
  802220:	5b                   	pop    %ebx
  802221:	5e                   	pop    %esi
  802222:	5f                   	pop    %edi
  802223:	5d                   	pop    %ebp
  802224:	c3                   	ret    
  802225:	8d 76 00             	lea    0x0(%esi),%esi
  802228:	2b 04 24             	sub    (%esp),%eax
  80222b:	19 fa                	sbb    %edi,%edx
  80222d:	89 d1                	mov    %edx,%ecx
  80222f:	89 c6                	mov    %eax,%esi
  802231:	e9 71 ff ff ff       	jmp    8021a7 <__umoddi3+0xb3>
  802236:	66 90                	xchg   %ax,%ax
  802238:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80223c:	72 ea                	jb     802228 <__umoddi3+0x134>
  80223e:	89 d9                	mov    %ebx,%ecx
  802240:	e9 62 ff ff ff       	jmp    8021a7 <__umoddi3+0xb3>
