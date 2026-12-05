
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
  800045:	68 a0 28 80 00       	push   $0x8028a0
  80004a:	e8 c1 15 00 00       	call   801610 <smalloc>
  80004f:	83 c4 10             	add    $0x10,%esp
  800052:	89 45 f4             	mov    %eax,-0xc(%ebp)
	*X = 5 ;
  800055:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800058:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	char select;
	sys_lock_cons();
  80005e:	e8 89 16 00 00       	call   8016ec <sys_lock_cons>
	{
		cprintf("%~Which type of concurrency protection do you want to use? \n") ;
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 a4 28 80 00       	push   $0x8028a4
  80006b:	e8 00 06 00 00       	call   800670 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("%~0) Nothing\n") ;
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 e1 28 80 00       	push   $0x8028e1
  80007b:	e8 f0 05 00 00       	call   800670 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("%~1) Semaphores\n") ;
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 ef 28 80 00       	push   $0x8028ef
  80008b:	e8 e0 05 00 00       	call   800670 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("%~2) SpinLock\n") ;
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 00 29 80 00       	push   $0x802900
  80009b:	e8 d0 05 00 00       	call   800670 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("%~your choice (0, 1, 2): ") ;
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 0f 29 80 00       	push   $0x80290f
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
  8000d8:	e8 29 16 00 00       	call   801706 <sys_unlock_cons>

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *protType = smalloc("protType", sizeof(int) , 0) ;
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 04                	push   $0x4
  8000e4:	68 29 29 80 00       	push   $0x802929
  8000e9:	e8 22 15 00 00       	call   801610 <smalloc>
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
  80012f:	68 32 29 80 00       	push   $0x802932
  800134:	50                   	push   %eax
  800135:	e8 e1 21 00 00       	call   80231b <create_semaphore>
  80013a:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  80013d:	8d 45 d0             	lea    -0x30(%ebp),%eax
  800140:	83 ec 04             	sub    $0x4,%esp
  800143:	6a 00                	push   $0x0
  800145:	68 34 29 80 00       	push   $0x802934
  80014a:	50                   	push   %eax
  80014b:	e8 cb 21 00 00       	call   80231b <create_semaphore>
  800150:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  800153:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800156:	83 ec 04             	sub    $0x4,%esp
  800159:	6a 01                	push   $0x1
  80015b:	68 3d 29 80 00       	push   $0x80293d
  800160:	50                   	push   %eax
  800161:	e8 b5 21 00 00       	call   80231b <create_semaphore>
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
  80017c:	68 32 29 80 00       	push   $0x802932
  800181:	e8 8a 14 00 00       	call   801610 <smalloc>
  800186:	83 c4 10             	add    $0x10,%esp
  800189:	89 45 e8             	mov    %eax,-0x18(%ebp)
		init_uspinlock(sT, "T", 0);
  80018c:	83 ec 04             	sub    $0x4,%esp
  80018f:	6a 00                	push   $0x0
  800191:	68 32 29 80 00       	push   $0x802932
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 f0 21 00 00       	call   80238e <init_uspinlock>
  80019e:	83 c4 10             	add    $0x10,%esp
		sfinishedCountMutex = smalloc("finishedCountMutex", sizeof(struct uspinlock), 1);
  8001a1:	83 ec 04             	sub    $0x4,%esp
  8001a4:	6a 01                	push   $0x1
  8001a6:	6a 44                	push   $0x44
  8001a8:	68 3d 29 80 00       	push   $0x80293d
  8001ad:	e8 5e 14 00 00       	call   801610 <smalloc>
  8001b2:	83 c4 10             	add    $0x10,%esp
  8001b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		init_uspinlock(sfinishedCountMutex, "finishedCountMutex", 1);
  8001b8:	83 ec 04             	sub    $0x4,%esp
  8001bb:	6a 01                	push   $0x1
  8001bd:	68 3d 29 80 00       	push   $0x80293d
  8001c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001c5:	e8 c4 21 00 00       	call   80238e <init_uspinlock>
  8001ca:	83 c4 10             	add    $0x10,%esp
	}
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  8001cd:	83 ec 04             	sub    $0x4,%esp
  8001d0:	6a 01                	push   $0x1
  8001d2:	6a 04                	push   $0x4
  8001d4:	68 50 29 80 00       	push   $0x802950
  8001d9:	e8 32 14 00 00       	call   801610 <smalloc>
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
  800211:	68 5e 29 80 00       	push   $0x80295e
  800216:	e8 db 16 00 00       	call   8018f6 <sys_create_env>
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
  800245:	68 68 29 80 00       	push   $0x802968
  80024a:	e8 a7 16 00 00       	call   8018f6 <sys_create_env>
  80024f:	83 c4 10             	add    $0x10,%esp
  800252:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	ff 75 dc             	pushl  -0x24(%ebp)
  80025b:	e8 b4 16 00 00       	call   801914 <sys_run_env>
  800260:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdProcessB);
  800263:	83 ec 0c             	sub    $0xc,%esp
  800266:	ff 75 d8             	pushl  -0x28(%ebp)
  800269:	e8 a6 16 00 00       	call   801914 <sys_run_env>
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
  800281:	e8 c9 20 00 00       	call   80234f <wait_semaphore>
  800286:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	ff 75 d0             	pushl  -0x30(%ebp)
  80028f:	e8 bb 20 00 00       	call   80234f <wait_semaphore>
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
  8002c2:	68 72 29 80 00       	push   $0x802972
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
  8002e6:	e8 49 15 00 00       	call   801834 <sys_cputc>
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
  8002f7:	e8 d7 13 00 00       	call   8016d3 <sys_cgetc>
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
  800320:	e8 3f 16 00 00       	call   801964 <sys_getenvindex>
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
  800391:	bb 07 2b 80 00       	mov    $0x802b07,%ebx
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
  8003c9:	e8 96 17 00 00       	call   801b64 <sys_utilities>
  8003ce:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003d1:	e8 16 13 00 00       	call   8016ec <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003d6:	83 ec 0c             	sub    $0xc,%esp
  8003d9:	68 a4 29 80 00       	push   $0x8029a4
  8003de:	e8 8d 02 00 00       	call   800670 <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003e9:	85 c0                	test   %eax,%eax
  8003eb:	74 58                	je     800445 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ed:	e8 90 17 00 00       	call   801b82 <sys_get_optimal_num_faults>
  8003f2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003f5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003fb:	bb 6b 2b 80 00       	mov    $0x802b6b,%ebx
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
  800428:	e8 37 17 00 00       	call   801b64 <sys_utilities>
  80042d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800430:	83 ec 08             	sub    $0x8,%esp
  800433:	ff 75 dc             	pushl  -0x24(%ebp)
  800436:	68 cc 29 80 00       	push   $0x8029cc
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
  800460:	68 f0 29 80 00       	push   $0x8029f0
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
  800491:	68 1c 2a 80 00       	push   $0x802a1c
  800496:	e8 d5 01 00 00       	call   800670 <cprintf>
  80049b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80049e:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a3:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8004a9:	83 ec 08             	sub    $0x8,%esp
  8004ac:	50                   	push   %eax
  8004ad:	68 79 2a 80 00       	push   $0x802a79
  8004b2:	e8 b9 01 00 00       	call   800670 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8004ba:	83 ec 0c             	sub    $0xc,%esp
  8004bd:	68 92 2a 80 00       	push   $0x802a92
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
  8004eb:	68 ae 2a 80 00       	push   $0x802aae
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
  800504:	68 bd 2a 80 00       	push   $0x802abd
  800509:	e8 62 01 00 00       	call   800670 <cprintf>
  80050e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800511:	a1 20 40 80 00       	mov    0x804020,%eax
  800516:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80051c:	83 ec 08             	sub    $0x8,%esp
  80051f:	50                   	push   %eax
  800520:	68 c4 2a 80 00       	push   $0x802ac4
  800525:	e8 46 01 00 00       	call   800670 <cprintf>
  80052a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80052d:	a1 20 40 80 00       	mov    0x804020,%eax
  800532:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800538:	83 ec 08             	sub    $0x8,%esp
  80053b:	50                   	push   %eax
  80053c:	68 e4 2a 80 00       	push   $0x802ae4
  800541:	e8 2a 01 00 00       	call   800670 <cprintf>
  800546:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800549:	83 ec 0c             	sub    $0xc,%esp
  80054c:	68 a4 29 80 00       	push   $0x8029a4
  800551:	e8 1a 01 00 00       	call   800670 <cprintf>
  800556:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800559:	e8 a8 11 00 00       	call   801706 <sys_unlock_cons>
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
  800577:	e8 b4 13 00 00       	call   801930 <sys_destroy_env>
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
  800588:	e8 09 14 00 00       	call   801996 <sys_exit_env>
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
  8005db:	e8 c8 10 00 00       	call   8016a8 <sys_cputs>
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
  800659:	e8 4a 10 00 00       	call   8016a8 <sys_cputs>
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
  8006e8:	e8 ff 0f 00 00       	call   8016ec <sys_lock_cons>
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
  800708:	e8 f9 0f 00 00       	call   801706 <sys_unlock_cons>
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
  800752:	e8 e1 1e 00 00       	call   802638 <__udivdi3>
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
  8007a2:	e8 a1 1f 00 00       	call   802748 <__umoddi3>
  8007a7:	83 c4 10             	add    $0x10,%esp
  8007aa:	05 f4 2d 80 00       	add    $0x802df4,%eax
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
  8008fd:	8b 04 85 18 2e 80 00 	mov    0x802e18(,%eax,4),%eax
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
  8009de:	8b 34 9d 60 2c 80 00 	mov    0x802c60(,%ebx,4),%esi
  8009e5:	85 f6                	test   %esi,%esi
  8009e7:	75 19                	jne    800a02 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009e9:	53                   	push   %ebx
  8009ea:	68 05 2e 80 00       	push   $0x802e05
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
  800a03:	68 0e 2e 80 00       	push   $0x802e0e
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
  800a30:	be 11 2e 80 00       	mov    $0x802e11,%esi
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
  801564:	e8 87 06 00 00       	call   801bf0 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801569:	e8 31 05 00 00       	call   801a9f <sys_get_uheap_strategy>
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
  801597:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  80159a:	83 ec 04             	sub    $0x4,%esp
  80159d:	68 88 2f 80 00       	push   $0x802f88
  8015a2:	6a 25                	push   $0x25
  8015a4:	68 b9 2f 80 00       	push   $0x802fb9
  8015a9:	e8 9c 0e 00 00       	call   80244a <_panic>

008015ae <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8015ae:	55                   	push   %ebp
  8015af:	89 e5                	mov    %esp,%ebp
  8015b1:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  8015b4:	83 ec 04             	sub    $0x4,%esp
  8015b7:	68 c8 2f 80 00       	push   $0x802fc8
  8015bc:	6a 2f                	push   $0x2f
  8015be:	68 b9 2f 80 00       	push   $0x802fb9
  8015c3:	e8 82 0e 00 00       	call   80244a <_panic>

008015c8 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8015c8:	55                   	push   %ebp
  8015c9:	89 e5                	mov    %esp,%ebp
  8015cb:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8015ce:	e8 82 ff ff ff       	call   801555 <uheap_init>
	if (size == 0) return NULL ;
  8015d3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8015d7:	75 07                	jne    8015e0 <malloc+0x18>
  8015d9:	b8 00 00 00 00       	mov    $0x0,%eax
  8015de:	eb 14                	jmp    8015f4 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  8015e0:	83 ec 04             	sub    $0x4,%esp
  8015e3:	68 fc 2f 80 00       	push   $0x802ffc
  8015e8:	6a 43                	push   $0x43
  8015ea:	68 b9 2f 80 00       	push   $0x802fb9
  8015ef:	e8 56 0e 00 00       	call   80244a <_panic>
}
  8015f4:	c9                   	leave  
  8015f5:	c3                   	ret    

008015f6 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8015f6:	55                   	push   %ebp
  8015f7:	89 e5                	mov    %esp,%ebp
  8015f9:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  8015fc:	83 ec 04             	sub    $0x4,%esp
  8015ff:	68 24 30 80 00       	push   $0x803024
  801604:	6a 4e                	push   $0x4e
  801606:	68 b9 2f 80 00       	push   $0x802fb9
  80160b:	e8 3a 0e 00 00       	call   80244a <_panic>

00801610 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801610:	55                   	push   %ebp
  801611:	89 e5                	mov    %esp,%ebp
  801613:	83 ec 18             	sub    $0x18,%esp
  801616:	8b 45 10             	mov    0x10(%ebp),%eax
  801619:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80161c:	e8 34 ff ff ff       	call   801555 <uheap_init>
	if (size == 0) return NULL ;
  801621:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801625:	75 07                	jne    80162e <smalloc+0x1e>
  801627:	b8 00 00 00 00       	mov    $0x0,%eax
  80162c:	eb 14                	jmp    801642 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  80162e:	83 ec 04             	sub    $0x4,%esp
  801631:	68 48 30 80 00       	push   $0x803048
  801636:	6a 5f                	push   $0x5f
  801638:	68 b9 2f 80 00       	push   $0x802fb9
  80163d:	e8 08 0e 00 00       	call   80244a <_panic>
}
  801642:	c9                   	leave  
  801643:	c3                   	ret    

00801644 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801644:	55                   	push   %ebp
  801645:	89 e5                	mov    %esp,%ebp
  801647:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80164a:	e8 06 ff ff ff       	call   801555 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  80164f:	83 ec 04             	sub    $0x4,%esp
  801652:	68 70 30 80 00       	push   $0x803070
  801657:	6a 6f                	push   $0x6f
  801659:	68 b9 2f 80 00       	push   $0x802fb9
  80165e:	e8 e7 0d 00 00       	call   80244a <_panic>

00801663 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801663:	55                   	push   %ebp
  801664:	89 e5                	mov    %esp,%ebp
  801666:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801669:	83 ec 04             	sub    $0x4,%esp
  80166c:	68 94 30 80 00       	push   $0x803094
  801671:	6a 7e                	push   $0x7e
  801673:	68 b9 2f 80 00       	push   $0x802fb9
  801678:	e8 cd 0d 00 00       	call   80244a <_panic>

0080167d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80167d:	55                   	push   %ebp
  80167e:	89 e5                	mov    %esp,%ebp
  801680:	57                   	push   %edi
  801681:	56                   	push   %esi
  801682:	53                   	push   %ebx
  801683:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801686:	8b 45 08             	mov    0x8(%ebp),%eax
  801689:	8b 55 0c             	mov    0xc(%ebp),%edx
  80168c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80168f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801692:	8b 7d 18             	mov    0x18(%ebp),%edi
  801695:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801698:	cd 30                	int    $0x30
  80169a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80169d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016a0:	83 c4 10             	add    $0x10,%esp
  8016a3:	5b                   	pop    %ebx
  8016a4:	5e                   	pop    %esi
  8016a5:	5f                   	pop    %edi
  8016a6:	5d                   	pop    %ebp
  8016a7:	c3                   	ret    

008016a8 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016a8:	55                   	push   %ebp
  8016a9:	89 e5                	mov    %esp,%ebp
  8016ab:	83 ec 04             	sub    $0x4,%esp
  8016ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016b4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016b7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016be:	6a 00                	push   $0x0
  8016c0:	51                   	push   %ecx
  8016c1:	52                   	push   %edx
  8016c2:	ff 75 0c             	pushl  0xc(%ebp)
  8016c5:	50                   	push   %eax
  8016c6:	6a 00                	push   $0x0
  8016c8:	e8 b0 ff ff ff       	call   80167d <syscall>
  8016cd:	83 c4 18             	add    $0x18,%esp
}
  8016d0:	90                   	nop
  8016d1:	c9                   	leave  
  8016d2:	c3                   	ret    

008016d3 <sys_cgetc>:

int
sys_cgetc(void)
{
  8016d3:	55                   	push   %ebp
  8016d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8016d6:	6a 00                	push   $0x0
  8016d8:	6a 00                	push   $0x0
  8016da:	6a 00                	push   $0x0
  8016dc:	6a 00                	push   $0x0
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 02                	push   $0x2
  8016e2:	e8 96 ff ff ff       	call   80167d <syscall>
  8016e7:	83 c4 18             	add    $0x18,%esp
}
  8016ea:	c9                   	leave  
  8016eb:	c3                   	ret    

008016ec <sys_lock_cons>:

void sys_lock_cons(void)
{
  8016ec:	55                   	push   %ebp
  8016ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 00                	push   $0x0
  8016f3:	6a 00                	push   $0x0
  8016f5:	6a 00                	push   $0x0
  8016f7:	6a 00                	push   $0x0
  8016f9:	6a 03                	push   $0x3
  8016fb:	e8 7d ff ff ff       	call   80167d <syscall>
  801700:	83 c4 18             	add    $0x18,%esp
}
  801703:	90                   	nop
  801704:	c9                   	leave  
  801705:	c3                   	ret    

00801706 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801706:	55                   	push   %ebp
  801707:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801709:	6a 00                	push   $0x0
  80170b:	6a 00                	push   $0x0
  80170d:	6a 00                	push   $0x0
  80170f:	6a 00                	push   $0x0
  801711:	6a 00                	push   $0x0
  801713:	6a 04                	push   $0x4
  801715:	e8 63 ff ff ff       	call   80167d <syscall>
  80171a:	83 c4 18             	add    $0x18,%esp
}
  80171d:	90                   	nop
  80171e:	c9                   	leave  
  80171f:	c3                   	ret    

00801720 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801720:	55                   	push   %ebp
  801721:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801723:	8b 55 0c             	mov    0xc(%ebp),%edx
  801726:	8b 45 08             	mov    0x8(%ebp),%eax
  801729:	6a 00                	push   $0x0
  80172b:	6a 00                	push   $0x0
  80172d:	6a 00                	push   $0x0
  80172f:	52                   	push   %edx
  801730:	50                   	push   %eax
  801731:	6a 08                	push   $0x8
  801733:	e8 45 ff ff ff       	call   80167d <syscall>
  801738:	83 c4 18             	add    $0x18,%esp
}
  80173b:	c9                   	leave  
  80173c:	c3                   	ret    

0080173d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80173d:	55                   	push   %ebp
  80173e:	89 e5                	mov    %esp,%ebp
  801740:	56                   	push   %esi
  801741:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801742:	8b 75 18             	mov    0x18(%ebp),%esi
  801745:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801748:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80174b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174e:	8b 45 08             	mov    0x8(%ebp),%eax
  801751:	56                   	push   %esi
  801752:	53                   	push   %ebx
  801753:	51                   	push   %ecx
  801754:	52                   	push   %edx
  801755:	50                   	push   %eax
  801756:	6a 09                	push   $0x9
  801758:	e8 20 ff ff ff       	call   80167d <syscall>
  80175d:	83 c4 18             	add    $0x18,%esp
}
  801760:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801763:	5b                   	pop    %ebx
  801764:	5e                   	pop    %esi
  801765:	5d                   	pop    %ebp
  801766:	c3                   	ret    

00801767 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801767:	55                   	push   %ebp
  801768:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	ff 75 08             	pushl  0x8(%ebp)
  801775:	6a 0a                	push   $0xa
  801777:	e8 01 ff ff ff       	call   80167d <syscall>
  80177c:	83 c4 18             	add    $0x18,%esp
}
  80177f:	c9                   	leave  
  801780:	c3                   	ret    

00801781 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801781:	55                   	push   %ebp
  801782:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	ff 75 0c             	pushl  0xc(%ebp)
  80178d:	ff 75 08             	pushl  0x8(%ebp)
  801790:	6a 0b                	push   $0xb
  801792:	e8 e6 fe ff ff       	call   80167d <syscall>
  801797:	83 c4 18             	add    $0x18,%esp
}
  80179a:	c9                   	leave  
  80179b:	c3                   	ret    

0080179c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80179c:	55                   	push   %ebp
  80179d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 0c                	push   $0xc
  8017ab:	e8 cd fe ff ff       	call   80167d <syscall>
  8017b0:	83 c4 18             	add    $0x18,%esp
}
  8017b3:	c9                   	leave  
  8017b4:	c3                   	ret    

008017b5 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017b5:	55                   	push   %ebp
  8017b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 00                	push   $0x0
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 0d                	push   $0xd
  8017c4:	e8 b4 fe ff ff       	call   80167d <syscall>
  8017c9:	83 c4 18             	add    $0x18,%esp
}
  8017cc:	c9                   	leave  
  8017cd:	c3                   	ret    

008017ce <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8017ce:	55                   	push   %ebp
  8017cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8017d1:	6a 00                	push   $0x0
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 0e                	push   $0xe
  8017dd:	e8 9b fe ff ff       	call   80167d <syscall>
  8017e2:	83 c4 18             	add    $0x18,%esp
}
  8017e5:	c9                   	leave  
  8017e6:	c3                   	ret    

008017e7 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8017e7:	55                   	push   %ebp
  8017e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8017ea:	6a 00                	push   $0x0
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 0f                	push   $0xf
  8017f6:	e8 82 fe ff ff       	call   80167d <syscall>
  8017fb:	83 c4 18             	add    $0x18,%esp
}
  8017fe:	c9                   	leave  
  8017ff:	c3                   	ret    

00801800 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801800:	55                   	push   %ebp
  801801:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801803:	6a 00                	push   $0x0
  801805:	6a 00                	push   $0x0
  801807:	6a 00                	push   $0x0
  801809:	6a 00                	push   $0x0
  80180b:	ff 75 08             	pushl  0x8(%ebp)
  80180e:	6a 10                	push   $0x10
  801810:	e8 68 fe ff ff       	call   80167d <syscall>
  801815:	83 c4 18             	add    $0x18,%esp
}
  801818:	c9                   	leave  
  801819:	c3                   	ret    

0080181a <sys_scarce_memory>:

void sys_scarce_memory()
{
  80181a:	55                   	push   %ebp
  80181b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80181d:	6a 00                	push   $0x0
  80181f:	6a 00                	push   $0x0
  801821:	6a 00                	push   $0x0
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	6a 11                	push   $0x11
  801829:	e8 4f fe ff ff       	call   80167d <syscall>
  80182e:	83 c4 18             	add    $0x18,%esp
}
  801831:	90                   	nop
  801832:	c9                   	leave  
  801833:	c3                   	ret    

00801834 <sys_cputc>:

void
sys_cputc(const char c)
{
  801834:	55                   	push   %ebp
  801835:	89 e5                	mov    %esp,%ebp
  801837:	83 ec 04             	sub    $0x4,%esp
  80183a:	8b 45 08             	mov    0x8(%ebp),%eax
  80183d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801840:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	50                   	push   %eax
  80184d:	6a 01                	push   $0x1
  80184f:	e8 29 fe ff ff       	call   80167d <syscall>
  801854:	83 c4 18             	add    $0x18,%esp
}
  801857:	90                   	nop
  801858:	c9                   	leave  
  801859:	c3                   	ret    

0080185a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80185a:	55                   	push   %ebp
  80185b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 14                	push   $0x14
  801869:	e8 0f fe ff ff       	call   80167d <syscall>
  80186e:	83 c4 18             	add    $0x18,%esp
}
  801871:	90                   	nop
  801872:	c9                   	leave  
  801873:	c3                   	ret    

00801874 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801874:	55                   	push   %ebp
  801875:	89 e5                	mov    %esp,%ebp
  801877:	83 ec 04             	sub    $0x4,%esp
  80187a:	8b 45 10             	mov    0x10(%ebp),%eax
  80187d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801880:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801883:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801887:	8b 45 08             	mov    0x8(%ebp),%eax
  80188a:	6a 00                	push   $0x0
  80188c:	51                   	push   %ecx
  80188d:	52                   	push   %edx
  80188e:	ff 75 0c             	pushl  0xc(%ebp)
  801891:	50                   	push   %eax
  801892:	6a 15                	push   $0x15
  801894:	e8 e4 fd ff ff       	call   80167d <syscall>
  801899:	83 c4 18             	add    $0x18,%esp
}
  80189c:	c9                   	leave  
  80189d:	c3                   	ret    

0080189e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80189e:	55                   	push   %ebp
  80189f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018a1:	8b 55 10             	mov    0x10(%ebp),%edx
  8018a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	52                   	push   %edx
  8018ac:	50                   	push   %eax
  8018ad:	ff 75 08             	pushl  0x8(%ebp)
  8018b0:	6a 16                	push   $0x16
  8018b2:	e8 c6 fd ff ff       	call   80167d <syscall>
  8018b7:	83 c4 18             	add    $0x18,%esp
}
  8018ba:	c9                   	leave  
  8018bb:	c3                   	ret    

008018bc <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018bc:	55                   	push   %ebp
  8018bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c5:	6a 00                	push   $0x0
  8018c7:	6a 00                	push   $0x0
  8018c9:	6a 00                	push   $0x0
  8018cb:	52                   	push   %edx
  8018cc:	50                   	push   %eax
  8018cd:	6a 17                	push   $0x17
  8018cf:	e8 a9 fd ff ff       	call   80167d <syscall>
  8018d4:	83 c4 18             	add    $0x18,%esp
}
  8018d7:	c9                   	leave  
  8018d8:	c3                   	ret    

008018d9 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8018d9:	55                   	push   %ebp
  8018da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018df:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 00                	push   $0x0
  8018e6:	6a 00                	push   $0x0
  8018e8:	52                   	push   %edx
  8018e9:	50                   	push   %eax
  8018ea:	6a 18                	push   $0x18
  8018ec:	e8 8c fd ff ff       	call   80167d <syscall>
  8018f1:	83 c4 18             	add    $0x18,%esp
}
  8018f4:	c9                   	leave  
  8018f5:	c3                   	ret    

008018f6 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8018f6:	55                   	push   %ebp
  8018f7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8018f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fc:	6a 00                	push   $0x0
  8018fe:	ff 75 14             	pushl  0x14(%ebp)
  801901:	ff 75 10             	pushl  0x10(%ebp)
  801904:	ff 75 0c             	pushl  0xc(%ebp)
  801907:	50                   	push   %eax
  801908:	6a 19                	push   $0x19
  80190a:	e8 6e fd ff ff       	call   80167d <syscall>
  80190f:	83 c4 18             	add    $0x18,%esp
}
  801912:	c9                   	leave  
  801913:	c3                   	ret    

00801914 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801914:	55                   	push   %ebp
  801915:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801917:	8b 45 08             	mov    0x8(%ebp),%eax
  80191a:	6a 00                	push   $0x0
  80191c:	6a 00                	push   $0x0
  80191e:	6a 00                	push   $0x0
  801920:	6a 00                	push   $0x0
  801922:	50                   	push   %eax
  801923:	6a 1a                	push   $0x1a
  801925:	e8 53 fd ff ff       	call   80167d <syscall>
  80192a:	83 c4 18             	add    $0x18,%esp
}
  80192d:	90                   	nop
  80192e:	c9                   	leave  
  80192f:	c3                   	ret    

00801930 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801930:	55                   	push   %ebp
  801931:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801933:	8b 45 08             	mov    0x8(%ebp),%eax
  801936:	6a 00                	push   $0x0
  801938:	6a 00                	push   $0x0
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	50                   	push   %eax
  80193f:	6a 1b                	push   $0x1b
  801941:	e8 37 fd ff ff       	call   80167d <syscall>
  801946:	83 c4 18             	add    $0x18,%esp
}
  801949:	c9                   	leave  
  80194a:	c3                   	ret    

0080194b <sys_getenvid>:

int32 sys_getenvid(void)
{
  80194b:	55                   	push   %ebp
  80194c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80194e:	6a 00                	push   $0x0
  801950:	6a 00                	push   $0x0
  801952:	6a 00                	push   $0x0
  801954:	6a 00                	push   $0x0
  801956:	6a 00                	push   $0x0
  801958:	6a 05                	push   $0x5
  80195a:	e8 1e fd ff ff       	call   80167d <syscall>
  80195f:	83 c4 18             	add    $0x18,%esp
}
  801962:	c9                   	leave  
  801963:	c3                   	ret    

00801964 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801964:	55                   	push   %ebp
  801965:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801967:	6a 00                	push   $0x0
  801969:	6a 00                	push   $0x0
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	6a 06                	push   $0x6
  801973:	e8 05 fd ff ff       	call   80167d <syscall>
  801978:	83 c4 18             	add    $0x18,%esp
}
  80197b:	c9                   	leave  
  80197c:	c3                   	ret    

0080197d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80197d:	55                   	push   %ebp
  80197e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801980:	6a 00                	push   $0x0
  801982:	6a 00                	push   $0x0
  801984:	6a 00                	push   $0x0
  801986:	6a 00                	push   $0x0
  801988:	6a 00                	push   $0x0
  80198a:	6a 07                	push   $0x7
  80198c:	e8 ec fc ff ff       	call   80167d <syscall>
  801991:	83 c4 18             	add    $0x18,%esp
}
  801994:	c9                   	leave  
  801995:	c3                   	ret    

00801996 <sys_exit_env>:


void sys_exit_env(void)
{
  801996:	55                   	push   %ebp
  801997:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801999:	6a 00                	push   $0x0
  80199b:	6a 00                	push   $0x0
  80199d:	6a 00                	push   $0x0
  80199f:	6a 00                	push   $0x0
  8019a1:	6a 00                	push   $0x0
  8019a3:	6a 1c                	push   $0x1c
  8019a5:	e8 d3 fc ff ff       	call   80167d <syscall>
  8019aa:	83 c4 18             	add    $0x18,%esp
}
  8019ad:	90                   	nop
  8019ae:	c9                   	leave  
  8019af:	c3                   	ret    

008019b0 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019b0:	55                   	push   %ebp
  8019b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 00                	push   $0x0
  8019b7:	ff 75 10             	pushl  0x10(%ebp)
  8019ba:	ff 75 0c             	pushl  0xc(%ebp)
  8019bd:	ff 75 08             	pushl  0x8(%ebp)
  8019c0:	6a 13                	push   $0x13
  8019c2:	e8 b6 fc ff ff       	call   80167d <syscall>
  8019c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ca:	90                   	nop
}
  8019cb:	c9                   	leave  
  8019cc:	c3                   	ret    

008019cd <sys_rcr2>:
uint32 sys_rcr2()
{
  8019cd:	55                   	push   %ebp
  8019ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8019d0:	6a 00                	push   $0x0
  8019d2:	6a 00                	push   $0x0
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 1e                	push   $0x1e
  8019dc:	e8 9c fc ff ff       	call   80167d <syscall>
  8019e1:	83 c4 18             	add    $0x18,%esp
}
  8019e4:	c9                   	leave  
  8019e5:	c3                   	ret    

008019e6 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8019e6:	55                   	push   %ebp
  8019e7:	89 e5                	mov    %esp,%ebp
  8019e9:	83 ec 04             	sub    $0x4,%esp
  8019ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8019f2:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	50                   	push   %eax
  8019ff:	6a 1f                	push   $0x1f
  801a01:	e8 77 fc ff ff       	call   80167d <syscall>
  801a06:	83 c4 18             	add    $0x18,%esp
	return ;
  801a09:	90                   	nop
}
  801a0a:	c9                   	leave  
  801a0b:	c3                   	ret    

00801a0c <rsttst>:
void rsttst()
{
  801a0c:	55                   	push   %ebp
  801a0d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a0f:	6a 00                	push   $0x0
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	6a 00                	push   $0x0
  801a19:	6a 21                	push   $0x21
  801a1b:	e8 5d fc ff ff       	call   80167d <syscall>
  801a20:	83 c4 18             	add    $0x18,%esp
	return ;
  801a23:	90                   	nop
}
  801a24:	c9                   	leave  
  801a25:	c3                   	ret    

00801a26 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
  801a29:	83 ec 04             	sub    $0x4,%esp
  801a2c:	8b 45 14             	mov    0x14(%ebp),%eax
  801a2f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a32:	8b 55 18             	mov    0x18(%ebp),%edx
  801a35:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a39:	52                   	push   %edx
  801a3a:	50                   	push   %eax
  801a3b:	ff 75 10             	pushl  0x10(%ebp)
  801a3e:	ff 75 0c             	pushl  0xc(%ebp)
  801a41:	ff 75 08             	pushl  0x8(%ebp)
  801a44:	6a 20                	push   $0x20
  801a46:	e8 32 fc ff ff       	call   80167d <syscall>
  801a4b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a4e:	90                   	nop
}
  801a4f:	c9                   	leave  
  801a50:	c3                   	ret    

00801a51 <chktst>:
void chktst(uint32 n)
{
  801a51:	55                   	push   %ebp
  801a52:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a54:	6a 00                	push   $0x0
  801a56:	6a 00                	push   $0x0
  801a58:	6a 00                	push   $0x0
  801a5a:	6a 00                	push   $0x0
  801a5c:	ff 75 08             	pushl  0x8(%ebp)
  801a5f:	6a 22                	push   $0x22
  801a61:	e8 17 fc ff ff       	call   80167d <syscall>
  801a66:	83 c4 18             	add    $0x18,%esp
	return ;
  801a69:	90                   	nop
}
  801a6a:	c9                   	leave  
  801a6b:	c3                   	ret    

00801a6c <inctst>:

void inctst()
{
  801a6c:	55                   	push   %ebp
  801a6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a6f:	6a 00                	push   $0x0
  801a71:	6a 00                	push   $0x0
  801a73:	6a 00                	push   $0x0
  801a75:	6a 00                	push   $0x0
  801a77:	6a 00                	push   $0x0
  801a79:	6a 23                	push   $0x23
  801a7b:	e8 fd fb ff ff       	call   80167d <syscall>
  801a80:	83 c4 18             	add    $0x18,%esp
	return ;
  801a83:	90                   	nop
}
  801a84:	c9                   	leave  
  801a85:	c3                   	ret    

00801a86 <gettst>:
uint32 gettst()
{
  801a86:	55                   	push   %ebp
  801a87:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a89:	6a 00                	push   $0x0
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 00                	push   $0x0
  801a93:	6a 24                	push   $0x24
  801a95:	e8 e3 fb ff ff       	call   80167d <syscall>
  801a9a:	83 c4 18             	add    $0x18,%esp
}
  801a9d:	c9                   	leave  
  801a9e:	c3                   	ret    

00801a9f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801a9f:	55                   	push   %ebp
  801aa0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801aa2:	6a 00                	push   $0x0
  801aa4:	6a 00                	push   $0x0
  801aa6:	6a 00                	push   $0x0
  801aa8:	6a 00                	push   $0x0
  801aaa:	6a 00                	push   $0x0
  801aac:	6a 25                	push   $0x25
  801aae:	e8 ca fb ff ff       	call   80167d <syscall>
  801ab3:	83 c4 18             	add    $0x18,%esp
  801ab6:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801abb:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801ac0:	c9                   	leave  
  801ac1:	c3                   	ret    

00801ac2 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801ac2:	55                   	push   %ebp
  801ac3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801ac5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac8:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	ff 75 08             	pushl  0x8(%ebp)
  801ad8:	6a 26                	push   $0x26
  801ada:	e8 9e fb ff ff       	call   80167d <syscall>
  801adf:	83 c4 18             	add    $0x18,%esp
	return ;
  801ae2:	90                   	nop
}
  801ae3:	c9                   	leave  
  801ae4:	c3                   	ret    

00801ae5 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801ae5:	55                   	push   %ebp
  801ae6:	89 e5                	mov    %esp,%ebp
  801ae8:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801ae9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801aec:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801aef:	8b 55 0c             	mov    0xc(%ebp),%edx
  801af2:	8b 45 08             	mov    0x8(%ebp),%eax
  801af5:	6a 00                	push   $0x0
  801af7:	53                   	push   %ebx
  801af8:	51                   	push   %ecx
  801af9:	52                   	push   %edx
  801afa:	50                   	push   %eax
  801afb:	6a 27                	push   $0x27
  801afd:	e8 7b fb ff ff       	call   80167d <syscall>
  801b02:	83 c4 18             	add    $0x18,%esp
}
  801b05:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b08:	c9                   	leave  
  801b09:	c3                   	ret    

00801b0a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b0a:	55                   	push   %ebp
  801b0b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b0d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b10:	8b 45 08             	mov    0x8(%ebp),%eax
  801b13:	6a 00                	push   $0x0
  801b15:	6a 00                	push   $0x0
  801b17:	6a 00                	push   $0x0
  801b19:	52                   	push   %edx
  801b1a:	50                   	push   %eax
  801b1b:	6a 28                	push   $0x28
  801b1d:	e8 5b fb ff ff       	call   80167d <syscall>
  801b22:	83 c4 18             	add    $0x18,%esp
}
  801b25:	c9                   	leave  
  801b26:	c3                   	ret    

00801b27 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b27:	55                   	push   %ebp
  801b28:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b2a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b2d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b30:	8b 45 08             	mov    0x8(%ebp),%eax
  801b33:	6a 00                	push   $0x0
  801b35:	51                   	push   %ecx
  801b36:	ff 75 10             	pushl  0x10(%ebp)
  801b39:	52                   	push   %edx
  801b3a:	50                   	push   %eax
  801b3b:	6a 29                	push   $0x29
  801b3d:	e8 3b fb ff ff       	call   80167d <syscall>
  801b42:	83 c4 18             	add    $0x18,%esp
}
  801b45:	c9                   	leave  
  801b46:	c3                   	ret    

00801b47 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b47:	55                   	push   %ebp
  801b48:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b4a:	6a 00                	push   $0x0
  801b4c:	6a 00                	push   $0x0
  801b4e:	ff 75 10             	pushl  0x10(%ebp)
  801b51:	ff 75 0c             	pushl  0xc(%ebp)
  801b54:	ff 75 08             	pushl  0x8(%ebp)
  801b57:	6a 12                	push   $0x12
  801b59:	e8 1f fb ff ff       	call   80167d <syscall>
  801b5e:	83 c4 18             	add    $0x18,%esp
	return ;
  801b61:	90                   	nop
}
  801b62:	c9                   	leave  
  801b63:	c3                   	ret    

00801b64 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b64:	55                   	push   %ebp
  801b65:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b67:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6d:	6a 00                	push   $0x0
  801b6f:	6a 00                	push   $0x0
  801b71:	6a 00                	push   $0x0
  801b73:	52                   	push   %edx
  801b74:	50                   	push   %eax
  801b75:	6a 2a                	push   $0x2a
  801b77:	e8 01 fb ff ff       	call   80167d <syscall>
  801b7c:	83 c4 18             	add    $0x18,%esp
	return;
  801b7f:	90                   	nop
}
  801b80:	c9                   	leave  
  801b81:	c3                   	ret    

00801b82 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b82:	55                   	push   %ebp
  801b83:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b85:	6a 00                	push   $0x0
  801b87:	6a 00                	push   $0x0
  801b89:	6a 00                	push   $0x0
  801b8b:	6a 00                	push   $0x0
  801b8d:	6a 00                	push   $0x0
  801b8f:	6a 2b                	push   $0x2b
  801b91:	e8 e7 fa ff ff       	call   80167d <syscall>
  801b96:	83 c4 18             	add    $0x18,%esp
}
  801b99:	c9                   	leave  
  801b9a:	c3                   	ret    

00801b9b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801b9b:	55                   	push   %ebp
  801b9c:	89 e5                	mov    %esp,%ebp
  801b9e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801ba1:	83 ec 04             	sub    $0x4,%esp
  801ba4:	68 b8 30 80 00       	push   $0x8030b8
  801ba9:	68 0a 01 00 00       	push   $0x10a
  801bae:	68 c8 30 80 00       	push   $0x8030c8
  801bb3:	e8 92 08 00 00       	call   80244a <_panic>

00801bb8 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bb8:	55                   	push   %ebp
  801bb9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bbb:	6a 00                	push   $0x0
  801bbd:	6a 00                	push   $0x0
  801bbf:	6a 00                	push   $0x0
  801bc1:	ff 75 0c             	pushl  0xc(%ebp)
  801bc4:	ff 75 08             	pushl  0x8(%ebp)
  801bc7:	6a 33                	push   $0x33
  801bc9:	e8 af fa ff ff       	call   80167d <syscall>
  801bce:	83 c4 18             	add    $0x18,%esp
	return;
  801bd1:	90                   	nop
}
  801bd2:	c9                   	leave  
  801bd3:	c3                   	ret    

00801bd4 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801bd4:	55                   	push   %ebp
  801bd5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801bd7:	6a 00                	push   $0x0
  801bd9:	6a 00                	push   $0x0
  801bdb:	6a 00                	push   $0x0
  801bdd:	ff 75 0c             	pushl  0xc(%ebp)
  801be0:	ff 75 08             	pushl  0x8(%ebp)
  801be3:	6a 34                	push   $0x34
  801be5:	e8 93 fa ff ff       	call   80167d <syscall>
  801bea:	83 c4 18             	add    $0x18,%esp
	return ;
  801bed:	90                   	nop
}
  801bee:	c9                   	leave  
  801bef:	c3                   	ret    

00801bf0 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801bf0:	55                   	push   %ebp
  801bf1:	89 e5                	mov    %esp,%ebp
  801bf3:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801bf6:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801bfd:	eb 36                	jmp    801c35 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801bff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c02:	c1 e0 04             	shl    $0x4,%eax
  801c05:	05 60 40 80 00       	add    $0x804060,%eax
  801c0a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801c10:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c13:	c1 e0 04             	shl    $0x4,%eax
  801c16:	05 64 40 80 00       	add    $0x804064,%eax
  801c1b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801c21:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c24:	c1 e0 04             	shl    $0x4,%eax
  801c27:	05 6c 40 80 00       	add    $0x80406c,%eax
  801c2c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801c32:	ff 45 fc             	incl   -0x4(%ebp)
  801c35:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801c39:	7e c4                	jle    801bff <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801c3b:	90                   	nop
  801c3c:	c9                   	leave  
  801c3d:	c3                   	ret    

00801c3e <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801c3e:	55                   	push   %ebp
  801c3f:	89 e5                	mov    %esp,%ebp
  801c41:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801c44:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801c4b:	eb 24                	jmp    801c71 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801c4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c50:	c1 e0 04             	shl    $0x4,%eax
  801c53:	05 6c 40 80 00       	add    $0x80406c,%eax
  801c58:	8b 00                	mov    (%eax),%eax
  801c5a:	83 ec 04             	sub    $0x4,%esp
  801c5d:	50                   	push   %eax
  801c5e:	ff 75 f4             	pushl  -0xc(%ebp)
  801c61:	68 d8 30 80 00       	push   $0x8030d8
  801c66:	e8 05 ea ff ff       	call   800670 <cprintf>
  801c6b:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801c6e:	ff 45 f4             	incl   -0xc(%ebp)
  801c71:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801c75:	7e d6                	jle    801c4d <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801c77:	90                   	nop
  801c78:	c9                   	leave  
  801c79:	c3                   	ret    

00801c7a <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801c7a:	55                   	push   %ebp
  801c7b:	89 e5                	mov    %esp,%ebp
  801c7d:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801c80:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c84:	75 07                	jne    801c8d <get_block_size+0x13>
			return 0;
  801c86:	b8 00 00 00 00       	mov    $0x0,%eax
  801c8b:	eb 1c                	jmp    801ca9 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c90:	83 e8 0a             	sub    $0xa,%eax
  801c93:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801c96:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c99:	8a 00                	mov    (%eax),%al
  801c9b:	0f b6 c0             	movzbl %al,%eax
  801c9e:	ba 01 00 00 00       	mov    $0x1,%edx
  801ca3:	88 c1                	mov    %al,%cl
  801ca5:	d3 e2                	shl    %cl,%edx
  801ca7:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801ca9:	c9                   	leave  
  801caa:	c3                   	ret    

00801cab <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801cab:	55                   	push   %ebp
  801cac:	89 e5                	mov    %esp,%ebp
  801cae:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801cb1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cb5:	75 0a                	jne    801cc1 <alloc_block+0x16>
			return NULL;
  801cb7:	b8 00 00 00 00       	mov    $0x0,%eax
  801cbc:	e9 b7 02 00 00       	jmp    801f78 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801cc1:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc4:	83 c0 0a             	add    $0xa,%eax
  801cc7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801cca:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801cd1:	eb 03                	jmp    801cd6 <alloc_block+0x2b>
		{
			target_level++;
  801cd3:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801cd6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd9:	ba 01 00 00 00       	mov    $0x1,%edx
  801cde:	88 c1                	mov    %al,%cl
  801ce0:	d3 e2                	shl    %cl,%edx
  801ce2:	89 d0                	mov    %edx,%eax
  801ce4:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801ce7:	72 ea                	jb     801cd3 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801ce9:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801ced:	7e 0a                	jle    801cf9 <alloc_block+0x4e>
			return NULL;
  801cef:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf4:	e9 7f 02 00 00       	jmp    801f78 <alloc_block+0x2cd>

		int current_level = target_level;
  801cf9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cfc:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801cff:	eb 03                	jmp    801d04 <alloc_block+0x59>
		{
			current_level++;
  801d01:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801d04:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801d08:	7f 11                	jg     801d1b <alloc_block+0x70>
  801d0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d0d:	c1 e0 04             	shl    $0x4,%eax
  801d10:	05 60 40 80 00       	add    $0x804060,%eax
  801d15:	8b 00                	mov    (%eax),%eax
  801d17:	85 c0                	test   %eax,%eax
  801d19:	74 e6                	je     801d01 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801d1b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801d1f:	0f 8e 94 00 00 00    	jle    801db9 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801d25:	e8 6a f8 ff ff       	call   801594 <create_buddy_space>
  801d2a:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801d2d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d31:	75 0a                	jne    801d3d <alloc_block+0x92>
				return NULL;
  801d33:	b8 00 00 00 00       	mov    $0x0,%eax
  801d38:	e9 3b 02 00 00       	jmp    801f78 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801d3d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d40:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801d43:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d46:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801d49:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d4c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801d50:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d54:	75 14                	jne    801d6a <alloc_block+0xbf>
  801d56:	83 ec 04             	sub    $0x4,%esp
  801d59:	68 e8 30 80 00       	push   $0x8030e8
  801d5e:	6a 5b                	push   $0x5b
  801d60:	68 0b 31 80 00       	push   $0x80310b
  801d65:	e8 e0 06 00 00       	call   80244a <_panic>
  801d6a:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801d70:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d73:	89 50 02             	mov    %edx,0x2(%eax)
  801d76:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d79:	8b 40 02             	mov    0x2(%eax),%eax
  801d7c:	85 c0                	test   %eax,%eax
  801d7e:	74 0d                	je     801d8d <alloc_block+0xe2>
  801d80:	a1 10 41 80 00       	mov    0x804110,%eax
  801d85:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d88:	89 50 06             	mov    %edx,0x6(%eax)
  801d8b:	eb 08                	jmp    801d95 <alloc_block+0xea>
  801d8d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d90:	a3 14 41 80 00       	mov    %eax,0x804114
  801d95:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d98:	a3 10 41 80 00       	mov    %eax,0x804110
  801d9d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801da0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801da7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801dac:	40                   	inc    %eax
  801dad:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  801db2:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801db9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dbc:	c1 e0 04             	shl    $0x4,%eax
  801dbf:	05 60 40 80 00       	add    $0x804060,%eax
  801dc4:	8b 00                	mov    (%eax),%eax
  801dc6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801dc9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801dcd:	75 14                	jne    801de3 <alloc_block+0x138>
  801dcf:	83 ec 04             	sub    $0x4,%esp
  801dd2:	68 23 31 80 00       	push   $0x803123
  801dd7:	6a 60                	push   $0x60
  801dd9:	68 0b 31 80 00       	push   $0x80310b
  801dde:	e8 67 06 00 00       	call   80244a <_panic>
  801de3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801de6:	8b 40 02             	mov    0x2(%eax),%eax
  801de9:	85 c0                	test   %eax,%eax
  801deb:	74 11                	je     801dfe <alloc_block+0x153>
  801ded:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801df0:	8b 40 02             	mov    0x2(%eax),%eax
  801df3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801df6:	8b 52 06             	mov    0x6(%edx),%edx
  801df9:	89 50 06             	mov    %edx,0x6(%eax)
  801dfc:	eb 14                	jmp    801e12 <alloc_block+0x167>
  801dfe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e01:	8b 40 06             	mov    0x6(%eax),%eax
  801e04:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e07:	c1 e2 04             	shl    $0x4,%edx
  801e0a:	81 c2 64 40 80 00    	add    $0x804064,%edx
  801e10:	89 02                	mov    %eax,(%edx)
  801e12:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e15:	8b 40 06             	mov    0x6(%eax),%eax
  801e18:	85 c0                	test   %eax,%eax
  801e1a:	74 11                	je     801e2d <alloc_block+0x182>
  801e1c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e1f:	8b 40 06             	mov    0x6(%eax),%eax
  801e22:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e25:	8b 52 02             	mov    0x2(%edx),%edx
  801e28:	89 50 02             	mov    %edx,0x2(%eax)
  801e2b:	eb 14                	jmp    801e41 <alloc_block+0x196>
  801e2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e30:	8b 40 02             	mov    0x2(%eax),%eax
  801e33:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e36:	c1 e2 04             	shl    $0x4,%edx
  801e39:	81 c2 60 40 80 00    	add    $0x804060,%edx
  801e3f:	89 02                	mov    %eax,(%edx)
  801e41:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e44:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801e4b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e4e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801e55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e58:	c1 e0 04             	shl    $0x4,%eax
  801e5b:	05 6c 40 80 00       	add    $0x80406c,%eax
  801e60:	8b 00                	mov    (%eax),%eax
  801e62:	8d 50 ff             	lea    -0x1(%eax),%edx
  801e65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e68:	c1 e0 04             	shl    $0x4,%eax
  801e6b:	05 6c 40 80 00       	add    $0x80406c,%eax
  801e70:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  801e72:	e9 de 00 00 00       	jmp    801f55 <alloc_block+0x2aa>
		{
			current_level--;
  801e77:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  801e7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e7d:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  801e80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e83:	ba 01 00 00 00       	mov    $0x1,%edx
  801e88:	88 c1                	mov    %al,%cl
  801e8a:	d3 e2                	shl    %cl,%edx
  801e8c:	89 d0                	mov    %edx,%eax
  801e8e:	89 c2                	mov    %eax,%edx
  801e90:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e93:	01 d0                	add    %edx,%eax
  801e95:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801e98:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e9b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  801e9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea1:	88 c2                	mov    %al,%dl
  801ea3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ea6:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  801ea8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eab:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  801eaf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eb2:	88 c2                	mov    %al,%dl
  801eb4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801eb7:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  801eb9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ebc:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  801ec0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801ec4:	75 14                	jne    801eda <alloc_block+0x22f>
  801ec6:	83 ec 04             	sub    $0x4,%esp
  801ec9:	68 e8 30 80 00       	push   $0x8030e8
  801ece:	6a 70                	push   $0x70
  801ed0:	68 0b 31 80 00       	push   $0x80310b
  801ed5:	e8 70 05 00 00       	call   80244a <_panic>
  801eda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801edd:	c1 e0 04             	shl    $0x4,%eax
  801ee0:	05 60 40 80 00       	add    $0x804060,%eax
  801ee5:	8b 10                	mov    (%eax),%edx
  801ee7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801eea:	89 50 02             	mov    %edx,0x2(%eax)
  801eed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ef0:	8b 40 02             	mov    0x2(%eax),%eax
  801ef3:	85 c0                	test   %eax,%eax
  801ef5:	74 15                	je     801f0c <alloc_block+0x261>
  801ef7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801efa:	c1 e0 04             	shl    $0x4,%eax
  801efd:	05 60 40 80 00       	add    $0x804060,%eax
  801f02:	8b 00                	mov    (%eax),%eax
  801f04:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801f07:	89 50 06             	mov    %edx,0x6(%eax)
  801f0a:	eb 11                	jmp    801f1d <alloc_block+0x272>
  801f0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f0f:	c1 e0 04             	shl    $0x4,%eax
  801f12:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  801f18:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f1b:	89 02                	mov    %eax,(%edx)
  801f1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f20:	c1 e0 04             	shl    $0x4,%eax
  801f23:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  801f29:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f2c:	89 02                	mov    %eax,(%edx)
  801f2e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f31:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801f38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f3b:	c1 e0 04             	shl    $0x4,%eax
  801f3e:	05 6c 40 80 00       	add    $0x80406c,%eax
  801f43:	8b 00                	mov    (%eax),%eax
  801f45:	8d 50 01             	lea    0x1(%eax),%edx
  801f48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f4b:	c1 e0 04             	shl    $0x4,%eax
  801f4e:	05 6c 40 80 00       	add    $0x80406c,%eax
  801f53:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  801f55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f58:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f5b:	0f 8f 16 ff ff ff    	jg     801e77 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  801f61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f64:	88 c2                	mov    %al,%dl
  801f66:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f69:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  801f6b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f6e:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  801f72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f75:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  801f78:	c9                   	leave  
  801f79:	c3                   	ret    

00801f7a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  801f7a:	55                   	push   %ebp
  801f7b:	89 e5                	mov    %esp,%ebp
  801f7d:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801f80:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801f84:	0f 84 6e 03 00 00    	je     8022f8 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801f8a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8d:	83 e8 0a             	sub    $0xa,%eax
  801f90:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  801f93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f96:	8a 40 01             	mov    0x1(%eax),%al
  801f99:	84 c0                	test   %al,%al
  801f9b:	0f 85 5a 03 00 00    	jne    8022fb <free_block+0x381>
			return;

		int current_level = block->level;
  801fa1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa4:	8a 00                	mov    (%eax),%al
  801fa6:	0f b6 c0             	movzbl %al,%eax
  801fa9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  801fac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801faf:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  801fb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fb6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  801fb9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fbc:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801fbf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fc2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801fc7:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  801fca:	e9 34 01 00 00       	jmp    802103 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  801fcf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fd2:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  801fd5:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  801fd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fdb:	ba 01 00 00 00       	mov    $0x1,%edx
  801fe0:	88 c1                	mov    %al,%cl
  801fe2:	d3 e2                	shl    %cl,%edx
  801fe4:	89 d0                	mov    %edx,%eax
  801fe6:	33 45 e0             	xor    -0x20(%ebp),%eax
  801fe9:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  801fec:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801fef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ff2:	01 d0                	add    %edx,%eax
  801ff4:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  801ff7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ffa:	05 00 10 00 00       	add    $0x1000,%eax
  801fff:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802002:	0f 86 07 01 00 00    	jbe    80210f <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802008:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80200b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  80200e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802011:	8a 40 01             	mov    0x1(%eax),%al
  802014:	84 c0                	test   %al,%al
  802016:	0f 84 f4 00 00 00    	je     802110 <free_block+0x196>
  80201c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80201f:	8a 00                	mov    (%eax),%al
  802021:	0f b6 c0             	movzbl %al,%eax
  802024:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802027:	0f 85 e3 00 00 00    	jne    802110 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  80202d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802031:	75 17                	jne    80204a <free_block+0xd0>
  802033:	83 ec 04             	sub    $0x4,%esp
  802036:	68 23 31 80 00       	push   $0x803123
  80203b:	68 9f 00 00 00       	push   $0x9f
  802040:	68 0b 31 80 00       	push   $0x80310b
  802045:	e8 00 04 00 00       	call   80244a <_panic>
  80204a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80204d:	8b 40 02             	mov    0x2(%eax),%eax
  802050:	85 c0                	test   %eax,%eax
  802052:	74 11                	je     802065 <free_block+0xeb>
  802054:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802057:	8b 40 02             	mov    0x2(%eax),%eax
  80205a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80205d:	8b 52 06             	mov    0x6(%edx),%edx
  802060:	89 50 06             	mov    %edx,0x6(%eax)
  802063:	eb 14                	jmp    802079 <free_block+0xff>
  802065:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802068:	8b 40 06             	mov    0x6(%eax),%eax
  80206b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80206e:	c1 e2 04             	shl    $0x4,%edx
  802071:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802077:	89 02                	mov    %eax,(%edx)
  802079:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80207c:	8b 40 06             	mov    0x6(%eax),%eax
  80207f:	85 c0                	test   %eax,%eax
  802081:	74 11                	je     802094 <free_block+0x11a>
  802083:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802086:	8b 40 06             	mov    0x6(%eax),%eax
  802089:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80208c:	8b 52 02             	mov    0x2(%edx),%edx
  80208f:	89 50 02             	mov    %edx,0x2(%eax)
  802092:	eb 14                	jmp    8020a8 <free_block+0x12e>
  802094:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802097:	8b 40 02             	mov    0x2(%eax),%eax
  80209a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80209d:	c1 e2 04             	shl    $0x4,%edx
  8020a0:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8020a6:	89 02                	mov    %eax,(%edx)
  8020a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020ab:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8020b2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020b5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8020bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020bf:	c1 e0 04             	shl    $0x4,%eax
  8020c2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8020c7:	8b 00                	mov    (%eax),%eax
  8020c9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8020cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020cf:	c1 e0 04             	shl    $0x4,%eax
  8020d2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8020d7:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8020d9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8020dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020df:	39 c2                	cmp    %eax,%edx
  8020e1:	73 06                	jae    8020e9 <free_block+0x16f>
				{
					block = buddy;
  8020e3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8020e9:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8020ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ef:	88 c2                	mov    %al,%dl
  8020f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f4:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8020f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8020fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802100:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802103:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802107:	0f 8e c2 fe ff ff    	jle    801fcf <free_block+0x55>
  80210d:	eb 01                	jmp    802110 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80210f:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802110:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802114:	0f 85 44 01 00 00    	jne    80225e <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  80211a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80211d:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802120:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802123:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802126:	80 f4 08             	xor    $0x8,%ah
  802129:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80212c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80212f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802132:	01 d0                	add    %edx,%eax
  802134:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802137:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80213a:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  80213d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802140:	8a 40 01             	mov    0x1(%eax),%al
  802143:	84 c0                	test   %al,%al
  802145:	0f 84 a9 00 00 00    	je     8021f4 <free_block+0x27a>
  80214b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80214e:	8a 00                	mov    (%eax),%al
  802150:	3c 0b                	cmp    $0xb,%al
  802152:	0f 85 9c 00 00 00    	jne    8021f4 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802158:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80215c:	75 17                	jne    802175 <free_block+0x1fb>
  80215e:	83 ec 04             	sub    $0x4,%esp
  802161:	68 23 31 80 00       	push   $0x803123
  802166:	68 bb 00 00 00       	push   $0xbb
  80216b:	68 0b 31 80 00       	push   $0x80310b
  802170:	e8 d5 02 00 00       	call   80244a <_panic>
  802175:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802178:	8b 40 02             	mov    0x2(%eax),%eax
  80217b:	85 c0                	test   %eax,%eax
  80217d:	74 11                	je     802190 <free_block+0x216>
  80217f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802182:	8b 40 02             	mov    0x2(%eax),%eax
  802185:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802188:	8b 52 06             	mov    0x6(%edx),%edx
  80218b:	89 50 06             	mov    %edx,0x6(%eax)
  80218e:	eb 0b                	jmp    80219b <free_block+0x221>
  802190:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802193:	8b 40 06             	mov    0x6(%eax),%eax
  802196:	a3 14 41 80 00       	mov    %eax,0x804114
  80219b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80219e:	8b 40 06             	mov    0x6(%eax),%eax
  8021a1:	85 c0                	test   %eax,%eax
  8021a3:	74 11                	je     8021b6 <free_block+0x23c>
  8021a5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021a8:	8b 40 06             	mov    0x6(%eax),%eax
  8021ab:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8021ae:	8b 52 02             	mov    0x2(%edx),%edx
  8021b1:	89 50 02             	mov    %edx,0x2(%eax)
  8021b4:	eb 0b                	jmp    8021c1 <free_block+0x247>
  8021b6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021b9:	8b 40 02             	mov    0x2(%eax),%eax
  8021bc:	a3 10 41 80 00       	mov    %eax,0x804110
  8021c1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021c4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8021cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021ce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8021d5:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8021da:	48                   	dec    %eax
  8021db:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8021e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021e3:	83 ec 0c             	sub    $0xc,%esp
  8021e6:	50                   	push   %eax
  8021e7:	e8 c2 f3 ff ff       	call   8015ae <delete_buddy_space>
  8021ec:	83 c4 10             	add    $0x10,%esp
  8021ef:	e9 08 01 00 00       	jmp    8022fc <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8021f4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8021f8:	75 17                	jne    802211 <free_block+0x297>
  8021fa:	83 ec 04             	sub    $0x4,%esp
  8021fd:	68 44 31 80 00       	push   $0x803144
  802202:	68 c0 00 00 00       	push   $0xc0
  802207:	68 0b 31 80 00       	push   $0x80310b
  80220c:	e8 39 02 00 00       	call   80244a <_panic>
  802211:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802217:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80221a:	89 50 06             	mov    %edx,0x6(%eax)
  80221d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802220:	8b 40 06             	mov    0x6(%eax),%eax
  802223:	85 c0                	test   %eax,%eax
  802225:	74 0d                	je     802234 <free_block+0x2ba>
  802227:	a1 14 41 80 00       	mov    0x804114,%eax
  80222c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80222f:	89 50 02             	mov    %edx,0x2(%eax)
  802232:	eb 08                	jmp    80223c <free_block+0x2c2>
  802234:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802237:	a3 10 41 80 00       	mov    %eax,0x804110
  80223c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80223f:	a3 14 41 80 00       	mov    %eax,0x804114
  802244:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802247:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80224e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802253:	40                   	inc    %eax
  802254:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802259:	e9 9e 00 00 00       	jmp    8022fc <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  80225e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802262:	75 17                	jne    80227b <free_block+0x301>
  802264:	83 ec 04             	sub    $0x4,%esp
  802267:	68 44 31 80 00       	push   $0x803144
  80226c:	68 c5 00 00 00       	push   $0xc5
  802271:	68 0b 31 80 00       	push   $0x80310b
  802276:	e8 cf 01 00 00       	call   80244a <_panic>
  80227b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80227e:	c1 e0 04             	shl    $0x4,%eax
  802281:	05 64 40 80 00       	add    $0x804064,%eax
  802286:	8b 10                	mov    (%eax),%edx
  802288:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80228b:	89 50 06             	mov    %edx,0x6(%eax)
  80228e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802291:	8b 40 06             	mov    0x6(%eax),%eax
  802294:	85 c0                	test   %eax,%eax
  802296:	74 15                	je     8022ad <free_block+0x333>
  802298:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80229b:	c1 e0 04             	shl    $0x4,%eax
  80229e:	05 64 40 80 00       	add    $0x804064,%eax
  8022a3:	8b 00                	mov    (%eax),%eax
  8022a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022a8:	89 50 02             	mov    %edx,0x2(%eax)
  8022ab:	eb 11                	jmp    8022be <free_block+0x344>
  8022ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022b0:	c1 e0 04             	shl    $0x4,%eax
  8022b3:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8022b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022bc:	89 02                	mov    %eax,(%edx)
  8022be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022c1:	c1 e0 04             	shl    $0x4,%eax
  8022c4:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8022ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022cd:	89 02                	mov    %eax,(%edx)
  8022cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022d2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8022d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022dc:	c1 e0 04             	shl    $0x4,%eax
  8022df:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022e4:	8b 00                	mov    (%eax),%eax
  8022e6:	8d 50 01             	lea    0x1(%eax),%edx
  8022e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022ec:	c1 e0 04             	shl    $0x4,%eax
  8022ef:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022f4:	89 10                	mov    %edx,(%eax)
  8022f6:	eb 04                	jmp    8022fc <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8022f8:	90                   	nop
  8022f9:	eb 01                	jmp    8022fc <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8022fb:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8022fc:	c9                   	leave  
  8022fd:	c3                   	ret    

008022fe <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8022fe:	55                   	push   %ebp
  8022ff:	89 e5                	mov    %esp,%ebp
  802301:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802304:	83 ec 04             	sub    $0x4,%esp
  802307:	68 68 31 80 00       	push   $0x803168
  80230c:	68 d6 00 00 00       	push   $0xd6
  802311:	68 0b 31 80 00       	push   $0x80310b
  802316:	e8 2f 01 00 00       	call   80244a <_panic>

0080231b <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  80231b:	55                   	push   %ebp
  80231c:	89 e5                	mov    %esp,%ebp
  80231e:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802321:	83 ec 04             	sub    $0x4,%esp
  802324:	68 8c 31 80 00       	push   $0x80318c
  802329:	6a 07                	push   $0x7
  80232b:	68 bb 31 80 00       	push   $0x8031bb
  802330:	e8 15 01 00 00       	call   80244a <_panic>

00802335 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802335:	55                   	push   %ebp
  802336:	89 e5                	mov    %esp,%ebp
  802338:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  80233b:	83 ec 04             	sub    $0x4,%esp
  80233e:	68 cc 31 80 00       	push   $0x8031cc
  802343:	6a 0b                	push   $0xb
  802345:	68 bb 31 80 00       	push   $0x8031bb
  80234a:	e8 fb 00 00 00       	call   80244a <_panic>

0080234f <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  80234f:	55                   	push   %ebp
  802350:	89 e5                	mov    %esp,%ebp
  802352:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802355:	83 ec 04             	sub    $0x4,%esp
  802358:	68 f8 31 80 00       	push   $0x8031f8
  80235d:	6a 10                	push   $0x10
  80235f:	68 bb 31 80 00       	push   $0x8031bb
  802364:	e8 e1 00 00 00       	call   80244a <_panic>

00802369 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802369:	55                   	push   %ebp
  80236a:	89 e5                	mov    %esp,%ebp
  80236c:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  80236f:	83 ec 04             	sub    $0x4,%esp
  802372:	68 28 32 80 00       	push   $0x803228
  802377:	6a 15                	push   $0x15
  802379:	68 bb 31 80 00       	push   $0x8031bb
  80237e:	e8 c7 00 00 00       	call   80244a <_panic>

00802383 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802383:	55                   	push   %ebp
  802384:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802386:	8b 45 08             	mov    0x8(%ebp),%eax
  802389:	8b 40 10             	mov    0x10(%eax),%eax
}
  80238c:	5d                   	pop    %ebp
  80238d:	c3                   	ret    

0080238e <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  80238e:	55                   	push   %ebp
  80238f:	89 e5                	mov    %esp,%ebp
  802391:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802394:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802398:	74 1c                	je     8023b6 <init_uspinlock+0x28>
  80239a:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  80239e:	74 16                	je     8023b6 <init_uspinlock+0x28>
  8023a0:	68 58 32 80 00       	push   $0x803258
  8023a5:	68 77 32 80 00       	push   $0x803277
  8023aa:	6a 15                	push   $0x15
  8023ac:	68 8c 32 80 00       	push   $0x80328c
  8023b1:	e8 94 00 00 00       	call   80244a <_panic>
	strcpy(lk->name, name);
  8023b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b9:	83 c0 04             	add    $0x4,%eax
  8023bc:	83 ec 08             	sub    $0x8,%esp
  8023bf:	ff 75 0c             	pushl  0xc(%ebp)
  8023c2:	50                   	push   %eax
  8023c3:	e8 d0 e9 ff ff       	call   800d98 <strcpy>
  8023c8:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  8023cb:	b8 01 00 00 00       	mov    $0x1,%eax
  8023d0:	2b 45 10             	sub    0x10(%ebp),%eax
  8023d3:	89 c2                	mov    %eax,%edx
  8023d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d8:	89 10                	mov    %edx,(%eax)
}
  8023da:	90                   	nop
  8023db:	c9                   	leave  
  8023dc:	c3                   	ret    

008023dd <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  8023dd:	55                   	push   %ebp
  8023de:	89 e5                	mov    %esp,%ebp
  8023e0:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  8023e3:	90                   	nop
  8023e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e7:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8023ea:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  8023f1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8023f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023f7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8023fa:	f0 87 02             	lock xchg %eax,(%edx)
  8023fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802400:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802403:	85 c0                	test   %eax,%eax
  802405:	75 dd                	jne    8023e4 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802407:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  80240c:	90                   	nop
  80240d:	c9                   	leave  
  80240e:	c3                   	ret    

0080240f <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  80240f:	55                   	push   %ebp
  802410:	89 e5                	mov    %esp,%ebp
  802412:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802415:	8b 45 08             	mov    0x8(%ebp),%eax
  802418:	8b 00                	mov    (%eax),%eax
  80241a:	85 c0                	test   %eax,%eax
  80241c:	75 18                	jne    802436 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  80241e:	8b 45 08             	mov    0x8(%ebp),%eax
  802421:	83 c0 04             	add    $0x4,%eax
  802424:	50                   	push   %eax
  802425:	68 9c 32 80 00       	push   $0x80329c
  80242a:	6a 30                	push   $0x30
  80242c:	68 8c 32 80 00       	push   $0x80328c
  802431:	e8 14 00 00 00       	call   80244a <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802436:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  80243b:	8b 45 08             	mov    0x8(%ebp),%eax
  80243e:	8b 55 08             	mov    0x8(%ebp),%edx
  802441:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802447:	90                   	nop
  802448:	c9                   	leave  
  802449:	c3                   	ret    

0080244a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80244a:	55                   	push   %ebp
  80244b:	89 e5                	mov    %esp,%ebp
  80244d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802450:	8d 45 10             	lea    0x10(%ebp),%eax
  802453:	83 c0 04             	add    $0x4,%eax
  802456:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802459:	a1 2c 41 80 00       	mov    0x80412c,%eax
  80245e:	85 c0                	test   %eax,%eax
  802460:	74 16                	je     802478 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802462:	a1 2c 41 80 00       	mov    0x80412c,%eax
  802467:	83 ec 08             	sub    $0x8,%esp
  80246a:	50                   	push   %eax
  80246b:	68 bc 32 80 00       	push   $0x8032bc
  802470:	e8 fb e1 ff ff       	call   800670 <cprintf>
  802475:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802478:	a1 04 40 80 00       	mov    0x804004,%eax
  80247d:	83 ec 0c             	sub    $0xc,%esp
  802480:	ff 75 0c             	pushl  0xc(%ebp)
  802483:	ff 75 08             	pushl  0x8(%ebp)
  802486:	50                   	push   %eax
  802487:	68 c4 32 80 00       	push   $0x8032c4
  80248c:	6a 74                	push   $0x74
  80248e:	e8 0a e2 ff ff       	call   80069d <cprintf_colored>
  802493:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802496:	8b 45 10             	mov    0x10(%ebp),%eax
  802499:	83 ec 08             	sub    $0x8,%esp
  80249c:	ff 75 f4             	pushl  -0xc(%ebp)
  80249f:	50                   	push   %eax
  8024a0:	e8 5c e1 ff ff       	call   800601 <vcprintf>
  8024a5:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8024a8:	83 ec 08             	sub    $0x8,%esp
  8024ab:	6a 00                	push   $0x0
  8024ad:	68 ec 32 80 00       	push   $0x8032ec
  8024b2:	e8 4a e1 ff ff       	call   800601 <vcprintf>
  8024b7:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8024ba:	e8 c3 e0 ff ff       	call   800582 <exit>

	// should not return here
	while (1) ;
  8024bf:	eb fe                	jmp    8024bf <_panic+0x75>

008024c1 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8024c1:	55                   	push   %ebp
  8024c2:	89 e5                	mov    %esp,%ebp
  8024c4:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8024c7:	a1 20 40 80 00       	mov    0x804020,%eax
  8024cc:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8024d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024d5:	39 c2                	cmp    %eax,%edx
  8024d7:	74 14                	je     8024ed <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8024d9:	83 ec 04             	sub    $0x4,%esp
  8024dc:	68 f0 32 80 00       	push   $0x8032f0
  8024e1:	6a 26                	push   $0x26
  8024e3:	68 3c 33 80 00       	push   $0x80333c
  8024e8:	e8 5d ff ff ff       	call   80244a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8024ed:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8024f4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8024fb:	e9 c5 00 00 00       	jmp    8025c5 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802500:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802503:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80250a:	8b 45 08             	mov    0x8(%ebp),%eax
  80250d:	01 d0                	add    %edx,%eax
  80250f:	8b 00                	mov    (%eax),%eax
  802511:	85 c0                	test   %eax,%eax
  802513:	75 08                	jne    80251d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802515:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802518:	e9 a5 00 00 00       	jmp    8025c2 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80251d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802524:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80252b:	eb 69                	jmp    802596 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80252d:	a1 20 40 80 00       	mov    0x804020,%eax
  802532:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802538:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80253b:	89 d0                	mov    %edx,%eax
  80253d:	01 c0                	add    %eax,%eax
  80253f:	01 d0                	add    %edx,%eax
  802541:	c1 e0 03             	shl    $0x3,%eax
  802544:	01 c8                	add    %ecx,%eax
  802546:	8a 40 04             	mov    0x4(%eax),%al
  802549:	84 c0                	test   %al,%al
  80254b:	75 46                	jne    802593 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80254d:	a1 20 40 80 00       	mov    0x804020,%eax
  802552:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802558:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80255b:	89 d0                	mov    %edx,%eax
  80255d:	01 c0                	add    %eax,%eax
  80255f:	01 d0                	add    %edx,%eax
  802561:	c1 e0 03             	shl    $0x3,%eax
  802564:	01 c8                	add    %ecx,%eax
  802566:	8b 00                	mov    (%eax),%eax
  802568:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80256b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80256e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802573:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802575:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802578:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80257f:	8b 45 08             	mov    0x8(%ebp),%eax
  802582:	01 c8                	add    %ecx,%eax
  802584:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802586:	39 c2                	cmp    %eax,%edx
  802588:	75 09                	jne    802593 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80258a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802591:	eb 15                	jmp    8025a8 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802593:	ff 45 e8             	incl   -0x18(%ebp)
  802596:	a1 20 40 80 00       	mov    0x804020,%eax
  80259b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8025a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025a4:	39 c2                	cmp    %eax,%edx
  8025a6:	77 85                	ja     80252d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8025a8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8025ac:	75 14                	jne    8025c2 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8025ae:	83 ec 04             	sub    $0x4,%esp
  8025b1:	68 48 33 80 00       	push   $0x803348
  8025b6:	6a 3a                	push   $0x3a
  8025b8:	68 3c 33 80 00       	push   $0x80333c
  8025bd:	e8 88 fe ff ff       	call   80244a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8025c2:	ff 45 f0             	incl   -0x10(%ebp)
  8025c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025c8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8025cb:	0f 8c 2f ff ff ff    	jl     802500 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8025d1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8025d8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8025df:	eb 26                	jmp    802607 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8025e1:	a1 20 40 80 00       	mov    0x804020,%eax
  8025e6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8025ec:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8025ef:	89 d0                	mov    %edx,%eax
  8025f1:	01 c0                	add    %eax,%eax
  8025f3:	01 d0                	add    %edx,%eax
  8025f5:	c1 e0 03             	shl    $0x3,%eax
  8025f8:	01 c8                	add    %ecx,%eax
  8025fa:	8a 40 04             	mov    0x4(%eax),%al
  8025fd:	3c 01                	cmp    $0x1,%al
  8025ff:	75 03                	jne    802604 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802601:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802604:	ff 45 e0             	incl   -0x20(%ebp)
  802607:	a1 20 40 80 00       	mov    0x804020,%eax
  80260c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802612:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802615:	39 c2                	cmp    %eax,%edx
  802617:	77 c8                	ja     8025e1 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802619:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80261c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80261f:	74 14                	je     802635 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802621:	83 ec 04             	sub    $0x4,%esp
  802624:	68 9c 33 80 00       	push   $0x80339c
  802629:	6a 44                	push   $0x44
  80262b:	68 3c 33 80 00       	push   $0x80333c
  802630:	e8 15 fe ff ff       	call   80244a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802635:	90                   	nop
  802636:	c9                   	leave  
  802637:	c3                   	ret    

00802638 <__udivdi3>:
  802638:	55                   	push   %ebp
  802639:	57                   	push   %edi
  80263a:	56                   	push   %esi
  80263b:	53                   	push   %ebx
  80263c:	83 ec 1c             	sub    $0x1c,%esp
  80263f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802643:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802647:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80264b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80264f:	89 ca                	mov    %ecx,%edx
  802651:	89 f8                	mov    %edi,%eax
  802653:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802657:	85 f6                	test   %esi,%esi
  802659:	75 2d                	jne    802688 <__udivdi3+0x50>
  80265b:	39 cf                	cmp    %ecx,%edi
  80265d:	77 65                	ja     8026c4 <__udivdi3+0x8c>
  80265f:	89 fd                	mov    %edi,%ebp
  802661:	85 ff                	test   %edi,%edi
  802663:	75 0b                	jne    802670 <__udivdi3+0x38>
  802665:	b8 01 00 00 00       	mov    $0x1,%eax
  80266a:	31 d2                	xor    %edx,%edx
  80266c:	f7 f7                	div    %edi
  80266e:	89 c5                	mov    %eax,%ebp
  802670:	31 d2                	xor    %edx,%edx
  802672:	89 c8                	mov    %ecx,%eax
  802674:	f7 f5                	div    %ebp
  802676:	89 c1                	mov    %eax,%ecx
  802678:	89 d8                	mov    %ebx,%eax
  80267a:	f7 f5                	div    %ebp
  80267c:	89 cf                	mov    %ecx,%edi
  80267e:	89 fa                	mov    %edi,%edx
  802680:	83 c4 1c             	add    $0x1c,%esp
  802683:	5b                   	pop    %ebx
  802684:	5e                   	pop    %esi
  802685:	5f                   	pop    %edi
  802686:	5d                   	pop    %ebp
  802687:	c3                   	ret    
  802688:	39 ce                	cmp    %ecx,%esi
  80268a:	77 28                	ja     8026b4 <__udivdi3+0x7c>
  80268c:	0f bd fe             	bsr    %esi,%edi
  80268f:	83 f7 1f             	xor    $0x1f,%edi
  802692:	75 40                	jne    8026d4 <__udivdi3+0x9c>
  802694:	39 ce                	cmp    %ecx,%esi
  802696:	72 0a                	jb     8026a2 <__udivdi3+0x6a>
  802698:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80269c:	0f 87 9e 00 00 00    	ja     802740 <__udivdi3+0x108>
  8026a2:	b8 01 00 00 00       	mov    $0x1,%eax
  8026a7:	89 fa                	mov    %edi,%edx
  8026a9:	83 c4 1c             	add    $0x1c,%esp
  8026ac:	5b                   	pop    %ebx
  8026ad:	5e                   	pop    %esi
  8026ae:	5f                   	pop    %edi
  8026af:	5d                   	pop    %ebp
  8026b0:	c3                   	ret    
  8026b1:	8d 76 00             	lea    0x0(%esi),%esi
  8026b4:	31 ff                	xor    %edi,%edi
  8026b6:	31 c0                	xor    %eax,%eax
  8026b8:	89 fa                	mov    %edi,%edx
  8026ba:	83 c4 1c             	add    $0x1c,%esp
  8026bd:	5b                   	pop    %ebx
  8026be:	5e                   	pop    %esi
  8026bf:	5f                   	pop    %edi
  8026c0:	5d                   	pop    %ebp
  8026c1:	c3                   	ret    
  8026c2:	66 90                	xchg   %ax,%ax
  8026c4:	89 d8                	mov    %ebx,%eax
  8026c6:	f7 f7                	div    %edi
  8026c8:	31 ff                	xor    %edi,%edi
  8026ca:	89 fa                	mov    %edi,%edx
  8026cc:	83 c4 1c             	add    $0x1c,%esp
  8026cf:	5b                   	pop    %ebx
  8026d0:	5e                   	pop    %esi
  8026d1:	5f                   	pop    %edi
  8026d2:	5d                   	pop    %ebp
  8026d3:	c3                   	ret    
  8026d4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8026d9:	89 eb                	mov    %ebp,%ebx
  8026db:	29 fb                	sub    %edi,%ebx
  8026dd:	89 f9                	mov    %edi,%ecx
  8026df:	d3 e6                	shl    %cl,%esi
  8026e1:	89 c5                	mov    %eax,%ebp
  8026e3:	88 d9                	mov    %bl,%cl
  8026e5:	d3 ed                	shr    %cl,%ebp
  8026e7:	89 e9                	mov    %ebp,%ecx
  8026e9:	09 f1                	or     %esi,%ecx
  8026eb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8026ef:	89 f9                	mov    %edi,%ecx
  8026f1:	d3 e0                	shl    %cl,%eax
  8026f3:	89 c5                	mov    %eax,%ebp
  8026f5:	89 d6                	mov    %edx,%esi
  8026f7:	88 d9                	mov    %bl,%cl
  8026f9:	d3 ee                	shr    %cl,%esi
  8026fb:	89 f9                	mov    %edi,%ecx
  8026fd:	d3 e2                	shl    %cl,%edx
  8026ff:	8b 44 24 08          	mov    0x8(%esp),%eax
  802703:	88 d9                	mov    %bl,%cl
  802705:	d3 e8                	shr    %cl,%eax
  802707:	09 c2                	or     %eax,%edx
  802709:	89 d0                	mov    %edx,%eax
  80270b:	89 f2                	mov    %esi,%edx
  80270d:	f7 74 24 0c          	divl   0xc(%esp)
  802711:	89 d6                	mov    %edx,%esi
  802713:	89 c3                	mov    %eax,%ebx
  802715:	f7 e5                	mul    %ebp
  802717:	39 d6                	cmp    %edx,%esi
  802719:	72 19                	jb     802734 <__udivdi3+0xfc>
  80271b:	74 0b                	je     802728 <__udivdi3+0xf0>
  80271d:	89 d8                	mov    %ebx,%eax
  80271f:	31 ff                	xor    %edi,%edi
  802721:	e9 58 ff ff ff       	jmp    80267e <__udivdi3+0x46>
  802726:	66 90                	xchg   %ax,%ax
  802728:	8b 54 24 08          	mov    0x8(%esp),%edx
  80272c:	89 f9                	mov    %edi,%ecx
  80272e:	d3 e2                	shl    %cl,%edx
  802730:	39 c2                	cmp    %eax,%edx
  802732:	73 e9                	jae    80271d <__udivdi3+0xe5>
  802734:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802737:	31 ff                	xor    %edi,%edi
  802739:	e9 40 ff ff ff       	jmp    80267e <__udivdi3+0x46>
  80273e:	66 90                	xchg   %ax,%ax
  802740:	31 c0                	xor    %eax,%eax
  802742:	e9 37 ff ff ff       	jmp    80267e <__udivdi3+0x46>
  802747:	90                   	nop

00802748 <__umoddi3>:
  802748:	55                   	push   %ebp
  802749:	57                   	push   %edi
  80274a:	56                   	push   %esi
  80274b:	53                   	push   %ebx
  80274c:	83 ec 1c             	sub    $0x1c,%esp
  80274f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802753:	8b 74 24 34          	mov    0x34(%esp),%esi
  802757:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80275b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80275f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802763:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802767:	89 f3                	mov    %esi,%ebx
  802769:	89 fa                	mov    %edi,%edx
  80276b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80276f:	89 34 24             	mov    %esi,(%esp)
  802772:	85 c0                	test   %eax,%eax
  802774:	75 1a                	jne    802790 <__umoddi3+0x48>
  802776:	39 f7                	cmp    %esi,%edi
  802778:	0f 86 a2 00 00 00    	jbe    802820 <__umoddi3+0xd8>
  80277e:	89 c8                	mov    %ecx,%eax
  802780:	89 f2                	mov    %esi,%edx
  802782:	f7 f7                	div    %edi
  802784:	89 d0                	mov    %edx,%eax
  802786:	31 d2                	xor    %edx,%edx
  802788:	83 c4 1c             	add    $0x1c,%esp
  80278b:	5b                   	pop    %ebx
  80278c:	5e                   	pop    %esi
  80278d:	5f                   	pop    %edi
  80278e:	5d                   	pop    %ebp
  80278f:	c3                   	ret    
  802790:	39 f0                	cmp    %esi,%eax
  802792:	0f 87 ac 00 00 00    	ja     802844 <__umoddi3+0xfc>
  802798:	0f bd e8             	bsr    %eax,%ebp
  80279b:	83 f5 1f             	xor    $0x1f,%ebp
  80279e:	0f 84 ac 00 00 00    	je     802850 <__umoddi3+0x108>
  8027a4:	bf 20 00 00 00       	mov    $0x20,%edi
  8027a9:	29 ef                	sub    %ebp,%edi
  8027ab:	89 fe                	mov    %edi,%esi
  8027ad:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8027b1:	89 e9                	mov    %ebp,%ecx
  8027b3:	d3 e0                	shl    %cl,%eax
  8027b5:	89 d7                	mov    %edx,%edi
  8027b7:	89 f1                	mov    %esi,%ecx
  8027b9:	d3 ef                	shr    %cl,%edi
  8027bb:	09 c7                	or     %eax,%edi
  8027bd:	89 e9                	mov    %ebp,%ecx
  8027bf:	d3 e2                	shl    %cl,%edx
  8027c1:	89 14 24             	mov    %edx,(%esp)
  8027c4:	89 d8                	mov    %ebx,%eax
  8027c6:	d3 e0                	shl    %cl,%eax
  8027c8:	89 c2                	mov    %eax,%edx
  8027ca:	8b 44 24 08          	mov    0x8(%esp),%eax
  8027ce:	d3 e0                	shl    %cl,%eax
  8027d0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8027d4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8027d8:	89 f1                	mov    %esi,%ecx
  8027da:	d3 e8                	shr    %cl,%eax
  8027dc:	09 d0                	or     %edx,%eax
  8027de:	d3 eb                	shr    %cl,%ebx
  8027e0:	89 da                	mov    %ebx,%edx
  8027e2:	f7 f7                	div    %edi
  8027e4:	89 d3                	mov    %edx,%ebx
  8027e6:	f7 24 24             	mull   (%esp)
  8027e9:	89 c6                	mov    %eax,%esi
  8027eb:	89 d1                	mov    %edx,%ecx
  8027ed:	39 d3                	cmp    %edx,%ebx
  8027ef:	0f 82 87 00 00 00    	jb     80287c <__umoddi3+0x134>
  8027f5:	0f 84 91 00 00 00    	je     80288c <__umoddi3+0x144>
  8027fb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8027ff:	29 f2                	sub    %esi,%edx
  802801:	19 cb                	sbb    %ecx,%ebx
  802803:	89 d8                	mov    %ebx,%eax
  802805:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802809:	d3 e0                	shl    %cl,%eax
  80280b:	89 e9                	mov    %ebp,%ecx
  80280d:	d3 ea                	shr    %cl,%edx
  80280f:	09 d0                	or     %edx,%eax
  802811:	89 e9                	mov    %ebp,%ecx
  802813:	d3 eb                	shr    %cl,%ebx
  802815:	89 da                	mov    %ebx,%edx
  802817:	83 c4 1c             	add    $0x1c,%esp
  80281a:	5b                   	pop    %ebx
  80281b:	5e                   	pop    %esi
  80281c:	5f                   	pop    %edi
  80281d:	5d                   	pop    %ebp
  80281e:	c3                   	ret    
  80281f:	90                   	nop
  802820:	89 fd                	mov    %edi,%ebp
  802822:	85 ff                	test   %edi,%edi
  802824:	75 0b                	jne    802831 <__umoddi3+0xe9>
  802826:	b8 01 00 00 00       	mov    $0x1,%eax
  80282b:	31 d2                	xor    %edx,%edx
  80282d:	f7 f7                	div    %edi
  80282f:	89 c5                	mov    %eax,%ebp
  802831:	89 f0                	mov    %esi,%eax
  802833:	31 d2                	xor    %edx,%edx
  802835:	f7 f5                	div    %ebp
  802837:	89 c8                	mov    %ecx,%eax
  802839:	f7 f5                	div    %ebp
  80283b:	89 d0                	mov    %edx,%eax
  80283d:	e9 44 ff ff ff       	jmp    802786 <__umoddi3+0x3e>
  802842:	66 90                	xchg   %ax,%ax
  802844:	89 c8                	mov    %ecx,%eax
  802846:	89 f2                	mov    %esi,%edx
  802848:	83 c4 1c             	add    $0x1c,%esp
  80284b:	5b                   	pop    %ebx
  80284c:	5e                   	pop    %esi
  80284d:	5f                   	pop    %edi
  80284e:	5d                   	pop    %ebp
  80284f:	c3                   	ret    
  802850:	3b 04 24             	cmp    (%esp),%eax
  802853:	72 06                	jb     80285b <__umoddi3+0x113>
  802855:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802859:	77 0f                	ja     80286a <__umoddi3+0x122>
  80285b:	89 f2                	mov    %esi,%edx
  80285d:	29 f9                	sub    %edi,%ecx
  80285f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802863:	89 14 24             	mov    %edx,(%esp)
  802866:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80286a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80286e:	8b 14 24             	mov    (%esp),%edx
  802871:	83 c4 1c             	add    $0x1c,%esp
  802874:	5b                   	pop    %ebx
  802875:	5e                   	pop    %esi
  802876:	5f                   	pop    %edi
  802877:	5d                   	pop    %ebp
  802878:	c3                   	ret    
  802879:	8d 76 00             	lea    0x0(%esi),%esi
  80287c:	2b 04 24             	sub    (%esp),%eax
  80287f:	19 fa                	sbb    %edi,%edx
  802881:	89 d1                	mov    %edx,%ecx
  802883:	89 c6                	mov    %eax,%esi
  802885:	e9 71 ff ff ff       	jmp    8027fb <__umoddi3+0xb3>
  80288a:	66 90                	xchg   %ax,%ax
  80288c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802890:	72 ea                	jb     80287c <__umoddi3+0x134>
  802892:	89 d9                	mov    %ebx,%ecx
  802894:	e9 62 ff ff ff       	jmp    8027fb <__umoddi3+0xb3>
