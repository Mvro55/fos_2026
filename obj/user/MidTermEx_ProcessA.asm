
obj/user/MidTermEx_ProcessA:     file format elf32-i386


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
  800031:	e8 6d 02 00 00       	call   8002a3 <libmain>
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
  800048:	e8 bf 18 00 00       	call   80190c <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 00 29 80 00       	push   $0x802900
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 73 15 00 00       	call   8015d3 <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 02 29 80 00       	push   $0x802902
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 5d 15 00 00       	call   8015d3 <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int *finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 0b 29 80 00       	push   $0x80290b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 47 15 00 00       	call   8015d3 <sget>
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
  8000ab:	e8 14 22 00 00       	call   8022c4 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 1b 29 80 00       	push   $0x80291b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 fd 21 00 00       	call   8022c4 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 24 29 80 00       	push   $0x802924
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 e6 21 00 00       	call   8022c4 <get_semaphore>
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
  8000f8:	e8 d6 14 00 00       	call   8015d3 <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 24 29 80 00       	push   $0x802924
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 c0 14 00 00       	call   8015d3 <sget>
  800113:	83 c4 10             	add    $0x10,%esp
  800116:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800119:	0f 31                	rdtsc  
  80011b:	89 45 ac             	mov    %eax,-0x54(%ebp)
  80011e:	89 55 b0             	mov    %edx,-0x50(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800121:	8b 45 ac             	mov    -0x54(%ebp),%eax
  800124:	8b 55 b0             	mov    -0x50(%ebp),%edx
  800127:	89 45 c0             	mov    %eax,-0x40(%ebp)
  80012a:	89 55 c4             	mov    %edx,-0x3c(%ebp)
	}

	/*[2] DO THE JOB*/
	int Y ;
	//random delay
	delay = RAND(2000, 10000);
  80012d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  800130:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  800135:	ba 00 00 00 00       	mov    $0x0,%edx
  80013a:	f7 f1                	div    %ecx
  80013c:	89 d0                	mov    %edx,%eax
  80013e:	05 d0 07 00 00       	add    $0x7d0,%eax
  800143:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  800146:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800149:	83 ec 0c             	sub    $0xc,%esp
  80014c:	50                   	push   %eax
  80014d:	e8 cb 21 00 00       	call   80231d <env_sleep>
  800152:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	Y = (*X) * 2 ;
  800155:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800158:	8b 00                	mov    (%eax),%eax
  80015a:	01 c0                	add    %eax,%eax
  80015c:	89 45 d8             	mov    %eax,-0x28(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80015f:	0f 31                	rdtsc  
  800161:	89 45 a4             	mov    %eax,-0x5c(%ebp)
  800164:	89 55 a8             	mov    %edx,-0x58(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800167:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80016a:	8b 55 a8             	mov    -0x58(%ebp),%edx
  80016d:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800170:	89 55 cc             	mov    %edx,-0x34(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  800173:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800176:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  80017b:	ba 00 00 00 00       	mov    $0x0,%edx
  800180:	f7 f1                	div    %ecx
  800182:	89 d0                	mov    %edx,%eax
  800184:	05 d0 07 00 00       	add    $0x7d0,%eax
  800189:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  80018c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80018f:	83 ec 0c             	sub    $0xc,%esp
  800192:	50                   	push   %eax
  800193:	e8 85 21 00 00       	call   80231d <env_sleep>
  800198:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	(*X) = Y ;
  80019b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80019e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8001a1:	89 10                	mov    %edx,(%eax)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8001a3:	0f 31                	rdtsc  
  8001a5:	89 45 9c             	mov    %eax,-0x64(%ebp)
  8001a8:	89 55 a0             	mov    %edx,-0x60(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8001ab:	8b 45 9c             	mov    -0x64(%ebp),%eax
  8001ae:	8b 55 a0             	mov    -0x60(%ebp),%edx
  8001b1:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8001b4:	89 55 d4             	mov    %edx,-0x2c(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  8001b7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8001ba:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  8001bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8001c4:	f7 f1                	div    %ecx
  8001c6:	89 d0                	mov    %edx,%eax
  8001c8:	05 d0 07 00 00       	add    $0x7d0,%eax
  8001cd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  8001d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001d3:	83 ec 0c             	sub    $0xc,%esp
  8001d6:	50                   	push   %eax
  8001d7:	e8 41 21 00 00       	call   80231d <env_sleep>
  8001dc:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	if (*protType == 1)
  8001df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e2:	8b 00                	mov    (%eax),%eax
  8001e4:	83 f8 01             	cmp    $0x1,%eax
  8001e7:	75 10                	jne    8001f9 <_main+0x1c1>
	{
		signal_semaphore(T);
  8001e9:	83 ec 0c             	sub    $0xc,%esp
  8001ec:	ff 75 bc             	pushl  -0x44(%ebp)
  8001ef:	e8 04 21 00 00       	call   8022f8 <signal_semaphore>
  8001f4:	83 c4 10             	add    $0x10,%esp
  8001f7:	eb 18                	jmp    800211 <_main+0x1d9>
	}
	else if (*protType == 2)
  8001f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001fc:	8b 00                	mov    (%eax),%eax
  8001fe:	83 f8 02             	cmp    $0x2,%eax
  800201:	75 0e                	jne    800211 <_main+0x1d9>
	{
		release_uspinlock(sT);
  800203:	83 ec 0c             	sub    $0xc,%esp
  800206:	ff 75 f4             	pushl  -0xc(%ebp)
  800209:	e8 4e 22 00 00       	call   80245c <release_uspinlock>
  80020e:	83 c4 10             	add    $0x10,%esp
	}
	/*[3] DECLARE FINISHING*/
	if (*protType == 1)
  800211:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800214:	8b 00                	mov    (%eax),%eax
  800216:	83 f8 01             	cmp    $0x1,%eax
  800219:	75 39                	jne    800254 <_main+0x21c>
	{
		signal_semaphore(finished);
  80021b:	83 ec 0c             	sub    $0xc,%esp
  80021e:	ff 75 b8             	pushl  -0x48(%ebp)
  800221:	e8 d2 20 00 00       	call   8022f8 <signal_semaphore>
  800226:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800229:	83 ec 0c             	sub    $0xc,%esp
  80022c:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022f:	e8 aa 20 00 00       	call   8022de <wait_semaphore>
  800234:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  800237:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80023a:	8b 00                	mov    (%eax),%eax
  80023c:	8d 50 01             	lea    0x1(%eax),%edx
  80023f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800242:	89 10                	mov    %edx,(%eax)
		}
		signal_semaphore(finishedCountMutex);
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	ff 75 b4             	pushl  -0x4c(%ebp)
  80024a:	e8 a9 20 00 00       	call   8022f8 <signal_semaphore>
  80024f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
	}


}
  800252:	eb 4c                	jmp    8002a0 <_main+0x268>
		{
			(*finishedCount)++ ;
		}
		signal_semaphore(finishedCountMutex);
	}
	else if (*protType == 2)
  800254:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800257:	8b 00                	mov    (%eax),%eax
  800259:	83 f8 02             	cmp    $0x2,%eax
  80025c:	75 2b                	jne    800289 <_main+0x251>
	{
		acquire_uspinlock(sfinishedCountMutex);
  80025e:	83 ec 0c             	sub    $0xc,%esp
  800261:	ff 75 f0             	pushl  -0x10(%ebp)
  800264:	e8 c1 21 00 00       	call   80242a <acquire_uspinlock>
  800269:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  80026c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80026f:	8b 00                	mov    (%eax),%eax
  800271:	8d 50 01             	lea    0x1(%eax),%edx
  800274:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800277:	89 10                	mov    %edx,(%eax)
		}
		release_uspinlock(sfinishedCountMutex);
  800279:	83 ec 0c             	sub    $0xc,%esp
  80027c:	ff 75 f0             	pushl  -0x10(%ebp)
  80027f:	e8 d8 21 00 00       	call   80245c <release_uspinlock>
  800284:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
	}


}
  800287:	eb 17                	jmp    8002a0 <_main+0x268>
		}
		release_uspinlock(sfinishedCountMutex);
	}
	else
	{
		sys_lock_cons();
  800289:	e8 ed 13 00 00       	call   80167b <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800291:	8b 00                	mov    (%eax),%eax
  800293:	8d 50 01             	lea    0x1(%eax),%edx
  800296:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800299:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029b:	e8 f5 13 00 00       	call   801695 <sys_unlock_cons>
	}


}
  8002a0:	90                   	nop
  8002a1:	c9                   	leave  
  8002a2:	c3                   	ret    

008002a3 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002a3:	55                   	push   %ebp
  8002a4:	89 e5                	mov    %esp,%ebp
  8002a6:	57                   	push   %edi
  8002a7:	56                   	push   %esi
  8002a8:	53                   	push   %ebx
  8002a9:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002af:	e8 3f 16 00 00       	call   8018f3 <sys_getenvindex>
  8002b4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002ba:	89 d0                	mov    %edx,%eax
  8002bc:	c1 e0 03             	shl    $0x3,%eax
  8002bf:	01 d0                	add    %edx,%eax
  8002c1:	c1 e0 06             	shl    $0x6,%eax
  8002c4:	01 d0                	add    %edx,%eax
  8002c6:	c1 e0 03             	shl    $0x3,%eax
  8002c9:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002ce:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d8:	8a 40 10             	mov    0x10(%eax),%al
  8002db:	84 c0                	test   %al,%al
  8002dd:	74 0d                	je     8002ec <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002df:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e4:	83 c0 10             	add    $0x10,%eax
  8002e7:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002ec:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002f0:	7e 0a                	jle    8002fc <libmain+0x59>
		binaryname = argv[0];
  8002f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f5:	8b 00                	mov    (%eax),%eax
  8002f7:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8002fc:	83 ec 08             	sub    $0x8,%esp
  8002ff:	ff 75 0c             	pushl  0xc(%ebp)
  800302:	ff 75 08             	pushl  0x8(%ebp)
  800305:	e8 2e fd ff ff       	call   800038 <_main>
  80030a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80030d:	a1 00 40 80 00       	mov    0x804000,%eax
  800312:	85 c0                	test   %eax,%eax
  800314:	0f 84 d3 01 00 00    	je     8004ed <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80031a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800320:	bb b3 2a 80 00       	mov    $0x802ab3,%ebx
  800325:	ba 0e 00 00 00       	mov    $0xe,%edx
  80032a:	89 c7                	mov    %eax,%edi
  80032c:	89 de                	mov    %ebx,%esi
  80032e:	89 d1                	mov    %edx,%ecx
  800330:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800332:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800338:	b9 56 00 00 00       	mov    $0x56,%ecx
  80033d:	b0 00                	mov    $0x0,%al
  80033f:	89 d7                	mov    %edx,%edi
  800341:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800343:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80034a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80034d:	83 ec 08             	sub    $0x8,%esp
  800350:	50                   	push   %eax
  800351:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800357:	50                   	push   %eax
  800358:	e8 96 17 00 00       	call   801af3 <sys_utilities>
  80035d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800360:	e8 16 13 00 00       	call   80167b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800365:	83 ec 0c             	sub    $0xc,%esp
  800368:	68 50 29 80 00       	push   $0x802950
  80036d:	e8 8d 02 00 00       	call   8005ff <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800375:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800378:	85 c0                	test   %eax,%eax
  80037a:	74 58                	je     8003d4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037c:	e8 90 17 00 00       	call   801b11 <sys_get_optimal_num_faults>
  800381:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800384:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80038a:	bb 17 2b 80 00       	mov    $0x802b17,%ebx
  80038f:	ba 11 00 00 00       	mov    $0x11,%edx
  800394:	89 c7                	mov    %eax,%edi
  800396:	89 de                	mov    %ebx,%esi
  800398:	89 d1                	mov    %edx,%ecx
  80039a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80039c:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80039f:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003a4:	b0 00                	mov    $0x0,%al
  8003a6:	89 d7                	mov    %edx,%edi
  8003a8:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003aa:	83 ec 08             	sub    $0x8,%esp
  8003ad:	ff 75 dc             	pushl  -0x24(%ebp)
  8003b0:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003b6:	50                   	push   %eax
  8003b7:	e8 37 17 00 00       	call   801af3 <sys_utilities>
  8003bc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003bf:	83 ec 08             	sub    $0x8,%esp
  8003c2:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c5:	68 78 29 80 00       	push   $0x802978
  8003ca:	e8 30 02 00 00       	call   8005ff <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
  8003d2:	eb 59                	jmp    80042d <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d4:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d9:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003df:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e4:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003ea:	83 ec 04             	sub    $0x4,%esp
  8003ed:	52                   	push   %edx
  8003ee:	50                   	push   %eax
  8003ef:	68 9c 29 80 00       	push   $0x80299c
  8003f4:	e8 06 02 00 00       	call   8005ff <cprintf>
  8003f9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fc:	a1 20 40 80 00       	mov    0x804020,%eax
  800401:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800407:	a1 20 40 80 00       	mov    0x804020,%eax
  80040c:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800412:	a1 20 40 80 00       	mov    0x804020,%eax
  800417:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80041d:	51                   	push   %ecx
  80041e:	52                   	push   %edx
  80041f:	50                   	push   %eax
  800420:	68 c8 29 80 00       	push   $0x8029c8
  800425:	e8 d5 01 00 00       	call   8005ff <cprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042d:	a1 20 40 80 00       	mov    0x804020,%eax
  800432:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800438:	83 ec 08             	sub    $0x8,%esp
  80043b:	50                   	push   %eax
  80043c:	68 25 2a 80 00       	push   $0x802a25
  800441:	e8 b9 01 00 00       	call   8005ff <cprintf>
  800446:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800449:	83 ec 0c             	sub    $0xc,%esp
  80044c:	68 3e 2a 80 00       	push   $0x802a3e
  800451:	e8 a9 01 00 00       	call   8005ff <cprintf>
  800456:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800459:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800460:	eb 28                	jmp    80048a <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800462:	a1 20 40 80 00       	mov    0x804020,%eax
  800467:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80046a:	81 c2 74 04 00 00    	add    $0x474,%edx
  800470:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800473:	83 ec 04             	sub    $0x4,%esp
  800476:	50                   	push   %eax
  800477:	ff 75 e4             	pushl  -0x1c(%ebp)
  80047a:	68 5a 2a 80 00       	push   $0x802a5a
  80047f:	e8 7b 01 00 00       	call   8005ff <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800487:	ff 45 e4             	incl   -0x1c(%ebp)
  80048a:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80048e:	7e d2                	jle    800462 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800490:	83 ec 0c             	sub    $0xc,%esp
  800493:	68 69 2a 80 00       	push   $0x802a69
  800498:	e8 62 01 00 00       	call   8005ff <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a0:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 70 2a 80 00       	push   $0x802a70
  8004b4:	e8 46 01 00 00       	call   8005ff <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bc:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c1:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004c7:	83 ec 08             	sub    $0x8,%esp
  8004ca:	50                   	push   %eax
  8004cb:	68 90 2a 80 00       	push   $0x802a90
  8004d0:	e8 2a 01 00 00       	call   8005ff <cprintf>
  8004d5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d8:	83 ec 0c             	sub    $0xc,%esp
  8004db:	68 50 29 80 00       	push   $0x802950
  8004e0:	e8 1a 01 00 00       	call   8005ff <cprintf>
  8004e5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e8:	e8 a8 11 00 00       	call   801695 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004ed:	e8 1f 00 00 00       	call   800511 <exit>
}
  8004f2:	90                   	nop
  8004f3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004f6:	5b                   	pop    %ebx
  8004f7:	5e                   	pop    %esi
  8004f8:	5f                   	pop    %edi
  8004f9:	5d                   	pop    %ebp
  8004fa:	c3                   	ret    

008004fb <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004fb:	55                   	push   %ebp
  8004fc:	89 e5                	mov    %esp,%ebp
  8004fe:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800501:	83 ec 0c             	sub    $0xc,%esp
  800504:	6a 00                	push   $0x0
  800506:	e8 b4 13 00 00       	call   8018bf <sys_destroy_env>
  80050b:	83 c4 10             	add    $0x10,%esp
}
  80050e:	90                   	nop
  80050f:	c9                   	leave  
  800510:	c3                   	ret    

00800511 <exit>:

void
exit(void)
{
  800511:	55                   	push   %ebp
  800512:	89 e5                	mov    %esp,%ebp
  800514:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800517:	e8 09 14 00 00       	call   801925 <sys_exit_env>
}
  80051c:	90                   	nop
  80051d:	c9                   	leave  
  80051e:	c3                   	ret    

0080051f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80051f:	55                   	push   %ebp
  800520:	89 e5                	mov    %esp,%ebp
  800522:	53                   	push   %ebx
  800523:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800526:	8b 45 0c             	mov    0xc(%ebp),%eax
  800529:	8b 00                	mov    (%eax),%eax
  80052b:	8d 48 01             	lea    0x1(%eax),%ecx
  80052e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800531:	89 0a                	mov    %ecx,(%edx)
  800533:	8b 55 08             	mov    0x8(%ebp),%edx
  800536:	88 d1                	mov    %dl,%cl
  800538:	8b 55 0c             	mov    0xc(%ebp),%edx
  80053b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80053f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800542:	8b 00                	mov    (%eax),%eax
  800544:	3d ff 00 00 00       	cmp    $0xff,%eax
  800549:	75 30                	jne    80057b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80054b:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800551:	a0 40 40 80 00       	mov    0x804040,%al
  800556:	0f b6 c0             	movzbl %al,%eax
  800559:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80055c:	8b 09                	mov    (%ecx),%ecx
  80055e:	89 cb                	mov    %ecx,%ebx
  800560:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800563:	83 c1 08             	add    $0x8,%ecx
  800566:	52                   	push   %edx
  800567:	50                   	push   %eax
  800568:	53                   	push   %ebx
  800569:	51                   	push   %ecx
  80056a:	e8 c8 10 00 00       	call   801637 <sys_cputs>
  80056f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800572:	8b 45 0c             	mov    0xc(%ebp),%eax
  800575:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80057b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057e:	8b 40 04             	mov    0x4(%eax),%eax
  800581:	8d 50 01             	lea    0x1(%eax),%edx
  800584:	8b 45 0c             	mov    0xc(%ebp),%eax
  800587:	89 50 04             	mov    %edx,0x4(%eax)
}
  80058a:	90                   	nop
  80058b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80058e:	c9                   	leave  
  80058f:	c3                   	ret    

00800590 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800590:	55                   	push   %ebp
  800591:	89 e5                	mov    %esp,%ebp
  800593:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800599:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005a0:	00 00 00 
	b.cnt = 0;
  8005a3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005aa:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005ad:	ff 75 0c             	pushl  0xc(%ebp)
  8005b0:	ff 75 08             	pushl  0x8(%ebp)
  8005b3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005b9:	50                   	push   %eax
  8005ba:	68 1f 05 80 00       	push   $0x80051f
  8005bf:	e8 5a 02 00 00       	call   80081e <vprintfmt>
  8005c4:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005c7:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8005cd:	a0 40 40 80 00       	mov    0x804040,%al
  8005d2:	0f b6 c0             	movzbl %al,%eax
  8005d5:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005db:	52                   	push   %edx
  8005dc:	50                   	push   %eax
  8005dd:	51                   	push   %ecx
  8005de:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005e4:	83 c0 08             	add    $0x8,%eax
  8005e7:	50                   	push   %eax
  8005e8:	e8 4a 10 00 00       	call   801637 <sys_cputs>
  8005ed:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005f0:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8005f7:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005fd:	c9                   	leave  
  8005fe:	c3                   	ret    

008005ff <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005ff:	55                   	push   %ebp
  800600:	89 e5                	mov    %esp,%ebp
  800602:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800605:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  80060c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80060f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800612:	8b 45 08             	mov    0x8(%ebp),%eax
  800615:	83 ec 08             	sub    $0x8,%esp
  800618:	ff 75 f4             	pushl  -0xc(%ebp)
  80061b:	50                   	push   %eax
  80061c:	e8 6f ff ff ff       	call   800590 <vcprintf>
  800621:	83 c4 10             	add    $0x10,%esp
  800624:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800627:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80062a:	c9                   	leave  
  80062b:	c3                   	ret    

0080062c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80062c:	55                   	push   %ebp
  80062d:	89 e5                	mov    %esp,%ebp
  80062f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800632:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800639:	8b 45 08             	mov    0x8(%ebp),%eax
  80063c:	c1 e0 08             	shl    $0x8,%eax
  80063f:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800644:	8d 45 0c             	lea    0xc(%ebp),%eax
  800647:	83 c0 04             	add    $0x4,%eax
  80064a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80064d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800650:	83 ec 08             	sub    $0x8,%esp
  800653:	ff 75 f4             	pushl  -0xc(%ebp)
  800656:	50                   	push   %eax
  800657:	e8 34 ff ff ff       	call   800590 <vcprintf>
  80065c:	83 c4 10             	add    $0x10,%esp
  80065f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800662:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  800669:	07 00 00 

	return cnt;
  80066c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80066f:	c9                   	leave  
  800670:	c3                   	ret    

00800671 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800671:	55                   	push   %ebp
  800672:	89 e5                	mov    %esp,%ebp
  800674:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800677:	e8 ff 0f 00 00       	call   80167b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80067c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80067f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800682:	8b 45 08             	mov    0x8(%ebp),%eax
  800685:	83 ec 08             	sub    $0x8,%esp
  800688:	ff 75 f4             	pushl  -0xc(%ebp)
  80068b:	50                   	push   %eax
  80068c:	e8 ff fe ff ff       	call   800590 <vcprintf>
  800691:	83 c4 10             	add    $0x10,%esp
  800694:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800697:	e8 f9 0f 00 00       	call   801695 <sys_unlock_cons>
	return cnt;
  80069c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80069f:	c9                   	leave  
  8006a0:	c3                   	ret    

008006a1 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006a1:	55                   	push   %ebp
  8006a2:	89 e5                	mov    %esp,%ebp
  8006a4:	53                   	push   %ebx
  8006a5:	83 ec 14             	sub    $0x14,%esp
  8006a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006b4:	8b 45 18             	mov    0x18(%ebp),%eax
  8006b7:	ba 00 00 00 00       	mov    $0x0,%edx
  8006bc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006bf:	77 55                	ja     800716 <printnum+0x75>
  8006c1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006c4:	72 05                	jb     8006cb <printnum+0x2a>
  8006c6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006c9:	77 4b                	ja     800716 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006cb:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006ce:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006d1:	8b 45 18             	mov    0x18(%ebp),%eax
  8006d4:	ba 00 00 00 00       	mov    $0x0,%edx
  8006d9:	52                   	push   %edx
  8006da:	50                   	push   %eax
  8006db:	ff 75 f4             	pushl  -0xc(%ebp)
  8006de:	ff 75 f0             	pushl  -0x10(%ebp)
  8006e1:	e8 a2 1f 00 00       	call   802688 <__udivdi3>
  8006e6:	83 c4 10             	add    $0x10,%esp
  8006e9:	83 ec 04             	sub    $0x4,%esp
  8006ec:	ff 75 20             	pushl  0x20(%ebp)
  8006ef:	53                   	push   %ebx
  8006f0:	ff 75 18             	pushl  0x18(%ebp)
  8006f3:	52                   	push   %edx
  8006f4:	50                   	push   %eax
  8006f5:	ff 75 0c             	pushl  0xc(%ebp)
  8006f8:	ff 75 08             	pushl  0x8(%ebp)
  8006fb:	e8 a1 ff ff ff       	call   8006a1 <printnum>
  800700:	83 c4 20             	add    $0x20,%esp
  800703:	eb 1a                	jmp    80071f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800705:	83 ec 08             	sub    $0x8,%esp
  800708:	ff 75 0c             	pushl  0xc(%ebp)
  80070b:	ff 75 20             	pushl  0x20(%ebp)
  80070e:	8b 45 08             	mov    0x8(%ebp),%eax
  800711:	ff d0                	call   *%eax
  800713:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800716:	ff 4d 1c             	decl   0x1c(%ebp)
  800719:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80071d:	7f e6                	jg     800705 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80071f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800722:	bb 00 00 00 00       	mov    $0x0,%ebx
  800727:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80072a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80072d:	53                   	push   %ebx
  80072e:	51                   	push   %ecx
  80072f:	52                   	push   %edx
  800730:	50                   	push   %eax
  800731:	e8 62 20 00 00       	call   802798 <__umoddi3>
  800736:	83 c4 10             	add    $0x10,%esp
  800739:	05 94 2d 80 00       	add    $0x802d94,%eax
  80073e:	8a 00                	mov    (%eax),%al
  800740:	0f be c0             	movsbl %al,%eax
  800743:	83 ec 08             	sub    $0x8,%esp
  800746:	ff 75 0c             	pushl  0xc(%ebp)
  800749:	50                   	push   %eax
  80074a:	8b 45 08             	mov    0x8(%ebp),%eax
  80074d:	ff d0                	call   *%eax
  80074f:	83 c4 10             	add    $0x10,%esp
}
  800752:	90                   	nop
  800753:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800756:	c9                   	leave  
  800757:	c3                   	ret    

00800758 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800758:	55                   	push   %ebp
  800759:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80075b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80075f:	7e 1c                	jle    80077d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800761:	8b 45 08             	mov    0x8(%ebp),%eax
  800764:	8b 00                	mov    (%eax),%eax
  800766:	8d 50 08             	lea    0x8(%eax),%edx
  800769:	8b 45 08             	mov    0x8(%ebp),%eax
  80076c:	89 10                	mov    %edx,(%eax)
  80076e:	8b 45 08             	mov    0x8(%ebp),%eax
  800771:	8b 00                	mov    (%eax),%eax
  800773:	83 e8 08             	sub    $0x8,%eax
  800776:	8b 50 04             	mov    0x4(%eax),%edx
  800779:	8b 00                	mov    (%eax),%eax
  80077b:	eb 40                	jmp    8007bd <getuint+0x65>
	else if (lflag)
  80077d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800781:	74 1e                	je     8007a1 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800783:	8b 45 08             	mov    0x8(%ebp),%eax
  800786:	8b 00                	mov    (%eax),%eax
  800788:	8d 50 04             	lea    0x4(%eax),%edx
  80078b:	8b 45 08             	mov    0x8(%ebp),%eax
  80078e:	89 10                	mov    %edx,(%eax)
  800790:	8b 45 08             	mov    0x8(%ebp),%eax
  800793:	8b 00                	mov    (%eax),%eax
  800795:	83 e8 04             	sub    $0x4,%eax
  800798:	8b 00                	mov    (%eax),%eax
  80079a:	ba 00 00 00 00       	mov    $0x0,%edx
  80079f:	eb 1c                	jmp    8007bd <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a4:	8b 00                	mov    (%eax),%eax
  8007a6:	8d 50 04             	lea    0x4(%eax),%edx
  8007a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ac:	89 10                	mov    %edx,(%eax)
  8007ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b1:	8b 00                	mov    (%eax),%eax
  8007b3:	83 e8 04             	sub    $0x4,%eax
  8007b6:	8b 00                	mov    (%eax),%eax
  8007b8:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007bd:	5d                   	pop    %ebp
  8007be:	c3                   	ret    

008007bf <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007bf:	55                   	push   %ebp
  8007c0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007c2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007c6:	7e 1c                	jle    8007e4 <getint+0x25>
		return va_arg(*ap, long long);
  8007c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cb:	8b 00                	mov    (%eax),%eax
  8007cd:	8d 50 08             	lea    0x8(%eax),%edx
  8007d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d3:	89 10                	mov    %edx,(%eax)
  8007d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d8:	8b 00                	mov    (%eax),%eax
  8007da:	83 e8 08             	sub    $0x8,%eax
  8007dd:	8b 50 04             	mov    0x4(%eax),%edx
  8007e0:	8b 00                	mov    (%eax),%eax
  8007e2:	eb 38                	jmp    80081c <getint+0x5d>
	else if (lflag)
  8007e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007e8:	74 1a                	je     800804 <getint+0x45>
		return va_arg(*ap, long);
  8007ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ed:	8b 00                	mov    (%eax),%eax
  8007ef:	8d 50 04             	lea    0x4(%eax),%edx
  8007f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f5:	89 10                	mov    %edx,(%eax)
  8007f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fa:	8b 00                	mov    (%eax),%eax
  8007fc:	83 e8 04             	sub    $0x4,%eax
  8007ff:	8b 00                	mov    (%eax),%eax
  800801:	99                   	cltd   
  800802:	eb 18                	jmp    80081c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800804:	8b 45 08             	mov    0x8(%ebp),%eax
  800807:	8b 00                	mov    (%eax),%eax
  800809:	8d 50 04             	lea    0x4(%eax),%edx
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	89 10                	mov    %edx,(%eax)
  800811:	8b 45 08             	mov    0x8(%ebp),%eax
  800814:	8b 00                	mov    (%eax),%eax
  800816:	83 e8 04             	sub    $0x4,%eax
  800819:	8b 00                	mov    (%eax),%eax
  80081b:	99                   	cltd   
}
  80081c:	5d                   	pop    %ebp
  80081d:	c3                   	ret    

0080081e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80081e:	55                   	push   %ebp
  80081f:	89 e5                	mov    %esp,%ebp
  800821:	56                   	push   %esi
  800822:	53                   	push   %ebx
  800823:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800826:	eb 17                	jmp    80083f <vprintfmt+0x21>
			if (ch == '\0')
  800828:	85 db                	test   %ebx,%ebx
  80082a:	0f 84 c1 03 00 00    	je     800bf1 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800830:	83 ec 08             	sub    $0x8,%esp
  800833:	ff 75 0c             	pushl  0xc(%ebp)
  800836:	53                   	push   %ebx
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	ff d0                	call   *%eax
  80083c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80083f:	8b 45 10             	mov    0x10(%ebp),%eax
  800842:	8d 50 01             	lea    0x1(%eax),%edx
  800845:	89 55 10             	mov    %edx,0x10(%ebp)
  800848:	8a 00                	mov    (%eax),%al
  80084a:	0f b6 d8             	movzbl %al,%ebx
  80084d:	83 fb 25             	cmp    $0x25,%ebx
  800850:	75 d6                	jne    800828 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800852:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800856:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80085d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800864:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80086b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800872:	8b 45 10             	mov    0x10(%ebp),%eax
  800875:	8d 50 01             	lea    0x1(%eax),%edx
  800878:	89 55 10             	mov    %edx,0x10(%ebp)
  80087b:	8a 00                	mov    (%eax),%al
  80087d:	0f b6 d8             	movzbl %al,%ebx
  800880:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800883:	83 f8 5b             	cmp    $0x5b,%eax
  800886:	0f 87 3d 03 00 00    	ja     800bc9 <vprintfmt+0x3ab>
  80088c:	8b 04 85 b8 2d 80 00 	mov    0x802db8(,%eax,4),%eax
  800893:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800895:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800899:	eb d7                	jmp    800872 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80089b:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80089f:	eb d1                	jmp    800872 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008a1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008a8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008ab:	89 d0                	mov    %edx,%eax
  8008ad:	c1 e0 02             	shl    $0x2,%eax
  8008b0:	01 d0                	add    %edx,%eax
  8008b2:	01 c0                	add    %eax,%eax
  8008b4:	01 d8                	add    %ebx,%eax
  8008b6:	83 e8 30             	sub    $0x30,%eax
  8008b9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8008bf:	8a 00                	mov    (%eax),%al
  8008c1:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008c4:	83 fb 2f             	cmp    $0x2f,%ebx
  8008c7:	7e 3e                	jle    800907 <vprintfmt+0xe9>
  8008c9:	83 fb 39             	cmp    $0x39,%ebx
  8008cc:	7f 39                	jg     800907 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008ce:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008d1:	eb d5                	jmp    8008a8 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d6:	83 c0 04             	add    $0x4,%eax
  8008d9:	89 45 14             	mov    %eax,0x14(%ebp)
  8008dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8008df:	83 e8 04             	sub    $0x4,%eax
  8008e2:	8b 00                	mov    (%eax),%eax
  8008e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008e7:	eb 1f                	jmp    800908 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008e9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008ed:	79 83                	jns    800872 <vprintfmt+0x54>
				width = 0;
  8008ef:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008f6:	e9 77 ff ff ff       	jmp    800872 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008fb:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800902:	e9 6b ff ff ff       	jmp    800872 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800907:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800908:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80090c:	0f 89 60 ff ff ff    	jns    800872 <vprintfmt+0x54>
				width = precision, precision = -1;
  800912:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800915:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800918:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80091f:	e9 4e ff ff ff       	jmp    800872 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800924:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800927:	e9 46 ff ff ff       	jmp    800872 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80092c:	8b 45 14             	mov    0x14(%ebp),%eax
  80092f:	83 c0 04             	add    $0x4,%eax
  800932:	89 45 14             	mov    %eax,0x14(%ebp)
  800935:	8b 45 14             	mov    0x14(%ebp),%eax
  800938:	83 e8 04             	sub    $0x4,%eax
  80093b:	8b 00                	mov    (%eax),%eax
  80093d:	83 ec 08             	sub    $0x8,%esp
  800940:	ff 75 0c             	pushl  0xc(%ebp)
  800943:	50                   	push   %eax
  800944:	8b 45 08             	mov    0x8(%ebp),%eax
  800947:	ff d0                	call   *%eax
  800949:	83 c4 10             	add    $0x10,%esp
			break;
  80094c:	e9 9b 02 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800951:	8b 45 14             	mov    0x14(%ebp),%eax
  800954:	83 c0 04             	add    $0x4,%eax
  800957:	89 45 14             	mov    %eax,0x14(%ebp)
  80095a:	8b 45 14             	mov    0x14(%ebp),%eax
  80095d:	83 e8 04             	sub    $0x4,%eax
  800960:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800962:	85 db                	test   %ebx,%ebx
  800964:	79 02                	jns    800968 <vprintfmt+0x14a>
				err = -err;
  800966:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800968:	83 fb 64             	cmp    $0x64,%ebx
  80096b:	7f 0b                	jg     800978 <vprintfmt+0x15a>
  80096d:	8b 34 9d 00 2c 80 00 	mov    0x802c00(,%ebx,4),%esi
  800974:	85 f6                	test   %esi,%esi
  800976:	75 19                	jne    800991 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800978:	53                   	push   %ebx
  800979:	68 a5 2d 80 00       	push   $0x802da5
  80097e:	ff 75 0c             	pushl  0xc(%ebp)
  800981:	ff 75 08             	pushl  0x8(%ebp)
  800984:	e8 70 02 00 00       	call   800bf9 <printfmt>
  800989:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80098c:	e9 5b 02 00 00       	jmp    800bec <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800991:	56                   	push   %esi
  800992:	68 ae 2d 80 00       	push   $0x802dae
  800997:	ff 75 0c             	pushl  0xc(%ebp)
  80099a:	ff 75 08             	pushl  0x8(%ebp)
  80099d:	e8 57 02 00 00       	call   800bf9 <printfmt>
  8009a2:	83 c4 10             	add    $0x10,%esp
			break;
  8009a5:	e9 42 02 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ad:	83 c0 04             	add    $0x4,%eax
  8009b0:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b6:	83 e8 04             	sub    $0x4,%eax
  8009b9:	8b 30                	mov    (%eax),%esi
  8009bb:	85 f6                	test   %esi,%esi
  8009bd:	75 05                	jne    8009c4 <vprintfmt+0x1a6>
				p = "(null)";
  8009bf:	be b1 2d 80 00       	mov    $0x802db1,%esi
			if (width > 0 && padc != '-')
  8009c4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c8:	7e 6d                	jle    800a37 <vprintfmt+0x219>
  8009ca:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009ce:	74 67                	je     800a37 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009d3:	83 ec 08             	sub    $0x8,%esp
  8009d6:	50                   	push   %eax
  8009d7:	56                   	push   %esi
  8009d8:	e8 1e 03 00 00       	call   800cfb <strnlen>
  8009dd:	83 c4 10             	add    $0x10,%esp
  8009e0:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009e3:	eb 16                	jmp    8009fb <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009e5:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009e9:	83 ec 08             	sub    $0x8,%esp
  8009ec:	ff 75 0c             	pushl  0xc(%ebp)
  8009ef:	50                   	push   %eax
  8009f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f3:	ff d0                	call   *%eax
  8009f5:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009f8:	ff 4d e4             	decl   -0x1c(%ebp)
  8009fb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ff:	7f e4                	jg     8009e5 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a01:	eb 34                	jmp    800a37 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a03:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a07:	74 1c                	je     800a25 <vprintfmt+0x207>
  800a09:	83 fb 1f             	cmp    $0x1f,%ebx
  800a0c:	7e 05                	jle    800a13 <vprintfmt+0x1f5>
  800a0e:	83 fb 7e             	cmp    $0x7e,%ebx
  800a11:	7e 12                	jle    800a25 <vprintfmt+0x207>
					putch('?', putdat);
  800a13:	83 ec 08             	sub    $0x8,%esp
  800a16:	ff 75 0c             	pushl  0xc(%ebp)
  800a19:	6a 3f                	push   $0x3f
  800a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1e:	ff d0                	call   *%eax
  800a20:	83 c4 10             	add    $0x10,%esp
  800a23:	eb 0f                	jmp    800a34 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a25:	83 ec 08             	sub    $0x8,%esp
  800a28:	ff 75 0c             	pushl  0xc(%ebp)
  800a2b:	53                   	push   %ebx
  800a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2f:	ff d0                	call   *%eax
  800a31:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a34:	ff 4d e4             	decl   -0x1c(%ebp)
  800a37:	89 f0                	mov    %esi,%eax
  800a39:	8d 70 01             	lea    0x1(%eax),%esi
  800a3c:	8a 00                	mov    (%eax),%al
  800a3e:	0f be d8             	movsbl %al,%ebx
  800a41:	85 db                	test   %ebx,%ebx
  800a43:	74 24                	je     800a69 <vprintfmt+0x24b>
  800a45:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a49:	78 b8                	js     800a03 <vprintfmt+0x1e5>
  800a4b:	ff 4d e0             	decl   -0x20(%ebp)
  800a4e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a52:	79 af                	jns    800a03 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a54:	eb 13                	jmp    800a69 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a56:	83 ec 08             	sub    $0x8,%esp
  800a59:	ff 75 0c             	pushl  0xc(%ebp)
  800a5c:	6a 20                	push   $0x20
  800a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a61:	ff d0                	call   *%eax
  800a63:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a66:	ff 4d e4             	decl   -0x1c(%ebp)
  800a69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a6d:	7f e7                	jg     800a56 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a6f:	e9 78 01 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a74:	83 ec 08             	sub    $0x8,%esp
  800a77:	ff 75 e8             	pushl  -0x18(%ebp)
  800a7a:	8d 45 14             	lea    0x14(%ebp),%eax
  800a7d:	50                   	push   %eax
  800a7e:	e8 3c fd ff ff       	call   8007bf <getint>
  800a83:	83 c4 10             	add    $0x10,%esp
  800a86:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a89:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a8f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a92:	85 d2                	test   %edx,%edx
  800a94:	79 23                	jns    800ab9 <vprintfmt+0x29b>
				putch('-', putdat);
  800a96:	83 ec 08             	sub    $0x8,%esp
  800a99:	ff 75 0c             	pushl  0xc(%ebp)
  800a9c:	6a 2d                	push   $0x2d
  800a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa1:	ff d0                	call   *%eax
  800aa3:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800aa6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aac:	f7 d8                	neg    %eax
  800aae:	83 d2 00             	adc    $0x0,%edx
  800ab1:	f7 da                	neg    %edx
  800ab3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ab6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ab9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ac0:	e9 bc 00 00 00       	jmp    800b81 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ac5:	83 ec 08             	sub    $0x8,%esp
  800ac8:	ff 75 e8             	pushl  -0x18(%ebp)
  800acb:	8d 45 14             	lea    0x14(%ebp),%eax
  800ace:	50                   	push   %eax
  800acf:	e8 84 fc ff ff       	call   800758 <getuint>
  800ad4:	83 c4 10             	add    $0x10,%esp
  800ad7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ada:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800add:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ae4:	e9 98 00 00 00       	jmp    800b81 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ae9:	83 ec 08             	sub    $0x8,%esp
  800aec:	ff 75 0c             	pushl  0xc(%ebp)
  800aef:	6a 58                	push   $0x58
  800af1:	8b 45 08             	mov    0x8(%ebp),%eax
  800af4:	ff d0                	call   *%eax
  800af6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800af9:	83 ec 08             	sub    $0x8,%esp
  800afc:	ff 75 0c             	pushl  0xc(%ebp)
  800aff:	6a 58                	push   $0x58
  800b01:	8b 45 08             	mov    0x8(%ebp),%eax
  800b04:	ff d0                	call   *%eax
  800b06:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b09:	83 ec 08             	sub    $0x8,%esp
  800b0c:	ff 75 0c             	pushl  0xc(%ebp)
  800b0f:	6a 58                	push   $0x58
  800b11:	8b 45 08             	mov    0x8(%ebp),%eax
  800b14:	ff d0                	call   *%eax
  800b16:	83 c4 10             	add    $0x10,%esp
			break;
  800b19:	e9 ce 00 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b1e:	83 ec 08             	sub    $0x8,%esp
  800b21:	ff 75 0c             	pushl  0xc(%ebp)
  800b24:	6a 30                	push   $0x30
  800b26:	8b 45 08             	mov    0x8(%ebp),%eax
  800b29:	ff d0                	call   *%eax
  800b2b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b2e:	83 ec 08             	sub    $0x8,%esp
  800b31:	ff 75 0c             	pushl  0xc(%ebp)
  800b34:	6a 78                	push   $0x78
  800b36:	8b 45 08             	mov    0x8(%ebp),%eax
  800b39:	ff d0                	call   *%eax
  800b3b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b41:	83 c0 04             	add    $0x4,%eax
  800b44:	89 45 14             	mov    %eax,0x14(%ebp)
  800b47:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4a:	83 e8 04             	sub    $0x4,%eax
  800b4d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b52:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b59:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b60:	eb 1f                	jmp    800b81 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b62:	83 ec 08             	sub    $0x8,%esp
  800b65:	ff 75 e8             	pushl  -0x18(%ebp)
  800b68:	8d 45 14             	lea    0x14(%ebp),%eax
  800b6b:	50                   	push   %eax
  800b6c:	e8 e7 fb ff ff       	call   800758 <getuint>
  800b71:	83 c4 10             	add    $0x10,%esp
  800b74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b77:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b7a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b81:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b88:	83 ec 04             	sub    $0x4,%esp
  800b8b:	52                   	push   %edx
  800b8c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b8f:	50                   	push   %eax
  800b90:	ff 75 f4             	pushl  -0xc(%ebp)
  800b93:	ff 75 f0             	pushl  -0x10(%ebp)
  800b96:	ff 75 0c             	pushl  0xc(%ebp)
  800b99:	ff 75 08             	pushl  0x8(%ebp)
  800b9c:	e8 00 fb ff ff       	call   8006a1 <printnum>
  800ba1:	83 c4 20             	add    $0x20,%esp
			break;
  800ba4:	eb 46                	jmp    800bec <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ba6:	83 ec 08             	sub    $0x8,%esp
  800ba9:	ff 75 0c             	pushl  0xc(%ebp)
  800bac:	53                   	push   %ebx
  800bad:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb0:	ff d0                	call   *%eax
  800bb2:	83 c4 10             	add    $0x10,%esp
			break;
  800bb5:	eb 35                	jmp    800bec <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bb7:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800bbe:	eb 2c                	jmp    800bec <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bc0:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800bc7:	eb 23                	jmp    800bec <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bc9:	83 ec 08             	sub    $0x8,%esp
  800bcc:	ff 75 0c             	pushl  0xc(%ebp)
  800bcf:	6a 25                	push   $0x25
  800bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd4:	ff d0                	call   *%eax
  800bd6:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bd9:	ff 4d 10             	decl   0x10(%ebp)
  800bdc:	eb 03                	jmp    800be1 <vprintfmt+0x3c3>
  800bde:	ff 4d 10             	decl   0x10(%ebp)
  800be1:	8b 45 10             	mov    0x10(%ebp),%eax
  800be4:	48                   	dec    %eax
  800be5:	8a 00                	mov    (%eax),%al
  800be7:	3c 25                	cmp    $0x25,%al
  800be9:	75 f3                	jne    800bde <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800beb:	90                   	nop
		}
	}
  800bec:	e9 35 fc ff ff       	jmp    800826 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bf1:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bf2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bf5:	5b                   	pop    %ebx
  800bf6:	5e                   	pop    %esi
  800bf7:	5d                   	pop    %ebp
  800bf8:	c3                   	ret    

00800bf9 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bf9:	55                   	push   %ebp
  800bfa:	89 e5                	mov    %esp,%ebp
  800bfc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bff:	8d 45 10             	lea    0x10(%ebp),%eax
  800c02:	83 c0 04             	add    $0x4,%eax
  800c05:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c08:	8b 45 10             	mov    0x10(%ebp),%eax
  800c0b:	ff 75 f4             	pushl  -0xc(%ebp)
  800c0e:	50                   	push   %eax
  800c0f:	ff 75 0c             	pushl  0xc(%ebp)
  800c12:	ff 75 08             	pushl  0x8(%ebp)
  800c15:	e8 04 fc ff ff       	call   80081e <vprintfmt>
  800c1a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c1d:	90                   	nop
  800c1e:	c9                   	leave  
  800c1f:	c3                   	ret    

00800c20 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c20:	55                   	push   %ebp
  800c21:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c26:	8b 40 08             	mov    0x8(%eax),%eax
  800c29:	8d 50 01             	lea    0x1(%eax),%edx
  800c2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c32:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c35:	8b 10                	mov    (%eax),%edx
  800c37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3a:	8b 40 04             	mov    0x4(%eax),%eax
  800c3d:	39 c2                	cmp    %eax,%edx
  800c3f:	73 12                	jae    800c53 <sprintputch+0x33>
		*b->buf++ = ch;
  800c41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c44:	8b 00                	mov    (%eax),%eax
  800c46:	8d 48 01             	lea    0x1(%eax),%ecx
  800c49:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4c:	89 0a                	mov    %ecx,(%edx)
  800c4e:	8b 55 08             	mov    0x8(%ebp),%edx
  800c51:	88 10                	mov    %dl,(%eax)
}
  800c53:	90                   	nop
  800c54:	5d                   	pop    %ebp
  800c55:	c3                   	ret    

00800c56 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c56:	55                   	push   %ebp
  800c57:	89 e5                	mov    %esp,%ebp
  800c59:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c62:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c65:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c68:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6b:	01 d0                	add    %edx,%eax
  800c6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c70:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c77:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c7b:	74 06                	je     800c83 <vsnprintf+0x2d>
  800c7d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c81:	7f 07                	jg     800c8a <vsnprintf+0x34>
		return -E_INVAL;
  800c83:	b8 03 00 00 00       	mov    $0x3,%eax
  800c88:	eb 20                	jmp    800caa <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c8a:	ff 75 14             	pushl  0x14(%ebp)
  800c8d:	ff 75 10             	pushl  0x10(%ebp)
  800c90:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c93:	50                   	push   %eax
  800c94:	68 20 0c 80 00       	push   $0x800c20
  800c99:	e8 80 fb ff ff       	call   80081e <vprintfmt>
  800c9e:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ca1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ca4:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ca7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800caa:	c9                   	leave  
  800cab:	c3                   	ret    

00800cac <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cac:	55                   	push   %ebp
  800cad:	89 e5                	mov    %esp,%ebp
  800caf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cb2:	8d 45 10             	lea    0x10(%ebp),%eax
  800cb5:	83 c0 04             	add    $0x4,%eax
  800cb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800cbe:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc1:	50                   	push   %eax
  800cc2:	ff 75 0c             	pushl  0xc(%ebp)
  800cc5:	ff 75 08             	pushl  0x8(%ebp)
  800cc8:	e8 89 ff ff ff       	call   800c56 <vsnprintf>
  800ccd:	83 c4 10             	add    $0x10,%esp
  800cd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd6:	c9                   	leave  
  800cd7:	c3                   	ret    

00800cd8 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cd8:	55                   	push   %ebp
  800cd9:	89 e5                	mov    %esp,%ebp
  800cdb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cde:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ce5:	eb 06                	jmp    800ced <strlen+0x15>
		n++;
  800ce7:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800cea:	ff 45 08             	incl   0x8(%ebp)
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	8a 00                	mov    (%eax),%al
  800cf2:	84 c0                	test   %al,%al
  800cf4:	75 f1                	jne    800ce7 <strlen+0xf>
		n++;
	return n;
  800cf6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cf9:	c9                   	leave  
  800cfa:	c3                   	ret    

00800cfb <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cfb:	55                   	push   %ebp
  800cfc:	89 e5                	mov    %esp,%ebp
  800cfe:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d01:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d08:	eb 09                	jmp    800d13 <strnlen+0x18>
		n++;
  800d0a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d0d:	ff 45 08             	incl   0x8(%ebp)
  800d10:	ff 4d 0c             	decl   0xc(%ebp)
  800d13:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d17:	74 09                	je     800d22 <strnlen+0x27>
  800d19:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1c:	8a 00                	mov    (%eax),%al
  800d1e:	84 c0                	test   %al,%al
  800d20:	75 e8                	jne    800d0a <strnlen+0xf>
		n++;
	return n;
  800d22:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d25:	c9                   	leave  
  800d26:	c3                   	ret    

00800d27 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d27:	55                   	push   %ebp
  800d28:	89 e5                	mov    %esp,%ebp
  800d2a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d30:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d33:	90                   	nop
  800d34:	8b 45 08             	mov    0x8(%ebp),%eax
  800d37:	8d 50 01             	lea    0x1(%eax),%edx
  800d3a:	89 55 08             	mov    %edx,0x8(%ebp)
  800d3d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d40:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d43:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d46:	8a 12                	mov    (%edx),%dl
  800d48:	88 10                	mov    %dl,(%eax)
  800d4a:	8a 00                	mov    (%eax),%al
  800d4c:	84 c0                	test   %al,%al
  800d4e:	75 e4                	jne    800d34 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d50:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d53:	c9                   	leave  
  800d54:	c3                   	ret    

00800d55 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d55:	55                   	push   %ebp
  800d56:	89 e5                	mov    %esp,%ebp
  800d58:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d61:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d68:	eb 1f                	jmp    800d89 <strncpy+0x34>
		*dst++ = *src;
  800d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6d:	8d 50 01             	lea    0x1(%eax),%edx
  800d70:	89 55 08             	mov    %edx,0x8(%ebp)
  800d73:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d76:	8a 12                	mov    (%edx),%dl
  800d78:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7d:	8a 00                	mov    (%eax),%al
  800d7f:	84 c0                	test   %al,%al
  800d81:	74 03                	je     800d86 <strncpy+0x31>
			src++;
  800d83:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d86:	ff 45 fc             	incl   -0x4(%ebp)
  800d89:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8c:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d8f:	72 d9                	jb     800d6a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d91:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d94:	c9                   	leave  
  800d95:	c3                   	ret    

00800d96 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d96:	55                   	push   %ebp
  800d97:	89 e5                	mov    %esp,%ebp
  800d99:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800da2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da6:	74 30                	je     800dd8 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800da8:	eb 16                	jmp    800dc0 <strlcpy+0x2a>
			*dst++ = *src++;
  800daa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dad:	8d 50 01             	lea    0x1(%eax),%edx
  800db0:	89 55 08             	mov    %edx,0x8(%ebp)
  800db3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dbc:	8a 12                	mov    (%edx),%dl
  800dbe:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dc0:	ff 4d 10             	decl   0x10(%ebp)
  800dc3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dc7:	74 09                	je     800dd2 <strlcpy+0x3c>
  800dc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcc:	8a 00                	mov    (%eax),%al
  800dce:	84 c0                	test   %al,%al
  800dd0:	75 d8                	jne    800daa <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dd8:	8b 55 08             	mov    0x8(%ebp),%edx
  800ddb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dde:	29 c2                	sub    %eax,%edx
  800de0:	89 d0                	mov    %edx,%eax
}
  800de2:	c9                   	leave  
  800de3:	c3                   	ret    

00800de4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800de4:	55                   	push   %ebp
  800de5:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800de7:	eb 06                	jmp    800def <strcmp+0xb>
		p++, q++;
  800de9:	ff 45 08             	incl   0x8(%ebp)
  800dec:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	8a 00                	mov    (%eax),%al
  800df4:	84 c0                	test   %al,%al
  800df6:	74 0e                	je     800e06 <strcmp+0x22>
  800df8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfb:	8a 10                	mov    (%eax),%dl
  800dfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e00:	8a 00                	mov    (%eax),%al
  800e02:	38 c2                	cmp    %al,%dl
  800e04:	74 e3                	je     800de9 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e06:	8b 45 08             	mov    0x8(%ebp),%eax
  800e09:	8a 00                	mov    (%eax),%al
  800e0b:	0f b6 d0             	movzbl %al,%edx
  800e0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e11:	8a 00                	mov    (%eax),%al
  800e13:	0f b6 c0             	movzbl %al,%eax
  800e16:	29 c2                	sub    %eax,%edx
  800e18:	89 d0                	mov    %edx,%eax
}
  800e1a:	5d                   	pop    %ebp
  800e1b:	c3                   	ret    

00800e1c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e1c:	55                   	push   %ebp
  800e1d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e1f:	eb 09                	jmp    800e2a <strncmp+0xe>
		n--, p++, q++;
  800e21:	ff 4d 10             	decl   0x10(%ebp)
  800e24:	ff 45 08             	incl   0x8(%ebp)
  800e27:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e2a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e2e:	74 17                	je     800e47 <strncmp+0x2b>
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	8a 00                	mov    (%eax),%al
  800e35:	84 c0                	test   %al,%al
  800e37:	74 0e                	je     800e47 <strncmp+0x2b>
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	8a 10                	mov    (%eax),%dl
  800e3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e41:	8a 00                	mov    (%eax),%al
  800e43:	38 c2                	cmp    %al,%dl
  800e45:	74 da                	je     800e21 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e47:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e4b:	75 07                	jne    800e54 <strncmp+0x38>
		return 0;
  800e4d:	b8 00 00 00 00       	mov    $0x0,%eax
  800e52:	eb 14                	jmp    800e68 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	8a 00                	mov    (%eax),%al
  800e59:	0f b6 d0             	movzbl %al,%edx
  800e5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5f:	8a 00                	mov    (%eax),%al
  800e61:	0f b6 c0             	movzbl %al,%eax
  800e64:	29 c2                	sub    %eax,%edx
  800e66:	89 d0                	mov    %edx,%eax
}
  800e68:	5d                   	pop    %ebp
  800e69:	c3                   	ret    

00800e6a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e6a:	55                   	push   %ebp
  800e6b:	89 e5                	mov    %esp,%ebp
  800e6d:	83 ec 04             	sub    $0x4,%esp
  800e70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e73:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e76:	eb 12                	jmp    800e8a <strchr+0x20>
		if (*s == c)
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	8a 00                	mov    (%eax),%al
  800e7d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e80:	75 05                	jne    800e87 <strchr+0x1d>
			return (char *) s;
  800e82:	8b 45 08             	mov    0x8(%ebp),%eax
  800e85:	eb 11                	jmp    800e98 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e87:	ff 45 08             	incl   0x8(%ebp)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8a 00                	mov    (%eax),%al
  800e8f:	84 c0                	test   %al,%al
  800e91:	75 e5                	jne    800e78 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e93:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e98:	c9                   	leave  
  800e99:	c3                   	ret    

00800e9a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e9a:	55                   	push   %ebp
  800e9b:	89 e5                	mov    %esp,%ebp
  800e9d:	83 ec 04             	sub    $0x4,%esp
  800ea0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ea6:	eb 0d                	jmp    800eb5 <strfind+0x1b>
		if (*s == c)
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	8a 00                	mov    (%eax),%al
  800ead:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eb0:	74 0e                	je     800ec0 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800eb2:	ff 45 08             	incl   0x8(%ebp)
  800eb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb8:	8a 00                	mov    (%eax),%al
  800eba:	84 c0                	test   %al,%al
  800ebc:	75 ea                	jne    800ea8 <strfind+0xe>
  800ebe:	eb 01                	jmp    800ec1 <strfind+0x27>
		if (*s == c)
			break;
  800ec0:	90                   	nop
	return (char *) s;
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ec4:	c9                   	leave  
  800ec5:	c3                   	ret    

00800ec6 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ec6:	55                   	push   %ebp
  800ec7:	89 e5                	mov    %esp,%ebp
  800ec9:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ecc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ed2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ed6:	76 63                	jbe    800f3b <memset+0x75>
		uint64 data_block = c;
  800ed8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edb:	99                   	cltd   
  800edc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800edf:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ee2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ee5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ee8:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800eec:	c1 e0 08             	shl    $0x8,%eax
  800eef:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ef5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ef8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800efb:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800eff:	c1 e0 10             	shl    $0x10,%eax
  800f02:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f05:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0e:	89 c2                	mov    %eax,%edx
  800f10:	b8 00 00 00 00       	mov    $0x0,%eax
  800f15:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f18:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f1b:	eb 18                	jmp    800f35 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f1d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f20:	8d 41 08             	lea    0x8(%ecx),%eax
  800f23:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f29:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f2c:	89 01                	mov    %eax,(%ecx)
  800f2e:	89 51 04             	mov    %edx,0x4(%ecx)
  800f31:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f35:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f39:	77 e2                	ja     800f1d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f3b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3f:	74 23                	je     800f64 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f41:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f44:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f47:	eb 0e                	jmp    800f57 <memset+0x91>
			*p8++ = (uint8)c;
  800f49:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f4c:	8d 50 01             	lea    0x1(%eax),%edx
  800f4f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f52:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f55:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f57:	8b 45 10             	mov    0x10(%ebp),%eax
  800f5a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f5d:	89 55 10             	mov    %edx,0x10(%ebp)
  800f60:	85 c0                	test   %eax,%eax
  800f62:	75 e5                	jne    800f49 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f64:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f67:	c9                   	leave  
  800f68:	c3                   	ret    

00800f69 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f69:	55                   	push   %ebp
  800f6a:	89 e5                	mov    %esp,%ebp
  800f6c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f72:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f7b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f7f:	76 24                	jbe    800fa5 <memcpy+0x3c>
		while(n >= 8){
  800f81:	eb 1c                	jmp    800f9f <memcpy+0x36>
			*d64 = *s64;
  800f83:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f86:	8b 50 04             	mov    0x4(%eax),%edx
  800f89:	8b 00                	mov    (%eax),%eax
  800f8b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f8e:	89 01                	mov    %eax,(%ecx)
  800f90:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f93:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f97:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f9b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f9f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa3:	77 de                	ja     800f83 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fa5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa9:	74 31                	je     800fdc <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fae:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fb1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fb7:	eb 16                	jmp    800fcf <memcpy+0x66>
			*d8++ = *s8++;
  800fb9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fbc:	8d 50 01             	lea    0x1(%eax),%edx
  800fbf:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc8:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fcb:	8a 12                	mov    (%edx),%dl
  800fcd:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fcf:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fd5:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd8:	85 c0                	test   %eax,%eax
  800fda:	75 dd                	jne    800fb9 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fdf:	c9                   	leave  
  800fe0:	c3                   	ret    

00800fe1 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fe1:	55                   	push   %ebp
  800fe2:	89 e5                	mov    %esp,%ebp
  800fe4:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fe7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800ff3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ff9:	73 50                	jae    80104b <memmove+0x6a>
  800ffb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ffe:	8b 45 10             	mov    0x10(%ebp),%eax
  801001:	01 d0                	add    %edx,%eax
  801003:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801006:	76 43                	jbe    80104b <memmove+0x6a>
		s += n;
  801008:	8b 45 10             	mov    0x10(%ebp),%eax
  80100b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80100e:	8b 45 10             	mov    0x10(%ebp),%eax
  801011:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801014:	eb 10                	jmp    801026 <memmove+0x45>
			*--d = *--s;
  801016:	ff 4d f8             	decl   -0x8(%ebp)
  801019:	ff 4d fc             	decl   -0x4(%ebp)
  80101c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101f:	8a 10                	mov    (%eax),%dl
  801021:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801024:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801026:	8b 45 10             	mov    0x10(%ebp),%eax
  801029:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102c:	89 55 10             	mov    %edx,0x10(%ebp)
  80102f:	85 c0                	test   %eax,%eax
  801031:	75 e3                	jne    801016 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801033:	eb 23                	jmp    801058 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801035:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801038:	8d 50 01             	lea    0x1(%eax),%edx
  80103b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80103e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801041:	8d 4a 01             	lea    0x1(%edx),%ecx
  801044:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801047:	8a 12                	mov    (%edx),%dl
  801049:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80104b:	8b 45 10             	mov    0x10(%ebp),%eax
  80104e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801051:	89 55 10             	mov    %edx,0x10(%ebp)
  801054:	85 c0                	test   %eax,%eax
  801056:	75 dd                	jne    801035 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801058:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105b:	c9                   	leave  
  80105c:	c3                   	ret    

0080105d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80105d:	55                   	push   %ebp
  80105e:	89 e5                	mov    %esp,%ebp
  801060:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801063:	8b 45 08             	mov    0x8(%ebp),%eax
  801066:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801069:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80106f:	eb 2a                	jmp    80109b <memcmp+0x3e>
		if (*s1 != *s2)
  801071:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801074:	8a 10                	mov    (%eax),%dl
  801076:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801079:	8a 00                	mov    (%eax),%al
  80107b:	38 c2                	cmp    %al,%dl
  80107d:	74 16                	je     801095 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80107f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801082:	8a 00                	mov    (%eax),%al
  801084:	0f b6 d0             	movzbl %al,%edx
  801087:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108a:	8a 00                	mov    (%eax),%al
  80108c:	0f b6 c0             	movzbl %al,%eax
  80108f:	29 c2                	sub    %eax,%edx
  801091:	89 d0                	mov    %edx,%eax
  801093:	eb 18                	jmp    8010ad <memcmp+0x50>
		s1++, s2++;
  801095:	ff 45 fc             	incl   -0x4(%ebp)
  801098:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80109b:	8b 45 10             	mov    0x10(%ebp),%eax
  80109e:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a4:	85 c0                	test   %eax,%eax
  8010a6:	75 c9                	jne    801071 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010a8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ad:	c9                   	leave  
  8010ae:	c3                   	ret    

008010af <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010af:	55                   	push   %ebp
  8010b0:	89 e5                	mov    %esp,%ebp
  8010b2:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8010b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010bb:	01 d0                	add    %edx,%eax
  8010bd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010c0:	eb 15                	jmp    8010d7 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c5:	8a 00                	mov    (%eax),%al
  8010c7:	0f b6 d0             	movzbl %al,%edx
  8010ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cd:	0f b6 c0             	movzbl %al,%eax
  8010d0:	39 c2                	cmp    %eax,%edx
  8010d2:	74 0d                	je     8010e1 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010d4:	ff 45 08             	incl   0x8(%ebp)
  8010d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010da:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010dd:	72 e3                	jb     8010c2 <memfind+0x13>
  8010df:	eb 01                	jmp    8010e2 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010e1:	90                   	nop
	return (void *) s;
  8010e2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e5:	c9                   	leave  
  8010e6:	c3                   	ret    

008010e7 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010e7:	55                   	push   %ebp
  8010e8:	89 e5                	mov    %esp,%ebp
  8010ea:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010f4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010fb:	eb 03                	jmp    801100 <strtol+0x19>
		s++;
  8010fd:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801100:	8b 45 08             	mov    0x8(%ebp),%eax
  801103:	8a 00                	mov    (%eax),%al
  801105:	3c 20                	cmp    $0x20,%al
  801107:	74 f4                	je     8010fd <strtol+0x16>
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	8a 00                	mov    (%eax),%al
  80110e:	3c 09                	cmp    $0x9,%al
  801110:	74 eb                	je     8010fd <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
  801115:	8a 00                	mov    (%eax),%al
  801117:	3c 2b                	cmp    $0x2b,%al
  801119:	75 05                	jne    801120 <strtol+0x39>
		s++;
  80111b:	ff 45 08             	incl   0x8(%ebp)
  80111e:	eb 13                	jmp    801133 <strtol+0x4c>
	else if (*s == '-')
  801120:	8b 45 08             	mov    0x8(%ebp),%eax
  801123:	8a 00                	mov    (%eax),%al
  801125:	3c 2d                	cmp    $0x2d,%al
  801127:	75 0a                	jne    801133 <strtol+0x4c>
		s++, neg = 1;
  801129:	ff 45 08             	incl   0x8(%ebp)
  80112c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801133:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801137:	74 06                	je     80113f <strtol+0x58>
  801139:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80113d:	75 20                	jne    80115f <strtol+0x78>
  80113f:	8b 45 08             	mov    0x8(%ebp),%eax
  801142:	8a 00                	mov    (%eax),%al
  801144:	3c 30                	cmp    $0x30,%al
  801146:	75 17                	jne    80115f <strtol+0x78>
  801148:	8b 45 08             	mov    0x8(%ebp),%eax
  80114b:	40                   	inc    %eax
  80114c:	8a 00                	mov    (%eax),%al
  80114e:	3c 78                	cmp    $0x78,%al
  801150:	75 0d                	jne    80115f <strtol+0x78>
		s += 2, base = 16;
  801152:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801156:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80115d:	eb 28                	jmp    801187 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80115f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801163:	75 15                	jne    80117a <strtol+0x93>
  801165:	8b 45 08             	mov    0x8(%ebp),%eax
  801168:	8a 00                	mov    (%eax),%al
  80116a:	3c 30                	cmp    $0x30,%al
  80116c:	75 0c                	jne    80117a <strtol+0x93>
		s++, base = 8;
  80116e:	ff 45 08             	incl   0x8(%ebp)
  801171:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801178:	eb 0d                	jmp    801187 <strtol+0xa0>
	else if (base == 0)
  80117a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80117e:	75 07                	jne    801187 <strtol+0xa0>
		base = 10;
  801180:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	3c 2f                	cmp    $0x2f,%al
  80118e:	7e 19                	jle    8011a9 <strtol+0xc2>
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	8a 00                	mov    (%eax),%al
  801195:	3c 39                	cmp    $0x39,%al
  801197:	7f 10                	jg     8011a9 <strtol+0xc2>
			dig = *s - '0';
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
  80119c:	8a 00                	mov    (%eax),%al
  80119e:	0f be c0             	movsbl %al,%eax
  8011a1:	83 e8 30             	sub    $0x30,%eax
  8011a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011a7:	eb 42                	jmp    8011eb <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ac:	8a 00                	mov    (%eax),%al
  8011ae:	3c 60                	cmp    $0x60,%al
  8011b0:	7e 19                	jle    8011cb <strtol+0xe4>
  8011b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b5:	8a 00                	mov    (%eax),%al
  8011b7:	3c 7a                	cmp    $0x7a,%al
  8011b9:	7f 10                	jg     8011cb <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011be:	8a 00                	mov    (%eax),%al
  8011c0:	0f be c0             	movsbl %al,%eax
  8011c3:	83 e8 57             	sub    $0x57,%eax
  8011c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011c9:	eb 20                	jmp    8011eb <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	3c 40                	cmp    $0x40,%al
  8011d2:	7e 39                	jle    80120d <strtol+0x126>
  8011d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d7:	8a 00                	mov    (%eax),%al
  8011d9:	3c 5a                	cmp    $0x5a,%al
  8011db:	7f 30                	jg     80120d <strtol+0x126>
			dig = *s - 'A' + 10;
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	0f be c0             	movsbl %al,%eax
  8011e5:	83 e8 37             	sub    $0x37,%eax
  8011e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011ee:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011f1:	7d 19                	jge    80120c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011f3:	ff 45 08             	incl   0x8(%ebp)
  8011f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f9:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011fd:	89 c2                	mov    %eax,%edx
  8011ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801202:	01 d0                	add    %edx,%eax
  801204:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801207:	e9 7b ff ff ff       	jmp    801187 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80120c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80120d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801211:	74 08                	je     80121b <strtol+0x134>
		*endptr = (char *) s;
  801213:	8b 45 0c             	mov    0xc(%ebp),%eax
  801216:	8b 55 08             	mov    0x8(%ebp),%edx
  801219:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80121b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80121f:	74 07                	je     801228 <strtol+0x141>
  801221:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801224:	f7 d8                	neg    %eax
  801226:	eb 03                	jmp    80122b <strtol+0x144>
  801228:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80122b:	c9                   	leave  
  80122c:	c3                   	ret    

0080122d <ltostr>:

void
ltostr(long value, char *str)
{
  80122d:	55                   	push   %ebp
  80122e:	89 e5                	mov    %esp,%ebp
  801230:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801233:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80123a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801241:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801245:	79 13                	jns    80125a <ltostr+0x2d>
	{
		neg = 1;
  801247:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80124e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801251:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801254:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801257:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801262:	99                   	cltd   
  801263:	f7 f9                	idiv   %ecx
  801265:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801268:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126b:	8d 50 01             	lea    0x1(%eax),%edx
  80126e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801271:	89 c2                	mov    %eax,%edx
  801273:	8b 45 0c             	mov    0xc(%ebp),%eax
  801276:	01 d0                	add    %edx,%eax
  801278:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80127b:	83 c2 30             	add    $0x30,%edx
  80127e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801280:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801283:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801288:	f7 e9                	imul   %ecx
  80128a:	c1 fa 02             	sar    $0x2,%edx
  80128d:	89 c8                	mov    %ecx,%eax
  80128f:	c1 f8 1f             	sar    $0x1f,%eax
  801292:	29 c2                	sub    %eax,%edx
  801294:	89 d0                	mov    %edx,%eax
  801296:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801299:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129d:	75 bb                	jne    80125a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80129f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a9:	48                   	dec    %eax
  8012aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ad:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012b1:	74 3d                	je     8012f0 <ltostr+0xc3>
		start = 1 ;
  8012b3:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012ba:	eb 34                	jmp    8012f0 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	01 d0                	add    %edx,%eax
  8012c4:	8a 00                	mov    (%eax),%al
  8012c6:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012c9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	01 c2                	add    %eax,%edx
  8012d1:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d7:	01 c8                	add    %ecx,%eax
  8012d9:	8a 00                	mov    (%eax),%al
  8012db:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012dd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e3:	01 c2                	add    %eax,%edx
  8012e5:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012e8:	88 02                	mov    %al,(%edx)
		start++ ;
  8012ea:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012ed:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012f3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012f6:	7c c4                	jl     8012bc <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012f8:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fe:	01 d0                	add    %edx,%eax
  801300:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801303:	90                   	nop
  801304:	c9                   	leave  
  801305:	c3                   	ret    

00801306 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801306:	55                   	push   %ebp
  801307:	89 e5                	mov    %esp,%ebp
  801309:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80130c:	ff 75 08             	pushl  0x8(%ebp)
  80130f:	e8 c4 f9 ff ff       	call   800cd8 <strlen>
  801314:	83 c4 04             	add    $0x4,%esp
  801317:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80131a:	ff 75 0c             	pushl  0xc(%ebp)
  80131d:	e8 b6 f9 ff ff       	call   800cd8 <strlen>
  801322:	83 c4 04             	add    $0x4,%esp
  801325:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801328:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80132f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801336:	eb 17                	jmp    80134f <strcconcat+0x49>
		final[s] = str1[s] ;
  801338:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133b:	8b 45 10             	mov    0x10(%ebp),%eax
  80133e:	01 c2                	add    %eax,%edx
  801340:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801343:	8b 45 08             	mov    0x8(%ebp),%eax
  801346:	01 c8                	add    %ecx,%eax
  801348:	8a 00                	mov    (%eax),%al
  80134a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80134c:	ff 45 fc             	incl   -0x4(%ebp)
  80134f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801352:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801355:	7c e1                	jl     801338 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801357:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80135e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801365:	eb 1f                	jmp    801386 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801367:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80136a:	8d 50 01             	lea    0x1(%eax),%edx
  80136d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801370:	89 c2                	mov    %eax,%edx
  801372:	8b 45 10             	mov    0x10(%ebp),%eax
  801375:	01 c2                	add    %eax,%edx
  801377:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80137a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137d:	01 c8                	add    %ecx,%eax
  80137f:	8a 00                	mov    (%eax),%al
  801381:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801383:	ff 45 f8             	incl   -0x8(%ebp)
  801386:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801389:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80138c:	7c d9                	jl     801367 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80138e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801391:	8b 45 10             	mov    0x10(%ebp),%eax
  801394:	01 d0                	add    %edx,%eax
  801396:	c6 00 00             	movb   $0x0,(%eax)
}
  801399:	90                   	nop
  80139a:	c9                   	leave  
  80139b:	c3                   	ret    

0080139c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80139f:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ab:	8b 00                	mov    (%eax),%eax
  8013ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b7:	01 d0                	add    %edx,%eax
  8013b9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013bf:	eb 0c                	jmp    8013cd <strsplit+0x31>
			*string++ = 0;
  8013c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c4:	8d 50 01             	lea    0x1(%eax),%edx
  8013c7:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ca:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	84 c0                	test   %al,%al
  8013d4:	74 18                	je     8013ee <strsplit+0x52>
  8013d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d9:	8a 00                	mov    (%eax),%al
  8013db:	0f be c0             	movsbl %al,%eax
  8013de:	50                   	push   %eax
  8013df:	ff 75 0c             	pushl  0xc(%ebp)
  8013e2:	e8 83 fa ff ff       	call   800e6a <strchr>
  8013e7:	83 c4 08             	add    $0x8,%esp
  8013ea:	85 c0                	test   %eax,%eax
  8013ec:	75 d3                	jne    8013c1 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f1:	8a 00                	mov    (%eax),%al
  8013f3:	84 c0                	test   %al,%al
  8013f5:	74 5a                	je     801451 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8013fa:	8b 00                	mov    (%eax),%eax
  8013fc:	83 f8 0f             	cmp    $0xf,%eax
  8013ff:	75 07                	jne    801408 <strsplit+0x6c>
		{
			return 0;
  801401:	b8 00 00 00 00       	mov    $0x0,%eax
  801406:	eb 66                	jmp    80146e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801408:	8b 45 14             	mov    0x14(%ebp),%eax
  80140b:	8b 00                	mov    (%eax),%eax
  80140d:	8d 48 01             	lea    0x1(%eax),%ecx
  801410:	8b 55 14             	mov    0x14(%ebp),%edx
  801413:	89 0a                	mov    %ecx,(%edx)
  801415:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80141c:	8b 45 10             	mov    0x10(%ebp),%eax
  80141f:	01 c2                	add    %eax,%edx
  801421:	8b 45 08             	mov    0x8(%ebp),%eax
  801424:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801426:	eb 03                	jmp    80142b <strsplit+0x8f>
			string++;
  801428:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80142b:	8b 45 08             	mov    0x8(%ebp),%eax
  80142e:	8a 00                	mov    (%eax),%al
  801430:	84 c0                	test   %al,%al
  801432:	74 8b                	je     8013bf <strsplit+0x23>
  801434:	8b 45 08             	mov    0x8(%ebp),%eax
  801437:	8a 00                	mov    (%eax),%al
  801439:	0f be c0             	movsbl %al,%eax
  80143c:	50                   	push   %eax
  80143d:	ff 75 0c             	pushl  0xc(%ebp)
  801440:	e8 25 fa ff ff       	call   800e6a <strchr>
  801445:	83 c4 08             	add    $0x8,%esp
  801448:	85 c0                	test   %eax,%eax
  80144a:	74 dc                	je     801428 <strsplit+0x8c>
			string++;
	}
  80144c:	e9 6e ff ff ff       	jmp    8013bf <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801451:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801452:	8b 45 14             	mov    0x14(%ebp),%eax
  801455:	8b 00                	mov    (%eax),%eax
  801457:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145e:	8b 45 10             	mov    0x10(%ebp),%eax
  801461:	01 d0                	add    %edx,%eax
  801463:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801469:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80146e:	c9                   	leave  
  80146f:	c3                   	ret    

00801470 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801470:	55                   	push   %ebp
  801471:	89 e5                	mov    %esp,%ebp
  801473:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801476:	8b 45 08             	mov    0x8(%ebp),%eax
  801479:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80147c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801483:	eb 4a                	jmp    8014cf <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801485:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801488:	8b 45 08             	mov    0x8(%ebp),%eax
  80148b:	01 c2                	add    %eax,%edx
  80148d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801490:	8b 45 0c             	mov    0xc(%ebp),%eax
  801493:	01 c8                	add    %ecx,%eax
  801495:	8a 00                	mov    (%eax),%al
  801497:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801499:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80149c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149f:	01 d0                	add    %edx,%eax
  8014a1:	8a 00                	mov    (%eax),%al
  8014a3:	3c 40                	cmp    $0x40,%al
  8014a5:	7e 25                	jle    8014cc <str2lower+0x5c>
  8014a7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ad:	01 d0                	add    %edx,%eax
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	3c 5a                	cmp    $0x5a,%al
  8014b3:	7f 17                	jg     8014cc <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014b5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bb:	01 d0                	add    %edx,%eax
  8014bd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014c0:	8b 55 08             	mov    0x8(%ebp),%edx
  8014c3:	01 ca                	add    %ecx,%edx
  8014c5:	8a 12                	mov    (%edx),%dl
  8014c7:	83 c2 20             	add    $0x20,%edx
  8014ca:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014cc:	ff 45 fc             	incl   -0x4(%ebp)
  8014cf:	ff 75 0c             	pushl  0xc(%ebp)
  8014d2:	e8 01 f8 ff ff       	call   800cd8 <strlen>
  8014d7:	83 c4 04             	add    $0x4,%esp
  8014da:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014dd:	7f a6                	jg     801485 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014df:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014e2:	c9                   	leave  
  8014e3:	c3                   	ret    

008014e4 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8014e4:	55                   	push   %ebp
  8014e5:	89 e5                	mov    %esp,%ebp
  8014e7:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8014ea:	a1 08 40 80 00       	mov    0x804008,%eax
  8014ef:	85 c0                	test   %eax,%eax
  8014f1:	74 2d                	je     801520 <uheap_init+0x3c>
	{
		buddy_init();
  8014f3:	e8 87 06 00 00       	call   801b7f <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f8:	e8 31 05 00 00       	call   801a2e <sys_get_uheap_strategy>
  8014fd:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801502:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801509:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80150c:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801513:	00 00 80 
		__firstTimeFlag = 0;
  801516:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  80151d:	00 00 00 
	}
}
  801520:	90                   	nop
  801521:	c9                   	leave  
  801522:	c3                   	ret    

00801523 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801523:	55                   	push   %ebp
  801524:	89 e5                	mov    %esp,%ebp
  801526:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801529:	83 ec 04             	sub    $0x4,%esp
  80152c:	68 28 2f 80 00       	push   $0x802f28
  801531:	6a 25                	push   $0x25
  801533:	68 59 2f 80 00       	push   $0x802f59
  801538:	e8 5a 0f 00 00       	call   802497 <_panic>

0080153d <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80153d:	55                   	push   %ebp
  80153e:	89 e5                	mov    %esp,%ebp
  801540:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801543:	83 ec 04             	sub    $0x4,%esp
  801546:	68 68 2f 80 00       	push   $0x802f68
  80154b:	6a 2f                	push   $0x2f
  80154d:	68 59 2f 80 00       	push   $0x802f59
  801552:	e8 40 0f 00 00       	call   802497 <_panic>

00801557 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801557:	55                   	push   %ebp
  801558:	89 e5                	mov    %esp,%ebp
  80155a:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80155d:	e8 82 ff ff ff       	call   8014e4 <uheap_init>
	if (size == 0) return NULL ;
  801562:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801566:	75 07                	jne    80156f <malloc+0x18>
  801568:	b8 00 00 00 00       	mov    $0x0,%eax
  80156d:	eb 14                	jmp    801583 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  80156f:	83 ec 04             	sub    $0x4,%esp
  801572:	68 9c 2f 80 00       	push   $0x802f9c
  801577:	6a 43                	push   $0x43
  801579:	68 59 2f 80 00       	push   $0x802f59
  80157e:	e8 14 0f 00 00       	call   802497 <_panic>
}
  801583:	c9                   	leave  
  801584:	c3                   	ret    

00801585 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801585:	55                   	push   %ebp
  801586:	89 e5                	mov    %esp,%ebp
  801588:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  80158b:	83 ec 04             	sub    $0x4,%esp
  80158e:	68 c4 2f 80 00       	push   $0x802fc4
  801593:	6a 4e                	push   $0x4e
  801595:	68 59 2f 80 00       	push   $0x802f59
  80159a:	e8 f8 0e 00 00       	call   802497 <_panic>

0080159f <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80159f:	55                   	push   %ebp
  8015a0:	89 e5                	mov    %esp,%ebp
  8015a2:	83 ec 18             	sub    $0x18,%esp
  8015a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a8:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8015ab:	e8 34 ff ff ff       	call   8014e4 <uheap_init>
	if (size == 0) return NULL ;
  8015b0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8015b4:	75 07                	jne    8015bd <smalloc+0x1e>
  8015b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8015bb:	eb 14                	jmp    8015d1 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8015bd:	83 ec 04             	sub    $0x4,%esp
  8015c0:	68 e8 2f 80 00       	push   $0x802fe8
  8015c5:	6a 5f                	push   $0x5f
  8015c7:	68 59 2f 80 00       	push   $0x802f59
  8015cc:	e8 c6 0e 00 00       	call   802497 <_panic>
}
  8015d1:	c9                   	leave  
  8015d2:	c3                   	ret    

008015d3 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8015d3:	55                   	push   %ebp
  8015d4:	89 e5                	mov    %esp,%ebp
  8015d6:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8015d9:	e8 06 ff ff ff       	call   8014e4 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8015de:	83 ec 04             	sub    $0x4,%esp
  8015e1:	68 10 30 80 00       	push   $0x803010
  8015e6:	6a 6f                	push   $0x6f
  8015e8:	68 59 2f 80 00       	push   $0x802f59
  8015ed:	e8 a5 0e 00 00       	call   802497 <_panic>

008015f2 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8015f2:	55                   	push   %ebp
  8015f3:	89 e5                	mov    %esp,%ebp
  8015f5:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8015f8:	83 ec 04             	sub    $0x4,%esp
  8015fb:	68 34 30 80 00       	push   $0x803034
  801600:	6a 7e                	push   $0x7e
  801602:	68 59 2f 80 00       	push   $0x802f59
  801607:	e8 8b 0e 00 00       	call   802497 <_panic>

0080160c <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80160c:	55                   	push   %ebp
  80160d:	89 e5                	mov    %esp,%ebp
  80160f:	57                   	push   %edi
  801610:	56                   	push   %esi
  801611:	53                   	push   %ebx
  801612:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801615:	8b 45 08             	mov    0x8(%ebp),%eax
  801618:	8b 55 0c             	mov    0xc(%ebp),%edx
  80161b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80161e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801621:	8b 7d 18             	mov    0x18(%ebp),%edi
  801624:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801627:	cd 30                	int    $0x30
  801629:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80162c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80162f:	83 c4 10             	add    $0x10,%esp
  801632:	5b                   	pop    %ebx
  801633:	5e                   	pop    %esi
  801634:	5f                   	pop    %edi
  801635:	5d                   	pop    %ebp
  801636:	c3                   	ret    

00801637 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801637:	55                   	push   %ebp
  801638:	89 e5                	mov    %esp,%ebp
  80163a:	83 ec 04             	sub    $0x4,%esp
  80163d:	8b 45 10             	mov    0x10(%ebp),%eax
  801640:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801643:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801646:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80164a:	8b 45 08             	mov    0x8(%ebp),%eax
  80164d:	6a 00                	push   $0x0
  80164f:	51                   	push   %ecx
  801650:	52                   	push   %edx
  801651:	ff 75 0c             	pushl  0xc(%ebp)
  801654:	50                   	push   %eax
  801655:	6a 00                	push   $0x0
  801657:	e8 b0 ff ff ff       	call   80160c <syscall>
  80165c:	83 c4 18             	add    $0x18,%esp
}
  80165f:	90                   	nop
  801660:	c9                   	leave  
  801661:	c3                   	ret    

00801662 <sys_cgetc>:

int
sys_cgetc(void)
{
  801662:	55                   	push   %ebp
  801663:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	6a 00                	push   $0x0
  80166b:	6a 00                	push   $0x0
  80166d:	6a 00                	push   $0x0
  80166f:	6a 02                	push   $0x2
  801671:	e8 96 ff ff ff       	call   80160c <syscall>
  801676:	83 c4 18             	add    $0x18,%esp
}
  801679:	c9                   	leave  
  80167a:	c3                   	ret    

0080167b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80167b:	55                   	push   %ebp
  80167c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80167e:	6a 00                	push   $0x0
  801680:	6a 00                	push   $0x0
  801682:	6a 00                	push   $0x0
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 03                	push   $0x3
  80168a:	e8 7d ff ff ff       	call   80160c <syscall>
  80168f:	83 c4 18             	add    $0x18,%esp
}
  801692:	90                   	nop
  801693:	c9                   	leave  
  801694:	c3                   	ret    

00801695 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801695:	55                   	push   %ebp
  801696:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801698:	6a 00                	push   $0x0
  80169a:	6a 00                	push   $0x0
  80169c:	6a 00                	push   $0x0
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 04                	push   $0x4
  8016a4:	e8 63 ff ff ff       	call   80160c <syscall>
  8016a9:	83 c4 18             	add    $0x18,%esp
}
  8016ac:	90                   	nop
  8016ad:	c9                   	leave  
  8016ae:	c3                   	ret    

008016af <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8016af:	55                   	push   %ebp
  8016b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8016b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b8:	6a 00                	push   $0x0
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	52                   	push   %edx
  8016bf:	50                   	push   %eax
  8016c0:	6a 08                	push   $0x8
  8016c2:	e8 45 ff ff ff       	call   80160c <syscall>
  8016c7:	83 c4 18             	add    $0x18,%esp
}
  8016ca:	c9                   	leave  
  8016cb:	c3                   	ret    

008016cc <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8016cc:	55                   	push   %ebp
  8016cd:	89 e5                	mov    %esp,%ebp
  8016cf:	56                   	push   %esi
  8016d0:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8016d1:	8b 75 18             	mov    0x18(%ebp),%esi
  8016d4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016d7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e0:	56                   	push   %esi
  8016e1:	53                   	push   %ebx
  8016e2:	51                   	push   %ecx
  8016e3:	52                   	push   %edx
  8016e4:	50                   	push   %eax
  8016e5:	6a 09                	push   $0x9
  8016e7:	e8 20 ff ff ff       	call   80160c <syscall>
  8016ec:	83 c4 18             	add    $0x18,%esp
}
  8016ef:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8016f2:	5b                   	pop    %ebx
  8016f3:	5e                   	pop    %esi
  8016f4:	5d                   	pop    %ebp
  8016f5:	c3                   	ret    

008016f6 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8016f6:	55                   	push   %ebp
  8016f7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8016f9:	6a 00                	push   $0x0
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	ff 75 08             	pushl  0x8(%ebp)
  801704:	6a 0a                	push   $0xa
  801706:	e8 01 ff ff ff       	call   80160c <syscall>
  80170b:	83 c4 18             	add    $0x18,%esp
}
  80170e:	c9                   	leave  
  80170f:	c3                   	ret    

00801710 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801710:	55                   	push   %ebp
  801711:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	ff 75 0c             	pushl  0xc(%ebp)
  80171c:	ff 75 08             	pushl  0x8(%ebp)
  80171f:	6a 0b                	push   $0xb
  801721:	e8 e6 fe ff ff       	call   80160c <syscall>
  801726:	83 c4 18             	add    $0x18,%esp
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 0c                	push   $0xc
  80173a:	e8 cd fe ff ff       	call   80160c <syscall>
  80173f:	83 c4 18             	add    $0x18,%esp
}
  801742:	c9                   	leave  
  801743:	c3                   	ret    

00801744 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801747:	6a 00                	push   $0x0
  801749:	6a 00                	push   $0x0
  80174b:	6a 00                	push   $0x0
  80174d:	6a 00                	push   $0x0
  80174f:	6a 00                	push   $0x0
  801751:	6a 0d                	push   $0xd
  801753:	e8 b4 fe ff ff       	call   80160c <syscall>
  801758:	83 c4 18             	add    $0x18,%esp
}
  80175b:	c9                   	leave  
  80175c:	c3                   	ret    

0080175d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80175d:	55                   	push   %ebp
  80175e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	6a 00                	push   $0x0
  801768:	6a 00                	push   $0x0
  80176a:	6a 0e                	push   $0xe
  80176c:	e8 9b fe ff ff       	call   80160c <syscall>
  801771:	83 c4 18             	add    $0x18,%esp
}
  801774:	c9                   	leave  
  801775:	c3                   	ret    

00801776 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801776:	55                   	push   %ebp
  801777:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801779:	6a 00                	push   $0x0
  80177b:	6a 00                	push   $0x0
  80177d:	6a 00                	push   $0x0
  80177f:	6a 00                	push   $0x0
  801781:	6a 00                	push   $0x0
  801783:	6a 0f                	push   $0xf
  801785:	e8 82 fe ff ff       	call   80160c <syscall>
  80178a:	83 c4 18             	add    $0x18,%esp
}
  80178d:	c9                   	leave  
  80178e:	c3                   	ret    

0080178f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80178f:	55                   	push   %ebp
  801790:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801792:	6a 00                	push   $0x0
  801794:	6a 00                	push   $0x0
  801796:	6a 00                	push   $0x0
  801798:	6a 00                	push   $0x0
  80179a:	ff 75 08             	pushl  0x8(%ebp)
  80179d:	6a 10                	push   $0x10
  80179f:	e8 68 fe ff ff       	call   80160c <syscall>
  8017a4:	83 c4 18             	add    $0x18,%esp
}
  8017a7:	c9                   	leave  
  8017a8:	c3                   	ret    

008017a9 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8017a9:	55                   	push   %ebp
  8017aa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 00                	push   $0x0
  8017b0:	6a 00                	push   $0x0
  8017b2:	6a 00                	push   $0x0
  8017b4:	6a 00                	push   $0x0
  8017b6:	6a 11                	push   $0x11
  8017b8:	e8 4f fe ff ff       	call   80160c <syscall>
  8017bd:	83 c4 18             	add    $0x18,%esp
}
  8017c0:	90                   	nop
  8017c1:	c9                   	leave  
  8017c2:	c3                   	ret    

008017c3 <sys_cputc>:

void
sys_cputc(const char c)
{
  8017c3:	55                   	push   %ebp
  8017c4:	89 e5                	mov    %esp,%ebp
  8017c6:	83 ec 04             	sub    $0x4,%esp
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8017cf:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	50                   	push   %eax
  8017dc:	6a 01                	push   $0x1
  8017de:	e8 29 fe ff ff       	call   80160c <syscall>
  8017e3:	83 c4 18             	add    $0x18,%esp
}
  8017e6:	90                   	nop
  8017e7:	c9                   	leave  
  8017e8:	c3                   	ret    

008017e9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 14                	push   $0x14
  8017f8:	e8 0f fe ff ff       	call   80160c <syscall>
  8017fd:	83 c4 18             	add    $0x18,%esp
}
  801800:	90                   	nop
  801801:	c9                   	leave  
  801802:	c3                   	ret    

00801803 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801803:	55                   	push   %ebp
  801804:	89 e5                	mov    %esp,%ebp
  801806:	83 ec 04             	sub    $0x4,%esp
  801809:	8b 45 10             	mov    0x10(%ebp),%eax
  80180c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80180f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801812:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801816:	8b 45 08             	mov    0x8(%ebp),%eax
  801819:	6a 00                	push   $0x0
  80181b:	51                   	push   %ecx
  80181c:	52                   	push   %edx
  80181d:	ff 75 0c             	pushl  0xc(%ebp)
  801820:	50                   	push   %eax
  801821:	6a 15                	push   $0x15
  801823:	e8 e4 fd ff ff       	call   80160c <syscall>
  801828:	83 c4 18             	add    $0x18,%esp
}
  80182b:	c9                   	leave  
  80182c:	c3                   	ret    

0080182d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80182d:	55                   	push   %ebp
  80182e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801830:	8b 55 10             	mov    0x10(%ebp),%edx
  801833:	8b 45 0c             	mov    0xc(%ebp),%eax
  801836:	6a 00                	push   $0x0
  801838:	6a 00                	push   $0x0
  80183a:	52                   	push   %edx
  80183b:	50                   	push   %eax
  80183c:	ff 75 08             	pushl  0x8(%ebp)
  80183f:	6a 16                	push   $0x16
  801841:	e8 c6 fd ff ff       	call   80160c <syscall>
  801846:	83 c4 18             	add    $0x18,%esp
}
  801849:	c9                   	leave  
  80184a:	c3                   	ret    

0080184b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80184b:	55                   	push   %ebp
  80184c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80184e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801851:	8b 45 08             	mov    0x8(%ebp),%eax
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	52                   	push   %edx
  80185b:	50                   	push   %eax
  80185c:	6a 17                	push   $0x17
  80185e:	e8 a9 fd ff ff       	call   80160c <syscall>
  801863:	83 c4 18             	add    $0x18,%esp
}
  801866:	c9                   	leave  
  801867:	c3                   	ret    

00801868 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801868:	55                   	push   %ebp
  801869:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80186b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80186e:	8b 45 08             	mov    0x8(%ebp),%eax
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	52                   	push   %edx
  801878:	50                   	push   %eax
  801879:	6a 18                	push   $0x18
  80187b:	e8 8c fd ff ff       	call   80160c <syscall>
  801880:	83 c4 18             	add    $0x18,%esp
}
  801883:	c9                   	leave  
  801884:	c3                   	ret    

00801885 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801885:	55                   	push   %ebp
  801886:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801888:	8b 45 08             	mov    0x8(%ebp),%eax
  80188b:	6a 00                	push   $0x0
  80188d:	ff 75 14             	pushl  0x14(%ebp)
  801890:	ff 75 10             	pushl  0x10(%ebp)
  801893:	ff 75 0c             	pushl  0xc(%ebp)
  801896:	50                   	push   %eax
  801897:	6a 19                	push   $0x19
  801899:	e8 6e fd ff ff       	call   80160c <syscall>
  80189e:	83 c4 18             	add    $0x18,%esp
}
  8018a1:	c9                   	leave  
  8018a2:	c3                   	ret    

008018a3 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8018a3:	55                   	push   %ebp
  8018a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8018a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	50                   	push   %eax
  8018b2:	6a 1a                	push   $0x1a
  8018b4:	e8 53 fd ff ff       	call   80160c <syscall>
  8018b9:	83 c4 18             	add    $0x18,%esp
}
  8018bc:	90                   	nop
  8018bd:	c9                   	leave  
  8018be:	c3                   	ret    

008018bf <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8018bf:	55                   	push   %ebp
  8018c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8018c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c5:	6a 00                	push   $0x0
  8018c7:	6a 00                	push   $0x0
  8018c9:	6a 00                	push   $0x0
  8018cb:	6a 00                	push   $0x0
  8018cd:	50                   	push   %eax
  8018ce:	6a 1b                	push   $0x1b
  8018d0:	e8 37 fd ff ff       	call   80160c <syscall>
  8018d5:	83 c4 18             	add    $0x18,%esp
}
  8018d8:	c9                   	leave  
  8018d9:	c3                   	ret    

008018da <sys_getenvid>:

int32 sys_getenvid(void)
{
  8018da:	55                   	push   %ebp
  8018db:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8018dd:	6a 00                	push   $0x0
  8018df:	6a 00                	push   $0x0
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 05                	push   $0x5
  8018e9:	e8 1e fd ff ff       	call   80160c <syscall>
  8018ee:	83 c4 18             	add    $0x18,%esp
}
  8018f1:	c9                   	leave  
  8018f2:	c3                   	ret    

008018f3 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8018f3:	55                   	push   %ebp
  8018f4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8018f6:	6a 00                	push   $0x0
  8018f8:	6a 00                	push   $0x0
  8018fa:	6a 00                	push   $0x0
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 06                	push   $0x6
  801902:	e8 05 fd ff ff       	call   80160c <syscall>
  801907:	83 c4 18             	add    $0x18,%esp
}
  80190a:	c9                   	leave  
  80190b:	c3                   	ret    

0080190c <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80190c:	55                   	push   %ebp
  80190d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80190f:	6a 00                	push   $0x0
  801911:	6a 00                	push   $0x0
  801913:	6a 00                	push   $0x0
  801915:	6a 00                	push   $0x0
  801917:	6a 00                	push   $0x0
  801919:	6a 07                	push   $0x7
  80191b:	e8 ec fc ff ff       	call   80160c <syscall>
  801920:	83 c4 18             	add    $0x18,%esp
}
  801923:	c9                   	leave  
  801924:	c3                   	ret    

00801925 <sys_exit_env>:


void sys_exit_env(void)
{
  801925:	55                   	push   %ebp
  801926:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801928:	6a 00                	push   $0x0
  80192a:	6a 00                	push   $0x0
  80192c:	6a 00                	push   $0x0
  80192e:	6a 00                	push   $0x0
  801930:	6a 00                	push   $0x0
  801932:	6a 1c                	push   $0x1c
  801934:	e8 d3 fc ff ff       	call   80160c <syscall>
  801939:	83 c4 18             	add    $0x18,%esp
}
  80193c:	90                   	nop
  80193d:	c9                   	leave  
  80193e:	c3                   	ret    

0080193f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80193f:	55                   	push   %ebp
  801940:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801942:	6a 00                	push   $0x0
  801944:	6a 00                	push   $0x0
  801946:	ff 75 10             	pushl  0x10(%ebp)
  801949:	ff 75 0c             	pushl  0xc(%ebp)
  80194c:	ff 75 08             	pushl  0x8(%ebp)
  80194f:	6a 13                	push   $0x13
  801951:	e8 b6 fc ff ff       	call   80160c <syscall>
  801956:	83 c4 18             	add    $0x18,%esp
	return ;
  801959:	90                   	nop
}
  80195a:	c9                   	leave  
  80195b:	c3                   	ret    

0080195c <sys_rcr2>:
uint32 sys_rcr2()
{
  80195c:	55                   	push   %ebp
  80195d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80195f:	6a 00                	push   $0x0
  801961:	6a 00                	push   $0x0
  801963:	6a 00                	push   $0x0
  801965:	6a 00                	push   $0x0
  801967:	6a 00                	push   $0x0
  801969:	6a 1e                	push   $0x1e
  80196b:	e8 9c fc ff ff       	call   80160c <syscall>
  801970:	83 c4 18             	add    $0x18,%esp
}
  801973:	c9                   	leave  
  801974:	c3                   	ret    

00801975 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801975:	55                   	push   %ebp
  801976:	89 e5                	mov    %esp,%ebp
  801978:	83 ec 04             	sub    $0x4,%esp
  80197b:	8b 45 08             	mov    0x8(%ebp),%eax
  80197e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801981:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	50                   	push   %eax
  80198e:	6a 1f                	push   $0x1f
  801990:	e8 77 fc ff ff       	call   80160c <syscall>
  801995:	83 c4 18             	add    $0x18,%esp
	return ;
  801998:	90                   	nop
}
  801999:	c9                   	leave  
  80199a:	c3                   	ret    

0080199b <rsttst>:
void rsttst()
{
  80199b:	55                   	push   %ebp
  80199c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 21                	push   $0x21
  8019aa:	e8 5d fc ff ff       	call   80160c <syscall>
  8019af:	83 c4 18             	add    $0x18,%esp
	return ;
  8019b2:	90                   	nop
}
  8019b3:	c9                   	leave  
  8019b4:	c3                   	ret    

008019b5 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8019b5:	55                   	push   %ebp
  8019b6:	89 e5                	mov    %esp,%ebp
  8019b8:	83 ec 04             	sub    $0x4,%esp
  8019bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8019be:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8019c1:	8b 55 18             	mov    0x18(%ebp),%edx
  8019c4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019c8:	52                   	push   %edx
  8019c9:	50                   	push   %eax
  8019ca:	ff 75 10             	pushl  0x10(%ebp)
  8019cd:	ff 75 0c             	pushl  0xc(%ebp)
  8019d0:	ff 75 08             	pushl  0x8(%ebp)
  8019d3:	6a 20                	push   $0x20
  8019d5:	e8 32 fc ff ff       	call   80160c <syscall>
  8019da:	83 c4 18             	add    $0x18,%esp
	return ;
  8019dd:	90                   	nop
}
  8019de:	c9                   	leave  
  8019df:	c3                   	ret    

008019e0 <chktst>:
void chktst(uint32 n)
{
  8019e0:	55                   	push   %ebp
  8019e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 00                	push   $0x0
  8019e7:	6a 00                	push   $0x0
  8019e9:	6a 00                	push   $0x0
  8019eb:	ff 75 08             	pushl  0x8(%ebp)
  8019ee:	6a 22                	push   $0x22
  8019f0:	e8 17 fc ff ff       	call   80160c <syscall>
  8019f5:	83 c4 18             	add    $0x18,%esp
	return ;
  8019f8:	90                   	nop
}
  8019f9:	c9                   	leave  
  8019fa:	c3                   	ret    

008019fb <inctst>:

void inctst()
{
  8019fb:	55                   	push   %ebp
  8019fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 00                	push   $0x0
  801a02:	6a 00                	push   $0x0
  801a04:	6a 00                	push   $0x0
  801a06:	6a 00                	push   $0x0
  801a08:	6a 23                	push   $0x23
  801a0a:	e8 fd fb ff ff       	call   80160c <syscall>
  801a0f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a12:	90                   	nop
}
  801a13:	c9                   	leave  
  801a14:	c3                   	ret    

00801a15 <gettst>:
uint32 gettst()
{
  801a15:	55                   	push   %ebp
  801a16:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 00                	push   $0x0
  801a1e:	6a 00                	push   $0x0
  801a20:	6a 00                	push   $0x0
  801a22:	6a 24                	push   $0x24
  801a24:	e8 e3 fb ff ff       	call   80160c <syscall>
  801a29:	83 c4 18             	add    $0x18,%esp
}
  801a2c:	c9                   	leave  
  801a2d:	c3                   	ret    

00801a2e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801a2e:	55                   	push   %ebp
  801a2f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a31:	6a 00                	push   $0x0
  801a33:	6a 00                	push   $0x0
  801a35:	6a 00                	push   $0x0
  801a37:	6a 00                	push   $0x0
  801a39:	6a 00                	push   $0x0
  801a3b:	6a 25                	push   $0x25
  801a3d:	e8 ca fb ff ff       	call   80160c <syscall>
  801a42:	83 c4 18             	add    $0x18,%esp
  801a45:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801a4a:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801a4f:	c9                   	leave  
  801a50:	c3                   	ret    

00801a51 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801a51:	55                   	push   %ebp
  801a52:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801a54:	8b 45 08             	mov    0x8(%ebp),%eax
  801a57:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801a5c:	6a 00                	push   $0x0
  801a5e:	6a 00                	push   $0x0
  801a60:	6a 00                	push   $0x0
  801a62:	6a 00                	push   $0x0
  801a64:	ff 75 08             	pushl  0x8(%ebp)
  801a67:	6a 26                	push   $0x26
  801a69:	e8 9e fb ff ff       	call   80160c <syscall>
  801a6e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a71:	90                   	nop
}
  801a72:	c9                   	leave  
  801a73:	c3                   	ret    

00801a74 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801a74:	55                   	push   %ebp
  801a75:	89 e5                	mov    %esp,%ebp
  801a77:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801a78:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a7b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a81:	8b 45 08             	mov    0x8(%ebp),%eax
  801a84:	6a 00                	push   $0x0
  801a86:	53                   	push   %ebx
  801a87:	51                   	push   %ecx
  801a88:	52                   	push   %edx
  801a89:	50                   	push   %eax
  801a8a:	6a 27                	push   $0x27
  801a8c:	e8 7b fb ff ff       	call   80160c <syscall>
  801a91:	83 c4 18             	add    $0x18,%esp
}
  801a94:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801a97:	c9                   	leave  
  801a98:	c3                   	ret    

00801a99 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801a99:	55                   	push   %ebp
  801a9a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801a9c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa2:	6a 00                	push   $0x0
  801aa4:	6a 00                	push   $0x0
  801aa6:	6a 00                	push   $0x0
  801aa8:	52                   	push   %edx
  801aa9:	50                   	push   %eax
  801aaa:	6a 28                	push   $0x28
  801aac:	e8 5b fb ff ff       	call   80160c <syscall>
  801ab1:	83 c4 18             	add    $0x18,%esp
}
  801ab4:	c9                   	leave  
  801ab5:	c3                   	ret    

00801ab6 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ab6:	55                   	push   %ebp
  801ab7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ab9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801abc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801abf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac2:	6a 00                	push   $0x0
  801ac4:	51                   	push   %ecx
  801ac5:	ff 75 10             	pushl  0x10(%ebp)
  801ac8:	52                   	push   %edx
  801ac9:	50                   	push   %eax
  801aca:	6a 29                	push   $0x29
  801acc:	e8 3b fb ff ff       	call   80160c <syscall>
  801ad1:	83 c4 18             	add    $0x18,%esp
}
  801ad4:	c9                   	leave  
  801ad5:	c3                   	ret    

00801ad6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ad6:	55                   	push   %ebp
  801ad7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ad9:	6a 00                	push   $0x0
  801adb:	6a 00                	push   $0x0
  801add:	ff 75 10             	pushl  0x10(%ebp)
  801ae0:	ff 75 0c             	pushl  0xc(%ebp)
  801ae3:	ff 75 08             	pushl  0x8(%ebp)
  801ae6:	6a 12                	push   $0x12
  801ae8:	e8 1f fb ff ff       	call   80160c <syscall>
  801aed:	83 c4 18             	add    $0x18,%esp
	return ;
  801af0:	90                   	nop
}
  801af1:	c9                   	leave  
  801af2:	c3                   	ret    

00801af3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801af3:	55                   	push   %ebp
  801af4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801af6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801af9:	8b 45 08             	mov    0x8(%ebp),%eax
  801afc:	6a 00                	push   $0x0
  801afe:	6a 00                	push   $0x0
  801b00:	6a 00                	push   $0x0
  801b02:	52                   	push   %edx
  801b03:	50                   	push   %eax
  801b04:	6a 2a                	push   $0x2a
  801b06:	e8 01 fb ff ff       	call   80160c <syscall>
  801b0b:	83 c4 18             	add    $0x18,%esp
	return;
  801b0e:	90                   	nop
}
  801b0f:	c9                   	leave  
  801b10:	c3                   	ret    

00801b11 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b11:	55                   	push   %ebp
  801b12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b14:	6a 00                	push   $0x0
  801b16:	6a 00                	push   $0x0
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 2b                	push   $0x2b
  801b20:	e8 e7 fa ff ff       	call   80160c <syscall>
  801b25:	83 c4 18             	add    $0x18,%esp
}
  801b28:	c9                   	leave  
  801b29:	c3                   	ret    

00801b2a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801b2a:	55                   	push   %ebp
  801b2b:	89 e5                	mov    %esp,%ebp
  801b2d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801b30:	83 ec 04             	sub    $0x4,%esp
  801b33:	68 58 30 80 00       	push   $0x803058
  801b38:	68 0a 01 00 00       	push   $0x10a
  801b3d:	68 68 30 80 00       	push   $0x803068
  801b42:	e8 50 09 00 00       	call   802497 <_panic>

00801b47 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801b47:	55                   	push   %ebp
  801b48:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801b4a:	6a 00                	push   $0x0
  801b4c:	6a 00                	push   $0x0
  801b4e:	6a 00                	push   $0x0
  801b50:	ff 75 0c             	pushl  0xc(%ebp)
  801b53:	ff 75 08             	pushl  0x8(%ebp)
  801b56:	6a 33                	push   $0x33
  801b58:	e8 af fa ff ff       	call   80160c <syscall>
  801b5d:	83 c4 18             	add    $0x18,%esp
	return;
  801b60:	90                   	nop
}
  801b61:	c9                   	leave  
  801b62:	c3                   	ret    

00801b63 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801b63:	55                   	push   %ebp
  801b64:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801b66:	6a 00                	push   $0x0
  801b68:	6a 00                	push   $0x0
  801b6a:	6a 00                	push   $0x0
  801b6c:	ff 75 0c             	pushl  0xc(%ebp)
  801b6f:	ff 75 08             	pushl  0x8(%ebp)
  801b72:	6a 34                	push   $0x34
  801b74:	e8 93 fa ff ff       	call   80160c <syscall>
  801b79:	83 c4 18             	add    $0x18,%esp
	return ;
  801b7c:	90                   	nop
}
  801b7d:	c9                   	leave  
  801b7e:	c3                   	ret    

00801b7f <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801b7f:	55                   	push   %ebp
  801b80:	89 e5                	mov    %esp,%ebp
  801b82:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801b85:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801b8c:	eb 36                	jmp    801bc4 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801b8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b91:	c1 e0 04             	shl    $0x4,%eax
  801b94:	05 60 40 80 00       	add    $0x804060,%eax
  801b99:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801b9f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ba2:	c1 e0 04             	shl    $0x4,%eax
  801ba5:	05 64 40 80 00       	add    $0x804064,%eax
  801baa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801bb0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bb3:	c1 e0 04             	shl    $0x4,%eax
  801bb6:	05 6c 40 80 00       	add    $0x80406c,%eax
  801bbb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801bc1:	ff 45 fc             	incl   -0x4(%ebp)
  801bc4:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801bc8:	7e c4                	jle    801b8e <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801bca:	90                   	nop
  801bcb:	c9                   	leave  
  801bcc:	c3                   	ret    

00801bcd <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801bcd:	55                   	push   %ebp
  801bce:	89 e5                	mov    %esp,%ebp
  801bd0:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801bd3:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801bda:	eb 24                	jmp    801c00 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801bdc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bdf:	c1 e0 04             	shl    $0x4,%eax
  801be2:	05 6c 40 80 00       	add    $0x80406c,%eax
  801be7:	8b 00                	mov    (%eax),%eax
  801be9:	83 ec 04             	sub    $0x4,%esp
  801bec:	50                   	push   %eax
  801bed:	ff 75 f4             	pushl  -0xc(%ebp)
  801bf0:	68 78 30 80 00       	push   $0x803078
  801bf5:	e8 05 ea ff ff       	call   8005ff <cprintf>
  801bfa:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801bfd:	ff 45 f4             	incl   -0xc(%ebp)
  801c00:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801c04:	7e d6                	jle    801bdc <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801c06:	90                   	nop
  801c07:	c9                   	leave  
  801c08:	c3                   	ret    

00801c09 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801c09:	55                   	push   %ebp
  801c0a:	89 e5                	mov    %esp,%ebp
  801c0c:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801c0f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c13:	75 07                	jne    801c1c <get_block_size+0x13>
			return 0;
  801c15:	b8 00 00 00 00       	mov    $0x0,%eax
  801c1a:	eb 1c                	jmp    801c38 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801c1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1f:	83 e8 0a             	sub    $0xa,%eax
  801c22:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801c25:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c28:	8a 00                	mov    (%eax),%al
  801c2a:	0f b6 c0             	movzbl %al,%eax
  801c2d:	ba 01 00 00 00       	mov    $0x1,%edx
  801c32:	88 c1                	mov    %al,%cl
  801c34:	d3 e2                	shl    %cl,%edx
  801c36:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801c38:	c9                   	leave  
  801c39:	c3                   	ret    

00801c3a <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801c3a:	55                   	push   %ebp
  801c3b:	89 e5                	mov    %esp,%ebp
  801c3d:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801c40:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c44:	75 0a                	jne    801c50 <alloc_block+0x16>
			return NULL;
  801c46:	b8 00 00 00 00       	mov    $0x0,%eax
  801c4b:	e9 b7 02 00 00       	jmp    801f07 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801c50:	8b 45 08             	mov    0x8(%ebp),%eax
  801c53:	83 c0 0a             	add    $0xa,%eax
  801c56:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801c59:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801c60:	eb 03                	jmp    801c65 <alloc_block+0x2b>
		{
			target_level++;
  801c62:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801c65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c68:	ba 01 00 00 00       	mov    $0x1,%edx
  801c6d:	88 c1                	mov    %al,%cl
  801c6f:	d3 e2                	shl    %cl,%edx
  801c71:	89 d0                	mov    %edx,%eax
  801c73:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801c76:	72 ea                	jb     801c62 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801c78:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801c7c:	7e 0a                	jle    801c88 <alloc_block+0x4e>
			return NULL;
  801c7e:	b8 00 00 00 00       	mov    $0x0,%eax
  801c83:	e9 7f 02 00 00       	jmp    801f07 <alloc_block+0x2cd>

		int current_level = target_level;
  801c88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c8b:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801c8e:	eb 03                	jmp    801c93 <alloc_block+0x59>
		{
			current_level++;
  801c90:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801c93:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801c97:	7f 11                	jg     801caa <alloc_block+0x70>
  801c99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c9c:	c1 e0 04             	shl    $0x4,%eax
  801c9f:	05 60 40 80 00       	add    $0x804060,%eax
  801ca4:	8b 00                	mov    (%eax),%eax
  801ca6:	85 c0                	test   %eax,%eax
  801ca8:	74 e6                	je     801c90 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801caa:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801cae:	0f 8e 94 00 00 00    	jle    801d48 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801cb4:	e8 6a f8 ff ff       	call   801523 <create_buddy_space>
  801cb9:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801cbc:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cc0:	75 0a                	jne    801ccc <alloc_block+0x92>
				return NULL;
  801cc2:	b8 00 00 00 00       	mov    $0x0,%eax
  801cc7:	e9 3b 02 00 00       	jmp    801f07 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801ccc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ccf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801cd2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cd5:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801cd8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cdb:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801cdf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801ce3:	75 14                	jne    801cf9 <alloc_block+0xbf>
  801ce5:	83 ec 04             	sub    $0x4,%esp
  801ce8:	68 88 30 80 00       	push   $0x803088
  801ced:	6a 5b                	push   $0x5b
  801cef:	68 ab 30 80 00       	push   $0x8030ab
  801cf4:	e8 9e 07 00 00       	call   802497 <_panic>
  801cf9:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801cff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d02:	89 50 02             	mov    %edx,0x2(%eax)
  801d05:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d08:	8b 40 02             	mov    0x2(%eax),%eax
  801d0b:	85 c0                	test   %eax,%eax
  801d0d:	74 0d                	je     801d1c <alloc_block+0xe2>
  801d0f:	a1 10 41 80 00       	mov    0x804110,%eax
  801d14:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d17:	89 50 06             	mov    %edx,0x6(%eax)
  801d1a:	eb 08                	jmp    801d24 <alloc_block+0xea>
  801d1c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d1f:	a3 14 41 80 00       	mov    %eax,0x804114
  801d24:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d27:	a3 10 41 80 00       	mov    %eax,0x804110
  801d2c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d2f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801d36:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801d3b:	40                   	inc    %eax
  801d3c:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  801d41:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801d48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d4b:	c1 e0 04             	shl    $0x4,%eax
  801d4e:	05 60 40 80 00       	add    $0x804060,%eax
  801d53:	8b 00                	mov    (%eax),%eax
  801d55:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801d58:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801d5c:	75 14                	jne    801d72 <alloc_block+0x138>
  801d5e:	83 ec 04             	sub    $0x4,%esp
  801d61:	68 c3 30 80 00       	push   $0x8030c3
  801d66:	6a 60                	push   $0x60
  801d68:	68 ab 30 80 00       	push   $0x8030ab
  801d6d:	e8 25 07 00 00       	call   802497 <_panic>
  801d72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d75:	8b 40 02             	mov    0x2(%eax),%eax
  801d78:	85 c0                	test   %eax,%eax
  801d7a:	74 11                	je     801d8d <alloc_block+0x153>
  801d7c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d7f:	8b 40 02             	mov    0x2(%eax),%eax
  801d82:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d85:	8b 52 06             	mov    0x6(%edx),%edx
  801d88:	89 50 06             	mov    %edx,0x6(%eax)
  801d8b:	eb 14                	jmp    801da1 <alloc_block+0x167>
  801d8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d90:	8b 40 06             	mov    0x6(%eax),%eax
  801d93:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801d96:	c1 e2 04             	shl    $0x4,%edx
  801d99:	81 c2 64 40 80 00    	add    $0x804064,%edx
  801d9f:	89 02                	mov    %eax,(%edx)
  801da1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801da4:	8b 40 06             	mov    0x6(%eax),%eax
  801da7:	85 c0                	test   %eax,%eax
  801da9:	74 11                	je     801dbc <alloc_block+0x182>
  801dab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dae:	8b 40 06             	mov    0x6(%eax),%eax
  801db1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801db4:	8b 52 02             	mov    0x2(%edx),%edx
  801db7:	89 50 02             	mov    %edx,0x2(%eax)
  801dba:	eb 14                	jmp    801dd0 <alloc_block+0x196>
  801dbc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dbf:	8b 40 02             	mov    0x2(%eax),%eax
  801dc2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801dc5:	c1 e2 04             	shl    $0x4,%edx
  801dc8:	81 c2 60 40 80 00    	add    $0x804060,%edx
  801dce:	89 02                	mov    %eax,(%edx)
  801dd0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dd3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801dda:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ddd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801de4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de7:	c1 e0 04             	shl    $0x4,%eax
  801dea:	05 6c 40 80 00       	add    $0x80406c,%eax
  801def:	8b 00                	mov    (%eax),%eax
  801df1:	8d 50 ff             	lea    -0x1(%eax),%edx
  801df4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df7:	c1 e0 04             	shl    $0x4,%eax
  801dfa:	05 6c 40 80 00       	add    $0x80406c,%eax
  801dff:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  801e01:	e9 de 00 00 00       	jmp    801ee4 <alloc_block+0x2aa>
		{
			current_level--;
  801e06:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  801e09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e0c:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  801e0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e12:	ba 01 00 00 00       	mov    $0x1,%edx
  801e17:	88 c1                	mov    %al,%cl
  801e19:	d3 e2                	shl    %cl,%edx
  801e1b:	89 d0                	mov    %edx,%eax
  801e1d:	89 c2                	mov    %eax,%edx
  801e1f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e22:	01 d0                	add    %edx,%eax
  801e24:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801e27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e2a:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  801e2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e30:	88 c2                	mov    %al,%dl
  801e32:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e35:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  801e37:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e3a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  801e3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e41:	88 c2                	mov    %al,%dl
  801e43:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e46:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  801e48:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e4b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  801e4f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801e53:	75 14                	jne    801e69 <alloc_block+0x22f>
  801e55:	83 ec 04             	sub    $0x4,%esp
  801e58:	68 88 30 80 00       	push   $0x803088
  801e5d:	6a 70                	push   $0x70
  801e5f:	68 ab 30 80 00       	push   $0x8030ab
  801e64:	e8 2e 06 00 00       	call   802497 <_panic>
  801e69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e6c:	c1 e0 04             	shl    $0x4,%eax
  801e6f:	05 60 40 80 00       	add    $0x804060,%eax
  801e74:	8b 10                	mov    (%eax),%edx
  801e76:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e79:	89 50 02             	mov    %edx,0x2(%eax)
  801e7c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e7f:	8b 40 02             	mov    0x2(%eax),%eax
  801e82:	85 c0                	test   %eax,%eax
  801e84:	74 15                	je     801e9b <alloc_block+0x261>
  801e86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e89:	c1 e0 04             	shl    $0x4,%eax
  801e8c:	05 60 40 80 00       	add    $0x804060,%eax
  801e91:	8b 00                	mov    (%eax),%eax
  801e93:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801e96:	89 50 06             	mov    %edx,0x6(%eax)
  801e99:	eb 11                	jmp    801eac <alloc_block+0x272>
  801e9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e9e:	c1 e0 04             	shl    $0x4,%eax
  801ea1:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  801ea7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801eaa:	89 02                	mov    %eax,(%edx)
  801eac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eaf:	c1 e0 04             	shl    $0x4,%eax
  801eb2:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  801eb8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ebb:	89 02                	mov    %eax,(%edx)
  801ebd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ec0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801ec7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eca:	c1 e0 04             	shl    $0x4,%eax
  801ecd:	05 6c 40 80 00       	add    $0x80406c,%eax
  801ed2:	8b 00                	mov    (%eax),%eax
  801ed4:	8d 50 01             	lea    0x1(%eax),%edx
  801ed7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eda:	c1 e0 04             	shl    $0x4,%eax
  801edd:	05 6c 40 80 00       	add    $0x80406c,%eax
  801ee2:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  801ee4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801eea:	0f 8f 16 ff ff ff    	jg     801e06 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  801ef0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef3:	88 c2                	mov    %al,%dl
  801ef5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef8:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  801efa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801efd:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  801f01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f04:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  801f07:	c9                   	leave  
  801f08:	c3                   	ret    

00801f09 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  801f09:	55                   	push   %ebp
  801f0a:	89 e5                	mov    %esp,%ebp
  801f0c:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801f0f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801f13:	0f 84 6e 03 00 00    	je     802287 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801f19:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1c:	83 e8 0a             	sub    $0xa,%eax
  801f1f:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  801f22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f25:	8a 40 01             	mov    0x1(%eax),%al
  801f28:	84 c0                	test   %al,%al
  801f2a:	0f 85 5a 03 00 00    	jne    80228a <free_block+0x381>
			return;

		int current_level = block->level;
  801f30:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f33:	8a 00                	mov    (%eax),%al
  801f35:	0f b6 c0             	movzbl %al,%eax
  801f38:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  801f3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f3e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  801f42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f45:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  801f48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f4b:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801f4e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f51:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f56:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  801f59:	e9 34 01 00 00       	jmp    802092 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  801f5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f61:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  801f64:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  801f67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f6a:	ba 01 00 00 00       	mov    $0x1,%edx
  801f6f:	88 c1                	mov    %al,%cl
  801f71:	d3 e2                	shl    %cl,%edx
  801f73:	89 d0                	mov    %edx,%eax
  801f75:	33 45 e0             	xor    -0x20(%ebp),%eax
  801f78:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  801f7b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f7e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f81:	01 d0                	add    %edx,%eax
  801f83:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  801f86:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f89:	05 00 10 00 00       	add    $0x1000,%eax
  801f8e:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801f91:	0f 86 07 01 00 00    	jbe    80209e <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801f97:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f9a:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  801f9d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fa0:	8a 40 01             	mov    0x1(%eax),%al
  801fa3:	84 c0                	test   %al,%al
  801fa5:	0f 84 f4 00 00 00    	je     80209f <free_block+0x196>
  801fab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fae:	8a 00                	mov    (%eax),%al
  801fb0:	0f b6 c0             	movzbl %al,%eax
  801fb3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801fb6:	0f 85 e3 00 00 00    	jne    80209f <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  801fbc:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801fc0:	75 17                	jne    801fd9 <free_block+0xd0>
  801fc2:	83 ec 04             	sub    $0x4,%esp
  801fc5:	68 c3 30 80 00       	push   $0x8030c3
  801fca:	68 9f 00 00 00       	push   $0x9f
  801fcf:	68 ab 30 80 00       	push   $0x8030ab
  801fd4:	e8 be 04 00 00       	call   802497 <_panic>
  801fd9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fdc:	8b 40 02             	mov    0x2(%eax),%eax
  801fdf:	85 c0                	test   %eax,%eax
  801fe1:	74 11                	je     801ff4 <free_block+0xeb>
  801fe3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fe6:	8b 40 02             	mov    0x2(%eax),%eax
  801fe9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801fec:	8b 52 06             	mov    0x6(%edx),%edx
  801fef:	89 50 06             	mov    %edx,0x6(%eax)
  801ff2:	eb 14                	jmp    802008 <free_block+0xff>
  801ff4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ff7:	8b 40 06             	mov    0x6(%eax),%eax
  801ffa:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801ffd:	c1 e2 04             	shl    $0x4,%edx
  802000:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802006:	89 02                	mov    %eax,(%edx)
  802008:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80200b:	8b 40 06             	mov    0x6(%eax),%eax
  80200e:	85 c0                	test   %eax,%eax
  802010:	74 11                	je     802023 <free_block+0x11a>
  802012:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802015:	8b 40 06             	mov    0x6(%eax),%eax
  802018:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80201b:	8b 52 02             	mov    0x2(%edx),%edx
  80201e:	89 50 02             	mov    %edx,0x2(%eax)
  802021:	eb 14                	jmp    802037 <free_block+0x12e>
  802023:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802026:	8b 40 02             	mov    0x2(%eax),%eax
  802029:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80202c:	c1 e2 04             	shl    $0x4,%edx
  80202f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802035:	89 02                	mov    %eax,(%edx)
  802037:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80203a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802041:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802044:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80204b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80204e:	c1 e0 04             	shl    $0x4,%eax
  802051:	05 6c 40 80 00       	add    $0x80406c,%eax
  802056:	8b 00                	mov    (%eax),%eax
  802058:	8d 50 ff             	lea    -0x1(%eax),%edx
  80205b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80205e:	c1 e0 04             	shl    $0x4,%eax
  802061:	05 6c 40 80 00       	add    $0x80406c,%eax
  802066:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802068:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80206b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80206e:	39 c2                	cmp    %eax,%edx
  802070:	73 06                	jae    802078 <free_block+0x16f>
				{
					block = buddy;
  802072:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802075:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802078:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  80207b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80207e:	88 c2                	mov    %al,%dl
  802080:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802083:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802085:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802088:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  80208c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80208f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802092:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802096:	0f 8e c2 fe ff ff    	jle    801f5e <free_block+0x55>
  80209c:	eb 01                	jmp    80209f <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80209e:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  80209f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8020a3:	0f 85 44 01 00 00    	jne    8021ed <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8020a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020ac:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8020af:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8020b2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8020b5:	80 f4 08             	xor    $0x8,%ah
  8020b8:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8020bb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8020be:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8020c1:	01 d0                	add    %edx,%eax
  8020c3:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8020c6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8020c9:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8020cc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8020cf:	8a 40 01             	mov    0x1(%eax),%al
  8020d2:	84 c0                	test   %al,%al
  8020d4:	0f 84 a9 00 00 00    	je     802183 <free_block+0x27a>
  8020da:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8020dd:	8a 00                	mov    (%eax),%al
  8020df:	3c 0b                	cmp    $0xb,%al
  8020e1:	0f 85 9c 00 00 00    	jne    802183 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8020e7:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8020eb:	75 17                	jne    802104 <free_block+0x1fb>
  8020ed:	83 ec 04             	sub    $0x4,%esp
  8020f0:	68 c3 30 80 00       	push   $0x8030c3
  8020f5:	68 bb 00 00 00       	push   $0xbb
  8020fa:	68 ab 30 80 00       	push   $0x8030ab
  8020ff:	e8 93 03 00 00       	call   802497 <_panic>
  802104:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802107:	8b 40 02             	mov    0x2(%eax),%eax
  80210a:	85 c0                	test   %eax,%eax
  80210c:	74 11                	je     80211f <free_block+0x216>
  80210e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802111:	8b 40 02             	mov    0x2(%eax),%eax
  802114:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802117:	8b 52 06             	mov    0x6(%edx),%edx
  80211a:	89 50 06             	mov    %edx,0x6(%eax)
  80211d:	eb 0b                	jmp    80212a <free_block+0x221>
  80211f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802122:	8b 40 06             	mov    0x6(%eax),%eax
  802125:	a3 14 41 80 00       	mov    %eax,0x804114
  80212a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80212d:	8b 40 06             	mov    0x6(%eax),%eax
  802130:	85 c0                	test   %eax,%eax
  802132:	74 11                	je     802145 <free_block+0x23c>
  802134:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802137:	8b 40 06             	mov    0x6(%eax),%eax
  80213a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80213d:	8b 52 02             	mov    0x2(%edx),%edx
  802140:	89 50 02             	mov    %edx,0x2(%eax)
  802143:	eb 0b                	jmp    802150 <free_block+0x247>
  802145:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802148:	8b 40 02             	mov    0x2(%eax),%eax
  80214b:	a3 10 41 80 00       	mov    %eax,0x804110
  802150:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802153:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80215a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80215d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802164:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802169:	48                   	dec    %eax
  80216a:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  80216f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802172:	83 ec 0c             	sub    $0xc,%esp
  802175:	50                   	push   %eax
  802176:	e8 c2 f3 ff ff       	call   80153d <delete_buddy_space>
  80217b:	83 c4 10             	add    $0x10,%esp
  80217e:	e9 08 01 00 00       	jmp    80228b <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802183:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802187:	75 17                	jne    8021a0 <free_block+0x297>
  802189:	83 ec 04             	sub    $0x4,%esp
  80218c:	68 e4 30 80 00       	push   $0x8030e4
  802191:	68 c0 00 00 00       	push   $0xc0
  802196:	68 ab 30 80 00       	push   $0x8030ab
  80219b:	e8 f7 02 00 00       	call   802497 <_panic>
  8021a0:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8021a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a9:	89 50 06             	mov    %edx,0x6(%eax)
  8021ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021af:	8b 40 06             	mov    0x6(%eax),%eax
  8021b2:	85 c0                	test   %eax,%eax
  8021b4:	74 0d                	je     8021c3 <free_block+0x2ba>
  8021b6:	a1 14 41 80 00       	mov    0x804114,%eax
  8021bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021be:	89 50 02             	mov    %edx,0x2(%eax)
  8021c1:	eb 08                	jmp    8021cb <free_block+0x2c2>
  8021c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021c6:	a3 10 41 80 00       	mov    %eax,0x804110
  8021cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ce:	a3 14 41 80 00       	mov    %eax,0x804114
  8021d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021d6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8021dd:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8021e2:	40                   	inc    %eax
  8021e3:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8021e8:	e9 9e 00 00 00       	jmp    80228b <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8021ed:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8021f1:	75 17                	jne    80220a <free_block+0x301>
  8021f3:	83 ec 04             	sub    $0x4,%esp
  8021f6:	68 e4 30 80 00       	push   $0x8030e4
  8021fb:	68 c5 00 00 00       	push   $0xc5
  802200:	68 ab 30 80 00       	push   $0x8030ab
  802205:	e8 8d 02 00 00       	call   802497 <_panic>
  80220a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80220d:	c1 e0 04             	shl    $0x4,%eax
  802210:	05 64 40 80 00       	add    $0x804064,%eax
  802215:	8b 10                	mov    (%eax),%edx
  802217:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80221a:	89 50 06             	mov    %edx,0x6(%eax)
  80221d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802220:	8b 40 06             	mov    0x6(%eax),%eax
  802223:	85 c0                	test   %eax,%eax
  802225:	74 15                	je     80223c <free_block+0x333>
  802227:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80222a:	c1 e0 04             	shl    $0x4,%eax
  80222d:	05 64 40 80 00       	add    $0x804064,%eax
  802232:	8b 00                	mov    (%eax),%eax
  802234:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802237:	89 50 02             	mov    %edx,0x2(%eax)
  80223a:	eb 11                	jmp    80224d <free_block+0x344>
  80223c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80223f:	c1 e0 04             	shl    $0x4,%eax
  802242:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802248:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80224b:	89 02                	mov    %eax,(%edx)
  80224d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802250:	c1 e0 04             	shl    $0x4,%eax
  802253:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802259:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80225c:	89 02                	mov    %eax,(%edx)
  80225e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802261:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802268:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80226b:	c1 e0 04             	shl    $0x4,%eax
  80226e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802273:	8b 00                	mov    (%eax),%eax
  802275:	8d 50 01             	lea    0x1(%eax),%edx
  802278:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80227b:	c1 e0 04             	shl    $0x4,%eax
  80227e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802283:	89 10                	mov    %edx,(%eax)
  802285:	eb 04                	jmp    80228b <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802287:	90                   	nop
  802288:	eb 01                	jmp    80228b <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  80228a:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  80228b:	c9                   	leave  
  80228c:	c3                   	ret    

0080228d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80228d:	55                   	push   %ebp
  80228e:	89 e5                	mov    %esp,%ebp
  802290:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802293:	83 ec 04             	sub    $0x4,%esp
  802296:	68 08 31 80 00       	push   $0x803108
  80229b:	68 d6 00 00 00       	push   $0xd6
  8022a0:	68 ab 30 80 00       	push   $0x8030ab
  8022a5:	e8 ed 01 00 00       	call   802497 <_panic>

008022aa <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  8022aa:	55                   	push   %ebp
  8022ab:	89 e5                	mov    %esp,%ebp
  8022ad:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  8022b0:	83 ec 04             	sub    $0x4,%esp
  8022b3:	68 2c 31 80 00       	push   $0x80312c
  8022b8:	6a 07                	push   $0x7
  8022ba:	68 5b 31 80 00       	push   $0x80315b
  8022bf:	e8 d3 01 00 00       	call   802497 <_panic>

008022c4 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  8022c4:	55                   	push   %ebp
  8022c5:	89 e5                	mov    %esp,%ebp
  8022c7:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  8022ca:	83 ec 04             	sub    $0x4,%esp
  8022cd:	68 6c 31 80 00       	push   $0x80316c
  8022d2:	6a 0b                	push   $0xb
  8022d4:	68 5b 31 80 00       	push   $0x80315b
  8022d9:	e8 b9 01 00 00       	call   802497 <_panic>

008022de <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  8022de:	55                   	push   %ebp
  8022df:	89 e5                	mov    %esp,%ebp
  8022e1:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  8022e4:	83 ec 04             	sub    $0x4,%esp
  8022e7:	68 98 31 80 00       	push   $0x803198
  8022ec:	6a 10                	push   $0x10
  8022ee:	68 5b 31 80 00       	push   $0x80315b
  8022f3:	e8 9f 01 00 00       	call   802497 <_panic>

008022f8 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  8022f8:	55                   	push   %ebp
  8022f9:	89 e5                	mov    %esp,%ebp
  8022fb:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  8022fe:	83 ec 04             	sub    $0x4,%esp
  802301:	68 c8 31 80 00       	push   $0x8031c8
  802306:	6a 15                	push   $0x15
  802308:	68 5b 31 80 00       	push   $0x80315b
  80230d:	e8 85 01 00 00       	call   802497 <_panic>

00802312 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802312:	55                   	push   %ebp
  802313:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802315:	8b 45 08             	mov    0x8(%ebp),%eax
  802318:	8b 40 10             	mov    0x10(%eax),%eax
}
  80231b:	5d                   	pop    %ebp
  80231c:	c3                   	ret    

0080231d <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  80231d:	55                   	push   %ebp
  80231e:	89 e5                	mov    %esp,%ebp
  802320:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802323:	8b 55 08             	mov    0x8(%ebp),%edx
  802326:	89 d0                	mov    %edx,%eax
  802328:	c1 e0 02             	shl    $0x2,%eax
  80232b:	01 d0                	add    %edx,%eax
  80232d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802334:	01 d0                	add    %edx,%eax
  802336:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80233d:	01 d0                	add    %edx,%eax
  80233f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802346:	01 d0                	add    %edx,%eax
  802348:	c1 e0 04             	shl    $0x4,%eax
  80234b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  80234e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802355:	0f 31                	rdtsc  
  802357:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80235a:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  80235d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802360:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802363:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802366:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802369:	eb 46                	jmp    8023b1 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80236b:	0f 31                	rdtsc  
  80236d:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802370:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802373:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802376:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802379:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80237c:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  80237f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802382:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802385:	29 c2                	sub    %eax,%edx
  802387:	89 d0                	mov    %edx,%eax
  802389:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  80238c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80238f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802392:	89 d1                	mov    %edx,%ecx
  802394:	29 c1                	sub    %eax,%ecx
  802396:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802399:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80239c:	39 c2                	cmp    %eax,%edx
  80239e:	0f 97 c0             	seta   %al
  8023a1:	0f b6 c0             	movzbl %al,%eax
  8023a4:	29 c1                	sub    %eax,%ecx
  8023a6:	89 c8                	mov    %ecx,%eax
  8023a8:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  8023ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023ae:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  8023b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023b4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8023b7:	72 b2                	jb     80236b <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  8023b9:	90                   	nop
  8023ba:	c9                   	leave  
  8023bb:	c3                   	ret    

008023bc <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  8023bc:	55                   	push   %ebp
  8023bd:	89 e5                	mov    %esp,%ebp
  8023bf:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  8023c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  8023c9:	eb 03                	jmp    8023ce <busy_wait+0x12>
  8023cb:	ff 45 fc             	incl   -0x4(%ebp)
  8023ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023d1:	3b 45 08             	cmp    0x8(%ebp),%eax
  8023d4:	72 f5                	jb     8023cb <busy_wait+0xf>
	return i;
  8023d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8023d9:	c9                   	leave  
  8023da:	c3                   	ret    

008023db <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  8023db:	55                   	push   %ebp
  8023dc:	89 e5                	mov    %esp,%ebp
  8023de:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  8023e1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8023e5:	74 1c                	je     802403 <init_uspinlock+0x28>
  8023e7:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  8023eb:	74 16                	je     802403 <init_uspinlock+0x28>
  8023ed:	68 f8 31 80 00       	push   $0x8031f8
  8023f2:	68 17 32 80 00       	push   $0x803217
  8023f7:	6a 15                	push   $0x15
  8023f9:	68 2c 32 80 00       	push   $0x80322c
  8023fe:	e8 94 00 00 00       	call   802497 <_panic>
	strcpy(lk->name, name);
  802403:	8b 45 08             	mov    0x8(%ebp),%eax
  802406:	83 c0 04             	add    $0x4,%eax
  802409:	83 ec 08             	sub    $0x8,%esp
  80240c:	ff 75 0c             	pushl  0xc(%ebp)
  80240f:	50                   	push   %eax
  802410:	e8 12 e9 ff ff       	call   800d27 <strcpy>
  802415:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802418:	b8 01 00 00 00       	mov    $0x1,%eax
  80241d:	2b 45 10             	sub    0x10(%ebp),%eax
  802420:	89 c2                	mov    %eax,%edx
  802422:	8b 45 08             	mov    0x8(%ebp),%eax
  802425:	89 10                	mov    %edx,(%eax)
}
  802427:	90                   	nop
  802428:	c9                   	leave  
  802429:	c3                   	ret    

0080242a <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  80242a:	55                   	push   %ebp
  80242b:	89 e5                	mov    %esp,%ebp
  80242d:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802430:	90                   	nop
  802431:	8b 45 08             	mov    0x8(%ebp),%eax
  802434:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802437:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  80243e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802441:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802444:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802447:	f0 87 02             	lock xchg %eax,(%edx)
  80244a:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  80244d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802450:	85 c0                	test   %eax,%eax
  802452:	75 dd                	jne    802431 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802454:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802459:	90                   	nop
  80245a:	c9                   	leave  
  80245b:	c3                   	ret    

0080245c <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  80245c:	55                   	push   %ebp
  80245d:	89 e5                	mov    %esp,%ebp
  80245f:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802462:	8b 45 08             	mov    0x8(%ebp),%eax
  802465:	8b 00                	mov    (%eax),%eax
  802467:	85 c0                	test   %eax,%eax
  802469:	75 18                	jne    802483 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  80246b:	8b 45 08             	mov    0x8(%ebp),%eax
  80246e:	83 c0 04             	add    $0x4,%eax
  802471:	50                   	push   %eax
  802472:	68 3c 32 80 00       	push   $0x80323c
  802477:	6a 30                	push   $0x30
  802479:	68 2c 32 80 00       	push   $0x80322c
  80247e:	e8 14 00 00 00       	call   802497 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802483:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802488:	8b 45 08             	mov    0x8(%ebp),%eax
  80248b:	8b 55 08             	mov    0x8(%ebp),%edx
  80248e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802494:	90                   	nop
  802495:	c9                   	leave  
  802496:	c3                   	ret    

00802497 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802497:	55                   	push   %ebp
  802498:	89 e5                	mov    %esp,%ebp
  80249a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80249d:	8d 45 10             	lea    0x10(%ebp),%eax
  8024a0:	83 c0 04             	add    $0x4,%eax
  8024a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8024a6:	a1 2c 41 80 00       	mov    0x80412c,%eax
  8024ab:	85 c0                	test   %eax,%eax
  8024ad:	74 16                	je     8024c5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8024af:	a1 2c 41 80 00       	mov    0x80412c,%eax
  8024b4:	83 ec 08             	sub    $0x8,%esp
  8024b7:	50                   	push   %eax
  8024b8:	68 5c 32 80 00       	push   $0x80325c
  8024bd:	e8 3d e1 ff ff       	call   8005ff <cprintf>
  8024c2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8024c5:	a1 04 40 80 00       	mov    0x804004,%eax
  8024ca:	83 ec 0c             	sub    $0xc,%esp
  8024cd:	ff 75 0c             	pushl  0xc(%ebp)
  8024d0:	ff 75 08             	pushl  0x8(%ebp)
  8024d3:	50                   	push   %eax
  8024d4:	68 64 32 80 00       	push   $0x803264
  8024d9:	6a 74                	push   $0x74
  8024db:	e8 4c e1 ff ff       	call   80062c <cprintf_colored>
  8024e0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8024e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8024e6:	83 ec 08             	sub    $0x8,%esp
  8024e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8024ec:	50                   	push   %eax
  8024ed:	e8 9e e0 ff ff       	call   800590 <vcprintf>
  8024f2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8024f5:	83 ec 08             	sub    $0x8,%esp
  8024f8:	6a 00                	push   $0x0
  8024fa:	68 8c 32 80 00       	push   $0x80328c
  8024ff:	e8 8c e0 ff ff       	call   800590 <vcprintf>
  802504:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802507:	e8 05 e0 ff ff       	call   800511 <exit>

	// should not return here
	while (1) ;
  80250c:	eb fe                	jmp    80250c <_panic+0x75>

0080250e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80250e:	55                   	push   %ebp
  80250f:	89 e5                	mov    %esp,%ebp
  802511:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802514:	a1 20 40 80 00       	mov    0x804020,%eax
  802519:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80251f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802522:	39 c2                	cmp    %eax,%edx
  802524:	74 14                	je     80253a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802526:	83 ec 04             	sub    $0x4,%esp
  802529:	68 90 32 80 00       	push   $0x803290
  80252e:	6a 26                	push   $0x26
  802530:	68 dc 32 80 00       	push   $0x8032dc
  802535:	e8 5d ff ff ff       	call   802497 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80253a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802541:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802548:	e9 c5 00 00 00       	jmp    802612 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80254d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802550:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802557:	8b 45 08             	mov    0x8(%ebp),%eax
  80255a:	01 d0                	add    %edx,%eax
  80255c:	8b 00                	mov    (%eax),%eax
  80255e:	85 c0                	test   %eax,%eax
  802560:	75 08                	jne    80256a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802562:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802565:	e9 a5 00 00 00       	jmp    80260f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80256a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802571:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802578:	eb 69                	jmp    8025e3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80257a:	a1 20 40 80 00       	mov    0x804020,%eax
  80257f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802585:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802588:	89 d0                	mov    %edx,%eax
  80258a:	01 c0                	add    %eax,%eax
  80258c:	01 d0                	add    %edx,%eax
  80258e:	c1 e0 03             	shl    $0x3,%eax
  802591:	01 c8                	add    %ecx,%eax
  802593:	8a 40 04             	mov    0x4(%eax),%al
  802596:	84 c0                	test   %al,%al
  802598:	75 46                	jne    8025e0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80259a:	a1 20 40 80 00       	mov    0x804020,%eax
  80259f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8025a5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8025a8:	89 d0                	mov    %edx,%eax
  8025aa:	01 c0                	add    %eax,%eax
  8025ac:	01 d0                	add    %edx,%eax
  8025ae:	c1 e0 03             	shl    $0x3,%eax
  8025b1:	01 c8                	add    %ecx,%eax
  8025b3:	8b 00                	mov    (%eax),%eax
  8025b5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8025b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025bb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8025c0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8025c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025c5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8025cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8025cf:	01 c8                	add    %ecx,%eax
  8025d1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8025d3:	39 c2                	cmp    %eax,%edx
  8025d5:	75 09                	jne    8025e0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8025d7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8025de:	eb 15                	jmp    8025f5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8025e0:	ff 45 e8             	incl   -0x18(%ebp)
  8025e3:	a1 20 40 80 00       	mov    0x804020,%eax
  8025e8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8025ee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025f1:	39 c2                	cmp    %eax,%edx
  8025f3:	77 85                	ja     80257a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8025f5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8025f9:	75 14                	jne    80260f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8025fb:	83 ec 04             	sub    $0x4,%esp
  8025fe:	68 e8 32 80 00       	push   $0x8032e8
  802603:	6a 3a                	push   $0x3a
  802605:	68 dc 32 80 00       	push   $0x8032dc
  80260a:	e8 88 fe ff ff       	call   802497 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80260f:	ff 45 f0             	incl   -0x10(%ebp)
  802612:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802615:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802618:	0f 8c 2f ff ff ff    	jl     80254d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80261e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802625:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80262c:	eb 26                	jmp    802654 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80262e:	a1 20 40 80 00       	mov    0x804020,%eax
  802633:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802639:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80263c:	89 d0                	mov    %edx,%eax
  80263e:	01 c0                	add    %eax,%eax
  802640:	01 d0                	add    %edx,%eax
  802642:	c1 e0 03             	shl    $0x3,%eax
  802645:	01 c8                	add    %ecx,%eax
  802647:	8a 40 04             	mov    0x4(%eax),%al
  80264a:	3c 01                	cmp    $0x1,%al
  80264c:	75 03                	jne    802651 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80264e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802651:	ff 45 e0             	incl   -0x20(%ebp)
  802654:	a1 20 40 80 00       	mov    0x804020,%eax
  802659:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80265f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802662:	39 c2                	cmp    %eax,%edx
  802664:	77 c8                	ja     80262e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802666:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802669:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80266c:	74 14                	je     802682 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80266e:	83 ec 04             	sub    $0x4,%esp
  802671:	68 3c 33 80 00       	push   $0x80333c
  802676:	6a 44                	push   $0x44
  802678:	68 dc 32 80 00       	push   $0x8032dc
  80267d:	e8 15 fe ff ff       	call   802497 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802682:	90                   	nop
  802683:	c9                   	leave  
  802684:	c3                   	ret    
  802685:	66 90                	xchg   %ax,%ax
  802687:	90                   	nop

00802688 <__udivdi3>:
  802688:	55                   	push   %ebp
  802689:	57                   	push   %edi
  80268a:	56                   	push   %esi
  80268b:	53                   	push   %ebx
  80268c:	83 ec 1c             	sub    $0x1c,%esp
  80268f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802693:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802697:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80269b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80269f:	89 ca                	mov    %ecx,%edx
  8026a1:	89 f8                	mov    %edi,%eax
  8026a3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8026a7:	85 f6                	test   %esi,%esi
  8026a9:	75 2d                	jne    8026d8 <__udivdi3+0x50>
  8026ab:	39 cf                	cmp    %ecx,%edi
  8026ad:	77 65                	ja     802714 <__udivdi3+0x8c>
  8026af:	89 fd                	mov    %edi,%ebp
  8026b1:	85 ff                	test   %edi,%edi
  8026b3:	75 0b                	jne    8026c0 <__udivdi3+0x38>
  8026b5:	b8 01 00 00 00       	mov    $0x1,%eax
  8026ba:	31 d2                	xor    %edx,%edx
  8026bc:	f7 f7                	div    %edi
  8026be:	89 c5                	mov    %eax,%ebp
  8026c0:	31 d2                	xor    %edx,%edx
  8026c2:	89 c8                	mov    %ecx,%eax
  8026c4:	f7 f5                	div    %ebp
  8026c6:	89 c1                	mov    %eax,%ecx
  8026c8:	89 d8                	mov    %ebx,%eax
  8026ca:	f7 f5                	div    %ebp
  8026cc:	89 cf                	mov    %ecx,%edi
  8026ce:	89 fa                	mov    %edi,%edx
  8026d0:	83 c4 1c             	add    $0x1c,%esp
  8026d3:	5b                   	pop    %ebx
  8026d4:	5e                   	pop    %esi
  8026d5:	5f                   	pop    %edi
  8026d6:	5d                   	pop    %ebp
  8026d7:	c3                   	ret    
  8026d8:	39 ce                	cmp    %ecx,%esi
  8026da:	77 28                	ja     802704 <__udivdi3+0x7c>
  8026dc:	0f bd fe             	bsr    %esi,%edi
  8026df:	83 f7 1f             	xor    $0x1f,%edi
  8026e2:	75 40                	jne    802724 <__udivdi3+0x9c>
  8026e4:	39 ce                	cmp    %ecx,%esi
  8026e6:	72 0a                	jb     8026f2 <__udivdi3+0x6a>
  8026e8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8026ec:	0f 87 9e 00 00 00    	ja     802790 <__udivdi3+0x108>
  8026f2:	b8 01 00 00 00       	mov    $0x1,%eax
  8026f7:	89 fa                	mov    %edi,%edx
  8026f9:	83 c4 1c             	add    $0x1c,%esp
  8026fc:	5b                   	pop    %ebx
  8026fd:	5e                   	pop    %esi
  8026fe:	5f                   	pop    %edi
  8026ff:	5d                   	pop    %ebp
  802700:	c3                   	ret    
  802701:	8d 76 00             	lea    0x0(%esi),%esi
  802704:	31 ff                	xor    %edi,%edi
  802706:	31 c0                	xor    %eax,%eax
  802708:	89 fa                	mov    %edi,%edx
  80270a:	83 c4 1c             	add    $0x1c,%esp
  80270d:	5b                   	pop    %ebx
  80270e:	5e                   	pop    %esi
  80270f:	5f                   	pop    %edi
  802710:	5d                   	pop    %ebp
  802711:	c3                   	ret    
  802712:	66 90                	xchg   %ax,%ax
  802714:	89 d8                	mov    %ebx,%eax
  802716:	f7 f7                	div    %edi
  802718:	31 ff                	xor    %edi,%edi
  80271a:	89 fa                	mov    %edi,%edx
  80271c:	83 c4 1c             	add    $0x1c,%esp
  80271f:	5b                   	pop    %ebx
  802720:	5e                   	pop    %esi
  802721:	5f                   	pop    %edi
  802722:	5d                   	pop    %ebp
  802723:	c3                   	ret    
  802724:	bd 20 00 00 00       	mov    $0x20,%ebp
  802729:	89 eb                	mov    %ebp,%ebx
  80272b:	29 fb                	sub    %edi,%ebx
  80272d:	89 f9                	mov    %edi,%ecx
  80272f:	d3 e6                	shl    %cl,%esi
  802731:	89 c5                	mov    %eax,%ebp
  802733:	88 d9                	mov    %bl,%cl
  802735:	d3 ed                	shr    %cl,%ebp
  802737:	89 e9                	mov    %ebp,%ecx
  802739:	09 f1                	or     %esi,%ecx
  80273b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80273f:	89 f9                	mov    %edi,%ecx
  802741:	d3 e0                	shl    %cl,%eax
  802743:	89 c5                	mov    %eax,%ebp
  802745:	89 d6                	mov    %edx,%esi
  802747:	88 d9                	mov    %bl,%cl
  802749:	d3 ee                	shr    %cl,%esi
  80274b:	89 f9                	mov    %edi,%ecx
  80274d:	d3 e2                	shl    %cl,%edx
  80274f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802753:	88 d9                	mov    %bl,%cl
  802755:	d3 e8                	shr    %cl,%eax
  802757:	09 c2                	or     %eax,%edx
  802759:	89 d0                	mov    %edx,%eax
  80275b:	89 f2                	mov    %esi,%edx
  80275d:	f7 74 24 0c          	divl   0xc(%esp)
  802761:	89 d6                	mov    %edx,%esi
  802763:	89 c3                	mov    %eax,%ebx
  802765:	f7 e5                	mul    %ebp
  802767:	39 d6                	cmp    %edx,%esi
  802769:	72 19                	jb     802784 <__udivdi3+0xfc>
  80276b:	74 0b                	je     802778 <__udivdi3+0xf0>
  80276d:	89 d8                	mov    %ebx,%eax
  80276f:	31 ff                	xor    %edi,%edi
  802771:	e9 58 ff ff ff       	jmp    8026ce <__udivdi3+0x46>
  802776:	66 90                	xchg   %ax,%ax
  802778:	8b 54 24 08          	mov    0x8(%esp),%edx
  80277c:	89 f9                	mov    %edi,%ecx
  80277e:	d3 e2                	shl    %cl,%edx
  802780:	39 c2                	cmp    %eax,%edx
  802782:	73 e9                	jae    80276d <__udivdi3+0xe5>
  802784:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802787:	31 ff                	xor    %edi,%edi
  802789:	e9 40 ff ff ff       	jmp    8026ce <__udivdi3+0x46>
  80278e:	66 90                	xchg   %ax,%ax
  802790:	31 c0                	xor    %eax,%eax
  802792:	e9 37 ff ff ff       	jmp    8026ce <__udivdi3+0x46>
  802797:	90                   	nop

00802798 <__umoddi3>:
  802798:	55                   	push   %ebp
  802799:	57                   	push   %edi
  80279a:	56                   	push   %esi
  80279b:	53                   	push   %ebx
  80279c:	83 ec 1c             	sub    $0x1c,%esp
  80279f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8027a3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8027a7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8027ab:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8027af:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8027b3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8027b7:	89 f3                	mov    %esi,%ebx
  8027b9:	89 fa                	mov    %edi,%edx
  8027bb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8027bf:	89 34 24             	mov    %esi,(%esp)
  8027c2:	85 c0                	test   %eax,%eax
  8027c4:	75 1a                	jne    8027e0 <__umoddi3+0x48>
  8027c6:	39 f7                	cmp    %esi,%edi
  8027c8:	0f 86 a2 00 00 00    	jbe    802870 <__umoddi3+0xd8>
  8027ce:	89 c8                	mov    %ecx,%eax
  8027d0:	89 f2                	mov    %esi,%edx
  8027d2:	f7 f7                	div    %edi
  8027d4:	89 d0                	mov    %edx,%eax
  8027d6:	31 d2                	xor    %edx,%edx
  8027d8:	83 c4 1c             	add    $0x1c,%esp
  8027db:	5b                   	pop    %ebx
  8027dc:	5e                   	pop    %esi
  8027dd:	5f                   	pop    %edi
  8027de:	5d                   	pop    %ebp
  8027df:	c3                   	ret    
  8027e0:	39 f0                	cmp    %esi,%eax
  8027e2:	0f 87 ac 00 00 00    	ja     802894 <__umoddi3+0xfc>
  8027e8:	0f bd e8             	bsr    %eax,%ebp
  8027eb:	83 f5 1f             	xor    $0x1f,%ebp
  8027ee:	0f 84 ac 00 00 00    	je     8028a0 <__umoddi3+0x108>
  8027f4:	bf 20 00 00 00       	mov    $0x20,%edi
  8027f9:	29 ef                	sub    %ebp,%edi
  8027fb:	89 fe                	mov    %edi,%esi
  8027fd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802801:	89 e9                	mov    %ebp,%ecx
  802803:	d3 e0                	shl    %cl,%eax
  802805:	89 d7                	mov    %edx,%edi
  802807:	89 f1                	mov    %esi,%ecx
  802809:	d3 ef                	shr    %cl,%edi
  80280b:	09 c7                	or     %eax,%edi
  80280d:	89 e9                	mov    %ebp,%ecx
  80280f:	d3 e2                	shl    %cl,%edx
  802811:	89 14 24             	mov    %edx,(%esp)
  802814:	89 d8                	mov    %ebx,%eax
  802816:	d3 e0                	shl    %cl,%eax
  802818:	89 c2                	mov    %eax,%edx
  80281a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80281e:	d3 e0                	shl    %cl,%eax
  802820:	89 44 24 04          	mov    %eax,0x4(%esp)
  802824:	8b 44 24 08          	mov    0x8(%esp),%eax
  802828:	89 f1                	mov    %esi,%ecx
  80282a:	d3 e8                	shr    %cl,%eax
  80282c:	09 d0                	or     %edx,%eax
  80282e:	d3 eb                	shr    %cl,%ebx
  802830:	89 da                	mov    %ebx,%edx
  802832:	f7 f7                	div    %edi
  802834:	89 d3                	mov    %edx,%ebx
  802836:	f7 24 24             	mull   (%esp)
  802839:	89 c6                	mov    %eax,%esi
  80283b:	89 d1                	mov    %edx,%ecx
  80283d:	39 d3                	cmp    %edx,%ebx
  80283f:	0f 82 87 00 00 00    	jb     8028cc <__umoddi3+0x134>
  802845:	0f 84 91 00 00 00    	je     8028dc <__umoddi3+0x144>
  80284b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80284f:	29 f2                	sub    %esi,%edx
  802851:	19 cb                	sbb    %ecx,%ebx
  802853:	89 d8                	mov    %ebx,%eax
  802855:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802859:	d3 e0                	shl    %cl,%eax
  80285b:	89 e9                	mov    %ebp,%ecx
  80285d:	d3 ea                	shr    %cl,%edx
  80285f:	09 d0                	or     %edx,%eax
  802861:	89 e9                	mov    %ebp,%ecx
  802863:	d3 eb                	shr    %cl,%ebx
  802865:	89 da                	mov    %ebx,%edx
  802867:	83 c4 1c             	add    $0x1c,%esp
  80286a:	5b                   	pop    %ebx
  80286b:	5e                   	pop    %esi
  80286c:	5f                   	pop    %edi
  80286d:	5d                   	pop    %ebp
  80286e:	c3                   	ret    
  80286f:	90                   	nop
  802870:	89 fd                	mov    %edi,%ebp
  802872:	85 ff                	test   %edi,%edi
  802874:	75 0b                	jne    802881 <__umoddi3+0xe9>
  802876:	b8 01 00 00 00       	mov    $0x1,%eax
  80287b:	31 d2                	xor    %edx,%edx
  80287d:	f7 f7                	div    %edi
  80287f:	89 c5                	mov    %eax,%ebp
  802881:	89 f0                	mov    %esi,%eax
  802883:	31 d2                	xor    %edx,%edx
  802885:	f7 f5                	div    %ebp
  802887:	89 c8                	mov    %ecx,%eax
  802889:	f7 f5                	div    %ebp
  80288b:	89 d0                	mov    %edx,%eax
  80288d:	e9 44 ff ff ff       	jmp    8027d6 <__umoddi3+0x3e>
  802892:	66 90                	xchg   %ax,%ax
  802894:	89 c8                	mov    %ecx,%eax
  802896:	89 f2                	mov    %esi,%edx
  802898:	83 c4 1c             	add    $0x1c,%esp
  80289b:	5b                   	pop    %ebx
  80289c:	5e                   	pop    %esi
  80289d:	5f                   	pop    %edi
  80289e:	5d                   	pop    %ebp
  80289f:	c3                   	ret    
  8028a0:	3b 04 24             	cmp    (%esp),%eax
  8028a3:	72 06                	jb     8028ab <__umoddi3+0x113>
  8028a5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8028a9:	77 0f                	ja     8028ba <__umoddi3+0x122>
  8028ab:	89 f2                	mov    %esi,%edx
  8028ad:	29 f9                	sub    %edi,%ecx
  8028af:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8028b3:	89 14 24             	mov    %edx,(%esp)
  8028b6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8028ba:	8b 44 24 04          	mov    0x4(%esp),%eax
  8028be:	8b 14 24             	mov    (%esp),%edx
  8028c1:	83 c4 1c             	add    $0x1c,%esp
  8028c4:	5b                   	pop    %ebx
  8028c5:	5e                   	pop    %esi
  8028c6:	5f                   	pop    %edi
  8028c7:	5d                   	pop    %ebp
  8028c8:	c3                   	ret    
  8028c9:	8d 76 00             	lea    0x0(%esi),%esi
  8028cc:	2b 04 24             	sub    (%esp),%eax
  8028cf:	19 fa                	sbb    %edi,%edx
  8028d1:	89 d1                	mov    %edx,%ecx
  8028d3:	89 c6                	mov    %eax,%esi
  8028d5:	e9 71 ff ff ff       	jmp    80284b <__umoddi3+0xb3>
  8028da:	66 90                	xchg   %ax,%ax
  8028dc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8028e0:	72 ea                	jb     8028cc <__umoddi3+0x134>
  8028e2:	89 d9                	mov    %ebx,%ecx
  8028e4:	e9 62 ff ff ff       	jmp    80284b <__umoddi3+0xb3>
