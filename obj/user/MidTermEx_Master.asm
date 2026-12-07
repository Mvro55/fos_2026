
obj/user/MidTermEx_Master:     file format elf32-i386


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
  800031:	e8 de 02 00 00       	call   800314 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
// Scenario that tests the usage of shared variables
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 38             	sub    $0x38,%esp
	/*[1] CREATE SHARED VARIABLE & INITIALIZE IT*/
	int *X = smalloc("X", sizeof(int) , 1) ;
  80003e:	83 ec 04             	sub    $0x4,%esp
  800041:	6a 01                	push   $0x1
  800043:	6a 04                	push   $0x4
  800045:	68 00 2f 80 00       	push   $0x802f00
  80004a:	e8 19 1c 00 00       	call   801c68 <smalloc>
  80004f:	83 c4 10             	add    $0x10,%esp
  800052:	89 45 f4             	mov    %eax,-0xc(%ebp)
	*X = 5 ;
  800055:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800058:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	char select;
	sys_lock_cons();
  80005e:	e8 ea 1c 00 00       	call   801d4d <sys_lock_cons>
	{
		cprintf("%~Which type of concurrency protection do you want to use? \n") ;
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 04 2f 80 00       	push   $0x802f04
  80006b:	e8 00 06 00 00       	call   800670 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("%~0) Nothing\n") ;
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 41 2f 80 00       	push   $0x802f41
  80007b:	e8 f0 05 00 00       	call   800670 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("%~1) Semaphores\n") ;
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 4f 2f 80 00       	push   $0x802f4f
  80008b:	e8 e0 05 00 00       	call   800670 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("%~2) SpinLock\n") ;
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 60 2f 80 00       	push   $0x802f60
  80009b:	e8 d0 05 00 00       	call   800670 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("%~your choice (0, 1, 2): ") ;
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 6f 2f 80 00       	push   $0x802f6f
  8000ab:	e8 c0 05 00 00       	call   800670 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp
		select = getchar() ;
  8000b3:	e8 39 02 00 00       	call   8002f1 <getchar>
  8000b8:	88 45 f3             	mov    %al,-0xd(%ebp)
		cputchar(select);
  8000bb:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  8000bf:	83 ec 0c             	sub    $0xc,%esp
  8000c2:	50                   	push   %eax
  8000c3:	e8 0a 02 00 00       	call   8002d2 <cputchar>
  8000c8:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  8000cb:	83 ec 0c             	sub    $0xc,%esp
  8000ce:	6a 0a                	push   $0xa
  8000d0:	e8 fd 01 00 00       	call   8002d2 <cputchar>
  8000d5:	83 c4 10             	add    $0x10,%esp
	}
	sys_unlock_cons();
  8000d8:	e8 8a 1c 00 00       	call   801d67 <sys_unlock_cons>

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *protType = smalloc("protType", sizeof(int) , 0) ;
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 04                	push   $0x4
  8000e4:	68 89 2f 80 00       	push   $0x802f89
  8000e9:	e8 7a 1b 00 00       	call   801c68 <smalloc>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	*protType = 0 ;
  8000f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	if (select == '1') 		*protType = 1 ;
  8000fd:	80 7d f3 31          	cmpb   $0x31,-0xd(%ebp)
  800101:	75 0b                	jne    80010e <_main+0xd6>
  800103:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800106:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  80010c:	eb 0f                	jmp    80011d <_main+0xe5>
	else if (select == '2') *protType = 2 ;
  80010e:	80 7d f3 32          	cmpb   $0x32,-0xd(%ebp)
  800112:	75 09                	jne    80011d <_main+0xe5>
  800114:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800117:	c7 00 02 00 00 00    	movl   $0x2,(%eax)

	struct semaphore T, finished, finishedCountMutex;
	struct uspinlock *sT, *sfinishedCountMutex;
	int *numOfFinished ;
	if (*protType == 1)
  80011d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800120:	8b 00                	mov    (%eax),%eax
  800122:	83 f8 01             	cmp    $0x1,%eax
  800125:	75 44                	jne    80016b <_main+0x133>
	{
		T = create_semaphore("T", 0);
  800127:	8d 45 d4             	lea    -0x2c(%ebp),%eax
  80012a:	83 ec 04             	sub    $0x4,%esp
  80012d:	6a 00                	push   $0x0
  80012f:	68 92 2f 80 00       	push   $0x802f92
  800134:	50                   	push   %eax
  800135:	e8 42 28 00 00       	call   80297c <create_semaphore>
  80013a:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  80013d:	8d 45 d0             	lea    -0x30(%ebp),%eax
  800140:	83 ec 04             	sub    $0x4,%esp
  800143:	6a 00                	push   $0x0
  800145:	68 94 2f 80 00       	push   $0x802f94
  80014a:	50                   	push   %eax
  80014b:	e8 2c 28 00 00       	call   80297c <create_semaphore>
  800150:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  800153:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800156:	83 ec 04             	sub    $0x4,%esp
  800159:	6a 01                	push   $0x1
  80015b:	68 9d 2f 80 00       	push   $0x802f9d
  800160:	50                   	push   %eax
  800161:	e8 16 28 00 00       	call   80297c <create_semaphore>
  800166:	83 c4 0c             	add    $0xc,%esp
  800169:	eb 62                	jmp    8001cd <_main+0x195>
	}
	else if (*protType == 2)
  80016b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80016e:	8b 00                	mov    (%eax),%eax
  800170:	83 f8 02             	cmp    $0x2,%eax
  800173:	75 58                	jne    8001cd <_main+0x195>
	{
		sT = smalloc("T", sizeof(struct uspinlock), 1);
  800175:	83 ec 04             	sub    $0x4,%esp
  800178:	6a 01                	push   $0x1
  80017a:	6a 44                	push   $0x44
  80017c:	68 92 2f 80 00       	push   $0x802f92
  800181:	e8 e2 1a 00 00       	call   801c68 <smalloc>
  800186:	83 c4 10             	add    $0x10,%esp
  800189:	89 45 e8             	mov    %eax,-0x18(%ebp)
		init_uspinlock(sT, "T", 0);
  80018c:	83 ec 04             	sub    $0x4,%esp
  80018f:	6a 00                	push   $0x0
  800191:	68 92 2f 80 00       	push   $0x802f92
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 51 28 00 00       	call   8029ef <init_uspinlock>
  80019e:	83 c4 10             	add    $0x10,%esp
		sfinishedCountMutex = smalloc("finishedCountMutex", sizeof(struct uspinlock), 1);
  8001a1:	83 ec 04             	sub    $0x4,%esp
  8001a4:	6a 01                	push   $0x1
  8001a6:	6a 44                	push   $0x44
  8001a8:	68 9d 2f 80 00       	push   $0x802f9d
  8001ad:	e8 b6 1a 00 00       	call   801c68 <smalloc>
  8001b2:	83 c4 10             	add    $0x10,%esp
  8001b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		init_uspinlock(sfinishedCountMutex, "finishedCountMutex", 1);
  8001b8:	83 ec 04             	sub    $0x4,%esp
  8001bb:	6a 01                	push   $0x1
  8001bd:	68 9d 2f 80 00       	push   $0x802f9d
  8001c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001c5:	e8 25 28 00 00       	call   8029ef <init_uspinlock>
  8001ca:	83 c4 10             	add    $0x10,%esp
	}
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  8001cd:	83 ec 04             	sub    $0x4,%esp
  8001d0:	6a 01                	push   $0x1
  8001d2:	6a 04                	push   $0x4
  8001d4:	68 b0 2f 80 00       	push   $0x802fb0
  8001d9:	e8 8a 1a 00 00       	call   801c68 <smalloc>
  8001de:	83 c4 10             	add    $0x10,%esp
  8001e1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	*numOfFinished = 0 ;
  8001e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8001e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	/*[4] CREATE AND RUN ProcessA & ProcessB*/

	//Create the 2 processes
	int32 envIdProcessA = sys_create_env("midterm_a", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8001ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8001f2:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8001f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8001fd:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800203:	a1 20 40 80 00       	mov    0x804020,%eax
  800208:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80020e:	51                   	push   %ecx
  80020f:	52                   	push   %edx
  800210:	50                   	push   %eax
  800211:	68 be 2f 80 00       	push   $0x802fbe
  800216:	e8 3c 1d 00 00       	call   801f57 <sys_create_env>
  80021b:	83 c4 10             	add    $0x10,%esp
  80021e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int32 envIdProcessB = sys_create_env("midterm_b", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800221:	a1 20 40 80 00       	mov    0x804020,%eax
  800226:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  80022c:	a1 20 40 80 00       	mov    0x804020,%eax
  800231:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800237:	a1 20 40 80 00       	mov    0x804020,%eax
  80023c:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800242:	51                   	push   %ecx
  800243:	52                   	push   %edx
  800244:	50                   	push   %eax
  800245:	68 c8 2f 80 00       	push   $0x802fc8
  80024a:	e8 08 1d 00 00       	call   801f57 <sys_create_env>
  80024f:	83 c4 10             	add    $0x10,%esp
  800252:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	ff 75 dc             	pushl  -0x24(%ebp)
  80025b:	e8 15 1d 00 00       	call   801f75 <sys_run_env>
  800260:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdProcessB);
  800263:	83 ec 0c             	sub    $0xc,%esp
  800266:	ff 75 d8             	pushl  -0x28(%ebp)
  800269:	e8 07 1d 00 00       	call   801f75 <sys_run_env>
  80026e:	83 c4 10             	add    $0x10,%esp

	/*[5] WAIT TILL FINISHING BOTH PROCESSES*/
	if (*protType == 1)
  800271:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800274:	8b 00                	mov    (%eax),%eax
  800276:	83 f8 01             	cmp    $0x1,%eax
  800279:	75 1c                	jne    800297 <_main+0x25f>
	{
		wait_semaphore(finished);
  80027b:	83 ec 0c             	sub    $0xc,%esp
  80027e:	ff 75 d0             	pushl  -0x30(%ebp)
  800281:	e8 2a 27 00 00       	call   8029b0 <wait_semaphore>
  800286:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	ff 75 d0             	pushl  -0x30(%ebp)
  80028f:	e8 1c 27 00 00       	call   8029b0 <wait_semaphore>
  800294:	83 c4 10             	add    $0x10,%esp
	}
	if (*protType == 2)
  800297:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80029a:	8b 00                	mov    (%eax),%eax
  80029c:	83 f8 02             	cmp    $0x2,%eax
  80029f:	75 0d                	jne    8002ae <_main+0x276>
	{
		while (*numOfFinished != 2) ;
  8002a1:	90                   	nop
  8002a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002a5:	8b 00                	mov    (%eax),%eax
  8002a7:	83 f8 02             	cmp    $0x2,%eax
  8002aa:	75 f6                	jne    8002a2 <_main+0x26a>
  8002ac:	eb 0b                	jmp    8002b9 <_main+0x281>
	}
	else
	{
		while (*numOfFinished != 2) ;
  8002ae:	90                   	nop
  8002af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002b2:	8b 00                	mov    (%eax),%eax
  8002b4:	83 f8 02             	cmp    $0x2,%eax
  8002b7:	75 f6                	jne    8002af <_main+0x277>
	}

	/*[6] PRINT X*/
	atomic_cprintf("%~Final value of X = %d\n", *X);
  8002b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002bc:	8b 00                	mov    (%eax),%eax
  8002be:	83 ec 08             	sub    $0x8,%esp
  8002c1:	50                   	push   %eax
  8002c2:	68 d2 2f 80 00       	push   $0x802fd2
  8002c7:	e8 16 04 00 00       	call   8006e2 <atomic_cprintf>
  8002cc:	83 c4 10             	add    $0x10,%esp

	return;
  8002cf:	90                   	nop
}
  8002d0:	c9                   	leave  
  8002d1:	c3                   	ret    

008002d2 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8002d2:	55                   	push   %ebp
  8002d3:	89 e5                	mov    %esp,%ebp
  8002d5:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8002d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8002db:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8002de:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8002e2:	83 ec 0c             	sub    $0xc,%esp
  8002e5:	50                   	push   %eax
  8002e6:	e8 aa 1b 00 00       	call   801e95 <sys_cputc>
  8002eb:	83 c4 10             	add    $0x10,%esp
}
  8002ee:	90                   	nop
  8002ef:	c9                   	leave  
  8002f0:	c3                   	ret    

008002f1 <getchar>:


int
getchar(void)
{
  8002f1:	55                   	push   %ebp
  8002f2:	89 e5                	mov    %esp,%ebp
  8002f4:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8002f7:	e8 38 1a 00 00       	call   801d34 <sys_cgetc>
  8002fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002ff:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800303:	74 f2                	je     8002f7 <getchar+0x6>
	return c;
  800305:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800308:	c9                   	leave  
  800309:	c3                   	ret    

0080030a <iscons>:

int iscons(int fdnum)
{
  80030a:	55                   	push   %ebp
  80030b:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80030d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800312:	5d                   	pop    %ebp
  800313:	c3                   	ret    

00800314 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800314:	55                   	push   %ebp
  800315:	89 e5                	mov    %esp,%ebp
  800317:	57                   	push   %edi
  800318:	56                   	push   %esi
  800319:	53                   	push   %ebx
  80031a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800320:	e8 a0 1c 00 00       	call   801fc5 <sys_getenvindex>
  800325:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800328:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80032b:	89 d0                	mov    %edx,%eax
  80032d:	c1 e0 03             	shl    $0x3,%eax
  800330:	01 d0                	add    %edx,%eax
  800332:	c1 e0 06             	shl    $0x6,%eax
  800335:	01 d0                	add    %edx,%eax
  800337:	c1 e0 03             	shl    $0x3,%eax
  80033a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80033f:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800344:	a1 20 40 80 00       	mov    0x804020,%eax
  800349:	8a 40 10             	mov    0x10(%eax),%al
  80034c:	84 c0                	test   %al,%al
  80034e:	74 0d                	je     80035d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800350:	a1 20 40 80 00       	mov    0x804020,%eax
  800355:	83 c0 10             	add    $0x10,%eax
  800358:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80035d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800361:	7e 0a                	jle    80036d <libmain+0x59>
		binaryname = argv[0];
  800363:	8b 45 0c             	mov    0xc(%ebp),%eax
  800366:	8b 00                	mov    (%eax),%eax
  800368:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80036d:	83 ec 08             	sub    $0x8,%esp
  800370:	ff 75 0c             	pushl  0xc(%ebp)
  800373:	ff 75 08             	pushl  0x8(%ebp)
  800376:	e8 bd fc ff ff       	call   800038 <_main>
  80037b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80037e:	a1 00 40 80 00       	mov    0x804000,%eax
  800383:	85 c0                	test   %eax,%eax
  800385:	0f 84 d3 01 00 00    	je     80055e <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80038b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800391:	bb 67 31 80 00       	mov    $0x803167,%ebx
  800396:	ba 0e 00 00 00       	mov    $0xe,%edx
  80039b:	89 c7                	mov    %eax,%edi
  80039d:	89 de                	mov    %ebx,%esi
  80039f:	89 d1                	mov    %edx,%ecx
  8003a1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003a3:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8003a9:	b9 56 00 00 00       	mov    $0x56,%ecx
  8003ae:	b0 00                	mov    $0x0,%al
  8003b0:	89 d7                	mov    %edx,%edi
  8003b2:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8003b4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8003bb:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	50                   	push   %eax
  8003c2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8003c8:	50                   	push   %eax
  8003c9:	e8 f7 1d 00 00       	call   8021c5 <sys_utilities>
  8003ce:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003d1:	e8 77 19 00 00       	call   801d4d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003d6:	83 ec 0c             	sub    $0xc,%esp
  8003d9:	68 04 30 80 00       	push   $0x803004
  8003de:	e8 8d 02 00 00       	call   800670 <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003e9:	85 c0                	test   %eax,%eax
  8003eb:	74 58                	je     800445 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ed:	e8 f1 1d 00 00       	call   8021e3 <sys_get_optimal_num_faults>
  8003f2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003f5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003fb:	bb cb 31 80 00       	mov    $0x8031cb,%ebx
  800400:	ba 11 00 00 00       	mov    $0x11,%edx
  800405:	89 c7                	mov    %eax,%edi
  800407:	89 de                	mov    %ebx,%esi
  800409:	89 d1                	mov    %edx,%ecx
  80040b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80040d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800410:	b9 53 00 00 00       	mov    $0x53,%ecx
  800415:	b0 00                	mov    $0x0,%al
  800417:	89 d7                	mov    %edx,%edi
  800419:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80041b:	83 ec 08             	sub    $0x8,%esp
  80041e:	ff 75 dc             	pushl  -0x24(%ebp)
  800421:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800427:	50                   	push   %eax
  800428:	e8 98 1d 00 00       	call   8021c5 <sys_utilities>
  80042d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800430:	83 ec 08             	sub    $0x8,%esp
  800433:	ff 75 dc             	pushl  -0x24(%ebp)
  800436:	68 2c 30 80 00       	push   $0x80302c
  80043b:	e8 30 02 00 00       	call   800670 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
  800443:	eb 59                	jmp    80049e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800445:	a1 20 40 80 00       	mov    0x804020,%eax
  80044a:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800450:	a1 20 40 80 00       	mov    0x804020,%eax
  800455:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80045b:	83 ec 04             	sub    $0x4,%esp
  80045e:	52                   	push   %edx
  80045f:	50                   	push   %eax
  800460:	68 50 30 80 00       	push   $0x803050
  800465:	e8 06 02 00 00       	call   800670 <cprintf>
  80046a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80046d:	a1 20 40 80 00       	mov    0x804020,%eax
  800472:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800478:	a1 20 40 80 00       	mov    0x804020,%eax
  80047d:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800483:	a1 20 40 80 00       	mov    0x804020,%eax
  800488:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80048e:	51                   	push   %ecx
  80048f:	52                   	push   %edx
  800490:	50                   	push   %eax
  800491:	68 7c 30 80 00       	push   $0x80307c
  800496:	e8 d5 01 00 00       	call   800670 <cprintf>
  80049b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80049e:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a3:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8004a9:	83 ec 08             	sub    $0x8,%esp
  8004ac:	50                   	push   %eax
  8004ad:	68 d9 30 80 00       	push   $0x8030d9
  8004b2:	e8 b9 01 00 00       	call   800670 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8004ba:	83 ec 0c             	sub    $0xc,%esp
  8004bd:	68 f2 30 80 00       	push   $0x8030f2
  8004c2:	e8 a9 01 00 00       	call   800670 <cprintf>
  8004c7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004d1:	eb 28                	jmp    8004fb <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8004d8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004db:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004e1:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8004e4:	83 ec 04             	sub    $0x4,%esp
  8004e7:	50                   	push   %eax
  8004e8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004eb:	68 0e 31 80 00       	push   $0x80310e
  8004f0:	e8 7b 01 00 00       	call   800670 <cprintf>
  8004f5:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004f8:	ff 45 e4             	incl   -0x1c(%ebp)
  8004fb:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004ff:	7e d2                	jle    8004d3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800501:	83 ec 0c             	sub    $0xc,%esp
  800504:	68 1d 31 80 00       	push   $0x80311d
  800509:	e8 62 01 00 00       	call   800670 <cprintf>
  80050e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800511:	a1 20 40 80 00       	mov    0x804020,%eax
  800516:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80051c:	83 ec 08             	sub    $0x8,%esp
  80051f:	50                   	push   %eax
  800520:	68 24 31 80 00       	push   $0x803124
  800525:	e8 46 01 00 00       	call   800670 <cprintf>
  80052a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80052d:	a1 20 40 80 00       	mov    0x804020,%eax
  800532:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800538:	83 ec 08             	sub    $0x8,%esp
  80053b:	50                   	push   %eax
  80053c:	68 44 31 80 00       	push   $0x803144
  800541:	e8 2a 01 00 00       	call   800670 <cprintf>
  800546:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800549:	83 ec 0c             	sub    $0xc,%esp
  80054c:	68 04 30 80 00       	push   $0x803004
  800551:	e8 1a 01 00 00       	call   800670 <cprintf>
  800556:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800559:	e8 09 18 00 00       	call   801d67 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80055e:	e8 1f 00 00 00       	call   800582 <exit>
}
  800563:	90                   	nop
  800564:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800567:	5b                   	pop    %ebx
  800568:	5e                   	pop    %esi
  800569:	5f                   	pop    %edi
  80056a:	5d                   	pop    %ebp
  80056b:	c3                   	ret    

0080056c <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80056c:	55                   	push   %ebp
  80056d:	89 e5                	mov    %esp,%ebp
  80056f:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800572:	83 ec 0c             	sub    $0xc,%esp
  800575:	6a 00                	push   $0x0
  800577:	e8 15 1a 00 00       	call   801f91 <sys_destroy_env>
  80057c:	83 c4 10             	add    $0x10,%esp
}
  80057f:	90                   	nop
  800580:	c9                   	leave  
  800581:	c3                   	ret    

00800582 <exit>:

void
exit(void)
{
  800582:	55                   	push   %ebp
  800583:	89 e5                	mov    %esp,%ebp
  800585:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800588:	e8 6a 1a 00 00       	call   801ff7 <sys_exit_env>
}
  80058d:	90                   	nop
  80058e:	c9                   	leave  
  80058f:	c3                   	ret    

00800590 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800590:	55                   	push   %ebp
  800591:	89 e5                	mov    %esp,%ebp
  800593:	53                   	push   %ebx
  800594:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800597:	8b 45 0c             	mov    0xc(%ebp),%eax
  80059a:	8b 00                	mov    (%eax),%eax
  80059c:	8d 48 01             	lea    0x1(%eax),%ecx
  80059f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005a2:	89 0a                	mov    %ecx,(%edx)
  8005a4:	8b 55 08             	mov    0x8(%ebp),%edx
  8005a7:	88 d1                	mov    %dl,%cl
  8005a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005ac:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b3:	8b 00                	mov    (%eax),%eax
  8005b5:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005ba:	75 30                	jne    8005ec <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005bc:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8005c2:	a0 40 40 80 00       	mov    0x804040,%al
  8005c7:	0f b6 c0             	movzbl %al,%eax
  8005ca:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005cd:	8b 09                	mov    (%ecx),%ecx
  8005cf:	89 cb                	mov    %ecx,%ebx
  8005d1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005d4:	83 c1 08             	add    $0x8,%ecx
  8005d7:	52                   	push   %edx
  8005d8:	50                   	push   %eax
  8005d9:	53                   	push   %ebx
  8005da:	51                   	push   %ecx
  8005db:	e8 29 17 00 00       	call   801d09 <sys_cputs>
  8005e0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ef:	8b 40 04             	mov    0x4(%eax),%eax
  8005f2:	8d 50 01             	lea    0x1(%eax),%edx
  8005f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f8:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005fb:	90                   	nop
  8005fc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005ff:	c9                   	leave  
  800600:	c3                   	ret    

00800601 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800601:	55                   	push   %ebp
  800602:	89 e5                	mov    %esp,%ebp
  800604:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80060a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800611:	00 00 00 
	b.cnt = 0;
  800614:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80061b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80061e:	ff 75 0c             	pushl  0xc(%ebp)
  800621:	ff 75 08             	pushl  0x8(%ebp)
  800624:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80062a:	50                   	push   %eax
  80062b:	68 90 05 80 00       	push   $0x800590
  800630:	e8 5a 02 00 00       	call   80088f <vprintfmt>
  800635:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800638:	8b 15 28 41 80 00    	mov    0x804128,%edx
  80063e:	a0 40 40 80 00       	mov    0x804040,%al
  800643:	0f b6 c0             	movzbl %al,%eax
  800646:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80064c:	52                   	push   %edx
  80064d:	50                   	push   %eax
  80064e:	51                   	push   %ecx
  80064f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800655:	83 c0 08             	add    $0x8,%eax
  800658:	50                   	push   %eax
  800659:	e8 ab 16 00 00       	call   801d09 <sys_cputs>
  80065e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800661:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800668:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80066e:	c9                   	leave  
  80066f:	c3                   	ret    

00800670 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800670:	55                   	push   %ebp
  800671:	89 e5                	mov    %esp,%ebp
  800673:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800676:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  80067d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800680:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800683:	8b 45 08             	mov    0x8(%ebp),%eax
  800686:	83 ec 08             	sub    $0x8,%esp
  800689:	ff 75 f4             	pushl  -0xc(%ebp)
  80068c:	50                   	push   %eax
  80068d:	e8 6f ff ff ff       	call   800601 <vcprintf>
  800692:	83 c4 10             	add    $0x10,%esp
  800695:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800698:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80069b:	c9                   	leave  
  80069c:	c3                   	ret    

0080069d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80069d:	55                   	push   %ebp
  80069e:	89 e5                	mov    %esp,%ebp
  8006a0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006a3:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ad:	c1 e0 08             	shl    $0x8,%eax
  8006b0:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  8006b5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006b8:	83 c0 04             	add    $0x4,%eax
  8006bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006c1:	83 ec 08             	sub    $0x8,%esp
  8006c4:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c7:	50                   	push   %eax
  8006c8:	e8 34 ff ff ff       	call   800601 <vcprintf>
  8006cd:	83 c4 10             	add    $0x10,%esp
  8006d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006d3:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  8006da:	07 00 00 

	return cnt;
  8006dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006e0:	c9                   	leave  
  8006e1:	c3                   	ret    

008006e2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006e2:	55                   	push   %ebp
  8006e3:	89 e5                	mov    %esp,%ebp
  8006e5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006e8:	e8 60 16 00 00       	call   801d4d <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006ed:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f6:	83 ec 08             	sub    $0x8,%esp
  8006f9:	ff 75 f4             	pushl  -0xc(%ebp)
  8006fc:	50                   	push   %eax
  8006fd:	e8 ff fe ff ff       	call   800601 <vcprintf>
  800702:	83 c4 10             	add    $0x10,%esp
  800705:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800708:	e8 5a 16 00 00       	call   801d67 <sys_unlock_cons>
	return cnt;
  80070d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800710:	c9                   	leave  
  800711:	c3                   	ret    

00800712 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800712:	55                   	push   %ebp
  800713:	89 e5                	mov    %esp,%ebp
  800715:	53                   	push   %ebx
  800716:	83 ec 14             	sub    $0x14,%esp
  800719:	8b 45 10             	mov    0x10(%ebp),%eax
  80071c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80071f:	8b 45 14             	mov    0x14(%ebp),%eax
  800722:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800725:	8b 45 18             	mov    0x18(%ebp),%eax
  800728:	ba 00 00 00 00       	mov    $0x0,%edx
  80072d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800730:	77 55                	ja     800787 <printnum+0x75>
  800732:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800735:	72 05                	jb     80073c <printnum+0x2a>
  800737:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80073a:	77 4b                	ja     800787 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80073c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80073f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800742:	8b 45 18             	mov    0x18(%ebp),%eax
  800745:	ba 00 00 00 00       	mov    $0x0,%edx
  80074a:	52                   	push   %edx
  80074b:	50                   	push   %eax
  80074c:	ff 75 f4             	pushl  -0xc(%ebp)
  80074f:	ff 75 f0             	pushl  -0x10(%ebp)
  800752:	e8 45 25 00 00       	call   802c9c <__udivdi3>
  800757:	83 c4 10             	add    $0x10,%esp
  80075a:	83 ec 04             	sub    $0x4,%esp
  80075d:	ff 75 20             	pushl  0x20(%ebp)
  800760:	53                   	push   %ebx
  800761:	ff 75 18             	pushl  0x18(%ebp)
  800764:	52                   	push   %edx
  800765:	50                   	push   %eax
  800766:	ff 75 0c             	pushl  0xc(%ebp)
  800769:	ff 75 08             	pushl  0x8(%ebp)
  80076c:	e8 a1 ff ff ff       	call   800712 <printnum>
  800771:	83 c4 20             	add    $0x20,%esp
  800774:	eb 1a                	jmp    800790 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800776:	83 ec 08             	sub    $0x8,%esp
  800779:	ff 75 0c             	pushl  0xc(%ebp)
  80077c:	ff 75 20             	pushl  0x20(%ebp)
  80077f:	8b 45 08             	mov    0x8(%ebp),%eax
  800782:	ff d0                	call   *%eax
  800784:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800787:	ff 4d 1c             	decl   0x1c(%ebp)
  80078a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80078e:	7f e6                	jg     800776 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800790:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800793:	bb 00 00 00 00       	mov    $0x0,%ebx
  800798:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80079b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80079e:	53                   	push   %ebx
  80079f:	51                   	push   %ecx
  8007a0:	52                   	push   %edx
  8007a1:	50                   	push   %eax
  8007a2:	e8 05 26 00 00       	call   802dac <__umoddi3>
  8007a7:	83 c4 10             	add    $0x10,%esp
  8007aa:	05 54 34 80 00       	add    $0x803454,%eax
  8007af:	8a 00                	mov    (%eax),%al
  8007b1:	0f be c0             	movsbl %al,%eax
  8007b4:	83 ec 08             	sub    $0x8,%esp
  8007b7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ba:	50                   	push   %eax
  8007bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007be:	ff d0                	call   *%eax
  8007c0:	83 c4 10             	add    $0x10,%esp
}
  8007c3:	90                   	nop
  8007c4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007c7:	c9                   	leave  
  8007c8:	c3                   	ret    

008007c9 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007c9:	55                   	push   %ebp
  8007ca:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007cc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007d0:	7e 1c                	jle    8007ee <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d5:	8b 00                	mov    (%eax),%eax
  8007d7:	8d 50 08             	lea    0x8(%eax),%edx
  8007da:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dd:	89 10                	mov    %edx,(%eax)
  8007df:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e2:	8b 00                	mov    (%eax),%eax
  8007e4:	83 e8 08             	sub    $0x8,%eax
  8007e7:	8b 50 04             	mov    0x4(%eax),%edx
  8007ea:	8b 00                	mov    (%eax),%eax
  8007ec:	eb 40                	jmp    80082e <getuint+0x65>
	else if (lflag)
  8007ee:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007f2:	74 1e                	je     800812 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f7:	8b 00                	mov    (%eax),%eax
  8007f9:	8d 50 04             	lea    0x4(%eax),%edx
  8007fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ff:	89 10                	mov    %edx,(%eax)
  800801:	8b 45 08             	mov    0x8(%ebp),%eax
  800804:	8b 00                	mov    (%eax),%eax
  800806:	83 e8 04             	sub    $0x4,%eax
  800809:	8b 00                	mov    (%eax),%eax
  80080b:	ba 00 00 00 00       	mov    $0x0,%edx
  800810:	eb 1c                	jmp    80082e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	8b 00                	mov    (%eax),%eax
  800817:	8d 50 04             	lea    0x4(%eax),%edx
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	89 10                	mov    %edx,(%eax)
  80081f:	8b 45 08             	mov    0x8(%ebp),%eax
  800822:	8b 00                	mov    (%eax),%eax
  800824:	83 e8 04             	sub    $0x4,%eax
  800827:	8b 00                	mov    (%eax),%eax
  800829:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80082e:	5d                   	pop    %ebp
  80082f:	c3                   	ret    

00800830 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800830:	55                   	push   %ebp
  800831:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800833:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800837:	7e 1c                	jle    800855 <getint+0x25>
		return va_arg(*ap, long long);
  800839:	8b 45 08             	mov    0x8(%ebp),%eax
  80083c:	8b 00                	mov    (%eax),%eax
  80083e:	8d 50 08             	lea    0x8(%eax),%edx
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	89 10                	mov    %edx,(%eax)
  800846:	8b 45 08             	mov    0x8(%ebp),%eax
  800849:	8b 00                	mov    (%eax),%eax
  80084b:	83 e8 08             	sub    $0x8,%eax
  80084e:	8b 50 04             	mov    0x4(%eax),%edx
  800851:	8b 00                	mov    (%eax),%eax
  800853:	eb 38                	jmp    80088d <getint+0x5d>
	else if (lflag)
  800855:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800859:	74 1a                	je     800875 <getint+0x45>
		return va_arg(*ap, long);
  80085b:	8b 45 08             	mov    0x8(%ebp),%eax
  80085e:	8b 00                	mov    (%eax),%eax
  800860:	8d 50 04             	lea    0x4(%eax),%edx
  800863:	8b 45 08             	mov    0x8(%ebp),%eax
  800866:	89 10                	mov    %edx,(%eax)
  800868:	8b 45 08             	mov    0x8(%ebp),%eax
  80086b:	8b 00                	mov    (%eax),%eax
  80086d:	83 e8 04             	sub    $0x4,%eax
  800870:	8b 00                	mov    (%eax),%eax
  800872:	99                   	cltd   
  800873:	eb 18                	jmp    80088d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800875:	8b 45 08             	mov    0x8(%ebp),%eax
  800878:	8b 00                	mov    (%eax),%eax
  80087a:	8d 50 04             	lea    0x4(%eax),%edx
  80087d:	8b 45 08             	mov    0x8(%ebp),%eax
  800880:	89 10                	mov    %edx,(%eax)
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	8b 00                	mov    (%eax),%eax
  800887:	83 e8 04             	sub    $0x4,%eax
  80088a:	8b 00                	mov    (%eax),%eax
  80088c:	99                   	cltd   
}
  80088d:	5d                   	pop    %ebp
  80088e:	c3                   	ret    

0080088f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80088f:	55                   	push   %ebp
  800890:	89 e5                	mov    %esp,%ebp
  800892:	56                   	push   %esi
  800893:	53                   	push   %ebx
  800894:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800897:	eb 17                	jmp    8008b0 <vprintfmt+0x21>
			if (ch == '\0')
  800899:	85 db                	test   %ebx,%ebx
  80089b:	0f 84 c1 03 00 00    	je     800c62 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008a1:	83 ec 08             	sub    $0x8,%esp
  8008a4:	ff 75 0c             	pushl  0xc(%ebp)
  8008a7:	53                   	push   %ebx
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	ff d0                	call   *%eax
  8008ad:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b3:	8d 50 01             	lea    0x1(%eax),%edx
  8008b6:	89 55 10             	mov    %edx,0x10(%ebp)
  8008b9:	8a 00                	mov    (%eax),%al
  8008bb:	0f b6 d8             	movzbl %al,%ebx
  8008be:	83 fb 25             	cmp    $0x25,%ebx
  8008c1:	75 d6                	jne    800899 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008c3:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008c7:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008ce:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008d5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008dc:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e6:	8d 50 01             	lea    0x1(%eax),%edx
  8008e9:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ec:	8a 00                	mov    (%eax),%al
  8008ee:	0f b6 d8             	movzbl %al,%ebx
  8008f1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008f4:	83 f8 5b             	cmp    $0x5b,%eax
  8008f7:	0f 87 3d 03 00 00    	ja     800c3a <vprintfmt+0x3ab>
  8008fd:	8b 04 85 78 34 80 00 	mov    0x803478(,%eax,4),%eax
  800904:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800906:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80090a:	eb d7                	jmp    8008e3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80090c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800910:	eb d1                	jmp    8008e3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800912:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800919:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80091c:	89 d0                	mov    %edx,%eax
  80091e:	c1 e0 02             	shl    $0x2,%eax
  800921:	01 d0                	add    %edx,%eax
  800923:	01 c0                	add    %eax,%eax
  800925:	01 d8                	add    %ebx,%eax
  800927:	83 e8 30             	sub    $0x30,%eax
  80092a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80092d:	8b 45 10             	mov    0x10(%ebp),%eax
  800930:	8a 00                	mov    (%eax),%al
  800932:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800935:	83 fb 2f             	cmp    $0x2f,%ebx
  800938:	7e 3e                	jle    800978 <vprintfmt+0xe9>
  80093a:	83 fb 39             	cmp    $0x39,%ebx
  80093d:	7f 39                	jg     800978 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80093f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800942:	eb d5                	jmp    800919 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800944:	8b 45 14             	mov    0x14(%ebp),%eax
  800947:	83 c0 04             	add    $0x4,%eax
  80094a:	89 45 14             	mov    %eax,0x14(%ebp)
  80094d:	8b 45 14             	mov    0x14(%ebp),%eax
  800950:	83 e8 04             	sub    $0x4,%eax
  800953:	8b 00                	mov    (%eax),%eax
  800955:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800958:	eb 1f                	jmp    800979 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80095a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80095e:	79 83                	jns    8008e3 <vprintfmt+0x54>
				width = 0;
  800960:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800967:	e9 77 ff ff ff       	jmp    8008e3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80096c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800973:	e9 6b ff ff ff       	jmp    8008e3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800978:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800979:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80097d:	0f 89 60 ff ff ff    	jns    8008e3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800983:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800986:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800989:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800990:	e9 4e ff ff ff       	jmp    8008e3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800995:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800998:	e9 46 ff ff ff       	jmp    8008e3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80099d:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a0:	83 c0 04             	add    $0x4,%eax
  8009a3:	89 45 14             	mov    %eax,0x14(%ebp)
  8009a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a9:	83 e8 04             	sub    $0x4,%eax
  8009ac:	8b 00                	mov    (%eax),%eax
  8009ae:	83 ec 08             	sub    $0x8,%esp
  8009b1:	ff 75 0c             	pushl  0xc(%ebp)
  8009b4:	50                   	push   %eax
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	ff d0                	call   *%eax
  8009ba:	83 c4 10             	add    $0x10,%esp
			break;
  8009bd:	e9 9b 02 00 00       	jmp    800c5d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c5:	83 c0 04             	add    $0x4,%eax
  8009c8:	89 45 14             	mov    %eax,0x14(%ebp)
  8009cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ce:	83 e8 04             	sub    $0x4,%eax
  8009d1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009d3:	85 db                	test   %ebx,%ebx
  8009d5:	79 02                	jns    8009d9 <vprintfmt+0x14a>
				err = -err;
  8009d7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009d9:	83 fb 64             	cmp    $0x64,%ebx
  8009dc:	7f 0b                	jg     8009e9 <vprintfmt+0x15a>
  8009de:	8b 34 9d c0 32 80 00 	mov    0x8032c0(,%ebx,4),%esi
  8009e5:	85 f6                	test   %esi,%esi
  8009e7:	75 19                	jne    800a02 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009e9:	53                   	push   %ebx
  8009ea:	68 65 34 80 00       	push   $0x803465
  8009ef:	ff 75 0c             	pushl  0xc(%ebp)
  8009f2:	ff 75 08             	pushl  0x8(%ebp)
  8009f5:	e8 70 02 00 00       	call   800c6a <printfmt>
  8009fa:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009fd:	e9 5b 02 00 00       	jmp    800c5d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a02:	56                   	push   %esi
  800a03:	68 6e 34 80 00       	push   $0x80346e
  800a08:	ff 75 0c             	pushl  0xc(%ebp)
  800a0b:	ff 75 08             	pushl  0x8(%ebp)
  800a0e:	e8 57 02 00 00       	call   800c6a <printfmt>
  800a13:	83 c4 10             	add    $0x10,%esp
			break;
  800a16:	e9 42 02 00 00       	jmp    800c5d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a1b:	8b 45 14             	mov    0x14(%ebp),%eax
  800a1e:	83 c0 04             	add    $0x4,%eax
  800a21:	89 45 14             	mov    %eax,0x14(%ebp)
  800a24:	8b 45 14             	mov    0x14(%ebp),%eax
  800a27:	83 e8 04             	sub    $0x4,%eax
  800a2a:	8b 30                	mov    (%eax),%esi
  800a2c:	85 f6                	test   %esi,%esi
  800a2e:	75 05                	jne    800a35 <vprintfmt+0x1a6>
				p = "(null)";
  800a30:	be 71 34 80 00       	mov    $0x803471,%esi
			if (width > 0 && padc != '-')
  800a35:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a39:	7e 6d                	jle    800aa8 <vprintfmt+0x219>
  800a3b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a3f:	74 67                	je     800aa8 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a41:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a44:	83 ec 08             	sub    $0x8,%esp
  800a47:	50                   	push   %eax
  800a48:	56                   	push   %esi
  800a49:	e8 1e 03 00 00       	call   800d6c <strnlen>
  800a4e:	83 c4 10             	add    $0x10,%esp
  800a51:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a54:	eb 16                	jmp    800a6c <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a56:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a5a:	83 ec 08             	sub    $0x8,%esp
  800a5d:	ff 75 0c             	pushl  0xc(%ebp)
  800a60:	50                   	push   %eax
  800a61:	8b 45 08             	mov    0x8(%ebp),%eax
  800a64:	ff d0                	call   *%eax
  800a66:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a69:	ff 4d e4             	decl   -0x1c(%ebp)
  800a6c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a70:	7f e4                	jg     800a56 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a72:	eb 34                	jmp    800aa8 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a74:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a78:	74 1c                	je     800a96 <vprintfmt+0x207>
  800a7a:	83 fb 1f             	cmp    $0x1f,%ebx
  800a7d:	7e 05                	jle    800a84 <vprintfmt+0x1f5>
  800a7f:	83 fb 7e             	cmp    $0x7e,%ebx
  800a82:	7e 12                	jle    800a96 <vprintfmt+0x207>
					putch('?', putdat);
  800a84:	83 ec 08             	sub    $0x8,%esp
  800a87:	ff 75 0c             	pushl  0xc(%ebp)
  800a8a:	6a 3f                	push   $0x3f
  800a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8f:	ff d0                	call   *%eax
  800a91:	83 c4 10             	add    $0x10,%esp
  800a94:	eb 0f                	jmp    800aa5 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a96:	83 ec 08             	sub    $0x8,%esp
  800a99:	ff 75 0c             	pushl  0xc(%ebp)
  800a9c:	53                   	push   %ebx
  800a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa0:	ff d0                	call   *%eax
  800aa2:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aa5:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa8:	89 f0                	mov    %esi,%eax
  800aaa:	8d 70 01             	lea    0x1(%eax),%esi
  800aad:	8a 00                	mov    (%eax),%al
  800aaf:	0f be d8             	movsbl %al,%ebx
  800ab2:	85 db                	test   %ebx,%ebx
  800ab4:	74 24                	je     800ada <vprintfmt+0x24b>
  800ab6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800aba:	78 b8                	js     800a74 <vprintfmt+0x1e5>
  800abc:	ff 4d e0             	decl   -0x20(%ebp)
  800abf:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ac3:	79 af                	jns    800a74 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ac5:	eb 13                	jmp    800ada <vprintfmt+0x24b>
				putch(' ', putdat);
  800ac7:	83 ec 08             	sub    $0x8,%esp
  800aca:	ff 75 0c             	pushl  0xc(%ebp)
  800acd:	6a 20                	push   $0x20
  800acf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad2:	ff d0                	call   *%eax
  800ad4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ad7:	ff 4d e4             	decl   -0x1c(%ebp)
  800ada:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ade:	7f e7                	jg     800ac7 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ae0:	e9 78 01 00 00       	jmp    800c5d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ae5:	83 ec 08             	sub    $0x8,%esp
  800ae8:	ff 75 e8             	pushl  -0x18(%ebp)
  800aeb:	8d 45 14             	lea    0x14(%ebp),%eax
  800aee:	50                   	push   %eax
  800aef:	e8 3c fd ff ff       	call   800830 <getint>
  800af4:	83 c4 10             	add    $0x10,%esp
  800af7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800afa:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800afd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b00:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b03:	85 d2                	test   %edx,%edx
  800b05:	79 23                	jns    800b2a <vprintfmt+0x29b>
				putch('-', putdat);
  800b07:	83 ec 08             	sub    $0x8,%esp
  800b0a:	ff 75 0c             	pushl  0xc(%ebp)
  800b0d:	6a 2d                	push   $0x2d
  800b0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b12:	ff d0                	call   *%eax
  800b14:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b1a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b1d:	f7 d8                	neg    %eax
  800b1f:	83 d2 00             	adc    $0x0,%edx
  800b22:	f7 da                	neg    %edx
  800b24:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b27:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b2a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b31:	e9 bc 00 00 00       	jmp    800bf2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 e8             	pushl  -0x18(%ebp)
  800b3c:	8d 45 14             	lea    0x14(%ebp),%eax
  800b3f:	50                   	push   %eax
  800b40:	e8 84 fc ff ff       	call   8007c9 <getuint>
  800b45:	83 c4 10             	add    $0x10,%esp
  800b48:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b4b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b4e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b55:	e9 98 00 00 00       	jmp    800bf2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b5a:	83 ec 08             	sub    $0x8,%esp
  800b5d:	ff 75 0c             	pushl  0xc(%ebp)
  800b60:	6a 58                	push   $0x58
  800b62:	8b 45 08             	mov    0x8(%ebp),%eax
  800b65:	ff d0                	call   *%eax
  800b67:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b6a:	83 ec 08             	sub    $0x8,%esp
  800b6d:	ff 75 0c             	pushl  0xc(%ebp)
  800b70:	6a 58                	push   $0x58
  800b72:	8b 45 08             	mov    0x8(%ebp),%eax
  800b75:	ff d0                	call   *%eax
  800b77:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b7a:	83 ec 08             	sub    $0x8,%esp
  800b7d:	ff 75 0c             	pushl  0xc(%ebp)
  800b80:	6a 58                	push   $0x58
  800b82:	8b 45 08             	mov    0x8(%ebp),%eax
  800b85:	ff d0                	call   *%eax
  800b87:	83 c4 10             	add    $0x10,%esp
			break;
  800b8a:	e9 ce 00 00 00       	jmp    800c5d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b8f:	83 ec 08             	sub    $0x8,%esp
  800b92:	ff 75 0c             	pushl  0xc(%ebp)
  800b95:	6a 30                	push   $0x30
  800b97:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9a:	ff d0                	call   *%eax
  800b9c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b9f:	83 ec 08             	sub    $0x8,%esp
  800ba2:	ff 75 0c             	pushl  0xc(%ebp)
  800ba5:	6a 78                	push   $0x78
  800ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  800baa:	ff d0                	call   *%eax
  800bac:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800baf:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb2:	83 c0 04             	add    $0x4,%eax
  800bb5:	89 45 14             	mov    %eax,0x14(%ebp)
  800bb8:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbb:	83 e8 04             	sub    $0x4,%eax
  800bbe:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bca:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bd1:	eb 1f                	jmp    800bf2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bd3:	83 ec 08             	sub    $0x8,%esp
  800bd6:	ff 75 e8             	pushl  -0x18(%ebp)
  800bd9:	8d 45 14             	lea    0x14(%ebp),%eax
  800bdc:	50                   	push   %eax
  800bdd:	e8 e7 fb ff ff       	call   8007c9 <getuint>
  800be2:	83 c4 10             	add    $0x10,%esp
  800be5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800be8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800beb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bf2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bf6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bf9:	83 ec 04             	sub    $0x4,%esp
  800bfc:	52                   	push   %edx
  800bfd:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c00:	50                   	push   %eax
  800c01:	ff 75 f4             	pushl  -0xc(%ebp)
  800c04:	ff 75 f0             	pushl  -0x10(%ebp)
  800c07:	ff 75 0c             	pushl  0xc(%ebp)
  800c0a:	ff 75 08             	pushl  0x8(%ebp)
  800c0d:	e8 00 fb ff ff       	call   800712 <printnum>
  800c12:	83 c4 20             	add    $0x20,%esp
			break;
  800c15:	eb 46                	jmp    800c5d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c17:	83 ec 08             	sub    $0x8,%esp
  800c1a:	ff 75 0c             	pushl  0xc(%ebp)
  800c1d:	53                   	push   %ebx
  800c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c21:	ff d0                	call   *%eax
  800c23:	83 c4 10             	add    $0x10,%esp
			break;
  800c26:	eb 35                	jmp    800c5d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c28:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c2f:	eb 2c                	jmp    800c5d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c31:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800c38:	eb 23                	jmp    800c5d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c3a:	83 ec 08             	sub    $0x8,%esp
  800c3d:	ff 75 0c             	pushl  0xc(%ebp)
  800c40:	6a 25                	push   $0x25
  800c42:	8b 45 08             	mov    0x8(%ebp),%eax
  800c45:	ff d0                	call   *%eax
  800c47:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c4a:	ff 4d 10             	decl   0x10(%ebp)
  800c4d:	eb 03                	jmp    800c52 <vprintfmt+0x3c3>
  800c4f:	ff 4d 10             	decl   0x10(%ebp)
  800c52:	8b 45 10             	mov    0x10(%ebp),%eax
  800c55:	48                   	dec    %eax
  800c56:	8a 00                	mov    (%eax),%al
  800c58:	3c 25                	cmp    $0x25,%al
  800c5a:	75 f3                	jne    800c4f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c5c:	90                   	nop
		}
	}
  800c5d:	e9 35 fc ff ff       	jmp    800897 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c62:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c63:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c66:	5b                   	pop    %ebx
  800c67:	5e                   	pop    %esi
  800c68:	5d                   	pop    %ebp
  800c69:	c3                   	ret    

00800c6a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c6a:	55                   	push   %ebp
  800c6b:	89 e5                	mov    %esp,%ebp
  800c6d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c70:	8d 45 10             	lea    0x10(%ebp),%eax
  800c73:	83 c0 04             	add    $0x4,%eax
  800c76:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c79:	8b 45 10             	mov    0x10(%ebp),%eax
  800c7c:	ff 75 f4             	pushl  -0xc(%ebp)
  800c7f:	50                   	push   %eax
  800c80:	ff 75 0c             	pushl  0xc(%ebp)
  800c83:	ff 75 08             	pushl  0x8(%ebp)
  800c86:	e8 04 fc ff ff       	call   80088f <vprintfmt>
  800c8b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c8e:	90                   	nop
  800c8f:	c9                   	leave  
  800c90:	c3                   	ret    

00800c91 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c91:	55                   	push   %ebp
  800c92:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c97:	8b 40 08             	mov    0x8(%eax),%eax
  800c9a:	8d 50 01             	lea    0x1(%eax),%edx
  800c9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca0:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ca3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca6:	8b 10                	mov    (%eax),%edx
  800ca8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cab:	8b 40 04             	mov    0x4(%eax),%eax
  800cae:	39 c2                	cmp    %eax,%edx
  800cb0:	73 12                	jae    800cc4 <sprintputch+0x33>
		*b->buf++ = ch;
  800cb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb5:	8b 00                	mov    (%eax),%eax
  800cb7:	8d 48 01             	lea    0x1(%eax),%ecx
  800cba:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cbd:	89 0a                	mov    %ecx,(%edx)
  800cbf:	8b 55 08             	mov    0x8(%ebp),%edx
  800cc2:	88 10                	mov    %dl,(%eax)
}
  800cc4:	90                   	nop
  800cc5:	5d                   	pop    %ebp
  800cc6:	c3                   	ret    

00800cc7 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cc7:	55                   	push   %ebp
  800cc8:	89 e5                	mov    %esp,%ebp
  800cca:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd6:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdc:	01 d0                	add    %edx,%eax
  800cde:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ce8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cec:	74 06                	je     800cf4 <vsnprintf+0x2d>
  800cee:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cf2:	7f 07                	jg     800cfb <vsnprintf+0x34>
		return -E_INVAL;
  800cf4:	b8 03 00 00 00       	mov    $0x3,%eax
  800cf9:	eb 20                	jmp    800d1b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cfb:	ff 75 14             	pushl  0x14(%ebp)
  800cfe:	ff 75 10             	pushl  0x10(%ebp)
  800d01:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d04:	50                   	push   %eax
  800d05:	68 91 0c 80 00       	push   $0x800c91
  800d0a:	e8 80 fb ff ff       	call   80088f <vprintfmt>
  800d0f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d12:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d15:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d18:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d1b:	c9                   	leave  
  800d1c:	c3                   	ret    

00800d1d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d1d:	55                   	push   %ebp
  800d1e:	89 e5                	mov    %esp,%ebp
  800d20:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d23:	8d 45 10             	lea    0x10(%ebp),%eax
  800d26:	83 c0 04             	add    $0x4,%eax
  800d29:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d2c:	8b 45 10             	mov    0x10(%ebp),%eax
  800d2f:	ff 75 f4             	pushl  -0xc(%ebp)
  800d32:	50                   	push   %eax
  800d33:	ff 75 0c             	pushl  0xc(%ebp)
  800d36:	ff 75 08             	pushl  0x8(%ebp)
  800d39:	e8 89 ff ff ff       	call   800cc7 <vsnprintf>
  800d3e:	83 c4 10             	add    $0x10,%esp
  800d41:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d44:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d47:	c9                   	leave  
  800d48:	c3                   	ret    

00800d49 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d49:	55                   	push   %ebp
  800d4a:	89 e5                	mov    %esp,%ebp
  800d4c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d4f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d56:	eb 06                	jmp    800d5e <strlen+0x15>
		n++;
  800d58:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d5b:	ff 45 08             	incl   0x8(%ebp)
  800d5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d61:	8a 00                	mov    (%eax),%al
  800d63:	84 c0                	test   %al,%al
  800d65:	75 f1                	jne    800d58 <strlen+0xf>
		n++;
	return n;
  800d67:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d6a:	c9                   	leave  
  800d6b:	c3                   	ret    

00800d6c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d6c:	55                   	push   %ebp
  800d6d:	89 e5                	mov    %esp,%ebp
  800d6f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d72:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d79:	eb 09                	jmp    800d84 <strnlen+0x18>
		n++;
  800d7b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d7e:	ff 45 08             	incl   0x8(%ebp)
  800d81:	ff 4d 0c             	decl   0xc(%ebp)
  800d84:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d88:	74 09                	je     800d93 <strnlen+0x27>
  800d8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8d:	8a 00                	mov    (%eax),%al
  800d8f:	84 c0                	test   %al,%al
  800d91:	75 e8                	jne    800d7b <strnlen+0xf>
		n++;
	return n;
  800d93:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d96:	c9                   	leave  
  800d97:	c3                   	ret    

00800d98 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d98:	55                   	push   %ebp
  800d99:	89 e5                	mov    %esp,%ebp
  800d9b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800da1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800da4:	90                   	nop
  800da5:	8b 45 08             	mov    0x8(%ebp),%eax
  800da8:	8d 50 01             	lea    0x1(%eax),%edx
  800dab:	89 55 08             	mov    %edx,0x8(%ebp)
  800dae:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db1:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800db7:	8a 12                	mov    (%edx),%dl
  800db9:	88 10                	mov    %dl,(%eax)
  800dbb:	8a 00                	mov    (%eax),%al
  800dbd:	84 c0                	test   %al,%al
  800dbf:	75 e4                	jne    800da5 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dc1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dc4:	c9                   	leave  
  800dc5:	c3                   	ret    

00800dc6 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dc6:	55                   	push   %ebp
  800dc7:	89 e5                	mov    %esp,%ebp
  800dc9:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dd2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dd9:	eb 1f                	jmp    800dfa <strncpy+0x34>
		*dst++ = *src;
  800ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dde:	8d 50 01             	lea    0x1(%eax),%edx
  800de1:	89 55 08             	mov    %edx,0x8(%ebp)
  800de4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800de7:	8a 12                	mov    (%edx),%dl
  800de9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800deb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dee:	8a 00                	mov    (%eax),%al
  800df0:	84 c0                	test   %al,%al
  800df2:	74 03                	je     800df7 <strncpy+0x31>
			src++;
  800df4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800df7:	ff 45 fc             	incl   -0x4(%ebp)
  800dfa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dfd:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e00:	72 d9                	jb     800ddb <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e02:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e05:	c9                   	leave  
  800e06:	c3                   	ret    

00800e07 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e07:	55                   	push   %ebp
  800e08:	89 e5                	mov    %esp,%ebp
  800e0a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e10:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e13:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e17:	74 30                	je     800e49 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e19:	eb 16                	jmp    800e31 <strlcpy+0x2a>
			*dst++ = *src++;
  800e1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1e:	8d 50 01             	lea    0x1(%eax),%edx
  800e21:	89 55 08             	mov    %edx,0x8(%ebp)
  800e24:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e27:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e2a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e2d:	8a 12                	mov    (%edx),%dl
  800e2f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e31:	ff 4d 10             	decl   0x10(%ebp)
  800e34:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e38:	74 09                	je     800e43 <strlcpy+0x3c>
  800e3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3d:	8a 00                	mov    (%eax),%al
  800e3f:	84 c0                	test   %al,%al
  800e41:	75 d8                	jne    800e1b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e43:	8b 45 08             	mov    0x8(%ebp),%eax
  800e46:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e49:	8b 55 08             	mov    0x8(%ebp),%edx
  800e4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e4f:	29 c2                	sub    %eax,%edx
  800e51:	89 d0                	mov    %edx,%eax
}
  800e53:	c9                   	leave  
  800e54:	c3                   	ret    

00800e55 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e55:	55                   	push   %ebp
  800e56:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e58:	eb 06                	jmp    800e60 <strcmp+0xb>
		p++, q++;
  800e5a:	ff 45 08             	incl   0x8(%ebp)
  800e5d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e60:	8b 45 08             	mov    0x8(%ebp),%eax
  800e63:	8a 00                	mov    (%eax),%al
  800e65:	84 c0                	test   %al,%al
  800e67:	74 0e                	je     800e77 <strcmp+0x22>
  800e69:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6c:	8a 10                	mov    (%eax),%dl
  800e6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e71:	8a 00                	mov    (%eax),%al
  800e73:	38 c2                	cmp    %al,%dl
  800e75:	74 e3                	je     800e5a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	8a 00                	mov    (%eax),%al
  800e7c:	0f b6 d0             	movzbl %al,%edx
  800e7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e82:	8a 00                	mov    (%eax),%al
  800e84:	0f b6 c0             	movzbl %al,%eax
  800e87:	29 c2                	sub    %eax,%edx
  800e89:	89 d0                	mov    %edx,%eax
}
  800e8b:	5d                   	pop    %ebp
  800e8c:	c3                   	ret    

00800e8d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e8d:	55                   	push   %ebp
  800e8e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e90:	eb 09                	jmp    800e9b <strncmp+0xe>
		n--, p++, q++;
  800e92:	ff 4d 10             	decl   0x10(%ebp)
  800e95:	ff 45 08             	incl   0x8(%ebp)
  800e98:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e9b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e9f:	74 17                	je     800eb8 <strncmp+0x2b>
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	8a 00                	mov    (%eax),%al
  800ea6:	84 c0                	test   %al,%al
  800ea8:	74 0e                	je     800eb8 <strncmp+0x2b>
  800eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ead:	8a 10                	mov    (%eax),%dl
  800eaf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	38 c2                	cmp    %al,%dl
  800eb6:	74 da                	je     800e92 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800eb8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ebc:	75 07                	jne    800ec5 <strncmp+0x38>
		return 0;
  800ebe:	b8 00 00 00 00       	mov    $0x0,%eax
  800ec3:	eb 14                	jmp    800ed9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec8:	8a 00                	mov    (%eax),%al
  800eca:	0f b6 d0             	movzbl %al,%edx
  800ecd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed0:	8a 00                	mov    (%eax),%al
  800ed2:	0f b6 c0             	movzbl %al,%eax
  800ed5:	29 c2                	sub    %eax,%edx
  800ed7:	89 d0                	mov    %edx,%eax
}
  800ed9:	5d                   	pop    %ebp
  800eda:	c3                   	ret    

00800edb <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800edb:	55                   	push   %ebp
  800edc:	89 e5                	mov    %esp,%ebp
  800ede:	83 ec 04             	sub    $0x4,%esp
  800ee1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ee7:	eb 12                	jmp    800efb <strchr+0x20>
		if (*s == c)
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ef1:	75 05                	jne    800ef8 <strchr+0x1d>
			return (char *) s;
  800ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef6:	eb 11                	jmp    800f09 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ef8:	ff 45 08             	incl   0x8(%ebp)
  800efb:	8b 45 08             	mov    0x8(%ebp),%eax
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	84 c0                	test   %al,%al
  800f02:	75 e5                	jne    800ee9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f04:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f09:	c9                   	leave  
  800f0a:	c3                   	ret    

00800f0b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f0b:	55                   	push   %ebp
  800f0c:	89 e5                	mov    %esp,%ebp
  800f0e:	83 ec 04             	sub    $0x4,%esp
  800f11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f14:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f17:	eb 0d                	jmp    800f26 <strfind+0x1b>
		if (*s == c)
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	8a 00                	mov    (%eax),%al
  800f1e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f21:	74 0e                	je     800f31 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f23:	ff 45 08             	incl   0x8(%ebp)
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	8a 00                	mov    (%eax),%al
  800f2b:	84 c0                	test   %al,%al
  800f2d:	75 ea                	jne    800f19 <strfind+0xe>
  800f2f:	eb 01                	jmp    800f32 <strfind+0x27>
		if (*s == c)
			break;
  800f31:	90                   	nop
	return (char *) s;
  800f32:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f35:	c9                   	leave  
  800f36:	c3                   	ret    

00800f37 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f37:	55                   	push   %ebp
  800f38:	89 e5                	mov    %esp,%ebp
  800f3a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f40:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f43:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f47:	76 63                	jbe    800fac <memset+0x75>
		uint64 data_block = c;
  800f49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4c:	99                   	cltd   
  800f4d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f50:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f56:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f59:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f5d:	c1 e0 08             	shl    $0x8,%eax
  800f60:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f63:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f6c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f70:	c1 e0 10             	shl    $0x10,%eax
  800f73:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f76:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f7c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f7f:	89 c2                	mov    %eax,%edx
  800f81:	b8 00 00 00 00       	mov    $0x0,%eax
  800f86:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f89:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f8c:	eb 18                	jmp    800fa6 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f8e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f91:	8d 41 08             	lea    0x8(%ecx),%eax
  800f94:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f9d:	89 01                	mov    %eax,(%ecx)
  800f9f:	89 51 04             	mov    %edx,0x4(%ecx)
  800fa2:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fa6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800faa:	77 e2                	ja     800f8e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb0:	74 23                	je     800fd5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fb2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fb8:	eb 0e                	jmp    800fc8 <memset+0x91>
			*p8++ = (uint8)c;
  800fba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fbd:	8d 50 01             	lea    0x1(%eax),%edx
  800fc0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fc6:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fc8:	8b 45 10             	mov    0x10(%ebp),%eax
  800fcb:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fce:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd1:	85 c0                	test   %eax,%eax
  800fd3:	75 e5                	jne    800fba <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fd5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fd8:	c9                   	leave  
  800fd9:	c3                   	ret    

00800fda <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fda:	55                   	push   %ebp
  800fdb:	89 e5                	mov    %esp,%ebp
  800fdd:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fe0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fec:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff0:	76 24                	jbe    801016 <memcpy+0x3c>
		while(n >= 8){
  800ff2:	eb 1c                	jmp    801010 <memcpy+0x36>
			*d64 = *s64;
  800ff4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff7:	8b 50 04             	mov    0x4(%eax),%edx
  800ffa:	8b 00                	mov    (%eax),%eax
  800ffc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fff:	89 01                	mov    %eax,(%ecx)
  801001:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801004:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801008:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80100c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801010:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801014:	77 de                	ja     800ff4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801016:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101a:	74 31                	je     80104d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80101c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801022:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801025:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801028:	eb 16                	jmp    801040 <memcpy+0x66>
			*d8++ = *s8++;
  80102a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80102d:	8d 50 01             	lea    0x1(%eax),%edx
  801030:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801033:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801036:	8d 4a 01             	lea    0x1(%edx),%ecx
  801039:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80103c:	8a 12                	mov    (%edx),%dl
  80103e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801040:	8b 45 10             	mov    0x10(%ebp),%eax
  801043:	8d 50 ff             	lea    -0x1(%eax),%edx
  801046:	89 55 10             	mov    %edx,0x10(%ebp)
  801049:	85 c0                	test   %eax,%eax
  80104b:	75 dd                	jne    80102a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80104d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801050:	c9                   	leave  
  801051:	c3                   	ret    

00801052 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801052:	55                   	push   %ebp
  801053:	89 e5                	mov    %esp,%ebp
  801055:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801058:	8b 45 0c             	mov    0xc(%ebp),%eax
  80105b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80105e:	8b 45 08             	mov    0x8(%ebp),%eax
  801061:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801064:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801067:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80106a:	73 50                	jae    8010bc <memmove+0x6a>
  80106c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80106f:	8b 45 10             	mov    0x10(%ebp),%eax
  801072:	01 d0                	add    %edx,%eax
  801074:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801077:	76 43                	jbe    8010bc <memmove+0x6a>
		s += n;
  801079:	8b 45 10             	mov    0x10(%ebp),%eax
  80107c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80107f:	8b 45 10             	mov    0x10(%ebp),%eax
  801082:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801085:	eb 10                	jmp    801097 <memmove+0x45>
			*--d = *--s;
  801087:	ff 4d f8             	decl   -0x8(%ebp)
  80108a:	ff 4d fc             	decl   -0x4(%ebp)
  80108d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801090:	8a 10                	mov    (%eax),%dl
  801092:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801095:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801097:	8b 45 10             	mov    0x10(%ebp),%eax
  80109a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80109d:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a0:	85 c0                	test   %eax,%eax
  8010a2:	75 e3                	jne    801087 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010a4:	eb 23                	jmp    8010c9 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010a9:	8d 50 01             	lea    0x1(%eax),%edx
  8010ac:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010b5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010b8:	8a 12                	mov    (%edx),%dl
  8010ba:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8010bf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c2:	89 55 10             	mov    %edx,0x10(%ebp)
  8010c5:	85 c0                	test   %eax,%eax
  8010c7:	75 dd                	jne    8010a6 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010cc:	c9                   	leave  
  8010cd:	c3                   	ret    

008010ce <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010ce:	55                   	push   %ebp
  8010cf:	89 e5                	mov    %esp,%ebp
  8010d1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010dd:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010e0:	eb 2a                	jmp    80110c <memcmp+0x3e>
		if (*s1 != *s2)
  8010e2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e5:	8a 10                	mov    (%eax),%dl
  8010e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ea:	8a 00                	mov    (%eax),%al
  8010ec:	38 c2                	cmp    %al,%dl
  8010ee:	74 16                	je     801106 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f3:	8a 00                	mov    (%eax),%al
  8010f5:	0f b6 d0             	movzbl %al,%edx
  8010f8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010fb:	8a 00                	mov    (%eax),%al
  8010fd:	0f b6 c0             	movzbl %al,%eax
  801100:	29 c2                	sub    %eax,%edx
  801102:	89 d0                	mov    %edx,%eax
  801104:	eb 18                	jmp    80111e <memcmp+0x50>
		s1++, s2++;
  801106:	ff 45 fc             	incl   -0x4(%ebp)
  801109:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80110c:	8b 45 10             	mov    0x10(%ebp),%eax
  80110f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801112:	89 55 10             	mov    %edx,0x10(%ebp)
  801115:	85 c0                	test   %eax,%eax
  801117:	75 c9                	jne    8010e2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801119:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80111e:	c9                   	leave  
  80111f:	c3                   	ret    

00801120 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801120:	55                   	push   %ebp
  801121:	89 e5                	mov    %esp,%ebp
  801123:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801126:	8b 55 08             	mov    0x8(%ebp),%edx
  801129:	8b 45 10             	mov    0x10(%ebp),%eax
  80112c:	01 d0                	add    %edx,%eax
  80112e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801131:	eb 15                	jmp    801148 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801133:	8b 45 08             	mov    0x8(%ebp),%eax
  801136:	8a 00                	mov    (%eax),%al
  801138:	0f b6 d0             	movzbl %al,%edx
  80113b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113e:	0f b6 c0             	movzbl %al,%eax
  801141:	39 c2                	cmp    %eax,%edx
  801143:	74 0d                	je     801152 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801145:	ff 45 08             	incl   0x8(%ebp)
  801148:	8b 45 08             	mov    0x8(%ebp),%eax
  80114b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80114e:	72 e3                	jb     801133 <memfind+0x13>
  801150:	eb 01                	jmp    801153 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801152:	90                   	nop
	return (void *) s;
  801153:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801156:	c9                   	leave  
  801157:	c3                   	ret    

00801158 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801158:	55                   	push   %ebp
  801159:	89 e5                	mov    %esp,%ebp
  80115b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80115e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801165:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80116c:	eb 03                	jmp    801171 <strtol+0x19>
		s++;
  80116e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801171:	8b 45 08             	mov    0x8(%ebp),%eax
  801174:	8a 00                	mov    (%eax),%al
  801176:	3c 20                	cmp    $0x20,%al
  801178:	74 f4                	je     80116e <strtol+0x16>
  80117a:	8b 45 08             	mov    0x8(%ebp),%eax
  80117d:	8a 00                	mov    (%eax),%al
  80117f:	3c 09                	cmp    $0x9,%al
  801181:	74 eb                	je     80116e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	8a 00                	mov    (%eax),%al
  801188:	3c 2b                	cmp    $0x2b,%al
  80118a:	75 05                	jne    801191 <strtol+0x39>
		s++;
  80118c:	ff 45 08             	incl   0x8(%ebp)
  80118f:	eb 13                	jmp    8011a4 <strtol+0x4c>
	else if (*s == '-')
  801191:	8b 45 08             	mov    0x8(%ebp),%eax
  801194:	8a 00                	mov    (%eax),%al
  801196:	3c 2d                	cmp    $0x2d,%al
  801198:	75 0a                	jne    8011a4 <strtol+0x4c>
		s++, neg = 1;
  80119a:	ff 45 08             	incl   0x8(%ebp)
  80119d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011a4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a8:	74 06                	je     8011b0 <strtol+0x58>
  8011aa:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011ae:	75 20                	jne    8011d0 <strtol+0x78>
  8011b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	3c 30                	cmp    $0x30,%al
  8011b7:	75 17                	jne    8011d0 <strtol+0x78>
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	40                   	inc    %eax
  8011bd:	8a 00                	mov    (%eax),%al
  8011bf:	3c 78                	cmp    $0x78,%al
  8011c1:	75 0d                	jne    8011d0 <strtol+0x78>
		s += 2, base = 16;
  8011c3:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011c7:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011ce:	eb 28                	jmp    8011f8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011d0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d4:	75 15                	jne    8011eb <strtol+0x93>
  8011d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d9:	8a 00                	mov    (%eax),%al
  8011db:	3c 30                	cmp    $0x30,%al
  8011dd:	75 0c                	jne    8011eb <strtol+0x93>
		s++, base = 8;
  8011df:	ff 45 08             	incl   0x8(%ebp)
  8011e2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011e9:	eb 0d                	jmp    8011f8 <strtol+0xa0>
	else if (base == 0)
  8011eb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ef:	75 07                	jne    8011f8 <strtol+0xa0>
		base = 10;
  8011f1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fb:	8a 00                	mov    (%eax),%al
  8011fd:	3c 2f                	cmp    $0x2f,%al
  8011ff:	7e 19                	jle    80121a <strtol+0xc2>
  801201:	8b 45 08             	mov    0x8(%ebp),%eax
  801204:	8a 00                	mov    (%eax),%al
  801206:	3c 39                	cmp    $0x39,%al
  801208:	7f 10                	jg     80121a <strtol+0xc2>
			dig = *s - '0';
  80120a:	8b 45 08             	mov    0x8(%ebp),%eax
  80120d:	8a 00                	mov    (%eax),%al
  80120f:	0f be c0             	movsbl %al,%eax
  801212:	83 e8 30             	sub    $0x30,%eax
  801215:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801218:	eb 42                	jmp    80125c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	3c 60                	cmp    $0x60,%al
  801221:	7e 19                	jle    80123c <strtol+0xe4>
  801223:	8b 45 08             	mov    0x8(%ebp),%eax
  801226:	8a 00                	mov    (%eax),%al
  801228:	3c 7a                	cmp    $0x7a,%al
  80122a:	7f 10                	jg     80123c <strtol+0xe4>
			dig = *s - 'a' + 10;
  80122c:	8b 45 08             	mov    0x8(%ebp),%eax
  80122f:	8a 00                	mov    (%eax),%al
  801231:	0f be c0             	movsbl %al,%eax
  801234:	83 e8 57             	sub    $0x57,%eax
  801237:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80123a:	eb 20                	jmp    80125c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	3c 40                	cmp    $0x40,%al
  801243:	7e 39                	jle    80127e <strtol+0x126>
  801245:	8b 45 08             	mov    0x8(%ebp),%eax
  801248:	8a 00                	mov    (%eax),%al
  80124a:	3c 5a                	cmp    $0x5a,%al
  80124c:	7f 30                	jg     80127e <strtol+0x126>
			dig = *s - 'A' + 10;
  80124e:	8b 45 08             	mov    0x8(%ebp),%eax
  801251:	8a 00                	mov    (%eax),%al
  801253:	0f be c0             	movsbl %al,%eax
  801256:	83 e8 37             	sub    $0x37,%eax
  801259:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80125c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80125f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801262:	7d 19                	jge    80127d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801264:	ff 45 08             	incl   0x8(%ebp)
  801267:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80126e:	89 c2                	mov    %eax,%edx
  801270:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801273:	01 d0                	add    %edx,%eax
  801275:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801278:	e9 7b ff ff ff       	jmp    8011f8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80127d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80127e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801282:	74 08                	je     80128c <strtol+0x134>
		*endptr = (char *) s;
  801284:	8b 45 0c             	mov    0xc(%ebp),%eax
  801287:	8b 55 08             	mov    0x8(%ebp),%edx
  80128a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80128c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801290:	74 07                	je     801299 <strtol+0x141>
  801292:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801295:	f7 d8                	neg    %eax
  801297:	eb 03                	jmp    80129c <strtol+0x144>
  801299:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80129c:	c9                   	leave  
  80129d:	c3                   	ret    

0080129e <ltostr>:

void
ltostr(long value, char *str)
{
  80129e:	55                   	push   %ebp
  80129f:	89 e5                	mov    %esp,%ebp
  8012a1:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012a4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012ab:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012b2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012b6:	79 13                	jns    8012cb <ltostr+0x2d>
	{
		neg = 1;
  8012b8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012c5:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012c8:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ce:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012d3:	99                   	cltd   
  8012d4:	f7 f9                	idiv   %ecx
  8012d6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012dc:	8d 50 01             	lea    0x1(%eax),%edx
  8012df:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012e2:	89 c2                	mov    %eax,%edx
  8012e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e7:	01 d0                	add    %edx,%eax
  8012e9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012ec:	83 c2 30             	add    $0x30,%edx
  8012ef:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012f1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012f4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012f9:	f7 e9                	imul   %ecx
  8012fb:	c1 fa 02             	sar    $0x2,%edx
  8012fe:	89 c8                	mov    %ecx,%eax
  801300:	c1 f8 1f             	sar    $0x1f,%eax
  801303:	29 c2                	sub    %eax,%edx
  801305:	89 d0                	mov    %edx,%eax
  801307:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80130a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80130e:	75 bb                	jne    8012cb <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801310:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801317:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80131a:	48                   	dec    %eax
  80131b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80131e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801322:	74 3d                	je     801361 <ltostr+0xc3>
		start = 1 ;
  801324:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80132b:	eb 34                	jmp    801361 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80132d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801330:	8b 45 0c             	mov    0xc(%ebp),%eax
  801333:	01 d0                	add    %edx,%eax
  801335:	8a 00                	mov    (%eax),%al
  801337:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80133a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80133d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801340:	01 c2                	add    %eax,%edx
  801342:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801345:	8b 45 0c             	mov    0xc(%ebp),%eax
  801348:	01 c8                	add    %ecx,%eax
  80134a:	8a 00                	mov    (%eax),%al
  80134c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80134e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801351:	8b 45 0c             	mov    0xc(%ebp),%eax
  801354:	01 c2                	add    %eax,%edx
  801356:	8a 45 eb             	mov    -0x15(%ebp),%al
  801359:	88 02                	mov    %al,(%edx)
		start++ ;
  80135b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80135e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801361:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801364:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801367:	7c c4                	jl     80132d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801369:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80136c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136f:	01 d0                	add    %edx,%eax
  801371:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801374:	90                   	nop
  801375:	c9                   	leave  
  801376:	c3                   	ret    

00801377 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801377:	55                   	push   %ebp
  801378:	89 e5                	mov    %esp,%ebp
  80137a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80137d:	ff 75 08             	pushl  0x8(%ebp)
  801380:	e8 c4 f9 ff ff       	call   800d49 <strlen>
  801385:	83 c4 04             	add    $0x4,%esp
  801388:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80138b:	ff 75 0c             	pushl  0xc(%ebp)
  80138e:	e8 b6 f9 ff ff       	call   800d49 <strlen>
  801393:	83 c4 04             	add    $0x4,%esp
  801396:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801399:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013a0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013a7:	eb 17                	jmp    8013c0 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013a9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8013af:	01 c2                	add    %eax,%edx
  8013b1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	01 c8                	add    %ecx,%eax
  8013b9:	8a 00                	mov    (%eax),%al
  8013bb:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013bd:	ff 45 fc             	incl   -0x4(%ebp)
  8013c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013c3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013c6:	7c e1                	jl     8013a9 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013c8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013cf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013d6:	eb 1f                	jmp    8013f7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013db:	8d 50 01             	lea    0x1(%eax),%edx
  8013de:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013e1:	89 c2                	mov    %eax,%edx
  8013e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e6:	01 c2                	add    %eax,%edx
  8013e8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ee:	01 c8                	add    %ecx,%eax
  8013f0:	8a 00                	mov    (%eax),%al
  8013f2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013f4:	ff 45 f8             	incl   -0x8(%ebp)
  8013f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013fa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013fd:	7c d9                	jl     8013d8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013ff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801402:	8b 45 10             	mov    0x10(%ebp),%eax
  801405:	01 d0                	add    %edx,%eax
  801407:	c6 00 00             	movb   $0x0,(%eax)
}
  80140a:	90                   	nop
  80140b:	c9                   	leave  
  80140c:	c3                   	ret    

0080140d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80140d:	55                   	push   %ebp
  80140e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801410:	8b 45 14             	mov    0x14(%ebp),%eax
  801413:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801419:	8b 45 14             	mov    0x14(%ebp),%eax
  80141c:	8b 00                	mov    (%eax),%eax
  80141e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801425:	8b 45 10             	mov    0x10(%ebp),%eax
  801428:	01 d0                	add    %edx,%eax
  80142a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801430:	eb 0c                	jmp    80143e <strsplit+0x31>
			*string++ = 0;
  801432:	8b 45 08             	mov    0x8(%ebp),%eax
  801435:	8d 50 01             	lea    0x1(%eax),%edx
  801438:	89 55 08             	mov    %edx,0x8(%ebp)
  80143b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80143e:	8b 45 08             	mov    0x8(%ebp),%eax
  801441:	8a 00                	mov    (%eax),%al
  801443:	84 c0                	test   %al,%al
  801445:	74 18                	je     80145f <strsplit+0x52>
  801447:	8b 45 08             	mov    0x8(%ebp),%eax
  80144a:	8a 00                	mov    (%eax),%al
  80144c:	0f be c0             	movsbl %al,%eax
  80144f:	50                   	push   %eax
  801450:	ff 75 0c             	pushl  0xc(%ebp)
  801453:	e8 83 fa ff ff       	call   800edb <strchr>
  801458:	83 c4 08             	add    $0x8,%esp
  80145b:	85 c0                	test   %eax,%eax
  80145d:	75 d3                	jne    801432 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80145f:	8b 45 08             	mov    0x8(%ebp),%eax
  801462:	8a 00                	mov    (%eax),%al
  801464:	84 c0                	test   %al,%al
  801466:	74 5a                	je     8014c2 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801468:	8b 45 14             	mov    0x14(%ebp),%eax
  80146b:	8b 00                	mov    (%eax),%eax
  80146d:	83 f8 0f             	cmp    $0xf,%eax
  801470:	75 07                	jne    801479 <strsplit+0x6c>
		{
			return 0;
  801472:	b8 00 00 00 00       	mov    $0x0,%eax
  801477:	eb 66                	jmp    8014df <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801479:	8b 45 14             	mov    0x14(%ebp),%eax
  80147c:	8b 00                	mov    (%eax),%eax
  80147e:	8d 48 01             	lea    0x1(%eax),%ecx
  801481:	8b 55 14             	mov    0x14(%ebp),%edx
  801484:	89 0a                	mov    %ecx,(%edx)
  801486:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80148d:	8b 45 10             	mov    0x10(%ebp),%eax
  801490:	01 c2                	add    %eax,%edx
  801492:	8b 45 08             	mov    0x8(%ebp),%eax
  801495:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801497:	eb 03                	jmp    80149c <strsplit+0x8f>
			string++;
  801499:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80149c:	8b 45 08             	mov    0x8(%ebp),%eax
  80149f:	8a 00                	mov    (%eax),%al
  8014a1:	84 c0                	test   %al,%al
  8014a3:	74 8b                	je     801430 <strsplit+0x23>
  8014a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a8:	8a 00                	mov    (%eax),%al
  8014aa:	0f be c0             	movsbl %al,%eax
  8014ad:	50                   	push   %eax
  8014ae:	ff 75 0c             	pushl  0xc(%ebp)
  8014b1:	e8 25 fa ff ff       	call   800edb <strchr>
  8014b6:	83 c4 08             	add    $0x8,%esp
  8014b9:	85 c0                	test   %eax,%eax
  8014bb:	74 dc                	je     801499 <strsplit+0x8c>
			string++;
	}
  8014bd:	e9 6e ff ff ff       	jmp    801430 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014c2:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c6:	8b 00                	mov    (%eax),%eax
  8014c8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d2:	01 d0                	add    %edx,%eax
  8014d4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014da:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014df:	c9                   	leave  
  8014e0:	c3                   	ret    

008014e1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014e1:	55                   	push   %ebp
  8014e2:	89 e5                	mov    %esp,%ebp
  8014e4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ea:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014f4:	eb 4a                	jmp    801540 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014f6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fc:	01 c2                	add    %eax,%edx
  8014fe:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801501:	8b 45 0c             	mov    0xc(%ebp),%eax
  801504:	01 c8                	add    %ecx,%eax
  801506:	8a 00                	mov    (%eax),%al
  801508:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80150a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	01 d0                	add    %edx,%eax
  801512:	8a 00                	mov    (%eax),%al
  801514:	3c 40                	cmp    $0x40,%al
  801516:	7e 25                	jle    80153d <str2lower+0x5c>
  801518:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80151b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151e:	01 d0                	add    %edx,%eax
  801520:	8a 00                	mov    (%eax),%al
  801522:	3c 5a                	cmp    $0x5a,%al
  801524:	7f 17                	jg     80153d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801526:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	01 d0                	add    %edx,%eax
  80152e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801531:	8b 55 08             	mov    0x8(%ebp),%edx
  801534:	01 ca                	add    %ecx,%edx
  801536:	8a 12                	mov    (%edx),%dl
  801538:	83 c2 20             	add    $0x20,%edx
  80153b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80153d:	ff 45 fc             	incl   -0x4(%ebp)
  801540:	ff 75 0c             	pushl  0xc(%ebp)
  801543:	e8 01 f8 ff ff       	call   800d49 <strlen>
  801548:	83 c4 04             	add    $0x4,%esp
  80154b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80154e:	7f a6                	jg     8014f6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801550:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801553:	c9                   	leave  
  801554:	c3                   	ret    

00801555 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801555:	55                   	push   %ebp
  801556:	89 e5                	mov    %esp,%ebp
  801558:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80155b:	a1 08 40 80 00       	mov    0x804008,%eax
  801560:	85 c0                	test   %eax,%eax
  801562:	74 2d                	je     801591 <uheap_init+0x3c>
	{
		buddy_init();
  801564:	e8 e8 0c 00 00       	call   802251 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801569:	e8 92 0b 00 00       	call   802100 <sys_get_uheap_strategy>
  80156e:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801573:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  80157a:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80157d:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801584:	00 00 80 
		__firstTimeFlag = 0;
  801587:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  80158e:	00 00 00 
	}
}
  801591:	90                   	nop
  801592:	c9                   	leave  
  801593:	c3                   	ret    

00801594 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801594:	55                   	push   %ebp
  801595:	89 e5                	mov    %esp,%ebp
  801597:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  80159a:	83 ec 0c             	sub    $0xc,%esp
  80159d:	68 00 10 00 00       	push   $0x1000
  8015a2:	e8 52 01 00 00       	call   8016f9 <malloc>
  8015a7:	83 c4 10             	add    $0x10,%esp
  8015aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  8015ad:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015b1:	75 0a                	jne    8015bd <create_buddy_space+0x29>
			return NULL;
  8015b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b8:	e9 9f 00 00 00       	jmp    80165c <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  8015bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015c0:	a1 20 41 80 00       	mov    0x804120,%eax
  8015c5:	29 c2                	sub    %eax,%edx
  8015c7:	89 d0                	mov    %edx,%eax
  8015c9:	c1 e8 0c             	shr    $0xc,%eax
  8015cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  8015cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015d2:	01 c0                	add    %eax,%eax
  8015d4:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  8015db:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8015df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015e2:	05 00 08 00 00       	add    $0x800,%eax
  8015e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  8015ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015ed:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  8015f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8015f3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  8015f7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8015fb:	75 14                	jne    801611 <create_buddy_space+0x7d>
  8015fd:	83 ec 04             	sub    $0x4,%esp
  801600:	68 e8 35 80 00       	push   $0x8035e8
  801605:	6a 2f                	push   $0x2f
  801607:	68 0b 36 80 00       	push   $0x80360b
  80160c:	e8 9a 14 00 00       	call   802aab <_panic>
  801611:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801617:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80161a:	89 50 02             	mov    %edx,0x2(%eax)
  80161d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801620:	8b 40 02             	mov    0x2(%eax),%eax
  801623:	85 c0                	test   %eax,%eax
  801625:	74 0d                	je     801634 <create_buddy_space+0xa0>
  801627:	a1 10 41 80 00       	mov    0x804110,%eax
  80162c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80162f:	89 50 06             	mov    %edx,0x6(%eax)
  801632:	eb 08                	jmp    80163c <create_buddy_space+0xa8>
  801634:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801637:	a3 14 41 80 00       	mov    %eax,0x804114
  80163c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80163f:	a3 10 41 80 00       	mov    %eax,0x804110
  801644:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801647:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80164e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801653:	40                   	inc    %eax
  801654:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801659:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
  801661:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801664:	8b 45 08             	mov    0x8(%ebp),%eax
  801667:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  80166a:	a1 20 41 80 00       	mov    0x804120,%eax
  80166f:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801672:	72 16                	jb     80168a <delete_buddy_space+0x2c>
  801674:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801679:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80167c:	73 0c                	jae    80168a <delete_buddy_space+0x2c>
  80167e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801681:	25 ff 0f 00 00       	and    $0xfff,%eax
  801686:	85 c0                	test   %eax,%eax
  801688:	74 14                	je     80169e <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  80168a:	ff 75 f4             	pushl  -0xc(%ebp)
  80168d:	68 18 36 80 00       	push   $0x803618
  801692:	6a 3e                	push   $0x3e
  801694:	68 0b 36 80 00       	push   $0x80360b
  801699:	e8 0d 14 00 00       	call   802aab <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  80169e:	a1 20 41 80 00       	mov    0x804120,%eax
  8016a3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016a6:	29 c2                	sub    %eax,%edx
  8016a8:	89 d0                	mov    %edx,%eax
  8016aa:	c1 e8 0c             	shr    $0xc,%eax
  8016ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  8016b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016b3:	01 c0                	add    %eax,%eax
  8016b5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8016bc:	c1 e8 1c             	shr    $0x1c,%eax
  8016bf:	83 f8 02             	cmp    $0x2,%eax
  8016c2:	74 14                	je     8016d8 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  8016c4:	ff 75 f4             	pushl  -0xc(%ebp)
  8016c7:	68 44 36 80 00       	push   $0x803644
  8016cc:	6a 41                	push   $0x41
  8016ce:	68 0b 36 80 00       	push   $0x80360b
  8016d3:	e8 d3 13 00 00       	call   802aab <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  8016d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016db:	01 c0                	add    %eax,%eax
  8016dd:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  8016e4:	01 00 00 10 
		free(va);
  8016e8:	83 ec 0c             	sub    $0xc,%esp
  8016eb:	ff 75 08             	pushl  0x8(%ebp)
  8016ee:	e8 8e 02 00 00       	call   801981 <free>
  8016f3:	83 c4 10             	add    $0x10,%esp
}
  8016f6:	90                   	nop
  8016f7:	c9                   	leave  
  8016f8:	c3                   	ret    

008016f9 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8016f9:	55                   	push   %ebp
  8016fa:	89 e5                	mov    %esp,%ebp
  8016fc:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016ff:	e8 51 fe ff ff       	call   801555 <uheap_init>
	if (size == 0) return NULL ;
  801704:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801708:	75 0a                	jne    801714 <malloc+0x1b>
  80170a:	b8 00 00 00 00       	mov    $0x0,%eax
  80170f:	e9 6b 02 00 00       	jmp    80197f <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801714:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80171b:	77 13                	ja     801730 <malloc+0x37>
			return alloc_block(size);
  80171d:	83 ec 0c             	sub    $0xc,%esp
  801720:	ff 75 08             	pushl  0x8(%ebp)
  801723:	e8 e4 0b 00 00       	call   80230c <alloc_block>
  801728:	83 c4 10             	add    $0x10,%esp
  80172b:	e9 4f 02 00 00       	jmp    80197f <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801730:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801737:	76 0a                	jbe    801743 <malloc+0x4a>
			return NULL;
  801739:	b8 00 00 00 00       	mov    $0x0,%eax
  80173e:	e9 3c 02 00 00       	jmp    80197f <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801743:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80174a:	8b 55 08             	mov    0x8(%ebp),%edx
  80174d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801750:	01 d0                	add    %edx,%eax
  801752:	48                   	dec    %eax
  801753:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801756:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801759:	ba 00 00 00 00       	mov    $0x0,%edx
  80175e:	f7 75 d4             	divl   -0x2c(%ebp)
  801761:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801764:	29 d0                	sub    %edx,%eax
  801766:	c1 e8 0c             	shr    $0xc,%eax
  801769:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  80176c:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801773:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801776:	01 c0                	add    %eax,%eax
  801778:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  80177b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80177e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801785:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801788:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  80178f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801796:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80179d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8017a4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8017ab:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  8017b2:	eb 64                	jmp    801818 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8017b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b7:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8017bc:	01 c0                	add    %eax,%eax
  8017be:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017c5:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8017ca:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  8017cd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8017d0:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8017d3:	75 0e                	jne    8017e3 <malloc+0xea>
			{
				exLink = cur;
  8017d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  8017db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017de:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  8017e1:	eb 3b                	jmp    80181e <malloc+0x125>
			}
			if (len > wLen)
  8017e3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8017e6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8017e9:	76 12                	jbe    8017fd <malloc+0x104>
			{
				wLen = len;
  8017eb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8017ee:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  8017f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017f4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  8017f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017fa:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  8017fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801800:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801803:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801806:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80180b:	01 c0                	add    %eax,%eax
  80180d:	40                   	inc    %eax
  80180e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801815:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  801818:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80181c:	75 96                	jne    8017b4 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  80181e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801822:	74 4f                	je     801873 <malloc+0x17a>
		{
			idx = exLink - 1;
  801824:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801827:	48                   	dec    %eax
  801828:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  80182b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80182f:	75 1c                	jne    80184d <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801831:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801834:	01 c0                	add    %eax,%eax
  801836:	40                   	inc    %eax
  801837:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  80183e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801841:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801848:	e9 e2 00 00 00       	jmp    80192f <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  80184d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801850:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801855:	01 c0                	add    %eax,%eax
  801857:	8d 50 01             	lea    0x1(%eax),%edx
  80185a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80185d:	01 c0                	add    %eax,%eax
  80185f:	40                   	inc    %eax
  801860:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801867:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  80186e:	e9 bc 00 00 00       	jmp    80192f <malloc+0x236>
		}
		else if (wLen > need)
  801873:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801876:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801879:	76 77                	jbe    8018f2 <malloc+0x1f9>
		{
			idx = wLink - 1;
  80187b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80187e:	48                   	dec    %eax
  80187f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801882:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801885:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801888:	01 d0                	add    %edx,%eax
  80188a:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  80188d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801890:	01 c0                	add    %eax,%eax
  801892:	89 c2                	mov    %eax,%edx
  801894:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801897:	2b 45 cc             	sub    -0x34(%ebp),%eax
  80189a:	0d 00 00 00 30       	or     $0x30000000,%eax
  80189f:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8018a6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8018a9:	01 c0                	add    %eax,%eax
  8018ab:	8d 50 01             	lea    0x1(%eax),%edx
  8018ae:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018b1:	01 c0                	add    %eax,%eax
  8018b3:	40                   	inc    %eax
  8018b4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018bb:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  8018c2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8018c6:	75 12                	jne    8018da <malloc+0x1e1>
				__uhm[head] = r + 1;
  8018c8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8018cb:	8d 50 01             	lea    0x1(%eax),%edx
  8018ce:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8018d1:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8018d8:	eb 55                	jmp    80192f <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  8018da:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018dd:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8018e2:	01 c0                	add    %eax,%eax
  8018e4:	40                   	inc    %eax
  8018e5:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8018e8:	42                   	inc    %edx
  8018e9:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8018f0:	eb 3d                	jmp    80192f <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8018f2:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8018f8:	a1 20 41 80 00       	mov    0x804120,%eax
  8018fd:	29 c2                	sub    %eax,%edx
  8018ff:	89 d0                	mov    %edx,%eax
  801901:	c1 e8 0c             	shr    $0xc,%eax
  801904:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801907:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80190a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80190d:	01 d0                	add    %edx,%eax
  80190f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801912:	76 07                	jbe    80191b <malloc+0x222>
				return NULL;
  801914:	b8 00 00 00 00       	mov    $0x0,%eax
  801919:	eb 64                	jmp    80197f <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  80191b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80191e:	c1 e0 0c             	shl    $0xc,%eax
  801921:	89 c2                	mov    %eax,%edx
  801923:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801928:	01 d0                	add    %edx,%eax
  80192a:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  80192f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801932:	01 c0                	add    %eax,%eax
  801934:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801937:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  80193d:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801944:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801947:	01 c0                	add    %eax,%eax
  801949:	40                   	inc    %eax
  80194a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801951:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801955:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801958:	c1 e0 0c             	shl    $0xc,%eax
  80195b:	89 c2                	mov    %eax,%edx
  80195d:	a1 20 41 80 00       	mov    0x804120,%eax
  801962:	01 d0                	add    %edx,%eax
  801964:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  801967:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80196a:	c1 e0 0c             	shl    $0xc,%eax
  80196d:	83 ec 08             	sub    $0x8,%esp
  801970:	50                   	push   %eax
  801971:	ff 75 b8             	pushl  -0x48(%ebp)
  801974:	e8 bc 08 00 00       	call   802235 <sys_allocate_user_mem>
  801979:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  80197c:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80197f:	c9                   	leave  
  801980:	c3                   	ret    

00801981 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801981:	55                   	push   %ebp
  801982:	89 e5                	mov    %esp,%ebp
  801984:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801987:	8b 45 08             	mov    0x8(%ebp),%eax
  80198a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  80198d:	a1 20 41 80 00       	mov    0x804120,%eax
  801992:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801995:	72 0a                	jb     8019a1 <free+0x20>
  801997:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80199c:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  80199f:	72 17                	jb     8019b8 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8019a1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019a4:	68 78 36 80 00       	push   $0x803678
  8019a9:	68 a8 00 00 00       	push   $0xa8
  8019ae:	68 0b 36 80 00       	push   $0x80360b
  8019b3:	e8 f3 10 00 00       	call   802aab <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8019b8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019bb:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8019be:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019c1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019c6:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8019c9:	a1 20 41 80 00       	mov    0x804120,%eax
  8019ce:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8019d1:	29 c2                	sub    %eax,%edx
  8019d3:	89 d0                	mov    %edx,%eax
  8019d5:	c1 e8 0c             	shr    $0xc,%eax
  8019d8:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  8019db:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8019de:	01 c0                	add    %eax,%eax
  8019e0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019e7:	c1 e8 1c             	shr    $0x1c,%eax
  8019ea:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  8019ed:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  8019f1:	75 1b                	jne    801a0e <free+0x8d>
  8019f3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019f6:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8019f9:	74 13                	je     801a0e <free+0x8d>
		{
			free_block(virtual_address);
  8019fb:	83 ec 0c             	sub    $0xc,%esp
  8019fe:	ff 75 08             	pushl  0x8(%ebp)
  801a01:	e8 d5 0b 00 00       	call   8025db <free_block>
  801a06:	83 c4 10             	add    $0x10,%esp
			return;
  801a09:	e9 58 02 00 00       	jmp    801c66 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801a0e:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801a12:	75 08                	jne    801a1c <free+0x9b>
  801a14:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a17:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a1a:	74 17                	je     801a33 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801a1c:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a1f:	68 78 36 80 00       	push   $0x803678
  801a24:	68 b4 00 00 00       	push   $0xb4
  801a29:	68 0b 36 80 00       	push   $0x80360b
  801a2e:	e8 78 10 00 00       	call   802aab <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801a33:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a36:	01 c0                	add    %eax,%eax
  801a38:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a3f:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801a44:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  801a47:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801a4a:	c1 e0 0c             	shl    $0xc,%eax
  801a4d:	83 ec 08             	sub    $0x8,%esp
  801a50:	50                   	push   %eax
  801a51:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a54:	e8 c0 07 00 00       	call   802219 <sys_free_user_mem>
  801a59:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801a5c:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801a63:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801a66:	01 c0                	add    %eax,%eax
  801a68:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801a6b:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a71:	a1 20 41 80 00       	mov    0x804120,%eax
  801a76:	29 c2                	sub    %eax,%edx
  801a78:	89 d0                	mov    %edx,%eax
  801a7a:	c1 e8 0c             	shr    $0xc,%eax
  801a7d:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801a80:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a87:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a8e:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801a91:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a98:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801a9b:	eb 21                	jmp    801abe <free+0x13d>
		{
			pp = prv;
  801a9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801aa0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801aa3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801aa6:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801aa9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801aac:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ab1:	01 c0                	add    %eax,%eax
  801ab3:	40                   	inc    %eax
  801ab4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801abb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801abe:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ac2:	74 09                	je     801acd <free+0x14c>
  801ac4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ac7:	48                   	dec    %eax
  801ac8:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801acb:	72 d0                	jb     801a9d <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801acd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ad0:	01 c0                	add    %eax,%eax
  801ad2:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801ad9:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801add:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ae0:	01 c0                	add    %eax,%eax
  801ae2:	40                   	inc    %eax
  801ae3:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801aea:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801aee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801af1:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801af4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801af7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801afa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801afd:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801b00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b03:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801b06:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b0a:	74 6b                	je     801b77 <free+0x1f6>
  801b0c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b0f:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801b12:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801b15:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b18:	01 d0                	add    %edx,%eax
  801b1a:	39 c1                	cmp    %eax,%ecx
  801b1c:	75 59                	jne    801b77 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801b1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b21:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b26:	01 c0                	add    %eax,%eax
  801b28:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b2f:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b34:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801b37:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b3a:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b3f:	01 c0                	add    %eax,%eax
  801b41:	40                   	inc    %eax
  801b42:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b49:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801b4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b4f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b54:	01 c0                	add    %eax,%eax
  801b56:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b5d:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801b61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b64:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b69:	01 c0                	add    %eax,%eax
  801b6b:	40                   	inc    %eax
  801b6c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b73:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801b77:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b7b:	74 44                	je     801bc1 <free+0x240>
  801b7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b80:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b85:	01 c0                	add    %eax,%eax
  801b87:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b8e:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b93:	89 c2                	mov    %eax,%edx
  801b95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b98:	01 d0                	add    %edx,%eax
  801b9a:	48                   	dec    %eax
  801b9b:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b9e:	75 21                	jne    801bc1 <free+0x240>
		{
			start = prv - 1;
  801ba0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ba3:	48                   	dec    %eax
  801ba4:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801ba7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801baa:	01 c0                	add    %eax,%eax
  801bac:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bb3:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801bb8:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801bbb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bbe:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801bc1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bc4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801bc7:	01 d0                	add    %edx,%eax
  801bc9:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801bcc:	75 3e                	jne    801c0c <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801bce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bd1:	01 c0                	add    %eax,%eax
  801bd3:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bda:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801bde:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801be1:	01 c0                	add    %eax,%eax
  801be3:	40                   	inc    %eax
  801be4:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801beb:	00 00 00 00 
			link = 0;
  801bef:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801bf6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bf9:	c1 e0 0c             	shl    $0xc,%eax
  801bfc:	89 c2                	mov    %eax,%edx
  801bfe:	a1 20 41 80 00       	mov    0x804120,%eax
  801c03:	01 d0                	add    %edx,%eax
  801c05:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801c0a:	eb 2e                	jmp    801c3a <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801c0c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c0f:	01 c0                	add    %eax,%eax
  801c11:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c14:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801c1a:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801c21:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c24:	01 c0                	add    %eax,%eax
  801c26:	8d 50 01             	lea    0x1(%eax),%edx
  801c29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c2c:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801c33:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c36:	40                   	inc    %eax
  801c37:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801c3a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801c3e:	75 0f                	jne    801c4f <free+0x2ce>
			__uhm[head] = link;
  801c40:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801c43:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c46:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801c4d:	eb 17                	jmp    801c66 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801c4f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c52:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c57:	01 c0                	add    %eax,%eax
  801c59:	8d 50 01             	lea    0x1(%eax),%edx
  801c5c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c5f:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801c66:	c9                   	leave  
  801c67:	c3                   	ret    

00801c68 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c68:	55                   	push   %ebp
  801c69:	89 e5                	mov    %esp,%ebp
  801c6b:	83 ec 18             	sub    $0x18,%esp
  801c6e:	8b 45 10             	mov    0x10(%ebp),%eax
  801c71:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c74:	e8 dc f8 ff ff       	call   801555 <uheap_init>
	if (size == 0) return NULL ;
  801c79:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c7d:	75 07                	jne    801c86 <smalloc+0x1e>
  801c7f:	b8 00 00 00 00       	mov    $0x0,%eax
  801c84:	eb 17                	jmp    801c9d <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801c86:	83 ec 04             	sub    $0x4,%esp
  801c89:	68 9c 36 80 00       	push   $0x80369c
  801c8e:	68 fa 00 00 00       	push   $0xfa
  801c93:	68 0b 36 80 00       	push   $0x80360b
  801c98:	e8 0e 0e 00 00       	call   802aab <_panic>
}
  801c9d:	c9                   	leave  
  801c9e:	c3                   	ret    

00801c9f <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c9f:	55                   	push   %ebp
  801ca0:	89 e5                	mov    %esp,%ebp
  801ca2:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ca5:	e8 ab f8 ff ff       	call   801555 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801caa:	83 ec 04             	sub    $0x4,%esp
  801cad:	68 c4 36 80 00       	push   $0x8036c4
  801cb2:	68 0a 01 00 00       	push   $0x10a
  801cb7:	68 0b 36 80 00       	push   $0x80360b
  801cbc:	e8 ea 0d 00 00       	call   802aab <_panic>

00801cc1 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801cc1:	55                   	push   %ebp
  801cc2:	89 e5                	mov    %esp,%ebp
  801cc4:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801cc7:	83 ec 04             	sub    $0x4,%esp
  801cca:	68 e8 36 80 00       	push   $0x8036e8
  801ccf:	68 19 01 00 00       	push   $0x119
  801cd4:	68 0b 36 80 00       	push   $0x80360b
  801cd9:	e8 cd 0d 00 00       	call   802aab <_panic>

00801cde <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801cde:	55                   	push   %ebp
  801cdf:	89 e5                	mov    %esp,%ebp
  801ce1:	57                   	push   %edi
  801ce2:	56                   	push   %esi
  801ce3:	53                   	push   %ebx
  801ce4:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cea:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ced:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cf0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801cf3:	8b 7d 18             	mov    0x18(%ebp),%edi
  801cf6:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801cf9:	cd 30                	int    $0x30
  801cfb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cfe:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d01:	83 c4 10             	add    $0x10,%esp
  801d04:	5b                   	pop    %ebx
  801d05:	5e                   	pop    %esi
  801d06:	5f                   	pop    %edi
  801d07:	5d                   	pop    %ebp
  801d08:	c3                   	ret    

00801d09 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d09:	55                   	push   %ebp
  801d0a:	89 e5                	mov    %esp,%ebp
  801d0c:	83 ec 04             	sub    $0x4,%esp
  801d0f:	8b 45 10             	mov    0x10(%ebp),%eax
  801d12:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d15:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d18:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1f:	6a 00                	push   $0x0
  801d21:	51                   	push   %ecx
  801d22:	52                   	push   %edx
  801d23:	ff 75 0c             	pushl  0xc(%ebp)
  801d26:	50                   	push   %eax
  801d27:	6a 00                	push   $0x0
  801d29:	e8 b0 ff ff ff       	call   801cde <syscall>
  801d2e:	83 c4 18             	add    $0x18,%esp
}
  801d31:	90                   	nop
  801d32:	c9                   	leave  
  801d33:	c3                   	ret    

00801d34 <sys_cgetc>:

int
sys_cgetc(void)
{
  801d34:	55                   	push   %ebp
  801d35:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801d37:	6a 00                	push   $0x0
  801d39:	6a 00                	push   $0x0
  801d3b:	6a 00                	push   $0x0
  801d3d:	6a 00                	push   $0x0
  801d3f:	6a 00                	push   $0x0
  801d41:	6a 02                	push   $0x2
  801d43:	e8 96 ff ff ff       	call   801cde <syscall>
  801d48:	83 c4 18             	add    $0x18,%esp
}
  801d4b:	c9                   	leave  
  801d4c:	c3                   	ret    

00801d4d <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d4d:	55                   	push   %ebp
  801d4e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d50:	6a 00                	push   $0x0
  801d52:	6a 00                	push   $0x0
  801d54:	6a 00                	push   $0x0
  801d56:	6a 00                	push   $0x0
  801d58:	6a 00                	push   $0x0
  801d5a:	6a 03                	push   $0x3
  801d5c:	e8 7d ff ff ff       	call   801cde <syscall>
  801d61:	83 c4 18             	add    $0x18,%esp
}
  801d64:	90                   	nop
  801d65:	c9                   	leave  
  801d66:	c3                   	ret    

00801d67 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d67:	55                   	push   %ebp
  801d68:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d6a:	6a 00                	push   $0x0
  801d6c:	6a 00                	push   $0x0
  801d6e:	6a 00                	push   $0x0
  801d70:	6a 00                	push   $0x0
  801d72:	6a 00                	push   $0x0
  801d74:	6a 04                	push   $0x4
  801d76:	e8 63 ff ff ff       	call   801cde <syscall>
  801d7b:	83 c4 18             	add    $0x18,%esp
}
  801d7e:	90                   	nop
  801d7f:	c9                   	leave  
  801d80:	c3                   	ret    

00801d81 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d81:	55                   	push   %ebp
  801d82:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d84:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d87:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8a:	6a 00                	push   $0x0
  801d8c:	6a 00                	push   $0x0
  801d8e:	6a 00                	push   $0x0
  801d90:	52                   	push   %edx
  801d91:	50                   	push   %eax
  801d92:	6a 08                	push   $0x8
  801d94:	e8 45 ff ff ff       	call   801cde <syscall>
  801d99:	83 c4 18             	add    $0x18,%esp
}
  801d9c:	c9                   	leave  
  801d9d:	c3                   	ret    

00801d9e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d9e:	55                   	push   %ebp
  801d9f:	89 e5                	mov    %esp,%ebp
  801da1:	56                   	push   %esi
  801da2:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801da3:	8b 75 18             	mov    0x18(%ebp),%esi
  801da6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801da9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801dac:	8b 55 0c             	mov    0xc(%ebp),%edx
  801daf:	8b 45 08             	mov    0x8(%ebp),%eax
  801db2:	56                   	push   %esi
  801db3:	53                   	push   %ebx
  801db4:	51                   	push   %ecx
  801db5:	52                   	push   %edx
  801db6:	50                   	push   %eax
  801db7:	6a 09                	push   $0x9
  801db9:	e8 20 ff ff ff       	call   801cde <syscall>
  801dbe:	83 c4 18             	add    $0x18,%esp
}
  801dc1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801dc4:	5b                   	pop    %ebx
  801dc5:	5e                   	pop    %esi
  801dc6:	5d                   	pop    %ebp
  801dc7:	c3                   	ret    

00801dc8 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801dc8:	55                   	push   %ebp
  801dc9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801dcb:	6a 00                	push   $0x0
  801dcd:	6a 00                	push   $0x0
  801dcf:	6a 00                	push   $0x0
  801dd1:	6a 00                	push   $0x0
  801dd3:	ff 75 08             	pushl  0x8(%ebp)
  801dd6:	6a 0a                	push   $0xa
  801dd8:	e8 01 ff ff ff       	call   801cde <syscall>
  801ddd:	83 c4 18             	add    $0x18,%esp
}
  801de0:	c9                   	leave  
  801de1:	c3                   	ret    

00801de2 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801de2:	55                   	push   %ebp
  801de3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801de5:	6a 00                	push   $0x0
  801de7:	6a 00                	push   $0x0
  801de9:	6a 00                	push   $0x0
  801deb:	ff 75 0c             	pushl  0xc(%ebp)
  801dee:	ff 75 08             	pushl  0x8(%ebp)
  801df1:	6a 0b                	push   $0xb
  801df3:	e8 e6 fe ff ff       	call   801cde <syscall>
  801df8:	83 c4 18             	add    $0x18,%esp
}
  801dfb:	c9                   	leave  
  801dfc:	c3                   	ret    

00801dfd <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801dfd:	55                   	push   %ebp
  801dfe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e00:	6a 00                	push   $0x0
  801e02:	6a 00                	push   $0x0
  801e04:	6a 00                	push   $0x0
  801e06:	6a 00                	push   $0x0
  801e08:	6a 00                	push   $0x0
  801e0a:	6a 0c                	push   $0xc
  801e0c:	e8 cd fe ff ff       	call   801cde <syscall>
  801e11:	83 c4 18             	add    $0x18,%esp
}
  801e14:	c9                   	leave  
  801e15:	c3                   	ret    

00801e16 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e16:	55                   	push   %ebp
  801e17:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e19:	6a 00                	push   $0x0
  801e1b:	6a 00                	push   $0x0
  801e1d:	6a 00                	push   $0x0
  801e1f:	6a 00                	push   $0x0
  801e21:	6a 00                	push   $0x0
  801e23:	6a 0d                	push   $0xd
  801e25:	e8 b4 fe ff ff       	call   801cde <syscall>
  801e2a:	83 c4 18             	add    $0x18,%esp
}
  801e2d:	c9                   	leave  
  801e2e:	c3                   	ret    

00801e2f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801e2f:	55                   	push   %ebp
  801e30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801e32:	6a 00                	push   $0x0
  801e34:	6a 00                	push   $0x0
  801e36:	6a 00                	push   $0x0
  801e38:	6a 00                	push   $0x0
  801e3a:	6a 00                	push   $0x0
  801e3c:	6a 0e                	push   $0xe
  801e3e:	e8 9b fe ff ff       	call   801cde <syscall>
  801e43:	83 c4 18             	add    $0x18,%esp
}
  801e46:	c9                   	leave  
  801e47:	c3                   	ret    

00801e48 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e48:	55                   	push   %ebp
  801e49:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e4b:	6a 00                	push   $0x0
  801e4d:	6a 00                	push   $0x0
  801e4f:	6a 00                	push   $0x0
  801e51:	6a 00                	push   $0x0
  801e53:	6a 00                	push   $0x0
  801e55:	6a 0f                	push   $0xf
  801e57:	e8 82 fe ff ff       	call   801cde <syscall>
  801e5c:	83 c4 18             	add    $0x18,%esp
}
  801e5f:	c9                   	leave  
  801e60:	c3                   	ret    

00801e61 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e61:	55                   	push   %ebp
  801e62:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e64:	6a 00                	push   $0x0
  801e66:	6a 00                	push   $0x0
  801e68:	6a 00                	push   $0x0
  801e6a:	6a 00                	push   $0x0
  801e6c:	ff 75 08             	pushl  0x8(%ebp)
  801e6f:	6a 10                	push   $0x10
  801e71:	e8 68 fe ff ff       	call   801cde <syscall>
  801e76:	83 c4 18             	add    $0x18,%esp
}
  801e79:	c9                   	leave  
  801e7a:	c3                   	ret    

00801e7b <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e7b:	55                   	push   %ebp
  801e7c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e7e:	6a 00                	push   $0x0
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 11                	push   $0x11
  801e8a:	e8 4f fe ff ff       	call   801cde <syscall>
  801e8f:	83 c4 18             	add    $0x18,%esp
}
  801e92:	90                   	nop
  801e93:	c9                   	leave  
  801e94:	c3                   	ret    

00801e95 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e95:	55                   	push   %ebp
  801e96:	89 e5                	mov    %esp,%ebp
  801e98:	83 ec 04             	sub    $0x4,%esp
  801e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801e9e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ea1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 00                	push   $0x0
  801ea9:	6a 00                	push   $0x0
  801eab:	6a 00                	push   $0x0
  801ead:	50                   	push   %eax
  801eae:	6a 01                	push   $0x1
  801eb0:	e8 29 fe ff ff       	call   801cde <syscall>
  801eb5:	83 c4 18             	add    $0x18,%esp
}
  801eb8:	90                   	nop
  801eb9:	c9                   	leave  
  801eba:	c3                   	ret    

00801ebb <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801ebb:	55                   	push   %ebp
  801ebc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801ebe:	6a 00                	push   $0x0
  801ec0:	6a 00                	push   $0x0
  801ec2:	6a 00                	push   $0x0
  801ec4:	6a 00                	push   $0x0
  801ec6:	6a 00                	push   $0x0
  801ec8:	6a 14                	push   $0x14
  801eca:	e8 0f fe ff ff       	call   801cde <syscall>
  801ecf:	83 c4 18             	add    $0x18,%esp
}
  801ed2:	90                   	nop
  801ed3:	c9                   	leave  
  801ed4:	c3                   	ret    

00801ed5 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801ed5:	55                   	push   %ebp
  801ed6:	89 e5                	mov    %esp,%ebp
  801ed8:	83 ec 04             	sub    $0x4,%esp
  801edb:	8b 45 10             	mov    0x10(%ebp),%eax
  801ede:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ee1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ee4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ee8:	8b 45 08             	mov    0x8(%ebp),%eax
  801eeb:	6a 00                	push   $0x0
  801eed:	51                   	push   %ecx
  801eee:	52                   	push   %edx
  801eef:	ff 75 0c             	pushl  0xc(%ebp)
  801ef2:	50                   	push   %eax
  801ef3:	6a 15                	push   $0x15
  801ef5:	e8 e4 fd ff ff       	call   801cde <syscall>
  801efa:	83 c4 18             	add    $0x18,%esp
}
  801efd:	c9                   	leave  
  801efe:	c3                   	ret    

00801eff <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801eff:	55                   	push   %ebp
  801f00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f02:	8b 55 10             	mov    0x10(%ebp),%edx
  801f05:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	52                   	push   %edx
  801f0d:	50                   	push   %eax
  801f0e:	ff 75 08             	pushl  0x8(%ebp)
  801f11:	6a 16                	push   $0x16
  801f13:	e8 c6 fd ff ff       	call   801cde <syscall>
  801f18:	83 c4 18             	add    $0x18,%esp
}
  801f1b:	c9                   	leave  
  801f1c:	c3                   	ret    

00801f1d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f1d:	55                   	push   %ebp
  801f1e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f20:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f23:	8b 45 08             	mov    0x8(%ebp),%eax
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	52                   	push   %edx
  801f2d:	50                   	push   %eax
  801f2e:	6a 17                	push   $0x17
  801f30:	e8 a9 fd ff ff       	call   801cde <syscall>
  801f35:	83 c4 18             	add    $0x18,%esp
}
  801f38:	c9                   	leave  
  801f39:	c3                   	ret    

00801f3a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801f3a:	55                   	push   %ebp
  801f3b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f3d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f40:	8b 45 08             	mov    0x8(%ebp),%eax
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	6a 00                	push   $0x0
  801f49:	52                   	push   %edx
  801f4a:	50                   	push   %eax
  801f4b:	6a 18                	push   $0x18
  801f4d:	e8 8c fd ff ff       	call   801cde <syscall>
  801f52:	83 c4 18             	add    $0x18,%esp
}
  801f55:	c9                   	leave  
  801f56:	c3                   	ret    

00801f57 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f57:	55                   	push   %ebp
  801f58:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5d:	6a 00                	push   $0x0
  801f5f:	ff 75 14             	pushl  0x14(%ebp)
  801f62:	ff 75 10             	pushl  0x10(%ebp)
  801f65:	ff 75 0c             	pushl  0xc(%ebp)
  801f68:	50                   	push   %eax
  801f69:	6a 19                	push   $0x19
  801f6b:	e8 6e fd ff ff       	call   801cde <syscall>
  801f70:	83 c4 18             	add    $0x18,%esp
}
  801f73:	c9                   	leave  
  801f74:	c3                   	ret    

00801f75 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f75:	55                   	push   %ebp
  801f76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f78:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7b:	6a 00                	push   $0x0
  801f7d:	6a 00                	push   $0x0
  801f7f:	6a 00                	push   $0x0
  801f81:	6a 00                	push   $0x0
  801f83:	50                   	push   %eax
  801f84:	6a 1a                	push   $0x1a
  801f86:	e8 53 fd ff ff       	call   801cde <syscall>
  801f8b:	83 c4 18             	add    $0x18,%esp
}
  801f8e:	90                   	nop
  801f8f:	c9                   	leave  
  801f90:	c3                   	ret    

00801f91 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f91:	55                   	push   %ebp
  801f92:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f94:	8b 45 08             	mov    0x8(%ebp),%eax
  801f97:	6a 00                	push   $0x0
  801f99:	6a 00                	push   $0x0
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	50                   	push   %eax
  801fa0:	6a 1b                	push   $0x1b
  801fa2:	e8 37 fd ff ff       	call   801cde <syscall>
  801fa7:	83 c4 18             	add    $0x18,%esp
}
  801faa:	c9                   	leave  
  801fab:	c3                   	ret    

00801fac <sys_getenvid>:

int32 sys_getenvid(void)
{
  801fac:	55                   	push   %ebp
  801fad:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801faf:	6a 00                	push   $0x0
  801fb1:	6a 00                	push   $0x0
  801fb3:	6a 00                	push   $0x0
  801fb5:	6a 00                	push   $0x0
  801fb7:	6a 00                	push   $0x0
  801fb9:	6a 05                	push   $0x5
  801fbb:	e8 1e fd ff ff       	call   801cde <syscall>
  801fc0:	83 c4 18             	add    $0x18,%esp
}
  801fc3:	c9                   	leave  
  801fc4:	c3                   	ret    

00801fc5 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801fc5:	55                   	push   %ebp
  801fc6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 00                	push   $0x0
  801fcc:	6a 00                	push   $0x0
  801fce:	6a 00                	push   $0x0
  801fd0:	6a 00                	push   $0x0
  801fd2:	6a 06                	push   $0x6
  801fd4:	e8 05 fd ff ff       	call   801cde <syscall>
  801fd9:	83 c4 18             	add    $0x18,%esp
}
  801fdc:	c9                   	leave  
  801fdd:	c3                   	ret    

00801fde <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801fde:	55                   	push   %ebp
  801fdf:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801fe1:	6a 00                	push   $0x0
  801fe3:	6a 00                	push   $0x0
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 00                	push   $0x0
  801fe9:	6a 00                	push   $0x0
  801feb:	6a 07                	push   $0x7
  801fed:	e8 ec fc ff ff       	call   801cde <syscall>
  801ff2:	83 c4 18             	add    $0x18,%esp
}
  801ff5:	c9                   	leave  
  801ff6:	c3                   	ret    

00801ff7 <sys_exit_env>:


void sys_exit_env(void)
{
  801ff7:	55                   	push   %ebp
  801ff8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801ffa:	6a 00                	push   $0x0
  801ffc:	6a 00                	push   $0x0
  801ffe:	6a 00                	push   $0x0
  802000:	6a 00                	push   $0x0
  802002:	6a 00                	push   $0x0
  802004:	6a 1c                	push   $0x1c
  802006:	e8 d3 fc ff ff       	call   801cde <syscall>
  80200b:	83 c4 18             	add    $0x18,%esp
}
  80200e:	90                   	nop
  80200f:	c9                   	leave  
  802010:	c3                   	ret    

00802011 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802011:	55                   	push   %ebp
  802012:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802014:	6a 00                	push   $0x0
  802016:	6a 00                	push   $0x0
  802018:	ff 75 10             	pushl  0x10(%ebp)
  80201b:	ff 75 0c             	pushl  0xc(%ebp)
  80201e:	ff 75 08             	pushl  0x8(%ebp)
  802021:	6a 13                	push   $0x13
  802023:	e8 b6 fc ff ff       	call   801cde <syscall>
  802028:	83 c4 18             	add    $0x18,%esp
	return ;
  80202b:	90                   	nop
}
  80202c:	c9                   	leave  
  80202d:	c3                   	ret    

0080202e <sys_rcr2>:
uint32 sys_rcr2()
{
  80202e:	55                   	push   %ebp
  80202f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 1e                	push   $0x1e
  80203d:	e8 9c fc ff ff       	call   801cde <syscall>
  802042:	83 c4 18             	add    $0x18,%esp
}
  802045:	c9                   	leave  
  802046:	c3                   	ret    

00802047 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802047:	55                   	push   %ebp
  802048:	89 e5                	mov    %esp,%ebp
  80204a:	83 ec 04             	sub    $0x4,%esp
  80204d:	8b 45 08             	mov    0x8(%ebp),%eax
  802050:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802053:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802057:	6a 00                	push   $0x0
  802059:	6a 00                	push   $0x0
  80205b:	6a 00                	push   $0x0
  80205d:	6a 00                	push   $0x0
  80205f:	50                   	push   %eax
  802060:	6a 1f                	push   $0x1f
  802062:	e8 77 fc ff ff       	call   801cde <syscall>
  802067:	83 c4 18             	add    $0x18,%esp
	return ;
  80206a:	90                   	nop
}
  80206b:	c9                   	leave  
  80206c:	c3                   	ret    

0080206d <rsttst>:
void rsttst()
{
  80206d:	55                   	push   %ebp
  80206e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	6a 00                	push   $0x0
  802076:	6a 00                	push   $0x0
  802078:	6a 00                	push   $0x0
  80207a:	6a 21                	push   $0x21
  80207c:	e8 5d fc ff ff       	call   801cde <syscall>
  802081:	83 c4 18             	add    $0x18,%esp
	return ;
  802084:	90                   	nop
}
  802085:	c9                   	leave  
  802086:	c3                   	ret    

00802087 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802087:	55                   	push   %ebp
  802088:	89 e5                	mov    %esp,%ebp
  80208a:	83 ec 04             	sub    $0x4,%esp
  80208d:	8b 45 14             	mov    0x14(%ebp),%eax
  802090:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802093:	8b 55 18             	mov    0x18(%ebp),%edx
  802096:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80209a:	52                   	push   %edx
  80209b:	50                   	push   %eax
  80209c:	ff 75 10             	pushl  0x10(%ebp)
  80209f:	ff 75 0c             	pushl  0xc(%ebp)
  8020a2:	ff 75 08             	pushl  0x8(%ebp)
  8020a5:	6a 20                	push   $0x20
  8020a7:	e8 32 fc ff ff       	call   801cde <syscall>
  8020ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8020af:	90                   	nop
}
  8020b0:	c9                   	leave  
  8020b1:	c3                   	ret    

008020b2 <chktst>:
void chktst(uint32 n)
{
  8020b2:	55                   	push   %ebp
  8020b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 00                	push   $0x0
  8020bd:	ff 75 08             	pushl  0x8(%ebp)
  8020c0:	6a 22                	push   $0x22
  8020c2:	e8 17 fc ff ff       	call   801cde <syscall>
  8020c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ca:	90                   	nop
}
  8020cb:	c9                   	leave  
  8020cc:	c3                   	ret    

008020cd <inctst>:

void inctst()
{
  8020cd:	55                   	push   %ebp
  8020ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8020d0:	6a 00                	push   $0x0
  8020d2:	6a 00                	push   $0x0
  8020d4:	6a 00                	push   $0x0
  8020d6:	6a 00                	push   $0x0
  8020d8:	6a 00                	push   $0x0
  8020da:	6a 23                	push   $0x23
  8020dc:	e8 fd fb ff ff       	call   801cde <syscall>
  8020e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8020e4:	90                   	nop
}
  8020e5:	c9                   	leave  
  8020e6:	c3                   	ret    

008020e7 <gettst>:
uint32 gettst()
{
  8020e7:	55                   	push   %ebp
  8020e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 00                	push   $0x0
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 24                	push   $0x24
  8020f6:	e8 e3 fb ff ff       	call   801cde <syscall>
  8020fb:	83 c4 18             	add    $0x18,%esp
}
  8020fe:	c9                   	leave  
  8020ff:	c3                   	ret    

00802100 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802100:	55                   	push   %ebp
  802101:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802103:	6a 00                	push   $0x0
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	6a 00                	push   $0x0
  80210b:	6a 00                	push   $0x0
  80210d:	6a 25                	push   $0x25
  80210f:	e8 ca fb ff ff       	call   801cde <syscall>
  802114:	83 c4 18             	add    $0x18,%esp
  802117:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  80211c:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802121:	c9                   	leave  
  802122:	c3                   	ret    

00802123 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802123:	55                   	push   %ebp
  802124:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802126:	8b 45 08             	mov    0x8(%ebp),%eax
  802129:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80212e:	6a 00                	push   $0x0
  802130:	6a 00                	push   $0x0
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	ff 75 08             	pushl  0x8(%ebp)
  802139:	6a 26                	push   $0x26
  80213b:	e8 9e fb ff ff       	call   801cde <syscall>
  802140:	83 c4 18             	add    $0x18,%esp
	return ;
  802143:	90                   	nop
}
  802144:	c9                   	leave  
  802145:	c3                   	ret    

00802146 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802146:	55                   	push   %ebp
  802147:	89 e5                	mov    %esp,%ebp
  802149:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80214a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80214d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802150:	8b 55 0c             	mov    0xc(%ebp),%edx
  802153:	8b 45 08             	mov    0x8(%ebp),%eax
  802156:	6a 00                	push   $0x0
  802158:	53                   	push   %ebx
  802159:	51                   	push   %ecx
  80215a:	52                   	push   %edx
  80215b:	50                   	push   %eax
  80215c:	6a 27                	push   $0x27
  80215e:	e8 7b fb ff ff       	call   801cde <syscall>
  802163:	83 c4 18             	add    $0x18,%esp
}
  802166:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802169:	c9                   	leave  
  80216a:	c3                   	ret    

0080216b <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80216b:	55                   	push   %ebp
  80216c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80216e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802171:	8b 45 08             	mov    0x8(%ebp),%eax
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	6a 00                	push   $0x0
  80217a:	52                   	push   %edx
  80217b:	50                   	push   %eax
  80217c:	6a 28                	push   $0x28
  80217e:	e8 5b fb ff ff       	call   801cde <syscall>
  802183:	83 c4 18             	add    $0x18,%esp
}
  802186:	c9                   	leave  
  802187:	c3                   	ret    

00802188 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802188:	55                   	push   %ebp
  802189:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80218b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80218e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802191:	8b 45 08             	mov    0x8(%ebp),%eax
  802194:	6a 00                	push   $0x0
  802196:	51                   	push   %ecx
  802197:	ff 75 10             	pushl  0x10(%ebp)
  80219a:	52                   	push   %edx
  80219b:	50                   	push   %eax
  80219c:	6a 29                	push   $0x29
  80219e:	e8 3b fb ff ff       	call   801cde <syscall>
  8021a3:	83 c4 18             	add    $0x18,%esp
}
  8021a6:	c9                   	leave  
  8021a7:	c3                   	ret    

008021a8 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8021a8:	55                   	push   %ebp
  8021a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 00                	push   $0x0
  8021af:	ff 75 10             	pushl  0x10(%ebp)
  8021b2:	ff 75 0c             	pushl  0xc(%ebp)
  8021b5:	ff 75 08             	pushl  0x8(%ebp)
  8021b8:	6a 12                	push   $0x12
  8021ba:	e8 1f fb ff ff       	call   801cde <syscall>
  8021bf:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c2:	90                   	nop
}
  8021c3:	c9                   	leave  
  8021c4:	c3                   	ret    

008021c5 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8021c5:	55                   	push   %ebp
  8021c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8021c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 00                	push   $0x0
  8021d4:	52                   	push   %edx
  8021d5:	50                   	push   %eax
  8021d6:	6a 2a                	push   $0x2a
  8021d8:	e8 01 fb ff ff       	call   801cde <syscall>
  8021dd:	83 c4 18             	add    $0x18,%esp
	return;
  8021e0:	90                   	nop
}
  8021e1:	c9                   	leave  
  8021e2:	c3                   	ret    

008021e3 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8021e3:	55                   	push   %ebp
  8021e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8021e6:	6a 00                	push   $0x0
  8021e8:	6a 00                	push   $0x0
  8021ea:	6a 00                	push   $0x0
  8021ec:	6a 00                	push   $0x0
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 2b                	push   $0x2b
  8021f2:	e8 e7 fa ff ff       	call   801cde <syscall>
  8021f7:	83 c4 18             	add    $0x18,%esp
}
  8021fa:	c9                   	leave  
  8021fb:	c3                   	ret    

008021fc <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021fc:	55                   	push   %ebp
  8021fd:	89 e5                	mov    %esp,%ebp
  8021ff:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802202:	83 ec 04             	sub    $0x4,%esp
  802205:	68 0c 37 80 00       	push   $0x80370c
  80220a:	68 0a 01 00 00       	push   $0x10a
  80220f:	68 1c 37 80 00       	push   $0x80371c
  802214:	e8 92 08 00 00       	call   802aab <_panic>

00802219 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802219:	55                   	push   %ebp
  80221a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80221c:	6a 00                	push   $0x0
  80221e:	6a 00                	push   $0x0
  802220:	6a 00                	push   $0x0
  802222:	ff 75 0c             	pushl  0xc(%ebp)
  802225:	ff 75 08             	pushl  0x8(%ebp)
  802228:	6a 33                	push   $0x33
  80222a:	e8 af fa ff ff       	call   801cde <syscall>
  80222f:	83 c4 18             	add    $0x18,%esp
	return;
  802232:	90                   	nop
}
  802233:	c9                   	leave  
  802234:	c3                   	ret    

00802235 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802235:	55                   	push   %ebp
  802236:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802238:	6a 00                	push   $0x0
  80223a:	6a 00                	push   $0x0
  80223c:	6a 00                	push   $0x0
  80223e:	ff 75 0c             	pushl  0xc(%ebp)
  802241:	ff 75 08             	pushl  0x8(%ebp)
  802244:	6a 34                	push   $0x34
  802246:	e8 93 fa ff ff       	call   801cde <syscall>
  80224b:	83 c4 18             	add    $0x18,%esp
	return ;
  80224e:	90                   	nop
}
  80224f:	c9                   	leave  
  802250:	c3                   	ret    

00802251 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802251:	55                   	push   %ebp
  802252:	89 e5                	mov    %esp,%ebp
  802254:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802257:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80225e:	eb 36                	jmp    802296 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802260:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802263:	c1 e0 04             	shl    $0x4,%eax
  802266:	05 60 40 80 00       	add    $0x804060,%eax
  80226b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802271:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802274:	c1 e0 04             	shl    $0x4,%eax
  802277:	05 64 40 80 00       	add    $0x804064,%eax
  80227c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802282:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802285:	c1 e0 04             	shl    $0x4,%eax
  802288:	05 6c 40 80 00       	add    $0x80406c,%eax
  80228d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802293:	ff 45 fc             	incl   -0x4(%ebp)
  802296:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80229a:	7e c4                	jle    802260 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80229c:	90                   	nop
  80229d:	c9                   	leave  
  80229e:	c3                   	ret    

0080229f <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80229f:	55                   	push   %ebp
  8022a0:	89 e5                	mov    %esp,%ebp
  8022a2:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022a5:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8022ac:	eb 24                	jmp    8022d2 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8022ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022b1:	c1 e0 04             	shl    $0x4,%eax
  8022b4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022b9:	8b 00                	mov    (%eax),%eax
  8022bb:	83 ec 04             	sub    $0x4,%esp
  8022be:	50                   	push   %eax
  8022bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8022c2:	68 2c 37 80 00       	push   $0x80372c
  8022c7:	e8 a4 e3 ff ff       	call   800670 <cprintf>
  8022cc:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022cf:	ff 45 f4             	incl   -0xc(%ebp)
  8022d2:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8022d6:	7e d6                	jle    8022ae <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8022d8:	90                   	nop
  8022d9:	c9                   	leave  
  8022da:	c3                   	ret    

008022db <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8022db:	55                   	push   %ebp
  8022dc:	89 e5                	mov    %esp,%ebp
  8022de:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8022e1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022e5:	75 07                	jne    8022ee <get_block_size+0x13>
			return 0;
  8022e7:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ec:	eb 1c                	jmp    80230a <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8022ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f1:	83 e8 0a             	sub    $0xa,%eax
  8022f4:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8022f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022fa:	8a 00                	mov    (%eax),%al
  8022fc:	0f b6 c0             	movzbl %al,%eax
  8022ff:	ba 01 00 00 00       	mov    $0x1,%edx
  802304:	88 c1                	mov    %al,%cl
  802306:	d3 e2                	shl    %cl,%edx
  802308:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80230a:	c9                   	leave  
  80230b:	c3                   	ret    

0080230c <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80230c:	55                   	push   %ebp
  80230d:	89 e5                	mov    %esp,%ebp
  80230f:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802312:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802316:	75 0a                	jne    802322 <alloc_block+0x16>
			return NULL;
  802318:	b8 00 00 00 00       	mov    $0x0,%eax
  80231d:	e9 b7 02 00 00       	jmp    8025d9 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802322:	8b 45 08             	mov    0x8(%ebp),%eax
  802325:	83 c0 0a             	add    $0xa,%eax
  802328:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  80232b:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802332:	eb 03                	jmp    802337 <alloc_block+0x2b>
		{
			target_level++;
  802334:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802337:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80233a:	ba 01 00 00 00       	mov    $0x1,%edx
  80233f:	88 c1                	mov    %al,%cl
  802341:	d3 e2                	shl    %cl,%edx
  802343:	89 d0                	mov    %edx,%eax
  802345:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802348:	72 ea                	jb     802334 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80234a:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80234e:	7e 0a                	jle    80235a <alloc_block+0x4e>
			return NULL;
  802350:	b8 00 00 00 00       	mov    $0x0,%eax
  802355:	e9 7f 02 00 00       	jmp    8025d9 <alloc_block+0x2cd>

		int current_level = target_level;
  80235a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80235d:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802360:	eb 03                	jmp    802365 <alloc_block+0x59>
		{
			current_level++;
  802362:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802365:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802369:	7f 11                	jg     80237c <alloc_block+0x70>
  80236b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80236e:	c1 e0 04             	shl    $0x4,%eax
  802371:	05 60 40 80 00       	add    $0x804060,%eax
  802376:	8b 00                	mov    (%eax),%eax
  802378:	85 c0                	test   %eax,%eax
  80237a:	74 e6                	je     802362 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  80237c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802380:	0f 8e 94 00 00 00    	jle    80241a <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802386:	e8 09 f2 ff ff       	call   801594 <create_buddy_space>
  80238b:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  80238e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802392:	75 0a                	jne    80239e <alloc_block+0x92>
				return NULL;
  802394:	b8 00 00 00 00       	mov    $0x0,%eax
  802399:	e9 3b 02 00 00       	jmp    8025d9 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  80239e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023a1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8023a4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023a7:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8023aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023ad:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8023b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023b5:	75 14                	jne    8023cb <alloc_block+0xbf>
  8023b7:	83 ec 04             	sub    $0x4,%esp
  8023ba:	68 3c 37 80 00       	push   $0x80373c
  8023bf:	6a 5b                	push   $0x5b
  8023c1:	68 5f 37 80 00       	push   $0x80375f
  8023c6:	e8 e0 06 00 00       	call   802aab <_panic>
  8023cb:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8023d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023d4:	89 50 02             	mov    %edx,0x2(%eax)
  8023d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023da:	8b 40 02             	mov    0x2(%eax),%eax
  8023dd:	85 c0                	test   %eax,%eax
  8023df:	74 0d                	je     8023ee <alloc_block+0xe2>
  8023e1:	a1 10 41 80 00       	mov    0x804110,%eax
  8023e6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8023e9:	89 50 06             	mov    %edx,0x6(%eax)
  8023ec:	eb 08                	jmp    8023f6 <alloc_block+0xea>
  8023ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023f1:	a3 14 41 80 00       	mov    %eax,0x804114
  8023f6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023f9:	a3 10 41 80 00       	mov    %eax,0x804110
  8023fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802401:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802408:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80240d:	40                   	inc    %eax
  80240e:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802413:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  80241a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80241d:	c1 e0 04             	shl    $0x4,%eax
  802420:	05 60 40 80 00       	add    $0x804060,%eax
  802425:	8b 00                	mov    (%eax),%eax
  802427:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  80242a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80242e:	75 14                	jne    802444 <alloc_block+0x138>
  802430:	83 ec 04             	sub    $0x4,%esp
  802433:	68 77 37 80 00       	push   $0x803777
  802438:	6a 60                	push   $0x60
  80243a:	68 5f 37 80 00       	push   $0x80375f
  80243f:	e8 67 06 00 00       	call   802aab <_panic>
  802444:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802447:	8b 40 02             	mov    0x2(%eax),%eax
  80244a:	85 c0                	test   %eax,%eax
  80244c:	74 11                	je     80245f <alloc_block+0x153>
  80244e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802451:	8b 40 02             	mov    0x2(%eax),%eax
  802454:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802457:	8b 52 06             	mov    0x6(%edx),%edx
  80245a:	89 50 06             	mov    %edx,0x6(%eax)
  80245d:	eb 14                	jmp    802473 <alloc_block+0x167>
  80245f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802462:	8b 40 06             	mov    0x6(%eax),%eax
  802465:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802468:	c1 e2 04             	shl    $0x4,%edx
  80246b:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802471:	89 02                	mov    %eax,(%edx)
  802473:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802476:	8b 40 06             	mov    0x6(%eax),%eax
  802479:	85 c0                	test   %eax,%eax
  80247b:	74 11                	je     80248e <alloc_block+0x182>
  80247d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802480:	8b 40 06             	mov    0x6(%eax),%eax
  802483:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802486:	8b 52 02             	mov    0x2(%edx),%edx
  802489:	89 50 02             	mov    %edx,0x2(%eax)
  80248c:	eb 14                	jmp    8024a2 <alloc_block+0x196>
  80248e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802491:	8b 40 02             	mov    0x2(%eax),%eax
  802494:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802497:	c1 e2 04             	shl    $0x4,%edx
  80249a:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8024a0:	89 02                	mov    %eax,(%edx)
  8024a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024a5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8024ac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024af:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b9:	c1 e0 04             	shl    $0x4,%eax
  8024bc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024c1:	8b 00                	mov    (%eax),%eax
  8024c3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024c9:	c1 e0 04             	shl    $0x4,%eax
  8024cc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024d1:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  8024d3:	e9 de 00 00 00       	jmp    8025b6 <alloc_block+0x2aa>
		{
			current_level--;
  8024d8:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  8024db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024de:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  8024e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024e4:	ba 01 00 00 00       	mov    $0x1,%edx
  8024e9:	88 c1                	mov    %al,%cl
  8024eb:	d3 e2                	shl    %cl,%edx
  8024ed:	89 d0                	mov    %edx,%eax
  8024ef:	89 c2                	mov    %eax,%edx
  8024f1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024f4:	01 d0                	add    %edx,%eax
  8024f6:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8024f9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024fc:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8024ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802502:	88 c2                	mov    %al,%dl
  802504:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802507:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802509:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80250c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802510:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802513:	88 c2                	mov    %al,%dl
  802515:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802518:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  80251a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80251d:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802521:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802525:	75 14                	jne    80253b <alloc_block+0x22f>
  802527:	83 ec 04             	sub    $0x4,%esp
  80252a:	68 3c 37 80 00       	push   $0x80373c
  80252f:	6a 70                	push   $0x70
  802531:	68 5f 37 80 00       	push   $0x80375f
  802536:	e8 70 05 00 00       	call   802aab <_panic>
  80253b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80253e:	c1 e0 04             	shl    $0x4,%eax
  802541:	05 60 40 80 00       	add    $0x804060,%eax
  802546:	8b 10                	mov    (%eax),%edx
  802548:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254b:	89 50 02             	mov    %edx,0x2(%eax)
  80254e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802551:	8b 40 02             	mov    0x2(%eax),%eax
  802554:	85 c0                	test   %eax,%eax
  802556:	74 15                	je     80256d <alloc_block+0x261>
  802558:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80255b:	c1 e0 04             	shl    $0x4,%eax
  80255e:	05 60 40 80 00       	add    $0x804060,%eax
  802563:	8b 00                	mov    (%eax),%eax
  802565:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802568:	89 50 06             	mov    %edx,0x6(%eax)
  80256b:	eb 11                	jmp    80257e <alloc_block+0x272>
  80256d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802570:	c1 e0 04             	shl    $0x4,%eax
  802573:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802579:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80257c:	89 02                	mov    %eax,(%edx)
  80257e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802581:	c1 e0 04             	shl    $0x4,%eax
  802584:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80258a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80258d:	89 02                	mov    %eax,(%edx)
  80258f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802592:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802599:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80259c:	c1 e0 04             	shl    $0x4,%eax
  80259f:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025a4:	8b 00                	mov    (%eax),%eax
  8025a6:	8d 50 01             	lea    0x1(%eax),%edx
  8025a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025ac:	c1 e0 04             	shl    $0x4,%eax
  8025af:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025b4:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8025b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025b9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8025bc:	0f 8f 16 ff ff ff    	jg     8024d8 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  8025c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c5:	88 c2                	mov    %al,%dl
  8025c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025ca:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  8025cc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025cf:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  8025d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025d6:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  8025d9:	c9                   	leave  
  8025da:	c3                   	ret    

008025db <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8025db:	55                   	push   %ebp
  8025dc:	89 e5                	mov    %esp,%ebp
  8025de:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8025e1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8025e5:	0f 84 6e 03 00 00    	je     802959 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8025eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ee:	83 e8 0a             	sub    $0xa,%eax
  8025f1:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  8025f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025f7:	8a 40 01             	mov    0x1(%eax),%al
  8025fa:	84 c0                	test   %al,%al
  8025fc:	0f 85 5a 03 00 00    	jne    80295c <free_block+0x381>
			return;

		int current_level = block->level;
  802602:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802605:	8a 00                	mov    (%eax),%al
  802607:	0f b6 c0             	movzbl %al,%eax
  80260a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  80260d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802610:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802614:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802617:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  80261a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80261d:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802620:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802623:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802628:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  80262b:	e9 34 01 00 00       	jmp    802764 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802630:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802633:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802636:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802639:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80263c:	ba 01 00 00 00       	mov    $0x1,%edx
  802641:	88 c1                	mov    %al,%cl
  802643:	d3 e2                	shl    %cl,%edx
  802645:	89 d0                	mov    %edx,%eax
  802647:	33 45 e0             	xor    -0x20(%ebp),%eax
  80264a:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80264d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802650:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802653:	01 d0                	add    %edx,%eax
  802655:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802658:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80265b:	05 00 10 00 00       	add    $0x1000,%eax
  802660:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802663:	0f 86 07 01 00 00    	jbe    802770 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802669:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80266c:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  80266f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802672:	8a 40 01             	mov    0x1(%eax),%al
  802675:	84 c0                	test   %al,%al
  802677:	0f 84 f4 00 00 00    	je     802771 <free_block+0x196>
  80267d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802680:	8a 00                	mov    (%eax),%al
  802682:	0f b6 c0             	movzbl %al,%eax
  802685:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802688:	0f 85 e3 00 00 00    	jne    802771 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  80268e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802692:	75 17                	jne    8026ab <free_block+0xd0>
  802694:	83 ec 04             	sub    $0x4,%esp
  802697:	68 77 37 80 00       	push   $0x803777
  80269c:	68 9f 00 00 00       	push   $0x9f
  8026a1:	68 5f 37 80 00       	push   $0x80375f
  8026a6:	e8 00 04 00 00       	call   802aab <_panic>
  8026ab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026ae:	8b 40 02             	mov    0x2(%eax),%eax
  8026b1:	85 c0                	test   %eax,%eax
  8026b3:	74 11                	je     8026c6 <free_block+0xeb>
  8026b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026b8:	8b 40 02             	mov    0x2(%eax),%eax
  8026bb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026be:	8b 52 06             	mov    0x6(%edx),%edx
  8026c1:	89 50 06             	mov    %edx,0x6(%eax)
  8026c4:	eb 14                	jmp    8026da <free_block+0xff>
  8026c6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026c9:	8b 40 06             	mov    0x6(%eax),%eax
  8026cc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8026cf:	c1 e2 04             	shl    $0x4,%edx
  8026d2:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8026d8:	89 02                	mov    %eax,(%edx)
  8026da:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026dd:	8b 40 06             	mov    0x6(%eax),%eax
  8026e0:	85 c0                	test   %eax,%eax
  8026e2:	74 11                	je     8026f5 <free_block+0x11a>
  8026e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026e7:	8b 40 06             	mov    0x6(%eax),%eax
  8026ea:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026ed:	8b 52 02             	mov    0x2(%edx),%edx
  8026f0:	89 50 02             	mov    %edx,0x2(%eax)
  8026f3:	eb 14                	jmp    802709 <free_block+0x12e>
  8026f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026f8:	8b 40 02             	mov    0x2(%eax),%eax
  8026fb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8026fe:	c1 e2 04             	shl    $0x4,%edx
  802701:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802707:	89 02                	mov    %eax,(%edx)
  802709:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80270c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802713:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802716:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80271d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802720:	c1 e0 04             	shl    $0x4,%eax
  802723:	05 6c 40 80 00       	add    $0x80406c,%eax
  802728:	8b 00                	mov    (%eax),%eax
  80272a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80272d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802730:	c1 e0 04             	shl    $0x4,%eax
  802733:	05 6c 40 80 00       	add    $0x80406c,%eax
  802738:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80273a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80273d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802740:	39 c2                	cmp    %eax,%edx
  802742:	73 06                	jae    80274a <free_block+0x16f>
				{
					block = buddy;
  802744:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802747:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80274a:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  80274d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802750:	88 c2                	mov    %al,%dl
  802752:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802755:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802757:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80275a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  80275e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802761:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802764:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802768:	0f 8e c2 fe ff ff    	jle    802630 <free_block+0x55>
  80276e:	eb 01                	jmp    802771 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802770:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802771:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802775:	0f 85 44 01 00 00    	jne    8028bf <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  80277b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277e:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802781:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802784:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802787:	80 f4 08             	xor    $0x8,%ah
  80278a:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80278d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802790:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802793:	01 d0                	add    %edx,%eax
  802795:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802798:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80279b:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  80279e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027a1:	8a 40 01             	mov    0x1(%eax),%al
  8027a4:	84 c0                	test   %al,%al
  8027a6:	0f 84 a9 00 00 00    	je     802855 <free_block+0x27a>
  8027ac:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027af:	8a 00                	mov    (%eax),%al
  8027b1:	3c 0b                	cmp    $0xb,%al
  8027b3:	0f 85 9c 00 00 00    	jne    802855 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8027b9:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8027bd:	75 17                	jne    8027d6 <free_block+0x1fb>
  8027bf:	83 ec 04             	sub    $0x4,%esp
  8027c2:	68 77 37 80 00       	push   $0x803777
  8027c7:	68 bb 00 00 00       	push   $0xbb
  8027cc:	68 5f 37 80 00       	push   $0x80375f
  8027d1:	e8 d5 02 00 00       	call   802aab <_panic>
  8027d6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027d9:	8b 40 02             	mov    0x2(%eax),%eax
  8027dc:	85 c0                	test   %eax,%eax
  8027de:	74 11                	je     8027f1 <free_block+0x216>
  8027e0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027e3:	8b 40 02             	mov    0x2(%eax),%eax
  8027e6:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8027e9:	8b 52 06             	mov    0x6(%edx),%edx
  8027ec:	89 50 06             	mov    %edx,0x6(%eax)
  8027ef:	eb 0b                	jmp    8027fc <free_block+0x221>
  8027f1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027f4:	8b 40 06             	mov    0x6(%eax),%eax
  8027f7:	a3 14 41 80 00       	mov    %eax,0x804114
  8027fc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027ff:	8b 40 06             	mov    0x6(%eax),%eax
  802802:	85 c0                	test   %eax,%eax
  802804:	74 11                	je     802817 <free_block+0x23c>
  802806:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802809:	8b 40 06             	mov    0x6(%eax),%eax
  80280c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80280f:	8b 52 02             	mov    0x2(%edx),%edx
  802812:	89 50 02             	mov    %edx,0x2(%eax)
  802815:	eb 0b                	jmp    802822 <free_block+0x247>
  802817:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80281a:	8b 40 02             	mov    0x2(%eax),%eax
  80281d:	a3 10 41 80 00       	mov    %eax,0x804110
  802822:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802825:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80282c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80282f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802836:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80283b:	48                   	dec    %eax
  80283c:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802841:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802844:	83 ec 0c             	sub    $0xc,%esp
  802847:	50                   	push   %eax
  802848:	e8 11 ee ff ff       	call   80165e <delete_buddy_space>
  80284d:	83 c4 10             	add    $0x10,%esp
  802850:	e9 08 01 00 00       	jmp    80295d <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802855:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802859:	75 17                	jne    802872 <free_block+0x297>
  80285b:	83 ec 04             	sub    $0x4,%esp
  80285e:	68 98 37 80 00       	push   $0x803798
  802863:	68 c0 00 00 00       	push   $0xc0
  802868:	68 5f 37 80 00       	push   $0x80375f
  80286d:	e8 39 02 00 00       	call   802aab <_panic>
  802872:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802878:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287b:	89 50 06             	mov    %edx,0x6(%eax)
  80287e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802881:	8b 40 06             	mov    0x6(%eax),%eax
  802884:	85 c0                	test   %eax,%eax
  802886:	74 0d                	je     802895 <free_block+0x2ba>
  802888:	a1 14 41 80 00       	mov    0x804114,%eax
  80288d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802890:	89 50 02             	mov    %edx,0x2(%eax)
  802893:	eb 08                	jmp    80289d <free_block+0x2c2>
  802895:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802898:	a3 10 41 80 00       	mov    %eax,0x804110
  80289d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a0:	a3 14 41 80 00       	mov    %eax,0x804114
  8028a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028af:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028b4:	40                   	inc    %eax
  8028b5:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8028ba:	e9 9e 00 00 00       	jmp    80295d <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8028bf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8028c3:	75 17                	jne    8028dc <free_block+0x301>
  8028c5:	83 ec 04             	sub    $0x4,%esp
  8028c8:	68 98 37 80 00       	push   $0x803798
  8028cd:	68 c5 00 00 00       	push   $0xc5
  8028d2:	68 5f 37 80 00       	push   $0x80375f
  8028d7:	e8 cf 01 00 00       	call   802aab <_panic>
  8028dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028df:	c1 e0 04             	shl    $0x4,%eax
  8028e2:	05 64 40 80 00       	add    $0x804064,%eax
  8028e7:	8b 10                	mov    (%eax),%edx
  8028e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ec:	89 50 06             	mov    %edx,0x6(%eax)
  8028ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f2:	8b 40 06             	mov    0x6(%eax),%eax
  8028f5:	85 c0                	test   %eax,%eax
  8028f7:	74 15                	je     80290e <free_block+0x333>
  8028f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028fc:	c1 e0 04             	shl    $0x4,%eax
  8028ff:	05 64 40 80 00       	add    $0x804064,%eax
  802904:	8b 00                	mov    (%eax),%eax
  802906:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802909:	89 50 02             	mov    %edx,0x2(%eax)
  80290c:	eb 11                	jmp    80291f <free_block+0x344>
  80290e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802911:	c1 e0 04             	shl    $0x4,%eax
  802914:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80291a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291d:	89 02                	mov    %eax,(%edx)
  80291f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802922:	c1 e0 04             	shl    $0x4,%eax
  802925:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80292b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292e:	89 02                	mov    %eax,(%edx)
  802930:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802933:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80293a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80293d:	c1 e0 04             	shl    $0x4,%eax
  802940:	05 6c 40 80 00       	add    $0x80406c,%eax
  802945:	8b 00                	mov    (%eax),%eax
  802947:	8d 50 01             	lea    0x1(%eax),%edx
  80294a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294d:	c1 e0 04             	shl    $0x4,%eax
  802950:	05 6c 40 80 00       	add    $0x80406c,%eax
  802955:	89 10                	mov    %edx,(%eax)
  802957:	eb 04                	jmp    80295d <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802959:	90                   	nop
  80295a:	eb 01                	jmp    80295d <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  80295c:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  80295d:	c9                   	leave  
  80295e:	c3                   	ret    

0080295f <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80295f:	55                   	push   %ebp
  802960:	89 e5                	mov    %esp,%ebp
  802962:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802965:	83 ec 04             	sub    $0x4,%esp
  802968:	68 bc 37 80 00       	push   $0x8037bc
  80296d:	68 d6 00 00 00       	push   $0xd6
  802972:	68 5f 37 80 00       	push   $0x80375f
  802977:	e8 2f 01 00 00       	call   802aab <_panic>

0080297c <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  80297c:	55                   	push   %ebp
  80297d:	89 e5                	mov    %esp,%ebp
  80297f:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802982:	83 ec 04             	sub    $0x4,%esp
  802985:	68 e0 37 80 00       	push   $0x8037e0
  80298a:	6a 07                	push   $0x7
  80298c:	68 0f 38 80 00       	push   $0x80380f
  802991:	e8 15 01 00 00       	call   802aab <_panic>

00802996 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802996:	55                   	push   %ebp
  802997:	89 e5                	mov    %esp,%ebp
  802999:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  80299c:	83 ec 04             	sub    $0x4,%esp
  80299f:	68 20 38 80 00       	push   $0x803820
  8029a4:	6a 0b                	push   $0xb
  8029a6:	68 0f 38 80 00       	push   $0x80380f
  8029ab:	e8 fb 00 00 00       	call   802aab <_panic>

008029b0 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  8029b0:	55                   	push   %ebp
  8029b1:	89 e5                	mov    %esp,%ebp
  8029b3:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  8029b6:	83 ec 04             	sub    $0x4,%esp
  8029b9:	68 4c 38 80 00       	push   $0x80384c
  8029be:	6a 10                	push   $0x10
  8029c0:	68 0f 38 80 00       	push   $0x80380f
  8029c5:	e8 e1 00 00 00       	call   802aab <_panic>

008029ca <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  8029ca:	55                   	push   %ebp
  8029cb:	89 e5                	mov    %esp,%ebp
  8029cd:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  8029d0:	83 ec 04             	sub    $0x4,%esp
  8029d3:	68 7c 38 80 00       	push   $0x80387c
  8029d8:	6a 15                	push   $0x15
  8029da:	68 0f 38 80 00       	push   $0x80380f
  8029df:	e8 c7 00 00 00       	call   802aab <_panic>

008029e4 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  8029e4:	55                   	push   %ebp
  8029e5:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  8029e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ea:	8b 40 10             	mov    0x10(%eax),%eax
}
  8029ed:	5d                   	pop    %ebp
  8029ee:	c3                   	ret    

008029ef <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  8029ef:	55                   	push   %ebp
  8029f0:	89 e5                	mov    %esp,%ebp
  8029f2:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  8029f5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029f9:	74 1c                	je     802a17 <init_uspinlock+0x28>
  8029fb:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  8029ff:	74 16                	je     802a17 <init_uspinlock+0x28>
  802a01:	68 ac 38 80 00       	push   $0x8038ac
  802a06:	68 cb 38 80 00       	push   $0x8038cb
  802a0b:	6a 15                	push   $0x15
  802a0d:	68 e0 38 80 00       	push   $0x8038e0
  802a12:	e8 94 00 00 00       	call   802aab <_panic>
	strcpy(lk->name, name);
  802a17:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1a:	83 c0 04             	add    $0x4,%eax
  802a1d:	83 ec 08             	sub    $0x8,%esp
  802a20:	ff 75 0c             	pushl  0xc(%ebp)
  802a23:	50                   	push   %eax
  802a24:	e8 6f e3 ff ff       	call   800d98 <strcpy>
  802a29:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802a2c:	b8 01 00 00 00       	mov    $0x1,%eax
  802a31:	2b 45 10             	sub    0x10(%ebp),%eax
  802a34:	89 c2                	mov    %eax,%edx
  802a36:	8b 45 08             	mov    0x8(%ebp),%eax
  802a39:	89 10                	mov    %edx,(%eax)
}
  802a3b:	90                   	nop
  802a3c:	c9                   	leave  
  802a3d:	c3                   	ret    

00802a3e <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802a3e:	55                   	push   %ebp
  802a3f:	89 e5                	mov    %esp,%ebp
  802a41:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802a44:	90                   	nop
  802a45:	8b 45 08             	mov    0x8(%ebp),%eax
  802a48:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802a4b:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802a52:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a55:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a58:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802a5b:	f0 87 02             	lock xchg %eax,(%edx)
  802a5e:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802a61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a64:	85 c0                	test   %eax,%eax
  802a66:	75 dd                	jne    802a45 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802a68:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802a6d:	90                   	nop
  802a6e:	c9                   	leave  
  802a6f:	c3                   	ret    

00802a70 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802a70:	55                   	push   %ebp
  802a71:	89 e5                	mov    %esp,%ebp
  802a73:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802a76:	8b 45 08             	mov    0x8(%ebp),%eax
  802a79:	8b 00                	mov    (%eax),%eax
  802a7b:	85 c0                	test   %eax,%eax
  802a7d:	75 18                	jne    802a97 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a82:	83 c0 04             	add    $0x4,%eax
  802a85:	50                   	push   %eax
  802a86:	68 f0 38 80 00       	push   $0x8038f0
  802a8b:	6a 30                	push   $0x30
  802a8d:	68 e0 38 80 00       	push   $0x8038e0
  802a92:	e8 14 00 00 00       	call   802aab <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802a97:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802a9c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a9f:	8b 55 08             	mov    0x8(%ebp),%edx
  802aa2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802aa8:	90                   	nop
  802aa9:	c9                   	leave  
  802aaa:	c3                   	ret    

00802aab <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802aab:	55                   	push   %ebp
  802aac:	89 e5                	mov    %esp,%ebp
  802aae:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802ab1:	8d 45 10             	lea    0x10(%ebp),%eax
  802ab4:	83 c0 04             	add    $0x4,%eax
  802ab7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802aba:	a1 48 41 90 00       	mov    0x904148,%eax
  802abf:	85 c0                	test   %eax,%eax
  802ac1:	74 16                	je     802ad9 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802ac3:	a1 48 41 90 00       	mov    0x904148,%eax
  802ac8:	83 ec 08             	sub    $0x8,%esp
  802acb:	50                   	push   %eax
  802acc:	68 10 39 80 00       	push   $0x803910
  802ad1:	e8 9a db ff ff       	call   800670 <cprintf>
  802ad6:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802ad9:	a1 04 40 80 00       	mov    0x804004,%eax
  802ade:	83 ec 0c             	sub    $0xc,%esp
  802ae1:	ff 75 0c             	pushl  0xc(%ebp)
  802ae4:	ff 75 08             	pushl  0x8(%ebp)
  802ae7:	50                   	push   %eax
  802ae8:	68 18 39 80 00       	push   $0x803918
  802aed:	6a 74                	push   $0x74
  802aef:	e8 a9 db ff ff       	call   80069d <cprintf_colored>
  802af4:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802af7:	8b 45 10             	mov    0x10(%ebp),%eax
  802afa:	83 ec 08             	sub    $0x8,%esp
  802afd:	ff 75 f4             	pushl  -0xc(%ebp)
  802b00:	50                   	push   %eax
  802b01:	e8 fb da ff ff       	call   800601 <vcprintf>
  802b06:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802b09:	83 ec 08             	sub    $0x8,%esp
  802b0c:	6a 00                	push   $0x0
  802b0e:	68 40 39 80 00       	push   $0x803940
  802b13:	e8 e9 da ff ff       	call   800601 <vcprintf>
  802b18:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802b1b:	e8 62 da ff ff       	call   800582 <exit>

	// should not return here
	while (1) ;
  802b20:	eb fe                	jmp    802b20 <_panic+0x75>

00802b22 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802b22:	55                   	push   %ebp
  802b23:	89 e5                	mov    %esp,%ebp
  802b25:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802b28:	a1 20 40 80 00       	mov    0x804020,%eax
  802b2d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802b33:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b36:	39 c2                	cmp    %eax,%edx
  802b38:	74 14                	je     802b4e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802b3a:	83 ec 04             	sub    $0x4,%esp
  802b3d:	68 44 39 80 00       	push   $0x803944
  802b42:	6a 26                	push   $0x26
  802b44:	68 90 39 80 00       	push   $0x803990
  802b49:	e8 5d ff ff ff       	call   802aab <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802b4e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802b55:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802b5c:	e9 c5 00 00 00       	jmp    802c26 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802b61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b64:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6e:	01 d0                	add    %edx,%eax
  802b70:	8b 00                	mov    (%eax),%eax
  802b72:	85 c0                	test   %eax,%eax
  802b74:	75 08                	jne    802b7e <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802b76:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802b79:	e9 a5 00 00 00       	jmp    802c23 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802b7e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802b85:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802b8c:	eb 69                	jmp    802bf7 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802b8e:	a1 20 40 80 00       	mov    0x804020,%eax
  802b93:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802b99:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802b9c:	89 d0                	mov    %edx,%eax
  802b9e:	01 c0                	add    %eax,%eax
  802ba0:	01 d0                	add    %edx,%eax
  802ba2:	c1 e0 03             	shl    $0x3,%eax
  802ba5:	01 c8                	add    %ecx,%eax
  802ba7:	8a 40 04             	mov    0x4(%eax),%al
  802baa:	84 c0                	test   %al,%al
  802bac:	75 46                	jne    802bf4 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802bae:	a1 20 40 80 00       	mov    0x804020,%eax
  802bb3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802bb9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802bbc:	89 d0                	mov    %edx,%eax
  802bbe:	01 c0                	add    %eax,%eax
  802bc0:	01 d0                	add    %edx,%eax
  802bc2:	c1 e0 03             	shl    $0x3,%eax
  802bc5:	01 c8                	add    %ecx,%eax
  802bc7:	8b 00                	mov    (%eax),%eax
  802bc9:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802bcc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bcf:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802bd4:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802bd6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd9:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802be0:	8b 45 08             	mov    0x8(%ebp),%eax
  802be3:	01 c8                	add    %ecx,%eax
  802be5:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802be7:	39 c2                	cmp    %eax,%edx
  802be9:	75 09                	jne    802bf4 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802beb:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802bf2:	eb 15                	jmp    802c09 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bf4:	ff 45 e8             	incl   -0x18(%ebp)
  802bf7:	a1 20 40 80 00       	mov    0x804020,%eax
  802bfc:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c02:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c05:	39 c2                	cmp    %eax,%edx
  802c07:	77 85                	ja     802b8e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802c09:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c0d:	75 14                	jne    802c23 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802c0f:	83 ec 04             	sub    $0x4,%esp
  802c12:	68 9c 39 80 00       	push   $0x80399c
  802c17:	6a 3a                	push   $0x3a
  802c19:	68 90 39 80 00       	push   $0x803990
  802c1e:	e8 88 fe ff ff       	call   802aab <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802c23:	ff 45 f0             	incl   -0x10(%ebp)
  802c26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c29:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802c2c:	0f 8c 2f ff ff ff    	jl     802b61 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802c32:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c39:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802c40:	eb 26                	jmp    802c68 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802c42:	a1 20 40 80 00       	mov    0x804020,%eax
  802c47:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c4d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802c50:	89 d0                	mov    %edx,%eax
  802c52:	01 c0                	add    %eax,%eax
  802c54:	01 d0                	add    %edx,%eax
  802c56:	c1 e0 03             	shl    $0x3,%eax
  802c59:	01 c8                	add    %ecx,%eax
  802c5b:	8a 40 04             	mov    0x4(%eax),%al
  802c5e:	3c 01                	cmp    $0x1,%al
  802c60:	75 03                	jne    802c65 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802c62:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c65:	ff 45 e0             	incl   -0x20(%ebp)
  802c68:	a1 20 40 80 00       	mov    0x804020,%eax
  802c6d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c73:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c76:	39 c2                	cmp    %eax,%edx
  802c78:	77 c8                	ja     802c42 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802c7a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c7d:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802c80:	74 14                	je     802c96 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802c82:	83 ec 04             	sub    $0x4,%esp
  802c85:	68 f0 39 80 00       	push   $0x8039f0
  802c8a:	6a 44                	push   $0x44
  802c8c:	68 90 39 80 00       	push   $0x803990
  802c91:	e8 15 fe ff ff       	call   802aab <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802c96:	90                   	nop
  802c97:	c9                   	leave  
  802c98:	c3                   	ret    
  802c99:	66 90                	xchg   %ax,%ax
  802c9b:	90                   	nop

00802c9c <__udivdi3>:
  802c9c:	55                   	push   %ebp
  802c9d:	57                   	push   %edi
  802c9e:	56                   	push   %esi
  802c9f:	53                   	push   %ebx
  802ca0:	83 ec 1c             	sub    $0x1c,%esp
  802ca3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802ca7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802cab:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802caf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802cb3:	89 ca                	mov    %ecx,%edx
  802cb5:	89 f8                	mov    %edi,%eax
  802cb7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802cbb:	85 f6                	test   %esi,%esi
  802cbd:	75 2d                	jne    802cec <__udivdi3+0x50>
  802cbf:	39 cf                	cmp    %ecx,%edi
  802cc1:	77 65                	ja     802d28 <__udivdi3+0x8c>
  802cc3:	89 fd                	mov    %edi,%ebp
  802cc5:	85 ff                	test   %edi,%edi
  802cc7:	75 0b                	jne    802cd4 <__udivdi3+0x38>
  802cc9:	b8 01 00 00 00       	mov    $0x1,%eax
  802cce:	31 d2                	xor    %edx,%edx
  802cd0:	f7 f7                	div    %edi
  802cd2:	89 c5                	mov    %eax,%ebp
  802cd4:	31 d2                	xor    %edx,%edx
  802cd6:	89 c8                	mov    %ecx,%eax
  802cd8:	f7 f5                	div    %ebp
  802cda:	89 c1                	mov    %eax,%ecx
  802cdc:	89 d8                	mov    %ebx,%eax
  802cde:	f7 f5                	div    %ebp
  802ce0:	89 cf                	mov    %ecx,%edi
  802ce2:	89 fa                	mov    %edi,%edx
  802ce4:	83 c4 1c             	add    $0x1c,%esp
  802ce7:	5b                   	pop    %ebx
  802ce8:	5e                   	pop    %esi
  802ce9:	5f                   	pop    %edi
  802cea:	5d                   	pop    %ebp
  802ceb:	c3                   	ret    
  802cec:	39 ce                	cmp    %ecx,%esi
  802cee:	77 28                	ja     802d18 <__udivdi3+0x7c>
  802cf0:	0f bd fe             	bsr    %esi,%edi
  802cf3:	83 f7 1f             	xor    $0x1f,%edi
  802cf6:	75 40                	jne    802d38 <__udivdi3+0x9c>
  802cf8:	39 ce                	cmp    %ecx,%esi
  802cfa:	72 0a                	jb     802d06 <__udivdi3+0x6a>
  802cfc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802d00:	0f 87 9e 00 00 00    	ja     802da4 <__udivdi3+0x108>
  802d06:	b8 01 00 00 00       	mov    $0x1,%eax
  802d0b:	89 fa                	mov    %edi,%edx
  802d0d:	83 c4 1c             	add    $0x1c,%esp
  802d10:	5b                   	pop    %ebx
  802d11:	5e                   	pop    %esi
  802d12:	5f                   	pop    %edi
  802d13:	5d                   	pop    %ebp
  802d14:	c3                   	ret    
  802d15:	8d 76 00             	lea    0x0(%esi),%esi
  802d18:	31 ff                	xor    %edi,%edi
  802d1a:	31 c0                	xor    %eax,%eax
  802d1c:	89 fa                	mov    %edi,%edx
  802d1e:	83 c4 1c             	add    $0x1c,%esp
  802d21:	5b                   	pop    %ebx
  802d22:	5e                   	pop    %esi
  802d23:	5f                   	pop    %edi
  802d24:	5d                   	pop    %ebp
  802d25:	c3                   	ret    
  802d26:	66 90                	xchg   %ax,%ax
  802d28:	89 d8                	mov    %ebx,%eax
  802d2a:	f7 f7                	div    %edi
  802d2c:	31 ff                	xor    %edi,%edi
  802d2e:	89 fa                	mov    %edi,%edx
  802d30:	83 c4 1c             	add    $0x1c,%esp
  802d33:	5b                   	pop    %ebx
  802d34:	5e                   	pop    %esi
  802d35:	5f                   	pop    %edi
  802d36:	5d                   	pop    %ebp
  802d37:	c3                   	ret    
  802d38:	bd 20 00 00 00       	mov    $0x20,%ebp
  802d3d:	89 eb                	mov    %ebp,%ebx
  802d3f:	29 fb                	sub    %edi,%ebx
  802d41:	89 f9                	mov    %edi,%ecx
  802d43:	d3 e6                	shl    %cl,%esi
  802d45:	89 c5                	mov    %eax,%ebp
  802d47:	88 d9                	mov    %bl,%cl
  802d49:	d3 ed                	shr    %cl,%ebp
  802d4b:	89 e9                	mov    %ebp,%ecx
  802d4d:	09 f1                	or     %esi,%ecx
  802d4f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802d53:	89 f9                	mov    %edi,%ecx
  802d55:	d3 e0                	shl    %cl,%eax
  802d57:	89 c5                	mov    %eax,%ebp
  802d59:	89 d6                	mov    %edx,%esi
  802d5b:	88 d9                	mov    %bl,%cl
  802d5d:	d3 ee                	shr    %cl,%esi
  802d5f:	89 f9                	mov    %edi,%ecx
  802d61:	d3 e2                	shl    %cl,%edx
  802d63:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d67:	88 d9                	mov    %bl,%cl
  802d69:	d3 e8                	shr    %cl,%eax
  802d6b:	09 c2                	or     %eax,%edx
  802d6d:	89 d0                	mov    %edx,%eax
  802d6f:	89 f2                	mov    %esi,%edx
  802d71:	f7 74 24 0c          	divl   0xc(%esp)
  802d75:	89 d6                	mov    %edx,%esi
  802d77:	89 c3                	mov    %eax,%ebx
  802d79:	f7 e5                	mul    %ebp
  802d7b:	39 d6                	cmp    %edx,%esi
  802d7d:	72 19                	jb     802d98 <__udivdi3+0xfc>
  802d7f:	74 0b                	je     802d8c <__udivdi3+0xf0>
  802d81:	89 d8                	mov    %ebx,%eax
  802d83:	31 ff                	xor    %edi,%edi
  802d85:	e9 58 ff ff ff       	jmp    802ce2 <__udivdi3+0x46>
  802d8a:	66 90                	xchg   %ax,%ax
  802d8c:	8b 54 24 08          	mov    0x8(%esp),%edx
  802d90:	89 f9                	mov    %edi,%ecx
  802d92:	d3 e2                	shl    %cl,%edx
  802d94:	39 c2                	cmp    %eax,%edx
  802d96:	73 e9                	jae    802d81 <__udivdi3+0xe5>
  802d98:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802d9b:	31 ff                	xor    %edi,%edi
  802d9d:	e9 40 ff ff ff       	jmp    802ce2 <__udivdi3+0x46>
  802da2:	66 90                	xchg   %ax,%ax
  802da4:	31 c0                	xor    %eax,%eax
  802da6:	e9 37 ff ff ff       	jmp    802ce2 <__udivdi3+0x46>
  802dab:	90                   	nop

00802dac <__umoddi3>:
  802dac:	55                   	push   %ebp
  802dad:	57                   	push   %edi
  802dae:	56                   	push   %esi
  802daf:	53                   	push   %ebx
  802db0:	83 ec 1c             	sub    $0x1c,%esp
  802db3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802db7:	8b 74 24 34          	mov    0x34(%esp),%esi
  802dbb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802dbf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802dc3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802dc7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802dcb:	89 f3                	mov    %esi,%ebx
  802dcd:	89 fa                	mov    %edi,%edx
  802dcf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802dd3:	89 34 24             	mov    %esi,(%esp)
  802dd6:	85 c0                	test   %eax,%eax
  802dd8:	75 1a                	jne    802df4 <__umoddi3+0x48>
  802dda:	39 f7                	cmp    %esi,%edi
  802ddc:	0f 86 a2 00 00 00    	jbe    802e84 <__umoddi3+0xd8>
  802de2:	89 c8                	mov    %ecx,%eax
  802de4:	89 f2                	mov    %esi,%edx
  802de6:	f7 f7                	div    %edi
  802de8:	89 d0                	mov    %edx,%eax
  802dea:	31 d2                	xor    %edx,%edx
  802dec:	83 c4 1c             	add    $0x1c,%esp
  802def:	5b                   	pop    %ebx
  802df0:	5e                   	pop    %esi
  802df1:	5f                   	pop    %edi
  802df2:	5d                   	pop    %ebp
  802df3:	c3                   	ret    
  802df4:	39 f0                	cmp    %esi,%eax
  802df6:	0f 87 ac 00 00 00    	ja     802ea8 <__umoddi3+0xfc>
  802dfc:	0f bd e8             	bsr    %eax,%ebp
  802dff:	83 f5 1f             	xor    $0x1f,%ebp
  802e02:	0f 84 ac 00 00 00    	je     802eb4 <__umoddi3+0x108>
  802e08:	bf 20 00 00 00       	mov    $0x20,%edi
  802e0d:	29 ef                	sub    %ebp,%edi
  802e0f:	89 fe                	mov    %edi,%esi
  802e11:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802e15:	89 e9                	mov    %ebp,%ecx
  802e17:	d3 e0                	shl    %cl,%eax
  802e19:	89 d7                	mov    %edx,%edi
  802e1b:	89 f1                	mov    %esi,%ecx
  802e1d:	d3 ef                	shr    %cl,%edi
  802e1f:	09 c7                	or     %eax,%edi
  802e21:	89 e9                	mov    %ebp,%ecx
  802e23:	d3 e2                	shl    %cl,%edx
  802e25:	89 14 24             	mov    %edx,(%esp)
  802e28:	89 d8                	mov    %ebx,%eax
  802e2a:	d3 e0                	shl    %cl,%eax
  802e2c:	89 c2                	mov    %eax,%edx
  802e2e:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e32:	d3 e0                	shl    %cl,%eax
  802e34:	89 44 24 04          	mov    %eax,0x4(%esp)
  802e38:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e3c:	89 f1                	mov    %esi,%ecx
  802e3e:	d3 e8                	shr    %cl,%eax
  802e40:	09 d0                	or     %edx,%eax
  802e42:	d3 eb                	shr    %cl,%ebx
  802e44:	89 da                	mov    %ebx,%edx
  802e46:	f7 f7                	div    %edi
  802e48:	89 d3                	mov    %edx,%ebx
  802e4a:	f7 24 24             	mull   (%esp)
  802e4d:	89 c6                	mov    %eax,%esi
  802e4f:	89 d1                	mov    %edx,%ecx
  802e51:	39 d3                	cmp    %edx,%ebx
  802e53:	0f 82 87 00 00 00    	jb     802ee0 <__umoddi3+0x134>
  802e59:	0f 84 91 00 00 00    	je     802ef0 <__umoddi3+0x144>
  802e5f:	8b 54 24 04          	mov    0x4(%esp),%edx
  802e63:	29 f2                	sub    %esi,%edx
  802e65:	19 cb                	sbb    %ecx,%ebx
  802e67:	89 d8                	mov    %ebx,%eax
  802e69:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802e6d:	d3 e0                	shl    %cl,%eax
  802e6f:	89 e9                	mov    %ebp,%ecx
  802e71:	d3 ea                	shr    %cl,%edx
  802e73:	09 d0                	or     %edx,%eax
  802e75:	89 e9                	mov    %ebp,%ecx
  802e77:	d3 eb                	shr    %cl,%ebx
  802e79:	89 da                	mov    %ebx,%edx
  802e7b:	83 c4 1c             	add    $0x1c,%esp
  802e7e:	5b                   	pop    %ebx
  802e7f:	5e                   	pop    %esi
  802e80:	5f                   	pop    %edi
  802e81:	5d                   	pop    %ebp
  802e82:	c3                   	ret    
  802e83:	90                   	nop
  802e84:	89 fd                	mov    %edi,%ebp
  802e86:	85 ff                	test   %edi,%edi
  802e88:	75 0b                	jne    802e95 <__umoddi3+0xe9>
  802e8a:	b8 01 00 00 00       	mov    $0x1,%eax
  802e8f:	31 d2                	xor    %edx,%edx
  802e91:	f7 f7                	div    %edi
  802e93:	89 c5                	mov    %eax,%ebp
  802e95:	89 f0                	mov    %esi,%eax
  802e97:	31 d2                	xor    %edx,%edx
  802e99:	f7 f5                	div    %ebp
  802e9b:	89 c8                	mov    %ecx,%eax
  802e9d:	f7 f5                	div    %ebp
  802e9f:	89 d0                	mov    %edx,%eax
  802ea1:	e9 44 ff ff ff       	jmp    802dea <__umoddi3+0x3e>
  802ea6:	66 90                	xchg   %ax,%ax
  802ea8:	89 c8                	mov    %ecx,%eax
  802eaa:	89 f2                	mov    %esi,%edx
  802eac:	83 c4 1c             	add    $0x1c,%esp
  802eaf:	5b                   	pop    %ebx
  802eb0:	5e                   	pop    %esi
  802eb1:	5f                   	pop    %edi
  802eb2:	5d                   	pop    %ebp
  802eb3:	c3                   	ret    
  802eb4:	3b 04 24             	cmp    (%esp),%eax
  802eb7:	72 06                	jb     802ebf <__umoddi3+0x113>
  802eb9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802ebd:	77 0f                	ja     802ece <__umoddi3+0x122>
  802ebf:	89 f2                	mov    %esi,%edx
  802ec1:	29 f9                	sub    %edi,%ecx
  802ec3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802ec7:	89 14 24             	mov    %edx,(%esp)
  802eca:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802ece:	8b 44 24 04          	mov    0x4(%esp),%eax
  802ed2:	8b 14 24             	mov    (%esp),%edx
  802ed5:	83 c4 1c             	add    $0x1c,%esp
  802ed8:	5b                   	pop    %ebx
  802ed9:	5e                   	pop    %esi
  802eda:	5f                   	pop    %edi
  802edb:	5d                   	pop    %ebp
  802edc:	c3                   	ret    
  802edd:	8d 76 00             	lea    0x0(%esi),%esi
  802ee0:	2b 04 24             	sub    (%esp),%eax
  802ee3:	19 fa                	sbb    %edi,%edx
  802ee5:	89 d1                	mov    %edx,%ecx
  802ee7:	89 c6                	mov    %eax,%esi
  802ee9:	e9 71 ff ff ff       	jmp    802e5f <__umoddi3+0xb3>
  802eee:	66 90                	xchg   %ax,%ax
  802ef0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802ef4:	72 ea                	jb     802ee0 <__umoddi3+0x134>
  802ef6:	89 d9                	mov    %ebx,%ecx
  802ef8:	e9 62 ff ff ff       	jmp    802e5f <__umoddi3+0xb3>
