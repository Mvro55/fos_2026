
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
  800048:	e8 20 1f 00 00       	call   801f6d <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 60 2f 80 00       	push   $0x802f60
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 ce 1b 00 00       	call   801c2e <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 62 2f 80 00       	push   $0x802f62
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 b8 1b 00 00       	call   801c2e <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int *finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 6b 2f 80 00       	push   $0x802f6b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 a2 1b 00 00       	call   801c2e <sget>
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
  8000ab:	e8 75 28 00 00       	call   802925 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 7b 2f 80 00       	push   $0x802f7b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 5e 28 00 00       	call   802925 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 84 2f 80 00       	push   $0x802f84
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 47 28 00 00       	call   802925 <get_semaphore>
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
  8000f8:	e8 31 1b 00 00       	call   801c2e <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 84 2f 80 00       	push   $0x802f84
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 1b 1b 00 00       	call   801c2e <sget>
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
  80014d:	e8 2c 28 00 00       	call   80297e <env_sleep>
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
  800193:	e8 e6 27 00 00       	call   80297e <env_sleep>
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
  8001d7:	e8 a2 27 00 00       	call   80297e <env_sleep>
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
  8001ef:	e8 65 27 00 00       	call   802959 <signal_semaphore>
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
  800209:	e8 af 28 00 00       	call   802abd <release_uspinlock>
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
  800221:	e8 33 27 00 00       	call   802959 <signal_semaphore>
  800226:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800229:	83 ec 0c             	sub    $0xc,%esp
  80022c:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022f:	e8 0b 27 00 00       	call   80293f <wait_semaphore>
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
  80024a:	e8 0a 27 00 00       	call   802959 <signal_semaphore>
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
  800264:	e8 22 28 00 00       	call   802a8b <acquire_uspinlock>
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
  80027f:	e8 39 28 00 00       	call   802abd <release_uspinlock>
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
  800289:	e8 4e 1a 00 00       	call   801cdc <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800291:	8b 00                	mov    (%eax),%eax
  800293:	8d 50 01             	lea    0x1(%eax),%edx
  800296:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800299:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029b:	e8 56 1a 00 00       	call   801cf6 <sys_unlock_cons>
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
  8002af:	e8 a0 1c 00 00       	call   801f54 <sys_getenvindex>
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
  800320:	bb 13 31 80 00       	mov    $0x803113,%ebx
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
  800358:	e8 f7 1d 00 00       	call   802154 <sys_utilities>
  80035d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800360:	e8 77 19 00 00       	call   801cdc <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800365:	83 ec 0c             	sub    $0xc,%esp
  800368:	68 b0 2f 80 00       	push   $0x802fb0
  80036d:	e8 8d 02 00 00       	call   8005ff <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800375:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800378:	85 c0                	test   %eax,%eax
  80037a:	74 58                	je     8003d4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037c:	e8 f1 1d 00 00       	call   802172 <sys_get_optimal_num_faults>
  800381:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800384:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80038a:	bb 77 31 80 00       	mov    $0x803177,%ebx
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
  8003b7:	e8 98 1d 00 00       	call   802154 <sys_utilities>
  8003bc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003bf:	83 ec 08             	sub    $0x8,%esp
  8003c2:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c5:	68 d8 2f 80 00       	push   $0x802fd8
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
  8003ef:	68 fc 2f 80 00       	push   $0x802ffc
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
  800420:	68 28 30 80 00       	push   $0x803028
  800425:	e8 d5 01 00 00       	call   8005ff <cprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042d:	a1 20 40 80 00       	mov    0x804020,%eax
  800432:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800438:	83 ec 08             	sub    $0x8,%esp
  80043b:	50                   	push   %eax
  80043c:	68 85 30 80 00       	push   $0x803085
  800441:	e8 b9 01 00 00       	call   8005ff <cprintf>
  800446:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800449:	83 ec 0c             	sub    $0xc,%esp
  80044c:	68 9e 30 80 00       	push   $0x80309e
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
  80047a:	68 ba 30 80 00       	push   $0x8030ba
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
  800493:	68 c9 30 80 00       	push   $0x8030c9
  800498:	e8 62 01 00 00       	call   8005ff <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a0:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 d0 30 80 00       	push   $0x8030d0
  8004b4:	e8 46 01 00 00       	call   8005ff <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bc:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c1:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004c7:	83 ec 08             	sub    $0x8,%esp
  8004ca:	50                   	push   %eax
  8004cb:	68 f0 30 80 00       	push   $0x8030f0
  8004d0:	e8 2a 01 00 00       	call   8005ff <cprintf>
  8004d5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d8:	83 ec 0c             	sub    $0xc,%esp
  8004db:	68 b0 2f 80 00       	push   $0x802fb0
  8004e0:	e8 1a 01 00 00       	call   8005ff <cprintf>
  8004e5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e8:	e8 09 18 00 00       	call   801cf6 <sys_unlock_cons>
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
  800506:	e8 15 1a 00 00       	call   801f20 <sys_destroy_env>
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
  800517:	e8 6a 1a 00 00       	call   801f86 <sys_exit_env>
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
  80056a:	e8 29 17 00 00       	call   801c98 <sys_cputs>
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
  8005e8:	e8 ab 16 00 00       	call   801c98 <sys_cputs>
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
  800677:	e8 60 16 00 00       	call   801cdc <sys_lock_cons>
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
  800697:	e8 5a 16 00 00       	call   801cf6 <sys_unlock_cons>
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
  8006e1:	e8 02 26 00 00       	call   802ce8 <__udivdi3>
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
  800731:	e8 c2 26 00 00       	call   802df8 <__umoddi3>
  800736:	83 c4 10             	add    $0x10,%esp
  800739:	05 f4 33 80 00       	add    $0x8033f4,%eax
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
  80088c:	8b 04 85 18 34 80 00 	mov    0x803418(,%eax,4),%eax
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
  80096d:	8b 34 9d 60 32 80 00 	mov    0x803260(,%ebx,4),%esi
  800974:	85 f6                	test   %esi,%esi
  800976:	75 19                	jne    800991 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800978:	53                   	push   %ebx
  800979:	68 05 34 80 00       	push   $0x803405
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
  800992:	68 0e 34 80 00       	push   $0x80340e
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
  8009bf:	be 11 34 80 00       	mov    $0x803411,%esi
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
  8014f3:	e8 e8 0c 00 00       	call   8021e0 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f8:	e8 92 0b 00 00       	call   80208f <sys_get_uheap_strategy>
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
  801526:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801529:	83 ec 0c             	sub    $0xc,%esp
  80152c:	68 00 10 00 00       	push   $0x1000
  801531:	e8 52 01 00 00       	call   801688 <malloc>
  801536:	83 c4 10             	add    $0x10,%esp
  801539:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  80153c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801540:	75 0a                	jne    80154c <create_buddy_space+0x29>
			return NULL;
  801542:	b8 00 00 00 00       	mov    $0x0,%eax
  801547:	e9 9f 00 00 00       	jmp    8015eb <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  80154c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80154f:	a1 20 41 80 00       	mov    0x804120,%eax
  801554:	29 c2                	sub    %eax,%edx
  801556:	89 d0                	mov    %edx,%eax
  801558:	c1 e8 0c             	shr    $0xc,%eax
  80155b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  80155e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801561:	01 c0                	add    %eax,%eax
  801563:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  80156a:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  80156e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801571:	05 00 08 00 00       	add    $0x800,%eax
  801576:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801579:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80157c:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  80157f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801582:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801586:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80158a:	75 14                	jne    8015a0 <create_buddy_space+0x7d>
  80158c:	83 ec 04             	sub    $0x4,%esp
  80158f:	68 88 35 80 00       	push   $0x803588
  801594:	6a 2f                	push   $0x2f
  801596:	68 ab 35 80 00       	push   $0x8035ab
  80159b:	e8 58 15 00 00       	call   802af8 <_panic>
  8015a0:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8015a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015a9:	89 50 02             	mov    %edx,0x2(%eax)
  8015ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015af:	8b 40 02             	mov    0x2(%eax),%eax
  8015b2:	85 c0                	test   %eax,%eax
  8015b4:	74 0d                	je     8015c3 <create_buddy_space+0xa0>
  8015b6:	a1 10 41 80 00       	mov    0x804110,%eax
  8015bb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8015be:	89 50 06             	mov    %edx,0x6(%eax)
  8015c1:	eb 08                	jmp    8015cb <create_buddy_space+0xa8>
  8015c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015c6:	a3 14 41 80 00       	mov    %eax,0x804114
  8015cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015ce:	a3 10 41 80 00       	mov    %eax,0x804110
  8015d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015d6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8015dd:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8015e2:	40                   	inc    %eax
  8015e3:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  8015e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8015eb:	c9                   	leave  
  8015ec:	c3                   	ret    

008015ed <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8015ed:	55                   	push   %ebp
  8015ee:	89 e5                	mov    %esp,%ebp
  8015f0:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  8015f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  8015f9:	a1 20 41 80 00       	mov    0x804120,%eax
  8015fe:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801601:	72 16                	jb     801619 <delete_buddy_space+0x2c>
  801603:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801608:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80160b:	73 0c                	jae    801619 <delete_buddy_space+0x2c>
  80160d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801610:	25 ff 0f 00 00       	and    $0xfff,%eax
  801615:	85 c0                	test   %eax,%eax
  801617:	74 14                	je     80162d <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801619:	ff 75 f4             	pushl  -0xc(%ebp)
  80161c:	68 b8 35 80 00       	push   $0x8035b8
  801621:	6a 3e                	push   $0x3e
  801623:	68 ab 35 80 00       	push   $0x8035ab
  801628:	e8 cb 14 00 00       	call   802af8 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  80162d:	a1 20 41 80 00       	mov    0x804120,%eax
  801632:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801635:	29 c2                	sub    %eax,%edx
  801637:	89 d0                	mov    %edx,%eax
  801639:	c1 e8 0c             	shr    $0xc,%eax
  80163c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  80163f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801642:	01 c0                	add    %eax,%eax
  801644:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80164b:	c1 e8 1c             	shr    $0x1c,%eax
  80164e:	83 f8 02             	cmp    $0x2,%eax
  801651:	74 14                	je     801667 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801653:	ff 75 f4             	pushl  -0xc(%ebp)
  801656:	68 e4 35 80 00       	push   $0x8035e4
  80165b:	6a 41                	push   $0x41
  80165d:	68 ab 35 80 00       	push   $0x8035ab
  801662:	e8 91 14 00 00       	call   802af8 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801667:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80166a:	01 c0                	add    %eax,%eax
  80166c:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801673:	01 00 00 10 
		free(va);
  801677:	83 ec 0c             	sub    $0xc,%esp
  80167a:	ff 75 08             	pushl  0x8(%ebp)
  80167d:	e8 8e 02 00 00       	call   801910 <free>
  801682:	83 c4 10             	add    $0x10,%esp
}
  801685:	90                   	nop
  801686:	c9                   	leave  
  801687:	c3                   	ret    

00801688 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801688:	55                   	push   %ebp
  801689:	89 e5                	mov    %esp,%ebp
  80168b:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80168e:	e8 51 fe ff ff       	call   8014e4 <uheap_init>
	if (size == 0) return NULL ;
  801693:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801697:	75 0a                	jne    8016a3 <malloc+0x1b>
  801699:	b8 00 00 00 00       	mov    $0x0,%eax
  80169e:	e9 6b 02 00 00       	jmp    80190e <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  8016a3:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  8016aa:	77 13                	ja     8016bf <malloc+0x37>
			return alloc_block(size);
  8016ac:	83 ec 0c             	sub    $0xc,%esp
  8016af:	ff 75 08             	pushl  0x8(%ebp)
  8016b2:	e8 e4 0b 00 00       	call   80229b <alloc_block>
  8016b7:	83 c4 10             	add    $0x10,%esp
  8016ba:	e9 4f 02 00 00       	jmp    80190e <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  8016bf:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8016c6:	76 0a                	jbe    8016d2 <malloc+0x4a>
			return NULL;
  8016c8:	b8 00 00 00 00       	mov    $0x0,%eax
  8016cd:	e9 3c 02 00 00       	jmp    80190e <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8016d2:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8016d9:	8b 55 08             	mov    0x8(%ebp),%edx
  8016dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8016df:	01 d0                	add    %edx,%eax
  8016e1:	48                   	dec    %eax
  8016e2:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8016e5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8016e8:	ba 00 00 00 00       	mov    $0x0,%edx
  8016ed:	f7 75 d4             	divl   -0x2c(%ebp)
  8016f0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8016f3:	29 d0                	sub    %edx,%eax
  8016f5:	c1 e8 0c             	shr    $0xc,%eax
  8016f8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8016fb:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801702:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801705:	01 c0                	add    %eax,%eax
  801707:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  80170a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80170d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801714:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801717:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  80171e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801725:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80172c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801733:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80173a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801741:	eb 64                	jmp    8017a7 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801743:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801746:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80174b:	01 c0                	add    %eax,%eax
  80174d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801754:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801759:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  80175c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80175f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801762:	75 0e                	jne    801772 <malloc+0xea>
			{
				exLink = cur;
  801764:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801767:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  80176a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80176d:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801770:	eb 3b                	jmp    8017ad <malloc+0x125>
			}
			if (len > wLen)
  801772:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801775:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801778:	76 12                	jbe    80178c <malloc+0x104>
			{
				wLen = len;
  80177a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80177d:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801780:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801783:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801786:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801789:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  80178c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80178f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801792:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801795:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80179a:	01 c0                	add    %eax,%eax
  80179c:	40                   	inc    %eax
  80179d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  8017a7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017ab:	75 96                	jne    801743 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  8017ad:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8017b1:	74 4f                	je     801802 <malloc+0x17a>
		{
			idx = exLink - 1;
  8017b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017b6:	48                   	dec    %eax
  8017b7:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  8017ba:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8017be:	75 1c                	jne    8017dc <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  8017c0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017c3:	01 c0                	add    %eax,%eax
  8017c5:	40                   	inc    %eax
  8017c6:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8017cd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8017d0:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8017d7:	e9 e2 00 00 00       	jmp    8018be <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  8017dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017df:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8017e4:	01 c0                	add    %eax,%eax
  8017e6:	8d 50 01             	lea    0x1(%eax),%edx
  8017e9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017ec:	01 c0                	add    %eax,%eax
  8017ee:	40                   	inc    %eax
  8017ef:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017f6:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  8017fd:	e9 bc 00 00 00       	jmp    8018be <malloc+0x236>
		}
		else if (wLen > need)
  801802:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801805:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801808:	76 77                	jbe    801881 <malloc+0x1f9>
		{
			idx = wLink - 1;
  80180a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80180d:	48                   	dec    %eax
  80180e:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801811:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801814:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801817:	01 d0                	add    %edx,%eax
  801819:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  80181c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80181f:	01 c0                	add    %eax,%eax
  801821:	89 c2                	mov    %eax,%edx
  801823:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801826:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801829:	0d 00 00 00 30       	or     $0x30000000,%eax
  80182e:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801835:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801838:	01 c0                	add    %eax,%eax
  80183a:	8d 50 01             	lea    0x1(%eax),%edx
  80183d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801840:	01 c0                	add    %eax,%eax
  801842:	40                   	inc    %eax
  801843:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80184a:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801851:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801855:	75 12                	jne    801869 <malloc+0x1e1>
				__uhm[head] = r + 1;
  801857:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80185a:	8d 50 01             	lea    0x1(%eax),%edx
  80185d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801860:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801867:	eb 55                	jmp    8018be <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801869:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80186c:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801871:	01 c0                	add    %eax,%eax
  801873:	40                   	inc    %eax
  801874:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801877:	42                   	inc    %edx
  801878:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80187f:	eb 3d                	jmp    8018be <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801881:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801887:	a1 20 41 80 00       	mov    0x804120,%eax
  80188c:	29 c2                	sub    %eax,%edx
  80188e:	89 d0                	mov    %edx,%eax
  801890:	c1 e8 0c             	shr    $0xc,%eax
  801893:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801896:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801899:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80189c:	01 d0                	add    %edx,%eax
  80189e:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8018a1:	76 07                	jbe    8018aa <malloc+0x222>
				return NULL;
  8018a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8018a8:	eb 64                	jmp    80190e <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  8018aa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018ad:	c1 e0 0c             	shl    $0xc,%eax
  8018b0:	89 c2                	mov    %eax,%edx
  8018b2:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018b7:	01 d0                	add    %edx,%eax
  8018b9:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  8018be:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018c1:	01 c0                	add    %eax,%eax
  8018c3:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8018c6:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  8018cc:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  8018d3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018d6:	01 c0                	add    %eax,%eax
  8018d8:	40                   	inc    %eax
  8018d9:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8018e0:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  8018e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018e7:	c1 e0 0c             	shl    $0xc,%eax
  8018ea:	89 c2                	mov    %eax,%edx
  8018ec:	a1 20 41 80 00       	mov    0x804120,%eax
  8018f1:	01 d0                	add    %edx,%eax
  8018f3:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  8018f6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018f9:	c1 e0 0c             	shl    $0xc,%eax
  8018fc:	83 ec 08             	sub    $0x8,%esp
  8018ff:	50                   	push   %eax
  801900:	ff 75 b8             	pushl  -0x48(%ebp)
  801903:	e8 bc 08 00 00       	call   8021c4 <sys_allocate_user_mem>
  801908:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  80190b:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80190e:	c9                   	leave  
  80190f:	c3                   	ret    

00801910 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801910:	55                   	push   %ebp
  801911:	89 e5                	mov    %esp,%ebp
  801913:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801916:	8b 45 08             	mov    0x8(%ebp),%eax
  801919:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  80191c:	a1 20 41 80 00       	mov    0x804120,%eax
  801921:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801924:	72 0a                	jb     801930 <free+0x20>
  801926:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80192b:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  80192e:	72 17                	jb     801947 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801930:	ff 75 d4             	pushl  -0x2c(%ebp)
  801933:	68 18 36 80 00       	push   $0x803618
  801938:	68 a8 00 00 00       	push   $0xa8
  80193d:	68 ab 35 80 00       	push   $0x8035ab
  801942:	e8 b1 11 00 00       	call   802af8 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801947:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80194a:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80194d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801950:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801955:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801958:	a1 20 41 80 00       	mov    0x804120,%eax
  80195d:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801960:	29 c2                	sub    %eax,%edx
  801962:	89 d0                	mov    %edx,%eax
  801964:	c1 e8 0c             	shr    $0xc,%eax
  801967:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  80196a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80196d:	01 c0                	add    %eax,%eax
  80196f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801976:	c1 e8 1c             	shr    $0x1c,%eax
  801979:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  80197c:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801980:	75 1b                	jne    80199d <free+0x8d>
  801982:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801985:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801988:	74 13                	je     80199d <free+0x8d>
		{
			free_block(virtual_address);
  80198a:	83 ec 0c             	sub    $0xc,%esp
  80198d:	ff 75 08             	pushl  0x8(%ebp)
  801990:	e8 d5 0b 00 00       	call   80256a <free_block>
  801995:	83 c4 10             	add    $0x10,%esp
			return;
  801998:	e9 58 02 00 00       	jmp    801bf5 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  80199d:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  8019a1:	75 08                	jne    8019ab <free+0x9b>
  8019a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019a6:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8019a9:	74 17                	je     8019c2 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  8019ab:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019ae:	68 18 36 80 00       	push   $0x803618
  8019b3:	68 b4 00 00 00       	push   $0xb4
  8019b8:	68 ab 35 80 00       	push   $0x8035ab
  8019bd:	e8 36 11 00 00       	call   802af8 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  8019c2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8019c5:	01 c0                	add    %eax,%eax
  8019c7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019ce:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8019d3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  8019d6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8019d9:	c1 e0 0c             	shl    $0xc,%eax
  8019dc:	83 ec 08             	sub    $0x8,%esp
  8019df:	50                   	push   %eax
  8019e0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019e3:	e8 c0 07 00 00       	call   8021a8 <sys_free_user_mem>
  8019e8:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8019eb:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  8019f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8019f5:	01 c0                	add    %eax,%eax
  8019f7:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8019fa:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a00:	a1 20 41 80 00       	mov    0x804120,%eax
  801a05:	29 c2                	sub    %eax,%edx
  801a07:	89 d0                	mov    %edx,%eax
  801a09:	c1 e8 0c             	shr    $0xc,%eax
  801a0c:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801a0f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a16:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a1d:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801a20:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a27:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801a2a:	eb 21                	jmp    801a4d <free+0x13d>
		{
			pp = prv;
  801a2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a2f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801a32:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801a38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a3b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801a40:	01 c0                	add    %eax,%eax
  801a42:	40                   	inc    %eax
  801a43:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a4a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801a4d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a51:	74 09                	je     801a5c <free+0x14c>
  801a53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a56:	48                   	dec    %eax
  801a57:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801a5a:	72 d0                	jb     801a2c <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801a5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a5f:	01 c0                	add    %eax,%eax
  801a61:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a68:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801a6c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a6f:	01 c0                	add    %eax,%eax
  801a71:	40                   	inc    %eax
  801a72:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a79:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801a7d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a80:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801a83:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801a86:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801a89:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a8c:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801a8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a92:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801a95:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a99:	74 6b                	je     801b06 <free+0x1f6>
  801a9b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a9e:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801aa1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801aa4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801aa7:	01 d0                	add    %edx,%eax
  801aa9:	39 c1                	cmp    %eax,%ecx
  801aab:	75 59                	jne    801b06 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801aad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ab0:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ab5:	01 c0                	add    %eax,%eax
  801ab7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801abe:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801ac3:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801ac6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ac9:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ace:	01 c0                	add    %eax,%eax
  801ad0:	40                   	inc    %eax
  801ad1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ad8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801adb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ade:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ae3:	01 c0                	add    %eax,%eax
  801ae5:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801aec:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801af0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801af3:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801af8:	01 c0                	add    %eax,%eax
  801afa:	40                   	inc    %eax
  801afb:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b02:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801b06:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b0a:	74 44                	je     801b50 <free+0x240>
  801b0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b0f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b14:	01 c0                	add    %eax,%eax
  801b16:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b1d:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b22:	89 c2                	mov    %eax,%edx
  801b24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b27:	01 d0                	add    %edx,%eax
  801b29:	48                   	dec    %eax
  801b2a:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b2d:	75 21                	jne    801b50 <free+0x240>
		{
			start = prv - 1;
  801b2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b32:	48                   	dec    %eax
  801b33:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801b36:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b39:	01 c0                	add    %eax,%eax
  801b3b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b42:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b47:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801b4a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b4d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801b50:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801b53:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b56:	01 d0                	add    %edx,%eax
  801b58:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801b5b:	75 3e                	jne    801b9b <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801b5d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b60:	01 c0                	add    %eax,%eax
  801b62:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b69:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801b6d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b70:	01 c0                	add    %eax,%eax
  801b72:	40                   	inc    %eax
  801b73:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b7a:	00 00 00 00 
			link = 0;
  801b7e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801b85:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b88:	c1 e0 0c             	shl    $0xc,%eax
  801b8b:	89 c2                	mov    %eax,%edx
  801b8d:	a1 20 41 80 00       	mov    0x804120,%eax
  801b92:	01 d0                	add    %edx,%eax
  801b94:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801b99:	eb 2e                	jmp    801bc9 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801b9b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b9e:	01 c0                	add    %eax,%eax
  801ba0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801ba3:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801ba9:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801bb0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bb3:	01 c0                	add    %eax,%eax
  801bb5:	8d 50 01             	lea    0x1(%eax),%edx
  801bb8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bbb:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801bc2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bc5:	40                   	inc    %eax
  801bc6:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801bc9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801bcd:	75 0f                	jne    801bde <free+0x2ce>
			__uhm[head] = link;
  801bcf:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801bd2:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801bd5:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801bdc:	eb 17                	jmp    801bf5 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801bde:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801be1:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801be6:	01 c0                	add    %eax,%eax
  801be8:	8d 50 01             	lea    0x1(%eax),%edx
  801beb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bee:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801bf5:	c9                   	leave  
  801bf6:	c3                   	ret    

00801bf7 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801bf7:	55                   	push   %ebp
  801bf8:	89 e5                	mov    %esp,%ebp
  801bfa:	83 ec 18             	sub    $0x18,%esp
  801bfd:	8b 45 10             	mov    0x10(%ebp),%eax
  801c00:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c03:	e8 dc f8 ff ff       	call   8014e4 <uheap_init>
	if (size == 0) return NULL ;
  801c08:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c0c:	75 07                	jne    801c15 <smalloc+0x1e>
  801c0e:	b8 00 00 00 00       	mov    $0x0,%eax
  801c13:	eb 17                	jmp    801c2c <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801c15:	83 ec 04             	sub    $0x4,%esp
  801c18:	68 3c 36 80 00       	push   $0x80363c
  801c1d:	68 fa 00 00 00       	push   $0xfa
  801c22:	68 ab 35 80 00       	push   $0x8035ab
  801c27:	e8 cc 0e 00 00       	call   802af8 <_panic>
}
  801c2c:	c9                   	leave  
  801c2d:	c3                   	ret    

00801c2e <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c2e:	55                   	push   %ebp
  801c2f:	89 e5                	mov    %esp,%ebp
  801c31:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c34:	e8 ab f8 ff ff       	call   8014e4 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801c39:	83 ec 04             	sub    $0x4,%esp
  801c3c:	68 64 36 80 00       	push   $0x803664
  801c41:	68 0a 01 00 00       	push   $0x10a
  801c46:	68 ab 35 80 00       	push   $0x8035ab
  801c4b:	e8 a8 0e 00 00       	call   802af8 <_panic>

00801c50 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801c50:	55                   	push   %ebp
  801c51:	89 e5                	mov    %esp,%ebp
  801c53:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801c56:	83 ec 04             	sub    $0x4,%esp
  801c59:	68 88 36 80 00       	push   $0x803688
  801c5e:	68 19 01 00 00       	push   $0x119
  801c63:	68 ab 35 80 00       	push   $0x8035ab
  801c68:	e8 8b 0e 00 00       	call   802af8 <_panic>

00801c6d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801c6d:	55                   	push   %ebp
  801c6e:	89 e5                	mov    %esp,%ebp
  801c70:	57                   	push   %edi
  801c71:	56                   	push   %esi
  801c72:	53                   	push   %ebx
  801c73:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801c76:	8b 45 08             	mov    0x8(%ebp),%eax
  801c79:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c7c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c7f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c82:	8b 7d 18             	mov    0x18(%ebp),%edi
  801c85:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801c88:	cd 30                	int    $0x30
  801c8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801c8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801c90:	83 c4 10             	add    $0x10,%esp
  801c93:	5b                   	pop    %ebx
  801c94:	5e                   	pop    %esi
  801c95:	5f                   	pop    %edi
  801c96:	5d                   	pop    %ebp
  801c97:	c3                   	ret    

00801c98 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801c98:	55                   	push   %ebp
  801c99:	89 e5                	mov    %esp,%ebp
  801c9b:	83 ec 04             	sub    $0x4,%esp
  801c9e:	8b 45 10             	mov    0x10(%ebp),%eax
  801ca1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801ca4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ca7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801cab:	8b 45 08             	mov    0x8(%ebp),%eax
  801cae:	6a 00                	push   $0x0
  801cb0:	51                   	push   %ecx
  801cb1:	52                   	push   %edx
  801cb2:	ff 75 0c             	pushl  0xc(%ebp)
  801cb5:	50                   	push   %eax
  801cb6:	6a 00                	push   $0x0
  801cb8:	e8 b0 ff ff ff       	call   801c6d <syscall>
  801cbd:	83 c4 18             	add    $0x18,%esp
}
  801cc0:	90                   	nop
  801cc1:	c9                   	leave  
  801cc2:	c3                   	ret    

00801cc3 <sys_cgetc>:

int
sys_cgetc(void)
{
  801cc3:	55                   	push   %ebp
  801cc4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801cc6:	6a 00                	push   $0x0
  801cc8:	6a 00                	push   $0x0
  801cca:	6a 00                	push   $0x0
  801ccc:	6a 00                	push   $0x0
  801cce:	6a 00                	push   $0x0
  801cd0:	6a 02                	push   $0x2
  801cd2:	e8 96 ff ff ff       	call   801c6d <syscall>
  801cd7:	83 c4 18             	add    $0x18,%esp
}
  801cda:	c9                   	leave  
  801cdb:	c3                   	ret    

00801cdc <sys_lock_cons>:

void sys_lock_cons(void)
{
  801cdc:	55                   	push   %ebp
  801cdd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801cdf:	6a 00                	push   $0x0
  801ce1:	6a 00                	push   $0x0
  801ce3:	6a 00                	push   $0x0
  801ce5:	6a 00                	push   $0x0
  801ce7:	6a 00                	push   $0x0
  801ce9:	6a 03                	push   $0x3
  801ceb:	e8 7d ff ff ff       	call   801c6d <syscall>
  801cf0:	83 c4 18             	add    $0x18,%esp
}
  801cf3:	90                   	nop
  801cf4:	c9                   	leave  
  801cf5:	c3                   	ret    

00801cf6 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801cf6:	55                   	push   %ebp
  801cf7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801cf9:	6a 00                	push   $0x0
  801cfb:	6a 00                	push   $0x0
  801cfd:	6a 00                	push   $0x0
  801cff:	6a 00                	push   $0x0
  801d01:	6a 00                	push   $0x0
  801d03:	6a 04                	push   $0x4
  801d05:	e8 63 ff ff ff       	call   801c6d <syscall>
  801d0a:	83 c4 18             	add    $0x18,%esp
}
  801d0d:	90                   	nop
  801d0e:	c9                   	leave  
  801d0f:	c3                   	ret    

00801d10 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d10:	55                   	push   %ebp
  801d11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d13:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d16:	8b 45 08             	mov    0x8(%ebp),%eax
  801d19:	6a 00                	push   $0x0
  801d1b:	6a 00                	push   $0x0
  801d1d:	6a 00                	push   $0x0
  801d1f:	52                   	push   %edx
  801d20:	50                   	push   %eax
  801d21:	6a 08                	push   $0x8
  801d23:	e8 45 ff ff ff       	call   801c6d <syscall>
  801d28:	83 c4 18             	add    $0x18,%esp
}
  801d2b:	c9                   	leave  
  801d2c:	c3                   	ret    

00801d2d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d2d:	55                   	push   %ebp
  801d2e:	89 e5                	mov    %esp,%ebp
  801d30:	56                   	push   %esi
  801d31:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d32:	8b 75 18             	mov    0x18(%ebp),%esi
  801d35:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d38:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d3b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d41:	56                   	push   %esi
  801d42:	53                   	push   %ebx
  801d43:	51                   	push   %ecx
  801d44:	52                   	push   %edx
  801d45:	50                   	push   %eax
  801d46:	6a 09                	push   $0x9
  801d48:	e8 20 ff ff ff       	call   801c6d <syscall>
  801d4d:	83 c4 18             	add    $0x18,%esp
}
  801d50:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d53:	5b                   	pop    %ebx
  801d54:	5e                   	pop    %esi
  801d55:	5d                   	pop    %ebp
  801d56:	c3                   	ret    

00801d57 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d57:	55                   	push   %ebp
  801d58:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d5a:	6a 00                	push   $0x0
  801d5c:	6a 00                	push   $0x0
  801d5e:	6a 00                	push   $0x0
  801d60:	6a 00                	push   $0x0
  801d62:	ff 75 08             	pushl  0x8(%ebp)
  801d65:	6a 0a                	push   $0xa
  801d67:	e8 01 ff ff ff       	call   801c6d <syscall>
  801d6c:	83 c4 18             	add    $0x18,%esp
}
  801d6f:	c9                   	leave  
  801d70:	c3                   	ret    

00801d71 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801d71:	55                   	push   %ebp
  801d72:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801d74:	6a 00                	push   $0x0
  801d76:	6a 00                	push   $0x0
  801d78:	6a 00                	push   $0x0
  801d7a:	ff 75 0c             	pushl  0xc(%ebp)
  801d7d:	ff 75 08             	pushl  0x8(%ebp)
  801d80:	6a 0b                	push   $0xb
  801d82:	e8 e6 fe ff ff       	call   801c6d <syscall>
  801d87:	83 c4 18             	add    $0x18,%esp
}
  801d8a:	c9                   	leave  
  801d8b:	c3                   	ret    

00801d8c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801d8c:	55                   	push   %ebp
  801d8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801d8f:	6a 00                	push   $0x0
  801d91:	6a 00                	push   $0x0
  801d93:	6a 00                	push   $0x0
  801d95:	6a 00                	push   $0x0
  801d97:	6a 00                	push   $0x0
  801d99:	6a 0c                	push   $0xc
  801d9b:	e8 cd fe ff ff       	call   801c6d <syscall>
  801da0:	83 c4 18             	add    $0x18,%esp
}
  801da3:	c9                   	leave  
  801da4:	c3                   	ret    

00801da5 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801da5:	55                   	push   %ebp
  801da6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801da8:	6a 00                	push   $0x0
  801daa:	6a 00                	push   $0x0
  801dac:	6a 00                	push   $0x0
  801dae:	6a 00                	push   $0x0
  801db0:	6a 00                	push   $0x0
  801db2:	6a 0d                	push   $0xd
  801db4:	e8 b4 fe ff ff       	call   801c6d <syscall>
  801db9:	83 c4 18             	add    $0x18,%esp
}
  801dbc:	c9                   	leave  
  801dbd:	c3                   	ret    

00801dbe <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801dbe:	55                   	push   %ebp
  801dbf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801dc1:	6a 00                	push   $0x0
  801dc3:	6a 00                	push   $0x0
  801dc5:	6a 00                	push   $0x0
  801dc7:	6a 00                	push   $0x0
  801dc9:	6a 00                	push   $0x0
  801dcb:	6a 0e                	push   $0xe
  801dcd:	e8 9b fe ff ff       	call   801c6d <syscall>
  801dd2:	83 c4 18             	add    $0x18,%esp
}
  801dd5:	c9                   	leave  
  801dd6:	c3                   	ret    

00801dd7 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801dd7:	55                   	push   %ebp
  801dd8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801dda:	6a 00                	push   $0x0
  801ddc:	6a 00                	push   $0x0
  801dde:	6a 00                	push   $0x0
  801de0:	6a 00                	push   $0x0
  801de2:	6a 00                	push   $0x0
  801de4:	6a 0f                	push   $0xf
  801de6:	e8 82 fe ff ff       	call   801c6d <syscall>
  801deb:	83 c4 18             	add    $0x18,%esp
}
  801dee:	c9                   	leave  
  801def:	c3                   	ret    

00801df0 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801df0:	55                   	push   %ebp
  801df1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801df3:	6a 00                	push   $0x0
  801df5:	6a 00                	push   $0x0
  801df7:	6a 00                	push   $0x0
  801df9:	6a 00                	push   $0x0
  801dfb:	ff 75 08             	pushl  0x8(%ebp)
  801dfe:	6a 10                	push   $0x10
  801e00:	e8 68 fe ff ff       	call   801c6d <syscall>
  801e05:	83 c4 18             	add    $0x18,%esp
}
  801e08:	c9                   	leave  
  801e09:	c3                   	ret    

00801e0a <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e0a:	55                   	push   %ebp
  801e0b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e0d:	6a 00                	push   $0x0
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	6a 11                	push   $0x11
  801e19:	e8 4f fe ff ff       	call   801c6d <syscall>
  801e1e:	83 c4 18             	add    $0x18,%esp
}
  801e21:	90                   	nop
  801e22:	c9                   	leave  
  801e23:	c3                   	ret    

00801e24 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e24:	55                   	push   %ebp
  801e25:	89 e5                	mov    %esp,%ebp
  801e27:	83 ec 04             	sub    $0x4,%esp
  801e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801e2d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e30:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e34:	6a 00                	push   $0x0
  801e36:	6a 00                	push   $0x0
  801e38:	6a 00                	push   $0x0
  801e3a:	6a 00                	push   $0x0
  801e3c:	50                   	push   %eax
  801e3d:	6a 01                	push   $0x1
  801e3f:	e8 29 fe ff ff       	call   801c6d <syscall>
  801e44:	83 c4 18             	add    $0x18,%esp
}
  801e47:	90                   	nop
  801e48:	c9                   	leave  
  801e49:	c3                   	ret    

00801e4a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e4a:	55                   	push   %ebp
  801e4b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e4d:	6a 00                	push   $0x0
  801e4f:	6a 00                	push   $0x0
  801e51:	6a 00                	push   $0x0
  801e53:	6a 00                	push   $0x0
  801e55:	6a 00                	push   $0x0
  801e57:	6a 14                	push   $0x14
  801e59:	e8 0f fe ff ff       	call   801c6d <syscall>
  801e5e:	83 c4 18             	add    $0x18,%esp
}
  801e61:	90                   	nop
  801e62:	c9                   	leave  
  801e63:	c3                   	ret    

00801e64 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e64:	55                   	push   %ebp
  801e65:	89 e5                	mov    %esp,%ebp
  801e67:	83 ec 04             	sub    $0x4,%esp
  801e6a:	8b 45 10             	mov    0x10(%ebp),%eax
  801e6d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801e70:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e73:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e77:	8b 45 08             	mov    0x8(%ebp),%eax
  801e7a:	6a 00                	push   $0x0
  801e7c:	51                   	push   %ecx
  801e7d:	52                   	push   %edx
  801e7e:	ff 75 0c             	pushl  0xc(%ebp)
  801e81:	50                   	push   %eax
  801e82:	6a 15                	push   $0x15
  801e84:	e8 e4 fd ff ff       	call   801c6d <syscall>
  801e89:	83 c4 18             	add    $0x18,%esp
}
  801e8c:	c9                   	leave  
  801e8d:	c3                   	ret    

00801e8e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801e8e:	55                   	push   %ebp
  801e8f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801e91:	8b 55 10             	mov    0x10(%ebp),%edx
  801e94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e97:	6a 00                	push   $0x0
  801e99:	6a 00                	push   $0x0
  801e9b:	52                   	push   %edx
  801e9c:	50                   	push   %eax
  801e9d:	ff 75 08             	pushl  0x8(%ebp)
  801ea0:	6a 16                	push   $0x16
  801ea2:	e8 c6 fd ff ff       	call   801c6d <syscall>
  801ea7:	83 c4 18             	add    $0x18,%esp
}
  801eaa:	c9                   	leave  
  801eab:	c3                   	ret    

00801eac <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801eac:	55                   	push   %ebp
  801ead:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801eaf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb5:	6a 00                	push   $0x0
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 00                	push   $0x0
  801ebb:	52                   	push   %edx
  801ebc:	50                   	push   %eax
  801ebd:	6a 17                	push   $0x17
  801ebf:	e8 a9 fd ff ff       	call   801c6d <syscall>
  801ec4:	83 c4 18             	add    $0x18,%esp
}
  801ec7:	c9                   	leave  
  801ec8:	c3                   	ret    

00801ec9 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801ec9:	55                   	push   %ebp
  801eca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ecc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed2:	6a 00                	push   $0x0
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 00                	push   $0x0
  801ed8:	52                   	push   %edx
  801ed9:	50                   	push   %eax
  801eda:	6a 18                	push   $0x18
  801edc:	e8 8c fd ff ff       	call   801c6d <syscall>
  801ee1:	83 c4 18             	add    $0x18,%esp
}
  801ee4:	c9                   	leave  
  801ee5:	c3                   	ret    

00801ee6 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801ee6:	55                   	push   %ebp
  801ee7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  801eec:	6a 00                	push   $0x0
  801eee:	ff 75 14             	pushl  0x14(%ebp)
  801ef1:	ff 75 10             	pushl  0x10(%ebp)
  801ef4:	ff 75 0c             	pushl  0xc(%ebp)
  801ef7:	50                   	push   %eax
  801ef8:	6a 19                	push   $0x19
  801efa:	e8 6e fd ff ff       	call   801c6d <syscall>
  801eff:	83 c4 18             	add    $0x18,%esp
}
  801f02:	c9                   	leave  
  801f03:	c3                   	ret    

00801f04 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f04:	55                   	push   %ebp
  801f05:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f07:	8b 45 08             	mov    0x8(%ebp),%eax
  801f0a:	6a 00                	push   $0x0
  801f0c:	6a 00                	push   $0x0
  801f0e:	6a 00                	push   $0x0
  801f10:	6a 00                	push   $0x0
  801f12:	50                   	push   %eax
  801f13:	6a 1a                	push   $0x1a
  801f15:	e8 53 fd ff ff       	call   801c6d <syscall>
  801f1a:	83 c4 18             	add    $0x18,%esp
}
  801f1d:	90                   	nop
  801f1e:	c9                   	leave  
  801f1f:	c3                   	ret    

00801f20 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f20:	55                   	push   %ebp
  801f21:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f23:	8b 45 08             	mov    0x8(%ebp),%eax
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	6a 00                	push   $0x0
  801f2e:	50                   	push   %eax
  801f2f:	6a 1b                	push   $0x1b
  801f31:	e8 37 fd ff ff       	call   801c6d <syscall>
  801f36:	83 c4 18             	add    $0x18,%esp
}
  801f39:	c9                   	leave  
  801f3a:	c3                   	ret    

00801f3b <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f3b:	55                   	push   %ebp
  801f3c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 00                	push   $0x0
  801f48:	6a 05                	push   $0x5
  801f4a:	e8 1e fd ff ff       	call   801c6d <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 06                	push   $0x6
  801f63:	e8 05 fd ff ff       	call   801c6d <syscall>
  801f68:	83 c4 18             	add    $0x18,%esp
}
  801f6b:	c9                   	leave  
  801f6c:	c3                   	ret    

00801f6d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801f6d:	55                   	push   %ebp
  801f6e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801f70:	6a 00                	push   $0x0
  801f72:	6a 00                	push   $0x0
  801f74:	6a 00                	push   $0x0
  801f76:	6a 00                	push   $0x0
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 07                	push   $0x7
  801f7c:	e8 ec fc ff ff       	call   801c6d <syscall>
  801f81:	83 c4 18             	add    $0x18,%esp
}
  801f84:	c9                   	leave  
  801f85:	c3                   	ret    

00801f86 <sys_exit_env>:


void sys_exit_env(void)
{
  801f86:	55                   	push   %ebp
  801f87:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801f89:	6a 00                	push   $0x0
  801f8b:	6a 00                	push   $0x0
  801f8d:	6a 00                	push   $0x0
  801f8f:	6a 00                	push   $0x0
  801f91:	6a 00                	push   $0x0
  801f93:	6a 1c                	push   $0x1c
  801f95:	e8 d3 fc ff ff       	call   801c6d <syscall>
  801f9a:	83 c4 18             	add    $0x18,%esp
}
  801f9d:	90                   	nop
  801f9e:	c9                   	leave  
  801f9f:	c3                   	ret    

00801fa0 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801fa0:	55                   	push   %ebp
  801fa1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 00                	push   $0x0
  801fa7:	ff 75 10             	pushl  0x10(%ebp)
  801faa:	ff 75 0c             	pushl  0xc(%ebp)
  801fad:	ff 75 08             	pushl  0x8(%ebp)
  801fb0:	6a 13                	push   $0x13
  801fb2:	e8 b6 fc ff ff       	call   801c6d <syscall>
  801fb7:	83 c4 18             	add    $0x18,%esp
	return ;
  801fba:	90                   	nop
}
  801fbb:	c9                   	leave  
  801fbc:	c3                   	ret    

00801fbd <sys_rcr2>:
uint32 sys_rcr2()
{
  801fbd:	55                   	push   %ebp
  801fbe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 00                	push   $0x0
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 1e                	push   $0x1e
  801fcc:	e8 9c fc ff ff       	call   801c6d <syscall>
  801fd1:	83 c4 18             	add    $0x18,%esp
}
  801fd4:	c9                   	leave  
  801fd5:	c3                   	ret    

00801fd6 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801fd6:	55                   	push   %ebp
  801fd7:	89 e5                	mov    %esp,%ebp
  801fd9:	83 ec 04             	sub    $0x4,%esp
  801fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801fe2:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 00                	push   $0x0
  801fea:	6a 00                	push   $0x0
  801fec:	6a 00                	push   $0x0
  801fee:	50                   	push   %eax
  801fef:	6a 1f                	push   $0x1f
  801ff1:	e8 77 fc ff ff       	call   801c6d <syscall>
  801ff6:	83 c4 18             	add    $0x18,%esp
	return ;
  801ff9:	90                   	nop
}
  801ffa:	c9                   	leave  
  801ffb:	c3                   	ret    

00801ffc <rsttst>:
void rsttst()
{
  801ffc:	55                   	push   %ebp
  801ffd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	6a 00                	push   $0x0
  802009:	6a 21                	push   $0x21
  80200b:	e8 5d fc ff ff       	call   801c6d <syscall>
  802010:	83 c4 18             	add    $0x18,%esp
	return ;
  802013:	90                   	nop
}
  802014:	c9                   	leave  
  802015:	c3                   	ret    

00802016 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802016:	55                   	push   %ebp
  802017:	89 e5                	mov    %esp,%ebp
  802019:	83 ec 04             	sub    $0x4,%esp
  80201c:	8b 45 14             	mov    0x14(%ebp),%eax
  80201f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802022:	8b 55 18             	mov    0x18(%ebp),%edx
  802025:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802029:	52                   	push   %edx
  80202a:	50                   	push   %eax
  80202b:	ff 75 10             	pushl  0x10(%ebp)
  80202e:	ff 75 0c             	pushl  0xc(%ebp)
  802031:	ff 75 08             	pushl  0x8(%ebp)
  802034:	6a 20                	push   $0x20
  802036:	e8 32 fc ff ff       	call   801c6d <syscall>
  80203b:	83 c4 18             	add    $0x18,%esp
	return ;
  80203e:	90                   	nop
}
  80203f:	c9                   	leave  
  802040:	c3                   	ret    

00802041 <chktst>:
void chktst(uint32 n)
{
  802041:	55                   	push   %ebp
  802042:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802044:	6a 00                	push   $0x0
  802046:	6a 00                	push   $0x0
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	ff 75 08             	pushl  0x8(%ebp)
  80204f:	6a 22                	push   $0x22
  802051:	e8 17 fc ff ff       	call   801c6d <syscall>
  802056:	83 c4 18             	add    $0x18,%esp
	return ;
  802059:	90                   	nop
}
  80205a:	c9                   	leave  
  80205b:	c3                   	ret    

0080205c <inctst>:

void inctst()
{
  80205c:	55                   	push   %ebp
  80205d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80205f:	6a 00                	push   $0x0
  802061:	6a 00                	push   $0x0
  802063:	6a 00                	push   $0x0
  802065:	6a 00                	push   $0x0
  802067:	6a 00                	push   $0x0
  802069:	6a 23                	push   $0x23
  80206b:	e8 fd fb ff ff       	call   801c6d <syscall>
  802070:	83 c4 18             	add    $0x18,%esp
	return ;
  802073:	90                   	nop
}
  802074:	c9                   	leave  
  802075:	c3                   	ret    

00802076 <gettst>:
uint32 gettst()
{
  802076:	55                   	push   %ebp
  802077:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 24                	push   $0x24
  802085:	e8 e3 fb ff ff       	call   801c6d <syscall>
  80208a:	83 c4 18             	add    $0x18,%esp
}
  80208d:	c9                   	leave  
  80208e:	c3                   	ret    

0080208f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80208f:	55                   	push   %ebp
  802090:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802092:	6a 00                	push   $0x0
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	6a 25                	push   $0x25
  80209e:	e8 ca fb ff ff       	call   801c6d <syscall>
  8020a3:	83 c4 18             	add    $0x18,%esp
  8020a6:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8020ab:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8020b0:	c9                   	leave  
  8020b1:	c3                   	ret    

008020b2 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8020b2:	55                   	push   %ebp
  8020b3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8020b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b8:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8020bd:	6a 00                	push   $0x0
  8020bf:	6a 00                	push   $0x0
  8020c1:	6a 00                	push   $0x0
  8020c3:	6a 00                	push   $0x0
  8020c5:	ff 75 08             	pushl  0x8(%ebp)
  8020c8:	6a 26                	push   $0x26
  8020ca:	e8 9e fb ff ff       	call   801c6d <syscall>
  8020cf:	83 c4 18             	add    $0x18,%esp
	return ;
  8020d2:	90                   	nop
}
  8020d3:	c9                   	leave  
  8020d4:	c3                   	ret    

008020d5 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8020d5:	55                   	push   %ebp
  8020d6:	89 e5                	mov    %esp,%ebp
  8020d8:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8020d9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8020dc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8020df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e5:	6a 00                	push   $0x0
  8020e7:	53                   	push   %ebx
  8020e8:	51                   	push   %ecx
  8020e9:	52                   	push   %edx
  8020ea:	50                   	push   %eax
  8020eb:	6a 27                	push   $0x27
  8020ed:	e8 7b fb ff ff       	call   801c6d <syscall>
  8020f2:	83 c4 18             	add    $0x18,%esp
}
  8020f5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8020f8:	c9                   	leave  
  8020f9:	c3                   	ret    

008020fa <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8020fa:	55                   	push   %ebp
  8020fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8020fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802100:	8b 45 08             	mov    0x8(%ebp),%eax
  802103:	6a 00                	push   $0x0
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	52                   	push   %edx
  80210a:	50                   	push   %eax
  80210b:	6a 28                	push   $0x28
  80210d:	e8 5b fb ff ff       	call   801c6d <syscall>
  802112:	83 c4 18             	add    $0x18,%esp
}
  802115:	c9                   	leave  
  802116:	c3                   	ret    

00802117 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802117:	55                   	push   %ebp
  802118:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80211a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80211d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802120:	8b 45 08             	mov    0x8(%ebp),%eax
  802123:	6a 00                	push   $0x0
  802125:	51                   	push   %ecx
  802126:	ff 75 10             	pushl  0x10(%ebp)
  802129:	52                   	push   %edx
  80212a:	50                   	push   %eax
  80212b:	6a 29                	push   $0x29
  80212d:	e8 3b fb ff ff       	call   801c6d <syscall>
  802132:	83 c4 18             	add    $0x18,%esp
}
  802135:	c9                   	leave  
  802136:	c3                   	ret    

00802137 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802137:	55                   	push   %ebp
  802138:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80213a:	6a 00                	push   $0x0
  80213c:	6a 00                	push   $0x0
  80213e:	ff 75 10             	pushl  0x10(%ebp)
  802141:	ff 75 0c             	pushl  0xc(%ebp)
  802144:	ff 75 08             	pushl  0x8(%ebp)
  802147:	6a 12                	push   $0x12
  802149:	e8 1f fb ff ff       	call   801c6d <syscall>
  80214e:	83 c4 18             	add    $0x18,%esp
	return ;
  802151:	90                   	nop
}
  802152:	c9                   	leave  
  802153:	c3                   	ret    

00802154 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802154:	55                   	push   %ebp
  802155:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802157:	8b 55 0c             	mov    0xc(%ebp),%edx
  80215a:	8b 45 08             	mov    0x8(%ebp),%eax
  80215d:	6a 00                	push   $0x0
  80215f:	6a 00                	push   $0x0
  802161:	6a 00                	push   $0x0
  802163:	52                   	push   %edx
  802164:	50                   	push   %eax
  802165:	6a 2a                	push   $0x2a
  802167:	e8 01 fb ff ff       	call   801c6d <syscall>
  80216c:	83 c4 18             	add    $0x18,%esp
	return;
  80216f:	90                   	nop
}
  802170:	c9                   	leave  
  802171:	c3                   	ret    

00802172 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802172:	55                   	push   %ebp
  802173:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802175:	6a 00                	push   $0x0
  802177:	6a 00                	push   $0x0
  802179:	6a 00                	push   $0x0
  80217b:	6a 00                	push   $0x0
  80217d:	6a 00                	push   $0x0
  80217f:	6a 2b                	push   $0x2b
  802181:	e8 e7 fa ff ff       	call   801c6d <syscall>
  802186:	83 c4 18             	add    $0x18,%esp
}
  802189:	c9                   	leave  
  80218a:	c3                   	ret    

0080218b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80218b:	55                   	push   %ebp
  80218c:	89 e5                	mov    %esp,%ebp
  80218e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802191:	83 ec 04             	sub    $0x4,%esp
  802194:	68 ac 36 80 00       	push   $0x8036ac
  802199:	68 0a 01 00 00       	push   $0x10a
  80219e:	68 bc 36 80 00       	push   $0x8036bc
  8021a3:	e8 50 09 00 00       	call   802af8 <_panic>

008021a8 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021a8:	55                   	push   %ebp
  8021a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 00                	push   $0x0
  8021b1:	ff 75 0c             	pushl  0xc(%ebp)
  8021b4:	ff 75 08             	pushl  0x8(%ebp)
  8021b7:	6a 33                	push   $0x33
  8021b9:	e8 af fa ff ff       	call   801c6d <syscall>
  8021be:	83 c4 18             	add    $0x18,%esp
	return;
  8021c1:	90                   	nop
}
  8021c2:	c9                   	leave  
  8021c3:	c3                   	ret    

008021c4 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8021c4:	55                   	push   %ebp
  8021c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 00                	push   $0x0
  8021cd:	ff 75 0c             	pushl  0xc(%ebp)
  8021d0:	ff 75 08             	pushl  0x8(%ebp)
  8021d3:	6a 34                	push   $0x34
  8021d5:	e8 93 fa ff ff       	call   801c6d <syscall>
  8021da:	83 c4 18             	add    $0x18,%esp
	return ;
  8021dd:	90                   	nop
}
  8021de:	c9                   	leave  
  8021df:	c3                   	ret    

008021e0 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8021e0:	55                   	push   %ebp
  8021e1:	89 e5                	mov    %esp,%ebp
  8021e3:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8021e6:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8021ed:	eb 36                	jmp    802225 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8021ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8021f2:	c1 e0 04             	shl    $0x4,%eax
  8021f5:	05 60 40 80 00       	add    $0x804060,%eax
  8021fa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802200:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802203:	c1 e0 04             	shl    $0x4,%eax
  802206:	05 64 40 80 00       	add    $0x804064,%eax
  80220b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802211:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802214:	c1 e0 04             	shl    $0x4,%eax
  802217:	05 6c 40 80 00       	add    $0x80406c,%eax
  80221c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802222:	ff 45 fc             	incl   -0x4(%ebp)
  802225:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802229:	7e c4                	jle    8021ef <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80222b:	90                   	nop
  80222c:	c9                   	leave  
  80222d:	c3                   	ret    

0080222e <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80222e:	55                   	push   %ebp
  80222f:	89 e5                	mov    %esp,%ebp
  802231:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802234:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80223b:	eb 24                	jmp    802261 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80223d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802240:	c1 e0 04             	shl    $0x4,%eax
  802243:	05 6c 40 80 00       	add    $0x80406c,%eax
  802248:	8b 00                	mov    (%eax),%eax
  80224a:	83 ec 04             	sub    $0x4,%esp
  80224d:	50                   	push   %eax
  80224e:	ff 75 f4             	pushl  -0xc(%ebp)
  802251:	68 cc 36 80 00       	push   $0x8036cc
  802256:	e8 a4 e3 ff ff       	call   8005ff <cprintf>
  80225b:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80225e:	ff 45 f4             	incl   -0xc(%ebp)
  802261:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802265:	7e d6                	jle    80223d <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802267:	90                   	nop
  802268:	c9                   	leave  
  802269:	c3                   	ret    

0080226a <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80226a:	55                   	push   %ebp
  80226b:	89 e5                	mov    %esp,%ebp
  80226d:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802270:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802274:	75 07                	jne    80227d <get_block_size+0x13>
			return 0;
  802276:	b8 00 00 00 00       	mov    $0x0,%eax
  80227b:	eb 1c                	jmp    802299 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80227d:	8b 45 08             	mov    0x8(%ebp),%eax
  802280:	83 e8 0a             	sub    $0xa,%eax
  802283:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802286:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802289:	8a 00                	mov    (%eax),%al
  80228b:	0f b6 c0             	movzbl %al,%eax
  80228e:	ba 01 00 00 00       	mov    $0x1,%edx
  802293:	88 c1                	mov    %al,%cl
  802295:	d3 e2                	shl    %cl,%edx
  802297:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802299:	c9                   	leave  
  80229a:	c3                   	ret    

0080229b <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80229b:	55                   	push   %ebp
  80229c:	89 e5                	mov    %esp,%ebp
  80229e:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8022a1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022a5:	75 0a                	jne    8022b1 <alloc_block+0x16>
			return NULL;
  8022a7:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ac:	e9 b7 02 00 00       	jmp    802568 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8022b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b4:	83 c0 0a             	add    $0xa,%eax
  8022b7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8022ba:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8022c1:	eb 03                	jmp    8022c6 <alloc_block+0x2b>
		{
			target_level++;
  8022c3:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8022c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c9:	ba 01 00 00 00       	mov    $0x1,%edx
  8022ce:	88 c1                	mov    %al,%cl
  8022d0:	d3 e2                	shl    %cl,%edx
  8022d2:	89 d0                	mov    %edx,%eax
  8022d4:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8022d7:	72 ea                	jb     8022c3 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8022d9:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8022dd:	7e 0a                	jle    8022e9 <alloc_block+0x4e>
			return NULL;
  8022df:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e4:	e9 7f 02 00 00       	jmp    802568 <alloc_block+0x2cd>

		int current_level = target_level;
  8022e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ec:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8022ef:	eb 03                	jmp    8022f4 <alloc_block+0x59>
		{
			current_level++;
  8022f1:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8022f4:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8022f8:	7f 11                	jg     80230b <alloc_block+0x70>
  8022fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022fd:	c1 e0 04             	shl    $0x4,%eax
  802300:	05 60 40 80 00       	add    $0x804060,%eax
  802305:	8b 00                	mov    (%eax),%eax
  802307:	85 c0                	test   %eax,%eax
  802309:	74 e6                	je     8022f1 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  80230b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80230f:	0f 8e 94 00 00 00    	jle    8023a9 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802315:	e8 09 f2 ff ff       	call   801523 <create_buddy_space>
  80231a:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  80231d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802321:	75 0a                	jne    80232d <alloc_block+0x92>
				return NULL;
  802323:	b8 00 00 00 00       	mov    $0x0,%eax
  802328:	e9 3b 02 00 00       	jmp    802568 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  80232d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802330:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802333:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802336:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802339:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80233c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802340:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802344:	75 14                	jne    80235a <alloc_block+0xbf>
  802346:	83 ec 04             	sub    $0x4,%esp
  802349:	68 dc 36 80 00       	push   $0x8036dc
  80234e:	6a 5b                	push   $0x5b
  802350:	68 ff 36 80 00       	push   $0x8036ff
  802355:	e8 9e 07 00 00       	call   802af8 <_panic>
  80235a:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802360:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802363:	89 50 02             	mov    %edx,0x2(%eax)
  802366:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802369:	8b 40 02             	mov    0x2(%eax),%eax
  80236c:	85 c0                	test   %eax,%eax
  80236e:	74 0d                	je     80237d <alloc_block+0xe2>
  802370:	a1 10 41 80 00       	mov    0x804110,%eax
  802375:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802378:	89 50 06             	mov    %edx,0x6(%eax)
  80237b:	eb 08                	jmp    802385 <alloc_block+0xea>
  80237d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802380:	a3 14 41 80 00       	mov    %eax,0x804114
  802385:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802388:	a3 10 41 80 00       	mov    %eax,0x804110
  80238d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802390:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802397:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80239c:	40                   	inc    %eax
  80239d:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8023a2:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8023a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ac:	c1 e0 04             	shl    $0x4,%eax
  8023af:	05 60 40 80 00       	add    $0x804060,%eax
  8023b4:	8b 00                	mov    (%eax),%eax
  8023b6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8023b9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8023bd:	75 14                	jne    8023d3 <alloc_block+0x138>
  8023bf:	83 ec 04             	sub    $0x4,%esp
  8023c2:	68 17 37 80 00       	push   $0x803717
  8023c7:	6a 60                	push   $0x60
  8023c9:	68 ff 36 80 00       	push   $0x8036ff
  8023ce:	e8 25 07 00 00       	call   802af8 <_panic>
  8023d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023d6:	8b 40 02             	mov    0x2(%eax),%eax
  8023d9:	85 c0                	test   %eax,%eax
  8023db:	74 11                	je     8023ee <alloc_block+0x153>
  8023dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e0:	8b 40 02             	mov    0x2(%eax),%eax
  8023e3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8023e6:	8b 52 06             	mov    0x6(%edx),%edx
  8023e9:	89 50 06             	mov    %edx,0x6(%eax)
  8023ec:	eb 14                	jmp    802402 <alloc_block+0x167>
  8023ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023f1:	8b 40 06             	mov    0x6(%eax),%eax
  8023f4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8023f7:	c1 e2 04             	shl    $0x4,%edx
  8023fa:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802400:	89 02                	mov    %eax,(%edx)
  802402:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802405:	8b 40 06             	mov    0x6(%eax),%eax
  802408:	85 c0                	test   %eax,%eax
  80240a:	74 11                	je     80241d <alloc_block+0x182>
  80240c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80240f:	8b 40 06             	mov    0x6(%eax),%eax
  802412:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802415:	8b 52 02             	mov    0x2(%edx),%edx
  802418:	89 50 02             	mov    %edx,0x2(%eax)
  80241b:	eb 14                	jmp    802431 <alloc_block+0x196>
  80241d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802420:	8b 40 02             	mov    0x2(%eax),%eax
  802423:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802426:	c1 e2 04             	shl    $0x4,%edx
  802429:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80242f:	89 02                	mov    %eax,(%edx)
  802431:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802434:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80243b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80243e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802445:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802448:	c1 e0 04             	shl    $0x4,%eax
  80244b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802450:	8b 00                	mov    (%eax),%eax
  802452:	8d 50 ff             	lea    -0x1(%eax),%edx
  802455:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802458:	c1 e0 04             	shl    $0x4,%eax
  80245b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802460:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802462:	e9 de 00 00 00       	jmp    802545 <alloc_block+0x2aa>
		{
			current_level--;
  802467:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  80246a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80246d:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802470:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802473:	ba 01 00 00 00       	mov    $0x1,%edx
  802478:	88 c1                	mov    %al,%cl
  80247a:	d3 e2                	shl    %cl,%edx
  80247c:	89 d0                	mov    %edx,%eax
  80247e:	89 c2                	mov    %eax,%edx
  802480:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802483:	01 d0                	add    %edx,%eax
  802485:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802488:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80248b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  80248e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802491:	88 c2                	mov    %al,%dl
  802493:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802496:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802498:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80249b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  80249f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a2:	88 c2                	mov    %al,%dl
  8024a4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024a7:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8024a9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ac:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8024b0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024b4:	75 14                	jne    8024ca <alloc_block+0x22f>
  8024b6:	83 ec 04             	sub    $0x4,%esp
  8024b9:	68 dc 36 80 00       	push   $0x8036dc
  8024be:	6a 70                	push   $0x70
  8024c0:	68 ff 36 80 00       	push   $0x8036ff
  8024c5:	e8 2e 06 00 00       	call   802af8 <_panic>
  8024ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024cd:	c1 e0 04             	shl    $0x4,%eax
  8024d0:	05 60 40 80 00       	add    $0x804060,%eax
  8024d5:	8b 10                	mov    (%eax),%edx
  8024d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024da:	89 50 02             	mov    %edx,0x2(%eax)
  8024dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024e0:	8b 40 02             	mov    0x2(%eax),%eax
  8024e3:	85 c0                	test   %eax,%eax
  8024e5:	74 15                	je     8024fc <alloc_block+0x261>
  8024e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ea:	c1 e0 04             	shl    $0x4,%eax
  8024ed:	05 60 40 80 00       	add    $0x804060,%eax
  8024f2:	8b 00                	mov    (%eax),%eax
  8024f4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8024f7:	89 50 06             	mov    %edx,0x6(%eax)
  8024fa:	eb 11                	jmp    80250d <alloc_block+0x272>
  8024fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ff:	c1 e0 04             	shl    $0x4,%eax
  802502:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802508:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250b:	89 02                	mov    %eax,(%edx)
  80250d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802510:	c1 e0 04             	shl    $0x4,%eax
  802513:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802519:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80251c:	89 02                	mov    %eax,(%edx)
  80251e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802521:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802528:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80252b:	c1 e0 04             	shl    $0x4,%eax
  80252e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802533:	8b 00                	mov    (%eax),%eax
  802535:	8d 50 01             	lea    0x1(%eax),%edx
  802538:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80253b:	c1 e0 04             	shl    $0x4,%eax
  80253e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802543:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802545:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802548:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80254b:	0f 8f 16 ff ff ff    	jg     802467 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802551:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802554:	88 c2                	mov    %al,%dl
  802556:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802559:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  80255b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80255e:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802562:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802565:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802568:	c9                   	leave  
  802569:	c3                   	ret    

0080256a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80256a:	55                   	push   %ebp
  80256b:	89 e5                	mov    %esp,%ebp
  80256d:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802570:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802574:	0f 84 6e 03 00 00    	je     8028e8 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80257a:	8b 45 08             	mov    0x8(%ebp),%eax
  80257d:	83 e8 0a             	sub    $0xa,%eax
  802580:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802583:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802586:	8a 40 01             	mov    0x1(%eax),%al
  802589:	84 c0                	test   %al,%al
  80258b:	0f 85 5a 03 00 00    	jne    8028eb <free_block+0x381>
			return;

		int current_level = block->level;
  802591:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802594:	8a 00                	mov    (%eax),%al
  802596:	0f b6 c0             	movzbl %al,%eax
  802599:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  80259c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80259f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8025a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8025a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ac:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8025af:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025b2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8025b7:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8025ba:	e9 34 01 00 00       	jmp    8026f3 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8025bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c2:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8025c5:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8025c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025cb:	ba 01 00 00 00       	mov    $0x1,%edx
  8025d0:	88 c1                	mov    %al,%cl
  8025d2:	d3 e2                	shl    %cl,%edx
  8025d4:	89 d0                	mov    %edx,%eax
  8025d6:	33 45 e0             	xor    -0x20(%ebp),%eax
  8025d9:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8025dc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025df:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025e2:	01 d0                	add    %edx,%eax
  8025e4:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8025e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025ea:	05 00 10 00 00       	add    $0x1000,%eax
  8025ef:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8025f2:	0f 86 07 01 00 00    	jbe    8026ff <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8025f8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8025fb:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8025fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802601:	8a 40 01             	mov    0x1(%eax),%al
  802604:	84 c0                	test   %al,%al
  802606:	0f 84 f4 00 00 00    	je     802700 <free_block+0x196>
  80260c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80260f:	8a 00                	mov    (%eax),%al
  802611:	0f b6 c0             	movzbl %al,%eax
  802614:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802617:	0f 85 e3 00 00 00    	jne    802700 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  80261d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802621:	75 17                	jne    80263a <free_block+0xd0>
  802623:	83 ec 04             	sub    $0x4,%esp
  802626:	68 17 37 80 00       	push   $0x803717
  80262b:	68 9f 00 00 00       	push   $0x9f
  802630:	68 ff 36 80 00       	push   $0x8036ff
  802635:	e8 be 04 00 00       	call   802af8 <_panic>
  80263a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80263d:	8b 40 02             	mov    0x2(%eax),%eax
  802640:	85 c0                	test   %eax,%eax
  802642:	74 11                	je     802655 <free_block+0xeb>
  802644:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802647:	8b 40 02             	mov    0x2(%eax),%eax
  80264a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80264d:	8b 52 06             	mov    0x6(%edx),%edx
  802650:	89 50 06             	mov    %edx,0x6(%eax)
  802653:	eb 14                	jmp    802669 <free_block+0xff>
  802655:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802658:	8b 40 06             	mov    0x6(%eax),%eax
  80265b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80265e:	c1 e2 04             	shl    $0x4,%edx
  802661:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802667:	89 02                	mov    %eax,(%edx)
  802669:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80266c:	8b 40 06             	mov    0x6(%eax),%eax
  80266f:	85 c0                	test   %eax,%eax
  802671:	74 11                	je     802684 <free_block+0x11a>
  802673:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802676:	8b 40 06             	mov    0x6(%eax),%eax
  802679:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80267c:	8b 52 02             	mov    0x2(%edx),%edx
  80267f:	89 50 02             	mov    %edx,0x2(%eax)
  802682:	eb 14                	jmp    802698 <free_block+0x12e>
  802684:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802687:	8b 40 02             	mov    0x2(%eax),%eax
  80268a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80268d:	c1 e2 04             	shl    $0x4,%edx
  802690:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802696:	89 02                	mov    %eax,(%edx)
  802698:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80269b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026a2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026a5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026af:	c1 e0 04             	shl    $0x4,%eax
  8026b2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026b7:	8b 00                	mov    (%eax),%eax
  8026b9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026bf:	c1 e0 04             	shl    $0x4,%eax
  8026c2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026c7:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8026c9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026cf:	39 c2                	cmp    %eax,%edx
  8026d1:	73 06                	jae    8026d9 <free_block+0x16f>
				{
					block = buddy;
  8026d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8026d9:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8026dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026df:	88 c2                	mov    %al,%dl
  8026e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e4:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8026e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8026ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026f0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8026f3:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8026f7:	0f 8e c2 fe ff ff    	jle    8025bf <free_block+0x55>
  8026fd:	eb 01                	jmp    802700 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8026ff:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802700:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802704:	0f 85 44 01 00 00    	jne    80284e <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  80270a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80270d:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802710:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802713:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802716:	80 f4 08             	xor    $0x8,%ah
  802719:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80271c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80271f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802722:	01 d0                	add    %edx,%eax
  802724:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802727:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80272a:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  80272d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802730:	8a 40 01             	mov    0x1(%eax),%al
  802733:	84 c0                	test   %al,%al
  802735:	0f 84 a9 00 00 00    	je     8027e4 <free_block+0x27a>
  80273b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80273e:	8a 00                	mov    (%eax),%al
  802740:	3c 0b                	cmp    $0xb,%al
  802742:	0f 85 9c 00 00 00    	jne    8027e4 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802748:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80274c:	75 17                	jne    802765 <free_block+0x1fb>
  80274e:	83 ec 04             	sub    $0x4,%esp
  802751:	68 17 37 80 00       	push   $0x803717
  802756:	68 bb 00 00 00       	push   $0xbb
  80275b:	68 ff 36 80 00       	push   $0x8036ff
  802760:	e8 93 03 00 00       	call   802af8 <_panic>
  802765:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802768:	8b 40 02             	mov    0x2(%eax),%eax
  80276b:	85 c0                	test   %eax,%eax
  80276d:	74 11                	je     802780 <free_block+0x216>
  80276f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802772:	8b 40 02             	mov    0x2(%eax),%eax
  802775:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802778:	8b 52 06             	mov    0x6(%edx),%edx
  80277b:	89 50 06             	mov    %edx,0x6(%eax)
  80277e:	eb 0b                	jmp    80278b <free_block+0x221>
  802780:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802783:	8b 40 06             	mov    0x6(%eax),%eax
  802786:	a3 14 41 80 00       	mov    %eax,0x804114
  80278b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80278e:	8b 40 06             	mov    0x6(%eax),%eax
  802791:	85 c0                	test   %eax,%eax
  802793:	74 11                	je     8027a6 <free_block+0x23c>
  802795:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802798:	8b 40 06             	mov    0x6(%eax),%eax
  80279b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80279e:	8b 52 02             	mov    0x2(%edx),%edx
  8027a1:	89 50 02             	mov    %edx,0x2(%eax)
  8027a4:	eb 0b                	jmp    8027b1 <free_block+0x247>
  8027a6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027a9:	8b 40 02             	mov    0x2(%eax),%eax
  8027ac:	a3 10 41 80 00       	mov    %eax,0x804110
  8027b1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027b4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027bb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027be:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027c5:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8027ca:	48                   	dec    %eax
  8027cb:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8027d0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027d3:	83 ec 0c             	sub    $0xc,%esp
  8027d6:	50                   	push   %eax
  8027d7:	e8 11 ee ff ff       	call   8015ed <delete_buddy_space>
  8027dc:	83 c4 10             	add    $0x10,%esp
  8027df:	e9 08 01 00 00       	jmp    8028ec <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8027e4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8027e8:	75 17                	jne    802801 <free_block+0x297>
  8027ea:	83 ec 04             	sub    $0x4,%esp
  8027ed:	68 38 37 80 00       	push   $0x803738
  8027f2:	68 c0 00 00 00       	push   $0xc0
  8027f7:	68 ff 36 80 00       	push   $0x8036ff
  8027fc:	e8 f7 02 00 00       	call   802af8 <_panic>
  802801:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802807:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80280a:	89 50 06             	mov    %edx,0x6(%eax)
  80280d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802810:	8b 40 06             	mov    0x6(%eax),%eax
  802813:	85 c0                	test   %eax,%eax
  802815:	74 0d                	je     802824 <free_block+0x2ba>
  802817:	a1 14 41 80 00       	mov    0x804114,%eax
  80281c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80281f:	89 50 02             	mov    %edx,0x2(%eax)
  802822:	eb 08                	jmp    80282c <free_block+0x2c2>
  802824:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802827:	a3 10 41 80 00       	mov    %eax,0x804110
  80282c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282f:	a3 14 41 80 00       	mov    %eax,0x804114
  802834:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802837:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80283e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802843:	40                   	inc    %eax
  802844:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802849:	e9 9e 00 00 00       	jmp    8028ec <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  80284e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802852:	75 17                	jne    80286b <free_block+0x301>
  802854:	83 ec 04             	sub    $0x4,%esp
  802857:	68 38 37 80 00       	push   $0x803738
  80285c:	68 c5 00 00 00       	push   $0xc5
  802861:	68 ff 36 80 00       	push   $0x8036ff
  802866:	e8 8d 02 00 00       	call   802af8 <_panic>
  80286b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80286e:	c1 e0 04             	shl    $0x4,%eax
  802871:	05 64 40 80 00       	add    $0x804064,%eax
  802876:	8b 10                	mov    (%eax),%edx
  802878:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287b:	89 50 06             	mov    %edx,0x6(%eax)
  80287e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802881:	8b 40 06             	mov    0x6(%eax),%eax
  802884:	85 c0                	test   %eax,%eax
  802886:	74 15                	je     80289d <free_block+0x333>
  802888:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80288b:	c1 e0 04             	shl    $0x4,%eax
  80288e:	05 64 40 80 00       	add    $0x804064,%eax
  802893:	8b 00                	mov    (%eax),%eax
  802895:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802898:	89 50 02             	mov    %edx,0x2(%eax)
  80289b:	eb 11                	jmp    8028ae <free_block+0x344>
  80289d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028a0:	c1 e0 04             	shl    $0x4,%eax
  8028a3:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8028a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ac:	89 02                	mov    %eax,(%edx)
  8028ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b1:	c1 e0 04             	shl    $0x4,%eax
  8028b4:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8028ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028bd:	89 02                	mov    %eax,(%edx)
  8028bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028cc:	c1 e0 04             	shl    $0x4,%eax
  8028cf:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028d4:	8b 00                	mov    (%eax),%eax
  8028d6:	8d 50 01             	lea    0x1(%eax),%edx
  8028d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028dc:	c1 e0 04             	shl    $0x4,%eax
  8028df:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028e4:	89 10                	mov    %edx,(%eax)
  8028e6:	eb 04                	jmp    8028ec <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8028e8:	90                   	nop
  8028e9:	eb 01                	jmp    8028ec <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8028eb:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8028ec:	c9                   	leave  
  8028ed:	c3                   	ret    

008028ee <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8028ee:	55                   	push   %ebp
  8028ef:	89 e5                	mov    %esp,%ebp
  8028f1:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8028f4:	83 ec 04             	sub    $0x4,%esp
  8028f7:	68 5c 37 80 00       	push   $0x80375c
  8028fc:	68 d6 00 00 00       	push   $0xd6
  802901:	68 ff 36 80 00       	push   $0x8036ff
  802906:	e8 ed 01 00 00       	call   802af8 <_panic>

0080290b <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  80290b:	55                   	push   %ebp
  80290c:	89 e5                	mov    %esp,%ebp
  80290e:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802911:	83 ec 04             	sub    $0x4,%esp
  802914:	68 80 37 80 00       	push   $0x803780
  802919:	6a 07                	push   $0x7
  80291b:	68 af 37 80 00       	push   $0x8037af
  802920:	e8 d3 01 00 00       	call   802af8 <_panic>

00802925 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802925:	55                   	push   %ebp
  802926:	89 e5                	mov    %esp,%ebp
  802928:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  80292b:	83 ec 04             	sub    $0x4,%esp
  80292e:	68 c0 37 80 00       	push   $0x8037c0
  802933:	6a 0b                	push   $0xb
  802935:	68 af 37 80 00       	push   $0x8037af
  80293a:	e8 b9 01 00 00       	call   802af8 <_panic>

0080293f <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  80293f:	55                   	push   %ebp
  802940:	89 e5                	mov    %esp,%ebp
  802942:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802945:	83 ec 04             	sub    $0x4,%esp
  802948:	68 ec 37 80 00       	push   $0x8037ec
  80294d:	6a 10                	push   $0x10
  80294f:	68 af 37 80 00       	push   $0x8037af
  802954:	e8 9f 01 00 00       	call   802af8 <_panic>

00802959 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802959:	55                   	push   %ebp
  80295a:	89 e5                	mov    %esp,%ebp
  80295c:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  80295f:	83 ec 04             	sub    $0x4,%esp
  802962:	68 1c 38 80 00       	push   $0x80381c
  802967:	6a 15                	push   $0x15
  802969:	68 af 37 80 00       	push   $0x8037af
  80296e:	e8 85 01 00 00       	call   802af8 <_panic>

00802973 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802973:	55                   	push   %ebp
  802974:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802976:	8b 45 08             	mov    0x8(%ebp),%eax
  802979:	8b 40 10             	mov    0x10(%eax),%eax
}
  80297c:	5d                   	pop    %ebp
  80297d:	c3                   	ret    

0080297e <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  80297e:	55                   	push   %ebp
  80297f:	89 e5                	mov    %esp,%ebp
  802981:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802984:	8b 55 08             	mov    0x8(%ebp),%edx
  802987:	89 d0                	mov    %edx,%eax
  802989:	c1 e0 02             	shl    $0x2,%eax
  80298c:	01 d0                	add    %edx,%eax
  80298e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802995:	01 d0                	add    %edx,%eax
  802997:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80299e:	01 d0                	add    %edx,%eax
  8029a0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8029a7:	01 d0                	add    %edx,%eax
  8029a9:	c1 e0 04             	shl    $0x4,%eax
  8029ac:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  8029af:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8029b6:	0f 31                	rdtsc  
  8029b8:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8029bb:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8029be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029c1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8029c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8029c7:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  8029ca:	eb 46                	jmp    802a12 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8029cc:	0f 31                	rdtsc  
  8029ce:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8029d1:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8029d4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8029d7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8029da:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8029dd:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  8029e0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8029e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e6:	29 c2                	sub    %eax,%edx
  8029e8:	89 d0                	mov    %edx,%eax
  8029ea:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  8029ed:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f3:	89 d1                	mov    %edx,%ecx
  8029f5:	29 c1                	sub    %eax,%ecx
  8029f7:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8029fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029fd:	39 c2                	cmp    %eax,%edx
  8029ff:	0f 97 c0             	seta   %al
  802a02:	0f b6 c0             	movzbl %al,%eax
  802a05:	29 c1                	sub    %eax,%ecx
  802a07:	89 c8                	mov    %ecx,%eax
  802a09:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  802a0c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a0f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802a12:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a15:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802a18:	72 b2                	jb     8029cc <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802a1a:	90                   	nop
  802a1b:	c9                   	leave  
  802a1c:	c3                   	ret    

00802a1d <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  802a1d:	55                   	push   %ebp
  802a1e:	89 e5                	mov    %esp,%ebp
  802a20:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802a23:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802a2a:	eb 03                	jmp    802a2f <busy_wait+0x12>
  802a2c:	ff 45 fc             	incl   -0x4(%ebp)
  802a2f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a32:	3b 45 08             	cmp    0x8(%ebp),%eax
  802a35:	72 f5                	jb     802a2c <busy_wait+0xf>
	return i;
  802a37:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802a3a:	c9                   	leave  
  802a3b:	c3                   	ret    

00802a3c <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802a3c:	55                   	push   %ebp
  802a3d:	89 e5                	mov    %esp,%ebp
  802a3f:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802a42:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a46:	74 1c                	je     802a64 <init_uspinlock+0x28>
  802a48:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802a4c:	74 16                	je     802a64 <init_uspinlock+0x28>
  802a4e:	68 4c 38 80 00       	push   $0x80384c
  802a53:	68 6b 38 80 00       	push   $0x80386b
  802a58:	6a 15                	push   $0x15
  802a5a:	68 80 38 80 00       	push   $0x803880
  802a5f:	e8 94 00 00 00       	call   802af8 <_panic>
	strcpy(lk->name, name);
  802a64:	8b 45 08             	mov    0x8(%ebp),%eax
  802a67:	83 c0 04             	add    $0x4,%eax
  802a6a:	83 ec 08             	sub    $0x8,%esp
  802a6d:	ff 75 0c             	pushl  0xc(%ebp)
  802a70:	50                   	push   %eax
  802a71:	e8 b1 e2 ff ff       	call   800d27 <strcpy>
  802a76:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802a79:	b8 01 00 00 00       	mov    $0x1,%eax
  802a7e:	2b 45 10             	sub    0x10(%ebp),%eax
  802a81:	89 c2                	mov    %eax,%edx
  802a83:	8b 45 08             	mov    0x8(%ebp),%eax
  802a86:	89 10                	mov    %edx,(%eax)
}
  802a88:	90                   	nop
  802a89:	c9                   	leave  
  802a8a:	c3                   	ret    

00802a8b <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802a8b:	55                   	push   %ebp
  802a8c:	89 e5                	mov    %esp,%ebp
  802a8e:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802a91:	90                   	nop
  802a92:	8b 45 08             	mov    0x8(%ebp),%eax
  802a95:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802a98:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802a9f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802aa2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aa5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802aa8:	f0 87 02             	lock xchg %eax,(%edx)
  802aab:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802aae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ab1:	85 c0                	test   %eax,%eax
  802ab3:	75 dd                	jne    802a92 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802ab5:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802aba:	90                   	nop
  802abb:	c9                   	leave  
  802abc:	c3                   	ret    

00802abd <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802abd:	55                   	push   %ebp
  802abe:	89 e5                	mov    %esp,%ebp
  802ac0:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac6:	8b 00                	mov    (%eax),%eax
  802ac8:	85 c0                	test   %eax,%eax
  802aca:	75 18                	jne    802ae4 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802acc:	8b 45 08             	mov    0x8(%ebp),%eax
  802acf:	83 c0 04             	add    $0x4,%eax
  802ad2:	50                   	push   %eax
  802ad3:	68 90 38 80 00       	push   $0x803890
  802ad8:	6a 30                	push   $0x30
  802ada:	68 80 38 80 00       	push   $0x803880
  802adf:	e8 14 00 00 00       	call   802af8 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802ae4:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802ae9:	8b 45 08             	mov    0x8(%ebp),%eax
  802aec:	8b 55 08             	mov    0x8(%ebp),%edx
  802aef:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802af5:	90                   	nop
  802af6:	c9                   	leave  
  802af7:	c3                   	ret    

00802af8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802af8:	55                   	push   %ebp
  802af9:	89 e5                	mov    %esp,%ebp
  802afb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802afe:	8d 45 10             	lea    0x10(%ebp),%eax
  802b01:	83 c0 04             	add    $0x4,%eax
  802b04:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802b07:	a1 48 41 90 00       	mov    0x904148,%eax
  802b0c:	85 c0                	test   %eax,%eax
  802b0e:	74 16                	je     802b26 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802b10:	a1 48 41 90 00       	mov    0x904148,%eax
  802b15:	83 ec 08             	sub    $0x8,%esp
  802b18:	50                   	push   %eax
  802b19:	68 b0 38 80 00       	push   $0x8038b0
  802b1e:	e8 dc da ff ff       	call   8005ff <cprintf>
  802b23:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802b26:	a1 04 40 80 00       	mov    0x804004,%eax
  802b2b:	83 ec 0c             	sub    $0xc,%esp
  802b2e:	ff 75 0c             	pushl  0xc(%ebp)
  802b31:	ff 75 08             	pushl  0x8(%ebp)
  802b34:	50                   	push   %eax
  802b35:	68 b8 38 80 00       	push   $0x8038b8
  802b3a:	6a 74                	push   $0x74
  802b3c:	e8 eb da ff ff       	call   80062c <cprintf_colored>
  802b41:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802b44:	8b 45 10             	mov    0x10(%ebp),%eax
  802b47:	83 ec 08             	sub    $0x8,%esp
  802b4a:	ff 75 f4             	pushl  -0xc(%ebp)
  802b4d:	50                   	push   %eax
  802b4e:	e8 3d da ff ff       	call   800590 <vcprintf>
  802b53:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802b56:	83 ec 08             	sub    $0x8,%esp
  802b59:	6a 00                	push   $0x0
  802b5b:	68 e0 38 80 00       	push   $0x8038e0
  802b60:	e8 2b da ff ff       	call   800590 <vcprintf>
  802b65:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802b68:	e8 a4 d9 ff ff       	call   800511 <exit>

	// should not return here
	while (1) ;
  802b6d:	eb fe                	jmp    802b6d <_panic+0x75>

00802b6f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802b6f:	55                   	push   %ebp
  802b70:	89 e5                	mov    %esp,%ebp
  802b72:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802b75:	a1 20 40 80 00       	mov    0x804020,%eax
  802b7a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802b80:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b83:	39 c2                	cmp    %eax,%edx
  802b85:	74 14                	je     802b9b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802b87:	83 ec 04             	sub    $0x4,%esp
  802b8a:	68 e4 38 80 00       	push   $0x8038e4
  802b8f:	6a 26                	push   $0x26
  802b91:	68 30 39 80 00       	push   $0x803930
  802b96:	e8 5d ff ff ff       	call   802af8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802b9b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802ba2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802ba9:	e9 c5 00 00 00       	jmp    802c73 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802bae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  802bbb:	01 d0                	add    %edx,%eax
  802bbd:	8b 00                	mov    (%eax),%eax
  802bbf:	85 c0                	test   %eax,%eax
  802bc1:	75 08                	jne    802bcb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802bc3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802bc6:	e9 a5 00 00 00       	jmp    802c70 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802bcb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bd2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802bd9:	eb 69                	jmp    802c44 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802bdb:	a1 20 40 80 00       	mov    0x804020,%eax
  802be0:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802be6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802be9:	89 d0                	mov    %edx,%eax
  802beb:	01 c0                	add    %eax,%eax
  802bed:	01 d0                	add    %edx,%eax
  802bef:	c1 e0 03             	shl    $0x3,%eax
  802bf2:	01 c8                	add    %ecx,%eax
  802bf4:	8a 40 04             	mov    0x4(%eax),%al
  802bf7:	84 c0                	test   %al,%al
  802bf9:	75 46                	jne    802c41 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802bfb:	a1 20 40 80 00       	mov    0x804020,%eax
  802c00:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c06:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c09:	89 d0                	mov    %edx,%eax
  802c0b:	01 c0                	add    %eax,%eax
  802c0d:	01 d0                	add    %edx,%eax
  802c0f:	c1 e0 03             	shl    $0x3,%eax
  802c12:	01 c8                	add    %ecx,%eax
  802c14:	8b 00                	mov    (%eax),%eax
  802c16:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802c19:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c1c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c21:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802c23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c26:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802c2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c30:	01 c8                	add    %ecx,%eax
  802c32:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c34:	39 c2                	cmp    %eax,%edx
  802c36:	75 09                	jne    802c41 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802c38:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802c3f:	eb 15                	jmp    802c56 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c41:	ff 45 e8             	incl   -0x18(%ebp)
  802c44:	a1 20 40 80 00       	mov    0x804020,%eax
  802c49:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c4f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c52:	39 c2                	cmp    %eax,%edx
  802c54:	77 85                	ja     802bdb <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802c56:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c5a:	75 14                	jne    802c70 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802c5c:	83 ec 04             	sub    $0x4,%esp
  802c5f:	68 3c 39 80 00       	push   $0x80393c
  802c64:	6a 3a                	push   $0x3a
  802c66:	68 30 39 80 00       	push   $0x803930
  802c6b:	e8 88 fe ff ff       	call   802af8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802c70:	ff 45 f0             	incl   -0x10(%ebp)
  802c73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c76:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802c79:	0f 8c 2f ff ff ff    	jl     802bae <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802c7f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c86:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802c8d:	eb 26                	jmp    802cb5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802c8f:	a1 20 40 80 00       	mov    0x804020,%eax
  802c94:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c9a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802c9d:	89 d0                	mov    %edx,%eax
  802c9f:	01 c0                	add    %eax,%eax
  802ca1:	01 d0                	add    %edx,%eax
  802ca3:	c1 e0 03             	shl    $0x3,%eax
  802ca6:	01 c8                	add    %ecx,%eax
  802ca8:	8a 40 04             	mov    0x4(%eax),%al
  802cab:	3c 01                	cmp    $0x1,%al
  802cad:	75 03                	jne    802cb2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802caf:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cb2:	ff 45 e0             	incl   -0x20(%ebp)
  802cb5:	a1 20 40 80 00       	mov    0x804020,%eax
  802cba:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802cc0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cc3:	39 c2                	cmp    %eax,%edx
  802cc5:	77 c8                	ja     802c8f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802cc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cca:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802ccd:	74 14                	je     802ce3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802ccf:	83 ec 04             	sub    $0x4,%esp
  802cd2:	68 90 39 80 00       	push   $0x803990
  802cd7:	6a 44                	push   $0x44
  802cd9:	68 30 39 80 00       	push   $0x803930
  802cde:	e8 15 fe ff ff       	call   802af8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802ce3:	90                   	nop
  802ce4:	c9                   	leave  
  802ce5:	c3                   	ret    
  802ce6:	66 90                	xchg   %ax,%ax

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
