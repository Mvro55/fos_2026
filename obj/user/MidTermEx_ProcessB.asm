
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
  800048:	e8 be 18 00 00       	call   80190b <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 00 29 80 00       	push   $0x802900
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 72 15 00 00       	call   8015d2 <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 02 29 80 00       	push   $0x802902
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 5c 15 00 00       	call   8015d2 <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int * finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 0b 29 80 00       	push   $0x80290b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 46 15 00 00       	call   8015d2 <sget>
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
  8000a2:	68 19 29 80 00       	push   $0x802919
  8000a7:	ff 75 ec             	pushl  -0x14(%ebp)
  8000aa:	50                   	push   %eax
  8000ab:	e8 13 22 00 00       	call   8022c3 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 1b 29 80 00       	push   $0x80291b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 fc 21 00 00       	call   8022c3 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 24 29 80 00       	push   $0x802924
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 e5 21 00 00       	call   8022c3 <get_semaphore>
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
  8000f0:	68 19 29 80 00       	push   $0x802919
  8000f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000f8:	e8 d5 14 00 00       	call   8015d2 <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 24 29 80 00       	push   $0x802924
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 bf 14 00 00       	call   8015d2 <sget>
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
  800129:	e8 af 21 00 00       	call   8022dd <wait_semaphore>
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
  800143:	e8 e1 22 00 00       	call   802429 <acquire_uspinlock>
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
  80017f:	e8 98 21 00 00       	call   80231c <env_sleep>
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
  8001c4:	e8 53 21 00 00       	call   80231c <env_sleep>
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
  800208:	e8 0f 21 00 00       	call   80231c <env_sleep>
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
  800220:	e8 d2 20 00 00       	call   8022f7 <signal_semaphore>
  800225:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022e:	e8 aa 20 00 00       	call   8022dd <wait_semaphore>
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
  800249:	e8 a9 20 00 00       	call   8022f7 <signal_semaphore>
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
  800263:	e8 c1 21 00 00       	call   802429 <acquire_uspinlock>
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
  80027e:	e8 d8 21 00 00       	call   80245b <release_uspinlock>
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
  800288:	e8 ed 13 00 00       	call   80167a <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800290:	8b 00                	mov    (%eax),%eax
  800292:	8d 50 01             	lea    0x1(%eax),%edx
  800295:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800298:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029a:	e8 f5 13 00 00       	call   801694 <sys_unlock_cons>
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
  8002ae:	e8 3f 16 00 00       	call   8018f2 <sys_getenvindex>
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
  80031f:	bb b3 2a 80 00       	mov    $0x802ab3,%ebx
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
  800357:	e8 96 17 00 00       	call   801af2 <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 16 13 00 00       	call   80167a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 50 29 80 00       	push   $0x802950
  80036c:	e8 8d 02 00 00       	call   8005fe <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 90 17 00 00       	call   801b10 <sys_get_optimal_num_faults>
  800380:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800383:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800389:	bb 17 2b 80 00       	mov    $0x802b17,%ebx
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
  8003b6:	e8 37 17 00 00       	call   801af2 <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 78 29 80 00       	push   $0x802978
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
  8003ee:	68 9c 29 80 00       	push   $0x80299c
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
  80041f:	68 c8 29 80 00       	push   $0x8029c8
  800424:	e8 d5 01 00 00       	call   8005fe <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 25 2a 80 00       	push   $0x802a25
  800440:	e8 b9 01 00 00       	call   8005fe <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 3e 2a 80 00       	push   $0x802a3e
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
  800479:	68 5a 2a 80 00       	push   $0x802a5a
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
  800492:	68 69 2a 80 00       	push   $0x802a69
  800497:	e8 62 01 00 00       	call   8005fe <cprintf>
  80049c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80049f:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004aa:	83 ec 08             	sub    $0x8,%esp
  8004ad:	50                   	push   %eax
  8004ae:	68 70 2a 80 00       	push   $0x802a70
  8004b3:	e8 46 01 00 00       	call   8005fe <cprintf>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bb:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c0:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004c6:	83 ec 08             	sub    $0x8,%esp
  8004c9:	50                   	push   %eax
  8004ca:	68 90 2a 80 00       	push   $0x802a90
  8004cf:	e8 2a 01 00 00       	call   8005fe <cprintf>
  8004d4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d7:	83 ec 0c             	sub    $0xc,%esp
  8004da:	68 50 29 80 00       	push   $0x802950
  8004df:	e8 1a 01 00 00       	call   8005fe <cprintf>
  8004e4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e7:	e8 a8 11 00 00       	call   801694 <sys_unlock_cons>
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
  800505:	e8 b4 13 00 00       	call   8018be <sys_destroy_env>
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
  800516:	e8 09 14 00 00       	call   801924 <sys_exit_env>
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
  800569:	e8 c8 10 00 00       	call   801636 <sys_cputs>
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
  8005e7:	e8 4a 10 00 00       	call   801636 <sys_cputs>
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
  800676:	e8 ff 0f 00 00       	call   80167a <sys_lock_cons>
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
  800696:	e8 f9 0f 00 00       	call   801694 <sys_unlock_cons>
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
  8006e0:	e8 9f 1f 00 00       	call   802684 <__udivdi3>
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
  800730:	e8 5f 20 00 00       	call   802794 <__umoddi3>
  800735:	83 c4 10             	add    $0x10,%esp
  800738:	05 94 2d 80 00       	add    $0x802d94,%eax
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
  80088b:	8b 04 85 b8 2d 80 00 	mov    0x802db8(,%eax,4),%eax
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
  80096c:	8b 34 9d 00 2c 80 00 	mov    0x802c00(,%ebx,4),%esi
  800973:	85 f6                	test   %esi,%esi
  800975:	75 19                	jne    800990 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800977:	53                   	push   %ebx
  800978:	68 a5 2d 80 00       	push   $0x802da5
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
  800991:	68 ae 2d 80 00       	push   $0x802dae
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
  8009be:	be b1 2d 80 00       	mov    $0x802db1,%esi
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
  8014f2:	e8 87 06 00 00       	call   801b7e <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f7:	e8 31 05 00 00       	call   801a2d <sys_get_uheap_strategy>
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
  801525:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801528:	83 ec 04             	sub    $0x4,%esp
  80152b:	68 28 2f 80 00       	push   $0x802f28
  801530:	6a 25                	push   $0x25
  801532:	68 59 2f 80 00       	push   $0x802f59
  801537:	e8 5a 0f 00 00       	call   802496 <_panic>

0080153c <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80153c:	55                   	push   %ebp
  80153d:	89 e5                	mov    %esp,%ebp
  80153f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801542:	83 ec 04             	sub    $0x4,%esp
  801545:	68 68 2f 80 00       	push   $0x802f68
  80154a:	6a 2f                	push   $0x2f
  80154c:	68 59 2f 80 00       	push   $0x802f59
  801551:	e8 40 0f 00 00       	call   802496 <_panic>

00801556 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801556:	55                   	push   %ebp
  801557:	89 e5                	mov    %esp,%ebp
  801559:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80155c:	e8 82 ff ff ff       	call   8014e3 <uheap_init>
	if (size == 0) return NULL ;
  801561:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801565:	75 07                	jne    80156e <malloc+0x18>
  801567:	b8 00 00 00 00       	mov    $0x0,%eax
  80156c:	eb 14                	jmp    801582 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  80156e:	83 ec 04             	sub    $0x4,%esp
  801571:	68 9c 2f 80 00       	push   $0x802f9c
  801576:	6a 43                	push   $0x43
  801578:	68 59 2f 80 00       	push   $0x802f59
  80157d:	e8 14 0f 00 00       	call   802496 <_panic>
}
  801582:	c9                   	leave  
  801583:	c3                   	ret    

00801584 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801584:	55                   	push   %ebp
  801585:	89 e5                	mov    %esp,%ebp
  801587:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  80158a:	83 ec 04             	sub    $0x4,%esp
  80158d:	68 c4 2f 80 00       	push   $0x802fc4
  801592:	6a 4e                	push   $0x4e
  801594:	68 59 2f 80 00       	push   $0x802f59
  801599:	e8 f8 0e 00 00       	call   802496 <_panic>

0080159e <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80159e:	55                   	push   %ebp
  80159f:	89 e5                	mov    %esp,%ebp
  8015a1:	83 ec 18             	sub    $0x18,%esp
  8015a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a7:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8015aa:	e8 34 ff ff ff       	call   8014e3 <uheap_init>
	if (size == 0) return NULL ;
  8015af:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8015b3:	75 07                	jne    8015bc <smalloc+0x1e>
  8015b5:	b8 00 00 00 00       	mov    $0x0,%eax
  8015ba:	eb 14                	jmp    8015d0 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8015bc:	83 ec 04             	sub    $0x4,%esp
  8015bf:	68 e8 2f 80 00       	push   $0x802fe8
  8015c4:	6a 5f                	push   $0x5f
  8015c6:	68 59 2f 80 00       	push   $0x802f59
  8015cb:	e8 c6 0e 00 00       	call   802496 <_panic>
}
  8015d0:	c9                   	leave  
  8015d1:	c3                   	ret    

008015d2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8015d2:	55                   	push   %ebp
  8015d3:	89 e5                	mov    %esp,%ebp
  8015d5:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8015d8:	e8 06 ff ff ff       	call   8014e3 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8015dd:	83 ec 04             	sub    $0x4,%esp
  8015e0:	68 10 30 80 00       	push   $0x803010
  8015e5:	6a 6f                	push   $0x6f
  8015e7:	68 59 2f 80 00       	push   $0x802f59
  8015ec:	e8 a5 0e 00 00       	call   802496 <_panic>

008015f1 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8015f1:	55                   	push   %ebp
  8015f2:	89 e5                	mov    %esp,%ebp
  8015f4:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8015f7:	83 ec 04             	sub    $0x4,%esp
  8015fa:	68 34 30 80 00       	push   $0x803034
  8015ff:	6a 7e                	push   $0x7e
  801601:	68 59 2f 80 00       	push   $0x802f59
  801606:	e8 8b 0e 00 00       	call   802496 <_panic>

0080160b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
  80160e:	57                   	push   %edi
  80160f:	56                   	push   %esi
  801610:	53                   	push   %ebx
  801611:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801614:	8b 45 08             	mov    0x8(%ebp),%eax
  801617:	8b 55 0c             	mov    0xc(%ebp),%edx
  80161a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80161d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801620:	8b 7d 18             	mov    0x18(%ebp),%edi
  801623:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801626:	cd 30                	int    $0x30
  801628:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80162b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80162e:	83 c4 10             	add    $0x10,%esp
  801631:	5b                   	pop    %ebx
  801632:	5e                   	pop    %esi
  801633:	5f                   	pop    %edi
  801634:	5d                   	pop    %ebp
  801635:	c3                   	ret    

00801636 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801636:	55                   	push   %ebp
  801637:	89 e5                	mov    %esp,%ebp
  801639:	83 ec 04             	sub    $0x4,%esp
  80163c:	8b 45 10             	mov    0x10(%ebp),%eax
  80163f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801642:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801645:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801649:	8b 45 08             	mov    0x8(%ebp),%eax
  80164c:	6a 00                	push   $0x0
  80164e:	51                   	push   %ecx
  80164f:	52                   	push   %edx
  801650:	ff 75 0c             	pushl  0xc(%ebp)
  801653:	50                   	push   %eax
  801654:	6a 00                	push   $0x0
  801656:	e8 b0 ff ff ff       	call   80160b <syscall>
  80165b:	83 c4 18             	add    $0x18,%esp
}
  80165e:	90                   	nop
  80165f:	c9                   	leave  
  801660:	c3                   	ret    

00801661 <sys_cgetc>:

int
sys_cgetc(void)
{
  801661:	55                   	push   %ebp
  801662:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	6a 00                	push   $0x0
  80166a:	6a 00                	push   $0x0
  80166c:	6a 00                	push   $0x0
  80166e:	6a 02                	push   $0x2
  801670:	e8 96 ff ff ff       	call   80160b <syscall>
  801675:	83 c4 18             	add    $0x18,%esp
}
  801678:	c9                   	leave  
  801679:	c3                   	ret    

0080167a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80167a:	55                   	push   %ebp
  80167b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 00                	push   $0x0
  801683:	6a 00                	push   $0x0
  801685:	6a 00                	push   $0x0
  801687:	6a 03                	push   $0x3
  801689:	e8 7d ff ff ff       	call   80160b <syscall>
  80168e:	83 c4 18             	add    $0x18,%esp
}
  801691:	90                   	nop
  801692:	c9                   	leave  
  801693:	c3                   	ret    

00801694 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801694:	55                   	push   %ebp
  801695:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801697:	6a 00                	push   $0x0
  801699:	6a 00                	push   $0x0
  80169b:	6a 00                	push   $0x0
  80169d:	6a 00                	push   $0x0
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 04                	push   $0x4
  8016a3:	e8 63 ff ff ff       	call   80160b <syscall>
  8016a8:	83 c4 18             	add    $0x18,%esp
}
  8016ab:	90                   	nop
  8016ac:	c9                   	leave  
  8016ad:	c3                   	ret    

008016ae <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8016ae:	55                   	push   %ebp
  8016af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8016b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	6a 00                	push   $0x0
  8016bd:	52                   	push   %edx
  8016be:	50                   	push   %eax
  8016bf:	6a 08                	push   $0x8
  8016c1:	e8 45 ff ff ff       	call   80160b <syscall>
  8016c6:	83 c4 18             	add    $0x18,%esp
}
  8016c9:	c9                   	leave  
  8016ca:	c3                   	ret    

008016cb <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8016cb:	55                   	push   %ebp
  8016cc:	89 e5                	mov    %esp,%ebp
  8016ce:	56                   	push   %esi
  8016cf:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8016d0:	8b 75 18             	mov    0x18(%ebp),%esi
  8016d3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016d6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016df:	56                   	push   %esi
  8016e0:	53                   	push   %ebx
  8016e1:	51                   	push   %ecx
  8016e2:	52                   	push   %edx
  8016e3:	50                   	push   %eax
  8016e4:	6a 09                	push   $0x9
  8016e6:	e8 20 ff ff ff       	call   80160b <syscall>
  8016eb:	83 c4 18             	add    $0x18,%esp
}
  8016ee:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8016f1:	5b                   	pop    %ebx
  8016f2:	5e                   	pop    %esi
  8016f3:	5d                   	pop    %ebp
  8016f4:	c3                   	ret    

008016f5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8016f5:	55                   	push   %ebp
  8016f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8016f8:	6a 00                	push   $0x0
  8016fa:	6a 00                	push   $0x0
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	ff 75 08             	pushl  0x8(%ebp)
  801703:	6a 0a                	push   $0xa
  801705:	e8 01 ff ff ff       	call   80160b <syscall>
  80170a:	83 c4 18             	add    $0x18,%esp
}
  80170d:	c9                   	leave  
  80170e:	c3                   	ret    

0080170f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80170f:	55                   	push   %ebp
  801710:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801712:	6a 00                	push   $0x0
  801714:	6a 00                	push   $0x0
  801716:	6a 00                	push   $0x0
  801718:	ff 75 0c             	pushl  0xc(%ebp)
  80171b:	ff 75 08             	pushl  0x8(%ebp)
  80171e:	6a 0b                	push   $0xb
  801720:	e8 e6 fe ff ff       	call   80160b <syscall>
  801725:	83 c4 18             	add    $0x18,%esp
}
  801728:	c9                   	leave  
  801729:	c3                   	ret    

0080172a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80172a:	55                   	push   %ebp
  80172b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 0c                	push   $0xc
  801739:	e8 cd fe ff ff       	call   80160b <syscall>
  80173e:	83 c4 18             	add    $0x18,%esp
}
  801741:	c9                   	leave  
  801742:	c3                   	ret    

00801743 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801743:	55                   	push   %ebp
  801744:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801746:	6a 00                	push   $0x0
  801748:	6a 00                	push   $0x0
  80174a:	6a 00                	push   $0x0
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	6a 0d                	push   $0xd
  801752:	e8 b4 fe ff ff       	call   80160b <syscall>
  801757:	83 c4 18             	add    $0x18,%esp
}
  80175a:	c9                   	leave  
  80175b:	c3                   	ret    

0080175c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80175c:	55                   	push   %ebp
  80175d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80175f:	6a 00                	push   $0x0
  801761:	6a 00                	push   $0x0
  801763:	6a 00                	push   $0x0
  801765:	6a 00                	push   $0x0
  801767:	6a 00                	push   $0x0
  801769:	6a 0e                	push   $0xe
  80176b:	e8 9b fe ff ff       	call   80160b <syscall>
  801770:	83 c4 18             	add    $0x18,%esp
}
  801773:	c9                   	leave  
  801774:	c3                   	ret    

00801775 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801775:	55                   	push   %ebp
  801776:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801778:	6a 00                	push   $0x0
  80177a:	6a 00                	push   $0x0
  80177c:	6a 00                	push   $0x0
  80177e:	6a 00                	push   $0x0
  801780:	6a 00                	push   $0x0
  801782:	6a 0f                	push   $0xf
  801784:	e8 82 fe ff ff       	call   80160b <syscall>
  801789:	83 c4 18             	add    $0x18,%esp
}
  80178c:	c9                   	leave  
  80178d:	c3                   	ret    

0080178e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80178e:	55                   	push   %ebp
  80178f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801791:	6a 00                	push   $0x0
  801793:	6a 00                	push   $0x0
  801795:	6a 00                	push   $0x0
  801797:	6a 00                	push   $0x0
  801799:	ff 75 08             	pushl  0x8(%ebp)
  80179c:	6a 10                	push   $0x10
  80179e:	e8 68 fe ff ff       	call   80160b <syscall>
  8017a3:	83 c4 18             	add    $0x18,%esp
}
  8017a6:	c9                   	leave  
  8017a7:	c3                   	ret    

008017a8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8017a8:	55                   	push   %ebp
  8017a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 00                	push   $0x0
  8017af:	6a 00                	push   $0x0
  8017b1:	6a 00                	push   $0x0
  8017b3:	6a 00                	push   $0x0
  8017b5:	6a 11                	push   $0x11
  8017b7:	e8 4f fe ff ff       	call   80160b <syscall>
  8017bc:	83 c4 18             	add    $0x18,%esp
}
  8017bf:	90                   	nop
  8017c0:	c9                   	leave  
  8017c1:	c3                   	ret    

008017c2 <sys_cputc>:

void
sys_cputc(const char c)
{
  8017c2:	55                   	push   %ebp
  8017c3:	89 e5                	mov    %esp,%ebp
  8017c5:	83 ec 04             	sub    $0x4,%esp
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8017ce:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8017d2:	6a 00                	push   $0x0
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	50                   	push   %eax
  8017db:	6a 01                	push   $0x1
  8017dd:	e8 29 fe ff ff       	call   80160b <syscall>
  8017e2:	83 c4 18             	add    $0x18,%esp
}
  8017e5:	90                   	nop
  8017e6:	c9                   	leave  
  8017e7:	c3                   	ret    

008017e8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8017e8:	55                   	push   %ebp
  8017e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8017eb:	6a 00                	push   $0x0
  8017ed:	6a 00                	push   $0x0
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 14                	push   $0x14
  8017f7:	e8 0f fe ff ff       	call   80160b <syscall>
  8017fc:	83 c4 18             	add    $0x18,%esp
}
  8017ff:	90                   	nop
  801800:	c9                   	leave  
  801801:	c3                   	ret    

00801802 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801802:	55                   	push   %ebp
  801803:	89 e5                	mov    %esp,%ebp
  801805:	83 ec 04             	sub    $0x4,%esp
  801808:	8b 45 10             	mov    0x10(%ebp),%eax
  80180b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80180e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801811:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801815:	8b 45 08             	mov    0x8(%ebp),%eax
  801818:	6a 00                	push   $0x0
  80181a:	51                   	push   %ecx
  80181b:	52                   	push   %edx
  80181c:	ff 75 0c             	pushl  0xc(%ebp)
  80181f:	50                   	push   %eax
  801820:	6a 15                	push   $0x15
  801822:	e8 e4 fd ff ff       	call   80160b <syscall>
  801827:	83 c4 18             	add    $0x18,%esp
}
  80182a:	c9                   	leave  
  80182b:	c3                   	ret    

0080182c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80182c:	55                   	push   %ebp
  80182d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80182f:	8b 55 10             	mov    0x10(%ebp),%edx
  801832:	8b 45 0c             	mov    0xc(%ebp),%eax
  801835:	6a 00                	push   $0x0
  801837:	6a 00                	push   $0x0
  801839:	52                   	push   %edx
  80183a:	50                   	push   %eax
  80183b:	ff 75 08             	pushl  0x8(%ebp)
  80183e:	6a 16                	push   $0x16
  801840:	e8 c6 fd ff ff       	call   80160b <syscall>
  801845:	83 c4 18             	add    $0x18,%esp
}
  801848:	c9                   	leave  
  801849:	c3                   	ret    

0080184a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80184a:	55                   	push   %ebp
  80184b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80184d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801850:	8b 45 08             	mov    0x8(%ebp),%eax
  801853:	6a 00                	push   $0x0
  801855:	6a 00                	push   $0x0
  801857:	6a 00                	push   $0x0
  801859:	52                   	push   %edx
  80185a:	50                   	push   %eax
  80185b:	6a 17                	push   $0x17
  80185d:	e8 a9 fd ff ff       	call   80160b <syscall>
  801862:	83 c4 18             	add    $0x18,%esp
}
  801865:	c9                   	leave  
  801866:	c3                   	ret    

00801867 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801867:	55                   	push   %ebp
  801868:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80186a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80186d:	8b 45 08             	mov    0x8(%ebp),%eax
  801870:	6a 00                	push   $0x0
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	52                   	push   %edx
  801877:	50                   	push   %eax
  801878:	6a 18                	push   $0x18
  80187a:	e8 8c fd ff ff       	call   80160b <syscall>
  80187f:	83 c4 18             	add    $0x18,%esp
}
  801882:	c9                   	leave  
  801883:	c3                   	ret    

00801884 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801884:	55                   	push   %ebp
  801885:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801887:	8b 45 08             	mov    0x8(%ebp),%eax
  80188a:	6a 00                	push   $0x0
  80188c:	ff 75 14             	pushl  0x14(%ebp)
  80188f:	ff 75 10             	pushl  0x10(%ebp)
  801892:	ff 75 0c             	pushl  0xc(%ebp)
  801895:	50                   	push   %eax
  801896:	6a 19                	push   $0x19
  801898:	e8 6e fd ff ff       	call   80160b <syscall>
  80189d:	83 c4 18             	add    $0x18,%esp
}
  8018a0:	c9                   	leave  
  8018a1:	c3                   	ret    

008018a2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8018a2:	55                   	push   %ebp
  8018a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8018a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 00                	push   $0x0
  8018ac:	6a 00                	push   $0x0
  8018ae:	6a 00                	push   $0x0
  8018b0:	50                   	push   %eax
  8018b1:	6a 1a                	push   $0x1a
  8018b3:	e8 53 fd ff ff       	call   80160b <syscall>
  8018b8:	83 c4 18             	add    $0x18,%esp
}
  8018bb:	90                   	nop
  8018bc:	c9                   	leave  
  8018bd:	c3                   	ret    

008018be <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8018be:	55                   	push   %ebp
  8018bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8018c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c4:	6a 00                	push   $0x0
  8018c6:	6a 00                	push   $0x0
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	50                   	push   %eax
  8018cd:	6a 1b                	push   $0x1b
  8018cf:	e8 37 fd ff ff       	call   80160b <syscall>
  8018d4:	83 c4 18             	add    $0x18,%esp
}
  8018d7:	c9                   	leave  
  8018d8:	c3                   	ret    

008018d9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8018d9:	55                   	push   %ebp
  8018da:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8018dc:	6a 00                	push   $0x0
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 00                	push   $0x0
  8018e6:	6a 05                	push   $0x5
  8018e8:	e8 1e fd ff ff       	call   80160b <syscall>
  8018ed:	83 c4 18             	add    $0x18,%esp
}
  8018f0:	c9                   	leave  
  8018f1:	c3                   	ret    

008018f2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8018f2:	55                   	push   %ebp
  8018f3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8018f5:	6a 00                	push   $0x0
  8018f7:	6a 00                	push   $0x0
  8018f9:	6a 00                	push   $0x0
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	6a 06                	push   $0x6
  801901:	e8 05 fd ff ff       	call   80160b <syscall>
  801906:	83 c4 18             	add    $0x18,%esp
}
  801909:	c9                   	leave  
  80190a:	c3                   	ret    

0080190b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80190b:	55                   	push   %ebp
  80190c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80190e:	6a 00                	push   $0x0
  801910:	6a 00                	push   $0x0
  801912:	6a 00                	push   $0x0
  801914:	6a 00                	push   $0x0
  801916:	6a 00                	push   $0x0
  801918:	6a 07                	push   $0x7
  80191a:	e8 ec fc ff ff       	call   80160b <syscall>
  80191f:	83 c4 18             	add    $0x18,%esp
}
  801922:	c9                   	leave  
  801923:	c3                   	ret    

00801924 <sys_exit_env>:


void sys_exit_env(void)
{
  801924:	55                   	push   %ebp
  801925:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801927:	6a 00                	push   $0x0
  801929:	6a 00                	push   $0x0
  80192b:	6a 00                	push   $0x0
  80192d:	6a 00                	push   $0x0
  80192f:	6a 00                	push   $0x0
  801931:	6a 1c                	push   $0x1c
  801933:	e8 d3 fc ff ff       	call   80160b <syscall>
  801938:	83 c4 18             	add    $0x18,%esp
}
  80193b:	90                   	nop
  80193c:	c9                   	leave  
  80193d:	c3                   	ret    

0080193e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80193e:	55                   	push   %ebp
  80193f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801941:	6a 00                	push   $0x0
  801943:	6a 00                	push   $0x0
  801945:	ff 75 10             	pushl  0x10(%ebp)
  801948:	ff 75 0c             	pushl  0xc(%ebp)
  80194b:	ff 75 08             	pushl  0x8(%ebp)
  80194e:	6a 13                	push   $0x13
  801950:	e8 b6 fc ff ff       	call   80160b <syscall>
  801955:	83 c4 18             	add    $0x18,%esp
	return ;
  801958:	90                   	nop
}
  801959:	c9                   	leave  
  80195a:	c3                   	ret    

0080195b <sys_rcr2>:
uint32 sys_rcr2()
{
  80195b:	55                   	push   %ebp
  80195c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	6a 00                	push   $0x0
  801964:	6a 00                	push   $0x0
  801966:	6a 00                	push   $0x0
  801968:	6a 1e                	push   $0x1e
  80196a:	e8 9c fc ff ff       	call   80160b <syscall>
  80196f:	83 c4 18             	add    $0x18,%esp
}
  801972:	c9                   	leave  
  801973:	c3                   	ret    

00801974 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801974:	55                   	push   %ebp
  801975:	89 e5                	mov    %esp,%ebp
  801977:	83 ec 04             	sub    $0x4,%esp
  80197a:	8b 45 08             	mov    0x8(%ebp),%eax
  80197d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801980:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801984:	6a 00                	push   $0x0
  801986:	6a 00                	push   $0x0
  801988:	6a 00                	push   $0x0
  80198a:	6a 00                	push   $0x0
  80198c:	50                   	push   %eax
  80198d:	6a 1f                	push   $0x1f
  80198f:	e8 77 fc ff ff       	call   80160b <syscall>
  801994:	83 c4 18             	add    $0x18,%esp
	return ;
  801997:	90                   	nop
}
  801998:	c9                   	leave  
  801999:	c3                   	ret    

0080199a <rsttst>:
void rsttst()
{
  80199a:	55                   	push   %ebp
  80199b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80199d:	6a 00                	push   $0x0
  80199f:	6a 00                	push   $0x0
  8019a1:	6a 00                	push   $0x0
  8019a3:	6a 00                	push   $0x0
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 21                	push   $0x21
  8019a9:	e8 5d fc ff ff       	call   80160b <syscall>
  8019ae:	83 c4 18             	add    $0x18,%esp
	return ;
  8019b1:	90                   	nop
}
  8019b2:	c9                   	leave  
  8019b3:	c3                   	ret    

008019b4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8019b4:	55                   	push   %ebp
  8019b5:	89 e5                	mov    %esp,%ebp
  8019b7:	83 ec 04             	sub    $0x4,%esp
  8019ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8019bd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8019c0:	8b 55 18             	mov    0x18(%ebp),%edx
  8019c3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019c7:	52                   	push   %edx
  8019c8:	50                   	push   %eax
  8019c9:	ff 75 10             	pushl  0x10(%ebp)
  8019cc:	ff 75 0c             	pushl  0xc(%ebp)
  8019cf:	ff 75 08             	pushl  0x8(%ebp)
  8019d2:	6a 20                	push   $0x20
  8019d4:	e8 32 fc ff ff       	call   80160b <syscall>
  8019d9:	83 c4 18             	add    $0x18,%esp
	return ;
  8019dc:	90                   	nop
}
  8019dd:	c9                   	leave  
  8019de:	c3                   	ret    

008019df <chktst>:
void chktst(uint32 n)
{
  8019df:	55                   	push   %ebp
  8019e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 00                	push   $0x0
  8019e6:	6a 00                	push   $0x0
  8019e8:	6a 00                	push   $0x0
  8019ea:	ff 75 08             	pushl  0x8(%ebp)
  8019ed:	6a 22                	push   $0x22
  8019ef:	e8 17 fc ff ff       	call   80160b <syscall>
  8019f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8019f7:	90                   	nop
}
  8019f8:	c9                   	leave  
  8019f9:	c3                   	ret    

008019fa <inctst>:

void inctst()
{
  8019fa:	55                   	push   %ebp
  8019fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8019fd:	6a 00                	push   $0x0
  8019ff:	6a 00                	push   $0x0
  801a01:	6a 00                	push   $0x0
  801a03:	6a 00                	push   $0x0
  801a05:	6a 00                	push   $0x0
  801a07:	6a 23                	push   $0x23
  801a09:	e8 fd fb ff ff       	call   80160b <syscall>
  801a0e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a11:	90                   	nop
}
  801a12:	c9                   	leave  
  801a13:	c3                   	ret    

00801a14 <gettst>:
uint32 gettst()
{
  801a14:	55                   	push   %ebp
  801a15:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a17:	6a 00                	push   $0x0
  801a19:	6a 00                	push   $0x0
  801a1b:	6a 00                	push   $0x0
  801a1d:	6a 00                	push   $0x0
  801a1f:	6a 00                	push   $0x0
  801a21:	6a 24                	push   $0x24
  801a23:	e8 e3 fb ff ff       	call   80160b <syscall>
  801a28:	83 c4 18             	add    $0x18,%esp
}
  801a2b:	c9                   	leave  
  801a2c:	c3                   	ret    

00801a2d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801a2d:	55                   	push   %ebp
  801a2e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a30:	6a 00                	push   $0x0
  801a32:	6a 00                	push   $0x0
  801a34:	6a 00                	push   $0x0
  801a36:	6a 00                	push   $0x0
  801a38:	6a 00                	push   $0x0
  801a3a:	6a 25                	push   $0x25
  801a3c:	e8 ca fb ff ff       	call   80160b <syscall>
  801a41:	83 c4 18             	add    $0x18,%esp
  801a44:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801a49:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801a4e:	c9                   	leave  
  801a4f:	c3                   	ret    

00801a50 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801a50:	55                   	push   %ebp
  801a51:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801a53:	8b 45 08             	mov    0x8(%ebp),%eax
  801a56:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801a5b:	6a 00                	push   $0x0
  801a5d:	6a 00                	push   $0x0
  801a5f:	6a 00                	push   $0x0
  801a61:	6a 00                	push   $0x0
  801a63:	ff 75 08             	pushl  0x8(%ebp)
  801a66:	6a 26                	push   $0x26
  801a68:	e8 9e fb ff ff       	call   80160b <syscall>
  801a6d:	83 c4 18             	add    $0x18,%esp
	return ;
  801a70:	90                   	nop
}
  801a71:	c9                   	leave  
  801a72:	c3                   	ret    

00801a73 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801a73:	55                   	push   %ebp
  801a74:	89 e5                	mov    %esp,%ebp
  801a76:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801a77:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a7a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a80:	8b 45 08             	mov    0x8(%ebp),%eax
  801a83:	6a 00                	push   $0x0
  801a85:	53                   	push   %ebx
  801a86:	51                   	push   %ecx
  801a87:	52                   	push   %edx
  801a88:	50                   	push   %eax
  801a89:	6a 27                	push   $0x27
  801a8b:	e8 7b fb ff ff       	call   80160b <syscall>
  801a90:	83 c4 18             	add    $0x18,%esp
}
  801a93:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801a96:	c9                   	leave  
  801a97:	c3                   	ret    

00801a98 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801a98:	55                   	push   %ebp
  801a99:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801a9b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa1:	6a 00                	push   $0x0
  801aa3:	6a 00                	push   $0x0
  801aa5:	6a 00                	push   $0x0
  801aa7:	52                   	push   %edx
  801aa8:	50                   	push   %eax
  801aa9:	6a 28                	push   $0x28
  801aab:	e8 5b fb ff ff       	call   80160b <syscall>
  801ab0:	83 c4 18             	add    $0x18,%esp
}
  801ab3:	c9                   	leave  
  801ab4:	c3                   	ret    

00801ab5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ab5:	55                   	push   %ebp
  801ab6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ab8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801abb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801abe:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac1:	6a 00                	push   $0x0
  801ac3:	51                   	push   %ecx
  801ac4:	ff 75 10             	pushl  0x10(%ebp)
  801ac7:	52                   	push   %edx
  801ac8:	50                   	push   %eax
  801ac9:	6a 29                	push   $0x29
  801acb:	e8 3b fb ff ff       	call   80160b <syscall>
  801ad0:	83 c4 18             	add    $0x18,%esp
}
  801ad3:	c9                   	leave  
  801ad4:	c3                   	ret    

00801ad5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ad5:	55                   	push   %ebp
  801ad6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ad8:	6a 00                	push   $0x0
  801ada:	6a 00                	push   $0x0
  801adc:	ff 75 10             	pushl  0x10(%ebp)
  801adf:	ff 75 0c             	pushl  0xc(%ebp)
  801ae2:	ff 75 08             	pushl  0x8(%ebp)
  801ae5:	6a 12                	push   $0x12
  801ae7:	e8 1f fb ff ff       	call   80160b <syscall>
  801aec:	83 c4 18             	add    $0x18,%esp
	return ;
  801aef:	90                   	nop
}
  801af0:	c9                   	leave  
  801af1:	c3                   	ret    

00801af2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801af2:	55                   	push   %ebp
  801af3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801af5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801af8:	8b 45 08             	mov    0x8(%ebp),%eax
  801afb:	6a 00                	push   $0x0
  801afd:	6a 00                	push   $0x0
  801aff:	6a 00                	push   $0x0
  801b01:	52                   	push   %edx
  801b02:	50                   	push   %eax
  801b03:	6a 2a                	push   $0x2a
  801b05:	e8 01 fb ff ff       	call   80160b <syscall>
  801b0a:	83 c4 18             	add    $0x18,%esp
	return;
  801b0d:	90                   	nop
}
  801b0e:	c9                   	leave  
  801b0f:	c3                   	ret    

00801b10 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b10:	55                   	push   %ebp
  801b11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b13:	6a 00                	push   $0x0
  801b15:	6a 00                	push   $0x0
  801b17:	6a 00                	push   $0x0
  801b19:	6a 00                	push   $0x0
  801b1b:	6a 00                	push   $0x0
  801b1d:	6a 2b                	push   $0x2b
  801b1f:	e8 e7 fa ff ff       	call   80160b <syscall>
  801b24:	83 c4 18             	add    $0x18,%esp
}
  801b27:	c9                   	leave  
  801b28:	c3                   	ret    

00801b29 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801b29:	55                   	push   %ebp
  801b2a:	89 e5                	mov    %esp,%ebp
  801b2c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801b2f:	83 ec 04             	sub    $0x4,%esp
  801b32:	68 58 30 80 00       	push   $0x803058
  801b37:	68 0a 01 00 00       	push   $0x10a
  801b3c:	68 68 30 80 00       	push   $0x803068
  801b41:	e8 50 09 00 00       	call   802496 <_panic>

00801b46 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801b46:	55                   	push   %ebp
  801b47:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801b49:	6a 00                	push   $0x0
  801b4b:	6a 00                	push   $0x0
  801b4d:	6a 00                	push   $0x0
  801b4f:	ff 75 0c             	pushl  0xc(%ebp)
  801b52:	ff 75 08             	pushl  0x8(%ebp)
  801b55:	6a 33                	push   $0x33
  801b57:	e8 af fa ff ff       	call   80160b <syscall>
  801b5c:	83 c4 18             	add    $0x18,%esp
	return;
  801b5f:	90                   	nop
}
  801b60:	c9                   	leave  
  801b61:	c3                   	ret    

00801b62 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801b62:	55                   	push   %ebp
  801b63:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801b65:	6a 00                	push   $0x0
  801b67:	6a 00                	push   $0x0
  801b69:	6a 00                	push   $0x0
  801b6b:	ff 75 0c             	pushl  0xc(%ebp)
  801b6e:	ff 75 08             	pushl  0x8(%ebp)
  801b71:	6a 34                	push   $0x34
  801b73:	e8 93 fa ff ff       	call   80160b <syscall>
  801b78:	83 c4 18             	add    $0x18,%esp
	return ;
  801b7b:	90                   	nop
}
  801b7c:	c9                   	leave  
  801b7d:	c3                   	ret    

00801b7e <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801b7e:	55                   	push   %ebp
  801b7f:	89 e5                	mov    %esp,%ebp
  801b81:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801b84:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801b8b:	eb 36                	jmp    801bc3 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801b8d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b90:	c1 e0 04             	shl    $0x4,%eax
  801b93:	05 60 40 80 00       	add    $0x804060,%eax
  801b98:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801b9e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ba1:	c1 e0 04             	shl    $0x4,%eax
  801ba4:	05 64 40 80 00       	add    $0x804064,%eax
  801ba9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801baf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bb2:	c1 e0 04             	shl    $0x4,%eax
  801bb5:	05 6c 40 80 00       	add    $0x80406c,%eax
  801bba:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801bc0:	ff 45 fc             	incl   -0x4(%ebp)
  801bc3:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801bc7:	7e c4                	jle    801b8d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801bc9:	90                   	nop
  801bca:	c9                   	leave  
  801bcb:	c3                   	ret    

00801bcc <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801bcc:	55                   	push   %ebp
  801bcd:	89 e5                	mov    %esp,%ebp
  801bcf:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801bd2:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801bd9:	eb 24                	jmp    801bff <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801bdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bde:	c1 e0 04             	shl    $0x4,%eax
  801be1:	05 6c 40 80 00       	add    $0x80406c,%eax
  801be6:	8b 00                	mov    (%eax),%eax
  801be8:	83 ec 04             	sub    $0x4,%esp
  801beb:	50                   	push   %eax
  801bec:	ff 75 f4             	pushl  -0xc(%ebp)
  801bef:	68 78 30 80 00       	push   $0x803078
  801bf4:	e8 05 ea ff ff       	call   8005fe <cprintf>
  801bf9:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801bfc:	ff 45 f4             	incl   -0xc(%ebp)
  801bff:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801c03:	7e d6                	jle    801bdb <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801c05:	90                   	nop
  801c06:	c9                   	leave  
  801c07:	c3                   	ret    

00801c08 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801c08:	55                   	push   %ebp
  801c09:	89 e5                	mov    %esp,%ebp
  801c0b:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801c0e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c12:	75 07                	jne    801c1b <get_block_size+0x13>
			return 0;
  801c14:	b8 00 00 00 00       	mov    $0x0,%eax
  801c19:	eb 1c                	jmp    801c37 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801c1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1e:	83 e8 0a             	sub    $0xa,%eax
  801c21:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801c24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c27:	8a 00                	mov    (%eax),%al
  801c29:	0f b6 c0             	movzbl %al,%eax
  801c2c:	ba 01 00 00 00       	mov    $0x1,%edx
  801c31:	88 c1                	mov    %al,%cl
  801c33:	d3 e2                	shl    %cl,%edx
  801c35:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801c37:	c9                   	leave  
  801c38:	c3                   	ret    

00801c39 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801c39:	55                   	push   %ebp
  801c3a:	89 e5                	mov    %esp,%ebp
  801c3c:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801c3f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c43:	75 0a                	jne    801c4f <alloc_block+0x16>
			return NULL;
  801c45:	b8 00 00 00 00       	mov    $0x0,%eax
  801c4a:	e9 b7 02 00 00       	jmp    801f06 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801c4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c52:	83 c0 0a             	add    $0xa,%eax
  801c55:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801c58:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801c5f:	eb 03                	jmp    801c64 <alloc_block+0x2b>
		{
			target_level++;
  801c61:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801c64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c67:	ba 01 00 00 00       	mov    $0x1,%edx
  801c6c:	88 c1                	mov    %al,%cl
  801c6e:	d3 e2                	shl    %cl,%edx
  801c70:	89 d0                	mov    %edx,%eax
  801c72:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801c75:	72 ea                	jb     801c61 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801c77:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801c7b:	7e 0a                	jle    801c87 <alloc_block+0x4e>
			return NULL;
  801c7d:	b8 00 00 00 00       	mov    $0x0,%eax
  801c82:	e9 7f 02 00 00       	jmp    801f06 <alloc_block+0x2cd>

		int current_level = target_level;
  801c87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c8a:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801c8d:	eb 03                	jmp    801c92 <alloc_block+0x59>
		{
			current_level++;
  801c8f:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801c92:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801c96:	7f 11                	jg     801ca9 <alloc_block+0x70>
  801c98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c9b:	c1 e0 04             	shl    $0x4,%eax
  801c9e:	05 60 40 80 00       	add    $0x804060,%eax
  801ca3:	8b 00                	mov    (%eax),%eax
  801ca5:	85 c0                	test   %eax,%eax
  801ca7:	74 e6                	je     801c8f <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801ca9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801cad:	0f 8e 94 00 00 00    	jle    801d47 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801cb3:	e8 6a f8 ff ff       	call   801522 <create_buddy_space>
  801cb8:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801cbb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cbf:	75 0a                	jne    801ccb <alloc_block+0x92>
				return NULL;
  801cc1:	b8 00 00 00 00       	mov    $0x0,%eax
  801cc6:	e9 3b 02 00 00       	jmp    801f06 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801ccb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801cd1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cd4:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801cd7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cda:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801cde:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801ce2:	75 14                	jne    801cf8 <alloc_block+0xbf>
  801ce4:	83 ec 04             	sub    $0x4,%esp
  801ce7:	68 88 30 80 00       	push   $0x803088
  801cec:	6a 5b                	push   $0x5b
  801cee:	68 ab 30 80 00       	push   $0x8030ab
  801cf3:	e8 9e 07 00 00       	call   802496 <_panic>
  801cf8:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801cfe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d01:	89 50 02             	mov    %edx,0x2(%eax)
  801d04:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d07:	8b 40 02             	mov    0x2(%eax),%eax
  801d0a:	85 c0                	test   %eax,%eax
  801d0c:	74 0d                	je     801d1b <alloc_block+0xe2>
  801d0e:	a1 10 41 80 00       	mov    0x804110,%eax
  801d13:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d16:	89 50 06             	mov    %edx,0x6(%eax)
  801d19:	eb 08                	jmp    801d23 <alloc_block+0xea>
  801d1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d1e:	a3 14 41 80 00       	mov    %eax,0x804114
  801d23:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d26:	a3 10 41 80 00       	mov    %eax,0x804110
  801d2b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d2e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801d35:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801d3a:	40                   	inc    %eax
  801d3b:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  801d40:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801d47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d4a:	c1 e0 04             	shl    $0x4,%eax
  801d4d:	05 60 40 80 00       	add    $0x804060,%eax
  801d52:	8b 00                	mov    (%eax),%eax
  801d54:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801d57:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801d5b:	75 14                	jne    801d71 <alloc_block+0x138>
  801d5d:	83 ec 04             	sub    $0x4,%esp
  801d60:	68 c3 30 80 00       	push   $0x8030c3
  801d65:	6a 60                	push   $0x60
  801d67:	68 ab 30 80 00       	push   $0x8030ab
  801d6c:	e8 25 07 00 00       	call   802496 <_panic>
  801d71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d74:	8b 40 02             	mov    0x2(%eax),%eax
  801d77:	85 c0                	test   %eax,%eax
  801d79:	74 11                	je     801d8c <alloc_block+0x153>
  801d7b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d7e:	8b 40 02             	mov    0x2(%eax),%eax
  801d81:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d84:	8b 52 06             	mov    0x6(%edx),%edx
  801d87:	89 50 06             	mov    %edx,0x6(%eax)
  801d8a:	eb 14                	jmp    801da0 <alloc_block+0x167>
  801d8c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d8f:	8b 40 06             	mov    0x6(%eax),%eax
  801d92:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801d95:	c1 e2 04             	shl    $0x4,%edx
  801d98:	81 c2 64 40 80 00    	add    $0x804064,%edx
  801d9e:	89 02                	mov    %eax,(%edx)
  801da0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801da3:	8b 40 06             	mov    0x6(%eax),%eax
  801da6:	85 c0                	test   %eax,%eax
  801da8:	74 11                	je     801dbb <alloc_block+0x182>
  801daa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dad:	8b 40 06             	mov    0x6(%eax),%eax
  801db0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801db3:	8b 52 02             	mov    0x2(%edx),%edx
  801db6:	89 50 02             	mov    %edx,0x2(%eax)
  801db9:	eb 14                	jmp    801dcf <alloc_block+0x196>
  801dbb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dbe:	8b 40 02             	mov    0x2(%eax),%eax
  801dc1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801dc4:	c1 e2 04             	shl    $0x4,%edx
  801dc7:	81 c2 60 40 80 00    	add    $0x804060,%edx
  801dcd:	89 02                	mov    %eax,(%edx)
  801dcf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dd2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801dd9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ddc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801de3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de6:	c1 e0 04             	shl    $0x4,%eax
  801de9:	05 6c 40 80 00       	add    $0x80406c,%eax
  801dee:	8b 00                	mov    (%eax),%eax
  801df0:	8d 50 ff             	lea    -0x1(%eax),%edx
  801df3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df6:	c1 e0 04             	shl    $0x4,%eax
  801df9:	05 6c 40 80 00       	add    $0x80406c,%eax
  801dfe:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  801e00:	e9 de 00 00 00       	jmp    801ee3 <alloc_block+0x2aa>
		{
			current_level--;
  801e05:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  801e08:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e0b:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  801e0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e11:	ba 01 00 00 00       	mov    $0x1,%edx
  801e16:	88 c1                	mov    %al,%cl
  801e18:	d3 e2                	shl    %cl,%edx
  801e1a:	89 d0                	mov    %edx,%eax
  801e1c:	89 c2                	mov    %eax,%edx
  801e1e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e21:	01 d0                	add    %edx,%eax
  801e23:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801e26:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e29:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  801e2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e2f:	88 c2                	mov    %al,%dl
  801e31:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e34:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  801e36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e39:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  801e3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e40:	88 c2                	mov    %al,%dl
  801e42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e45:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  801e47:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e4a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  801e4e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801e52:	75 14                	jne    801e68 <alloc_block+0x22f>
  801e54:	83 ec 04             	sub    $0x4,%esp
  801e57:	68 88 30 80 00       	push   $0x803088
  801e5c:	6a 70                	push   $0x70
  801e5e:	68 ab 30 80 00       	push   $0x8030ab
  801e63:	e8 2e 06 00 00       	call   802496 <_panic>
  801e68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e6b:	c1 e0 04             	shl    $0x4,%eax
  801e6e:	05 60 40 80 00       	add    $0x804060,%eax
  801e73:	8b 10                	mov    (%eax),%edx
  801e75:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e78:	89 50 02             	mov    %edx,0x2(%eax)
  801e7b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e7e:	8b 40 02             	mov    0x2(%eax),%eax
  801e81:	85 c0                	test   %eax,%eax
  801e83:	74 15                	je     801e9a <alloc_block+0x261>
  801e85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e88:	c1 e0 04             	shl    $0x4,%eax
  801e8b:	05 60 40 80 00       	add    $0x804060,%eax
  801e90:	8b 00                	mov    (%eax),%eax
  801e92:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801e95:	89 50 06             	mov    %edx,0x6(%eax)
  801e98:	eb 11                	jmp    801eab <alloc_block+0x272>
  801e9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e9d:	c1 e0 04             	shl    $0x4,%eax
  801ea0:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  801ea6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ea9:	89 02                	mov    %eax,(%edx)
  801eab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eae:	c1 e0 04             	shl    $0x4,%eax
  801eb1:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  801eb7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801eba:	89 02                	mov    %eax,(%edx)
  801ebc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ebf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801ec6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec9:	c1 e0 04             	shl    $0x4,%eax
  801ecc:	05 6c 40 80 00       	add    $0x80406c,%eax
  801ed1:	8b 00                	mov    (%eax),%eax
  801ed3:	8d 50 01             	lea    0x1(%eax),%edx
  801ed6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed9:	c1 e0 04             	shl    $0x4,%eax
  801edc:	05 6c 40 80 00       	add    $0x80406c,%eax
  801ee1:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  801ee3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801ee9:	0f 8f 16 ff ff ff    	jg     801e05 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  801eef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef2:	88 c2                	mov    %al,%dl
  801ef4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef7:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  801ef9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801efc:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  801f00:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f03:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  801f06:	c9                   	leave  
  801f07:	c3                   	ret    

00801f08 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  801f08:	55                   	push   %ebp
  801f09:	89 e5                	mov    %esp,%ebp
  801f0b:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801f0e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801f12:	0f 84 6e 03 00 00    	je     802286 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801f18:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1b:	83 e8 0a             	sub    $0xa,%eax
  801f1e:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  801f21:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f24:	8a 40 01             	mov    0x1(%eax),%al
  801f27:	84 c0                	test   %al,%al
  801f29:	0f 85 5a 03 00 00    	jne    802289 <free_block+0x381>
			return;

		int current_level = block->level;
  801f2f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f32:	8a 00                	mov    (%eax),%al
  801f34:	0f b6 c0             	movzbl %al,%eax
  801f37:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  801f3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f3d:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  801f41:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f44:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  801f47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f4a:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801f4d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f50:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f55:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  801f58:	e9 34 01 00 00       	jmp    802091 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  801f5d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f60:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  801f63:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  801f66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f69:	ba 01 00 00 00       	mov    $0x1,%edx
  801f6e:	88 c1                	mov    %al,%cl
  801f70:	d3 e2                	shl    %cl,%edx
  801f72:	89 d0                	mov    %edx,%eax
  801f74:	33 45 e0             	xor    -0x20(%ebp),%eax
  801f77:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  801f7a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f7d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f80:	01 d0                	add    %edx,%eax
  801f82:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  801f85:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f88:	05 00 10 00 00       	add    $0x1000,%eax
  801f8d:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801f90:	0f 86 07 01 00 00    	jbe    80209d <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801f96:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f99:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  801f9c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f9f:	8a 40 01             	mov    0x1(%eax),%al
  801fa2:	84 c0                	test   %al,%al
  801fa4:	0f 84 f4 00 00 00    	je     80209e <free_block+0x196>
  801faa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fad:	8a 00                	mov    (%eax),%al
  801faf:	0f b6 c0             	movzbl %al,%eax
  801fb2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801fb5:	0f 85 e3 00 00 00    	jne    80209e <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  801fbb:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801fbf:	75 17                	jne    801fd8 <free_block+0xd0>
  801fc1:	83 ec 04             	sub    $0x4,%esp
  801fc4:	68 c3 30 80 00       	push   $0x8030c3
  801fc9:	68 9f 00 00 00       	push   $0x9f
  801fce:	68 ab 30 80 00       	push   $0x8030ab
  801fd3:	e8 be 04 00 00       	call   802496 <_panic>
  801fd8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fdb:	8b 40 02             	mov    0x2(%eax),%eax
  801fde:	85 c0                	test   %eax,%eax
  801fe0:	74 11                	je     801ff3 <free_block+0xeb>
  801fe2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fe5:	8b 40 02             	mov    0x2(%eax),%eax
  801fe8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801feb:	8b 52 06             	mov    0x6(%edx),%edx
  801fee:	89 50 06             	mov    %edx,0x6(%eax)
  801ff1:	eb 14                	jmp    802007 <free_block+0xff>
  801ff3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ff6:	8b 40 06             	mov    0x6(%eax),%eax
  801ff9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801ffc:	c1 e2 04             	shl    $0x4,%edx
  801fff:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802005:	89 02                	mov    %eax,(%edx)
  802007:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80200a:	8b 40 06             	mov    0x6(%eax),%eax
  80200d:	85 c0                	test   %eax,%eax
  80200f:	74 11                	je     802022 <free_block+0x11a>
  802011:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802014:	8b 40 06             	mov    0x6(%eax),%eax
  802017:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80201a:	8b 52 02             	mov    0x2(%edx),%edx
  80201d:	89 50 02             	mov    %edx,0x2(%eax)
  802020:	eb 14                	jmp    802036 <free_block+0x12e>
  802022:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802025:	8b 40 02             	mov    0x2(%eax),%eax
  802028:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80202b:	c1 e2 04             	shl    $0x4,%edx
  80202e:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802034:	89 02                	mov    %eax,(%edx)
  802036:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802039:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802040:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802043:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80204a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80204d:	c1 e0 04             	shl    $0x4,%eax
  802050:	05 6c 40 80 00       	add    $0x80406c,%eax
  802055:	8b 00                	mov    (%eax),%eax
  802057:	8d 50 ff             	lea    -0x1(%eax),%edx
  80205a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80205d:	c1 e0 04             	shl    $0x4,%eax
  802060:	05 6c 40 80 00       	add    $0x80406c,%eax
  802065:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802067:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80206a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80206d:	39 c2                	cmp    %eax,%edx
  80206f:	73 06                	jae    802077 <free_block+0x16f>
				{
					block = buddy;
  802071:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802074:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802077:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  80207a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80207d:	88 c2                	mov    %al,%dl
  80207f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802082:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802084:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802087:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  80208b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80208e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802091:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802095:	0f 8e c2 fe ff ff    	jle    801f5d <free_block+0x55>
  80209b:	eb 01                	jmp    80209e <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80209d:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  80209e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8020a2:	0f 85 44 01 00 00    	jne    8021ec <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8020a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020ab:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8020ae:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8020b1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8020b4:	80 f4 08             	xor    $0x8,%ah
  8020b7:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8020ba:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8020bd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8020c0:	01 d0                	add    %edx,%eax
  8020c2:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8020c5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8020c8:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8020cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8020ce:	8a 40 01             	mov    0x1(%eax),%al
  8020d1:	84 c0                	test   %al,%al
  8020d3:	0f 84 a9 00 00 00    	je     802182 <free_block+0x27a>
  8020d9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8020dc:	8a 00                	mov    (%eax),%al
  8020de:	3c 0b                	cmp    $0xb,%al
  8020e0:	0f 85 9c 00 00 00    	jne    802182 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8020e6:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8020ea:	75 17                	jne    802103 <free_block+0x1fb>
  8020ec:	83 ec 04             	sub    $0x4,%esp
  8020ef:	68 c3 30 80 00       	push   $0x8030c3
  8020f4:	68 bb 00 00 00       	push   $0xbb
  8020f9:	68 ab 30 80 00       	push   $0x8030ab
  8020fe:	e8 93 03 00 00       	call   802496 <_panic>
  802103:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802106:	8b 40 02             	mov    0x2(%eax),%eax
  802109:	85 c0                	test   %eax,%eax
  80210b:	74 11                	je     80211e <free_block+0x216>
  80210d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802110:	8b 40 02             	mov    0x2(%eax),%eax
  802113:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802116:	8b 52 06             	mov    0x6(%edx),%edx
  802119:	89 50 06             	mov    %edx,0x6(%eax)
  80211c:	eb 0b                	jmp    802129 <free_block+0x221>
  80211e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802121:	8b 40 06             	mov    0x6(%eax),%eax
  802124:	a3 14 41 80 00       	mov    %eax,0x804114
  802129:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80212c:	8b 40 06             	mov    0x6(%eax),%eax
  80212f:	85 c0                	test   %eax,%eax
  802131:	74 11                	je     802144 <free_block+0x23c>
  802133:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802136:	8b 40 06             	mov    0x6(%eax),%eax
  802139:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80213c:	8b 52 02             	mov    0x2(%edx),%edx
  80213f:	89 50 02             	mov    %edx,0x2(%eax)
  802142:	eb 0b                	jmp    80214f <free_block+0x247>
  802144:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802147:	8b 40 02             	mov    0x2(%eax),%eax
  80214a:	a3 10 41 80 00       	mov    %eax,0x804110
  80214f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802152:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802159:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80215c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802163:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802168:	48                   	dec    %eax
  802169:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  80216e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802171:	83 ec 0c             	sub    $0xc,%esp
  802174:	50                   	push   %eax
  802175:	e8 c2 f3 ff ff       	call   80153c <delete_buddy_space>
  80217a:	83 c4 10             	add    $0x10,%esp
  80217d:	e9 08 01 00 00       	jmp    80228a <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802182:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802186:	75 17                	jne    80219f <free_block+0x297>
  802188:	83 ec 04             	sub    $0x4,%esp
  80218b:	68 e4 30 80 00       	push   $0x8030e4
  802190:	68 c0 00 00 00       	push   $0xc0
  802195:	68 ab 30 80 00       	push   $0x8030ab
  80219a:	e8 f7 02 00 00       	call   802496 <_panic>
  80219f:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8021a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a8:	89 50 06             	mov    %edx,0x6(%eax)
  8021ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ae:	8b 40 06             	mov    0x6(%eax),%eax
  8021b1:	85 c0                	test   %eax,%eax
  8021b3:	74 0d                	je     8021c2 <free_block+0x2ba>
  8021b5:	a1 14 41 80 00       	mov    0x804114,%eax
  8021ba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021bd:	89 50 02             	mov    %edx,0x2(%eax)
  8021c0:	eb 08                	jmp    8021ca <free_block+0x2c2>
  8021c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021c5:	a3 10 41 80 00       	mov    %eax,0x804110
  8021ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021cd:	a3 14 41 80 00       	mov    %eax,0x804114
  8021d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021d5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8021dc:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8021e1:	40                   	inc    %eax
  8021e2:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8021e7:	e9 9e 00 00 00       	jmp    80228a <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8021ec:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8021f0:	75 17                	jne    802209 <free_block+0x301>
  8021f2:	83 ec 04             	sub    $0x4,%esp
  8021f5:	68 e4 30 80 00       	push   $0x8030e4
  8021fa:	68 c5 00 00 00       	push   $0xc5
  8021ff:	68 ab 30 80 00       	push   $0x8030ab
  802204:	e8 8d 02 00 00       	call   802496 <_panic>
  802209:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80220c:	c1 e0 04             	shl    $0x4,%eax
  80220f:	05 64 40 80 00       	add    $0x804064,%eax
  802214:	8b 10                	mov    (%eax),%edx
  802216:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802219:	89 50 06             	mov    %edx,0x6(%eax)
  80221c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80221f:	8b 40 06             	mov    0x6(%eax),%eax
  802222:	85 c0                	test   %eax,%eax
  802224:	74 15                	je     80223b <free_block+0x333>
  802226:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802229:	c1 e0 04             	shl    $0x4,%eax
  80222c:	05 64 40 80 00       	add    $0x804064,%eax
  802231:	8b 00                	mov    (%eax),%eax
  802233:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802236:	89 50 02             	mov    %edx,0x2(%eax)
  802239:	eb 11                	jmp    80224c <free_block+0x344>
  80223b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80223e:	c1 e0 04             	shl    $0x4,%eax
  802241:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802247:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80224a:	89 02                	mov    %eax,(%edx)
  80224c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80224f:	c1 e0 04             	shl    $0x4,%eax
  802252:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802258:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80225b:	89 02                	mov    %eax,(%edx)
  80225d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802260:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802267:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80226a:	c1 e0 04             	shl    $0x4,%eax
  80226d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802272:	8b 00                	mov    (%eax),%eax
  802274:	8d 50 01             	lea    0x1(%eax),%edx
  802277:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80227a:	c1 e0 04             	shl    $0x4,%eax
  80227d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802282:	89 10                	mov    %edx,(%eax)
  802284:	eb 04                	jmp    80228a <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802286:	90                   	nop
  802287:	eb 01                	jmp    80228a <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802289:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  80228a:	c9                   	leave  
  80228b:	c3                   	ret    

0080228c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80228c:	55                   	push   %ebp
  80228d:	89 e5                	mov    %esp,%ebp
  80228f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802292:	83 ec 04             	sub    $0x4,%esp
  802295:	68 08 31 80 00       	push   $0x803108
  80229a:	68 d6 00 00 00       	push   $0xd6
  80229f:	68 ab 30 80 00       	push   $0x8030ab
  8022a4:	e8 ed 01 00 00       	call   802496 <_panic>

008022a9 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  8022a9:	55                   	push   %ebp
  8022aa:	89 e5                	mov    %esp,%ebp
  8022ac:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  8022af:	83 ec 04             	sub    $0x4,%esp
  8022b2:	68 2c 31 80 00       	push   $0x80312c
  8022b7:	6a 07                	push   $0x7
  8022b9:	68 5b 31 80 00       	push   $0x80315b
  8022be:	e8 d3 01 00 00       	call   802496 <_panic>

008022c3 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  8022c3:	55                   	push   %ebp
  8022c4:	89 e5                	mov    %esp,%ebp
  8022c6:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  8022c9:	83 ec 04             	sub    $0x4,%esp
  8022cc:	68 6c 31 80 00       	push   $0x80316c
  8022d1:	6a 0b                	push   $0xb
  8022d3:	68 5b 31 80 00       	push   $0x80315b
  8022d8:	e8 b9 01 00 00       	call   802496 <_panic>

008022dd <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  8022dd:	55                   	push   %ebp
  8022de:	89 e5                	mov    %esp,%ebp
  8022e0:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  8022e3:	83 ec 04             	sub    $0x4,%esp
  8022e6:	68 98 31 80 00       	push   $0x803198
  8022eb:	6a 10                	push   $0x10
  8022ed:	68 5b 31 80 00       	push   $0x80315b
  8022f2:	e8 9f 01 00 00       	call   802496 <_panic>

008022f7 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  8022f7:	55                   	push   %ebp
  8022f8:	89 e5                	mov    %esp,%ebp
  8022fa:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  8022fd:	83 ec 04             	sub    $0x4,%esp
  802300:	68 c8 31 80 00       	push   $0x8031c8
  802305:	6a 15                	push   $0x15
  802307:	68 5b 31 80 00       	push   $0x80315b
  80230c:	e8 85 01 00 00       	call   802496 <_panic>

00802311 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802311:	55                   	push   %ebp
  802312:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802314:	8b 45 08             	mov    0x8(%ebp),%eax
  802317:	8b 40 10             	mov    0x10(%eax),%eax
}
  80231a:	5d                   	pop    %ebp
  80231b:	c3                   	ret    

0080231c <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  80231c:	55                   	push   %ebp
  80231d:	89 e5                	mov    %esp,%ebp
  80231f:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802322:	8b 55 08             	mov    0x8(%ebp),%edx
  802325:	89 d0                	mov    %edx,%eax
  802327:	c1 e0 02             	shl    $0x2,%eax
  80232a:	01 d0                	add    %edx,%eax
  80232c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802333:	01 d0                	add    %edx,%eax
  802335:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80233c:	01 d0                	add    %edx,%eax
  80233e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802345:	01 d0                	add    %edx,%eax
  802347:	c1 e0 04             	shl    $0x4,%eax
  80234a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  80234d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802354:	0f 31                	rdtsc  
  802356:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802359:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  80235c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80235f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802362:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802365:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802368:	eb 46                	jmp    8023b0 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80236a:	0f 31                	rdtsc  
  80236c:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80236f:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802372:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802375:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802378:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80237b:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  80237e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802381:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802384:	29 c2                	sub    %eax,%edx
  802386:	89 d0                	mov    %edx,%eax
  802388:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  80238b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80238e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802391:	89 d1                	mov    %edx,%ecx
  802393:	29 c1                	sub    %eax,%ecx
  802395:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802398:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80239b:	39 c2                	cmp    %eax,%edx
  80239d:	0f 97 c0             	seta   %al
  8023a0:	0f b6 c0             	movzbl %al,%eax
  8023a3:	29 c1                	sub    %eax,%ecx
  8023a5:	89 c8                	mov    %ecx,%eax
  8023a7:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  8023aa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023ad:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  8023b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023b3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8023b6:	72 b2                	jb     80236a <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  8023b8:	90                   	nop
  8023b9:	c9                   	leave  
  8023ba:	c3                   	ret    

008023bb <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  8023bb:	55                   	push   %ebp
  8023bc:	89 e5                	mov    %esp,%ebp
  8023be:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  8023c1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  8023c8:	eb 03                	jmp    8023cd <busy_wait+0x12>
  8023ca:	ff 45 fc             	incl   -0x4(%ebp)
  8023cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023d0:	3b 45 08             	cmp    0x8(%ebp),%eax
  8023d3:	72 f5                	jb     8023ca <busy_wait+0xf>
	return i;
  8023d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8023d8:	c9                   	leave  
  8023d9:	c3                   	ret    

008023da <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  8023da:	55                   	push   %ebp
  8023db:	89 e5                	mov    %esp,%ebp
  8023dd:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  8023e0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8023e4:	74 1c                	je     802402 <init_uspinlock+0x28>
  8023e6:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  8023ea:	74 16                	je     802402 <init_uspinlock+0x28>
  8023ec:	68 f8 31 80 00       	push   $0x8031f8
  8023f1:	68 17 32 80 00       	push   $0x803217
  8023f6:	6a 15                	push   $0x15
  8023f8:	68 2c 32 80 00       	push   $0x80322c
  8023fd:	e8 94 00 00 00       	call   802496 <_panic>
	strcpy(lk->name, name);
  802402:	8b 45 08             	mov    0x8(%ebp),%eax
  802405:	83 c0 04             	add    $0x4,%eax
  802408:	83 ec 08             	sub    $0x8,%esp
  80240b:	ff 75 0c             	pushl  0xc(%ebp)
  80240e:	50                   	push   %eax
  80240f:	e8 12 e9 ff ff       	call   800d26 <strcpy>
  802414:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802417:	b8 01 00 00 00       	mov    $0x1,%eax
  80241c:	2b 45 10             	sub    0x10(%ebp),%eax
  80241f:	89 c2                	mov    %eax,%edx
  802421:	8b 45 08             	mov    0x8(%ebp),%eax
  802424:	89 10                	mov    %edx,(%eax)
}
  802426:	90                   	nop
  802427:	c9                   	leave  
  802428:	c3                   	ret    

00802429 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802429:	55                   	push   %ebp
  80242a:	89 e5                	mov    %esp,%ebp
  80242c:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  80242f:	90                   	nop
  802430:	8b 45 08             	mov    0x8(%ebp),%eax
  802433:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802436:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  80243d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802440:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802443:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802446:	f0 87 02             	lock xchg %eax,(%edx)
  802449:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  80244c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80244f:	85 c0                	test   %eax,%eax
  802451:	75 dd                	jne    802430 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802453:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802458:	90                   	nop
  802459:	c9                   	leave  
  80245a:	c3                   	ret    

0080245b <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  80245b:	55                   	push   %ebp
  80245c:	89 e5                	mov    %esp,%ebp
  80245e:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802461:	8b 45 08             	mov    0x8(%ebp),%eax
  802464:	8b 00                	mov    (%eax),%eax
  802466:	85 c0                	test   %eax,%eax
  802468:	75 18                	jne    802482 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  80246a:	8b 45 08             	mov    0x8(%ebp),%eax
  80246d:	83 c0 04             	add    $0x4,%eax
  802470:	50                   	push   %eax
  802471:	68 3c 32 80 00       	push   $0x80323c
  802476:	6a 30                	push   $0x30
  802478:	68 2c 32 80 00       	push   $0x80322c
  80247d:	e8 14 00 00 00       	call   802496 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802482:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802487:	8b 45 08             	mov    0x8(%ebp),%eax
  80248a:	8b 55 08             	mov    0x8(%ebp),%edx
  80248d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802493:	90                   	nop
  802494:	c9                   	leave  
  802495:	c3                   	ret    

00802496 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802496:	55                   	push   %ebp
  802497:	89 e5                	mov    %esp,%ebp
  802499:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80249c:	8d 45 10             	lea    0x10(%ebp),%eax
  80249f:	83 c0 04             	add    $0x4,%eax
  8024a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8024a5:	a1 2c 41 80 00       	mov    0x80412c,%eax
  8024aa:	85 c0                	test   %eax,%eax
  8024ac:	74 16                	je     8024c4 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8024ae:	a1 2c 41 80 00       	mov    0x80412c,%eax
  8024b3:	83 ec 08             	sub    $0x8,%esp
  8024b6:	50                   	push   %eax
  8024b7:	68 5c 32 80 00       	push   $0x80325c
  8024bc:	e8 3d e1 ff ff       	call   8005fe <cprintf>
  8024c1:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8024c4:	a1 04 40 80 00       	mov    0x804004,%eax
  8024c9:	83 ec 0c             	sub    $0xc,%esp
  8024cc:	ff 75 0c             	pushl  0xc(%ebp)
  8024cf:	ff 75 08             	pushl  0x8(%ebp)
  8024d2:	50                   	push   %eax
  8024d3:	68 64 32 80 00       	push   $0x803264
  8024d8:	6a 74                	push   $0x74
  8024da:	e8 4c e1 ff ff       	call   80062b <cprintf_colored>
  8024df:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8024e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8024e5:	83 ec 08             	sub    $0x8,%esp
  8024e8:	ff 75 f4             	pushl  -0xc(%ebp)
  8024eb:	50                   	push   %eax
  8024ec:	e8 9e e0 ff ff       	call   80058f <vcprintf>
  8024f1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8024f4:	83 ec 08             	sub    $0x8,%esp
  8024f7:	6a 00                	push   $0x0
  8024f9:	68 8c 32 80 00       	push   $0x80328c
  8024fe:	e8 8c e0 ff ff       	call   80058f <vcprintf>
  802503:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802506:	e8 05 e0 ff ff       	call   800510 <exit>

	// should not return here
	while (1) ;
  80250b:	eb fe                	jmp    80250b <_panic+0x75>

0080250d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80250d:	55                   	push   %ebp
  80250e:	89 e5                	mov    %esp,%ebp
  802510:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802513:	a1 20 40 80 00       	mov    0x804020,%eax
  802518:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80251e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802521:	39 c2                	cmp    %eax,%edx
  802523:	74 14                	je     802539 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802525:	83 ec 04             	sub    $0x4,%esp
  802528:	68 90 32 80 00       	push   $0x803290
  80252d:	6a 26                	push   $0x26
  80252f:	68 dc 32 80 00       	push   $0x8032dc
  802534:	e8 5d ff ff ff       	call   802496 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802539:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802540:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802547:	e9 c5 00 00 00       	jmp    802611 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80254c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80254f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802556:	8b 45 08             	mov    0x8(%ebp),%eax
  802559:	01 d0                	add    %edx,%eax
  80255b:	8b 00                	mov    (%eax),%eax
  80255d:	85 c0                	test   %eax,%eax
  80255f:	75 08                	jne    802569 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802561:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802564:	e9 a5 00 00 00       	jmp    80260e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802569:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802570:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802577:	eb 69                	jmp    8025e2 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802579:	a1 20 40 80 00       	mov    0x804020,%eax
  80257e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802584:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802587:	89 d0                	mov    %edx,%eax
  802589:	01 c0                	add    %eax,%eax
  80258b:	01 d0                	add    %edx,%eax
  80258d:	c1 e0 03             	shl    $0x3,%eax
  802590:	01 c8                	add    %ecx,%eax
  802592:	8a 40 04             	mov    0x4(%eax),%al
  802595:	84 c0                	test   %al,%al
  802597:	75 46                	jne    8025df <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802599:	a1 20 40 80 00       	mov    0x804020,%eax
  80259e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8025a4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8025a7:	89 d0                	mov    %edx,%eax
  8025a9:	01 c0                	add    %eax,%eax
  8025ab:	01 d0                	add    %edx,%eax
  8025ad:	c1 e0 03             	shl    $0x3,%eax
  8025b0:	01 c8                	add    %ecx,%eax
  8025b2:	8b 00                	mov    (%eax),%eax
  8025b4:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8025b7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025ba:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8025bf:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8025c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025c4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8025cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ce:	01 c8                	add    %ecx,%eax
  8025d0:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8025d2:	39 c2                	cmp    %eax,%edx
  8025d4:	75 09                	jne    8025df <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8025d6:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8025dd:	eb 15                	jmp    8025f4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8025df:	ff 45 e8             	incl   -0x18(%ebp)
  8025e2:	a1 20 40 80 00       	mov    0x804020,%eax
  8025e7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8025ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025f0:	39 c2                	cmp    %eax,%edx
  8025f2:	77 85                	ja     802579 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8025f4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8025f8:	75 14                	jne    80260e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8025fa:	83 ec 04             	sub    $0x4,%esp
  8025fd:	68 e8 32 80 00       	push   $0x8032e8
  802602:	6a 3a                	push   $0x3a
  802604:	68 dc 32 80 00       	push   $0x8032dc
  802609:	e8 88 fe ff ff       	call   802496 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80260e:	ff 45 f0             	incl   -0x10(%ebp)
  802611:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802614:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802617:	0f 8c 2f ff ff ff    	jl     80254c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80261d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802624:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80262b:	eb 26                	jmp    802653 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80262d:	a1 20 40 80 00       	mov    0x804020,%eax
  802632:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802638:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80263b:	89 d0                	mov    %edx,%eax
  80263d:	01 c0                	add    %eax,%eax
  80263f:	01 d0                	add    %edx,%eax
  802641:	c1 e0 03             	shl    $0x3,%eax
  802644:	01 c8                	add    %ecx,%eax
  802646:	8a 40 04             	mov    0x4(%eax),%al
  802649:	3c 01                	cmp    $0x1,%al
  80264b:	75 03                	jne    802650 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80264d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802650:	ff 45 e0             	incl   -0x20(%ebp)
  802653:	a1 20 40 80 00       	mov    0x804020,%eax
  802658:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80265e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802661:	39 c2                	cmp    %eax,%edx
  802663:	77 c8                	ja     80262d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802665:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802668:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80266b:	74 14                	je     802681 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80266d:	83 ec 04             	sub    $0x4,%esp
  802670:	68 3c 33 80 00       	push   $0x80333c
  802675:	6a 44                	push   $0x44
  802677:	68 dc 32 80 00       	push   $0x8032dc
  80267c:	e8 15 fe ff ff       	call   802496 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802681:	90                   	nop
  802682:	c9                   	leave  
  802683:	c3                   	ret    

00802684 <__udivdi3>:
  802684:	55                   	push   %ebp
  802685:	57                   	push   %edi
  802686:	56                   	push   %esi
  802687:	53                   	push   %ebx
  802688:	83 ec 1c             	sub    $0x1c,%esp
  80268b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80268f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802693:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802697:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80269b:	89 ca                	mov    %ecx,%edx
  80269d:	89 f8                	mov    %edi,%eax
  80269f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8026a3:	85 f6                	test   %esi,%esi
  8026a5:	75 2d                	jne    8026d4 <__udivdi3+0x50>
  8026a7:	39 cf                	cmp    %ecx,%edi
  8026a9:	77 65                	ja     802710 <__udivdi3+0x8c>
  8026ab:	89 fd                	mov    %edi,%ebp
  8026ad:	85 ff                	test   %edi,%edi
  8026af:	75 0b                	jne    8026bc <__udivdi3+0x38>
  8026b1:	b8 01 00 00 00       	mov    $0x1,%eax
  8026b6:	31 d2                	xor    %edx,%edx
  8026b8:	f7 f7                	div    %edi
  8026ba:	89 c5                	mov    %eax,%ebp
  8026bc:	31 d2                	xor    %edx,%edx
  8026be:	89 c8                	mov    %ecx,%eax
  8026c0:	f7 f5                	div    %ebp
  8026c2:	89 c1                	mov    %eax,%ecx
  8026c4:	89 d8                	mov    %ebx,%eax
  8026c6:	f7 f5                	div    %ebp
  8026c8:	89 cf                	mov    %ecx,%edi
  8026ca:	89 fa                	mov    %edi,%edx
  8026cc:	83 c4 1c             	add    $0x1c,%esp
  8026cf:	5b                   	pop    %ebx
  8026d0:	5e                   	pop    %esi
  8026d1:	5f                   	pop    %edi
  8026d2:	5d                   	pop    %ebp
  8026d3:	c3                   	ret    
  8026d4:	39 ce                	cmp    %ecx,%esi
  8026d6:	77 28                	ja     802700 <__udivdi3+0x7c>
  8026d8:	0f bd fe             	bsr    %esi,%edi
  8026db:	83 f7 1f             	xor    $0x1f,%edi
  8026de:	75 40                	jne    802720 <__udivdi3+0x9c>
  8026e0:	39 ce                	cmp    %ecx,%esi
  8026e2:	72 0a                	jb     8026ee <__udivdi3+0x6a>
  8026e4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8026e8:	0f 87 9e 00 00 00    	ja     80278c <__udivdi3+0x108>
  8026ee:	b8 01 00 00 00       	mov    $0x1,%eax
  8026f3:	89 fa                	mov    %edi,%edx
  8026f5:	83 c4 1c             	add    $0x1c,%esp
  8026f8:	5b                   	pop    %ebx
  8026f9:	5e                   	pop    %esi
  8026fa:	5f                   	pop    %edi
  8026fb:	5d                   	pop    %ebp
  8026fc:	c3                   	ret    
  8026fd:	8d 76 00             	lea    0x0(%esi),%esi
  802700:	31 ff                	xor    %edi,%edi
  802702:	31 c0                	xor    %eax,%eax
  802704:	89 fa                	mov    %edi,%edx
  802706:	83 c4 1c             	add    $0x1c,%esp
  802709:	5b                   	pop    %ebx
  80270a:	5e                   	pop    %esi
  80270b:	5f                   	pop    %edi
  80270c:	5d                   	pop    %ebp
  80270d:	c3                   	ret    
  80270e:	66 90                	xchg   %ax,%ax
  802710:	89 d8                	mov    %ebx,%eax
  802712:	f7 f7                	div    %edi
  802714:	31 ff                	xor    %edi,%edi
  802716:	89 fa                	mov    %edi,%edx
  802718:	83 c4 1c             	add    $0x1c,%esp
  80271b:	5b                   	pop    %ebx
  80271c:	5e                   	pop    %esi
  80271d:	5f                   	pop    %edi
  80271e:	5d                   	pop    %ebp
  80271f:	c3                   	ret    
  802720:	bd 20 00 00 00       	mov    $0x20,%ebp
  802725:	89 eb                	mov    %ebp,%ebx
  802727:	29 fb                	sub    %edi,%ebx
  802729:	89 f9                	mov    %edi,%ecx
  80272b:	d3 e6                	shl    %cl,%esi
  80272d:	89 c5                	mov    %eax,%ebp
  80272f:	88 d9                	mov    %bl,%cl
  802731:	d3 ed                	shr    %cl,%ebp
  802733:	89 e9                	mov    %ebp,%ecx
  802735:	09 f1                	or     %esi,%ecx
  802737:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80273b:	89 f9                	mov    %edi,%ecx
  80273d:	d3 e0                	shl    %cl,%eax
  80273f:	89 c5                	mov    %eax,%ebp
  802741:	89 d6                	mov    %edx,%esi
  802743:	88 d9                	mov    %bl,%cl
  802745:	d3 ee                	shr    %cl,%esi
  802747:	89 f9                	mov    %edi,%ecx
  802749:	d3 e2                	shl    %cl,%edx
  80274b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80274f:	88 d9                	mov    %bl,%cl
  802751:	d3 e8                	shr    %cl,%eax
  802753:	09 c2                	or     %eax,%edx
  802755:	89 d0                	mov    %edx,%eax
  802757:	89 f2                	mov    %esi,%edx
  802759:	f7 74 24 0c          	divl   0xc(%esp)
  80275d:	89 d6                	mov    %edx,%esi
  80275f:	89 c3                	mov    %eax,%ebx
  802761:	f7 e5                	mul    %ebp
  802763:	39 d6                	cmp    %edx,%esi
  802765:	72 19                	jb     802780 <__udivdi3+0xfc>
  802767:	74 0b                	je     802774 <__udivdi3+0xf0>
  802769:	89 d8                	mov    %ebx,%eax
  80276b:	31 ff                	xor    %edi,%edi
  80276d:	e9 58 ff ff ff       	jmp    8026ca <__udivdi3+0x46>
  802772:	66 90                	xchg   %ax,%ax
  802774:	8b 54 24 08          	mov    0x8(%esp),%edx
  802778:	89 f9                	mov    %edi,%ecx
  80277a:	d3 e2                	shl    %cl,%edx
  80277c:	39 c2                	cmp    %eax,%edx
  80277e:	73 e9                	jae    802769 <__udivdi3+0xe5>
  802780:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802783:	31 ff                	xor    %edi,%edi
  802785:	e9 40 ff ff ff       	jmp    8026ca <__udivdi3+0x46>
  80278a:	66 90                	xchg   %ax,%ax
  80278c:	31 c0                	xor    %eax,%eax
  80278e:	e9 37 ff ff ff       	jmp    8026ca <__udivdi3+0x46>
  802793:	90                   	nop

00802794 <__umoddi3>:
  802794:	55                   	push   %ebp
  802795:	57                   	push   %edi
  802796:	56                   	push   %esi
  802797:	53                   	push   %ebx
  802798:	83 ec 1c             	sub    $0x1c,%esp
  80279b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80279f:	8b 74 24 34          	mov    0x34(%esp),%esi
  8027a3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8027a7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8027ab:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8027af:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8027b3:	89 f3                	mov    %esi,%ebx
  8027b5:	89 fa                	mov    %edi,%edx
  8027b7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8027bb:	89 34 24             	mov    %esi,(%esp)
  8027be:	85 c0                	test   %eax,%eax
  8027c0:	75 1a                	jne    8027dc <__umoddi3+0x48>
  8027c2:	39 f7                	cmp    %esi,%edi
  8027c4:	0f 86 a2 00 00 00    	jbe    80286c <__umoddi3+0xd8>
  8027ca:	89 c8                	mov    %ecx,%eax
  8027cc:	89 f2                	mov    %esi,%edx
  8027ce:	f7 f7                	div    %edi
  8027d0:	89 d0                	mov    %edx,%eax
  8027d2:	31 d2                	xor    %edx,%edx
  8027d4:	83 c4 1c             	add    $0x1c,%esp
  8027d7:	5b                   	pop    %ebx
  8027d8:	5e                   	pop    %esi
  8027d9:	5f                   	pop    %edi
  8027da:	5d                   	pop    %ebp
  8027db:	c3                   	ret    
  8027dc:	39 f0                	cmp    %esi,%eax
  8027de:	0f 87 ac 00 00 00    	ja     802890 <__umoddi3+0xfc>
  8027e4:	0f bd e8             	bsr    %eax,%ebp
  8027e7:	83 f5 1f             	xor    $0x1f,%ebp
  8027ea:	0f 84 ac 00 00 00    	je     80289c <__umoddi3+0x108>
  8027f0:	bf 20 00 00 00       	mov    $0x20,%edi
  8027f5:	29 ef                	sub    %ebp,%edi
  8027f7:	89 fe                	mov    %edi,%esi
  8027f9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8027fd:	89 e9                	mov    %ebp,%ecx
  8027ff:	d3 e0                	shl    %cl,%eax
  802801:	89 d7                	mov    %edx,%edi
  802803:	89 f1                	mov    %esi,%ecx
  802805:	d3 ef                	shr    %cl,%edi
  802807:	09 c7                	or     %eax,%edi
  802809:	89 e9                	mov    %ebp,%ecx
  80280b:	d3 e2                	shl    %cl,%edx
  80280d:	89 14 24             	mov    %edx,(%esp)
  802810:	89 d8                	mov    %ebx,%eax
  802812:	d3 e0                	shl    %cl,%eax
  802814:	89 c2                	mov    %eax,%edx
  802816:	8b 44 24 08          	mov    0x8(%esp),%eax
  80281a:	d3 e0                	shl    %cl,%eax
  80281c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802820:	8b 44 24 08          	mov    0x8(%esp),%eax
  802824:	89 f1                	mov    %esi,%ecx
  802826:	d3 e8                	shr    %cl,%eax
  802828:	09 d0                	or     %edx,%eax
  80282a:	d3 eb                	shr    %cl,%ebx
  80282c:	89 da                	mov    %ebx,%edx
  80282e:	f7 f7                	div    %edi
  802830:	89 d3                	mov    %edx,%ebx
  802832:	f7 24 24             	mull   (%esp)
  802835:	89 c6                	mov    %eax,%esi
  802837:	89 d1                	mov    %edx,%ecx
  802839:	39 d3                	cmp    %edx,%ebx
  80283b:	0f 82 87 00 00 00    	jb     8028c8 <__umoddi3+0x134>
  802841:	0f 84 91 00 00 00    	je     8028d8 <__umoddi3+0x144>
  802847:	8b 54 24 04          	mov    0x4(%esp),%edx
  80284b:	29 f2                	sub    %esi,%edx
  80284d:	19 cb                	sbb    %ecx,%ebx
  80284f:	89 d8                	mov    %ebx,%eax
  802851:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802855:	d3 e0                	shl    %cl,%eax
  802857:	89 e9                	mov    %ebp,%ecx
  802859:	d3 ea                	shr    %cl,%edx
  80285b:	09 d0                	or     %edx,%eax
  80285d:	89 e9                	mov    %ebp,%ecx
  80285f:	d3 eb                	shr    %cl,%ebx
  802861:	89 da                	mov    %ebx,%edx
  802863:	83 c4 1c             	add    $0x1c,%esp
  802866:	5b                   	pop    %ebx
  802867:	5e                   	pop    %esi
  802868:	5f                   	pop    %edi
  802869:	5d                   	pop    %ebp
  80286a:	c3                   	ret    
  80286b:	90                   	nop
  80286c:	89 fd                	mov    %edi,%ebp
  80286e:	85 ff                	test   %edi,%edi
  802870:	75 0b                	jne    80287d <__umoddi3+0xe9>
  802872:	b8 01 00 00 00       	mov    $0x1,%eax
  802877:	31 d2                	xor    %edx,%edx
  802879:	f7 f7                	div    %edi
  80287b:	89 c5                	mov    %eax,%ebp
  80287d:	89 f0                	mov    %esi,%eax
  80287f:	31 d2                	xor    %edx,%edx
  802881:	f7 f5                	div    %ebp
  802883:	89 c8                	mov    %ecx,%eax
  802885:	f7 f5                	div    %ebp
  802887:	89 d0                	mov    %edx,%eax
  802889:	e9 44 ff ff ff       	jmp    8027d2 <__umoddi3+0x3e>
  80288e:	66 90                	xchg   %ax,%ax
  802890:	89 c8                	mov    %ecx,%eax
  802892:	89 f2                	mov    %esi,%edx
  802894:	83 c4 1c             	add    $0x1c,%esp
  802897:	5b                   	pop    %ebx
  802898:	5e                   	pop    %esi
  802899:	5f                   	pop    %edi
  80289a:	5d                   	pop    %ebp
  80289b:	c3                   	ret    
  80289c:	3b 04 24             	cmp    (%esp),%eax
  80289f:	72 06                	jb     8028a7 <__umoddi3+0x113>
  8028a1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8028a5:	77 0f                	ja     8028b6 <__umoddi3+0x122>
  8028a7:	89 f2                	mov    %esi,%edx
  8028a9:	29 f9                	sub    %edi,%ecx
  8028ab:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8028af:	89 14 24             	mov    %edx,(%esp)
  8028b2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8028b6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8028ba:	8b 14 24             	mov    (%esp),%edx
  8028bd:	83 c4 1c             	add    $0x1c,%esp
  8028c0:	5b                   	pop    %ebx
  8028c1:	5e                   	pop    %esi
  8028c2:	5f                   	pop    %edi
  8028c3:	5d                   	pop    %ebp
  8028c4:	c3                   	ret    
  8028c5:	8d 76 00             	lea    0x0(%esi),%esi
  8028c8:	2b 04 24             	sub    (%esp),%eax
  8028cb:	19 fa                	sbb    %edi,%edx
  8028cd:	89 d1                	mov    %edx,%ecx
  8028cf:	89 c6                	mov    %eax,%esi
  8028d1:	e9 71 ff ff ff       	jmp    802847 <__umoddi3+0xb3>
  8028d6:	66 90                	xchg   %ax,%ax
  8028d8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8028dc:	72 ea                	jb     8028c8 <__umoddi3+0x134>
  8028de:	89 d9                	mov    %ebx,%ecx
  8028e0:	e9 62 ff ff ff       	jmp    802847 <__umoddi3+0xb3>
