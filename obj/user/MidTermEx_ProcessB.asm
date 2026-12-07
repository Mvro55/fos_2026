
obj/user/MidTermEx_ProcessB:     file format elf32-i386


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
  800031:	e8 6c 02 00 00       	call   8002a2 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 68             	sub    $0x68,%esp
	printStats = 0;
  80003e:	c7 05 00 40 80 00 00 	movl   $0x0,0x804000
  800045:	00 00 00 

	int32 parentenvID = sys_getparentenvid();
  800048:	e8 1f 1f 00 00       	call   801f6c <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 60 2f 80 00       	push   $0x802f60
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 cd 1b 00 00       	call   801c2d <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 62 2f 80 00       	push   $0x802f62
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 b7 1b 00 00       	call   801c2d <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int * finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 6b 2f 80 00       	push   $0x802f6b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 a1 1b 00 00       	call   801c2d <sget>
  80008c:	83 c4 10             	add    $0x10,%esp
  80008f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	struct semaphore T, finished, finishedCountMutex ;
	struct uspinlock *sT, *sfinishedCountMutex;

	if (*protType == 1)
  800092:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800095:	8b 00                	mov    (%eax),%eax
  800097:	83 f8 01             	cmp    $0x1,%eax
  80009a:	75 47                	jne    8000e3 <_main+0xab>
	{
		T = get_semaphore(parentenvID, "T");
  80009c:	8d 45 bc             	lea    -0x44(%ebp),%eax
  80009f:	83 ec 04             	sub    $0x4,%esp
  8000a2:	68 79 2f 80 00       	push   $0x802f79
  8000a7:	ff 75 ec             	pushl  -0x14(%ebp)
  8000aa:	50                   	push   %eax
  8000ab:	e8 74 28 00 00       	call   802924 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 7b 2f 80 00       	push   $0x802f7b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 5d 28 00 00       	call   802924 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 84 2f 80 00       	push   $0x802f84
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 46 28 00 00       	call   802924 <get_semaphore>
  8000de:	83 c4 0c             	add    $0xc,%esp
  8000e1:	eb 36                	jmp    800119 <_main+0xe1>
	}
	else if (*protType == 2)
  8000e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8000e6:	8b 00                	mov    (%eax),%eax
  8000e8:	83 f8 02             	cmp    $0x2,%eax
  8000eb:	75 2c                	jne    800119 <_main+0xe1>
	{
		sT = sget(parentenvID, "T");
  8000ed:	83 ec 08             	sub    $0x8,%esp
  8000f0:	68 79 2f 80 00       	push   $0x802f79
  8000f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000f8:	e8 30 1b 00 00       	call   801c2d <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 84 2f 80 00       	push   $0x802f84
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 1a 1b 00 00       	call   801c2d <sget>
  800113:	83 c4 10             	add    $0x10,%esp
  800116:	89 45 f0             	mov    %eax,-0x10(%ebp)
	}

	/*[2] DO THE JOB*/
	int Z ;
	if (*protType == 1)
  800119:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80011c:	8b 00                	mov    (%eax),%eax
  80011e:	83 f8 01             	cmp    $0x1,%eax
  800121:	75 10                	jne    800133 <_main+0xfb>
	{
		wait_semaphore(T);
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	ff 75 bc             	pushl  -0x44(%ebp)
  800129:	e8 10 28 00 00       	call   80293e <wait_semaphore>
  80012e:	83 c4 10             	add    $0x10,%esp
  800131:	eb 18                	jmp    80014b <_main+0x113>
	}
	else if (*protType == 2)
  800133:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800136:	8b 00                	mov    (%eax),%eax
  800138:	83 f8 02             	cmp    $0x2,%eax
  80013b:	75 0e                	jne    80014b <_main+0x113>
	{
		acquire_uspinlock(sT);
  80013d:	83 ec 0c             	sub    $0xc,%esp
  800140:	ff 75 f4             	pushl  -0xc(%ebp)
  800143:	e8 42 29 00 00       	call   802a8a <acquire_uspinlock>
  800148:	83 c4 10             	add    $0x10,%esp
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80014b:	0f 31                	rdtsc  
  80014d:	89 45 ac             	mov    %eax,-0x54(%ebp)
  800150:	89 55 b0             	mov    %edx,-0x50(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800153:	8b 45 ac             	mov    -0x54(%ebp),%eax
  800156:	8b 55 b0             	mov    -0x50(%ebp),%edx
  800159:	89 45 c0             	mov    %eax,-0x40(%ebp)
  80015c:	89 55 c4             	mov    %edx,-0x3c(%ebp)
	}

	//random delay
	delay = RAND(2000, 10000);
  80015f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  800162:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  800167:	ba 00 00 00 00       	mov    $0x0,%edx
  80016c:	f7 f1                	div    %ecx
  80016e:	89 d0                	mov    %edx,%eax
  800170:	05 d0 07 00 00       	add    $0x7d0,%eax
  800175:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  800178:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80017b:	83 ec 0c             	sub    $0xc,%esp
  80017e:	50                   	push   %eax
  80017f:	e8 f9 27 00 00       	call   80297d <env_sleep>
  800184:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	Z = (*X) + 1 ;
  800187:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80018a:	8b 00                	mov    (%eax),%eax
  80018c:	40                   	inc    %eax
  80018d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800190:	0f 31                	rdtsc  
  800192:	89 45 a4             	mov    %eax,-0x5c(%ebp)
  800195:	89 55 a8             	mov    %edx,-0x58(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800198:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80019b:	8b 55 a8             	mov    -0x58(%ebp),%edx
  80019e:	89 45 c8             	mov    %eax,-0x38(%ebp)
  8001a1:	89 55 cc             	mov    %edx,-0x34(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  8001a4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8001a7:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  8001ac:	ba 00 00 00 00       	mov    $0x0,%edx
  8001b1:	f7 f1                	div    %ecx
  8001b3:	89 d0                	mov    %edx,%eax
  8001b5:	05 d0 07 00 00       	add    $0x7d0,%eax
  8001ba:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  8001bd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	50                   	push   %eax
  8001c4:	e8 b4 27 00 00       	call   80297d <env_sleep>
  8001c9:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	(*X) = Z ;
  8001cc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8001cf:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8001d2:	89 10                	mov    %edx,(%eax)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8001d4:	0f 31                	rdtsc  
  8001d6:	89 45 9c             	mov    %eax,-0x64(%ebp)
  8001d9:	89 55 a0             	mov    %edx,-0x60(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8001dc:	8b 45 9c             	mov    -0x64(%ebp),%eax
  8001df:	8b 55 a0             	mov    -0x60(%ebp),%edx
  8001e2:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8001e5:	89 55 d4             	mov    %edx,-0x2c(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  8001e8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8001eb:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  8001f0:	ba 00 00 00 00       	mov    $0x0,%edx
  8001f5:	f7 f1                	div    %ecx
  8001f7:	89 d0                	mov    %edx,%eax
  8001f9:	05 d0 07 00 00       	add    $0x7d0,%eax
  8001fe:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  800201:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800204:	83 ec 0c             	sub    $0xc,%esp
  800207:	50                   	push   %eax
  800208:	e8 70 27 00 00       	call   80297d <env_sleep>
  80020d:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	/*[3] DECLARE FINISHING*/
	if (*protType == 1)
  800210:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800213:	8b 00                	mov    (%eax),%eax
  800215:	83 f8 01             	cmp    $0x1,%eax
  800218:	75 39                	jne    800253 <_main+0x21b>
	{
		signal_semaphore(finished);
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	ff 75 b8             	pushl  -0x48(%ebp)
  800220:	e8 33 27 00 00       	call   802958 <signal_semaphore>
  800225:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022e:	e8 0b 27 00 00       	call   80293e <wait_semaphore>
  800233:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  800236:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800239:	8b 00                	mov    (%eax),%eax
  80023b:	8d 50 01             	lea    0x1(%eax),%edx
  80023e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800241:	89 10                	mov    %edx,(%eax)
		}
		signal_semaphore(finishedCountMutex);
  800243:	83 ec 0c             	sub    $0xc,%esp
  800246:	ff 75 b4             	pushl  -0x4c(%ebp)
  800249:	e8 0a 27 00 00       	call   802958 <signal_semaphore>
  80024e:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
		}
		sys_unlock_cons();
	}
}
  800251:	eb 4c                	jmp    80029f <_main+0x267>
		{
			(*finishedCount)++ ;
		}
		signal_semaphore(finishedCountMutex);
	}
	else if (*protType == 2)
  800253:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800256:	8b 00                	mov    (%eax),%eax
  800258:	83 f8 02             	cmp    $0x2,%eax
  80025b:	75 2b                	jne    800288 <_main+0x250>
	{
		acquire_uspinlock(sfinishedCountMutex);
  80025d:	83 ec 0c             	sub    $0xc,%esp
  800260:	ff 75 f0             	pushl  -0x10(%ebp)
  800263:	e8 22 28 00 00       	call   802a8a <acquire_uspinlock>
  800268:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  80026b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80026e:	8b 00                	mov    (%eax),%eax
  800270:	8d 50 01             	lea    0x1(%eax),%edx
  800273:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800276:	89 10                	mov    %edx,(%eax)
		}
		release_uspinlock(sfinishedCountMutex);
  800278:	83 ec 0c             	sub    $0xc,%esp
  80027b:	ff 75 f0             	pushl  -0x10(%ebp)
  80027e:	e8 39 28 00 00       	call   802abc <release_uspinlock>
  800283:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
		}
		sys_unlock_cons();
	}
}
  800286:	eb 17                	jmp    80029f <_main+0x267>
			(*finishedCount)++ ;
		}
		release_uspinlock(sfinishedCountMutex);
	}else
	{
		sys_lock_cons();
  800288:	e8 4e 1a 00 00       	call   801cdb <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800290:	8b 00                	mov    (%eax),%eax
  800292:	8d 50 01             	lea    0x1(%eax),%edx
  800295:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800298:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029a:	e8 56 1a 00 00       	call   801cf5 <sys_unlock_cons>
	}
}
  80029f:	90                   	nop
  8002a0:	c9                   	leave  
  8002a1:	c3                   	ret    

008002a2 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002a2:	55                   	push   %ebp
  8002a3:	89 e5                	mov    %esp,%ebp
  8002a5:	57                   	push   %edi
  8002a6:	56                   	push   %esi
  8002a7:	53                   	push   %ebx
  8002a8:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002ae:	e8 a0 1c 00 00       	call   801f53 <sys_getenvindex>
  8002b3:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002b9:	89 d0                	mov    %edx,%eax
  8002bb:	c1 e0 03             	shl    $0x3,%eax
  8002be:	01 d0                	add    %edx,%eax
  8002c0:	c1 e0 06             	shl    $0x6,%eax
  8002c3:	01 d0                	add    %edx,%eax
  8002c5:	c1 e0 03             	shl    $0x3,%eax
  8002c8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002cd:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d7:	8a 40 10             	mov    0x10(%eax),%al
  8002da:	84 c0                	test   %al,%al
  8002dc:	74 0d                	je     8002eb <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002de:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e3:	83 c0 10             	add    $0x10,%eax
  8002e6:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002eb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002ef:	7e 0a                	jle    8002fb <libmain+0x59>
		binaryname = argv[0];
  8002f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f4:	8b 00                	mov    (%eax),%eax
  8002f6:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8002fb:	83 ec 08             	sub    $0x8,%esp
  8002fe:	ff 75 0c             	pushl  0xc(%ebp)
  800301:	ff 75 08             	pushl  0x8(%ebp)
  800304:	e8 2f fd ff ff       	call   800038 <_main>
  800309:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80030c:	a1 00 40 80 00       	mov    0x804000,%eax
  800311:	85 c0                	test   %eax,%eax
  800313:	0f 84 d3 01 00 00    	je     8004ec <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800319:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80031f:	bb 13 31 80 00       	mov    $0x803113,%ebx
  800324:	ba 0e 00 00 00       	mov    $0xe,%edx
  800329:	89 c7                	mov    %eax,%edi
  80032b:	89 de                	mov    %ebx,%esi
  80032d:	89 d1                	mov    %edx,%ecx
  80032f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800331:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800337:	b9 56 00 00 00       	mov    $0x56,%ecx
  80033c:	b0 00                	mov    $0x0,%al
  80033e:	89 d7                	mov    %edx,%edi
  800340:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800342:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800349:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80034c:	83 ec 08             	sub    $0x8,%esp
  80034f:	50                   	push   %eax
  800350:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800356:	50                   	push   %eax
  800357:	e8 f7 1d 00 00       	call   802153 <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 77 19 00 00       	call   801cdb <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 b0 2f 80 00       	push   $0x802fb0
  80036c:	e8 8d 02 00 00       	call   8005fe <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 f1 1d 00 00       	call   802171 <sys_get_optimal_num_faults>
  800380:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800383:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800389:	bb 77 31 80 00       	mov    $0x803177,%ebx
  80038e:	ba 11 00 00 00       	mov    $0x11,%edx
  800393:	89 c7                	mov    %eax,%edi
  800395:	89 de                	mov    %ebx,%esi
  800397:	89 d1                	mov    %edx,%ecx
  800399:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80039b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80039e:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003a3:	b0 00                	mov    $0x0,%al
  8003a5:	89 d7                	mov    %edx,%edi
  8003a7:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003a9:	83 ec 08             	sub    $0x8,%esp
  8003ac:	ff 75 dc             	pushl  -0x24(%ebp)
  8003af:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003b5:	50                   	push   %eax
  8003b6:	e8 98 1d 00 00       	call   802153 <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 d8 2f 80 00       	push   $0x802fd8
  8003c9:	e8 30 02 00 00       	call   8005fe <cprintf>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	eb 59                	jmp    80042c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d8:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003de:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e3:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003e9:	83 ec 04             	sub    $0x4,%esp
  8003ec:	52                   	push   %edx
  8003ed:	50                   	push   %eax
  8003ee:	68 fc 2f 80 00       	push   $0x802ffc
  8003f3:	e8 06 02 00 00       	call   8005fe <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fb:	a1 20 40 80 00       	mov    0x804020,%eax
  800400:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800406:	a1 20 40 80 00       	mov    0x804020,%eax
  80040b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800411:	a1 20 40 80 00       	mov    0x804020,%eax
  800416:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80041c:	51                   	push   %ecx
  80041d:	52                   	push   %edx
  80041e:	50                   	push   %eax
  80041f:	68 28 30 80 00       	push   $0x803028
  800424:	e8 d5 01 00 00       	call   8005fe <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 85 30 80 00       	push   $0x803085
  800440:	e8 b9 01 00 00       	call   8005fe <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 9e 30 80 00       	push   $0x80309e
  800450:	e8 a9 01 00 00       	call   8005fe <cprintf>
  800455:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800458:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80045f:	eb 28                	jmp    800489 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800461:	a1 20 40 80 00       	mov    0x804020,%eax
  800466:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800469:	81 c2 74 04 00 00    	add    $0x474,%edx
  80046f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800472:	83 ec 04             	sub    $0x4,%esp
  800475:	50                   	push   %eax
  800476:	ff 75 e4             	pushl  -0x1c(%ebp)
  800479:	68 ba 30 80 00       	push   $0x8030ba
  80047e:	e8 7b 01 00 00       	call   8005fe <cprintf>
  800483:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800486:	ff 45 e4             	incl   -0x1c(%ebp)
  800489:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80048d:	7e d2                	jle    800461 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80048f:	83 ec 0c             	sub    $0xc,%esp
  800492:	68 c9 30 80 00       	push   $0x8030c9
  800497:	e8 62 01 00 00       	call   8005fe <cprintf>
  80049c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80049f:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004aa:	83 ec 08             	sub    $0x8,%esp
  8004ad:	50                   	push   %eax
  8004ae:	68 d0 30 80 00       	push   $0x8030d0
  8004b3:	e8 46 01 00 00       	call   8005fe <cprintf>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bb:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c0:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004c6:	83 ec 08             	sub    $0x8,%esp
  8004c9:	50                   	push   %eax
  8004ca:	68 f0 30 80 00       	push   $0x8030f0
  8004cf:	e8 2a 01 00 00       	call   8005fe <cprintf>
  8004d4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d7:	83 ec 0c             	sub    $0xc,%esp
  8004da:	68 b0 2f 80 00       	push   $0x802fb0
  8004df:	e8 1a 01 00 00       	call   8005fe <cprintf>
  8004e4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e7:	e8 09 18 00 00       	call   801cf5 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004ec:	e8 1f 00 00 00       	call   800510 <exit>
}
  8004f1:	90                   	nop
  8004f2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004f5:	5b                   	pop    %ebx
  8004f6:	5e                   	pop    %esi
  8004f7:	5f                   	pop    %edi
  8004f8:	5d                   	pop    %ebp
  8004f9:	c3                   	ret    

008004fa <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004fa:	55                   	push   %ebp
  8004fb:	89 e5                	mov    %esp,%ebp
  8004fd:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800500:	83 ec 0c             	sub    $0xc,%esp
  800503:	6a 00                	push   $0x0
  800505:	e8 15 1a 00 00       	call   801f1f <sys_destroy_env>
  80050a:	83 c4 10             	add    $0x10,%esp
}
  80050d:	90                   	nop
  80050e:	c9                   	leave  
  80050f:	c3                   	ret    

00800510 <exit>:

void
exit(void)
{
  800510:	55                   	push   %ebp
  800511:	89 e5                	mov    %esp,%ebp
  800513:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800516:	e8 6a 1a 00 00       	call   801f85 <sys_exit_env>
}
  80051b:	90                   	nop
  80051c:	c9                   	leave  
  80051d:	c3                   	ret    

0080051e <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80051e:	55                   	push   %ebp
  80051f:	89 e5                	mov    %esp,%ebp
  800521:	53                   	push   %ebx
  800522:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800525:	8b 45 0c             	mov    0xc(%ebp),%eax
  800528:	8b 00                	mov    (%eax),%eax
  80052a:	8d 48 01             	lea    0x1(%eax),%ecx
  80052d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800530:	89 0a                	mov    %ecx,(%edx)
  800532:	8b 55 08             	mov    0x8(%ebp),%edx
  800535:	88 d1                	mov    %dl,%cl
  800537:	8b 55 0c             	mov    0xc(%ebp),%edx
  80053a:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80053e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800541:	8b 00                	mov    (%eax),%eax
  800543:	3d ff 00 00 00       	cmp    $0xff,%eax
  800548:	75 30                	jne    80057a <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80054a:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800550:	a0 40 40 80 00       	mov    0x804040,%al
  800555:	0f b6 c0             	movzbl %al,%eax
  800558:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80055b:	8b 09                	mov    (%ecx),%ecx
  80055d:	89 cb                	mov    %ecx,%ebx
  80055f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800562:	83 c1 08             	add    $0x8,%ecx
  800565:	52                   	push   %edx
  800566:	50                   	push   %eax
  800567:	53                   	push   %ebx
  800568:	51                   	push   %ecx
  800569:	e8 29 17 00 00       	call   801c97 <sys_cputs>
  80056e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800571:	8b 45 0c             	mov    0xc(%ebp),%eax
  800574:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80057a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057d:	8b 40 04             	mov    0x4(%eax),%eax
  800580:	8d 50 01             	lea    0x1(%eax),%edx
  800583:	8b 45 0c             	mov    0xc(%ebp),%eax
  800586:	89 50 04             	mov    %edx,0x4(%eax)
}
  800589:	90                   	nop
  80058a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80058d:	c9                   	leave  
  80058e:	c3                   	ret    

0080058f <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80058f:	55                   	push   %ebp
  800590:	89 e5                	mov    %esp,%ebp
  800592:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800598:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80059f:	00 00 00 
	b.cnt = 0;
  8005a2:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005a9:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005ac:	ff 75 0c             	pushl  0xc(%ebp)
  8005af:	ff 75 08             	pushl  0x8(%ebp)
  8005b2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005b8:	50                   	push   %eax
  8005b9:	68 1e 05 80 00       	push   $0x80051e
  8005be:	e8 5a 02 00 00       	call   80081d <vprintfmt>
  8005c3:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005c6:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8005cc:	a0 40 40 80 00       	mov    0x804040,%al
  8005d1:	0f b6 c0             	movzbl %al,%eax
  8005d4:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005da:	52                   	push   %edx
  8005db:	50                   	push   %eax
  8005dc:	51                   	push   %ecx
  8005dd:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005e3:	83 c0 08             	add    $0x8,%eax
  8005e6:	50                   	push   %eax
  8005e7:	e8 ab 16 00 00       	call   801c97 <sys_cputs>
  8005ec:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005ef:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8005f6:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005fc:	c9                   	leave  
  8005fd:	c3                   	ret    

008005fe <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005fe:	55                   	push   %ebp
  8005ff:	89 e5                	mov    %esp,%ebp
  800601:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800604:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  80060b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80060e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800611:	8b 45 08             	mov    0x8(%ebp),%eax
  800614:	83 ec 08             	sub    $0x8,%esp
  800617:	ff 75 f4             	pushl  -0xc(%ebp)
  80061a:	50                   	push   %eax
  80061b:	e8 6f ff ff ff       	call   80058f <vcprintf>
  800620:	83 c4 10             	add    $0x10,%esp
  800623:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800626:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800629:	c9                   	leave  
  80062a:	c3                   	ret    

0080062b <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80062b:	55                   	push   %ebp
  80062c:	89 e5                	mov    %esp,%ebp
  80062e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800631:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800638:	8b 45 08             	mov    0x8(%ebp),%eax
  80063b:	c1 e0 08             	shl    $0x8,%eax
  80063e:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800643:	8d 45 0c             	lea    0xc(%ebp),%eax
  800646:	83 c0 04             	add    $0x4,%eax
  800649:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80064c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80064f:	83 ec 08             	sub    $0x8,%esp
  800652:	ff 75 f4             	pushl  -0xc(%ebp)
  800655:	50                   	push   %eax
  800656:	e8 34 ff ff ff       	call   80058f <vcprintf>
  80065b:	83 c4 10             	add    $0x10,%esp
  80065e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800661:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  800668:	07 00 00 

	return cnt;
  80066b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80066e:	c9                   	leave  
  80066f:	c3                   	ret    

00800670 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800670:	55                   	push   %ebp
  800671:	89 e5                	mov    %esp,%ebp
  800673:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800676:	e8 60 16 00 00       	call   801cdb <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80067b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80067e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800681:	8b 45 08             	mov    0x8(%ebp),%eax
  800684:	83 ec 08             	sub    $0x8,%esp
  800687:	ff 75 f4             	pushl  -0xc(%ebp)
  80068a:	50                   	push   %eax
  80068b:	e8 ff fe ff ff       	call   80058f <vcprintf>
  800690:	83 c4 10             	add    $0x10,%esp
  800693:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800696:	e8 5a 16 00 00       	call   801cf5 <sys_unlock_cons>
	return cnt;
  80069b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80069e:	c9                   	leave  
  80069f:	c3                   	ret    

008006a0 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006a0:	55                   	push   %ebp
  8006a1:	89 e5                	mov    %esp,%ebp
  8006a3:	53                   	push   %ebx
  8006a4:	83 ec 14             	sub    $0x14,%esp
  8006a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8006aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006b3:	8b 45 18             	mov    0x18(%ebp),%eax
  8006b6:	ba 00 00 00 00       	mov    $0x0,%edx
  8006bb:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006be:	77 55                	ja     800715 <printnum+0x75>
  8006c0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006c3:	72 05                	jb     8006ca <printnum+0x2a>
  8006c5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006c8:	77 4b                	ja     800715 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006ca:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006cd:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006d0:	8b 45 18             	mov    0x18(%ebp),%eax
  8006d3:	ba 00 00 00 00       	mov    $0x0,%edx
  8006d8:	52                   	push   %edx
  8006d9:	50                   	push   %eax
  8006da:	ff 75 f4             	pushl  -0xc(%ebp)
  8006dd:	ff 75 f0             	pushl  -0x10(%ebp)
  8006e0:	e8 03 26 00 00       	call   802ce8 <__udivdi3>
  8006e5:	83 c4 10             	add    $0x10,%esp
  8006e8:	83 ec 04             	sub    $0x4,%esp
  8006eb:	ff 75 20             	pushl  0x20(%ebp)
  8006ee:	53                   	push   %ebx
  8006ef:	ff 75 18             	pushl  0x18(%ebp)
  8006f2:	52                   	push   %edx
  8006f3:	50                   	push   %eax
  8006f4:	ff 75 0c             	pushl  0xc(%ebp)
  8006f7:	ff 75 08             	pushl  0x8(%ebp)
  8006fa:	e8 a1 ff ff ff       	call   8006a0 <printnum>
  8006ff:	83 c4 20             	add    $0x20,%esp
  800702:	eb 1a                	jmp    80071e <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800704:	83 ec 08             	sub    $0x8,%esp
  800707:	ff 75 0c             	pushl  0xc(%ebp)
  80070a:	ff 75 20             	pushl  0x20(%ebp)
  80070d:	8b 45 08             	mov    0x8(%ebp),%eax
  800710:	ff d0                	call   *%eax
  800712:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800715:	ff 4d 1c             	decl   0x1c(%ebp)
  800718:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80071c:	7f e6                	jg     800704 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80071e:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800721:	bb 00 00 00 00       	mov    $0x0,%ebx
  800726:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800729:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80072c:	53                   	push   %ebx
  80072d:	51                   	push   %ecx
  80072e:	52                   	push   %edx
  80072f:	50                   	push   %eax
  800730:	e8 c3 26 00 00       	call   802df8 <__umoddi3>
  800735:	83 c4 10             	add    $0x10,%esp
  800738:	05 f4 33 80 00       	add    $0x8033f4,%eax
  80073d:	8a 00                	mov    (%eax),%al
  80073f:	0f be c0             	movsbl %al,%eax
  800742:	83 ec 08             	sub    $0x8,%esp
  800745:	ff 75 0c             	pushl  0xc(%ebp)
  800748:	50                   	push   %eax
  800749:	8b 45 08             	mov    0x8(%ebp),%eax
  80074c:	ff d0                	call   *%eax
  80074e:	83 c4 10             	add    $0x10,%esp
}
  800751:	90                   	nop
  800752:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800755:	c9                   	leave  
  800756:	c3                   	ret    

00800757 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800757:	55                   	push   %ebp
  800758:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80075a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80075e:	7e 1c                	jle    80077c <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800760:	8b 45 08             	mov    0x8(%ebp),%eax
  800763:	8b 00                	mov    (%eax),%eax
  800765:	8d 50 08             	lea    0x8(%eax),%edx
  800768:	8b 45 08             	mov    0x8(%ebp),%eax
  80076b:	89 10                	mov    %edx,(%eax)
  80076d:	8b 45 08             	mov    0x8(%ebp),%eax
  800770:	8b 00                	mov    (%eax),%eax
  800772:	83 e8 08             	sub    $0x8,%eax
  800775:	8b 50 04             	mov    0x4(%eax),%edx
  800778:	8b 00                	mov    (%eax),%eax
  80077a:	eb 40                	jmp    8007bc <getuint+0x65>
	else if (lflag)
  80077c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800780:	74 1e                	je     8007a0 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800782:	8b 45 08             	mov    0x8(%ebp),%eax
  800785:	8b 00                	mov    (%eax),%eax
  800787:	8d 50 04             	lea    0x4(%eax),%edx
  80078a:	8b 45 08             	mov    0x8(%ebp),%eax
  80078d:	89 10                	mov    %edx,(%eax)
  80078f:	8b 45 08             	mov    0x8(%ebp),%eax
  800792:	8b 00                	mov    (%eax),%eax
  800794:	83 e8 04             	sub    $0x4,%eax
  800797:	8b 00                	mov    (%eax),%eax
  800799:	ba 00 00 00 00       	mov    $0x0,%edx
  80079e:	eb 1c                	jmp    8007bc <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a3:	8b 00                	mov    (%eax),%eax
  8007a5:	8d 50 04             	lea    0x4(%eax),%edx
  8007a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ab:	89 10                	mov    %edx,(%eax)
  8007ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b0:	8b 00                	mov    (%eax),%eax
  8007b2:	83 e8 04             	sub    $0x4,%eax
  8007b5:	8b 00                	mov    (%eax),%eax
  8007b7:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007bc:	5d                   	pop    %ebp
  8007bd:	c3                   	ret    

008007be <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007be:	55                   	push   %ebp
  8007bf:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007c1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007c5:	7e 1c                	jle    8007e3 <getint+0x25>
		return va_arg(*ap, long long);
  8007c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ca:	8b 00                	mov    (%eax),%eax
  8007cc:	8d 50 08             	lea    0x8(%eax),%edx
  8007cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d2:	89 10                	mov    %edx,(%eax)
  8007d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d7:	8b 00                	mov    (%eax),%eax
  8007d9:	83 e8 08             	sub    $0x8,%eax
  8007dc:	8b 50 04             	mov    0x4(%eax),%edx
  8007df:	8b 00                	mov    (%eax),%eax
  8007e1:	eb 38                	jmp    80081b <getint+0x5d>
	else if (lflag)
  8007e3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007e7:	74 1a                	je     800803 <getint+0x45>
		return va_arg(*ap, long);
  8007e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ec:	8b 00                	mov    (%eax),%eax
  8007ee:	8d 50 04             	lea    0x4(%eax),%edx
  8007f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f4:	89 10                	mov    %edx,(%eax)
  8007f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f9:	8b 00                	mov    (%eax),%eax
  8007fb:	83 e8 04             	sub    $0x4,%eax
  8007fe:	8b 00                	mov    (%eax),%eax
  800800:	99                   	cltd   
  800801:	eb 18                	jmp    80081b <getint+0x5d>
	else
		return va_arg(*ap, int);
  800803:	8b 45 08             	mov    0x8(%ebp),%eax
  800806:	8b 00                	mov    (%eax),%eax
  800808:	8d 50 04             	lea    0x4(%eax),%edx
  80080b:	8b 45 08             	mov    0x8(%ebp),%eax
  80080e:	89 10                	mov    %edx,(%eax)
  800810:	8b 45 08             	mov    0x8(%ebp),%eax
  800813:	8b 00                	mov    (%eax),%eax
  800815:	83 e8 04             	sub    $0x4,%eax
  800818:	8b 00                	mov    (%eax),%eax
  80081a:	99                   	cltd   
}
  80081b:	5d                   	pop    %ebp
  80081c:	c3                   	ret    

0080081d <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80081d:	55                   	push   %ebp
  80081e:	89 e5                	mov    %esp,%ebp
  800820:	56                   	push   %esi
  800821:	53                   	push   %ebx
  800822:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800825:	eb 17                	jmp    80083e <vprintfmt+0x21>
			if (ch == '\0')
  800827:	85 db                	test   %ebx,%ebx
  800829:	0f 84 c1 03 00 00    	je     800bf0 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80082f:	83 ec 08             	sub    $0x8,%esp
  800832:	ff 75 0c             	pushl  0xc(%ebp)
  800835:	53                   	push   %ebx
  800836:	8b 45 08             	mov    0x8(%ebp),%eax
  800839:	ff d0                	call   *%eax
  80083b:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80083e:	8b 45 10             	mov    0x10(%ebp),%eax
  800841:	8d 50 01             	lea    0x1(%eax),%edx
  800844:	89 55 10             	mov    %edx,0x10(%ebp)
  800847:	8a 00                	mov    (%eax),%al
  800849:	0f b6 d8             	movzbl %al,%ebx
  80084c:	83 fb 25             	cmp    $0x25,%ebx
  80084f:	75 d6                	jne    800827 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800851:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800855:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80085c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800863:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80086a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800871:	8b 45 10             	mov    0x10(%ebp),%eax
  800874:	8d 50 01             	lea    0x1(%eax),%edx
  800877:	89 55 10             	mov    %edx,0x10(%ebp)
  80087a:	8a 00                	mov    (%eax),%al
  80087c:	0f b6 d8             	movzbl %al,%ebx
  80087f:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800882:	83 f8 5b             	cmp    $0x5b,%eax
  800885:	0f 87 3d 03 00 00    	ja     800bc8 <vprintfmt+0x3ab>
  80088b:	8b 04 85 18 34 80 00 	mov    0x803418(,%eax,4),%eax
  800892:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800894:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800898:	eb d7                	jmp    800871 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80089a:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80089e:	eb d1                	jmp    800871 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008a0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008a7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008aa:	89 d0                	mov    %edx,%eax
  8008ac:	c1 e0 02             	shl    $0x2,%eax
  8008af:	01 d0                	add    %edx,%eax
  8008b1:	01 c0                	add    %eax,%eax
  8008b3:	01 d8                	add    %ebx,%eax
  8008b5:	83 e8 30             	sub    $0x30,%eax
  8008b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8008be:	8a 00                	mov    (%eax),%al
  8008c0:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008c3:	83 fb 2f             	cmp    $0x2f,%ebx
  8008c6:	7e 3e                	jle    800906 <vprintfmt+0xe9>
  8008c8:	83 fb 39             	cmp    $0x39,%ebx
  8008cb:	7f 39                	jg     800906 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008cd:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008d0:	eb d5                	jmp    8008a7 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d5:	83 c0 04             	add    $0x4,%eax
  8008d8:	89 45 14             	mov    %eax,0x14(%ebp)
  8008db:	8b 45 14             	mov    0x14(%ebp),%eax
  8008de:	83 e8 04             	sub    $0x4,%eax
  8008e1:	8b 00                	mov    (%eax),%eax
  8008e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008e6:	eb 1f                	jmp    800907 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008e8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008ec:	79 83                	jns    800871 <vprintfmt+0x54>
				width = 0;
  8008ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008f5:	e9 77 ff ff ff       	jmp    800871 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008fa:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800901:	e9 6b ff ff ff       	jmp    800871 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800906:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800907:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80090b:	0f 89 60 ff ff ff    	jns    800871 <vprintfmt+0x54>
				width = precision, precision = -1;
  800911:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800914:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800917:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80091e:	e9 4e ff ff ff       	jmp    800871 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800923:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800926:	e9 46 ff ff ff       	jmp    800871 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80092b:	8b 45 14             	mov    0x14(%ebp),%eax
  80092e:	83 c0 04             	add    $0x4,%eax
  800931:	89 45 14             	mov    %eax,0x14(%ebp)
  800934:	8b 45 14             	mov    0x14(%ebp),%eax
  800937:	83 e8 04             	sub    $0x4,%eax
  80093a:	8b 00                	mov    (%eax),%eax
  80093c:	83 ec 08             	sub    $0x8,%esp
  80093f:	ff 75 0c             	pushl  0xc(%ebp)
  800942:	50                   	push   %eax
  800943:	8b 45 08             	mov    0x8(%ebp),%eax
  800946:	ff d0                	call   *%eax
  800948:	83 c4 10             	add    $0x10,%esp
			break;
  80094b:	e9 9b 02 00 00       	jmp    800beb <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800950:	8b 45 14             	mov    0x14(%ebp),%eax
  800953:	83 c0 04             	add    $0x4,%eax
  800956:	89 45 14             	mov    %eax,0x14(%ebp)
  800959:	8b 45 14             	mov    0x14(%ebp),%eax
  80095c:	83 e8 04             	sub    $0x4,%eax
  80095f:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800961:	85 db                	test   %ebx,%ebx
  800963:	79 02                	jns    800967 <vprintfmt+0x14a>
				err = -err;
  800965:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800967:	83 fb 64             	cmp    $0x64,%ebx
  80096a:	7f 0b                	jg     800977 <vprintfmt+0x15a>
  80096c:	8b 34 9d 60 32 80 00 	mov    0x803260(,%ebx,4),%esi
  800973:	85 f6                	test   %esi,%esi
  800975:	75 19                	jne    800990 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800977:	53                   	push   %ebx
  800978:	68 05 34 80 00       	push   $0x803405
  80097d:	ff 75 0c             	pushl  0xc(%ebp)
  800980:	ff 75 08             	pushl  0x8(%ebp)
  800983:	e8 70 02 00 00       	call   800bf8 <printfmt>
  800988:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80098b:	e9 5b 02 00 00       	jmp    800beb <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800990:	56                   	push   %esi
  800991:	68 0e 34 80 00       	push   $0x80340e
  800996:	ff 75 0c             	pushl  0xc(%ebp)
  800999:	ff 75 08             	pushl  0x8(%ebp)
  80099c:	e8 57 02 00 00       	call   800bf8 <printfmt>
  8009a1:	83 c4 10             	add    $0x10,%esp
			break;
  8009a4:	e9 42 02 00 00       	jmp    800beb <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ac:	83 c0 04             	add    $0x4,%eax
  8009af:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b5:	83 e8 04             	sub    $0x4,%eax
  8009b8:	8b 30                	mov    (%eax),%esi
  8009ba:	85 f6                	test   %esi,%esi
  8009bc:	75 05                	jne    8009c3 <vprintfmt+0x1a6>
				p = "(null)";
  8009be:	be 11 34 80 00       	mov    $0x803411,%esi
			if (width > 0 && padc != '-')
  8009c3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c7:	7e 6d                	jle    800a36 <vprintfmt+0x219>
  8009c9:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009cd:	74 67                	je     800a36 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009d2:	83 ec 08             	sub    $0x8,%esp
  8009d5:	50                   	push   %eax
  8009d6:	56                   	push   %esi
  8009d7:	e8 1e 03 00 00       	call   800cfa <strnlen>
  8009dc:	83 c4 10             	add    $0x10,%esp
  8009df:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009e2:	eb 16                	jmp    8009fa <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009e4:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009e8:	83 ec 08             	sub    $0x8,%esp
  8009eb:	ff 75 0c             	pushl  0xc(%ebp)
  8009ee:	50                   	push   %eax
  8009ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f2:	ff d0                	call   *%eax
  8009f4:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009f7:	ff 4d e4             	decl   -0x1c(%ebp)
  8009fa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009fe:	7f e4                	jg     8009e4 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a00:	eb 34                	jmp    800a36 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a02:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a06:	74 1c                	je     800a24 <vprintfmt+0x207>
  800a08:	83 fb 1f             	cmp    $0x1f,%ebx
  800a0b:	7e 05                	jle    800a12 <vprintfmt+0x1f5>
  800a0d:	83 fb 7e             	cmp    $0x7e,%ebx
  800a10:	7e 12                	jle    800a24 <vprintfmt+0x207>
					putch('?', putdat);
  800a12:	83 ec 08             	sub    $0x8,%esp
  800a15:	ff 75 0c             	pushl  0xc(%ebp)
  800a18:	6a 3f                	push   $0x3f
  800a1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1d:	ff d0                	call   *%eax
  800a1f:	83 c4 10             	add    $0x10,%esp
  800a22:	eb 0f                	jmp    800a33 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a24:	83 ec 08             	sub    $0x8,%esp
  800a27:	ff 75 0c             	pushl  0xc(%ebp)
  800a2a:	53                   	push   %ebx
  800a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2e:	ff d0                	call   *%eax
  800a30:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a33:	ff 4d e4             	decl   -0x1c(%ebp)
  800a36:	89 f0                	mov    %esi,%eax
  800a38:	8d 70 01             	lea    0x1(%eax),%esi
  800a3b:	8a 00                	mov    (%eax),%al
  800a3d:	0f be d8             	movsbl %al,%ebx
  800a40:	85 db                	test   %ebx,%ebx
  800a42:	74 24                	je     800a68 <vprintfmt+0x24b>
  800a44:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a48:	78 b8                	js     800a02 <vprintfmt+0x1e5>
  800a4a:	ff 4d e0             	decl   -0x20(%ebp)
  800a4d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a51:	79 af                	jns    800a02 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a53:	eb 13                	jmp    800a68 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a55:	83 ec 08             	sub    $0x8,%esp
  800a58:	ff 75 0c             	pushl  0xc(%ebp)
  800a5b:	6a 20                	push   $0x20
  800a5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a60:	ff d0                	call   *%eax
  800a62:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a65:	ff 4d e4             	decl   -0x1c(%ebp)
  800a68:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a6c:	7f e7                	jg     800a55 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a6e:	e9 78 01 00 00       	jmp    800beb <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a73:	83 ec 08             	sub    $0x8,%esp
  800a76:	ff 75 e8             	pushl  -0x18(%ebp)
  800a79:	8d 45 14             	lea    0x14(%ebp),%eax
  800a7c:	50                   	push   %eax
  800a7d:	e8 3c fd ff ff       	call   8007be <getint>
  800a82:	83 c4 10             	add    $0x10,%esp
  800a85:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a88:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a8e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a91:	85 d2                	test   %edx,%edx
  800a93:	79 23                	jns    800ab8 <vprintfmt+0x29b>
				putch('-', putdat);
  800a95:	83 ec 08             	sub    $0x8,%esp
  800a98:	ff 75 0c             	pushl  0xc(%ebp)
  800a9b:	6a 2d                	push   $0x2d
  800a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa0:	ff d0                	call   *%eax
  800aa2:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800aa5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aab:	f7 d8                	neg    %eax
  800aad:	83 d2 00             	adc    $0x0,%edx
  800ab0:	f7 da                	neg    %edx
  800ab2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ab5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ab8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800abf:	e9 bc 00 00 00       	jmp    800b80 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ac4:	83 ec 08             	sub    $0x8,%esp
  800ac7:	ff 75 e8             	pushl  -0x18(%ebp)
  800aca:	8d 45 14             	lea    0x14(%ebp),%eax
  800acd:	50                   	push   %eax
  800ace:	e8 84 fc ff ff       	call   800757 <getuint>
  800ad3:	83 c4 10             	add    $0x10,%esp
  800ad6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ad9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800adc:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ae3:	e9 98 00 00 00       	jmp    800b80 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ae8:	83 ec 08             	sub    $0x8,%esp
  800aeb:	ff 75 0c             	pushl  0xc(%ebp)
  800aee:	6a 58                	push   $0x58
  800af0:	8b 45 08             	mov    0x8(%ebp),%eax
  800af3:	ff d0                	call   *%eax
  800af5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800af8:	83 ec 08             	sub    $0x8,%esp
  800afb:	ff 75 0c             	pushl  0xc(%ebp)
  800afe:	6a 58                	push   $0x58
  800b00:	8b 45 08             	mov    0x8(%ebp),%eax
  800b03:	ff d0                	call   *%eax
  800b05:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b08:	83 ec 08             	sub    $0x8,%esp
  800b0b:	ff 75 0c             	pushl  0xc(%ebp)
  800b0e:	6a 58                	push   $0x58
  800b10:	8b 45 08             	mov    0x8(%ebp),%eax
  800b13:	ff d0                	call   *%eax
  800b15:	83 c4 10             	add    $0x10,%esp
			break;
  800b18:	e9 ce 00 00 00       	jmp    800beb <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b1d:	83 ec 08             	sub    $0x8,%esp
  800b20:	ff 75 0c             	pushl  0xc(%ebp)
  800b23:	6a 30                	push   $0x30
  800b25:	8b 45 08             	mov    0x8(%ebp),%eax
  800b28:	ff d0                	call   *%eax
  800b2a:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b2d:	83 ec 08             	sub    $0x8,%esp
  800b30:	ff 75 0c             	pushl  0xc(%ebp)
  800b33:	6a 78                	push   $0x78
  800b35:	8b 45 08             	mov    0x8(%ebp),%eax
  800b38:	ff d0                	call   *%eax
  800b3a:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b40:	83 c0 04             	add    $0x4,%eax
  800b43:	89 45 14             	mov    %eax,0x14(%ebp)
  800b46:	8b 45 14             	mov    0x14(%ebp),%eax
  800b49:	83 e8 04             	sub    $0x4,%eax
  800b4c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b51:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b58:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b5f:	eb 1f                	jmp    800b80 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b61:	83 ec 08             	sub    $0x8,%esp
  800b64:	ff 75 e8             	pushl  -0x18(%ebp)
  800b67:	8d 45 14             	lea    0x14(%ebp),%eax
  800b6a:	50                   	push   %eax
  800b6b:	e8 e7 fb ff ff       	call   800757 <getuint>
  800b70:	83 c4 10             	add    $0x10,%esp
  800b73:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b76:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b79:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b80:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b84:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b87:	83 ec 04             	sub    $0x4,%esp
  800b8a:	52                   	push   %edx
  800b8b:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b8e:	50                   	push   %eax
  800b8f:	ff 75 f4             	pushl  -0xc(%ebp)
  800b92:	ff 75 f0             	pushl  -0x10(%ebp)
  800b95:	ff 75 0c             	pushl  0xc(%ebp)
  800b98:	ff 75 08             	pushl  0x8(%ebp)
  800b9b:	e8 00 fb ff ff       	call   8006a0 <printnum>
  800ba0:	83 c4 20             	add    $0x20,%esp
			break;
  800ba3:	eb 46                	jmp    800beb <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ba5:	83 ec 08             	sub    $0x8,%esp
  800ba8:	ff 75 0c             	pushl  0xc(%ebp)
  800bab:	53                   	push   %ebx
  800bac:	8b 45 08             	mov    0x8(%ebp),%eax
  800baf:	ff d0                	call   *%eax
  800bb1:	83 c4 10             	add    $0x10,%esp
			break;
  800bb4:	eb 35                	jmp    800beb <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bb6:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800bbd:	eb 2c                	jmp    800beb <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bbf:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800bc6:	eb 23                	jmp    800beb <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bc8:	83 ec 08             	sub    $0x8,%esp
  800bcb:	ff 75 0c             	pushl  0xc(%ebp)
  800bce:	6a 25                	push   $0x25
  800bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd3:	ff d0                	call   *%eax
  800bd5:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bd8:	ff 4d 10             	decl   0x10(%ebp)
  800bdb:	eb 03                	jmp    800be0 <vprintfmt+0x3c3>
  800bdd:	ff 4d 10             	decl   0x10(%ebp)
  800be0:	8b 45 10             	mov    0x10(%ebp),%eax
  800be3:	48                   	dec    %eax
  800be4:	8a 00                	mov    (%eax),%al
  800be6:	3c 25                	cmp    $0x25,%al
  800be8:	75 f3                	jne    800bdd <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bea:	90                   	nop
		}
	}
  800beb:	e9 35 fc ff ff       	jmp    800825 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bf0:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bf1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bf4:	5b                   	pop    %ebx
  800bf5:	5e                   	pop    %esi
  800bf6:	5d                   	pop    %ebp
  800bf7:	c3                   	ret    

00800bf8 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bf8:	55                   	push   %ebp
  800bf9:	89 e5                	mov    %esp,%ebp
  800bfb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bfe:	8d 45 10             	lea    0x10(%ebp),%eax
  800c01:	83 c0 04             	add    $0x4,%eax
  800c04:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c07:	8b 45 10             	mov    0x10(%ebp),%eax
  800c0a:	ff 75 f4             	pushl  -0xc(%ebp)
  800c0d:	50                   	push   %eax
  800c0e:	ff 75 0c             	pushl  0xc(%ebp)
  800c11:	ff 75 08             	pushl  0x8(%ebp)
  800c14:	e8 04 fc ff ff       	call   80081d <vprintfmt>
  800c19:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c1c:	90                   	nop
  800c1d:	c9                   	leave  
  800c1e:	c3                   	ret    

00800c1f <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c1f:	55                   	push   %ebp
  800c20:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c25:	8b 40 08             	mov    0x8(%eax),%eax
  800c28:	8d 50 01             	lea    0x1(%eax),%edx
  800c2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2e:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c34:	8b 10                	mov    (%eax),%edx
  800c36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c39:	8b 40 04             	mov    0x4(%eax),%eax
  800c3c:	39 c2                	cmp    %eax,%edx
  800c3e:	73 12                	jae    800c52 <sprintputch+0x33>
		*b->buf++ = ch;
  800c40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c43:	8b 00                	mov    (%eax),%eax
  800c45:	8d 48 01             	lea    0x1(%eax),%ecx
  800c48:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4b:	89 0a                	mov    %ecx,(%edx)
  800c4d:	8b 55 08             	mov    0x8(%ebp),%edx
  800c50:	88 10                	mov    %dl,(%eax)
}
  800c52:	90                   	nop
  800c53:	5d                   	pop    %ebp
  800c54:	c3                   	ret    

00800c55 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c55:	55                   	push   %ebp
  800c56:	89 e5                	mov    %esp,%ebp
  800c58:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c64:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c67:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6a:	01 d0                	add    %edx,%eax
  800c6c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c76:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c7a:	74 06                	je     800c82 <vsnprintf+0x2d>
  800c7c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c80:	7f 07                	jg     800c89 <vsnprintf+0x34>
		return -E_INVAL;
  800c82:	b8 03 00 00 00       	mov    $0x3,%eax
  800c87:	eb 20                	jmp    800ca9 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c89:	ff 75 14             	pushl  0x14(%ebp)
  800c8c:	ff 75 10             	pushl  0x10(%ebp)
  800c8f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c92:	50                   	push   %eax
  800c93:	68 1f 0c 80 00       	push   $0x800c1f
  800c98:	e8 80 fb ff ff       	call   80081d <vprintfmt>
  800c9d:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ca0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ca3:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ca6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ca9:	c9                   	leave  
  800caa:	c3                   	ret    

00800cab <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cab:	55                   	push   %ebp
  800cac:	89 e5                	mov    %esp,%ebp
  800cae:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cb1:	8d 45 10             	lea    0x10(%ebp),%eax
  800cb4:	83 c0 04             	add    $0x4,%eax
  800cb7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cba:	8b 45 10             	mov    0x10(%ebp),%eax
  800cbd:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc0:	50                   	push   %eax
  800cc1:	ff 75 0c             	pushl  0xc(%ebp)
  800cc4:	ff 75 08             	pushl  0x8(%ebp)
  800cc7:	e8 89 ff ff ff       	call   800c55 <vsnprintf>
  800ccc:	83 c4 10             	add    $0x10,%esp
  800ccf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd5:	c9                   	leave  
  800cd6:	c3                   	ret    

00800cd7 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cd7:	55                   	push   %ebp
  800cd8:	89 e5                	mov    %esp,%ebp
  800cda:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cdd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ce4:	eb 06                	jmp    800cec <strlen+0x15>
		n++;
  800ce6:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ce9:	ff 45 08             	incl   0x8(%ebp)
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	8a 00                	mov    (%eax),%al
  800cf1:	84 c0                	test   %al,%al
  800cf3:	75 f1                	jne    800ce6 <strlen+0xf>
		n++;
	return n;
  800cf5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cf8:	c9                   	leave  
  800cf9:	c3                   	ret    

00800cfa <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cfa:	55                   	push   %ebp
  800cfb:	89 e5                	mov    %esp,%ebp
  800cfd:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d07:	eb 09                	jmp    800d12 <strnlen+0x18>
		n++;
  800d09:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d0c:	ff 45 08             	incl   0x8(%ebp)
  800d0f:	ff 4d 0c             	decl   0xc(%ebp)
  800d12:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d16:	74 09                	je     800d21 <strnlen+0x27>
  800d18:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1b:	8a 00                	mov    (%eax),%al
  800d1d:	84 c0                	test   %al,%al
  800d1f:	75 e8                	jne    800d09 <strnlen+0xf>
		n++;
	return n;
  800d21:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d24:	c9                   	leave  
  800d25:	c3                   	ret    

00800d26 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d26:	55                   	push   %ebp
  800d27:	89 e5                	mov    %esp,%ebp
  800d29:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d32:	90                   	nop
  800d33:	8b 45 08             	mov    0x8(%ebp),%eax
  800d36:	8d 50 01             	lea    0x1(%eax),%edx
  800d39:	89 55 08             	mov    %edx,0x8(%ebp)
  800d3c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d3f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d42:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d45:	8a 12                	mov    (%edx),%dl
  800d47:	88 10                	mov    %dl,(%eax)
  800d49:	8a 00                	mov    (%eax),%al
  800d4b:	84 c0                	test   %al,%al
  800d4d:	75 e4                	jne    800d33 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d4f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d52:	c9                   	leave  
  800d53:	c3                   	ret    

00800d54 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d54:	55                   	push   %ebp
  800d55:	89 e5                	mov    %esp,%ebp
  800d57:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d60:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d67:	eb 1f                	jmp    800d88 <strncpy+0x34>
		*dst++ = *src;
  800d69:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6c:	8d 50 01             	lea    0x1(%eax),%edx
  800d6f:	89 55 08             	mov    %edx,0x8(%ebp)
  800d72:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d75:	8a 12                	mov    (%edx),%dl
  800d77:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d79:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7c:	8a 00                	mov    (%eax),%al
  800d7e:	84 c0                	test   %al,%al
  800d80:	74 03                	je     800d85 <strncpy+0x31>
			src++;
  800d82:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d85:	ff 45 fc             	incl   -0x4(%ebp)
  800d88:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8b:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d8e:	72 d9                	jb     800d69 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d90:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d93:	c9                   	leave  
  800d94:	c3                   	ret    

00800d95 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d95:	55                   	push   %ebp
  800d96:	89 e5                	mov    %esp,%ebp
  800d98:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800da1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da5:	74 30                	je     800dd7 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800da7:	eb 16                	jmp    800dbf <strlcpy+0x2a>
			*dst++ = *src++;
  800da9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dac:	8d 50 01             	lea    0x1(%eax),%edx
  800daf:	89 55 08             	mov    %edx,0x8(%ebp)
  800db2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dbb:	8a 12                	mov    (%edx),%dl
  800dbd:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dbf:	ff 4d 10             	decl   0x10(%ebp)
  800dc2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dc6:	74 09                	je     800dd1 <strlcpy+0x3c>
  800dc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcb:	8a 00                	mov    (%eax),%al
  800dcd:	84 c0                	test   %al,%al
  800dcf:	75 d8                	jne    800da9 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd4:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dd7:	8b 55 08             	mov    0x8(%ebp),%edx
  800dda:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ddd:	29 c2                	sub    %eax,%edx
  800ddf:	89 d0                	mov    %edx,%eax
}
  800de1:	c9                   	leave  
  800de2:	c3                   	ret    

00800de3 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800de3:	55                   	push   %ebp
  800de4:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800de6:	eb 06                	jmp    800dee <strcmp+0xb>
		p++, q++;
  800de8:	ff 45 08             	incl   0x8(%ebp)
  800deb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
  800df1:	8a 00                	mov    (%eax),%al
  800df3:	84 c0                	test   %al,%al
  800df5:	74 0e                	je     800e05 <strcmp+0x22>
  800df7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfa:	8a 10                	mov    (%eax),%dl
  800dfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dff:	8a 00                	mov    (%eax),%al
  800e01:	38 c2                	cmp    %al,%dl
  800e03:	74 e3                	je     800de8 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e05:	8b 45 08             	mov    0x8(%ebp),%eax
  800e08:	8a 00                	mov    (%eax),%al
  800e0a:	0f b6 d0             	movzbl %al,%edx
  800e0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e10:	8a 00                	mov    (%eax),%al
  800e12:	0f b6 c0             	movzbl %al,%eax
  800e15:	29 c2                	sub    %eax,%edx
  800e17:	89 d0                	mov    %edx,%eax
}
  800e19:	5d                   	pop    %ebp
  800e1a:	c3                   	ret    

00800e1b <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e1b:	55                   	push   %ebp
  800e1c:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e1e:	eb 09                	jmp    800e29 <strncmp+0xe>
		n--, p++, q++;
  800e20:	ff 4d 10             	decl   0x10(%ebp)
  800e23:	ff 45 08             	incl   0x8(%ebp)
  800e26:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e29:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e2d:	74 17                	je     800e46 <strncmp+0x2b>
  800e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e32:	8a 00                	mov    (%eax),%al
  800e34:	84 c0                	test   %al,%al
  800e36:	74 0e                	je     800e46 <strncmp+0x2b>
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	8a 10                	mov    (%eax),%dl
  800e3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e40:	8a 00                	mov    (%eax),%al
  800e42:	38 c2                	cmp    %al,%dl
  800e44:	74 da                	je     800e20 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e46:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e4a:	75 07                	jne    800e53 <strncmp+0x38>
		return 0;
  800e4c:	b8 00 00 00 00       	mov    $0x0,%eax
  800e51:	eb 14                	jmp    800e67 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	8a 00                	mov    (%eax),%al
  800e58:	0f b6 d0             	movzbl %al,%edx
  800e5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5e:	8a 00                	mov    (%eax),%al
  800e60:	0f b6 c0             	movzbl %al,%eax
  800e63:	29 c2                	sub    %eax,%edx
  800e65:	89 d0                	mov    %edx,%eax
}
  800e67:	5d                   	pop    %ebp
  800e68:	c3                   	ret    

00800e69 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e69:	55                   	push   %ebp
  800e6a:	89 e5                	mov    %esp,%ebp
  800e6c:	83 ec 04             	sub    $0x4,%esp
  800e6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e72:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e75:	eb 12                	jmp    800e89 <strchr+0x20>
		if (*s == c)
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	8a 00                	mov    (%eax),%al
  800e7c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e7f:	75 05                	jne    800e86 <strchr+0x1d>
			return (char *) s;
  800e81:	8b 45 08             	mov    0x8(%ebp),%eax
  800e84:	eb 11                	jmp    800e97 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e86:	ff 45 08             	incl   0x8(%ebp)
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	8a 00                	mov    (%eax),%al
  800e8e:	84 c0                	test   %al,%al
  800e90:	75 e5                	jne    800e77 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e92:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e97:	c9                   	leave  
  800e98:	c3                   	ret    

00800e99 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e99:	55                   	push   %ebp
  800e9a:	89 e5                	mov    %esp,%ebp
  800e9c:	83 ec 04             	sub    $0x4,%esp
  800e9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea2:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ea5:	eb 0d                	jmp    800eb4 <strfind+0x1b>
		if (*s == c)
  800ea7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaa:	8a 00                	mov    (%eax),%al
  800eac:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eaf:	74 0e                	je     800ebf <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800eb1:	ff 45 08             	incl   0x8(%ebp)
  800eb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb7:	8a 00                	mov    (%eax),%al
  800eb9:	84 c0                	test   %al,%al
  800ebb:	75 ea                	jne    800ea7 <strfind+0xe>
  800ebd:	eb 01                	jmp    800ec0 <strfind+0x27>
		if (*s == c)
			break;
  800ebf:	90                   	nop
	return (char *) s;
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ec3:	c9                   	leave  
  800ec4:	c3                   	ret    

00800ec5 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ec5:	55                   	push   %ebp
  800ec6:	89 e5                	mov    %esp,%ebp
  800ec8:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ed1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ed5:	76 63                	jbe    800f3a <memset+0x75>
		uint64 data_block = c;
  800ed7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eda:	99                   	cltd   
  800edb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ede:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ee1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ee4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ee7:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800eeb:	c1 e0 08             	shl    $0x8,%eax
  800eee:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ef4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ef7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800efa:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800efe:	c1 e0 10             	shl    $0x10,%eax
  800f01:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f04:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0d:	89 c2                	mov    %eax,%edx
  800f0f:	b8 00 00 00 00       	mov    $0x0,%eax
  800f14:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f17:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f1a:	eb 18                	jmp    800f34 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f1c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f1f:	8d 41 08             	lea    0x8(%ecx),%eax
  800f22:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f28:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f2b:	89 01                	mov    %eax,(%ecx)
  800f2d:	89 51 04             	mov    %edx,0x4(%ecx)
  800f30:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f34:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f38:	77 e2                	ja     800f1c <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3e:	74 23                	je     800f63 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f40:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f43:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f46:	eb 0e                	jmp    800f56 <memset+0x91>
			*p8++ = (uint8)c;
  800f48:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f4b:	8d 50 01             	lea    0x1(%eax),%edx
  800f4e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f54:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f56:	8b 45 10             	mov    0x10(%ebp),%eax
  800f59:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f5c:	89 55 10             	mov    %edx,0x10(%ebp)
  800f5f:	85 c0                	test   %eax,%eax
  800f61:	75 e5                	jne    800f48 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f63:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f66:	c9                   	leave  
  800f67:	c3                   	ret    

00800f68 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f68:	55                   	push   %ebp
  800f69:	89 e5                	mov    %esp,%ebp
  800f6b:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f74:	8b 45 08             	mov    0x8(%ebp),%eax
  800f77:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f7a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f7e:	76 24                	jbe    800fa4 <memcpy+0x3c>
		while(n >= 8){
  800f80:	eb 1c                	jmp    800f9e <memcpy+0x36>
			*d64 = *s64;
  800f82:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f85:	8b 50 04             	mov    0x4(%eax),%edx
  800f88:	8b 00                	mov    (%eax),%eax
  800f8a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f8d:	89 01                	mov    %eax,(%ecx)
  800f8f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f92:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f96:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f9a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f9e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa2:	77 de                	ja     800f82 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fa4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa8:	74 31                	je     800fdb <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800faa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fad:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fb0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fb6:	eb 16                	jmp    800fce <memcpy+0x66>
			*d8++ = *s8++;
  800fb8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fbb:	8d 50 01             	lea    0x1(%eax),%edx
  800fbe:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc7:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fca:	8a 12                	mov    (%edx),%dl
  800fcc:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fce:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd1:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fd4:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd7:	85 c0                	test   %eax,%eax
  800fd9:	75 dd                	jne    800fb8 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fde:	c9                   	leave  
  800fdf:	c3                   	ret    

00800fe0 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fe0:	55                   	push   %ebp
  800fe1:	89 e5                	mov    %esp,%ebp
  800fe3:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fe6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fec:	8b 45 08             	mov    0x8(%ebp),%eax
  800fef:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800ff2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ff8:	73 50                	jae    80104a <memmove+0x6a>
  800ffa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ffd:	8b 45 10             	mov    0x10(%ebp),%eax
  801000:	01 d0                	add    %edx,%eax
  801002:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801005:	76 43                	jbe    80104a <memmove+0x6a>
		s += n;
  801007:	8b 45 10             	mov    0x10(%ebp),%eax
  80100a:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80100d:	8b 45 10             	mov    0x10(%ebp),%eax
  801010:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801013:	eb 10                	jmp    801025 <memmove+0x45>
			*--d = *--s;
  801015:	ff 4d f8             	decl   -0x8(%ebp)
  801018:	ff 4d fc             	decl   -0x4(%ebp)
  80101b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101e:	8a 10                	mov    (%eax),%dl
  801020:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801023:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801025:	8b 45 10             	mov    0x10(%ebp),%eax
  801028:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102b:	89 55 10             	mov    %edx,0x10(%ebp)
  80102e:	85 c0                	test   %eax,%eax
  801030:	75 e3                	jne    801015 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801032:	eb 23                	jmp    801057 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801034:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801037:	8d 50 01             	lea    0x1(%eax),%edx
  80103a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80103d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801040:	8d 4a 01             	lea    0x1(%edx),%ecx
  801043:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801046:	8a 12                	mov    (%edx),%dl
  801048:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80104a:	8b 45 10             	mov    0x10(%ebp),%eax
  80104d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801050:	89 55 10             	mov    %edx,0x10(%ebp)
  801053:	85 c0                	test   %eax,%eax
  801055:	75 dd                	jne    801034 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801057:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105a:	c9                   	leave  
  80105b:	c3                   	ret    

0080105c <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80105c:	55                   	push   %ebp
  80105d:	89 e5                	mov    %esp,%ebp
  80105f:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801062:	8b 45 08             	mov    0x8(%ebp),%eax
  801065:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801068:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106b:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80106e:	eb 2a                	jmp    80109a <memcmp+0x3e>
		if (*s1 != *s2)
  801070:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801073:	8a 10                	mov    (%eax),%dl
  801075:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801078:	8a 00                	mov    (%eax),%al
  80107a:	38 c2                	cmp    %al,%dl
  80107c:	74 16                	je     801094 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80107e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801081:	8a 00                	mov    (%eax),%al
  801083:	0f b6 d0             	movzbl %al,%edx
  801086:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801089:	8a 00                	mov    (%eax),%al
  80108b:	0f b6 c0             	movzbl %al,%eax
  80108e:	29 c2                	sub    %eax,%edx
  801090:	89 d0                	mov    %edx,%eax
  801092:	eb 18                	jmp    8010ac <memcmp+0x50>
		s1++, s2++;
  801094:	ff 45 fc             	incl   -0x4(%ebp)
  801097:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80109a:	8b 45 10             	mov    0x10(%ebp),%eax
  80109d:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a0:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a3:	85 c0                	test   %eax,%eax
  8010a5:	75 c9                	jne    801070 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010a7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ac:	c9                   	leave  
  8010ad:	c3                   	ret    

008010ae <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010ae:	55                   	push   %ebp
  8010af:	89 e5                	mov    %esp,%ebp
  8010b1:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010b4:	8b 55 08             	mov    0x8(%ebp),%edx
  8010b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ba:	01 d0                	add    %edx,%eax
  8010bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010bf:	eb 15                	jmp    8010d6 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c4:	8a 00                	mov    (%eax),%al
  8010c6:	0f b6 d0             	movzbl %al,%edx
  8010c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cc:	0f b6 c0             	movzbl %al,%eax
  8010cf:	39 c2                	cmp    %eax,%edx
  8010d1:	74 0d                	je     8010e0 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010d3:	ff 45 08             	incl   0x8(%ebp)
  8010d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010dc:	72 e3                	jb     8010c1 <memfind+0x13>
  8010de:	eb 01                	jmp    8010e1 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010e0:	90                   	nop
	return (void *) s;
  8010e1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e4:	c9                   	leave  
  8010e5:	c3                   	ret    

008010e6 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010e6:	55                   	push   %ebp
  8010e7:	89 e5                	mov    %esp,%ebp
  8010e9:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010f3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010fa:	eb 03                	jmp    8010ff <strtol+0x19>
		s++;
  8010fc:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801102:	8a 00                	mov    (%eax),%al
  801104:	3c 20                	cmp    $0x20,%al
  801106:	74 f4                	je     8010fc <strtol+0x16>
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	8a 00                	mov    (%eax),%al
  80110d:	3c 09                	cmp    $0x9,%al
  80110f:	74 eb                	je     8010fc <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801111:	8b 45 08             	mov    0x8(%ebp),%eax
  801114:	8a 00                	mov    (%eax),%al
  801116:	3c 2b                	cmp    $0x2b,%al
  801118:	75 05                	jne    80111f <strtol+0x39>
		s++;
  80111a:	ff 45 08             	incl   0x8(%ebp)
  80111d:	eb 13                	jmp    801132 <strtol+0x4c>
	else if (*s == '-')
  80111f:	8b 45 08             	mov    0x8(%ebp),%eax
  801122:	8a 00                	mov    (%eax),%al
  801124:	3c 2d                	cmp    $0x2d,%al
  801126:	75 0a                	jne    801132 <strtol+0x4c>
		s++, neg = 1;
  801128:	ff 45 08             	incl   0x8(%ebp)
  80112b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801132:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801136:	74 06                	je     80113e <strtol+0x58>
  801138:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80113c:	75 20                	jne    80115e <strtol+0x78>
  80113e:	8b 45 08             	mov    0x8(%ebp),%eax
  801141:	8a 00                	mov    (%eax),%al
  801143:	3c 30                	cmp    $0x30,%al
  801145:	75 17                	jne    80115e <strtol+0x78>
  801147:	8b 45 08             	mov    0x8(%ebp),%eax
  80114a:	40                   	inc    %eax
  80114b:	8a 00                	mov    (%eax),%al
  80114d:	3c 78                	cmp    $0x78,%al
  80114f:	75 0d                	jne    80115e <strtol+0x78>
		s += 2, base = 16;
  801151:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801155:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80115c:	eb 28                	jmp    801186 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80115e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801162:	75 15                	jne    801179 <strtol+0x93>
  801164:	8b 45 08             	mov    0x8(%ebp),%eax
  801167:	8a 00                	mov    (%eax),%al
  801169:	3c 30                	cmp    $0x30,%al
  80116b:	75 0c                	jne    801179 <strtol+0x93>
		s++, base = 8;
  80116d:	ff 45 08             	incl   0x8(%ebp)
  801170:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801177:	eb 0d                	jmp    801186 <strtol+0xa0>
	else if (base == 0)
  801179:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80117d:	75 07                	jne    801186 <strtol+0xa0>
		base = 10;
  80117f:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801186:	8b 45 08             	mov    0x8(%ebp),%eax
  801189:	8a 00                	mov    (%eax),%al
  80118b:	3c 2f                	cmp    $0x2f,%al
  80118d:	7e 19                	jle    8011a8 <strtol+0xc2>
  80118f:	8b 45 08             	mov    0x8(%ebp),%eax
  801192:	8a 00                	mov    (%eax),%al
  801194:	3c 39                	cmp    $0x39,%al
  801196:	7f 10                	jg     8011a8 <strtol+0xc2>
			dig = *s - '0';
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	8a 00                	mov    (%eax),%al
  80119d:	0f be c0             	movsbl %al,%eax
  8011a0:	83 e8 30             	sub    $0x30,%eax
  8011a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011a6:	eb 42                	jmp    8011ea <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ab:	8a 00                	mov    (%eax),%al
  8011ad:	3c 60                	cmp    $0x60,%al
  8011af:	7e 19                	jle    8011ca <strtol+0xe4>
  8011b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b4:	8a 00                	mov    (%eax),%al
  8011b6:	3c 7a                	cmp    $0x7a,%al
  8011b8:	7f 10                	jg     8011ca <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	8a 00                	mov    (%eax),%al
  8011bf:	0f be c0             	movsbl %al,%eax
  8011c2:	83 e8 57             	sub    $0x57,%eax
  8011c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011c8:	eb 20                	jmp    8011ea <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cd:	8a 00                	mov    (%eax),%al
  8011cf:	3c 40                	cmp    $0x40,%al
  8011d1:	7e 39                	jle    80120c <strtol+0x126>
  8011d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d6:	8a 00                	mov    (%eax),%al
  8011d8:	3c 5a                	cmp    $0x5a,%al
  8011da:	7f 30                	jg     80120c <strtol+0x126>
			dig = *s - 'A' + 10;
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	0f be c0             	movsbl %al,%eax
  8011e4:	83 e8 37             	sub    $0x37,%eax
  8011e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011ed:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011f0:	7d 19                	jge    80120b <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011f2:	ff 45 08             	incl   0x8(%ebp)
  8011f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f8:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011fc:	89 c2                	mov    %eax,%edx
  8011fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801201:	01 d0                	add    %edx,%eax
  801203:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801206:	e9 7b ff ff ff       	jmp    801186 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80120b:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80120c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801210:	74 08                	je     80121a <strtol+0x134>
		*endptr = (char *) s;
  801212:	8b 45 0c             	mov    0xc(%ebp),%eax
  801215:	8b 55 08             	mov    0x8(%ebp),%edx
  801218:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80121a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80121e:	74 07                	je     801227 <strtol+0x141>
  801220:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801223:	f7 d8                	neg    %eax
  801225:	eb 03                	jmp    80122a <strtol+0x144>
  801227:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80122a:	c9                   	leave  
  80122b:	c3                   	ret    

0080122c <ltostr>:

void
ltostr(long value, char *str)
{
  80122c:	55                   	push   %ebp
  80122d:	89 e5                	mov    %esp,%ebp
  80122f:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801232:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801239:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801240:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801244:	79 13                	jns    801259 <ltostr+0x2d>
	{
		neg = 1;
  801246:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80124d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801250:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801253:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801256:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801261:	99                   	cltd   
  801262:	f7 f9                	idiv   %ecx
  801264:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801267:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126a:	8d 50 01             	lea    0x1(%eax),%edx
  80126d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801270:	89 c2                	mov    %eax,%edx
  801272:	8b 45 0c             	mov    0xc(%ebp),%eax
  801275:	01 d0                	add    %edx,%eax
  801277:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80127a:	83 c2 30             	add    $0x30,%edx
  80127d:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80127f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801282:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801287:	f7 e9                	imul   %ecx
  801289:	c1 fa 02             	sar    $0x2,%edx
  80128c:	89 c8                	mov    %ecx,%eax
  80128e:	c1 f8 1f             	sar    $0x1f,%eax
  801291:	29 c2                	sub    %eax,%edx
  801293:	89 d0                	mov    %edx,%eax
  801295:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801298:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129c:	75 bb                	jne    801259 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80129e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012a5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a8:	48                   	dec    %eax
  8012a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ac:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012b0:	74 3d                	je     8012ef <ltostr+0xc3>
		start = 1 ;
  8012b2:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012b9:	eb 34                	jmp    8012ef <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c1:	01 d0                	add    %edx,%eax
  8012c3:	8a 00                	mov    (%eax),%al
  8012c5:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ce:	01 c2                	add    %eax,%edx
  8012d0:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d6:	01 c8                	add    %ecx,%eax
  8012d8:	8a 00                	mov    (%eax),%al
  8012da:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012dc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e2:	01 c2                	add    %eax,%edx
  8012e4:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012e7:	88 02                	mov    %al,(%edx)
		start++ ;
  8012e9:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012ec:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012f2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012f5:	7c c4                	jl     8012bb <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012f7:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fd:	01 d0                	add    %edx,%eax
  8012ff:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801302:	90                   	nop
  801303:	c9                   	leave  
  801304:	c3                   	ret    

00801305 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801305:	55                   	push   %ebp
  801306:	89 e5                	mov    %esp,%ebp
  801308:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80130b:	ff 75 08             	pushl  0x8(%ebp)
  80130e:	e8 c4 f9 ff ff       	call   800cd7 <strlen>
  801313:	83 c4 04             	add    $0x4,%esp
  801316:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801319:	ff 75 0c             	pushl  0xc(%ebp)
  80131c:	e8 b6 f9 ff ff       	call   800cd7 <strlen>
  801321:	83 c4 04             	add    $0x4,%esp
  801324:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801327:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80132e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801335:	eb 17                	jmp    80134e <strcconcat+0x49>
		final[s] = str1[s] ;
  801337:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133a:	8b 45 10             	mov    0x10(%ebp),%eax
  80133d:	01 c2                	add    %eax,%edx
  80133f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801342:	8b 45 08             	mov    0x8(%ebp),%eax
  801345:	01 c8                	add    %ecx,%eax
  801347:	8a 00                	mov    (%eax),%al
  801349:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80134b:	ff 45 fc             	incl   -0x4(%ebp)
  80134e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801351:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801354:	7c e1                	jl     801337 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801356:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80135d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801364:	eb 1f                	jmp    801385 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801366:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801369:	8d 50 01             	lea    0x1(%eax),%edx
  80136c:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80136f:	89 c2                	mov    %eax,%edx
  801371:	8b 45 10             	mov    0x10(%ebp),%eax
  801374:	01 c2                	add    %eax,%edx
  801376:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801379:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137c:	01 c8                	add    %ecx,%eax
  80137e:	8a 00                	mov    (%eax),%al
  801380:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801382:	ff 45 f8             	incl   -0x8(%ebp)
  801385:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801388:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80138b:	7c d9                	jl     801366 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80138d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801390:	8b 45 10             	mov    0x10(%ebp),%eax
  801393:	01 d0                	add    %edx,%eax
  801395:	c6 00 00             	movb   $0x0,(%eax)
}
  801398:	90                   	nop
  801399:	c9                   	leave  
  80139a:	c3                   	ret    

0080139b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80139b:	55                   	push   %ebp
  80139c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80139e:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8013aa:	8b 00                	mov    (%eax),%eax
  8013ac:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b6:	01 d0                	add    %edx,%eax
  8013b8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013be:	eb 0c                	jmp    8013cc <strsplit+0x31>
			*string++ = 0;
  8013c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c3:	8d 50 01             	lea    0x1(%eax),%edx
  8013c6:	89 55 08             	mov    %edx,0x8(%ebp)
  8013c9:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	84 c0                	test   %al,%al
  8013d3:	74 18                	je     8013ed <strsplit+0x52>
  8013d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d8:	8a 00                	mov    (%eax),%al
  8013da:	0f be c0             	movsbl %al,%eax
  8013dd:	50                   	push   %eax
  8013de:	ff 75 0c             	pushl  0xc(%ebp)
  8013e1:	e8 83 fa ff ff       	call   800e69 <strchr>
  8013e6:	83 c4 08             	add    $0x8,%esp
  8013e9:	85 c0                	test   %eax,%eax
  8013eb:	75 d3                	jne    8013c0 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f0:	8a 00                	mov    (%eax),%al
  8013f2:	84 c0                	test   %al,%al
  8013f4:	74 5a                	je     801450 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f9:	8b 00                	mov    (%eax),%eax
  8013fb:	83 f8 0f             	cmp    $0xf,%eax
  8013fe:	75 07                	jne    801407 <strsplit+0x6c>
		{
			return 0;
  801400:	b8 00 00 00 00       	mov    $0x0,%eax
  801405:	eb 66                	jmp    80146d <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801407:	8b 45 14             	mov    0x14(%ebp),%eax
  80140a:	8b 00                	mov    (%eax),%eax
  80140c:	8d 48 01             	lea    0x1(%eax),%ecx
  80140f:	8b 55 14             	mov    0x14(%ebp),%edx
  801412:	89 0a                	mov    %ecx,(%edx)
  801414:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80141b:	8b 45 10             	mov    0x10(%ebp),%eax
  80141e:	01 c2                	add    %eax,%edx
  801420:	8b 45 08             	mov    0x8(%ebp),%eax
  801423:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801425:	eb 03                	jmp    80142a <strsplit+0x8f>
			string++;
  801427:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80142a:	8b 45 08             	mov    0x8(%ebp),%eax
  80142d:	8a 00                	mov    (%eax),%al
  80142f:	84 c0                	test   %al,%al
  801431:	74 8b                	je     8013be <strsplit+0x23>
  801433:	8b 45 08             	mov    0x8(%ebp),%eax
  801436:	8a 00                	mov    (%eax),%al
  801438:	0f be c0             	movsbl %al,%eax
  80143b:	50                   	push   %eax
  80143c:	ff 75 0c             	pushl  0xc(%ebp)
  80143f:	e8 25 fa ff ff       	call   800e69 <strchr>
  801444:	83 c4 08             	add    $0x8,%esp
  801447:	85 c0                	test   %eax,%eax
  801449:	74 dc                	je     801427 <strsplit+0x8c>
			string++;
	}
  80144b:	e9 6e ff ff ff       	jmp    8013be <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801450:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801451:	8b 45 14             	mov    0x14(%ebp),%eax
  801454:	8b 00                	mov    (%eax),%eax
  801456:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145d:	8b 45 10             	mov    0x10(%ebp),%eax
  801460:	01 d0                	add    %edx,%eax
  801462:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801468:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80146d:	c9                   	leave  
  80146e:	c3                   	ret    

0080146f <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80146f:	55                   	push   %ebp
  801470:	89 e5                	mov    %esp,%ebp
  801472:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801475:	8b 45 08             	mov    0x8(%ebp),%eax
  801478:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80147b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801482:	eb 4a                	jmp    8014ce <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801484:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801487:	8b 45 08             	mov    0x8(%ebp),%eax
  80148a:	01 c2                	add    %eax,%edx
  80148c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80148f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801492:	01 c8                	add    %ecx,%eax
  801494:	8a 00                	mov    (%eax),%al
  801496:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801498:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80149b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149e:	01 d0                	add    %edx,%eax
  8014a0:	8a 00                	mov    (%eax),%al
  8014a2:	3c 40                	cmp    $0x40,%al
  8014a4:	7e 25                	jle    8014cb <str2lower+0x5c>
  8014a6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ac:	01 d0                	add    %edx,%eax
  8014ae:	8a 00                	mov    (%eax),%al
  8014b0:	3c 5a                	cmp    $0x5a,%al
  8014b2:	7f 17                	jg     8014cb <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ba:	01 d0                	add    %edx,%eax
  8014bc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014bf:	8b 55 08             	mov    0x8(%ebp),%edx
  8014c2:	01 ca                	add    %ecx,%edx
  8014c4:	8a 12                	mov    (%edx),%dl
  8014c6:	83 c2 20             	add    $0x20,%edx
  8014c9:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014cb:	ff 45 fc             	incl   -0x4(%ebp)
  8014ce:	ff 75 0c             	pushl  0xc(%ebp)
  8014d1:	e8 01 f8 ff ff       	call   800cd7 <strlen>
  8014d6:	83 c4 04             	add    $0x4,%esp
  8014d9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014dc:	7f a6                	jg     801484 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014de:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014e1:	c9                   	leave  
  8014e2:	c3                   	ret    

008014e3 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8014e3:	55                   	push   %ebp
  8014e4:	89 e5                	mov    %esp,%ebp
  8014e6:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8014e9:	a1 08 40 80 00       	mov    0x804008,%eax
  8014ee:	85 c0                	test   %eax,%eax
  8014f0:	74 2d                	je     80151f <uheap_init+0x3c>
	{
		buddy_init();
  8014f2:	e8 e8 0c 00 00       	call   8021df <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f7:	e8 92 0b 00 00       	call   80208e <sys_get_uheap_strategy>
  8014fc:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801501:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801508:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80150b:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801512:	00 00 80 
		__firstTimeFlag = 0;
  801515:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  80151c:	00 00 00 
	}
}
  80151f:	90                   	nop
  801520:	c9                   	leave  
  801521:	c3                   	ret    

00801522 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801522:	55                   	push   %ebp
  801523:	89 e5                	mov    %esp,%ebp
  801525:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801528:	83 ec 0c             	sub    $0xc,%esp
  80152b:	68 00 10 00 00       	push   $0x1000
  801530:	e8 52 01 00 00       	call   801687 <malloc>
  801535:	83 c4 10             	add    $0x10,%esp
  801538:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  80153b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80153f:	75 0a                	jne    80154b <create_buddy_space+0x29>
			return NULL;
  801541:	b8 00 00 00 00       	mov    $0x0,%eax
  801546:	e9 9f 00 00 00       	jmp    8015ea <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  80154b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80154e:	a1 20 41 80 00       	mov    0x804120,%eax
  801553:	29 c2                	sub    %eax,%edx
  801555:	89 d0                	mov    %edx,%eax
  801557:	c1 e8 0c             	shr    $0xc,%eax
  80155a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  80155d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801560:	01 c0                	add    %eax,%eax
  801562:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801569:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  80156d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801570:	05 00 08 00 00       	add    $0x800,%eax
  801575:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801578:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80157b:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  80157e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801581:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801585:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801589:	75 14                	jne    80159f <create_buddy_space+0x7d>
  80158b:	83 ec 04             	sub    $0x4,%esp
  80158e:	68 88 35 80 00       	push   $0x803588
  801593:	6a 2f                	push   $0x2f
  801595:	68 ab 35 80 00       	push   $0x8035ab
  80159a:	e8 58 15 00 00       	call   802af7 <_panic>
  80159f:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8015a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015a8:	89 50 02             	mov    %edx,0x2(%eax)
  8015ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015ae:	8b 40 02             	mov    0x2(%eax),%eax
  8015b1:	85 c0                	test   %eax,%eax
  8015b3:	74 0d                	je     8015c2 <create_buddy_space+0xa0>
  8015b5:	a1 10 41 80 00       	mov    0x804110,%eax
  8015ba:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8015bd:	89 50 06             	mov    %edx,0x6(%eax)
  8015c0:	eb 08                	jmp    8015ca <create_buddy_space+0xa8>
  8015c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015c5:	a3 14 41 80 00       	mov    %eax,0x804114
  8015ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015cd:	a3 10 41 80 00       	mov    %eax,0x804110
  8015d2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015d5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8015dc:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8015e1:	40                   	inc    %eax
  8015e2:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  8015e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8015ea:	c9                   	leave  
  8015eb:	c3                   	ret    

008015ec <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8015ec:	55                   	push   %ebp
  8015ed:	89 e5                	mov    %esp,%ebp
  8015ef:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  8015f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  8015f8:	a1 20 41 80 00       	mov    0x804120,%eax
  8015fd:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801600:	72 16                	jb     801618 <delete_buddy_space+0x2c>
  801602:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801607:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80160a:	73 0c                	jae    801618 <delete_buddy_space+0x2c>
  80160c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80160f:	25 ff 0f 00 00       	and    $0xfff,%eax
  801614:	85 c0                	test   %eax,%eax
  801616:	74 14                	je     80162c <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801618:	ff 75 f4             	pushl  -0xc(%ebp)
  80161b:	68 b8 35 80 00       	push   $0x8035b8
  801620:	6a 3e                	push   $0x3e
  801622:	68 ab 35 80 00       	push   $0x8035ab
  801627:	e8 cb 14 00 00       	call   802af7 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  80162c:	a1 20 41 80 00       	mov    0x804120,%eax
  801631:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801634:	29 c2                	sub    %eax,%edx
  801636:	89 d0                	mov    %edx,%eax
  801638:	c1 e8 0c             	shr    $0xc,%eax
  80163b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  80163e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801641:	01 c0                	add    %eax,%eax
  801643:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80164a:	c1 e8 1c             	shr    $0x1c,%eax
  80164d:	83 f8 02             	cmp    $0x2,%eax
  801650:	74 14                	je     801666 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801652:	ff 75 f4             	pushl  -0xc(%ebp)
  801655:	68 e4 35 80 00       	push   $0x8035e4
  80165a:	6a 41                	push   $0x41
  80165c:	68 ab 35 80 00       	push   $0x8035ab
  801661:	e8 91 14 00 00       	call   802af7 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801666:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801669:	01 c0                	add    %eax,%eax
  80166b:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801672:	01 00 00 10 
		free(va);
  801676:	83 ec 0c             	sub    $0xc,%esp
  801679:	ff 75 08             	pushl  0x8(%ebp)
  80167c:	e8 8e 02 00 00       	call   80190f <free>
  801681:	83 c4 10             	add    $0x10,%esp
}
  801684:	90                   	nop
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
  80168a:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80168d:	e8 51 fe ff ff       	call   8014e3 <uheap_init>
	if (size == 0) return NULL ;
  801692:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801696:	75 0a                	jne    8016a2 <malloc+0x1b>
  801698:	b8 00 00 00 00       	mov    $0x0,%eax
  80169d:	e9 6b 02 00 00       	jmp    80190d <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  8016a2:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  8016a9:	77 13                	ja     8016be <malloc+0x37>
			return alloc_block(size);
  8016ab:	83 ec 0c             	sub    $0xc,%esp
  8016ae:	ff 75 08             	pushl  0x8(%ebp)
  8016b1:	e8 e4 0b 00 00       	call   80229a <alloc_block>
  8016b6:	83 c4 10             	add    $0x10,%esp
  8016b9:	e9 4f 02 00 00       	jmp    80190d <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  8016be:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8016c5:	76 0a                	jbe    8016d1 <malloc+0x4a>
			return NULL;
  8016c7:	b8 00 00 00 00       	mov    $0x0,%eax
  8016cc:	e9 3c 02 00 00       	jmp    80190d <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8016d1:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8016d8:	8b 55 08             	mov    0x8(%ebp),%edx
  8016db:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8016de:	01 d0                	add    %edx,%eax
  8016e0:	48                   	dec    %eax
  8016e1:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8016e4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8016e7:	ba 00 00 00 00       	mov    $0x0,%edx
  8016ec:	f7 75 d4             	divl   -0x2c(%ebp)
  8016ef:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8016f2:	29 d0                	sub    %edx,%eax
  8016f4:	c1 e8 0c             	shr    $0xc,%eax
  8016f7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8016fa:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801701:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801704:	01 c0                	add    %eax,%eax
  801706:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801709:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80170c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801713:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801716:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  80171d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801724:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80172b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801732:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801739:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801740:	eb 64                	jmp    8017a6 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801742:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801745:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80174a:	01 c0                	add    %eax,%eax
  80174c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801753:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801758:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  80175b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80175e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801761:	75 0e                	jne    801771 <malloc+0xea>
			{
				exLink = cur;
  801763:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801766:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801769:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80176c:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  80176f:	eb 3b                	jmp    8017ac <malloc+0x125>
			}
			if (len > wLen)
  801771:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801774:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801777:	76 12                	jbe    80178b <malloc+0x104>
			{
				wLen = len;
  801779:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80177c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  80177f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801782:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801785:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801788:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  80178b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80178e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801791:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801794:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801799:	01 c0                	add    %eax,%eax
  80179b:	40                   	inc    %eax
  80179c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  8017a6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017aa:	75 96                	jne    801742 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  8017ac:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8017b0:	74 4f                	je     801801 <malloc+0x17a>
		{
			idx = exLink - 1;
  8017b2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017b5:	48                   	dec    %eax
  8017b6:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  8017b9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8017bd:	75 1c                	jne    8017db <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  8017bf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017c2:	01 c0                	add    %eax,%eax
  8017c4:	40                   	inc    %eax
  8017c5:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8017cc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8017cf:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8017d6:	e9 e2 00 00 00       	jmp    8018bd <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  8017db:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017de:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8017e3:	01 c0                	add    %eax,%eax
  8017e5:	8d 50 01             	lea    0x1(%eax),%edx
  8017e8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017eb:	01 c0                	add    %eax,%eax
  8017ed:	40                   	inc    %eax
  8017ee:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017f5:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  8017fc:	e9 bc 00 00 00       	jmp    8018bd <malloc+0x236>
		}
		else if (wLen > need)
  801801:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801804:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801807:	76 77                	jbe    801880 <malloc+0x1f9>
		{
			idx = wLink - 1;
  801809:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80180c:	48                   	dec    %eax
  80180d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801810:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801813:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801816:	01 d0                	add    %edx,%eax
  801818:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  80181b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80181e:	01 c0                	add    %eax,%eax
  801820:	89 c2                	mov    %eax,%edx
  801822:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801825:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801828:	0d 00 00 00 30       	or     $0x30000000,%eax
  80182d:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801834:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801837:	01 c0                	add    %eax,%eax
  801839:	8d 50 01             	lea    0x1(%eax),%edx
  80183c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80183f:	01 c0                	add    %eax,%eax
  801841:	40                   	inc    %eax
  801842:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801849:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801850:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801854:	75 12                	jne    801868 <malloc+0x1e1>
				__uhm[head] = r + 1;
  801856:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801859:	8d 50 01             	lea    0x1(%eax),%edx
  80185c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80185f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801866:	eb 55                	jmp    8018bd <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801868:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80186b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801870:	01 c0                	add    %eax,%eax
  801872:	40                   	inc    %eax
  801873:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801876:	42                   	inc    %edx
  801877:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80187e:	eb 3d                	jmp    8018bd <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801880:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801886:	a1 20 41 80 00       	mov    0x804120,%eax
  80188b:	29 c2                	sub    %eax,%edx
  80188d:	89 d0                	mov    %edx,%eax
  80188f:	c1 e8 0c             	shr    $0xc,%eax
  801892:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801895:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801898:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80189b:	01 d0                	add    %edx,%eax
  80189d:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8018a0:	76 07                	jbe    8018a9 <malloc+0x222>
				return NULL;
  8018a2:	b8 00 00 00 00       	mov    $0x0,%eax
  8018a7:	eb 64                	jmp    80190d <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  8018a9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018ac:	c1 e0 0c             	shl    $0xc,%eax
  8018af:	89 c2                	mov    %eax,%edx
  8018b1:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018b6:	01 d0                	add    %edx,%eax
  8018b8:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  8018bd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018c0:	01 c0                	add    %eax,%eax
  8018c2:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8018c5:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  8018cb:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  8018d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018d5:	01 c0                	add    %eax,%eax
  8018d7:	40                   	inc    %eax
  8018d8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8018df:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  8018e3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018e6:	c1 e0 0c             	shl    $0xc,%eax
  8018e9:	89 c2                	mov    %eax,%edx
  8018eb:	a1 20 41 80 00       	mov    0x804120,%eax
  8018f0:	01 d0                	add    %edx,%eax
  8018f2:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  8018f5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018f8:	c1 e0 0c             	shl    $0xc,%eax
  8018fb:	83 ec 08             	sub    $0x8,%esp
  8018fe:	50                   	push   %eax
  8018ff:	ff 75 b8             	pushl  -0x48(%ebp)
  801902:	e8 bc 08 00 00       	call   8021c3 <sys_allocate_user_mem>
  801907:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  80190a:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80190d:	c9                   	leave  
  80190e:	c3                   	ret    

0080190f <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80190f:	55                   	push   %ebp
  801910:	89 e5                	mov    %esp,%ebp
  801912:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801915:	8b 45 08             	mov    0x8(%ebp),%eax
  801918:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  80191b:	a1 20 41 80 00       	mov    0x804120,%eax
  801920:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801923:	72 0a                	jb     80192f <free+0x20>
  801925:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80192a:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  80192d:	72 17                	jb     801946 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  80192f:	ff 75 d4             	pushl  -0x2c(%ebp)
  801932:	68 18 36 80 00       	push   $0x803618
  801937:	68 a8 00 00 00       	push   $0xa8
  80193c:	68 ab 35 80 00       	push   $0x8035ab
  801941:	e8 b1 11 00 00       	call   802af7 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801946:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801949:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80194c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80194f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801954:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801957:	a1 20 41 80 00       	mov    0x804120,%eax
  80195c:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80195f:	29 c2                	sub    %eax,%edx
  801961:	89 d0                	mov    %edx,%eax
  801963:	c1 e8 0c             	shr    $0xc,%eax
  801966:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801969:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80196c:	01 c0                	add    %eax,%eax
  80196e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801975:	c1 e8 1c             	shr    $0x1c,%eax
  801978:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  80197b:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  80197f:	75 1b                	jne    80199c <free+0x8d>
  801981:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801984:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801987:	74 13                	je     80199c <free+0x8d>
		{
			free_block(virtual_address);
  801989:	83 ec 0c             	sub    $0xc,%esp
  80198c:	ff 75 08             	pushl  0x8(%ebp)
  80198f:	e8 d5 0b 00 00       	call   802569 <free_block>
  801994:	83 c4 10             	add    $0x10,%esp
			return;
  801997:	e9 58 02 00 00       	jmp    801bf4 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  80199c:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  8019a0:	75 08                	jne    8019aa <free+0x9b>
  8019a2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019a5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8019a8:	74 17                	je     8019c1 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  8019aa:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019ad:	68 18 36 80 00       	push   $0x803618
  8019b2:	68 b4 00 00 00       	push   $0xb4
  8019b7:	68 ab 35 80 00       	push   $0x8035ab
  8019bc:	e8 36 11 00 00       	call   802af7 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  8019c1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8019c4:	01 c0                	add    %eax,%eax
  8019c6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019cd:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8019d2:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  8019d5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8019d8:	c1 e0 0c             	shl    $0xc,%eax
  8019db:	83 ec 08             	sub    $0x8,%esp
  8019de:	50                   	push   %eax
  8019df:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019e2:	e8 c0 07 00 00       	call   8021a7 <sys_free_user_mem>
  8019e7:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8019ea:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  8019f1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8019f4:	01 c0                	add    %eax,%eax
  8019f6:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8019f9:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019ff:	a1 20 41 80 00       	mov    0x804120,%eax
  801a04:	29 c2                	sub    %eax,%edx
  801a06:	89 d0                	mov    %edx,%eax
  801a08:	c1 e8 0c             	shr    $0xc,%eax
  801a0b:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801a0e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a15:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a1c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801a1f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a26:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801a29:	eb 21                	jmp    801a4c <free+0x13d>
		{
			pp = prv;
  801a2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a2e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801a31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a34:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801a37:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a3a:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801a3f:	01 c0                	add    %eax,%eax
  801a41:	40                   	inc    %eax
  801a42:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a49:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801a4c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a50:	74 09                	je     801a5b <free+0x14c>
  801a52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a55:	48                   	dec    %eax
  801a56:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801a59:	72 d0                	jb     801a2b <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801a5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a5e:	01 c0                	add    %eax,%eax
  801a60:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a67:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801a6b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a6e:	01 c0                	add    %eax,%eax
  801a70:	40                   	inc    %eax
  801a71:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a78:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801a7c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a7f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801a82:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801a85:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801a88:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a8b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801a8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a91:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801a94:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a98:	74 6b                	je     801b05 <free+0x1f6>
  801a9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a9d:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801aa0:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801aa3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801aa6:	01 d0                	add    %edx,%eax
  801aa8:	39 c1                	cmp    %eax,%ecx
  801aaa:	75 59                	jne    801b05 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801aac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801aaf:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ab4:	01 c0                	add    %eax,%eax
  801ab6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801abd:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801ac2:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801ac5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ac8:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801acd:	01 c0                	add    %eax,%eax
  801acf:	40                   	inc    %eax
  801ad0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ad7:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801ada:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801add:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ae2:	01 c0                	add    %eax,%eax
  801ae4:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801aeb:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801aef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801af2:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801af7:	01 c0                	add    %eax,%eax
  801af9:	40                   	inc    %eax
  801afa:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b01:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801b05:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b09:	74 44                	je     801b4f <free+0x240>
  801b0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b0e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b13:	01 c0                	add    %eax,%eax
  801b15:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b1c:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b21:	89 c2                	mov    %eax,%edx
  801b23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b26:	01 d0                	add    %edx,%eax
  801b28:	48                   	dec    %eax
  801b29:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b2c:	75 21                	jne    801b4f <free+0x240>
		{
			start = prv - 1;
  801b2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b31:	48                   	dec    %eax
  801b32:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801b35:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b38:	01 c0                	add    %eax,%eax
  801b3a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b41:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b46:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801b49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b4c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801b4f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801b52:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b55:	01 d0                	add    %edx,%eax
  801b57:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801b5a:	75 3e                	jne    801b9a <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801b5c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b5f:	01 c0                	add    %eax,%eax
  801b61:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b68:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801b6c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b6f:	01 c0                	add    %eax,%eax
  801b71:	40                   	inc    %eax
  801b72:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b79:	00 00 00 00 
			link = 0;
  801b7d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801b84:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b87:	c1 e0 0c             	shl    $0xc,%eax
  801b8a:	89 c2                	mov    %eax,%edx
  801b8c:	a1 20 41 80 00       	mov    0x804120,%eax
  801b91:	01 d0                	add    %edx,%eax
  801b93:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801b98:	eb 2e                	jmp    801bc8 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801b9a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b9d:	01 c0                	add    %eax,%eax
  801b9f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801ba2:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801ba8:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801baf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bb2:	01 c0                	add    %eax,%eax
  801bb4:	8d 50 01             	lea    0x1(%eax),%edx
  801bb7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bba:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801bc1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bc4:	40                   	inc    %eax
  801bc5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801bc8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801bcc:	75 0f                	jne    801bdd <free+0x2ce>
			__uhm[head] = link;
  801bce:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801bd1:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801bd4:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801bdb:	eb 17                	jmp    801bf4 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801bdd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801be0:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801be5:	01 c0                	add    %eax,%eax
  801be7:	8d 50 01             	lea    0x1(%eax),%edx
  801bea:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bed:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801bf4:	c9                   	leave  
  801bf5:	c3                   	ret    

00801bf6 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801bf6:	55                   	push   %ebp
  801bf7:	89 e5                	mov    %esp,%ebp
  801bf9:	83 ec 18             	sub    $0x18,%esp
  801bfc:	8b 45 10             	mov    0x10(%ebp),%eax
  801bff:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c02:	e8 dc f8 ff ff       	call   8014e3 <uheap_init>
	if (size == 0) return NULL ;
  801c07:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c0b:	75 07                	jne    801c14 <smalloc+0x1e>
  801c0d:	b8 00 00 00 00       	mov    $0x0,%eax
  801c12:	eb 17                	jmp    801c2b <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801c14:	83 ec 04             	sub    $0x4,%esp
  801c17:	68 3c 36 80 00       	push   $0x80363c
  801c1c:	68 fa 00 00 00       	push   $0xfa
  801c21:	68 ab 35 80 00       	push   $0x8035ab
  801c26:	e8 cc 0e 00 00       	call   802af7 <_panic>
}
  801c2b:	c9                   	leave  
  801c2c:	c3                   	ret    

00801c2d <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c2d:	55                   	push   %ebp
  801c2e:	89 e5                	mov    %esp,%ebp
  801c30:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c33:	e8 ab f8 ff ff       	call   8014e3 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801c38:	83 ec 04             	sub    $0x4,%esp
  801c3b:	68 64 36 80 00       	push   $0x803664
  801c40:	68 0a 01 00 00       	push   $0x10a
  801c45:	68 ab 35 80 00       	push   $0x8035ab
  801c4a:	e8 a8 0e 00 00       	call   802af7 <_panic>

00801c4f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801c4f:	55                   	push   %ebp
  801c50:	89 e5                	mov    %esp,%ebp
  801c52:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801c55:	83 ec 04             	sub    $0x4,%esp
  801c58:	68 88 36 80 00       	push   $0x803688
  801c5d:	68 19 01 00 00       	push   $0x119
  801c62:	68 ab 35 80 00       	push   $0x8035ab
  801c67:	e8 8b 0e 00 00       	call   802af7 <_panic>

00801c6c <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801c6c:	55                   	push   %ebp
  801c6d:	89 e5                	mov    %esp,%ebp
  801c6f:	57                   	push   %edi
  801c70:	56                   	push   %esi
  801c71:	53                   	push   %ebx
  801c72:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801c75:	8b 45 08             	mov    0x8(%ebp),%eax
  801c78:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c7b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c7e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c81:	8b 7d 18             	mov    0x18(%ebp),%edi
  801c84:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801c87:	cd 30                	int    $0x30
  801c89:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801c8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801c8f:	83 c4 10             	add    $0x10,%esp
  801c92:	5b                   	pop    %ebx
  801c93:	5e                   	pop    %esi
  801c94:	5f                   	pop    %edi
  801c95:	5d                   	pop    %ebp
  801c96:	c3                   	ret    

00801c97 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801c97:	55                   	push   %ebp
  801c98:	89 e5                	mov    %esp,%ebp
  801c9a:	83 ec 04             	sub    $0x4,%esp
  801c9d:	8b 45 10             	mov    0x10(%ebp),%eax
  801ca0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801ca3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ca6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801caa:	8b 45 08             	mov    0x8(%ebp),%eax
  801cad:	6a 00                	push   $0x0
  801caf:	51                   	push   %ecx
  801cb0:	52                   	push   %edx
  801cb1:	ff 75 0c             	pushl  0xc(%ebp)
  801cb4:	50                   	push   %eax
  801cb5:	6a 00                	push   $0x0
  801cb7:	e8 b0 ff ff ff       	call   801c6c <syscall>
  801cbc:	83 c4 18             	add    $0x18,%esp
}
  801cbf:	90                   	nop
  801cc0:	c9                   	leave  
  801cc1:	c3                   	ret    

00801cc2 <sys_cgetc>:

int
sys_cgetc(void)
{
  801cc2:	55                   	push   %ebp
  801cc3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801cc5:	6a 00                	push   $0x0
  801cc7:	6a 00                	push   $0x0
  801cc9:	6a 00                	push   $0x0
  801ccb:	6a 00                	push   $0x0
  801ccd:	6a 00                	push   $0x0
  801ccf:	6a 02                	push   $0x2
  801cd1:	e8 96 ff ff ff       	call   801c6c <syscall>
  801cd6:	83 c4 18             	add    $0x18,%esp
}
  801cd9:	c9                   	leave  
  801cda:	c3                   	ret    

00801cdb <sys_lock_cons>:

void sys_lock_cons(void)
{
  801cdb:	55                   	push   %ebp
  801cdc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801cde:	6a 00                	push   $0x0
  801ce0:	6a 00                	push   $0x0
  801ce2:	6a 00                	push   $0x0
  801ce4:	6a 00                	push   $0x0
  801ce6:	6a 00                	push   $0x0
  801ce8:	6a 03                	push   $0x3
  801cea:	e8 7d ff ff ff       	call   801c6c <syscall>
  801cef:	83 c4 18             	add    $0x18,%esp
}
  801cf2:	90                   	nop
  801cf3:	c9                   	leave  
  801cf4:	c3                   	ret    

00801cf5 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801cf5:	55                   	push   %ebp
  801cf6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801cf8:	6a 00                	push   $0x0
  801cfa:	6a 00                	push   $0x0
  801cfc:	6a 00                	push   $0x0
  801cfe:	6a 00                	push   $0x0
  801d00:	6a 00                	push   $0x0
  801d02:	6a 04                	push   $0x4
  801d04:	e8 63 ff ff ff       	call   801c6c <syscall>
  801d09:	83 c4 18             	add    $0x18,%esp
}
  801d0c:	90                   	nop
  801d0d:	c9                   	leave  
  801d0e:	c3                   	ret    

00801d0f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d0f:	55                   	push   %ebp
  801d10:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d12:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d15:	8b 45 08             	mov    0x8(%ebp),%eax
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 00                	push   $0x0
  801d1e:	52                   	push   %edx
  801d1f:	50                   	push   %eax
  801d20:	6a 08                	push   $0x8
  801d22:	e8 45 ff ff ff       	call   801c6c <syscall>
  801d27:	83 c4 18             	add    $0x18,%esp
}
  801d2a:	c9                   	leave  
  801d2b:	c3                   	ret    

00801d2c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d2c:	55                   	push   %ebp
  801d2d:	89 e5                	mov    %esp,%ebp
  801d2f:	56                   	push   %esi
  801d30:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d31:	8b 75 18             	mov    0x18(%ebp),%esi
  801d34:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d37:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d3a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d40:	56                   	push   %esi
  801d41:	53                   	push   %ebx
  801d42:	51                   	push   %ecx
  801d43:	52                   	push   %edx
  801d44:	50                   	push   %eax
  801d45:	6a 09                	push   $0x9
  801d47:	e8 20 ff ff ff       	call   801c6c <syscall>
  801d4c:	83 c4 18             	add    $0x18,%esp
}
  801d4f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d52:	5b                   	pop    %ebx
  801d53:	5e                   	pop    %esi
  801d54:	5d                   	pop    %ebp
  801d55:	c3                   	ret    

00801d56 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d56:	55                   	push   %ebp
  801d57:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d59:	6a 00                	push   $0x0
  801d5b:	6a 00                	push   $0x0
  801d5d:	6a 00                	push   $0x0
  801d5f:	6a 00                	push   $0x0
  801d61:	ff 75 08             	pushl  0x8(%ebp)
  801d64:	6a 0a                	push   $0xa
  801d66:	e8 01 ff ff ff       	call   801c6c <syscall>
  801d6b:	83 c4 18             	add    $0x18,%esp
}
  801d6e:	c9                   	leave  
  801d6f:	c3                   	ret    

00801d70 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801d70:	55                   	push   %ebp
  801d71:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801d73:	6a 00                	push   $0x0
  801d75:	6a 00                	push   $0x0
  801d77:	6a 00                	push   $0x0
  801d79:	ff 75 0c             	pushl  0xc(%ebp)
  801d7c:	ff 75 08             	pushl  0x8(%ebp)
  801d7f:	6a 0b                	push   $0xb
  801d81:	e8 e6 fe ff ff       	call   801c6c <syscall>
  801d86:	83 c4 18             	add    $0x18,%esp
}
  801d89:	c9                   	leave  
  801d8a:	c3                   	ret    

00801d8b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801d8b:	55                   	push   %ebp
  801d8c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801d8e:	6a 00                	push   $0x0
  801d90:	6a 00                	push   $0x0
  801d92:	6a 00                	push   $0x0
  801d94:	6a 00                	push   $0x0
  801d96:	6a 00                	push   $0x0
  801d98:	6a 0c                	push   $0xc
  801d9a:	e8 cd fe ff ff       	call   801c6c <syscall>
  801d9f:	83 c4 18             	add    $0x18,%esp
}
  801da2:	c9                   	leave  
  801da3:	c3                   	ret    

00801da4 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801da4:	55                   	push   %ebp
  801da5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801da7:	6a 00                	push   $0x0
  801da9:	6a 00                	push   $0x0
  801dab:	6a 00                	push   $0x0
  801dad:	6a 00                	push   $0x0
  801daf:	6a 00                	push   $0x0
  801db1:	6a 0d                	push   $0xd
  801db3:	e8 b4 fe ff ff       	call   801c6c <syscall>
  801db8:	83 c4 18             	add    $0x18,%esp
}
  801dbb:	c9                   	leave  
  801dbc:	c3                   	ret    

00801dbd <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801dbd:	55                   	push   %ebp
  801dbe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801dc0:	6a 00                	push   $0x0
  801dc2:	6a 00                	push   $0x0
  801dc4:	6a 00                	push   $0x0
  801dc6:	6a 00                	push   $0x0
  801dc8:	6a 00                	push   $0x0
  801dca:	6a 0e                	push   $0xe
  801dcc:	e8 9b fe ff ff       	call   801c6c <syscall>
  801dd1:	83 c4 18             	add    $0x18,%esp
}
  801dd4:	c9                   	leave  
  801dd5:	c3                   	ret    

00801dd6 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801dd6:	55                   	push   %ebp
  801dd7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801dd9:	6a 00                	push   $0x0
  801ddb:	6a 00                	push   $0x0
  801ddd:	6a 00                	push   $0x0
  801ddf:	6a 00                	push   $0x0
  801de1:	6a 00                	push   $0x0
  801de3:	6a 0f                	push   $0xf
  801de5:	e8 82 fe ff ff       	call   801c6c <syscall>
  801dea:	83 c4 18             	add    $0x18,%esp
}
  801ded:	c9                   	leave  
  801dee:	c3                   	ret    

00801def <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801def:	55                   	push   %ebp
  801df0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801df2:	6a 00                	push   $0x0
  801df4:	6a 00                	push   $0x0
  801df6:	6a 00                	push   $0x0
  801df8:	6a 00                	push   $0x0
  801dfa:	ff 75 08             	pushl  0x8(%ebp)
  801dfd:	6a 10                	push   $0x10
  801dff:	e8 68 fe ff ff       	call   801c6c <syscall>
  801e04:	83 c4 18             	add    $0x18,%esp
}
  801e07:	c9                   	leave  
  801e08:	c3                   	ret    

00801e09 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e09:	55                   	push   %ebp
  801e0a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e0c:	6a 00                	push   $0x0
  801e0e:	6a 00                	push   $0x0
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	6a 11                	push   $0x11
  801e18:	e8 4f fe ff ff       	call   801c6c <syscall>
  801e1d:	83 c4 18             	add    $0x18,%esp
}
  801e20:	90                   	nop
  801e21:	c9                   	leave  
  801e22:	c3                   	ret    

00801e23 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e23:	55                   	push   %ebp
  801e24:	89 e5                	mov    %esp,%ebp
  801e26:	83 ec 04             	sub    $0x4,%esp
  801e29:	8b 45 08             	mov    0x8(%ebp),%eax
  801e2c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e2f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e33:	6a 00                	push   $0x0
  801e35:	6a 00                	push   $0x0
  801e37:	6a 00                	push   $0x0
  801e39:	6a 00                	push   $0x0
  801e3b:	50                   	push   %eax
  801e3c:	6a 01                	push   $0x1
  801e3e:	e8 29 fe ff ff       	call   801c6c <syscall>
  801e43:	83 c4 18             	add    $0x18,%esp
}
  801e46:	90                   	nop
  801e47:	c9                   	leave  
  801e48:	c3                   	ret    

00801e49 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e49:	55                   	push   %ebp
  801e4a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	6a 14                	push   $0x14
  801e58:	e8 0f fe ff ff       	call   801c6c <syscall>
  801e5d:	83 c4 18             	add    $0x18,%esp
}
  801e60:	90                   	nop
  801e61:	c9                   	leave  
  801e62:	c3                   	ret    

00801e63 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e63:	55                   	push   %ebp
  801e64:	89 e5                	mov    %esp,%ebp
  801e66:	83 ec 04             	sub    $0x4,%esp
  801e69:	8b 45 10             	mov    0x10(%ebp),%eax
  801e6c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801e6f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e72:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e76:	8b 45 08             	mov    0x8(%ebp),%eax
  801e79:	6a 00                	push   $0x0
  801e7b:	51                   	push   %ecx
  801e7c:	52                   	push   %edx
  801e7d:	ff 75 0c             	pushl  0xc(%ebp)
  801e80:	50                   	push   %eax
  801e81:	6a 15                	push   $0x15
  801e83:	e8 e4 fd ff ff       	call   801c6c <syscall>
  801e88:	83 c4 18             	add    $0x18,%esp
}
  801e8b:	c9                   	leave  
  801e8c:	c3                   	ret    

00801e8d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801e8d:	55                   	push   %ebp
  801e8e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801e90:	8b 55 10             	mov    0x10(%ebp),%edx
  801e93:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e96:	6a 00                	push   $0x0
  801e98:	6a 00                	push   $0x0
  801e9a:	52                   	push   %edx
  801e9b:	50                   	push   %eax
  801e9c:	ff 75 08             	pushl  0x8(%ebp)
  801e9f:	6a 16                	push   $0x16
  801ea1:	e8 c6 fd ff ff       	call   801c6c <syscall>
  801ea6:	83 c4 18             	add    $0x18,%esp
}
  801ea9:	c9                   	leave  
  801eaa:	c3                   	ret    

00801eab <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801eab:	55                   	push   %ebp
  801eac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801eae:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb4:	6a 00                	push   $0x0
  801eb6:	6a 00                	push   $0x0
  801eb8:	6a 00                	push   $0x0
  801eba:	52                   	push   %edx
  801ebb:	50                   	push   %eax
  801ebc:	6a 17                	push   $0x17
  801ebe:	e8 a9 fd ff ff       	call   801c6c <syscall>
  801ec3:	83 c4 18             	add    $0x18,%esp
}
  801ec6:	c9                   	leave  
  801ec7:	c3                   	ret    

00801ec8 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801ec8:	55                   	push   %ebp
  801ec9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ecb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ece:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed1:	6a 00                	push   $0x0
  801ed3:	6a 00                	push   $0x0
  801ed5:	6a 00                	push   $0x0
  801ed7:	52                   	push   %edx
  801ed8:	50                   	push   %eax
  801ed9:	6a 18                	push   $0x18
  801edb:	e8 8c fd ff ff       	call   801c6c <syscall>
  801ee0:	83 c4 18             	add    $0x18,%esp
}
  801ee3:	c9                   	leave  
  801ee4:	c3                   	ret    

00801ee5 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801ee5:	55                   	push   %ebp
  801ee6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801ee8:	8b 45 08             	mov    0x8(%ebp),%eax
  801eeb:	6a 00                	push   $0x0
  801eed:	ff 75 14             	pushl  0x14(%ebp)
  801ef0:	ff 75 10             	pushl  0x10(%ebp)
  801ef3:	ff 75 0c             	pushl  0xc(%ebp)
  801ef6:	50                   	push   %eax
  801ef7:	6a 19                	push   $0x19
  801ef9:	e8 6e fd ff ff       	call   801c6c <syscall>
  801efe:	83 c4 18             	add    $0x18,%esp
}
  801f01:	c9                   	leave  
  801f02:	c3                   	ret    

00801f03 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f03:	55                   	push   %ebp
  801f04:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f06:	8b 45 08             	mov    0x8(%ebp),%eax
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	6a 00                	push   $0x0
  801f0f:	6a 00                	push   $0x0
  801f11:	50                   	push   %eax
  801f12:	6a 1a                	push   $0x1a
  801f14:	e8 53 fd ff ff       	call   801c6c <syscall>
  801f19:	83 c4 18             	add    $0x18,%esp
}
  801f1c:	90                   	nop
  801f1d:	c9                   	leave  
  801f1e:	c3                   	ret    

00801f1f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f1f:	55                   	push   %ebp
  801f20:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f22:	8b 45 08             	mov    0x8(%ebp),%eax
  801f25:	6a 00                	push   $0x0
  801f27:	6a 00                	push   $0x0
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	50                   	push   %eax
  801f2e:	6a 1b                	push   $0x1b
  801f30:	e8 37 fd ff ff       	call   801c6c <syscall>
  801f35:	83 c4 18             	add    $0x18,%esp
}
  801f38:	c9                   	leave  
  801f39:	c3                   	ret    

00801f3a <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f3a:	55                   	push   %ebp
  801f3b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	6a 05                	push   $0x5
  801f49:	e8 1e fd ff ff       	call   801c6c <syscall>
  801f4e:	83 c4 18             	add    $0x18,%esp
}
  801f51:	c9                   	leave  
  801f52:	c3                   	ret    

00801f53 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f53:	55                   	push   %ebp
  801f54:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f56:	6a 00                	push   $0x0
  801f58:	6a 00                	push   $0x0
  801f5a:	6a 00                	push   $0x0
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 06                	push   $0x6
  801f62:	e8 05 fd ff ff       	call   801c6c <syscall>
  801f67:	83 c4 18             	add    $0x18,%esp
}
  801f6a:	c9                   	leave  
  801f6b:	c3                   	ret    

00801f6c <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801f6c:	55                   	push   %ebp
  801f6d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801f6f:	6a 00                	push   $0x0
  801f71:	6a 00                	push   $0x0
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	6a 00                	push   $0x0
  801f79:	6a 07                	push   $0x7
  801f7b:	e8 ec fc ff ff       	call   801c6c <syscall>
  801f80:	83 c4 18             	add    $0x18,%esp
}
  801f83:	c9                   	leave  
  801f84:	c3                   	ret    

00801f85 <sys_exit_env>:


void sys_exit_env(void)
{
  801f85:	55                   	push   %ebp
  801f86:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801f88:	6a 00                	push   $0x0
  801f8a:	6a 00                	push   $0x0
  801f8c:	6a 00                	push   $0x0
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	6a 1c                	push   $0x1c
  801f94:	e8 d3 fc ff ff       	call   801c6c <syscall>
  801f99:	83 c4 18             	add    $0x18,%esp
}
  801f9c:	90                   	nop
  801f9d:	c9                   	leave  
  801f9e:	c3                   	ret    

00801f9f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801f9f:	55                   	push   %ebp
  801fa0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801fa2:	6a 00                	push   $0x0
  801fa4:	6a 00                	push   $0x0
  801fa6:	ff 75 10             	pushl  0x10(%ebp)
  801fa9:	ff 75 0c             	pushl  0xc(%ebp)
  801fac:	ff 75 08             	pushl  0x8(%ebp)
  801faf:	6a 13                	push   $0x13
  801fb1:	e8 b6 fc ff ff       	call   801c6c <syscall>
  801fb6:	83 c4 18             	add    $0x18,%esp
	return ;
  801fb9:	90                   	nop
}
  801fba:	c9                   	leave  
  801fbb:	c3                   	ret    

00801fbc <sys_rcr2>:
uint32 sys_rcr2()
{
  801fbc:	55                   	push   %ebp
  801fbd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801fbf:	6a 00                	push   $0x0
  801fc1:	6a 00                	push   $0x0
  801fc3:	6a 00                	push   $0x0
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	6a 1e                	push   $0x1e
  801fcb:	e8 9c fc ff ff       	call   801c6c <syscall>
  801fd0:	83 c4 18             	add    $0x18,%esp
}
  801fd3:	c9                   	leave  
  801fd4:	c3                   	ret    

00801fd5 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801fd5:	55                   	push   %ebp
  801fd6:	89 e5                	mov    %esp,%ebp
  801fd8:	83 ec 04             	sub    $0x4,%esp
  801fdb:	8b 45 08             	mov    0x8(%ebp),%eax
  801fde:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801fe1:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 00                	push   $0x0
  801fe9:	6a 00                	push   $0x0
  801feb:	6a 00                	push   $0x0
  801fed:	50                   	push   %eax
  801fee:	6a 1f                	push   $0x1f
  801ff0:	e8 77 fc ff ff       	call   801c6c <syscall>
  801ff5:	83 c4 18             	add    $0x18,%esp
	return ;
  801ff8:	90                   	nop
}
  801ff9:	c9                   	leave  
  801ffa:	c3                   	ret    

00801ffb <rsttst>:
void rsttst()
{
  801ffb:	55                   	push   %ebp
  801ffc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ffe:	6a 00                	push   $0x0
  802000:	6a 00                	push   $0x0
  802002:	6a 00                	push   $0x0
  802004:	6a 00                	push   $0x0
  802006:	6a 00                	push   $0x0
  802008:	6a 21                	push   $0x21
  80200a:	e8 5d fc ff ff       	call   801c6c <syscall>
  80200f:	83 c4 18             	add    $0x18,%esp
	return ;
  802012:	90                   	nop
}
  802013:	c9                   	leave  
  802014:	c3                   	ret    

00802015 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802015:	55                   	push   %ebp
  802016:	89 e5                	mov    %esp,%ebp
  802018:	83 ec 04             	sub    $0x4,%esp
  80201b:	8b 45 14             	mov    0x14(%ebp),%eax
  80201e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802021:	8b 55 18             	mov    0x18(%ebp),%edx
  802024:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802028:	52                   	push   %edx
  802029:	50                   	push   %eax
  80202a:	ff 75 10             	pushl  0x10(%ebp)
  80202d:	ff 75 0c             	pushl  0xc(%ebp)
  802030:	ff 75 08             	pushl  0x8(%ebp)
  802033:	6a 20                	push   $0x20
  802035:	e8 32 fc ff ff       	call   801c6c <syscall>
  80203a:	83 c4 18             	add    $0x18,%esp
	return ;
  80203d:	90                   	nop
}
  80203e:	c9                   	leave  
  80203f:	c3                   	ret    

00802040 <chktst>:
void chktst(uint32 n)
{
  802040:	55                   	push   %ebp
  802041:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802043:	6a 00                	push   $0x0
  802045:	6a 00                	push   $0x0
  802047:	6a 00                	push   $0x0
  802049:	6a 00                	push   $0x0
  80204b:	ff 75 08             	pushl  0x8(%ebp)
  80204e:	6a 22                	push   $0x22
  802050:	e8 17 fc ff ff       	call   801c6c <syscall>
  802055:	83 c4 18             	add    $0x18,%esp
	return ;
  802058:	90                   	nop
}
  802059:	c9                   	leave  
  80205a:	c3                   	ret    

0080205b <inctst>:

void inctst()
{
  80205b:	55                   	push   %ebp
  80205c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80205e:	6a 00                	push   $0x0
  802060:	6a 00                	push   $0x0
  802062:	6a 00                	push   $0x0
  802064:	6a 00                	push   $0x0
  802066:	6a 00                	push   $0x0
  802068:	6a 23                	push   $0x23
  80206a:	e8 fd fb ff ff       	call   801c6c <syscall>
  80206f:	83 c4 18             	add    $0x18,%esp
	return ;
  802072:	90                   	nop
}
  802073:	c9                   	leave  
  802074:	c3                   	ret    

00802075 <gettst>:
uint32 gettst()
{
  802075:	55                   	push   %ebp
  802076:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802078:	6a 00                	push   $0x0
  80207a:	6a 00                	push   $0x0
  80207c:	6a 00                	push   $0x0
  80207e:	6a 00                	push   $0x0
  802080:	6a 00                	push   $0x0
  802082:	6a 24                	push   $0x24
  802084:	e8 e3 fb ff ff       	call   801c6c <syscall>
  802089:	83 c4 18             	add    $0x18,%esp
}
  80208c:	c9                   	leave  
  80208d:	c3                   	ret    

0080208e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80208e:	55                   	push   %ebp
  80208f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802091:	6a 00                	push   $0x0
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	6a 00                	push   $0x0
  802099:	6a 00                	push   $0x0
  80209b:	6a 25                	push   $0x25
  80209d:	e8 ca fb ff ff       	call   801c6c <syscall>
  8020a2:	83 c4 18             	add    $0x18,%esp
  8020a5:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8020aa:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8020af:	c9                   	leave  
  8020b0:	c3                   	ret    

008020b1 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8020b1:	55                   	push   %ebp
  8020b2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8020b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b7:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 00                	push   $0x0
  8020c0:	6a 00                	push   $0x0
  8020c2:	6a 00                	push   $0x0
  8020c4:	ff 75 08             	pushl  0x8(%ebp)
  8020c7:	6a 26                	push   $0x26
  8020c9:	e8 9e fb ff ff       	call   801c6c <syscall>
  8020ce:	83 c4 18             	add    $0x18,%esp
	return ;
  8020d1:	90                   	nop
}
  8020d2:	c9                   	leave  
  8020d3:	c3                   	ret    

008020d4 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8020d4:	55                   	push   %ebp
  8020d5:	89 e5                	mov    %esp,%ebp
  8020d7:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8020d8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8020db:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8020de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e4:	6a 00                	push   $0x0
  8020e6:	53                   	push   %ebx
  8020e7:	51                   	push   %ecx
  8020e8:	52                   	push   %edx
  8020e9:	50                   	push   %eax
  8020ea:	6a 27                	push   $0x27
  8020ec:	e8 7b fb ff ff       	call   801c6c <syscall>
  8020f1:	83 c4 18             	add    $0x18,%esp
}
  8020f4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8020f7:	c9                   	leave  
  8020f8:	c3                   	ret    

008020f9 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8020f9:	55                   	push   %ebp
  8020fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8020fc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802102:	6a 00                	push   $0x0
  802104:	6a 00                	push   $0x0
  802106:	6a 00                	push   $0x0
  802108:	52                   	push   %edx
  802109:	50                   	push   %eax
  80210a:	6a 28                	push   $0x28
  80210c:	e8 5b fb ff ff       	call   801c6c <syscall>
  802111:	83 c4 18             	add    $0x18,%esp
}
  802114:	c9                   	leave  
  802115:	c3                   	ret    

00802116 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802116:	55                   	push   %ebp
  802117:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802119:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80211c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80211f:	8b 45 08             	mov    0x8(%ebp),%eax
  802122:	6a 00                	push   $0x0
  802124:	51                   	push   %ecx
  802125:	ff 75 10             	pushl  0x10(%ebp)
  802128:	52                   	push   %edx
  802129:	50                   	push   %eax
  80212a:	6a 29                	push   $0x29
  80212c:	e8 3b fb ff ff       	call   801c6c <syscall>
  802131:	83 c4 18             	add    $0x18,%esp
}
  802134:	c9                   	leave  
  802135:	c3                   	ret    

00802136 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802136:	55                   	push   %ebp
  802137:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802139:	6a 00                	push   $0x0
  80213b:	6a 00                	push   $0x0
  80213d:	ff 75 10             	pushl  0x10(%ebp)
  802140:	ff 75 0c             	pushl  0xc(%ebp)
  802143:	ff 75 08             	pushl  0x8(%ebp)
  802146:	6a 12                	push   $0x12
  802148:	e8 1f fb ff ff       	call   801c6c <syscall>
  80214d:	83 c4 18             	add    $0x18,%esp
	return ;
  802150:	90                   	nop
}
  802151:	c9                   	leave  
  802152:	c3                   	ret    

00802153 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802153:	55                   	push   %ebp
  802154:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802156:	8b 55 0c             	mov    0xc(%ebp),%edx
  802159:	8b 45 08             	mov    0x8(%ebp),%eax
  80215c:	6a 00                	push   $0x0
  80215e:	6a 00                	push   $0x0
  802160:	6a 00                	push   $0x0
  802162:	52                   	push   %edx
  802163:	50                   	push   %eax
  802164:	6a 2a                	push   $0x2a
  802166:	e8 01 fb ff ff       	call   801c6c <syscall>
  80216b:	83 c4 18             	add    $0x18,%esp
	return;
  80216e:	90                   	nop
}
  80216f:	c9                   	leave  
  802170:	c3                   	ret    

00802171 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802171:	55                   	push   %ebp
  802172:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	6a 00                	push   $0x0
  80217a:	6a 00                	push   $0x0
  80217c:	6a 00                	push   $0x0
  80217e:	6a 2b                	push   $0x2b
  802180:	e8 e7 fa ff ff       	call   801c6c <syscall>
  802185:	83 c4 18             	add    $0x18,%esp
}
  802188:	c9                   	leave  
  802189:	c3                   	ret    

0080218a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80218a:	55                   	push   %ebp
  80218b:	89 e5                	mov    %esp,%ebp
  80218d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802190:	83 ec 04             	sub    $0x4,%esp
  802193:	68 ac 36 80 00       	push   $0x8036ac
  802198:	68 0a 01 00 00       	push   $0x10a
  80219d:	68 bc 36 80 00       	push   $0x8036bc
  8021a2:	e8 50 09 00 00       	call   802af7 <_panic>

008021a7 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021a7:	55                   	push   %ebp
  8021a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	ff 75 0c             	pushl  0xc(%ebp)
  8021b3:	ff 75 08             	pushl  0x8(%ebp)
  8021b6:	6a 33                	push   $0x33
  8021b8:	e8 af fa ff ff       	call   801c6c <syscall>
  8021bd:	83 c4 18             	add    $0x18,%esp
	return;
  8021c0:	90                   	nop
}
  8021c1:	c9                   	leave  
  8021c2:	c3                   	ret    

008021c3 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8021c3:	55                   	push   %ebp
  8021c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8021c6:	6a 00                	push   $0x0
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	ff 75 0c             	pushl  0xc(%ebp)
  8021cf:	ff 75 08             	pushl  0x8(%ebp)
  8021d2:	6a 34                	push   $0x34
  8021d4:	e8 93 fa ff ff       	call   801c6c <syscall>
  8021d9:	83 c4 18             	add    $0x18,%esp
	return ;
  8021dc:	90                   	nop
}
  8021dd:	c9                   	leave  
  8021de:	c3                   	ret    

008021df <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8021df:	55                   	push   %ebp
  8021e0:	89 e5                	mov    %esp,%ebp
  8021e2:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8021e5:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8021ec:	eb 36                	jmp    802224 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8021ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8021f1:	c1 e0 04             	shl    $0x4,%eax
  8021f4:	05 60 40 80 00       	add    $0x804060,%eax
  8021f9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8021ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802202:	c1 e0 04             	shl    $0x4,%eax
  802205:	05 64 40 80 00       	add    $0x804064,%eax
  80220a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802210:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802213:	c1 e0 04             	shl    $0x4,%eax
  802216:	05 6c 40 80 00       	add    $0x80406c,%eax
  80221b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802221:	ff 45 fc             	incl   -0x4(%ebp)
  802224:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802228:	7e c4                	jle    8021ee <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80222a:	90                   	nop
  80222b:	c9                   	leave  
  80222c:	c3                   	ret    

0080222d <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80222d:	55                   	push   %ebp
  80222e:	89 e5                	mov    %esp,%ebp
  802230:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802233:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80223a:	eb 24                	jmp    802260 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80223c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80223f:	c1 e0 04             	shl    $0x4,%eax
  802242:	05 6c 40 80 00       	add    $0x80406c,%eax
  802247:	8b 00                	mov    (%eax),%eax
  802249:	83 ec 04             	sub    $0x4,%esp
  80224c:	50                   	push   %eax
  80224d:	ff 75 f4             	pushl  -0xc(%ebp)
  802250:	68 cc 36 80 00       	push   $0x8036cc
  802255:	e8 a4 e3 ff ff       	call   8005fe <cprintf>
  80225a:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80225d:	ff 45 f4             	incl   -0xc(%ebp)
  802260:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802264:	7e d6                	jle    80223c <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802266:	90                   	nop
  802267:	c9                   	leave  
  802268:	c3                   	ret    

00802269 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802269:	55                   	push   %ebp
  80226a:	89 e5                	mov    %esp,%ebp
  80226c:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80226f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802273:	75 07                	jne    80227c <get_block_size+0x13>
			return 0;
  802275:	b8 00 00 00 00       	mov    $0x0,%eax
  80227a:	eb 1c                	jmp    802298 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80227c:	8b 45 08             	mov    0x8(%ebp),%eax
  80227f:	83 e8 0a             	sub    $0xa,%eax
  802282:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802285:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802288:	8a 00                	mov    (%eax),%al
  80228a:	0f b6 c0             	movzbl %al,%eax
  80228d:	ba 01 00 00 00       	mov    $0x1,%edx
  802292:	88 c1                	mov    %al,%cl
  802294:	d3 e2                	shl    %cl,%edx
  802296:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802298:	c9                   	leave  
  802299:	c3                   	ret    

0080229a <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80229a:	55                   	push   %ebp
  80229b:	89 e5                	mov    %esp,%ebp
  80229d:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8022a0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022a4:	75 0a                	jne    8022b0 <alloc_block+0x16>
			return NULL;
  8022a6:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ab:	e9 b7 02 00 00       	jmp    802567 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8022b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b3:	83 c0 0a             	add    $0xa,%eax
  8022b6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8022b9:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8022c0:	eb 03                	jmp    8022c5 <alloc_block+0x2b>
		{
			target_level++;
  8022c2:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8022c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c8:	ba 01 00 00 00       	mov    $0x1,%edx
  8022cd:	88 c1                	mov    %al,%cl
  8022cf:	d3 e2                	shl    %cl,%edx
  8022d1:	89 d0                	mov    %edx,%eax
  8022d3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8022d6:	72 ea                	jb     8022c2 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8022d8:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8022dc:	7e 0a                	jle    8022e8 <alloc_block+0x4e>
			return NULL;
  8022de:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e3:	e9 7f 02 00 00       	jmp    802567 <alloc_block+0x2cd>

		int current_level = target_level;
  8022e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022eb:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8022ee:	eb 03                	jmp    8022f3 <alloc_block+0x59>
		{
			current_level++;
  8022f0:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8022f3:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8022f7:	7f 11                	jg     80230a <alloc_block+0x70>
  8022f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022fc:	c1 e0 04             	shl    $0x4,%eax
  8022ff:	05 60 40 80 00       	add    $0x804060,%eax
  802304:	8b 00                	mov    (%eax),%eax
  802306:	85 c0                	test   %eax,%eax
  802308:	74 e6                	je     8022f0 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  80230a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80230e:	0f 8e 94 00 00 00    	jle    8023a8 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802314:	e8 09 f2 ff ff       	call   801522 <create_buddy_space>
  802319:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  80231c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802320:	75 0a                	jne    80232c <alloc_block+0x92>
				return NULL;
  802322:	b8 00 00 00 00       	mov    $0x0,%eax
  802327:	e9 3b 02 00 00       	jmp    802567 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  80232c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80232f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802332:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802335:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802338:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80233b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  80233f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802343:	75 14                	jne    802359 <alloc_block+0xbf>
  802345:	83 ec 04             	sub    $0x4,%esp
  802348:	68 dc 36 80 00       	push   $0x8036dc
  80234d:	6a 5b                	push   $0x5b
  80234f:	68 ff 36 80 00       	push   $0x8036ff
  802354:	e8 9e 07 00 00       	call   802af7 <_panic>
  802359:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80235f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802362:	89 50 02             	mov    %edx,0x2(%eax)
  802365:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802368:	8b 40 02             	mov    0x2(%eax),%eax
  80236b:	85 c0                	test   %eax,%eax
  80236d:	74 0d                	je     80237c <alloc_block+0xe2>
  80236f:	a1 10 41 80 00       	mov    0x804110,%eax
  802374:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802377:	89 50 06             	mov    %edx,0x6(%eax)
  80237a:	eb 08                	jmp    802384 <alloc_block+0xea>
  80237c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80237f:	a3 14 41 80 00       	mov    %eax,0x804114
  802384:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802387:	a3 10 41 80 00       	mov    %eax,0x804110
  80238c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80238f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802396:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80239b:	40                   	inc    %eax
  80239c:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8023a1:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8023a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ab:	c1 e0 04             	shl    $0x4,%eax
  8023ae:	05 60 40 80 00       	add    $0x804060,%eax
  8023b3:	8b 00                	mov    (%eax),%eax
  8023b5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8023b8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8023bc:	75 14                	jne    8023d2 <alloc_block+0x138>
  8023be:	83 ec 04             	sub    $0x4,%esp
  8023c1:	68 17 37 80 00       	push   $0x803717
  8023c6:	6a 60                	push   $0x60
  8023c8:	68 ff 36 80 00       	push   $0x8036ff
  8023cd:	e8 25 07 00 00       	call   802af7 <_panic>
  8023d2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023d5:	8b 40 02             	mov    0x2(%eax),%eax
  8023d8:	85 c0                	test   %eax,%eax
  8023da:	74 11                	je     8023ed <alloc_block+0x153>
  8023dc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023df:	8b 40 02             	mov    0x2(%eax),%eax
  8023e2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8023e5:	8b 52 06             	mov    0x6(%edx),%edx
  8023e8:	89 50 06             	mov    %edx,0x6(%eax)
  8023eb:	eb 14                	jmp    802401 <alloc_block+0x167>
  8023ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023f0:	8b 40 06             	mov    0x6(%eax),%eax
  8023f3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8023f6:	c1 e2 04             	shl    $0x4,%edx
  8023f9:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8023ff:	89 02                	mov    %eax,(%edx)
  802401:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802404:	8b 40 06             	mov    0x6(%eax),%eax
  802407:	85 c0                	test   %eax,%eax
  802409:	74 11                	je     80241c <alloc_block+0x182>
  80240b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80240e:	8b 40 06             	mov    0x6(%eax),%eax
  802411:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802414:	8b 52 02             	mov    0x2(%edx),%edx
  802417:	89 50 02             	mov    %edx,0x2(%eax)
  80241a:	eb 14                	jmp    802430 <alloc_block+0x196>
  80241c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80241f:	8b 40 02             	mov    0x2(%eax),%eax
  802422:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802425:	c1 e2 04             	shl    $0x4,%edx
  802428:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80242e:	89 02                	mov    %eax,(%edx)
  802430:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802433:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80243a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80243d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802444:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802447:	c1 e0 04             	shl    $0x4,%eax
  80244a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80244f:	8b 00                	mov    (%eax),%eax
  802451:	8d 50 ff             	lea    -0x1(%eax),%edx
  802454:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802457:	c1 e0 04             	shl    $0x4,%eax
  80245a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80245f:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802461:	e9 de 00 00 00       	jmp    802544 <alloc_block+0x2aa>
		{
			current_level--;
  802466:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802469:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80246c:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  80246f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802472:	ba 01 00 00 00       	mov    $0x1,%edx
  802477:	88 c1                	mov    %al,%cl
  802479:	d3 e2                	shl    %cl,%edx
  80247b:	89 d0                	mov    %edx,%eax
  80247d:	89 c2                	mov    %eax,%edx
  80247f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802482:	01 d0                	add    %edx,%eax
  802484:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802487:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80248a:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  80248d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802490:	88 c2                	mov    %al,%dl
  802492:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802495:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802497:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80249a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  80249e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a1:	88 c2                	mov    %al,%dl
  8024a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024a6:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8024a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ab:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8024af:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024b3:	75 14                	jne    8024c9 <alloc_block+0x22f>
  8024b5:	83 ec 04             	sub    $0x4,%esp
  8024b8:	68 dc 36 80 00       	push   $0x8036dc
  8024bd:	6a 70                	push   $0x70
  8024bf:	68 ff 36 80 00       	push   $0x8036ff
  8024c4:	e8 2e 06 00 00       	call   802af7 <_panic>
  8024c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024cc:	c1 e0 04             	shl    $0x4,%eax
  8024cf:	05 60 40 80 00       	add    $0x804060,%eax
  8024d4:	8b 10                	mov    (%eax),%edx
  8024d6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024d9:	89 50 02             	mov    %edx,0x2(%eax)
  8024dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024df:	8b 40 02             	mov    0x2(%eax),%eax
  8024e2:	85 c0                	test   %eax,%eax
  8024e4:	74 15                	je     8024fb <alloc_block+0x261>
  8024e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024e9:	c1 e0 04             	shl    $0x4,%eax
  8024ec:	05 60 40 80 00       	add    $0x804060,%eax
  8024f1:	8b 00                	mov    (%eax),%eax
  8024f3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8024f6:	89 50 06             	mov    %edx,0x6(%eax)
  8024f9:	eb 11                	jmp    80250c <alloc_block+0x272>
  8024fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024fe:	c1 e0 04             	shl    $0x4,%eax
  802501:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802507:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250a:	89 02                	mov    %eax,(%edx)
  80250c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80250f:	c1 e0 04             	shl    $0x4,%eax
  802512:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802518:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80251b:	89 02                	mov    %eax,(%edx)
  80251d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802520:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802527:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80252a:	c1 e0 04             	shl    $0x4,%eax
  80252d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802532:	8b 00                	mov    (%eax),%eax
  802534:	8d 50 01             	lea    0x1(%eax),%edx
  802537:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80253a:	c1 e0 04             	shl    $0x4,%eax
  80253d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802542:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802544:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802547:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80254a:	0f 8f 16 ff ff ff    	jg     802466 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802550:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802553:	88 c2                	mov    %al,%dl
  802555:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802558:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  80255a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80255d:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802561:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802564:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802567:	c9                   	leave  
  802568:	c3                   	ret    

00802569 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802569:	55                   	push   %ebp
  80256a:	89 e5                	mov    %esp,%ebp
  80256c:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80256f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802573:	0f 84 6e 03 00 00    	je     8028e7 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802579:	8b 45 08             	mov    0x8(%ebp),%eax
  80257c:	83 e8 0a             	sub    $0xa,%eax
  80257f:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802582:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802585:	8a 40 01             	mov    0x1(%eax),%al
  802588:	84 c0                	test   %al,%al
  80258a:	0f 85 5a 03 00 00    	jne    8028ea <free_block+0x381>
			return;

		int current_level = block->level;
  802590:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802593:	8a 00                	mov    (%eax),%al
  802595:	0f b6 c0             	movzbl %al,%eax
  802598:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  80259b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80259e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8025a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8025a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ab:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8025ae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025b1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8025b6:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8025b9:	e9 34 01 00 00       	jmp    8026f2 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8025be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c1:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8025c4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8025c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025ca:	ba 01 00 00 00       	mov    $0x1,%edx
  8025cf:	88 c1                	mov    %al,%cl
  8025d1:	d3 e2                	shl    %cl,%edx
  8025d3:	89 d0                	mov    %edx,%eax
  8025d5:	33 45 e0             	xor    -0x20(%ebp),%eax
  8025d8:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8025db:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025de:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025e1:	01 d0                	add    %edx,%eax
  8025e3:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8025e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025e9:	05 00 10 00 00       	add    $0x1000,%eax
  8025ee:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8025f1:	0f 86 07 01 00 00    	jbe    8026fe <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8025f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8025fa:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8025fd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802600:	8a 40 01             	mov    0x1(%eax),%al
  802603:	84 c0                	test   %al,%al
  802605:	0f 84 f4 00 00 00    	je     8026ff <free_block+0x196>
  80260b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80260e:	8a 00                	mov    (%eax),%al
  802610:	0f b6 c0             	movzbl %al,%eax
  802613:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802616:	0f 85 e3 00 00 00    	jne    8026ff <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  80261c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802620:	75 17                	jne    802639 <free_block+0xd0>
  802622:	83 ec 04             	sub    $0x4,%esp
  802625:	68 17 37 80 00       	push   $0x803717
  80262a:	68 9f 00 00 00       	push   $0x9f
  80262f:	68 ff 36 80 00       	push   $0x8036ff
  802634:	e8 be 04 00 00       	call   802af7 <_panic>
  802639:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80263c:	8b 40 02             	mov    0x2(%eax),%eax
  80263f:	85 c0                	test   %eax,%eax
  802641:	74 11                	je     802654 <free_block+0xeb>
  802643:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802646:	8b 40 02             	mov    0x2(%eax),%eax
  802649:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80264c:	8b 52 06             	mov    0x6(%edx),%edx
  80264f:	89 50 06             	mov    %edx,0x6(%eax)
  802652:	eb 14                	jmp    802668 <free_block+0xff>
  802654:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802657:	8b 40 06             	mov    0x6(%eax),%eax
  80265a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80265d:	c1 e2 04             	shl    $0x4,%edx
  802660:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802666:	89 02                	mov    %eax,(%edx)
  802668:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80266b:	8b 40 06             	mov    0x6(%eax),%eax
  80266e:	85 c0                	test   %eax,%eax
  802670:	74 11                	je     802683 <free_block+0x11a>
  802672:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802675:	8b 40 06             	mov    0x6(%eax),%eax
  802678:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80267b:	8b 52 02             	mov    0x2(%edx),%edx
  80267e:	89 50 02             	mov    %edx,0x2(%eax)
  802681:	eb 14                	jmp    802697 <free_block+0x12e>
  802683:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802686:	8b 40 02             	mov    0x2(%eax),%eax
  802689:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80268c:	c1 e2 04             	shl    $0x4,%edx
  80268f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802695:	89 02                	mov    %eax,(%edx)
  802697:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80269a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026a1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026a4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ae:	c1 e0 04             	shl    $0x4,%eax
  8026b1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026b6:	8b 00                	mov    (%eax),%eax
  8026b8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026be:	c1 e0 04             	shl    $0x4,%eax
  8026c1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026c6:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8026c8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026ce:	39 c2                	cmp    %eax,%edx
  8026d0:	73 06                	jae    8026d8 <free_block+0x16f>
				{
					block = buddy;
  8026d2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8026d8:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8026db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026de:	88 c2                	mov    %al,%dl
  8026e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e3:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8026e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8026ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026ef:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8026f2:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8026f6:	0f 8e c2 fe ff ff    	jle    8025be <free_block+0x55>
  8026fc:	eb 01                	jmp    8026ff <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8026fe:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8026ff:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802703:	0f 85 44 01 00 00    	jne    80284d <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802709:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80270c:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80270f:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802712:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802715:	80 f4 08             	xor    $0x8,%ah
  802718:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80271b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80271e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802721:	01 d0                	add    %edx,%eax
  802723:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802726:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802729:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  80272c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80272f:	8a 40 01             	mov    0x1(%eax),%al
  802732:	84 c0                	test   %al,%al
  802734:	0f 84 a9 00 00 00    	je     8027e3 <free_block+0x27a>
  80273a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80273d:	8a 00                	mov    (%eax),%al
  80273f:	3c 0b                	cmp    $0xb,%al
  802741:	0f 85 9c 00 00 00    	jne    8027e3 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802747:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80274b:	75 17                	jne    802764 <free_block+0x1fb>
  80274d:	83 ec 04             	sub    $0x4,%esp
  802750:	68 17 37 80 00       	push   $0x803717
  802755:	68 bb 00 00 00       	push   $0xbb
  80275a:	68 ff 36 80 00       	push   $0x8036ff
  80275f:	e8 93 03 00 00       	call   802af7 <_panic>
  802764:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802767:	8b 40 02             	mov    0x2(%eax),%eax
  80276a:	85 c0                	test   %eax,%eax
  80276c:	74 11                	je     80277f <free_block+0x216>
  80276e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802771:	8b 40 02             	mov    0x2(%eax),%eax
  802774:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802777:	8b 52 06             	mov    0x6(%edx),%edx
  80277a:	89 50 06             	mov    %edx,0x6(%eax)
  80277d:	eb 0b                	jmp    80278a <free_block+0x221>
  80277f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802782:	8b 40 06             	mov    0x6(%eax),%eax
  802785:	a3 14 41 80 00       	mov    %eax,0x804114
  80278a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80278d:	8b 40 06             	mov    0x6(%eax),%eax
  802790:	85 c0                	test   %eax,%eax
  802792:	74 11                	je     8027a5 <free_block+0x23c>
  802794:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802797:	8b 40 06             	mov    0x6(%eax),%eax
  80279a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80279d:	8b 52 02             	mov    0x2(%edx),%edx
  8027a0:	89 50 02             	mov    %edx,0x2(%eax)
  8027a3:	eb 0b                	jmp    8027b0 <free_block+0x247>
  8027a5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027a8:	8b 40 02             	mov    0x2(%eax),%eax
  8027ab:	a3 10 41 80 00       	mov    %eax,0x804110
  8027b0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027b3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027ba:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027bd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027c4:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8027c9:	48                   	dec    %eax
  8027ca:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8027cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027d2:	83 ec 0c             	sub    $0xc,%esp
  8027d5:	50                   	push   %eax
  8027d6:	e8 11 ee ff ff       	call   8015ec <delete_buddy_space>
  8027db:	83 c4 10             	add    $0x10,%esp
  8027de:	e9 08 01 00 00       	jmp    8028eb <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8027e3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8027e7:	75 17                	jne    802800 <free_block+0x297>
  8027e9:	83 ec 04             	sub    $0x4,%esp
  8027ec:	68 38 37 80 00       	push   $0x803738
  8027f1:	68 c0 00 00 00       	push   $0xc0
  8027f6:	68 ff 36 80 00       	push   $0x8036ff
  8027fb:	e8 f7 02 00 00       	call   802af7 <_panic>
  802800:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802806:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802809:	89 50 06             	mov    %edx,0x6(%eax)
  80280c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80280f:	8b 40 06             	mov    0x6(%eax),%eax
  802812:	85 c0                	test   %eax,%eax
  802814:	74 0d                	je     802823 <free_block+0x2ba>
  802816:	a1 14 41 80 00       	mov    0x804114,%eax
  80281b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80281e:	89 50 02             	mov    %edx,0x2(%eax)
  802821:	eb 08                	jmp    80282b <free_block+0x2c2>
  802823:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802826:	a3 10 41 80 00       	mov    %eax,0x804110
  80282b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282e:	a3 14 41 80 00       	mov    %eax,0x804114
  802833:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802836:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80283d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802842:	40                   	inc    %eax
  802843:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802848:	e9 9e 00 00 00       	jmp    8028eb <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  80284d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802851:	75 17                	jne    80286a <free_block+0x301>
  802853:	83 ec 04             	sub    $0x4,%esp
  802856:	68 38 37 80 00       	push   $0x803738
  80285b:	68 c5 00 00 00       	push   $0xc5
  802860:	68 ff 36 80 00       	push   $0x8036ff
  802865:	e8 8d 02 00 00       	call   802af7 <_panic>
  80286a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80286d:	c1 e0 04             	shl    $0x4,%eax
  802870:	05 64 40 80 00       	add    $0x804064,%eax
  802875:	8b 10                	mov    (%eax),%edx
  802877:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287a:	89 50 06             	mov    %edx,0x6(%eax)
  80287d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802880:	8b 40 06             	mov    0x6(%eax),%eax
  802883:	85 c0                	test   %eax,%eax
  802885:	74 15                	je     80289c <free_block+0x333>
  802887:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80288a:	c1 e0 04             	shl    $0x4,%eax
  80288d:	05 64 40 80 00       	add    $0x804064,%eax
  802892:	8b 00                	mov    (%eax),%eax
  802894:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802897:	89 50 02             	mov    %edx,0x2(%eax)
  80289a:	eb 11                	jmp    8028ad <free_block+0x344>
  80289c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80289f:	c1 e0 04             	shl    $0x4,%eax
  8028a2:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8028a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ab:	89 02                	mov    %eax,(%edx)
  8028ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b0:	c1 e0 04             	shl    $0x4,%eax
  8028b3:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8028b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028bc:	89 02                	mov    %eax,(%edx)
  8028be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028cb:	c1 e0 04             	shl    $0x4,%eax
  8028ce:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028d3:	8b 00                	mov    (%eax),%eax
  8028d5:	8d 50 01             	lea    0x1(%eax),%edx
  8028d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028db:	c1 e0 04             	shl    $0x4,%eax
  8028de:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028e3:	89 10                	mov    %edx,(%eax)
  8028e5:	eb 04                	jmp    8028eb <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8028e7:	90                   	nop
  8028e8:	eb 01                	jmp    8028eb <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8028ea:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8028eb:	c9                   	leave  
  8028ec:	c3                   	ret    

008028ed <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8028ed:	55                   	push   %ebp
  8028ee:	89 e5                	mov    %esp,%ebp
  8028f0:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8028f3:	83 ec 04             	sub    $0x4,%esp
  8028f6:	68 5c 37 80 00       	push   $0x80375c
  8028fb:	68 d6 00 00 00       	push   $0xd6
  802900:	68 ff 36 80 00       	push   $0x8036ff
  802905:	e8 ed 01 00 00       	call   802af7 <_panic>

0080290a <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  80290a:	55                   	push   %ebp
  80290b:	89 e5                	mov    %esp,%ebp
  80290d:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802910:	83 ec 04             	sub    $0x4,%esp
  802913:	68 80 37 80 00       	push   $0x803780
  802918:	6a 07                	push   $0x7
  80291a:	68 af 37 80 00       	push   $0x8037af
  80291f:	e8 d3 01 00 00       	call   802af7 <_panic>

00802924 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802924:	55                   	push   %ebp
  802925:	89 e5                	mov    %esp,%ebp
  802927:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  80292a:	83 ec 04             	sub    $0x4,%esp
  80292d:	68 c0 37 80 00       	push   $0x8037c0
  802932:	6a 0b                	push   $0xb
  802934:	68 af 37 80 00       	push   $0x8037af
  802939:	e8 b9 01 00 00       	call   802af7 <_panic>

0080293e <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  80293e:	55                   	push   %ebp
  80293f:	89 e5                	mov    %esp,%ebp
  802941:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802944:	83 ec 04             	sub    $0x4,%esp
  802947:	68 ec 37 80 00       	push   $0x8037ec
  80294c:	6a 10                	push   $0x10
  80294e:	68 af 37 80 00       	push   $0x8037af
  802953:	e8 9f 01 00 00       	call   802af7 <_panic>

00802958 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802958:	55                   	push   %ebp
  802959:	89 e5                	mov    %esp,%ebp
  80295b:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  80295e:	83 ec 04             	sub    $0x4,%esp
  802961:	68 1c 38 80 00       	push   $0x80381c
  802966:	6a 15                	push   $0x15
  802968:	68 af 37 80 00       	push   $0x8037af
  80296d:	e8 85 01 00 00       	call   802af7 <_panic>

00802972 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802972:	55                   	push   %ebp
  802973:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802975:	8b 45 08             	mov    0x8(%ebp),%eax
  802978:	8b 40 10             	mov    0x10(%eax),%eax
}
  80297b:	5d                   	pop    %ebp
  80297c:	c3                   	ret    

0080297d <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  80297d:	55                   	push   %ebp
  80297e:	89 e5                	mov    %esp,%ebp
  802980:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802983:	8b 55 08             	mov    0x8(%ebp),%edx
  802986:	89 d0                	mov    %edx,%eax
  802988:	c1 e0 02             	shl    $0x2,%eax
  80298b:	01 d0                	add    %edx,%eax
  80298d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802994:	01 d0                	add    %edx,%eax
  802996:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80299d:	01 d0                	add    %edx,%eax
  80299f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8029a6:	01 d0                	add    %edx,%eax
  8029a8:	c1 e0 04             	shl    $0x4,%eax
  8029ab:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  8029ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8029b5:	0f 31                	rdtsc  
  8029b7:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8029ba:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8029bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029c0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8029c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8029c6:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  8029c9:	eb 46                	jmp    802a11 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8029cb:	0f 31                	rdtsc  
  8029cd:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8029d0:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8029d3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8029d6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8029d9:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8029dc:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  8029df:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8029e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e5:	29 c2                	sub    %eax,%edx
  8029e7:	89 d0                	mov    %edx,%eax
  8029e9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  8029ec:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f2:	89 d1                	mov    %edx,%ecx
  8029f4:	29 c1                	sub    %eax,%ecx
  8029f6:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8029f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029fc:	39 c2                	cmp    %eax,%edx
  8029fe:	0f 97 c0             	seta   %al
  802a01:	0f b6 c0             	movzbl %al,%eax
  802a04:	29 c1                	sub    %eax,%ecx
  802a06:	89 c8                	mov    %ecx,%eax
  802a08:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  802a0b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a0e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802a11:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a14:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802a17:	72 b2                	jb     8029cb <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802a19:	90                   	nop
  802a1a:	c9                   	leave  
  802a1b:	c3                   	ret    

00802a1c <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  802a1c:	55                   	push   %ebp
  802a1d:	89 e5                	mov    %esp,%ebp
  802a1f:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802a22:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802a29:	eb 03                	jmp    802a2e <busy_wait+0x12>
  802a2b:	ff 45 fc             	incl   -0x4(%ebp)
  802a2e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a31:	3b 45 08             	cmp    0x8(%ebp),%eax
  802a34:	72 f5                	jb     802a2b <busy_wait+0xf>
	return i;
  802a36:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802a39:	c9                   	leave  
  802a3a:	c3                   	ret    

00802a3b <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802a3b:	55                   	push   %ebp
  802a3c:	89 e5                	mov    %esp,%ebp
  802a3e:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802a41:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a45:	74 1c                	je     802a63 <init_uspinlock+0x28>
  802a47:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802a4b:	74 16                	je     802a63 <init_uspinlock+0x28>
  802a4d:	68 4c 38 80 00       	push   $0x80384c
  802a52:	68 6b 38 80 00       	push   $0x80386b
  802a57:	6a 15                	push   $0x15
  802a59:	68 80 38 80 00       	push   $0x803880
  802a5e:	e8 94 00 00 00       	call   802af7 <_panic>
	strcpy(lk->name, name);
  802a63:	8b 45 08             	mov    0x8(%ebp),%eax
  802a66:	83 c0 04             	add    $0x4,%eax
  802a69:	83 ec 08             	sub    $0x8,%esp
  802a6c:	ff 75 0c             	pushl  0xc(%ebp)
  802a6f:	50                   	push   %eax
  802a70:	e8 b1 e2 ff ff       	call   800d26 <strcpy>
  802a75:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802a78:	b8 01 00 00 00       	mov    $0x1,%eax
  802a7d:	2b 45 10             	sub    0x10(%ebp),%eax
  802a80:	89 c2                	mov    %eax,%edx
  802a82:	8b 45 08             	mov    0x8(%ebp),%eax
  802a85:	89 10                	mov    %edx,(%eax)
}
  802a87:	90                   	nop
  802a88:	c9                   	leave  
  802a89:	c3                   	ret    

00802a8a <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802a8a:	55                   	push   %ebp
  802a8b:	89 e5                	mov    %esp,%ebp
  802a8d:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802a90:	90                   	nop
  802a91:	8b 45 08             	mov    0x8(%ebp),%eax
  802a94:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802a97:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802a9e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802aa1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aa4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802aa7:	f0 87 02             	lock xchg %eax,(%edx)
  802aaa:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802aad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ab0:	85 c0                	test   %eax,%eax
  802ab2:	75 dd                	jne    802a91 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802ab4:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802ab9:	90                   	nop
  802aba:	c9                   	leave  
  802abb:	c3                   	ret    

00802abc <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802abc:	55                   	push   %ebp
  802abd:	89 e5                	mov    %esp,%ebp
  802abf:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802ac2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac5:	8b 00                	mov    (%eax),%eax
  802ac7:	85 c0                	test   %eax,%eax
  802ac9:	75 18                	jne    802ae3 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802acb:	8b 45 08             	mov    0x8(%ebp),%eax
  802ace:	83 c0 04             	add    $0x4,%eax
  802ad1:	50                   	push   %eax
  802ad2:	68 90 38 80 00       	push   $0x803890
  802ad7:	6a 30                	push   $0x30
  802ad9:	68 80 38 80 00       	push   $0x803880
  802ade:	e8 14 00 00 00       	call   802af7 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802ae3:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  802aeb:	8b 55 08             	mov    0x8(%ebp),%edx
  802aee:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802af4:	90                   	nop
  802af5:	c9                   	leave  
  802af6:	c3                   	ret    

00802af7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802af7:	55                   	push   %ebp
  802af8:	89 e5                	mov    %esp,%ebp
  802afa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802afd:	8d 45 10             	lea    0x10(%ebp),%eax
  802b00:	83 c0 04             	add    $0x4,%eax
  802b03:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802b06:	a1 48 41 90 00       	mov    0x904148,%eax
  802b0b:	85 c0                	test   %eax,%eax
  802b0d:	74 16                	je     802b25 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802b0f:	a1 48 41 90 00       	mov    0x904148,%eax
  802b14:	83 ec 08             	sub    $0x8,%esp
  802b17:	50                   	push   %eax
  802b18:	68 b0 38 80 00       	push   $0x8038b0
  802b1d:	e8 dc da ff ff       	call   8005fe <cprintf>
  802b22:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802b25:	a1 04 40 80 00       	mov    0x804004,%eax
  802b2a:	83 ec 0c             	sub    $0xc,%esp
  802b2d:	ff 75 0c             	pushl  0xc(%ebp)
  802b30:	ff 75 08             	pushl  0x8(%ebp)
  802b33:	50                   	push   %eax
  802b34:	68 b8 38 80 00       	push   $0x8038b8
  802b39:	6a 74                	push   $0x74
  802b3b:	e8 eb da ff ff       	call   80062b <cprintf_colored>
  802b40:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802b43:	8b 45 10             	mov    0x10(%ebp),%eax
  802b46:	83 ec 08             	sub    $0x8,%esp
  802b49:	ff 75 f4             	pushl  -0xc(%ebp)
  802b4c:	50                   	push   %eax
  802b4d:	e8 3d da ff ff       	call   80058f <vcprintf>
  802b52:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802b55:	83 ec 08             	sub    $0x8,%esp
  802b58:	6a 00                	push   $0x0
  802b5a:	68 e0 38 80 00       	push   $0x8038e0
  802b5f:	e8 2b da ff ff       	call   80058f <vcprintf>
  802b64:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802b67:	e8 a4 d9 ff ff       	call   800510 <exit>

	// should not return here
	while (1) ;
  802b6c:	eb fe                	jmp    802b6c <_panic+0x75>

00802b6e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802b6e:	55                   	push   %ebp
  802b6f:	89 e5                	mov    %esp,%ebp
  802b71:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802b74:	a1 20 40 80 00       	mov    0x804020,%eax
  802b79:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802b7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b82:	39 c2                	cmp    %eax,%edx
  802b84:	74 14                	je     802b9a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802b86:	83 ec 04             	sub    $0x4,%esp
  802b89:	68 e4 38 80 00       	push   $0x8038e4
  802b8e:	6a 26                	push   $0x26
  802b90:	68 30 39 80 00       	push   $0x803930
  802b95:	e8 5d ff ff ff       	call   802af7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802b9a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802ba1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802ba8:	e9 c5 00 00 00       	jmp    802c72 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802bad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bb7:	8b 45 08             	mov    0x8(%ebp),%eax
  802bba:	01 d0                	add    %edx,%eax
  802bbc:	8b 00                	mov    (%eax),%eax
  802bbe:	85 c0                	test   %eax,%eax
  802bc0:	75 08                	jne    802bca <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802bc2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802bc5:	e9 a5 00 00 00       	jmp    802c6f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802bca:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bd1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802bd8:	eb 69                	jmp    802c43 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802bda:	a1 20 40 80 00       	mov    0x804020,%eax
  802bdf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802be5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802be8:	89 d0                	mov    %edx,%eax
  802bea:	01 c0                	add    %eax,%eax
  802bec:	01 d0                	add    %edx,%eax
  802bee:	c1 e0 03             	shl    $0x3,%eax
  802bf1:	01 c8                	add    %ecx,%eax
  802bf3:	8a 40 04             	mov    0x4(%eax),%al
  802bf6:	84 c0                	test   %al,%al
  802bf8:	75 46                	jne    802c40 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802bfa:	a1 20 40 80 00       	mov    0x804020,%eax
  802bff:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c05:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c08:	89 d0                	mov    %edx,%eax
  802c0a:	01 c0                	add    %eax,%eax
  802c0c:	01 d0                	add    %edx,%eax
  802c0e:	c1 e0 03             	shl    $0x3,%eax
  802c11:	01 c8                	add    %ecx,%eax
  802c13:	8b 00                	mov    (%eax),%eax
  802c15:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802c18:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c1b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c20:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802c22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c25:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2f:	01 c8                	add    %ecx,%eax
  802c31:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c33:	39 c2                	cmp    %eax,%edx
  802c35:	75 09                	jne    802c40 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802c37:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802c3e:	eb 15                	jmp    802c55 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c40:	ff 45 e8             	incl   -0x18(%ebp)
  802c43:	a1 20 40 80 00       	mov    0x804020,%eax
  802c48:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c4e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c51:	39 c2                	cmp    %eax,%edx
  802c53:	77 85                	ja     802bda <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802c55:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c59:	75 14                	jne    802c6f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802c5b:	83 ec 04             	sub    $0x4,%esp
  802c5e:	68 3c 39 80 00       	push   $0x80393c
  802c63:	6a 3a                	push   $0x3a
  802c65:	68 30 39 80 00       	push   $0x803930
  802c6a:	e8 88 fe ff ff       	call   802af7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802c6f:	ff 45 f0             	incl   -0x10(%ebp)
  802c72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c75:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802c78:	0f 8c 2f ff ff ff    	jl     802bad <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802c7e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c85:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802c8c:	eb 26                	jmp    802cb4 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802c8e:	a1 20 40 80 00       	mov    0x804020,%eax
  802c93:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c99:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802c9c:	89 d0                	mov    %edx,%eax
  802c9e:	01 c0                	add    %eax,%eax
  802ca0:	01 d0                	add    %edx,%eax
  802ca2:	c1 e0 03             	shl    $0x3,%eax
  802ca5:	01 c8                	add    %ecx,%eax
  802ca7:	8a 40 04             	mov    0x4(%eax),%al
  802caa:	3c 01                	cmp    $0x1,%al
  802cac:	75 03                	jne    802cb1 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802cae:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cb1:	ff 45 e0             	incl   -0x20(%ebp)
  802cb4:	a1 20 40 80 00       	mov    0x804020,%eax
  802cb9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802cbf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cc2:	39 c2                	cmp    %eax,%edx
  802cc4:	77 c8                	ja     802c8e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802cc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802ccc:	74 14                	je     802ce2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802cce:	83 ec 04             	sub    $0x4,%esp
  802cd1:	68 90 39 80 00       	push   $0x803990
  802cd6:	6a 44                	push   $0x44
  802cd8:	68 30 39 80 00       	push   $0x803930
  802cdd:	e8 15 fe ff ff       	call   802af7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802ce2:	90                   	nop
  802ce3:	c9                   	leave  
  802ce4:	c3                   	ret    
  802ce5:	66 90                	xchg   %ax,%ax
  802ce7:	90                   	nop

00802ce8 <__udivdi3>:
  802ce8:	55                   	push   %ebp
  802ce9:	57                   	push   %edi
  802cea:	56                   	push   %esi
  802ceb:	53                   	push   %ebx
  802cec:	83 ec 1c             	sub    $0x1c,%esp
  802cef:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802cf3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802cf7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802cfb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802cff:	89 ca                	mov    %ecx,%edx
  802d01:	89 f8                	mov    %edi,%eax
  802d03:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802d07:	85 f6                	test   %esi,%esi
  802d09:	75 2d                	jne    802d38 <__udivdi3+0x50>
  802d0b:	39 cf                	cmp    %ecx,%edi
  802d0d:	77 65                	ja     802d74 <__udivdi3+0x8c>
  802d0f:	89 fd                	mov    %edi,%ebp
  802d11:	85 ff                	test   %edi,%edi
  802d13:	75 0b                	jne    802d20 <__udivdi3+0x38>
  802d15:	b8 01 00 00 00       	mov    $0x1,%eax
  802d1a:	31 d2                	xor    %edx,%edx
  802d1c:	f7 f7                	div    %edi
  802d1e:	89 c5                	mov    %eax,%ebp
  802d20:	31 d2                	xor    %edx,%edx
  802d22:	89 c8                	mov    %ecx,%eax
  802d24:	f7 f5                	div    %ebp
  802d26:	89 c1                	mov    %eax,%ecx
  802d28:	89 d8                	mov    %ebx,%eax
  802d2a:	f7 f5                	div    %ebp
  802d2c:	89 cf                	mov    %ecx,%edi
  802d2e:	89 fa                	mov    %edi,%edx
  802d30:	83 c4 1c             	add    $0x1c,%esp
  802d33:	5b                   	pop    %ebx
  802d34:	5e                   	pop    %esi
  802d35:	5f                   	pop    %edi
  802d36:	5d                   	pop    %ebp
  802d37:	c3                   	ret    
  802d38:	39 ce                	cmp    %ecx,%esi
  802d3a:	77 28                	ja     802d64 <__udivdi3+0x7c>
  802d3c:	0f bd fe             	bsr    %esi,%edi
  802d3f:	83 f7 1f             	xor    $0x1f,%edi
  802d42:	75 40                	jne    802d84 <__udivdi3+0x9c>
  802d44:	39 ce                	cmp    %ecx,%esi
  802d46:	72 0a                	jb     802d52 <__udivdi3+0x6a>
  802d48:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802d4c:	0f 87 9e 00 00 00    	ja     802df0 <__udivdi3+0x108>
  802d52:	b8 01 00 00 00       	mov    $0x1,%eax
  802d57:	89 fa                	mov    %edi,%edx
  802d59:	83 c4 1c             	add    $0x1c,%esp
  802d5c:	5b                   	pop    %ebx
  802d5d:	5e                   	pop    %esi
  802d5e:	5f                   	pop    %edi
  802d5f:	5d                   	pop    %ebp
  802d60:	c3                   	ret    
  802d61:	8d 76 00             	lea    0x0(%esi),%esi
  802d64:	31 ff                	xor    %edi,%edi
  802d66:	31 c0                	xor    %eax,%eax
  802d68:	89 fa                	mov    %edi,%edx
  802d6a:	83 c4 1c             	add    $0x1c,%esp
  802d6d:	5b                   	pop    %ebx
  802d6e:	5e                   	pop    %esi
  802d6f:	5f                   	pop    %edi
  802d70:	5d                   	pop    %ebp
  802d71:	c3                   	ret    
  802d72:	66 90                	xchg   %ax,%ax
  802d74:	89 d8                	mov    %ebx,%eax
  802d76:	f7 f7                	div    %edi
  802d78:	31 ff                	xor    %edi,%edi
  802d7a:	89 fa                	mov    %edi,%edx
  802d7c:	83 c4 1c             	add    $0x1c,%esp
  802d7f:	5b                   	pop    %ebx
  802d80:	5e                   	pop    %esi
  802d81:	5f                   	pop    %edi
  802d82:	5d                   	pop    %ebp
  802d83:	c3                   	ret    
  802d84:	bd 20 00 00 00       	mov    $0x20,%ebp
  802d89:	89 eb                	mov    %ebp,%ebx
  802d8b:	29 fb                	sub    %edi,%ebx
  802d8d:	89 f9                	mov    %edi,%ecx
  802d8f:	d3 e6                	shl    %cl,%esi
  802d91:	89 c5                	mov    %eax,%ebp
  802d93:	88 d9                	mov    %bl,%cl
  802d95:	d3 ed                	shr    %cl,%ebp
  802d97:	89 e9                	mov    %ebp,%ecx
  802d99:	09 f1                	or     %esi,%ecx
  802d9b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802d9f:	89 f9                	mov    %edi,%ecx
  802da1:	d3 e0                	shl    %cl,%eax
  802da3:	89 c5                	mov    %eax,%ebp
  802da5:	89 d6                	mov    %edx,%esi
  802da7:	88 d9                	mov    %bl,%cl
  802da9:	d3 ee                	shr    %cl,%esi
  802dab:	89 f9                	mov    %edi,%ecx
  802dad:	d3 e2                	shl    %cl,%edx
  802daf:	8b 44 24 08          	mov    0x8(%esp),%eax
  802db3:	88 d9                	mov    %bl,%cl
  802db5:	d3 e8                	shr    %cl,%eax
  802db7:	09 c2                	or     %eax,%edx
  802db9:	89 d0                	mov    %edx,%eax
  802dbb:	89 f2                	mov    %esi,%edx
  802dbd:	f7 74 24 0c          	divl   0xc(%esp)
  802dc1:	89 d6                	mov    %edx,%esi
  802dc3:	89 c3                	mov    %eax,%ebx
  802dc5:	f7 e5                	mul    %ebp
  802dc7:	39 d6                	cmp    %edx,%esi
  802dc9:	72 19                	jb     802de4 <__udivdi3+0xfc>
  802dcb:	74 0b                	je     802dd8 <__udivdi3+0xf0>
  802dcd:	89 d8                	mov    %ebx,%eax
  802dcf:	31 ff                	xor    %edi,%edi
  802dd1:	e9 58 ff ff ff       	jmp    802d2e <__udivdi3+0x46>
  802dd6:	66 90                	xchg   %ax,%ax
  802dd8:	8b 54 24 08          	mov    0x8(%esp),%edx
  802ddc:	89 f9                	mov    %edi,%ecx
  802dde:	d3 e2                	shl    %cl,%edx
  802de0:	39 c2                	cmp    %eax,%edx
  802de2:	73 e9                	jae    802dcd <__udivdi3+0xe5>
  802de4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802de7:	31 ff                	xor    %edi,%edi
  802de9:	e9 40 ff ff ff       	jmp    802d2e <__udivdi3+0x46>
  802dee:	66 90                	xchg   %ax,%ax
  802df0:	31 c0                	xor    %eax,%eax
  802df2:	e9 37 ff ff ff       	jmp    802d2e <__udivdi3+0x46>
  802df7:	90                   	nop

00802df8 <__umoddi3>:
  802df8:	55                   	push   %ebp
  802df9:	57                   	push   %edi
  802dfa:	56                   	push   %esi
  802dfb:	53                   	push   %ebx
  802dfc:	83 ec 1c             	sub    $0x1c,%esp
  802dff:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802e03:	8b 74 24 34          	mov    0x34(%esp),%esi
  802e07:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e0b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802e0f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802e13:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802e17:	89 f3                	mov    %esi,%ebx
  802e19:	89 fa                	mov    %edi,%edx
  802e1b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e1f:	89 34 24             	mov    %esi,(%esp)
  802e22:	85 c0                	test   %eax,%eax
  802e24:	75 1a                	jne    802e40 <__umoddi3+0x48>
  802e26:	39 f7                	cmp    %esi,%edi
  802e28:	0f 86 a2 00 00 00    	jbe    802ed0 <__umoddi3+0xd8>
  802e2e:	89 c8                	mov    %ecx,%eax
  802e30:	89 f2                	mov    %esi,%edx
  802e32:	f7 f7                	div    %edi
  802e34:	89 d0                	mov    %edx,%eax
  802e36:	31 d2                	xor    %edx,%edx
  802e38:	83 c4 1c             	add    $0x1c,%esp
  802e3b:	5b                   	pop    %ebx
  802e3c:	5e                   	pop    %esi
  802e3d:	5f                   	pop    %edi
  802e3e:	5d                   	pop    %ebp
  802e3f:	c3                   	ret    
  802e40:	39 f0                	cmp    %esi,%eax
  802e42:	0f 87 ac 00 00 00    	ja     802ef4 <__umoddi3+0xfc>
  802e48:	0f bd e8             	bsr    %eax,%ebp
  802e4b:	83 f5 1f             	xor    $0x1f,%ebp
  802e4e:	0f 84 ac 00 00 00    	je     802f00 <__umoddi3+0x108>
  802e54:	bf 20 00 00 00       	mov    $0x20,%edi
  802e59:	29 ef                	sub    %ebp,%edi
  802e5b:	89 fe                	mov    %edi,%esi
  802e5d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802e61:	89 e9                	mov    %ebp,%ecx
  802e63:	d3 e0                	shl    %cl,%eax
  802e65:	89 d7                	mov    %edx,%edi
  802e67:	89 f1                	mov    %esi,%ecx
  802e69:	d3 ef                	shr    %cl,%edi
  802e6b:	09 c7                	or     %eax,%edi
  802e6d:	89 e9                	mov    %ebp,%ecx
  802e6f:	d3 e2                	shl    %cl,%edx
  802e71:	89 14 24             	mov    %edx,(%esp)
  802e74:	89 d8                	mov    %ebx,%eax
  802e76:	d3 e0                	shl    %cl,%eax
  802e78:	89 c2                	mov    %eax,%edx
  802e7a:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e7e:	d3 e0                	shl    %cl,%eax
  802e80:	89 44 24 04          	mov    %eax,0x4(%esp)
  802e84:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e88:	89 f1                	mov    %esi,%ecx
  802e8a:	d3 e8                	shr    %cl,%eax
  802e8c:	09 d0                	or     %edx,%eax
  802e8e:	d3 eb                	shr    %cl,%ebx
  802e90:	89 da                	mov    %ebx,%edx
  802e92:	f7 f7                	div    %edi
  802e94:	89 d3                	mov    %edx,%ebx
  802e96:	f7 24 24             	mull   (%esp)
  802e99:	89 c6                	mov    %eax,%esi
  802e9b:	89 d1                	mov    %edx,%ecx
  802e9d:	39 d3                	cmp    %edx,%ebx
  802e9f:	0f 82 87 00 00 00    	jb     802f2c <__umoddi3+0x134>
  802ea5:	0f 84 91 00 00 00    	je     802f3c <__umoddi3+0x144>
  802eab:	8b 54 24 04          	mov    0x4(%esp),%edx
  802eaf:	29 f2                	sub    %esi,%edx
  802eb1:	19 cb                	sbb    %ecx,%ebx
  802eb3:	89 d8                	mov    %ebx,%eax
  802eb5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802eb9:	d3 e0                	shl    %cl,%eax
  802ebb:	89 e9                	mov    %ebp,%ecx
  802ebd:	d3 ea                	shr    %cl,%edx
  802ebf:	09 d0                	or     %edx,%eax
  802ec1:	89 e9                	mov    %ebp,%ecx
  802ec3:	d3 eb                	shr    %cl,%ebx
  802ec5:	89 da                	mov    %ebx,%edx
  802ec7:	83 c4 1c             	add    $0x1c,%esp
  802eca:	5b                   	pop    %ebx
  802ecb:	5e                   	pop    %esi
  802ecc:	5f                   	pop    %edi
  802ecd:	5d                   	pop    %ebp
  802ece:	c3                   	ret    
  802ecf:	90                   	nop
  802ed0:	89 fd                	mov    %edi,%ebp
  802ed2:	85 ff                	test   %edi,%edi
  802ed4:	75 0b                	jne    802ee1 <__umoddi3+0xe9>
  802ed6:	b8 01 00 00 00       	mov    $0x1,%eax
  802edb:	31 d2                	xor    %edx,%edx
  802edd:	f7 f7                	div    %edi
  802edf:	89 c5                	mov    %eax,%ebp
  802ee1:	89 f0                	mov    %esi,%eax
  802ee3:	31 d2                	xor    %edx,%edx
  802ee5:	f7 f5                	div    %ebp
  802ee7:	89 c8                	mov    %ecx,%eax
  802ee9:	f7 f5                	div    %ebp
  802eeb:	89 d0                	mov    %edx,%eax
  802eed:	e9 44 ff ff ff       	jmp    802e36 <__umoddi3+0x3e>
  802ef2:	66 90                	xchg   %ax,%ax
  802ef4:	89 c8                	mov    %ecx,%eax
  802ef6:	89 f2                	mov    %esi,%edx
  802ef8:	83 c4 1c             	add    $0x1c,%esp
  802efb:	5b                   	pop    %ebx
  802efc:	5e                   	pop    %esi
  802efd:	5f                   	pop    %edi
  802efe:	5d                   	pop    %ebp
  802eff:	c3                   	ret    
  802f00:	3b 04 24             	cmp    (%esp),%eax
  802f03:	72 06                	jb     802f0b <__umoddi3+0x113>
  802f05:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802f09:	77 0f                	ja     802f1a <__umoddi3+0x122>
  802f0b:	89 f2                	mov    %esi,%edx
  802f0d:	29 f9                	sub    %edi,%ecx
  802f0f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802f13:	89 14 24             	mov    %edx,(%esp)
  802f16:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f1a:	8b 44 24 04          	mov    0x4(%esp),%eax
  802f1e:	8b 14 24             	mov    (%esp),%edx
  802f21:	83 c4 1c             	add    $0x1c,%esp
  802f24:	5b                   	pop    %ebx
  802f25:	5e                   	pop    %esi
  802f26:	5f                   	pop    %edi
  802f27:	5d                   	pop    %ebp
  802f28:	c3                   	ret    
  802f29:	8d 76 00             	lea    0x0(%esi),%esi
  802f2c:	2b 04 24             	sub    (%esp),%eax
  802f2f:	19 fa                	sbb    %edi,%edx
  802f31:	89 d1                	mov    %edx,%ecx
  802f33:	89 c6                	mov    %eax,%esi
  802f35:	e9 71 ff ff ff       	jmp    802eab <__umoddi3+0xb3>
  802f3a:	66 90                	xchg   %ax,%ax
  802f3c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802f40:	72 ea                	jb     802f2c <__umoddi3+0x134>
  802f42:	89 d9                	mov    %ebx,%ecx
  802f44:	e9 62 ff ff ff       	jmp    802eab <__umoddi3+0xb3>
