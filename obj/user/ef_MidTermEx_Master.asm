
obj/user/ef_MidTermEx_Master:     file format elf32-i386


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
  800031:	e8 87 02 00 00       	call   8002bd <libmain>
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
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 9c 00 00 00    	sub    $0x9c,%esp
	/*[1] CREATE SHARED VARIABLE & INITIALIZE IT*/
	int *X = smalloc("X", sizeof(int) , 1) ;
  800044:	83 ec 04             	sub    $0x4,%esp
  800047:	6a 01                	push   $0x1
  800049:	6a 04                	push   $0x4
  80004b:	68 a0 27 80 00       	push   $0x8027a0
  800050:	e8 52 17 00 00       	call   8017a7 <smalloc>
  800055:	83 c4 10             	add    $0x10,%esp
  800058:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	*X = 5 ;
  80005b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80005e:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	//cprintf("Do you want to use semaphore (y/n)? ") ;
	//char select = getchar() ;
	char select = 'y';
  800064:	c6 45 e3 79          	movb   $0x79,-0x1d(%ebp)
	//cputchar(select);
	//cputchar('\n');

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *useSem = smalloc("useSem", sizeof(int) , 0) ;
  800068:	83 ec 04             	sub    $0x4,%esp
  80006b:	6a 00                	push   $0x0
  80006d:	6a 04                	push   $0x4
  80006f:	68 a2 27 80 00       	push   $0x8027a2
  800074:	e8 2e 17 00 00       	call   8017a7 <smalloc>
  800079:	83 c4 10             	add    $0x10,%esp
  80007c:	89 45 dc             	mov    %eax,-0x24(%ebp)
	*useSem = 0 ;
  80007f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800082:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	if (select == 'Y' || select == 'y')
  800088:	80 7d e3 59          	cmpb   $0x59,-0x1d(%ebp)
  80008c:	74 06                	je     800094 <_main+0x5c>
  80008e:	80 7d e3 79          	cmpb   $0x79,-0x1d(%ebp)
  800092:	75 09                	jne    80009d <_main+0x65>
		*useSem = 1 ;
  800094:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800097:	c7 00 01 00 00 00    	movl   $0x1,(%eax)

	struct semaphore T, finished, finishedCountMutex ;
	int *numOfFinished ;
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  80009d:	83 ec 04             	sub    $0x4,%esp
  8000a0:	6a 01                	push   $0x1
  8000a2:	6a 04                	push   $0x4
  8000a4:	68 a9 27 80 00       	push   $0x8027a9
  8000a9:	e8 f9 16 00 00       	call   8017a7 <smalloc>
  8000ae:	83 c4 10             	add    $0x10,%esp
  8000b1:	89 45 d8             	mov    %eax,-0x28(%ebp)
	*numOfFinished = 0 ;
  8000b4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8000b7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	if (*useSem == 1)
  8000bd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8000c0:	8b 00                	mov    (%eax),%eax
  8000c2:	83 f8 01             	cmp    $0x1,%eax
  8000c5:	75 42                	jne    800109 <_main+0xd1>
	{
		T = create_semaphore("T", 0);
  8000c7:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  8000ca:	83 ec 04             	sub    $0x4,%esp
  8000cd:	6a 00                	push   $0x0
  8000cf:	68 b7 27 80 00       	push   $0x8027b7
  8000d4:	50                   	push   %eax
  8000d5:	e8 d8 23 00 00       	call   8024b2 <create_semaphore>
  8000da:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  8000dd:	8d 45 c0             	lea    -0x40(%ebp),%eax
  8000e0:	83 ec 04             	sub    $0x4,%esp
  8000e3:	6a 00                	push   $0x0
  8000e5:	68 b9 27 80 00       	push   $0x8027b9
  8000ea:	50                   	push   %eax
  8000eb:	e8 c2 23 00 00       	call   8024b2 <create_semaphore>
  8000f0:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  8000f3:	8d 45 bc             	lea    -0x44(%ebp),%eax
  8000f6:	83 ec 04             	sub    $0x4,%esp
  8000f9:	6a 01                	push   $0x1
  8000fb:	68 c2 27 80 00       	push   $0x8027c2
  800100:	50                   	push   %eax
  800101:	e8 ac 23 00 00       	call   8024b2 <create_semaphore>
  800106:	83 c4 0c             	add    $0xc,%esp
	}

	/*[4] CREATE AND RUN ProcessA & ProcessB*/

	//Create the 2 processes
	int32 envIdProcessA = sys_create_env("midterm_a", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), 50);
  800109:	a1 20 40 80 00       	mov    0x804020,%eax
  80010e:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800114:	a1 20 40 80 00       	mov    0x804020,%eax
  800119:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80011f:	6a 32                	push   $0x32
  800121:	52                   	push   %edx
  800122:	50                   	push   %eax
  800123:	68 d5 27 80 00       	push   $0x8027d5
  800128:	e8 60 19 00 00       	call   801a8d <sys_create_env>
  80012d:	83 c4 10             	add    $0x10,%esp
  800130:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	int32 envIdProcessB = sys_create_env("midterm_b", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), 50);
  800133:	a1 20 40 80 00       	mov    0x804020,%eax
  800138:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80013e:	a1 20 40 80 00       	mov    0x804020,%eax
  800143:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800149:	6a 32                	push   $0x32
  80014b:	52                   	push   %edx
  80014c:	50                   	push   %eax
  80014d:	68 df 27 80 00       	push   $0x8027df
  800152:	e8 36 19 00 00       	call   801a8d <sys_create_env>
  800157:	83 c4 10             	add    $0x10,%esp
  80015a:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (envIdProcessA == E_ENV_CREATION_ERROR || envIdProcessB == E_ENV_CREATION_ERROR)
  80015d:	83 7d d4 ee          	cmpl   $0xffffffee,-0x2c(%ebp)
  800161:	74 06                	je     800169 <_main+0x131>
  800163:	83 7d d0 ee          	cmpl   $0xffffffee,-0x30(%ebp)
  800167:	75 14                	jne    80017d <_main+0x145>
		panic("NO AVAILABLE ENVs...");
  800169:	83 ec 04             	sub    $0x4,%esp
  80016c:	68 e9 27 80 00       	push   $0x8027e9
  800171:	6a 2b                	push   $0x2b
  800173:	68 fe 27 80 00       	push   $0x8027fe
  800178:	e8 bc 03 00 00       	call   800539 <_panic>

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  80017d:	83 ec 0c             	sub    $0xc,%esp
  800180:	ff 75 d4             	pushl  -0x2c(%ebp)
  800183:	e8 23 19 00 00       	call   801aab <sys_run_env>
  800188:	83 c4 10             	add    $0x10,%esp
	//env_sleep(10000);
	sys_run_env(envIdProcessB);
  80018b:	83 ec 0c             	sub    $0xc,%esp
  80018e:	ff 75 d0             	pushl  -0x30(%ebp)
  800191:	e8 15 19 00 00       	call   801aab <sys_run_env>
  800196:	83 c4 10             	add    $0x10,%esp

	/*[5] BUSY-WAIT TILL FINISHING BOTH PROCESSES*/
	if (*useSem == 1)
  800199:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80019c:	8b 00                	mov    (%eax),%eax
  80019e:	83 f8 01             	cmp    $0x1,%eax
  8001a1:	75 1e                	jne    8001c1 <_main+0x189>
	{
		wait_semaphore(finished);
  8001a3:	83 ec 0c             	sub    $0xc,%esp
  8001a6:	ff 75 c0             	pushl  -0x40(%ebp)
  8001a9:	e8 38 23 00 00       	call   8024e6 <wait_semaphore>
  8001ae:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  8001b1:	83 ec 0c             	sub    $0xc,%esp
  8001b4:	ff 75 c0             	pushl  -0x40(%ebp)
  8001b7:	e8 2a 23 00 00       	call   8024e6 <wait_semaphore>
  8001bc:	83 c4 10             	add    $0x10,%esp
  8001bf:	eb 0b                	jmp    8001cc <_main+0x194>
	}
	else
	{
		while (*numOfFinished != 2) ;
  8001c1:	90                   	nop
  8001c2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c5:	8b 00                	mov    (%eax),%eax
  8001c7:	83 f8 02             	cmp    $0x2,%eax
  8001ca:	75 f6                	jne    8001c2 <_main+0x18a>
	}

	/*[6] PRINT X*/
	atomic_cprintf("Final value of X = %d\n", *X);
  8001cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001cf:	8b 00                	mov    (%eax),%eax
  8001d1:	83 ec 08             	sub    $0x8,%esp
  8001d4:	50                   	push   %eax
  8001d5:	68 19 28 80 00       	push   $0x802819
  8001da:	e8 9a 06 00 00       	call   800879 <atomic_cprintf>
  8001df:	83 c4 10             	add    $0x10,%esp

	//ensure that X has the expected value (=11)
	if (*X != 11)
  8001e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e5:	8b 00                	mov    (%eax),%eax
  8001e7:	83 f8 0b             	cmp    $0xb,%eax
  8001ea:	74 14                	je     800200 <_main+0x1c8>
		panic("Final value of X is not correct. Semaphore and/or shared variables are not working correctly\n");
  8001ec:	83 ec 04             	sub    $0x4,%esp
  8001ef:	68 30 28 80 00       	push   $0x802830
  8001f4:	6a 42                	push   $0x42
  8001f6:	68 fe 27 80 00       	push   $0x8027fe
  8001fb:	e8 39 03 00 00       	call   800539 <_panic>

	int32 parentenvID = sys_getparentenvid();
  800200:	e8 0f 19 00 00       	call   801b14 <sys_getparentenvid>
  800205:	89 45 cc             	mov    %eax,-0x34(%ebp)
	if(parentenvID > 0)
  800208:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80020c:	0f 8e a2 00 00 00    	jle    8002b4 <_main+0x27c>
	{
		//Get the check-finishing counter
		int *AllFinish = NULL;
  800212:	c7 45 c8 00 00 00 00 	movl   $0x0,-0x38(%ebp)
		AllFinish = sget(parentenvID, "finishedCount") ;
  800219:	83 ec 08             	sub    $0x8,%esp
  80021c:	68 a9 27 80 00       	push   $0x8027a9
  800221:	ff 75 cc             	pushl  -0x34(%ebp)
  800224:	e8 b2 15 00 00       	call   8017db <sget>
  800229:	83 c4 10             	add    $0x10,%esp
  80022c:	89 45 c8             	mov    %eax,-0x38(%ebp)

		//DISABLE the interrupt to ensure the env_free is done as a whole without preemption
		//to avoid context switch (due to clock interrupt) while freeing the env to prevent:
		//	1. context switching to a wrong process specially in the part of temporarily switching the CPU process for freeing shared variables
		//	2. changing the # free frames
		char changeIntCmd[100] = "__changeInterruptStatus__";
  80022f:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800235:	bb 8e 28 80 00       	mov    $0x80288e,%ebx
  80023a:	ba 1a 00 00 00       	mov    $0x1a,%edx
  80023f:	89 c7                	mov    %eax,%edi
  800241:	89 de                	mov    %ebx,%esi
  800243:	89 d1                	mov    %edx,%ecx
  800245:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800247:	8d 95 72 ff ff ff    	lea    -0x8e(%ebp),%edx
  80024d:	b9 4a 00 00 00       	mov    $0x4a,%ecx
  800252:	b0 00                	mov    $0x0,%al
  800254:	89 d7                	mov    %edx,%edi
  800256:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(changeIntCmd, 0);
  800258:	83 ec 08             	sub    $0x8,%esp
  80025b:	6a 00                	push   $0x0
  80025d:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800263:	50                   	push   %eax
  800264:	e8 92 1a 00 00       	call   801cfb <sys_utilities>
  800269:	83 c4 10             	add    $0x10,%esp
		{
			sys_destroy_env(envIdProcessA);
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	ff 75 d4             	pushl  -0x2c(%ebp)
  800272:	e8 50 18 00 00       	call   801ac7 <sys_destroy_env>
  800277:	83 c4 10             	add    $0x10,%esp
			sys_destroy_env(envIdProcessB);
  80027a:	83 ec 0c             	sub    $0xc,%esp
  80027d:	ff 75 d0             	pushl  -0x30(%ebp)
  800280:	e8 42 18 00 00       	call   801ac7 <sys_destroy_env>
  800285:	83 c4 10             	add    $0x10,%esp
		}
		sys_utilities(changeIntCmd, 1);
  800288:	83 ec 08             	sub    $0x8,%esp
  80028b:	6a 01                	push   $0x1
  80028d:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800293:	50                   	push   %eax
  800294:	e8 62 1a 00 00       	call   801cfb <sys_utilities>
  800299:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80029c:	e8 e2 15 00 00       	call   801883 <sys_lock_cons>
		{
			(*AllFinish)++ ;
  8002a1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002a4:	8b 00                	mov    (%eax),%eax
  8002a6:	8d 50 01             	lea    0x1(%eax),%edx
  8002a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002ac:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  8002ae:	e8 ea 15 00 00       	call   80189d <sys_unlock_cons>
	}

	return;
  8002b3:	90                   	nop
  8002b4:	90                   	nop
}
  8002b5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002b8:	5b                   	pop    %ebx
  8002b9:	5e                   	pop    %esi
  8002ba:	5f                   	pop    %edi
  8002bb:	5d                   	pop    %ebp
  8002bc:	c3                   	ret    

008002bd <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002bd:	55                   	push   %ebp
  8002be:	89 e5                	mov    %esp,%ebp
  8002c0:	57                   	push   %edi
  8002c1:	56                   	push   %esi
  8002c2:	53                   	push   %ebx
  8002c3:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002c9:	e8 2d 18 00 00       	call   801afb <sys_getenvindex>
  8002ce:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002d1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002d4:	89 d0                	mov    %edx,%eax
  8002d6:	c1 e0 03             	shl    $0x3,%eax
  8002d9:	01 d0                	add    %edx,%eax
  8002db:	c1 e0 06             	shl    $0x6,%eax
  8002de:	01 d0                	add    %edx,%eax
  8002e0:	c1 e0 03             	shl    $0x3,%eax
  8002e3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002e8:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f2:	8a 40 10             	mov    0x10(%eax),%al
  8002f5:	84 c0                	test   %al,%al
  8002f7:	74 0d                	je     800306 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fe:	83 c0 10             	add    $0x10,%eax
  800301:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800306:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80030a:	7e 0a                	jle    800316 <libmain+0x59>
		binaryname = argv[0];
  80030c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030f:	8b 00                	mov    (%eax),%eax
  800311:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800316:	83 ec 08             	sub    $0x8,%esp
  800319:	ff 75 0c             	pushl  0xc(%ebp)
  80031c:	ff 75 08             	pushl  0x8(%ebp)
  80031f:	e8 14 fd ff ff       	call   800038 <_main>
  800324:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800327:	a1 00 40 80 00       	mov    0x804000,%eax
  80032c:	85 c0                	test   %eax,%eax
  80032e:	0f 84 d3 01 00 00    	je     800507 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800334:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80033a:	bb 6f 2a 80 00       	mov    $0x802a6f,%ebx
  80033f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800344:	89 c7                	mov    %eax,%edi
  800346:	89 de                	mov    %ebx,%esi
  800348:	89 d1                	mov    %edx,%ecx
  80034a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80034c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800352:	b9 56 00 00 00       	mov    $0x56,%ecx
  800357:	b0 00                	mov    $0x0,%al
  800359:	89 d7                	mov    %edx,%edi
  80035b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80035d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800364:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800367:	83 ec 08             	sub    $0x8,%esp
  80036a:	50                   	push   %eax
  80036b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800371:	50                   	push   %eax
  800372:	e8 84 19 00 00       	call   801cfb <sys_utilities>
  800377:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80037a:	e8 04 15 00 00       	call   801883 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80037f:	83 ec 0c             	sub    $0xc,%esp
  800382:	68 0c 29 80 00       	push   $0x80290c
  800387:	e8 7b 04 00 00       	call   800807 <cprintf>
  80038c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80038f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800392:	85 c0                	test   %eax,%eax
  800394:	74 58                	je     8003ee <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800396:	e8 7e 19 00 00       	call   801d19 <sys_get_optimal_num_faults>
  80039b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80039e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003a4:	bb d3 2a 80 00       	mov    $0x802ad3,%ebx
  8003a9:	ba 11 00 00 00       	mov    $0x11,%edx
  8003ae:	89 c7                	mov    %eax,%edi
  8003b0:	89 de                	mov    %ebx,%esi
  8003b2:	89 d1                	mov    %edx,%ecx
  8003b4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003b6:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003b9:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003be:	b0 00                	mov    $0x0,%al
  8003c0:	89 d7                	mov    %edx,%edi
  8003c2:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003c4:	83 ec 08             	sub    $0x8,%esp
  8003c7:	ff 75 dc             	pushl  -0x24(%ebp)
  8003ca:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003d0:	50                   	push   %eax
  8003d1:	e8 25 19 00 00       	call   801cfb <sys_utilities>
  8003d6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8003df:	68 34 29 80 00       	push   $0x802934
  8003e4:	e8 1e 04 00 00       	call   800807 <cprintf>
  8003e9:	83 c4 10             	add    $0x10,%esp
  8003ec:	eb 59                	jmp    800447 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8003f3:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8003fe:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800404:	83 ec 04             	sub    $0x4,%esp
  800407:	52                   	push   %edx
  800408:	50                   	push   %eax
  800409:	68 58 29 80 00       	push   $0x802958
  80040e:	e8 f4 03 00 00       	call   800807 <cprintf>
  800413:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800416:	a1 20 40 80 00       	mov    0x804020,%eax
  80041b:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800421:	a1 20 40 80 00       	mov    0x804020,%eax
  800426:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800437:	51                   	push   %ecx
  800438:	52                   	push   %edx
  800439:	50                   	push   %eax
  80043a:	68 84 29 80 00       	push   $0x802984
  80043f:	e8 c3 03 00 00       	call   800807 <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800447:	a1 20 40 80 00       	mov    0x804020,%eax
  80044c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800452:	83 ec 08             	sub    $0x8,%esp
  800455:	50                   	push   %eax
  800456:	68 e1 29 80 00       	push   $0x8029e1
  80045b:	e8 a7 03 00 00       	call   800807 <cprintf>
  800460:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800463:	83 ec 0c             	sub    $0xc,%esp
  800466:	68 fa 29 80 00       	push   $0x8029fa
  80046b:	e8 97 03 00 00       	call   800807 <cprintf>
  800470:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800473:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80047a:	eb 28                	jmp    8004a4 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80047c:	a1 20 40 80 00       	mov    0x804020,%eax
  800481:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800484:	81 c2 74 04 00 00    	add    $0x474,%edx
  80048a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80048d:	83 ec 04             	sub    $0x4,%esp
  800490:	50                   	push   %eax
  800491:	ff 75 e4             	pushl  -0x1c(%ebp)
  800494:	68 16 2a 80 00       	push   $0x802a16
  800499:	e8 69 03 00 00       	call   800807 <cprintf>
  80049e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004a1:	ff 45 e4             	incl   -0x1c(%ebp)
  8004a4:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004a8:	7e d2                	jle    80047c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004aa:	83 ec 0c             	sub    $0xc,%esp
  8004ad:	68 25 2a 80 00       	push   $0x802a25
  8004b2:	e8 50 03 00 00       	call   800807 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004ba:	a1 20 40 80 00       	mov    0x804020,%eax
  8004bf:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004c5:	83 ec 08             	sub    $0x8,%esp
  8004c8:	50                   	push   %eax
  8004c9:	68 2c 2a 80 00       	push   $0x802a2c
  8004ce:	e8 34 03 00 00       	call   800807 <cprintf>
  8004d3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004d6:	a1 20 40 80 00       	mov    0x804020,%eax
  8004db:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004e1:	83 ec 08             	sub    $0x8,%esp
  8004e4:	50                   	push   %eax
  8004e5:	68 4c 2a 80 00       	push   $0x802a4c
  8004ea:	e8 18 03 00 00       	call   800807 <cprintf>
  8004ef:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004f2:	83 ec 0c             	sub    $0xc,%esp
  8004f5:	68 0c 29 80 00       	push   $0x80290c
  8004fa:	e8 08 03 00 00       	call   800807 <cprintf>
  8004ff:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800502:	e8 96 13 00 00       	call   80189d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800507:	e8 1f 00 00 00       	call   80052b <exit>
}
  80050c:	90                   	nop
  80050d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800510:	5b                   	pop    %ebx
  800511:	5e                   	pop    %esi
  800512:	5f                   	pop    %edi
  800513:	5d                   	pop    %ebp
  800514:	c3                   	ret    

00800515 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800515:	55                   	push   %ebp
  800516:	89 e5                	mov    %esp,%ebp
  800518:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80051b:	83 ec 0c             	sub    $0xc,%esp
  80051e:	6a 00                	push   $0x0
  800520:	e8 a2 15 00 00       	call   801ac7 <sys_destroy_env>
  800525:	83 c4 10             	add    $0x10,%esp
}
  800528:	90                   	nop
  800529:	c9                   	leave  
  80052a:	c3                   	ret    

0080052b <exit>:

void
exit(void)
{
  80052b:	55                   	push   %ebp
  80052c:	89 e5                	mov    %esp,%ebp
  80052e:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800531:	e8 f7 15 00 00       	call   801b2d <sys_exit_env>
}
  800536:	90                   	nop
  800537:	c9                   	leave  
  800538:	c3                   	ret    

00800539 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800539:	55                   	push   %ebp
  80053a:	89 e5                	mov    %esp,%ebp
  80053c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80053f:	8d 45 10             	lea    0x10(%ebp),%eax
  800542:	83 c0 04             	add    $0x4,%eax
  800545:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800548:	a1 28 41 80 00       	mov    0x804128,%eax
  80054d:	85 c0                	test   %eax,%eax
  80054f:	74 16                	je     800567 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800551:	a1 28 41 80 00       	mov    0x804128,%eax
  800556:	83 ec 08             	sub    $0x8,%esp
  800559:	50                   	push   %eax
  80055a:	68 38 2b 80 00       	push   $0x802b38
  80055f:	e8 a3 02 00 00       	call   800807 <cprintf>
  800564:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800567:	a1 04 40 80 00       	mov    0x804004,%eax
  80056c:	83 ec 0c             	sub    $0xc,%esp
  80056f:	ff 75 0c             	pushl  0xc(%ebp)
  800572:	ff 75 08             	pushl  0x8(%ebp)
  800575:	50                   	push   %eax
  800576:	68 40 2b 80 00       	push   $0x802b40
  80057b:	6a 74                	push   $0x74
  80057d:	e8 b2 02 00 00       	call   800834 <cprintf_colored>
  800582:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800585:	8b 45 10             	mov    0x10(%ebp),%eax
  800588:	83 ec 08             	sub    $0x8,%esp
  80058b:	ff 75 f4             	pushl  -0xc(%ebp)
  80058e:	50                   	push   %eax
  80058f:	e8 04 02 00 00       	call   800798 <vcprintf>
  800594:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800597:	83 ec 08             	sub    $0x8,%esp
  80059a:	6a 00                	push   $0x0
  80059c:	68 68 2b 80 00       	push   $0x802b68
  8005a1:	e8 f2 01 00 00       	call   800798 <vcprintf>
  8005a6:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005a9:	e8 7d ff ff ff       	call   80052b <exit>

	// should not return here
	while (1) ;
  8005ae:	eb fe                	jmp    8005ae <_panic+0x75>

008005b0 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005b0:	55                   	push   %ebp
  8005b1:	89 e5                	mov    %esp,%ebp
  8005b3:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005b6:	a1 20 40 80 00       	mov    0x804020,%eax
  8005bb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c4:	39 c2                	cmp    %eax,%edx
  8005c6:	74 14                	je     8005dc <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005c8:	83 ec 04             	sub    $0x4,%esp
  8005cb:	68 6c 2b 80 00       	push   $0x802b6c
  8005d0:	6a 26                	push   $0x26
  8005d2:	68 b8 2b 80 00       	push   $0x802bb8
  8005d7:	e8 5d ff ff ff       	call   800539 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005dc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005e3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005ea:	e9 c5 00 00 00       	jmp    8006b4 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fc:	01 d0                	add    %edx,%eax
  8005fe:	8b 00                	mov    (%eax),%eax
  800600:	85 c0                	test   %eax,%eax
  800602:	75 08                	jne    80060c <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800604:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800607:	e9 a5 00 00 00       	jmp    8006b1 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80060c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800613:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80061a:	eb 69                	jmp    800685 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80061c:	a1 20 40 80 00       	mov    0x804020,%eax
  800621:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800627:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80062a:	89 d0                	mov    %edx,%eax
  80062c:	01 c0                	add    %eax,%eax
  80062e:	01 d0                	add    %edx,%eax
  800630:	c1 e0 03             	shl    $0x3,%eax
  800633:	01 c8                	add    %ecx,%eax
  800635:	8a 40 04             	mov    0x4(%eax),%al
  800638:	84 c0                	test   %al,%al
  80063a:	75 46                	jne    800682 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80063c:	a1 20 40 80 00       	mov    0x804020,%eax
  800641:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800647:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80064a:	89 d0                	mov    %edx,%eax
  80064c:	01 c0                	add    %eax,%eax
  80064e:	01 d0                	add    %edx,%eax
  800650:	c1 e0 03             	shl    $0x3,%eax
  800653:	01 c8                	add    %ecx,%eax
  800655:	8b 00                	mov    (%eax),%eax
  800657:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80065a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80065d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800662:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800664:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800667:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80066e:	8b 45 08             	mov    0x8(%ebp),%eax
  800671:	01 c8                	add    %ecx,%eax
  800673:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800675:	39 c2                	cmp    %eax,%edx
  800677:	75 09                	jne    800682 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800679:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800680:	eb 15                	jmp    800697 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800682:	ff 45 e8             	incl   -0x18(%ebp)
  800685:	a1 20 40 80 00       	mov    0x804020,%eax
  80068a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800690:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800693:	39 c2                	cmp    %eax,%edx
  800695:	77 85                	ja     80061c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800697:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80069b:	75 14                	jne    8006b1 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80069d:	83 ec 04             	sub    $0x4,%esp
  8006a0:	68 c4 2b 80 00       	push   $0x802bc4
  8006a5:	6a 3a                	push   $0x3a
  8006a7:	68 b8 2b 80 00       	push   $0x802bb8
  8006ac:	e8 88 fe ff ff       	call   800539 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006b1:	ff 45 f0             	incl   -0x10(%ebp)
  8006b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b7:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006ba:	0f 8c 2f ff ff ff    	jl     8005ef <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006c0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006c7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006ce:	eb 26                	jmp    8006f6 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006d0:	a1 20 40 80 00       	mov    0x804020,%eax
  8006d5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006db:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006de:	89 d0                	mov    %edx,%eax
  8006e0:	01 c0                	add    %eax,%eax
  8006e2:	01 d0                	add    %edx,%eax
  8006e4:	c1 e0 03             	shl    $0x3,%eax
  8006e7:	01 c8                	add    %ecx,%eax
  8006e9:	8a 40 04             	mov    0x4(%eax),%al
  8006ec:	3c 01                	cmp    $0x1,%al
  8006ee:	75 03                	jne    8006f3 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006f0:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006f3:	ff 45 e0             	incl   -0x20(%ebp)
  8006f6:	a1 20 40 80 00       	mov    0x804020,%eax
  8006fb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800701:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800704:	39 c2                	cmp    %eax,%edx
  800706:	77 c8                	ja     8006d0 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800708:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80070b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80070e:	74 14                	je     800724 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800710:	83 ec 04             	sub    $0x4,%esp
  800713:	68 18 2c 80 00       	push   $0x802c18
  800718:	6a 44                	push   $0x44
  80071a:	68 b8 2b 80 00       	push   $0x802bb8
  80071f:	e8 15 fe ff ff       	call   800539 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800724:	90                   	nop
  800725:	c9                   	leave  
  800726:	c3                   	ret    

00800727 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800727:	55                   	push   %ebp
  800728:	89 e5                	mov    %esp,%ebp
  80072a:	53                   	push   %ebx
  80072b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80072e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800731:	8b 00                	mov    (%eax),%eax
  800733:	8d 48 01             	lea    0x1(%eax),%ecx
  800736:	8b 55 0c             	mov    0xc(%ebp),%edx
  800739:	89 0a                	mov    %ecx,(%edx)
  80073b:	8b 55 08             	mov    0x8(%ebp),%edx
  80073e:	88 d1                	mov    %dl,%cl
  800740:	8b 55 0c             	mov    0xc(%ebp),%edx
  800743:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800747:	8b 45 0c             	mov    0xc(%ebp),%eax
  80074a:	8b 00                	mov    (%eax),%eax
  80074c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800751:	75 30                	jne    800783 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800753:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800759:	a0 40 40 80 00       	mov    0x804040,%al
  80075e:	0f b6 c0             	movzbl %al,%eax
  800761:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800764:	8b 09                	mov    (%ecx),%ecx
  800766:	89 cb                	mov    %ecx,%ebx
  800768:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80076b:	83 c1 08             	add    $0x8,%ecx
  80076e:	52                   	push   %edx
  80076f:	50                   	push   %eax
  800770:	53                   	push   %ebx
  800771:	51                   	push   %ecx
  800772:	e8 c8 10 00 00       	call   80183f <sys_cputs>
  800777:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80077a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80077d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800783:	8b 45 0c             	mov    0xc(%ebp),%eax
  800786:	8b 40 04             	mov    0x4(%eax),%eax
  800789:	8d 50 01             	lea    0x1(%eax),%edx
  80078c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800792:	90                   	nop
  800793:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800796:	c9                   	leave  
  800797:	c3                   	ret    

00800798 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800798:	55                   	push   %ebp
  800799:	89 e5                	mov    %esp,%ebp
  80079b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007a1:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007a8:	00 00 00 
	b.cnt = 0;
  8007ab:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007b2:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007b5:	ff 75 0c             	pushl  0xc(%ebp)
  8007b8:	ff 75 08             	pushl  0x8(%ebp)
  8007bb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007c1:	50                   	push   %eax
  8007c2:	68 27 07 80 00       	push   $0x800727
  8007c7:	e8 5a 02 00 00       	call   800a26 <vprintfmt>
  8007cc:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007cf:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  8007d5:	a0 40 40 80 00       	mov    0x804040,%al
  8007da:	0f b6 c0             	movzbl %al,%eax
  8007dd:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007e3:	52                   	push   %edx
  8007e4:	50                   	push   %eax
  8007e5:	51                   	push   %ecx
  8007e6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007ec:	83 c0 08             	add    $0x8,%eax
  8007ef:	50                   	push   %eax
  8007f0:	e8 4a 10 00 00       	call   80183f <sys_cputs>
  8007f5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007f8:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8007ff:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800805:	c9                   	leave  
  800806:	c3                   	ret    

00800807 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800807:	55                   	push   %ebp
  800808:	89 e5                	mov    %esp,%ebp
  80080a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80080d:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800814:	8d 45 0c             	lea    0xc(%ebp),%eax
  800817:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	83 ec 08             	sub    $0x8,%esp
  800820:	ff 75 f4             	pushl  -0xc(%ebp)
  800823:	50                   	push   %eax
  800824:	e8 6f ff ff ff       	call   800798 <vcprintf>
  800829:	83 c4 10             	add    $0x10,%esp
  80082c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80082f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800832:	c9                   	leave  
  800833:	c3                   	ret    

00800834 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800834:	55                   	push   %ebp
  800835:	89 e5                	mov    %esp,%ebp
  800837:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80083a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	c1 e0 08             	shl    $0x8,%eax
  800847:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  80084c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80084f:	83 c0 04             	add    $0x4,%eax
  800852:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800855:	8b 45 0c             	mov    0xc(%ebp),%eax
  800858:	83 ec 08             	sub    $0x8,%esp
  80085b:	ff 75 f4             	pushl  -0xc(%ebp)
  80085e:	50                   	push   %eax
  80085f:	e8 34 ff ff ff       	call   800798 <vcprintf>
  800864:	83 c4 10             	add    $0x10,%esp
  800867:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80086a:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800871:	07 00 00 

	return cnt;
  800874:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800877:	c9                   	leave  
  800878:	c3                   	ret    

00800879 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800879:	55                   	push   %ebp
  80087a:	89 e5                	mov    %esp,%ebp
  80087c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80087f:	e8 ff 0f 00 00       	call   801883 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800884:	8d 45 0c             	lea    0xc(%ebp),%eax
  800887:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80088a:	8b 45 08             	mov    0x8(%ebp),%eax
  80088d:	83 ec 08             	sub    $0x8,%esp
  800890:	ff 75 f4             	pushl  -0xc(%ebp)
  800893:	50                   	push   %eax
  800894:	e8 ff fe ff ff       	call   800798 <vcprintf>
  800899:	83 c4 10             	add    $0x10,%esp
  80089c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80089f:	e8 f9 0f 00 00       	call   80189d <sys_unlock_cons>
	return cnt;
  8008a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008a7:	c9                   	leave  
  8008a8:	c3                   	ret    

008008a9 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008a9:	55                   	push   %ebp
  8008aa:	89 e5                	mov    %esp,%ebp
  8008ac:	53                   	push   %ebx
  8008ad:	83 ec 14             	sub    $0x14,%esp
  8008b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8008b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008bc:	8b 45 18             	mov    0x18(%ebp),%eax
  8008bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8008c4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008c7:	77 55                	ja     80091e <printnum+0x75>
  8008c9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008cc:	72 05                	jb     8008d3 <printnum+0x2a>
  8008ce:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008d1:	77 4b                	ja     80091e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008d3:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008d6:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008d9:	8b 45 18             	mov    0x18(%ebp),%eax
  8008dc:	ba 00 00 00 00       	mov    $0x0,%edx
  8008e1:	52                   	push   %edx
  8008e2:	50                   	push   %eax
  8008e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8008e6:	ff 75 f0             	pushl  -0x10(%ebp)
  8008e9:	e8 3a 1c 00 00       	call   802528 <__udivdi3>
  8008ee:	83 c4 10             	add    $0x10,%esp
  8008f1:	83 ec 04             	sub    $0x4,%esp
  8008f4:	ff 75 20             	pushl  0x20(%ebp)
  8008f7:	53                   	push   %ebx
  8008f8:	ff 75 18             	pushl  0x18(%ebp)
  8008fb:	52                   	push   %edx
  8008fc:	50                   	push   %eax
  8008fd:	ff 75 0c             	pushl  0xc(%ebp)
  800900:	ff 75 08             	pushl  0x8(%ebp)
  800903:	e8 a1 ff ff ff       	call   8008a9 <printnum>
  800908:	83 c4 20             	add    $0x20,%esp
  80090b:	eb 1a                	jmp    800927 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80090d:	83 ec 08             	sub    $0x8,%esp
  800910:	ff 75 0c             	pushl  0xc(%ebp)
  800913:	ff 75 20             	pushl  0x20(%ebp)
  800916:	8b 45 08             	mov    0x8(%ebp),%eax
  800919:	ff d0                	call   *%eax
  80091b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80091e:	ff 4d 1c             	decl   0x1c(%ebp)
  800921:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800925:	7f e6                	jg     80090d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800927:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80092a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80092f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800932:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800935:	53                   	push   %ebx
  800936:	51                   	push   %ecx
  800937:	52                   	push   %edx
  800938:	50                   	push   %eax
  800939:	e8 fa 1c 00 00       	call   802638 <__umoddi3>
  80093e:	83 c4 10             	add    $0x10,%esp
  800941:	05 94 2e 80 00       	add    $0x802e94,%eax
  800946:	8a 00                	mov    (%eax),%al
  800948:	0f be c0             	movsbl %al,%eax
  80094b:	83 ec 08             	sub    $0x8,%esp
  80094e:	ff 75 0c             	pushl  0xc(%ebp)
  800951:	50                   	push   %eax
  800952:	8b 45 08             	mov    0x8(%ebp),%eax
  800955:	ff d0                	call   *%eax
  800957:	83 c4 10             	add    $0x10,%esp
}
  80095a:	90                   	nop
  80095b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80095e:	c9                   	leave  
  80095f:	c3                   	ret    

00800960 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800960:	55                   	push   %ebp
  800961:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800963:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800967:	7e 1c                	jle    800985 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800969:	8b 45 08             	mov    0x8(%ebp),%eax
  80096c:	8b 00                	mov    (%eax),%eax
  80096e:	8d 50 08             	lea    0x8(%eax),%edx
  800971:	8b 45 08             	mov    0x8(%ebp),%eax
  800974:	89 10                	mov    %edx,(%eax)
  800976:	8b 45 08             	mov    0x8(%ebp),%eax
  800979:	8b 00                	mov    (%eax),%eax
  80097b:	83 e8 08             	sub    $0x8,%eax
  80097e:	8b 50 04             	mov    0x4(%eax),%edx
  800981:	8b 00                	mov    (%eax),%eax
  800983:	eb 40                	jmp    8009c5 <getuint+0x65>
	else if (lflag)
  800985:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800989:	74 1e                	je     8009a9 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80098b:	8b 45 08             	mov    0x8(%ebp),%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	8d 50 04             	lea    0x4(%eax),%edx
  800993:	8b 45 08             	mov    0x8(%ebp),%eax
  800996:	89 10                	mov    %edx,(%eax)
  800998:	8b 45 08             	mov    0x8(%ebp),%eax
  80099b:	8b 00                	mov    (%eax),%eax
  80099d:	83 e8 04             	sub    $0x4,%eax
  8009a0:	8b 00                	mov    (%eax),%eax
  8009a2:	ba 00 00 00 00       	mov    $0x0,%edx
  8009a7:	eb 1c                	jmp    8009c5 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ac:	8b 00                	mov    (%eax),%eax
  8009ae:	8d 50 04             	lea    0x4(%eax),%edx
  8009b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b4:	89 10                	mov    %edx,(%eax)
  8009b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b9:	8b 00                	mov    (%eax),%eax
  8009bb:	83 e8 04             	sub    $0x4,%eax
  8009be:	8b 00                	mov    (%eax),%eax
  8009c0:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009c5:	5d                   	pop    %ebp
  8009c6:	c3                   	ret    

008009c7 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009c7:	55                   	push   %ebp
  8009c8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009ca:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009ce:	7e 1c                	jle    8009ec <getint+0x25>
		return va_arg(*ap, long long);
  8009d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d3:	8b 00                	mov    (%eax),%eax
  8009d5:	8d 50 08             	lea    0x8(%eax),%edx
  8009d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009db:	89 10                	mov    %edx,(%eax)
  8009dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e0:	8b 00                	mov    (%eax),%eax
  8009e2:	83 e8 08             	sub    $0x8,%eax
  8009e5:	8b 50 04             	mov    0x4(%eax),%edx
  8009e8:	8b 00                	mov    (%eax),%eax
  8009ea:	eb 38                	jmp    800a24 <getint+0x5d>
	else if (lflag)
  8009ec:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009f0:	74 1a                	je     800a0c <getint+0x45>
		return va_arg(*ap, long);
  8009f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f5:	8b 00                	mov    (%eax),%eax
  8009f7:	8d 50 04             	lea    0x4(%eax),%edx
  8009fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fd:	89 10                	mov    %edx,(%eax)
  8009ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800a02:	8b 00                	mov    (%eax),%eax
  800a04:	83 e8 04             	sub    $0x4,%eax
  800a07:	8b 00                	mov    (%eax),%eax
  800a09:	99                   	cltd   
  800a0a:	eb 18                	jmp    800a24 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0f:	8b 00                	mov    (%eax),%eax
  800a11:	8d 50 04             	lea    0x4(%eax),%edx
  800a14:	8b 45 08             	mov    0x8(%ebp),%eax
  800a17:	89 10                	mov    %edx,(%eax)
  800a19:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1c:	8b 00                	mov    (%eax),%eax
  800a1e:	83 e8 04             	sub    $0x4,%eax
  800a21:	8b 00                	mov    (%eax),%eax
  800a23:	99                   	cltd   
}
  800a24:	5d                   	pop    %ebp
  800a25:	c3                   	ret    

00800a26 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a26:	55                   	push   %ebp
  800a27:	89 e5                	mov    %esp,%ebp
  800a29:	56                   	push   %esi
  800a2a:	53                   	push   %ebx
  800a2b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a2e:	eb 17                	jmp    800a47 <vprintfmt+0x21>
			if (ch == '\0')
  800a30:	85 db                	test   %ebx,%ebx
  800a32:	0f 84 c1 03 00 00    	je     800df9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a38:	83 ec 08             	sub    $0x8,%esp
  800a3b:	ff 75 0c             	pushl  0xc(%ebp)
  800a3e:	53                   	push   %ebx
  800a3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a42:	ff d0                	call   *%eax
  800a44:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a47:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4a:	8d 50 01             	lea    0x1(%eax),%edx
  800a4d:	89 55 10             	mov    %edx,0x10(%ebp)
  800a50:	8a 00                	mov    (%eax),%al
  800a52:	0f b6 d8             	movzbl %al,%ebx
  800a55:	83 fb 25             	cmp    $0x25,%ebx
  800a58:	75 d6                	jne    800a30 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a5a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a5e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a65:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a6c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a73:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a7a:	8b 45 10             	mov    0x10(%ebp),%eax
  800a7d:	8d 50 01             	lea    0x1(%eax),%edx
  800a80:	89 55 10             	mov    %edx,0x10(%ebp)
  800a83:	8a 00                	mov    (%eax),%al
  800a85:	0f b6 d8             	movzbl %al,%ebx
  800a88:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a8b:	83 f8 5b             	cmp    $0x5b,%eax
  800a8e:	0f 87 3d 03 00 00    	ja     800dd1 <vprintfmt+0x3ab>
  800a94:	8b 04 85 b8 2e 80 00 	mov    0x802eb8(,%eax,4),%eax
  800a9b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a9d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800aa1:	eb d7                	jmp    800a7a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800aa3:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800aa7:	eb d1                	jmp    800a7a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800aa9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ab0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ab3:	89 d0                	mov    %edx,%eax
  800ab5:	c1 e0 02             	shl    $0x2,%eax
  800ab8:	01 d0                	add    %edx,%eax
  800aba:	01 c0                	add    %eax,%eax
  800abc:	01 d8                	add    %ebx,%eax
  800abe:	83 e8 30             	sub    $0x30,%eax
  800ac1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800ac4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ac7:	8a 00                	mov    (%eax),%al
  800ac9:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800acc:	83 fb 2f             	cmp    $0x2f,%ebx
  800acf:	7e 3e                	jle    800b0f <vprintfmt+0xe9>
  800ad1:	83 fb 39             	cmp    $0x39,%ebx
  800ad4:	7f 39                	jg     800b0f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ad6:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800ad9:	eb d5                	jmp    800ab0 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800adb:	8b 45 14             	mov    0x14(%ebp),%eax
  800ade:	83 c0 04             	add    $0x4,%eax
  800ae1:	89 45 14             	mov    %eax,0x14(%ebp)
  800ae4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae7:	83 e8 04             	sub    $0x4,%eax
  800aea:	8b 00                	mov    (%eax),%eax
  800aec:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800aef:	eb 1f                	jmp    800b10 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800af1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af5:	79 83                	jns    800a7a <vprintfmt+0x54>
				width = 0;
  800af7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800afe:	e9 77 ff ff ff       	jmp    800a7a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b03:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b0a:	e9 6b ff ff ff       	jmp    800a7a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b0f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b10:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b14:	0f 89 60 ff ff ff    	jns    800a7a <vprintfmt+0x54>
				width = precision, precision = -1;
  800b1a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b1d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b20:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b27:	e9 4e ff ff ff       	jmp    800a7a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b2c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b2f:	e9 46 ff ff ff       	jmp    800a7a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b34:	8b 45 14             	mov    0x14(%ebp),%eax
  800b37:	83 c0 04             	add    $0x4,%eax
  800b3a:	89 45 14             	mov    %eax,0x14(%ebp)
  800b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b40:	83 e8 04             	sub    $0x4,%eax
  800b43:	8b 00                	mov    (%eax),%eax
  800b45:	83 ec 08             	sub    $0x8,%esp
  800b48:	ff 75 0c             	pushl  0xc(%ebp)
  800b4b:	50                   	push   %eax
  800b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4f:	ff d0                	call   *%eax
  800b51:	83 c4 10             	add    $0x10,%esp
			break;
  800b54:	e9 9b 02 00 00       	jmp    800df4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b59:	8b 45 14             	mov    0x14(%ebp),%eax
  800b5c:	83 c0 04             	add    $0x4,%eax
  800b5f:	89 45 14             	mov    %eax,0x14(%ebp)
  800b62:	8b 45 14             	mov    0x14(%ebp),%eax
  800b65:	83 e8 04             	sub    $0x4,%eax
  800b68:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b6a:	85 db                	test   %ebx,%ebx
  800b6c:	79 02                	jns    800b70 <vprintfmt+0x14a>
				err = -err;
  800b6e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b70:	83 fb 64             	cmp    $0x64,%ebx
  800b73:	7f 0b                	jg     800b80 <vprintfmt+0x15a>
  800b75:	8b 34 9d 00 2d 80 00 	mov    0x802d00(,%ebx,4),%esi
  800b7c:	85 f6                	test   %esi,%esi
  800b7e:	75 19                	jne    800b99 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b80:	53                   	push   %ebx
  800b81:	68 a5 2e 80 00       	push   $0x802ea5
  800b86:	ff 75 0c             	pushl  0xc(%ebp)
  800b89:	ff 75 08             	pushl  0x8(%ebp)
  800b8c:	e8 70 02 00 00       	call   800e01 <printfmt>
  800b91:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b94:	e9 5b 02 00 00       	jmp    800df4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b99:	56                   	push   %esi
  800b9a:	68 ae 2e 80 00       	push   $0x802eae
  800b9f:	ff 75 0c             	pushl  0xc(%ebp)
  800ba2:	ff 75 08             	pushl  0x8(%ebp)
  800ba5:	e8 57 02 00 00       	call   800e01 <printfmt>
  800baa:	83 c4 10             	add    $0x10,%esp
			break;
  800bad:	e9 42 02 00 00       	jmp    800df4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bb2:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb5:	83 c0 04             	add    $0x4,%eax
  800bb8:	89 45 14             	mov    %eax,0x14(%ebp)
  800bbb:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbe:	83 e8 04             	sub    $0x4,%eax
  800bc1:	8b 30                	mov    (%eax),%esi
  800bc3:	85 f6                	test   %esi,%esi
  800bc5:	75 05                	jne    800bcc <vprintfmt+0x1a6>
				p = "(null)";
  800bc7:	be b1 2e 80 00       	mov    $0x802eb1,%esi
			if (width > 0 && padc != '-')
  800bcc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bd0:	7e 6d                	jle    800c3f <vprintfmt+0x219>
  800bd2:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bd6:	74 67                	je     800c3f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bd8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bdb:	83 ec 08             	sub    $0x8,%esp
  800bde:	50                   	push   %eax
  800bdf:	56                   	push   %esi
  800be0:	e8 1e 03 00 00       	call   800f03 <strnlen>
  800be5:	83 c4 10             	add    $0x10,%esp
  800be8:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800beb:	eb 16                	jmp    800c03 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bed:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bf1:	83 ec 08             	sub    $0x8,%esp
  800bf4:	ff 75 0c             	pushl  0xc(%ebp)
  800bf7:	50                   	push   %eax
  800bf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfb:	ff d0                	call   *%eax
  800bfd:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c00:	ff 4d e4             	decl   -0x1c(%ebp)
  800c03:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c07:	7f e4                	jg     800bed <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c09:	eb 34                	jmp    800c3f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c0b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c0f:	74 1c                	je     800c2d <vprintfmt+0x207>
  800c11:	83 fb 1f             	cmp    $0x1f,%ebx
  800c14:	7e 05                	jle    800c1b <vprintfmt+0x1f5>
  800c16:	83 fb 7e             	cmp    $0x7e,%ebx
  800c19:	7e 12                	jle    800c2d <vprintfmt+0x207>
					putch('?', putdat);
  800c1b:	83 ec 08             	sub    $0x8,%esp
  800c1e:	ff 75 0c             	pushl  0xc(%ebp)
  800c21:	6a 3f                	push   $0x3f
  800c23:	8b 45 08             	mov    0x8(%ebp),%eax
  800c26:	ff d0                	call   *%eax
  800c28:	83 c4 10             	add    $0x10,%esp
  800c2b:	eb 0f                	jmp    800c3c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c2d:	83 ec 08             	sub    $0x8,%esp
  800c30:	ff 75 0c             	pushl  0xc(%ebp)
  800c33:	53                   	push   %ebx
  800c34:	8b 45 08             	mov    0x8(%ebp),%eax
  800c37:	ff d0                	call   *%eax
  800c39:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c3c:	ff 4d e4             	decl   -0x1c(%ebp)
  800c3f:	89 f0                	mov    %esi,%eax
  800c41:	8d 70 01             	lea    0x1(%eax),%esi
  800c44:	8a 00                	mov    (%eax),%al
  800c46:	0f be d8             	movsbl %al,%ebx
  800c49:	85 db                	test   %ebx,%ebx
  800c4b:	74 24                	je     800c71 <vprintfmt+0x24b>
  800c4d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c51:	78 b8                	js     800c0b <vprintfmt+0x1e5>
  800c53:	ff 4d e0             	decl   -0x20(%ebp)
  800c56:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c5a:	79 af                	jns    800c0b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c5c:	eb 13                	jmp    800c71 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c5e:	83 ec 08             	sub    $0x8,%esp
  800c61:	ff 75 0c             	pushl  0xc(%ebp)
  800c64:	6a 20                	push   $0x20
  800c66:	8b 45 08             	mov    0x8(%ebp),%eax
  800c69:	ff d0                	call   *%eax
  800c6b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c6e:	ff 4d e4             	decl   -0x1c(%ebp)
  800c71:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c75:	7f e7                	jg     800c5e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c77:	e9 78 01 00 00       	jmp    800df4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c7c:	83 ec 08             	sub    $0x8,%esp
  800c7f:	ff 75 e8             	pushl  -0x18(%ebp)
  800c82:	8d 45 14             	lea    0x14(%ebp),%eax
  800c85:	50                   	push   %eax
  800c86:	e8 3c fd ff ff       	call   8009c7 <getint>
  800c8b:	83 c4 10             	add    $0x10,%esp
  800c8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c91:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c9a:	85 d2                	test   %edx,%edx
  800c9c:	79 23                	jns    800cc1 <vprintfmt+0x29b>
				putch('-', putdat);
  800c9e:	83 ec 08             	sub    $0x8,%esp
  800ca1:	ff 75 0c             	pushl  0xc(%ebp)
  800ca4:	6a 2d                	push   $0x2d
  800ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca9:	ff d0                	call   *%eax
  800cab:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800cae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cb1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb4:	f7 d8                	neg    %eax
  800cb6:	83 d2 00             	adc    $0x0,%edx
  800cb9:	f7 da                	neg    %edx
  800cbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cbe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800cc1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cc8:	e9 bc 00 00 00       	jmp    800d89 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ccd:	83 ec 08             	sub    $0x8,%esp
  800cd0:	ff 75 e8             	pushl  -0x18(%ebp)
  800cd3:	8d 45 14             	lea    0x14(%ebp),%eax
  800cd6:	50                   	push   %eax
  800cd7:	e8 84 fc ff ff       	call   800960 <getuint>
  800cdc:	83 c4 10             	add    $0x10,%esp
  800cdf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ce5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cec:	e9 98 00 00 00       	jmp    800d89 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cf1:	83 ec 08             	sub    $0x8,%esp
  800cf4:	ff 75 0c             	pushl  0xc(%ebp)
  800cf7:	6a 58                	push   $0x58
  800cf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfc:	ff d0                	call   *%eax
  800cfe:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d01:	83 ec 08             	sub    $0x8,%esp
  800d04:	ff 75 0c             	pushl  0xc(%ebp)
  800d07:	6a 58                	push   $0x58
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	ff d0                	call   *%eax
  800d0e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d11:	83 ec 08             	sub    $0x8,%esp
  800d14:	ff 75 0c             	pushl  0xc(%ebp)
  800d17:	6a 58                	push   $0x58
  800d19:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1c:	ff d0                	call   *%eax
  800d1e:	83 c4 10             	add    $0x10,%esp
			break;
  800d21:	e9 ce 00 00 00       	jmp    800df4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d26:	83 ec 08             	sub    $0x8,%esp
  800d29:	ff 75 0c             	pushl  0xc(%ebp)
  800d2c:	6a 30                	push   $0x30
  800d2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d31:	ff d0                	call   *%eax
  800d33:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d36:	83 ec 08             	sub    $0x8,%esp
  800d39:	ff 75 0c             	pushl  0xc(%ebp)
  800d3c:	6a 78                	push   $0x78
  800d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d41:	ff d0                	call   *%eax
  800d43:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d46:	8b 45 14             	mov    0x14(%ebp),%eax
  800d49:	83 c0 04             	add    $0x4,%eax
  800d4c:	89 45 14             	mov    %eax,0x14(%ebp)
  800d4f:	8b 45 14             	mov    0x14(%ebp),%eax
  800d52:	83 e8 04             	sub    $0x4,%eax
  800d55:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d57:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d5a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d61:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d68:	eb 1f                	jmp    800d89 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d6a:	83 ec 08             	sub    $0x8,%esp
  800d6d:	ff 75 e8             	pushl  -0x18(%ebp)
  800d70:	8d 45 14             	lea    0x14(%ebp),%eax
  800d73:	50                   	push   %eax
  800d74:	e8 e7 fb ff ff       	call   800960 <getuint>
  800d79:	83 c4 10             	add    $0x10,%esp
  800d7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d7f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d82:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d89:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d90:	83 ec 04             	sub    $0x4,%esp
  800d93:	52                   	push   %edx
  800d94:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d97:	50                   	push   %eax
  800d98:	ff 75 f4             	pushl  -0xc(%ebp)
  800d9b:	ff 75 f0             	pushl  -0x10(%ebp)
  800d9e:	ff 75 0c             	pushl  0xc(%ebp)
  800da1:	ff 75 08             	pushl  0x8(%ebp)
  800da4:	e8 00 fb ff ff       	call   8008a9 <printnum>
  800da9:	83 c4 20             	add    $0x20,%esp
			break;
  800dac:	eb 46                	jmp    800df4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800dae:	83 ec 08             	sub    $0x8,%esp
  800db1:	ff 75 0c             	pushl  0xc(%ebp)
  800db4:	53                   	push   %ebx
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	ff d0                	call   *%eax
  800dba:	83 c4 10             	add    $0x10,%esp
			break;
  800dbd:	eb 35                	jmp    800df4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800dbf:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800dc6:	eb 2c                	jmp    800df4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dc8:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800dcf:	eb 23                	jmp    800df4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800dd1:	83 ec 08             	sub    $0x8,%esp
  800dd4:	ff 75 0c             	pushl  0xc(%ebp)
  800dd7:	6a 25                	push   $0x25
  800dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddc:	ff d0                	call   *%eax
  800dde:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800de1:	ff 4d 10             	decl   0x10(%ebp)
  800de4:	eb 03                	jmp    800de9 <vprintfmt+0x3c3>
  800de6:	ff 4d 10             	decl   0x10(%ebp)
  800de9:	8b 45 10             	mov    0x10(%ebp),%eax
  800dec:	48                   	dec    %eax
  800ded:	8a 00                	mov    (%eax),%al
  800def:	3c 25                	cmp    $0x25,%al
  800df1:	75 f3                	jne    800de6 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800df3:	90                   	nop
		}
	}
  800df4:	e9 35 fc ff ff       	jmp    800a2e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800df9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800dfa:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800dfd:	5b                   	pop    %ebx
  800dfe:	5e                   	pop    %esi
  800dff:	5d                   	pop    %ebp
  800e00:	c3                   	ret    

00800e01 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e01:	55                   	push   %ebp
  800e02:	89 e5                	mov    %esp,%ebp
  800e04:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e07:	8d 45 10             	lea    0x10(%ebp),%eax
  800e0a:	83 c0 04             	add    $0x4,%eax
  800e0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e10:	8b 45 10             	mov    0x10(%ebp),%eax
  800e13:	ff 75 f4             	pushl  -0xc(%ebp)
  800e16:	50                   	push   %eax
  800e17:	ff 75 0c             	pushl  0xc(%ebp)
  800e1a:	ff 75 08             	pushl  0x8(%ebp)
  800e1d:	e8 04 fc ff ff       	call   800a26 <vprintfmt>
  800e22:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e25:	90                   	nop
  800e26:	c9                   	leave  
  800e27:	c3                   	ret    

00800e28 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e28:	55                   	push   %ebp
  800e29:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e2e:	8b 40 08             	mov    0x8(%eax),%eax
  800e31:	8d 50 01             	lea    0x1(%eax),%edx
  800e34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e37:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3d:	8b 10                	mov    (%eax),%edx
  800e3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e42:	8b 40 04             	mov    0x4(%eax),%eax
  800e45:	39 c2                	cmp    %eax,%edx
  800e47:	73 12                	jae    800e5b <sprintputch+0x33>
		*b->buf++ = ch;
  800e49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4c:	8b 00                	mov    (%eax),%eax
  800e4e:	8d 48 01             	lea    0x1(%eax),%ecx
  800e51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e54:	89 0a                	mov    %ecx,(%edx)
  800e56:	8b 55 08             	mov    0x8(%ebp),%edx
  800e59:	88 10                	mov    %dl,(%eax)
}
  800e5b:	90                   	nop
  800e5c:	5d                   	pop    %ebp
  800e5d:	c3                   	ret    

00800e5e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e5e:	55                   	push   %ebp
  800e5f:	89 e5                	mov    %esp,%ebp
  800e61:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	01 d0                	add    %edx,%eax
  800e75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e78:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e7f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e83:	74 06                	je     800e8b <vsnprintf+0x2d>
  800e85:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e89:	7f 07                	jg     800e92 <vsnprintf+0x34>
		return -E_INVAL;
  800e8b:	b8 03 00 00 00       	mov    $0x3,%eax
  800e90:	eb 20                	jmp    800eb2 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e92:	ff 75 14             	pushl  0x14(%ebp)
  800e95:	ff 75 10             	pushl  0x10(%ebp)
  800e98:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e9b:	50                   	push   %eax
  800e9c:	68 28 0e 80 00       	push   $0x800e28
  800ea1:	e8 80 fb ff ff       	call   800a26 <vprintfmt>
  800ea6:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ea9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800eac:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800eaf:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800eb2:	c9                   	leave  
  800eb3:	c3                   	ret    

00800eb4 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800eb4:	55                   	push   %ebp
  800eb5:	89 e5                	mov    %esp,%ebp
  800eb7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800eba:	8d 45 10             	lea    0x10(%ebp),%eax
  800ebd:	83 c0 04             	add    $0x4,%eax
  800ec0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ec3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec6:	ff 75 f4             	pushl  -0xc(%ebp)
  800ec9:	50                   	push   %eax
  800eca:	ff 75 0c             	pushl  0xc(%ebp)
  800ecd:	ff 75 08             	pushl  0x8(%ebp)
  800ed0:	e8 89 ff ff ff       	call   800e5e <vsnprintf>
  800ed5:	83 c4 10             	add    $0x10,%esp
  800ed8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800edb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ede:	c9                   	leave  
  800edf:	c3                   	ret    

00800ee0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ee0:	55                   	push   %ebp
  800ee1:	89 e5                	mov    %esp,%ebp
  800ee3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ee6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800eed:	eb 06                	jmp    800ef5 <strlen+0x15>
		n++;
  800eef:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ef2:	ff 45 08             	incl   0x8(%ebp)
  800ef5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef8:	8a 00                	mov    (%eax),%al
  800efa:	84 c0                	test   %al,%al
  800efc:	75 f1                	jne    800eef <strlen+0xf>
		n++;
	return n;
  800efe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f01:	c9                   	leave  
  800f02:	c3                   	ret    

00800f03 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f03:	55                   	push   %ebp
  800f04:	89 e5                	mov    %esp,%ebp
  800f06:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f09:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f10:	eb 09                	jmp    800f1b <strnlen+0x18>
		n++;
  800f12:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f15:	ff 45 08             	incl   0x8(%ebp)
  800f18:	ff 4d 0c             	decl   0xc(%ebp)
  800f1b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f1f:	74 09                	je     800f2a <strnlen+0x27>
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	8a 00                	mov    (%eax),%al
  800f26:	84 c0                	test   %al,%al
  800f28:	75 e8                	jne    800f12 <strnlen+0xf>
		n++;
	return n;
  800f2a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f2d:	c9                   	leave  
  800f2e:	c3                   	ret    

00800f2f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f2f:	55                   	push   %ebp
  800f30:	89 e5                	mov    %esp,%ebp
  800f32:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f35:	8b 45 08             	mov    0x8(%ebp),%eax
  800f38:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f3b:	90                   	nop
  800f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3f:	8d 50 01             	lea    0x1(%eax),%edx
  800f42:	89 55 08             	mov    %edx,0x8(%ebp)
  800f45:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f48:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f4b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f4e:	8a 12                	mov    (%edx),%dl
  800f50:	88 10                	mov    %dl,(%eax)
  800f52:	8a 00                	mov    (%eax),%al
  800f54:	84 c0                	test   %al,%al
  800f56:	75 e4                	jne    800f3c <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f58:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f5b:	c9                   	leave  
  800f5c:	c3                   	ret    

00800f5d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f5d:	55                   	push   %ebp
  800f5e:	89 e5                	mov    %esp,%ebp
  800f60:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f63:	8b 45 08             	mov    0x8(%ebp),%eax
  800f66:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f69:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f70:	eb 1f                	jmp    800f91 <strncpy+0x34>
		*dst++ = *src;
  800f72:	8b 45 08             	mov    0x8(%ebp),%eax
  800f75:	8d 50 01             	lea    0x1(%eax),%edx
  800f78:	89 55 08             	mov    %edx,0x8(%ebp)
  800f7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f7e:	8a 12                	mov    (%edx),%dl
  800f80:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f85:	8a 00                	mov    (%eax),%al
  800f87:	84 c0                	test   %al,%al
  800f89:	74 03                	je     800f8e <strncpy+0x31>
			src++;
  800f8b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f8e:	ff 45 fc             	incl   -0x4(%ebp)
  800f91:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f94:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f97:	72 d9                	jb     800f72 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f99:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f9c:	c9                   	leave  
  800f9d:	c3                   	ret    

00800f9e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f9e:	55                   	push   %ebp
  800f9f:	89 e5                	mov    %esp,%ebp
  800fa1:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800faa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fae:	74 30                	je     800fe0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fb0:	eb 16                	jmp    800fc8 <strlcpy+0x2a>
			*dst++ = *src++;
  800fb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb5:	8d 50 01             	lea    0x1(%eax),%edx
  800fb8:	89 55 08             	mov    %edx,0x8(%ebp)
  800fbb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fbe:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fc4:	8a 12                	mov    (%edx),%dl
  800fc6:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fc8:	ff 4d 10             	decl   0x10(%ebp)
  800fcb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcf:	74 09                	je     800fda <strlcpy+0x3c>
  800fd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd4:	8a 00                	mov    (%eax),%al
  800fd6:	84 c0                	test   %al,%al
  800fd8:	75 d8                	jne    800fb2 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fda:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdd:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fe0:	8b 55 08             	mov    0x8(%ebp),%edx
  800fe3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe6:	29 c2                	sub    %eax,%edx
  800fe8:	89 d0                	mov    %edx,%eax
}
  800fea:	c9                   	leave  
  800feb:	c3                   	ret    

00800fec <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fec:	55                   	push   %ebp
  800fed:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fef:	eb 06                	jmp    800ff7 <strcmp+0xb>
		p++, q++;
  800ff1:	ff 45 08             	incl   0x8(%ebp)
  800ff4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	8a 00                	mov    (%eax),%al
  800ffc:	84 c0                	test   %al,%al
  800ffe:	74 0e                	je     80100e <strcmp+0x22>
  801000:	8b 45 08             	mov    0x8(%ebp),%eax
  801003:	8a 10                	mov    (%eax),%dl
  801005:	8b 45 0c             	mov    0xc(%ebp),%eax
  801008:	8a 00                	mov    (%eax),%al
  80100a:	38 c2                	cmp    %al,%dl
  80100c:	74 e3                	je     800ff1 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80100e:	8b 45 08             	mov    0x8(%ebp),%eax
  801011:	8a 00                	mov    (%eax),%al
  801013:	0f b6 d0             	movzbl %al,%edx
  801016:	8b 45 0c             	mov    0xc(%ebp),%eax
  801019:	8a 00                	mov    (%eax),%al
  80101b:	0f b6 c0             	movzbl %al,%eax
  80101e:	29 c2                	sub    %eax,%edx
  801020:	89 d0                	mov    %edx,%eax
}
  801022:	5d                   	pop    %ebp
  801023:	c3                   	ret    

00801024 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801024:	55                   	push   %ebp
  801025:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801027:	eb 09                	jmp    801032 <strncmp+0xe>
		n--, p++, q++;
  801029:	ff 4d 10             	decl   0x10(%ebp)
  80102c:	ff 45 08             	incl   0x8(%ebp)
  80102f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801032:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801036:	74 17                	je     80104f <strncmp+0x2b>
  801038:	8b 45 08             	mov    0x8(%ebp),%eax
  80103b:	8a 00                	mov    (%eax),%al
  80103d:	84 c0                	test   %al,%al
  80103f:	74 0e                	je     80104f <strncmp+0x2b>
  801041:	8b 45 08             	mov    0x8(%ebp),%eax
  801044:	8a 10                	mov    (%eax),%dl
  801046:	8b 45 0c             	mov    0xc(%ebp),%eax
  801049:	8a 00                	mov    (%eax),%al
  80104b:	38 c2                	cmp    %al,%dl
  80104d:	74 da                	je     801029 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80104f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801053:	75 07                	jne    80105c <strncmp+0x38>
		return 0;
  801055:	b8 00 00 00 00       	mov    $0x0,%eax
  80105a:	eb 14                	jmp    801070 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80105c:	8b 45 08             	mov    0x8(%ebp),%eax
  80105f:	8a 00                	mov    (%eax),%al
  801061:	0f b6 d0             	movzbl %al,%edx
  801064:	8b 45 0c             	mov    0xc(%ebp),%eax
  801067:	8a 00                	mov    (%eax),%al
  801069:	0f b6 c0             	movzbl %al,%eax
  80106c:	29 c2                	sub    %eax,%edx
  80106e:	89 d0                	mov    %edx,%eax
}
  801070:	5d                   	pop    %ebp
  801071:	c3                   	ret    

00801072 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801072:	55                   	push   %ebp
  801073:	89 e5                	mov    %esp,%ebp
  801075:	83 ec 04             	sub    $0x4,%esp
  801078:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80107e:	eb 12                	jmp    801092 <strchr+0x20>
		if (*s == c)
  801080:	8b 45 08             	mov    0x8(%ebp),%eax
  801083:	8a 00                	mov    (%eax),%al
  801085:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801088:	75 05                	jne    80108f <strchr+0x1d>
			return (char *) s;
  80108a:	8b 45 08             	mov    0x8(%ebp),%eax
  80108d:	eb 11                	jmp    8010a0 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80108f:	ff 45 08             	incl   0x8(%ebp)
  801092:	8b 45 08             	mov    0x8(%ebp),%eax
  801095:	8a 00                	mov    (%eax),%al
  801097:	84 c0                	test   %al,%al
  801099:	75 e5                	jne    801080 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80109b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010a0:	c9                   	leave  
  8010a1:	c3                   	ret    

008010a2 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010a2:	55                   	push   %ebp
  8010a3:	89 e5                	mov    %esp,%ebp
  8010a5:	83 ec 04             	sub    $0x4,%esp
  8010a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ab:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010ae:	eb 0d                	jmp    8010bd <strfind+0x1b>
		if (*s == c)
  8010b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b3:	8a 00                	mov    (%eax),%al
  8010b5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010b8:	74 0e                	je     8010c8 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010ba:	ff 45 08             	incl   0x8(%ebp)
  8010bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c0:	8a 00                	mov    (%eax),%al
  8010c2:	84 c0                	test   %al,%al
  8010c4:	75 ea                	jne    8010b0 <strfind+0xe>
  8010c6:	eb 01                	jmp    8010c9 <strfind+0x27>
		if (*s == c)
			break;
  8010c8:	90                   	nop
	return (char *) s;
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010cc:	c9                   	leave  
  8010cd:	c3                   	ret    

008010ce <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010ce:	55                   	push   %ebp
  8010cf:	89 e5                	mov    %esp,%ebp
  8010d1:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010da:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010de:	76 63                	jbe    801143 <memset+0x75>
		uint64 data_block = c;
  8010e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e3:	99                   	cltd   
  8010e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010e7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f0:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010f4:	c1 e0 08             	shl    $0x8,%eax
  8010f7:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010fa:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801100:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801103:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801107:	c1 e0 10             	shl    $0x10,%eax
  80110a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80110d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801113:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801116:	89 c2                	mov    %eax,%edx
  801118:	b8 00 00 00 00       	mov    $0x0,%eax
  80111d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801120:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801123:	eb 18                	jmp    80113d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801125:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801128:	8d 41 08             	lea    0x8(%ecx),%eax
  80112b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80112e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801131:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801134:	89 01                	mov    %eax,(%ecx)
  801136:	89 51 04             	mov    %edx,0x4(%ecx)
  801139:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80113d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801141:	77 e2                	ja     801125 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801143:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801147:	74 23                	je     80116c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801149:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80114c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80114f:	eb 0e                	jmp    80115f <memset+0x91>
			*p8++ = (uint8)c;
  801151:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801154:	8d 50 01             	lea    0x1(%eax),%edx
  801157:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80115a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80115d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80115f:	8b 45 10             	mov    0x10(%ebp),%eax
  801162:	8d 50 ff             	lea    -0x1(%eax),%edx
  801165:	89 55 10             	mov    %edx,0x10(%ebp)
  801168:	85 c0                	test   %eax,%eax
  80116a:	75 e5                	jne    801151 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80116f:	c9                   	leave  
  801170:	c3                   	ret    

00801171 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801171:	55                   	push   %ebp
  801172:	89 e5                	mov    %esp,%ebp
  801174:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801177:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801183:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801187:	76 24                	jbe    8011ad <memcpy+0x3c>
		while(n >= 8){
  801189:	eb 1c                	jmp    8011a7 <memcpy+0x36>
			*d64 = *s64;
  80118b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80118e:	8b 50 04             	mov    0x4(%eax),%edx
  801191:	8b 00                	mov    (%eax),%eax
  801193:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801196:	89 01                	mov    %eax,(%ecx)
  801198:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80119b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80119f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011a3:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011a7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011ab:	77 de                	ja     80118b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011ad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b1:	74 31                	je     8011e4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011b9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011bf:	eb 16                	jmp    8011d7 <memcpy+0x66>
			*d8++ = *s8++;
  8011c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011c4:	8d 50 01             	lea    0x1(%eax),%edx
  8011c7:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011cd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011d0:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011d3:	8a 12                	mov    (%edx),%dl
  8011d5:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011dd:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e0:	85 c0                	test   %eax,%eax
  8011e2:	75 dd                	jne    8011c1 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011e4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011e7:	c9                   	leave  
  8011e8:	c3                   	ret    

008011e9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011e9:	55                   	push   %ebp
  8011ea:	89 e5                	mov    %esp,%ebp
  8011ec:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011fe:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801201:	73 50                	jae    801253 <memmove+0x6a>
  801203:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801206:	8b 45 10             	mov    0x10(%ebp),%eax
  801209:	01 d0                	add    %edx,%eax
  80120b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80120e:	76 43                	jbe    801253 <memmove+0x6a>
		s += n;
  801210:	8b 45 10             	mov    0x10(%ebp),%eax
  801213:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801216:	8b 45 10             	mov    0x10(%ebp),%eax
  801219:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80121c:	eb 10                	jmp    80122e <memmove+0x45>
			*--d = *--s;
  80121e:	ff 4d f8             	decl   -0x8(%ebp)
  801221:	ff 4d fc             	decl   -0x4(%ebp)
  801224:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801227:	8a 10                	mov    (%eax),%dl
  801229:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80122e:	8b 45 10             	mov    0x10(%ebp),%eax
  801231:	8d 50 ff             	lea    -0x1(%eax),%edx
  801234:	89 55 10             	mov    %edx,0x10(%ebp)
  801237:	85 c0                	test   %eax,%eax
  801239:	75 e3                	jne    80121e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80123b:	eb 23                	jmp    801260 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80123d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801240:	8d 50 01             	lea    0x1(%eax),%edx
  801243:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801246:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801249:	8d 4a 01             	lea    0x1(%edx),%ecx
  80124c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80124f:	8a 12                	mov    (%edx),%dl
  801251:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801253:	8b 45 10             	mov    0x10(%ebp),%eax
  801256:	8d 50 ff             	lea    -0x1(%eax),%edx
  801259:	89 55 10             	mov    %edx,0x10(%ebp)
  80125c:	85 c0                	test   %eax,%eax
  80125e:	75 dd                	jne    80123d <memmove+0x54>
			*d++ = *s++;

	return dst;
  801260:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801263:	c9                   	leave  
  801264:	c3                   	ret    

00801265 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801265:	55                   	push   %ebp
  801266:	89 e5                	mov    %esp,%ebp
  801268:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801271:	8b 45 0c             	mov    0xc(%ebp),%eax
  801274:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801277:	eb 2a                	jmp    8012a3 <memcmp+0x3e>
		if (*s1 != *s2)
  801279:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80127c:	8a 10                	mov    (%eax),%dl
  80127e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801281:	8a 00                	mov    (%eax),%al
  801283:	38 c2                	cmp    %al,%dl
  801285:	74 16                	je     80129d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801287:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80128a:	8a 00                	mov    (%eax),%al
  80128c:	0f b6 d0             	movzbl %al,%edx
  80128f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801292:	8a 00                	mov    (%eax),%al
  801294:	0f b6 c0             	movzbl %al,%eax
  801297:	29 c2                	sub    %eax,%edx
  801299:	89 d0                	mov    %edx,%eax
  80129b:	eb 18                	jmp    8012b5 <memcmp+0x50>
		s1++, s2++;
  80129d:	ff 45 fc             	incl   -0x4(%ebp)
  8012a0:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012a9:	89 55 10             	mov    %edx,0x10(%ebp)
  8012ac:	85 c0                	test   %eax,%eax
  8012ae:	75 c9                	jne    801279 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012b0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012b5:	c9                   	leave  
  8012b6:	c3                   	ret    

008012b7 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012b7:	55                   	push   %ebp
  8012b8:	89 e5                	mov    %esp,%ebp
  8012ba:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8012c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c3:	01 d0                	add    %edx,%eax
  8012c5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012c8:	eb 15                	jmp    8012df <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cd:	8a 00                	mov    (%eax),%al
  8012cf:	0f b6 d0             	movzbl %al,%edx
  8012d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d5:	0f b6 c0             	movzbl %al,%eax
  8012d8:	39 c2                	cmp    %eax,%edx
  8012da:	74 0d                	je     8012e9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012dc:	ff 45 08             	incl   0x8(%ebp)
  8012df:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012e5:	72 e3                	jb     8012ca <memfind+0x13>
  8012e7:	eb 01                	jmp    8012ea <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012e9:	90                   	nop
	return (void *) s;
  8012ea:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012ed:	c9                   	leave  
  8012ee:	c3                   	ret    

008012ef <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012ef:	55                   	push   %ebp
  8012f0:	89 e5                	mov    %esp,%ebp
  8012f2:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012f5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012fc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801303:	eb 03                	jmp    801308 <strtol+0x19>
		s++;
  801305:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801308:	8b 45 08             	mov    0x8(%ebp),%eax
  80130b:	8a 00                	mov    (%eax),%al
  80130d:	3c 20                	cmp    $0x20,%al
  80130f:	74 f4                	je     801305 <strtol+0x16>
  801311:	8b 45 08             	mov    0x8(%ebp),%eax
  801314:	8a 00                	mov    (%eax),%al
  801316:	3c 09                	cmp    $0x9,%al
  801318:	74 eb                	je     801305 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80131a:	8b 45 08             	mov    0x8(%ebp),%eax
  80131d:	8a 00                	mov    (%eax),%al
  80131f:	3c 2b                	cmp    $0x2b,%al
  801321:	75 05                	jne    801328 <strtol+0x39>
		s++;
  801323:	ff 45 08             	incl   0x8(%ebp)
  801326:	eb 13                	jmp    80133b <strtol+0x4c>
	else if (*s == '-')
  801328:	8b 45 08             	mov    0x8(%ebp),%eax
  80132b:	8a 00                	mov    (%eax),%al
  80132d:	3c 2d                	cmp    $0x2d,%al
  80132f:	75 0a                	jne    80133b <strtol+0x4c>
		s++, neg = 1;
  801331:	ff 45 08             	incl   0x8(%ebp)
  801334:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80133b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80133f:	74 06                	je     801347 <strtol+0x58>
  801341:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801345:	75 20                	jne    801367 <strtol+0x78>
  801347:	8b 45 08             	mov    0x8(%ebp),%eax
  80134a:	8a 00                	mov    (%eax),%al
  80134c:	3c 30                	cmp    $0x30,%al
  80134e:	75 17                	jne    801367 <strtol+0x78>
  801350:	8b 45 08             	mov    0x8(%ebp),%eax
  801353:	40                   	inc    %eax
  801354:	8a 00                	mov    (%eax),%al
  801356:	3c 78                	cmp    $0x78,%al
  801358:	75 0d                	jne    801367 <strtol+0x78>
		s += 2, base = 16;
  80135a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80135e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801365:	eb 28                	jmp    80138f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801367:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136b:	75 15                	jne    801382 <strtol+0x93>
  80136d:	8b 45 08             	mov    0x8(%ebp),%eax
  801370:	8a 00                	mov    (%eax),%al
  801372:	3c 30                	cmp    $0x30,%al
  801374:	75 0c                	jne    801382 <strtol+0x93>
		s++, base = 8;
  801376:	ff 45 08             	incl   0x8(%ebp)
  801379:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801380:	eb 0d                	jmp    80138f <strtol+0xa0>
	else if (base == 0)
  801382:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801386:	75 07                	jne    80138f <strtol+0xa0>
		base = 10;
  801388:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80138f:	8b 45 08             	mov    0x8(%ebp),%eax
  801392:	8a 00                	mov    (%eax),%al
  801394:	3c 2f                	cmp    $0x2f,%al
  801396:	7e 19                	jle    8013b1 <strtol+0xc2>
  801398:	8b 45 08             	mov    0x8(%ebp),%eax
  80139b:	8a 00                	mov    (%eax),%al
  80139d:	3c 39                	cmp    $0x39,%al
  80139f:	7f 10                	jg     8013b1 <strtol+0xc2>
			dig = *s - '0';
  8013a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a4:	8a 00                	mov    (%eax),%al
  8013a6:	0f be c0             	movsbl %al,%eax
  8013a9:	83 e8 30             	sub    $0x30,%eax
  8013ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013af:	eb 42                	jmp    8013f3 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b4:	8a 00                	mov    (%eax),%al
  8013b6:	3c 60                	cmp    $0x60,%al
  8013b8:	7e 19                	jle    8013d3 <strtol+0xe4>
  8013ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bd:	8a 00                	mov    (%eax),%al
  8013bf:	3c 7a                	cmp    $0x7a,%al
  8013c1:	7f 10                	jg     8013d3 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c6:	8a 00                	mov    (%eax),%al
  8013c8:	0f be c0             	movsbl %al,%eax
  8013cb:	83 e8 57             	sub    $0x57,%eax
  8013ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013d1:	eb 20                	jmp    8013f3 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d6:	8a 00                	mov    (%eax),%al
  8013d8:	3c 40                	cmp    $0x40,%al
  8013da:	7e 39                	jle    801415 <strtol+0x126>
  8013dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013df:	8a 00                	mov    (%eax),%al
  8013e1:	3c 5a                	cmp    $0x5a,%al
  8013e3:	7f 30                	jg     801415 <strtol+0x126>
			dig = *s - 'A' + 10;
  8013e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e8:	8a 00                	mov    (%eax),%al
  8013ea:	0f be c0             	movsbl %al,%eax
  8013ed:	83 e8 37             	sub    $0x37,%eax
  8013f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013f9:	7d 19                	jge    801414 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013fb:	ff 45 08             	incl   0x8(%ebp)
  8013fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801401:	0f af 45 10          	imul   0x10(%ebp),%eax
  801405:	89 c2                	mov    %eax,%edx
  801407:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80140a:	01 d0                	add    %edx,%eax
  80140c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80140f:	e9 7b ff ff ff       	jmp    80138f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801414:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801415:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801419:	74 08                	je     801423 <strtol+0x134>
		*endptr = (char *) s;
  80141b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141e:	8b 55 08             	mov    0x8(%ebp),%edx
  801421:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801423:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801427:	74 07                	je     801430 <strtol+0x141>
  801429:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80142c:	f7 d8                	neg    %eax
  80142e:	eb 03                	jmp    801433 <strtol+0x144>
  801430:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801433:	c9                   	leave  
  801434:	c3                   	ret    

00801435 <ltostr>:

void
ltostr(long value, char *str)
{
  801435:	55                   	push   %ebp
  801436:	89 e5                	mov    %esp,%ebp
  801438:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80143b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801442:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801449:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80144d:	79 13                	jns    801462 <ltostr+0x2d>
	{
		neg = 1;
  80144f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801456:	8b 45 0c             	mov    0xc(%ebp),%eax
  801459:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80145c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80145f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801462:	8b 45 08             	mov    0x8(%ebp),%eax
  801465:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80146a:	99                   	cltd   
  80146b:	f7 f9                	idiv   %ecx
  80146d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801470:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801473:	8d 50 01             	lea    0x1(%eax),%edx
  801476:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801479:	89 c2                	mov    %eax,%edx
  80147b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147e:	01 d0                	add    %edx,%eax
  801480:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801483:	83 c2 30             	add    $0x30,%edx
  801486:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801488:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80148b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801490:	f7 e9                	imul   %ecx
  801492:	c1 fa 02             	sar    $0x2,%edx
  801495:	89 c8                	mov    %ecx,%eax
  801497:	c1 f8 1f             	sar    $0x1f,%eax
  80149a:	29 c2                	sub    %eax,%edx
  80149c:	89 d0                	mov    %edx,%eax
  80149e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014a1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014a5:	75 bb                	jne    801462 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014a7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014b1:	48                   	dec    %eax
  8014b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014b5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014b9:	74 3d                	je     8014f8 <ltostr+0xc3>
		start = 1 ;
  8014bb:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014c2:	eb 34                	jmp    8014f8 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ca:	01 d0                	add    %edx,%eax
  8014cc:	8a 00                	mov    (%eax),%al
  8014ce:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d7:	01 c2                	add    %eax,%edx
  8014d9:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014df:	01 c8                	add    %ecx,%eax
  8014e1:	8a 00                	mov    (%eax),%al
  8014e3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014e5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014eb:	01 c2                	add    %eax,%edx
  8014ed:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014f0:	88 02                	mov    %al,(%edx)
		start++ ;
  8014f2:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014f5:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014fb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014fe:	7c c4                	jl     8014c4 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801500:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801503:	8b 45 0c             	mov    0xc(%ebp),%eax
  801506:	01 d0                	add    %edx,%eax
  801508:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80150b:	90                   	nop
  80150c:	c9                   	leave  
  80150d:	c3                   	ret    

0080150e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80150e:	55                   	push   %ebp
  80150f:	89 e5                	mov    %esp,%ebp
  801511:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801514:	ff 75 08             	pushl  0x8(%ebp)
  801517:	e8 c4 f9 ff ff       	call   800ee0 <strlen>
  80151c:	83 c4 04             	add    $0x4,%esp
  80151f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801522:	ff 75 0c             	pushl  0xc(%ebp)
  801525:	e8 b6 f9 ff ff       	call   800ee0 <strlen>
  80152a:	83 c4 04             	add    $0x4,%esp
  80152d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801530:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801537:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80153e:	eb 17                	jmp    801557 <strcconcat+0x49>
		final[s] = str1[s] ;
  801540:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801543:	8b 45 10             	mov    0x10(%ebp),%eax
  801546:	01 c2                	add    %eax,%edx
  801548:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80154b:	8b 45 08             	mov    0x8(%ebp),%eax
  80154e:	01 c8                	add    %ecx,%eax
  801550:	8a 00                	mov    (%eax),%al
  801552:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801554:	ff 45 fc             	incl   -0x4(%ebp)
  801557:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80155a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80155d:	7c e1                	jl     801540 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80155f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801566:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80156d:	eb 1f                	jmp    80158e <strcconcat+0x80>
		final[s++] = str2[i] ;
  80156f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801572:	8d 50 01             	lea    0x1(%eax),%edx
  801575:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801578:	89 c2                	mov    %eax,%edx
  80157a:	8b 45 10             	mov    0x10(%ebp),%eax
  80157d:	01 c2                	add    %eax,%edx
  80157f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801582:	8b 45 0c             	mov    0xc(%ebp),%eax
  801585:	01 c8                	add    %ecx,%eax
  801587:	8a 00                	mov    (%eax),%al
  801589:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80158b:	ff 45 f8             	incl   -0x8(%ebp)
  80158e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801591:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801594:	7c d9                	jl     80156f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801596:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801599:	8b 45 10             	mov    0x10(%ebp),%eax
  80159c:	01 d0                	add    %edx,%eax
  80159e:	c6 00 00             	movb   $0x0,(%eax)
}
  8015a1:	90                   	nop
  8015a2:	c9                   	leave  
  8015a3:	c3                   	ret    

008015a4 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015a4:	55                   	push   %ebp
  8015a5:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8015aa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8015b3:	8b 00                	mov    (%eax),%eax
  8015b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8015bf:	01 d0                	add    %edx,%eax
  8015c1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015c7:	eb 0c                	jmp    8015d5 <strsplit+0x31>
			*string++ = 0;
  8015c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cc:	8d 50 01             	lea    0x1(%eax),%edx
  8015cf:	89 55 08             	mov    %edx,0x8(%ebp)
  8015d2:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d8:	8a 00                	mov    (%eax),%al
  8015da:	84 c0                	test   %al,%al
  8015dc:	74 18                	je     8015f6 <strsplit+0x52>
  8015de:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e1:	8a 00                	mov    (%eax),%al
  8015e3:	0f be c0             	movsbl %al,%eax
  8015e6:	50                   	push   %eax
  8015e7:	ff 75 0c             	pushl  0xc(%ebp)
  8015ea:	e8 83 fa ff ff       	call   801072 <strchr>
  8015ef:	83 c4 08             	add    $0x8,%esp
  8015f2:	85 c0                	test   %eax,%eax
  8015f4:	75 d3                	jne    8015c9 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f9:	8a 00                	mov    (%eax),%al
  8015fb:	84 c0                	test   %al,%al
  8015fd:	74 5a                	je     801659 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015ff:	8b 45 14             	mov    0x14(%ebp),%eax
  801602:	8b 00                	mov    (%eax),%eax
  801604:	83 f8 0f             	cmp    $0xf,%eax
  801607:	75 07                	jne    801610 <strsplit+0x6c>
		{
			return 0;
  801609:	b8 00 00 00 00       	mov    $0x0,%eax
  80160e:	eb 66                	jmp    801676 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801610:	8b 45 14             	mov    0x14(%ebp),%eax
  801613:	8b 00                	mov    (%eax),%eax
  801615:	8d 48 01             	lea    0x1(%eax),%ecx
  801618:	8b 55 14             	mov    0x14(%ebp),%edx
  80161b:	89 0a                	mov    %ecx,(%edx)
  80161d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801624:	8b 45 10             	mov    0x10(%ebp),%eax
  801627:	01 c2                	add    %eax,%edx
  801629:	8b 45 08             	mov    0x8(%ebp),%eax
  80162c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80162e:	eb 03                	jmp    801633 <strsplit+0x8f>
			string++;
  801630:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	8a 00                	mov    (%eax),%al
  801638:	84 c0                	test   %al,%al
  80163a:	74 8b                	je     8015c7 <strsplit+0x23>
  80163c:	8b 45 08             	mov    0x8(%ebp),%eax
  80163f:	8a 00                	mov    (%eax),%al
  801641:	0f be c0             	movsbl %al,%eax
  801644:	50                   	push   %eax
  801645:	ff 75 0c             	pushl  0xc(%ebp)
  801648:	e8 25 fa ff ff       	call   801072 <strchr>
  80164d:	83 c4 08             	add    $0x8,%esp
  801650:	85 c0                	test   %eax,%eax
  801652:	74 dc                	je     801630 <strsplit+0x8c>
			string++;
	}
  801654:	e9 6e ff ff ff       	jmp    8015c7 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801659:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80165a:	8b 45 14             	mov    0x14(%ebp),%eax
  80165d:	8b 00                	mov    (%eax),%eax
  80165f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801666:	8b 45 10             	mov    0x10(%ebp),%eax
  801669:	01 d0                	add    %edx,%eax
  80166b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801671:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801676:	c9                   	leave  
  801677:	c3                   	ret    

00801678 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801678:	55                   	push   %ebp
  801679:	89 e5                	mov    %esp,%ebp
  80167b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80167e:	8b 45 08             	mov    0x8(%ebp),%eax
  801681:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801684:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80168b:	eb 4a                	jmp    8016d7 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80168d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
  801693:	01 c2                	add    %eax,%edx
  801695:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801698:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169b:	01 c8                	add    %ecx,%eax
  80169d:	8a 00                	mov    (%eax),%al
  80169f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a7:	01 d0                	add    %edx,%eax
  8016a9:	8a 00                	mov    (%eax),%al
  8016ab:	3c 40                	cmp    $0x40,%al
  8016ad:	7e 25                	jle    8016d4 <str2lower+0x5c>
  8016af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b5:	01 d0                	add    %edx,%eax
  8016b7:	8a 00                	mov    (%eax),%al
  8016b9:	3c 5a                	cmp    $0x5a,%al
  8016bb:	7f 17                	jg     8016d4 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c3:	01 d0                	add    %edx,%eax
  8016c5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8016cb:	01 ca                	add    %ecx,%edx
  8016cd:	8a 12                	mov    (%edx),%dl
  8016cf:	83 c2 20             	add    $0x20,%edx
  8016d2:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016d4:	ff 45 fc             	incl   -0x4(%ebp)
  8016d7:	ff 75 0c             	pushl  0xc(%ebp)
  8016da:	e8 01 f8 ff ff       	call   800ee0 <strlen>
  8016df:	83 c4 04             	add    $0x4,%esp
  8016e2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016e5:	7f a6                	jg     80168d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016ea:	c9                   	leave  
  8016eb:	c3                   	ret    

008016ec <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8016ec:	55                   	push   %ebp
  8016ed:	89 e5                	mov    %esp,%ebp
  8016ef:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8016f2:	a1 08 40 80 00       	mov    0x804008,%eax
  8016f7:	85 c0                	test   %eax,%eax
  8016f9:	74 2d                	je     801728 <uheap_init+0x3c>
	{
		buddy_init();
  8016fb:	e8 87 06 00 00       	call   801d87 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801700:	e8 31 05 00 00       	call   801c36 <sys_get_uheap_strategy>
  801705:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  80170a:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801711:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801714:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  80171b:	00 00 80 
		__firstTimeFlag = 0;
  80171e:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801725:	00 00 00 
	}
}
  801728:	90                   	nop
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
  80172e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801731:	83 ec 04             	sub    $0x4,%esp
  801734:	68 28 30 80 00       	push   $0x803028
  801739:	6a 25                	push   $0x25
  80173b:	68 59 30 80 00       	push   $0x803059
  801740:	e8 f4 ed ff ff       	call   800539 <_panic>

00801745 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801745:	55                   	push   %ebp
  801746:	89 e5                	mov    %esp,%ebp
  801748:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  80174b:	83 ec 04             	sub    $0x4,%esp
  80174e:	68 68 30 80 00       	push   $0x803068
  801753:	6a 2f                	push   $0x2f
  801755:	68 59 30 80 00       	push   $0x803059
  80175a:	e8 da ed ff ff       	call   800539 <_panic>

0080175f <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80175f:	55                   	push   %ebp
  801760:	89 e5                	mov    %esp,%ebp
  801762:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801765:	e8 82 ff ff ff       	call   8016ec <uheap_init>
	if (size == 0) return NULL ;
  80176a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80176e:	75 07                	jne    801777 <malloc+0x18>
  801770:	b8 00 00 00 00       	mov    $0x0,%eax
  801775:	eb 14                	jmp    80178b <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801777:	83 ec 04             	sub    $0x4,%esp
  80177a:	68 9c 30 80 00       	push   $0x80309c
  80177f:	6a 43                	push   $0x43
  801781:	68 59 30 80 00       	push   $0x803059
  801786:	e8 ae ed ff ff       	call   800539 <_panic>
}
  80178b:	c9                   	leave  
  80178c:	c3                   	ret    

0080178d <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80178d:	55                   	push   %ebp
  80178e:	89 e5                	mov    %esp,%ebp
  801790:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801793:	83 ec 04             	sub    $0x4,%esp
  801796:	68 c4 30 80 00       	push   $0x8030c4
  80179b:	6a 4e                	push   $0x4e
  80179d:	68 59 30 80 00       	push   $0x803059
  8017a2:	e8 92 ed ff ff       	call   800539 <_panic>

008017a7 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8017a7:	55                   	push   %ebp
  8017a8:	89 e5                	mov    %esp,%ebp
  8017aa:	83 ec 18             	sub    $0x18,%esp
  8017ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8017b0:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017b3:	e8 34 ff ff ff       	call   8016ec <uheap_init>
	if (size == 0) return NULL ;
  8017b8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8017bc:	75 07                	jne    8017c5 <smalloc+0x1e>
  8017be:	b8 00 00 00 00       	mov    $0x0,%eax
  8017c3:	eb 14                	jmp    8017d9 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8017c5:	83 ec 04             	sub    $0x4,%esp
  8017c8:	68 e8 30 80 00       	push   $0x8030e8
  8017cd:	6a 5f                	push   $0x5f
  8017cf:	68 59 30 80 00       	push   $0x803059
  8017d4:	e8 60 ed ff ff       	call   800539 <_panic>
}
  8017d9:	c9                   	leave  
  8017da:	c3                   	ret    

008017db <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8017db:	55                   	push   %ebp
  8017dc:	89 e5                	mov    %esp,%ebp
  8017de:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017e1:	e8 06 ff ff ff       	call   8016ec <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8017e6:	83 ec 04             	sub    $0x4,%esp
  8017e9:	68 10 31 80 00       	push   $0x803110
  8017ee:	6a 6f                	push   $0x6f
  8017f0:	68 59 30 80 00       	push   $0x803059
  8017f5:	e8 3f ed ff ff       	call   800539 <_panic>

008017fa <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8017fa:	55                   	push   %ebp
  8017fb:	89 e5                	mov    %esp,%ebp
  8017fd:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801800:	83 ec 04             	sub    $0x4,%esp
  801803:	68 34 31 80 00       	push   $0x803134
  801808:	6a 7e                	push   $0x7e
  80180a:	68 59 30 80 00       	push   $0x803059
  80180f:	e8 25 ed ff ff       	call   800539 <_panic>

00801814 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801814:	55                   	push   %ebp
  801815:	89 e5                	mov    %esp,%ebp
  801817:	57                   	push   %edi
  801818:	56                   	push   %esi
  801819:	53                   	push   %ebx
  80181a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80181d:	8b 45 08             	mov    0x8(%ebp),%eax
  801820:	8b 55 0c             	mov    0xc(%ebp),%edx
  801823:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801826:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801829:	8b 7d 18             	mov    0x18(%ebp),%edi
  80182c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80182f:	cd 30                	int    $0x30
  801831:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801834:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801837:	83 c4 10             	add    $0x10,%esp
  80183a:	5b                   	pop    %ebx
  80183b:	5e                   	pop    %esi
  80183c:	5f                   	pop    %edi
  80183d:	5d                   	pop    %ebp
  80183e:	c3                   	ret    

0080183f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80183f:	55                   	push   %ebp
  801840:	89 e5                	mov    %esp,%ebp
  801842:	83 ec 04             	sub    $0x4,%esp
  801845:	8b 45 10             	mov    0x10(%ebp),%eax
  801848:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80184b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80184e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801852:	8b 45 08             	mov    0x8(%ebp),%eax
  801855:	6a 00                	push   $0x0
  801857:	51                   	push   %ecx
  801858:	52                   	push   %edx
  801859:	ff 75 0c             	pushl  0xc(%ebp)
  80185c:	50                   	push   %eax
  80185d:	6a 00                	push   $0x0
  80185f:	e8 b0 ff ff ff       	call   801814 <syscall>
  801864:	83 c4 18             	add    $0x18,%esp
}
  801867:	90                   	nop
  801868:	c9                   	leave  
  801869:	c3                   	ret    

0080186a <sys_cgetc>:

int
sys_cgetc(void)
{
  80186a:	55                   	push   %ebp
  80186b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	6a 02                	push   $0x2
  801879:	e8 96 ff ff ff       	call   801814 <syscall>
  80187e:	83 c4 18             	add    $0x18,%esp
}
  801881:	c9                   	leave  
  801882:	c3                   	ret    

00801883 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801883:	55                   	push   %ebp
  801884:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801886:	6a 00                	push   $0x0
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	6a 03                	push   $0x3
  801892:	e8 7d ff ff ff       	call   801814 <syscall>
  801897:	83 c4 18             	add    $0x18,%esp
}
  80189a:	90                   	nop
  80189b:	c9                   	leave  
  80189c:	c3                   	ret    

0080189d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80189d:	55                   	push   %ebp
  80189e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 00                	push   $0x0
  8018a4:	6a 00                	push   $0x0
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 04                	push   $0x4
  8018ac:	e8 63 ff ff ff       	call   801814 <syscall>
  8018b1:	83 c4 18             	add    $0x18,%esp
}
  8018b4:	90                   	nop
  8018b5:	c9                   	leave  
  8018b6:	c3                   	ret    

008018b7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8018b7:	55                   	push   %ebp
  8018b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8018ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c0:	6a 00                	push   $0x0
  8018c2:	6a 00                	push   $0x0
  8018c4:	6a 00                	push   $0x0
  8018c6:	52                   	push   %edx
  8018c7:	50                   	push   %eax
  8018c8:	6a 08                	push   $0x8
  8018ca:	e8 45 ff ff ff       	call   801814 <syscall>
  8018cf:	83 c4 18             	add    $0x18,%esp
}
  8018d2:	c9                   	leave  
  8018d3:	c3                   	ret    

008018d4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8018d4:	55                   	push   %ebp
  8018d5:	89 e5                	mov    %esp,%ebp
  8018d7:	56                   	push   %esi
  8018d8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8018d9:	8b 75 18             	mov    0x18(%ebp),%esi
  8018dc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018df:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e8:	56                   	push   %esi
  8018e9:	53                   	push   %ebx
  8018ea:	51                   	push   %ecx
  8018eb:	52                   	push   %edx
  8018ec:	50                   	push   %eax
  8018ed:	6a 09                	push   $0x9
  8018ef:	e8 20 ff ff ff       	call   801814 <syscall>
  8018f4:	83 c4 18             	add    $0x18,%esp
}
  8018f7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8018fa:	5b                   	pop    %ebx
  8018fb:	5e                   	pop    %esi
  8018fc:	5d                   	pop    %ebp
  8018fd:	c3                   	ret    

008018fe <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8018fe:	55                   	push   %ebp
  8018ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801901:	6a 00                	push   $0x0
  801903:	6a 00                	push   $0x0
  801905:	6a 00                	push   $0x0
  801907:	6a 00                	push   $0x0
  801909:	ff 75 08             	pushl  0x8(%ebp)
  80190c:	6a 0a                	push   $0xa
  80190e:	e8 01 ff ff ff       	call   801814 <syscall>
  801913:	83 c4 18             	add    $0x18,%esp
}
  801916:	c9                   	leave  
  801917:	c3                   	ret    

00801918 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801918:	55                   	push   %ebp
  801919:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80191b:	6a 00                	push   $0x0
  80191d:	6a 00                	push   $0x0
  80191f:	6a 00                	push   $0x0
  801921:	ff 75 0c             	pushl  0xc(%ebp)
  801924:	ff 75 08             	pushl  0x8(%ebp)
  801927:	6a 0b                	push   $0xb
  801929:	e8 e6 fe ff ff       	call   801814 <syscall>
  80192e:	83 c4 18             	add    $0x18,%esp
}
  801931:	c9                   	leave  
  801932:	c3                   	ret    

00801933 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801933:	55                   	push   %ebp
  801934:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801936:	6a 00                	push   $0x0
  801938:	6a 00                	push   $0x0
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	6a 00                	push   $0x0
  801940:	6a 0c                	push   $0xc
  801942:	e8 cd fe ff ff       	call   801814 <syscall>
  801947:	83 c4 18             	add    $0x18,%esp
}
  80194a:	c9                   	leave  
  80194b:	c3                   	ret    

0080194c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80194c:	55                   	push   %ebp
  80194d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	6a 00                	push   $0x0
  801959:	6a 0d                	push   $0xd
  80195b:	e8 b4 fe ff ff       	call   801814 <syscall>
  801960:	83 c4 18             	add    $0x18,%esp
}
  801963:	c9                   	leave  
  801964:	c3                   	ret    

00801965 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801965:	55                   	push   %ebp
  801966:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801968:	6a 00                	push   $0x0
  80196a:	6a 00                	push   $0x0
  80196c:	6a 00                	push   $0x0
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	6a 0e                	push   $0xe
  801974:	e8 9b fe ff ff       	call   801814 <syscall>
  801979:	83 c4 18             	add    $0x18,%esp
}
  80197c:	c9                   	leave  
  80197d:	c3                   	ret    

0080197e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80197e:	55                   	push   %ebp
  80197f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801981:	6a 00                	push   $0x0
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 0f                	push   $0xf
  80198d:	e8 82 fe ff ff       	call   801814 <syscall>
  801992:	83 c4 18             	add    $0x18,%esp
}
  801995:	c9                   	leave  
  801996:	c3                   	ret    

00801997 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801997:	55                   	push   %ebp
  801998:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80199a:	6a 00                	push   $0x0
  80199c:	6a 00                	push   $0x0
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 00                	push   $0x0
  8019a2:	ff 75 08             	pushl  0x8(%ebp)
  8019a5:	6a 10                	push   $0x10
  8019a7:	e8 68 fe ff ff       	call   801814 <syscall>
  8019ac:	83 c4 18             	add    $0x18,%esp
}
  8019af:	c9                   	leave  
  8019b0:	c3                   	ret    

008019b1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8019b1:	55                   	push   %ebp
  8019b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8019b4:	6a 00                	push   $0x0
  8019b6:	6a 00                	push   $0x0
  8019b8:	6a 00                	push   $0x0
  8019ba:	6a 00                	push   $0x0
  8019bc:	6a 00                	push   $0x0
  8019be:	6a 11                	push   $0x11
  8019c0:	e8 4f fe ff ff       	call   801814 <syscall>
  8019c5:	83 c4 18             	add    $0x18,%esp
}
  8019c8:	90                   	nop
  8019c9:	c9                   	leave  
  8019ca:	c3                   	ret    

008019cb <sys_cputc>:

void
sys_cputc(const char c)
{
  8019cb:	55                   	push   %ebp
  8019cc:	89 e5                	mov    %esp,%ebp
  8019ce:	83 ec 04             	sub    $0x4,%esp
  8019d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8019d7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	50                   	push   %eax
  8019e4:	6a 01                	push   $0x1
  8019e6:	e8 29 fe ff ff       	call   801814 <syscall>
  8019eb:	83 c4 18             	add    $0x18,%esp
}
  8019ee:	90                   	nop
  8019ef:	c9                   	leave  
  8019f0:	c3                   	ret    

008019f1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8019f1:	55                   	push   %ebp
  8019f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8019f4:	6a 00                	push   $0x0
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 14                	push   $0x14
  801a00:	e8 0f fe ff ff       	call   801814 <syscall>
  801a05:	83 c4 18             	add    $0x18,%esp
}
  801a08:	90                   	nop
  801a09:	c9                   	leave  
  801a0a:	c3                   	ret    

00801a0b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
  801a0e:	83 ec 04             	sub    $0x4,%esp
  801a11:	8b 45 10             	mov    0x10(%ebp),%eax
  801a14:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801a17:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a1a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a21:	6a 00                	push   $0x0
  801a23:	51                   	push   %ecx
  801a24:	52                   	push   %edx
  801a25:	ff 75 0c             	pushl  0xc(%ebp)
  801a28:	50                   	push   %eax
  801a29:	6a 15                	push   $0x15
  801a2b:	e8 e4 fd ff ff       	call   801814 <syscall>
  801a30:	83 c4 18             	add    $0x18,%esp
}
  801a33:	c9                   	leave  
  801a34:	c3                   	ret    

00801a35 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801a35:	55                   	push   %ebp
  801a36:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801a38:	8b 55 10             	mov    0x10(%ebp),%edx
  801a3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3e:	6a 00                	push   $0x0
  801a40:	6a 00                	push   $0x0
  801a42:	52                   	push   %edx
  801a43:	50                   	push   %eax
  801a44:	ff 75 08             	pushl  0x8(%ebp)
  801a47:	6a 16                	push   $0x16
  801a49:	e8 c6 fd ff ff       	call   801814 <syscall>
  801a4e:	83 c4 18             	add    $0x18,%esp
}
  801a51:	c9                   	leave  
  801a52:	c3                   	ret    

00801a53 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801a53:	55                   	push   %ebp
  801a54:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a56:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a59:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5c:	6a 00                	push   $0x0
  801a5e:	6a 00                	push   $0x0
  801a60:	6a 00                	push   $0x0
  801a62:	52                   	push   %edx
  801a63:	50                   	push   %eax
  801a64:	6a 17                	push   $0x17
  801a66:	e8 a9 fd ff ff       	call   801814 <syscall>
  801a6b:	83 c4 18             	add    $0x18,%esp
}
  801a6e:	c9                   	leave  
  801a6f:	c3                   	ret    

00801a70 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801a70:	55                   	push   %ebp
  801a71:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a73:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a76:	8b 45 08             	mov    0x8(%ebp),%eax
  801a79:	6a 00                	push   $0x0
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	52                   	push   %edx
  801a80:	50                   	push   %eax
  801a81:	6a 18                	push   $0x18
  801a83:	e8 8c fd ff ff       	call   801814 <syscall>
  801a88:	83 c4 18             	add    $0x18,%esp
}
  801a8b:	c9                   	leave  
  801a8c:	c3                   	ret    

00801a8d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801a8d:	55                   	push   %ebp
  801a8e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801a90:	8b 45 08             	mov    0x8(%ebp),%eax
  801a93:	6a 00                	push   $0x0
  801a95:	ff 75 14             	pushl  0x14(%ebp)
  801a98:	ff 75 10             	pushl  0x10(%ebp)
  801a9b:	ff 75 0c             	pushl  0xc(%ebp)
  801a9e:	50                   	push   %eax
  801a9f:	6a 19                	push   $0x19
  801aa1:	e8 6e fd ff ff       	call   801814 <syscall>
  801aa6:	83 c4 18             	add    $0x18,%esp
}
  801aa9:	c9                   	leave  
  801aaa:	c3                   	ret    

00801aab <sys_run_env>:

void sys_run_env(int32 envId)
{
  801aab:	55                   	push   %ebp
  801aac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801aae:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab1:	6a 00                	push   $0x0
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	50                   	push   %eax
  801aba:	6a 1a                	push   $0x1a
  801abc:	e8 53 fd ff ff       	call   801814 <syscall>
  801ac1:	83 c4 18             	add    $0x18,%esp
}
  801ac4:	90                   	nop
  801ac5:	c9                   	leave  
  801ac6:	c3                   	ret    

00801ac7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801ac7:	55                   	push   %ebp
  801ac8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801aca:	8b 45 08             	mov    0x8(%ebp),%eax
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	50                   	push   %eax
  801ad6:	6a 1b                	push   $0x1b
  801ad8:	e8 37 fd ff ff       	call   801814 <syscall>
  801add:	83 c4 18             	add    $0x18,%esp
}
  801ae0:	c9                   	leave  
  801ae1:	c3                   	ret    

00801ae2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801ae2:	55                   	push   %ebp
  801ae3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801ae5:	6a 00                	push   $0x0
  801ae7:	6a 00                	push   $0x0
  801ae9:	6a 00                	push   $0x0
  801aeb:	6a 00                	push   $0x0
  801aed:	6a 00                	push   $0x0
  801aef:	6a 05                	push   $0x5
  801af1:	e8 1e fd ff ff       	call   801814 <syscall>
  801af6:	83 c4 18             	add    $0x18,%esp
}
  801af9:	c9                   	leave  
  801afa:	c3                   	ret    

00801afb <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801afb:	55                   	push   %ebp
  801afc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801afe:	6a 00                	push   $0x0
  801b00:	6a 00                	push   $0x0
  801b02:	6a 00                	push   $0x0
  801b04:	6a 00                	push   $0x0
  801b06:	6a 00                	push   $0x0
  801b08:	6a 06                	push   $0x6
  801b0a:	e8 05 fd ff ff       	call   801814 <syscall>
  801b0f:	83 c4 18             	add    $0x18,%esp
}
  801b12:	c9                   	leave  
  801b13:	c3                   	ret    

00801b14 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801b14:	55                   	push   %ebp
  801b15:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801b17:	6a 00                	push   $0x0
  801b19:	6a 00                	push   $0x0
  801b1b:	6a 00                	push   $0x0
  801b1d:	6a 00                	push   $0x0
  801b1f:	6a 00                	push   $0x0
  801b21:	6a 07                	push   $0x7
  801b23:	e8 ec fc ff ff       	call   801814 <syscall>
  801b28:	83 c4 18             	add    $0x18,%esp
}
  801b2b:	c9                   	leave  
  801b2c:	c3                   	ret    

00801b2d <sys_exit_env>:


void sys_exit_env(void)
{
  801b2d:	55                   	push   %ebp
  801b2e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801b30:	6a 00                	push   $0x0
  801b32:	6a 00                	push   $0x0
  801b34:	6a 00                	push   $0x0
  801b36:	6a 00                	push   $0x0
  801b38:	6a 00                	push   $0x0
  801b3a:	6a 1c                	push   $0x1c
  801b3c:	e8 d3 fc ff ff       	call   801814 <syscall>
  801b41:	83 c4 18             	add    $0x18,%esp
}
  801b44:	90                   	nop
  801b45:	c9                   	leave  
  801b46:	c3                   	ret    

00801b47 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801b47:	55                   	push   %ebp
  801b48:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801b4a:	6a 00                	push   $0x0
  801b4c:	6a 00                	push   $0x0
  801b4e:	ff 75 10             	pushl  0x10(%ebp)
  801b51:	ff 75 0c             	pushl  0xc(%ebp)
  801b54:	ff 75 08             	pushl  0x8(%ebp)
  801b57:	6a 13                	push   $0x13
  801b59:	e8 b6 fc ff ff       	call   801814 <syscall>
  801b5e:	83 c4 18             	add    $0x18,%esp
	return ;
  801b61:	90                   	nop
}
  801b62:	c9                   	leave  
  801b63:	c3                   	ret    

00801b64 <sys_rcr2>:
uint32 sys_rcr2()
{
  801b64:	55                   	push   %ebp
  801b65:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801b67:	6a 00                	push   $0x0
  801b69:	6a 00                	push   $0x0
  801b6b:	6a 00                	push   $0x0
  801b6d:	6a 00                	push   $0x0
  801b6f:	6a 00                	push   $0x0
  801b71:	6a 1e                	push   $0x1e
  801b73:	e8 9c fc ff ff       	call   801814 <syscall>
  801b78:	83 c4 18             	add    $0x18,%esp
}
  801b7b:	c9                   	leave  
  801b7c:	c3                   	ret    

00801b7d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801b7d:	55                   	push   %ebp
  801b7e:	89 e5                	mov    %esp,%ebp
  801b80:	83 ec 04             	sub    $0x4,%esp
  801b83:	8b 45 08             	mov    0x8(%ebp),%eax
  801b86:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801b89:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801b8d:	6a 00                	push   $0x0
  801b8f:	6a 00                	push   $0x0
  801b91:	6a 00                	push   $0x0
  801b93:	6a 00                	push   $0x0
  801b95:	50                   	push   %eax
  801b96:	6a 1f                	push   $0x1f
  801b98:	e8 77 fc ff ff       	call   801814 <syscall>
  801b9d:	83 c4 18             	add    $0x18,%esp
	return ;
  801ba0:	90                   	nop
}
  801ba1:	c9                   	leave  
  801ba2:	c3                   	ret    

00801ba3 <rsttst>:
void rsttst()
{
  801ba3:	55                   	push   %ebp
  801ba4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ba6:	6a 00                	push   $0x0
  801ba8:	6a 00                	push   $0x0
  801baa:	6a 00                	push   $0x0
  801bac:	6a 00                	push   $0x0
  801bae:	6a 00                	push   $0x0
  801bb0:	6a 21                	push   $0x21
  801bb2:	e8 5d fc ff ff       	call   801814 <syscall>
  801bb7:	83 c4 18             	add    $0x18,%esp
	return ;
  801bba:	90                   	nop
}
  801bbb:	c9                   	leave  
  801bbc:	c3                   	ret    

00801bbd <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801bbd:	55                   	push   %ebp
  801bbe:	89 e5                	mov    %esp,%ebp
  801bc0:	83 ec 04             	sub    $0x4,%esp
  801bc3:	8b 45 14             	mov    0x14(%ebp),%eax
  801bc6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801bc9:	8b 55 18             	mov    0x18(%ebp),%edx
  801bcc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801bd0:	52                   	push   %edx
  801bd1:	50                   	push   %eax
  801bd2:	ff 75 10             	pushl  0x10(%ebp)
  801bd5:	ff 75 0c             	pushl  0xc(%ebp)
  801bd8:	ff 75 08             	pushl  0x8(%ebp)
  801bdb:	6a 20                	push   $0x20
  801bdd:	e8 32 fc ff ff       	call   801814 <syscall>
  801be2:	83 c4 18             	add    $0x18,%esp
	return ;
  801be5:	90                   	nop
}
  801be6:	c9                   	leave  
  801be7:	c3                   	ret    

00801be8 <chktst>:
void chktst(uint32 n)
{
  801be8:	55                   	push   %ebp
  801be9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801beb:	6a 00                	push   $0x0
  801bed:	6a 00                	push   $0x0
  801bef:	6a 00                	push   $0x0
  801bf1:	6a 00                	push   $0x0
  801bf3:	ff 75 08             	pushl  0x8(%ebp)
  801bf6:	6a 22                	push   $0x22
  801bf8:	e8 17 fc ff ff       	call   801814 <syscall>
  801bfd:	83 c4 18             	add    $0x18,%esp
	return ;
  801c00:	90                   	nop
}
  801c01:	c9                   	leave  
  801c02:	c3                   	ret    

00801c03 <inctst>:

void inctst()
{
  801c03:	55                   	push   %ebp
  801c04:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801c06:	6a 00                	push   $0x0
  801c08:	6a 00                	push   $0x0
  801c0a:	6a 00                	push   $0x0
  801c0c:	6a 00                	push   $0x0
  801c0e:	6a 00                	push   $0x0
  801c10:	6a 23                	push   $0x23
  801c12:	e8 fd fb ff ff       	call   801814 <syscall>
  801c17:	83 c4 18             	add    $0x18,%esp
	return ;
  801c1a:	90                   	nop
}
  801c1b:	c9                   	leave  
  801c1c:	c3                   	ret    

00801c1d <gettst>:
uint32 gettst()
{
  801c1d:	55                   	push   %ebp
  801c1e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801c20:	6a 00                	push   $0x0
  801c22:	6a 00                	push   $0x0
  801c24:	6a 00                	push   $0x0
  801c26:	6a 00                	push   $0x0
  801c28:	6a 00                	push   $0x0
  801c2a:	6a 24                	push   $0x24
  801c2c:	e8 e3 fb ff ff       	call   801814 <syscall>
  801c31:	83 c4 18             	add    $0x18,%esp
}
  801c34:	c9                   	leave  
  801c35:	c3                   	ret    

00801c36 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801c36:	55                   	push   %ebp
  801c37:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801c39:	6a 00                	push   $0x0
  801c3b:	6a 00                	push   $0x0
  801c3d:	6a 00                	push   $0x0
  801c3f:	6a 00                	push   $0x0
  801c41:	6a 00                	push   $0x0
  801c43:	6a 25                	push   $0x25
  801c45:	e8 ca fb ff ff       	call   801814 <syscall>
  801c4a:	83 c4 18             	add    $0x18,%esp
  801c4d:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801c52:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801c57:	c9                   	leave  
  801c58:	c3                   	ret    

00801c59 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801c59:	55                   	push   %ebp
  801c5a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5f:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801c64:	6a 00                	push   $0x0
  801c66:	6a 00                	push   $0x0
  801c68:	6a 00                	push   $0x0
  801c6a:	6a 00                	push   $0x0
  801c6c:	ff 75 08             	pushl  0x8(%ebp)
  801c6f:	6a 26                	push   $0x26
  801c71:	e8 9e fb ff ff       	call   801814 <syscall>
  801c76:	83 c4 18             	add    $0x18,%esp
	return ;
  801c79:	90                   	nop
}
  801c7a:	c9                   	leave  
  801c7b:	c3                   	ret    

00801c7c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801c7c:	55                   	push   %ebp
  801c7d:	89 e5                	mov    %esp,%ebp
  801c7f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801c80:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c83:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c86:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c89:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8c:	6a 00                	push   $0x0
  801c8e:	53                   	push   %ebx
  801c8f:	51                   	push   %ecx
  801c90:	52                   	push   %edx
  801c91:	50                   	push   %eax
  801c92:	6a 27                	push   $0x27
  801c94:	e8 7b fb ff ff       	call   801814 <syscall>
  801c99:	83 c4 18             	add    $0x18,%esp
}
  801c9c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801c9f:	c9                   	leave  
  801ca0:	c3                   	ret    

00801ca1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801ca1:	55                   	push   %ebp
  801ca2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801ca4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  801caa:	6a 00                	push   $0x0
  801cac:	6a 00                	push   $0x0
  801cae:	6a 00                	push   $0x0
  801cb0:	52                   	push   %edx
  801cb1:	50                   	push   %eax
  801cb2:	6a 28                	push   $0x28
  801cb4:	e8 5b fb ff ff       	call   801814 <syscall>
  801cb9:	83 c4 18             	add    $0x18,%esp
}
  801cbc:	c9                   	leave  
  801cbd:	c3                   	ret    

00801cbe <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801cbe:	55                   	push   %ebp
  801cbf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801cc1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801cc4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cc7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cca:	6a 00                	push   $0x0
  801ccc:	51                   	push   %ecx
  801ccd:	ff 75 10             	pushl  0x10(%ebp)
  801cd0:	52                   	push   %edx
  801cd1:	50                   	push   %eax
  801cd2:	6a 29                	push   $0x29
  801cd4:	e8 3b fb ff ff       	call   801814 <syscall>
  801cd9:	83 c4 18             	add    $0x18,%esp
}
  801cdc:	c9                   	leave  
  801cdd:	c3                   	ret    

00801cde <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801cde:	55                   	push   %ebp
  801cdf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ce1:	6a 00                	push   $0x0
  801ce3:	6a 00                	push   $0x0
  801ce5:	ff 75 10             	pushl  0x10(%ebp)
  801ce8:	ff 75 0c             	pushl  0xc(%ebp)
  801ceb:	ff 75 08             	pushl  0x8(%ebp)
  801cee:	6a 12                	push   $0x12
  801cf0:	e8 1f fb ff ff       	call   801814 <syscall>
  801cf5:	83 c4 18             	add    $0x18,%esp
	return ;
  801cf8:	90                   	nop
}
  801cf9:	c9                   	leave  
  801cfa:	c3                   	ret    

00801cfb <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801cfb:	55                   	push   %ebp
  801cfc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801cfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d01:	8b 45 08             	mov    0x8(%ebp),%eax
  801d04:	6a 00                	push   $0x0
  801d06:	6a 00                	push   $0x0
  801d08:	6a 00                	push   $0x0
  801d0a:	52                   	push   %edx
  801d0b:	50                   	push   %eax
  801d0c:	6a 2a                	push   $0x2a
  801d0e:	e8 01 fb ff ff       	call   801814 <syscall>
  801d13:	83 c4 18             	add    $0x18,%esp
	return;
  801d16:	90                   	nop
}
  801d17:	c9                   	leave  
  801d18:	c3                   	ret    

00801d19 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801d19:	55                   	push   %ebp
  801d1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 00                	push   $0x0
  801d20:	6a 00                	push   $0x0
  801d22:	6a 00                	push   $0x0
  801d24:	6a 00                	push   $0x0
  801d26:	6a 2b                	push   $0x2b
  801d28:	e8 e7 fa ff ff       	call   801814 <syscall>
  801d2d:	83 c4 18             	add    $0x18,%esp
}
  801d30:	c9                   	leave  
  801d31:	c3                   	ret    

00801d32 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801d32:	55                   	push   %ebp
  801d33:	89 e5                	mov    %esp,%ebp
  801d35:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801d38:	83 ec 04             	sub    $0x4,%esp
  801d3b:	68 58 31 80 00       	push   $0x803158
  801d40:	68 0a 01 00 00       	push   $0x10a
  801d45:	68 68 31 80 00       	push   $0x803168
  801d4a:	e8 ea e7 ff ff       	call   800539 <_panic>

00801d4f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801d4f:	55                   	push   %ebp
  801d50:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801d52:	6a 00                	push   $0x0
  801d54:	6a 00                	push   $0x0
  801d56:	6a 00                	push   $0x0
  801d58:	ff 75 0c             	pushl  0xc(%ebp)
  801d5b:	ff 75 08             	pushl  0x8(%ebp)
  801d5e:	6a 33                	push   $0x33
  801d60:	e8 af fa ff ff       	call   801814 <syscall>
  801d65:	83 c4 18             	add    $0x18,%esp
	return;
  801d68:	90                   	nop
}
  801d69:	c9                   	leave  
  801d6a:	c3                   	ret    

00801d6b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801d6b:	55                   	push   %ebp
  801d6c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801d6e:	6a 00                	push   $0x0
  801d70:	6a 00                	push   $0x0
  801d72:	6a 00                	push   $0x0
  801d74:	ff 75 0c             	pushl  0xc(%ebp)
  801d77:	ff 75 08             	pushl  0x8(%ebp)
  801d7a:	6a 34                	push   $0x34
  801d7c:	e8 93 fa ff ff       	call   801814 <syscall>
  801d81:	83 c4 18             	add    $0x18,%esp
	return ;
  801d84:	90                   	nop
}
  801d85:	c9                   	leave  
  801d86:	c3                   	ret    

00801d87 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801d87:	55                   	push   %ebp
  801d88:	89 e5                	mov    %esp,%ebp
  801d8a:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801d8d:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801d94:	eb 36                	jmp    801dcc <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801d96:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d99:	c1 e0 04             	shl    $0x4,%eax
  801d9c:	05 60 40 80 00       	add    $0x804060,%eax
  801da1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801da7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801daa:	c1 e0 04             	shl    $0x4,%eax
  801dad:	05 64 40 80 00       	add    $0x804064,%eax
  801db2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801db8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801dbb:	c1 e0 04             	shl    $0x4,%eax
  801dbe:	05 6c 40 80 00       	add    $0x80406c,%eax
  801dc3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801dc9:	ff 45 fc             	incl   -0x4(%ebp)
  801dcc:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801dd0:	7e c4                	jle    801d96 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801dd2:	90                   	nop
  801dd3:	c9                   	leave  
  801dd4:	c3                   	ret    

00801dd5 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801dd5:	55                   	push   %ebp
  801dd6:	89 e5                	mov    %esp,%ebp
  801dd8:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801ddb:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801de2:	eb 24                	jmp    801e08 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801de4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801de7:	c1 e0 04             	shl    $0x4,%eax
  801dea:	05 6c 40 80 00       	add    $0x80406c,%eax
  801def:	8b 00                	mov    (%eax),%eax
  801df1:	83 ec 04             	sub    $0x4,%esp
  801df4:	50                   	push   %eax
  801df5:	ff 75 f4             	pushl  -0xc(%ebp)
  801df8:	68 78 31 80 00       	push   $0x803178
  801dfd:	e8 05 ea ff ff       	call   800807 <cprintf>
  801e02:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801e05:	ff 45 f4             	incl   -0xc(%ebp)
  801e08:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801e0c:	7e d6                	jle    801de4 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801e0e:	90                   	nop
  801e0f:	c9                   	leave  
  801e10:	c3                   	ret    

00801e11 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801e11:	55                   	push   %ebp
  801e12:	89 e5                	mov    %esp,%ebp
  801e14:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801e17:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e1b:	75 07                	jne    801e24 <get_block_size+0x13>
			return 0;
  801e1d:	b8 00 00 00 00       	mov    $0x0,%eax
  801e22:	eb 1c                	jmp    801e40 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801e24:	8b 45 08             	mov    0x8(%ebp),%eax
  801e27:	83 e8 0a             	sub    $0xa,%eax
  801e2a:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801e2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801e30:	8a 00                	mov    (%eax),%al
  801e32:	0f b6 c0             	movzbl %al,%eax
  801e35:	ba 01 00 00 00       	mov    $0x1,%edx
  801e3a:	88 c1                	mov    %al,%cl
  801e3c:	d3 e2                	shl    %cl,%edx
  801e3e:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801e40:	c9                   	leave  
  801e41:	c3                   	ret    

00801e42 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801e42:	55                   	push   %ebp
  801e43:	89 e5                	mov    %esp,%ebp
  801e45:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801e48:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e4c:	75 0a                	jne    801e58 <alloc_block+0x16>
			return NULL;
  801e4e:	b8 00 00 00 00       	mov    $0x0,%eax
  801e53:	e9 b7 02 00 00       	jmp    80210f <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801e58:	8b 45 08             	mov    0x8(%ebp),%eax
  801e5b:	83 c0 0a             	add    $0xa,%eax
  801e5e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801e61:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801e68:	eb 03                	jmp    801e6d <alloc_block+0x2b>
		{
			target_level++;
  801e6a:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801e6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e70:	ba 01 00 00 00       	mov    $0x1,%edx
  801e75:	88 c1                	mov    %al,%cl
  801e77:	d3 e2                	shl    %cl,%edx
  801e79:	89 d0                	mov    %edx,%eax
  801e7b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801e7e:	72 ea                	jb     801e6a <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801e80:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801e84:	7e 0a                	jle    801e90 <alloc_block+0x4e>
			return NULL;
  801e86:	b8 00 00 00 00       	mov    $0x0,%eax
  801e8b:	e9 7f 02 00 00       	jmp    80210f <alloc_block+0x2cd>

		int current_level = target_level;
  801e90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e93:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801e96:	eb 03                	jmp    801e9b <alloc_block+0x59>
		{
			current_level++;
  801e98:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801e9b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801e9f:	7f 11                	jg     801eb2 <alloc_block+0x70>
  801ea1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea4:	c1 e0 04             	shl    $0x4,%eax
  801ea7:	05 60 40 80 00       	add    $0x804060,%eax
  801eac:	8b 00                	mov    (%eax),%eax
  801eae:	85 c0                	test   %eax,%eax
  801eb0:	74 e6                	je     801e98 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801eb2:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801eb6:	0f 8e 94 00 00 00    	jle    801f50 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801ebc:	e8 6a f8 ff ff       	call   80172b <create_buddy_space>
  801ec1:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801ec4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801ec8:	75 0a                	jne    801ed4 <alloc_block+0x92>
				return NULL;
  801eca:	b8 00 00 00 00       	mov    $0x0,%eax
  801ecf:	e9 3b 02 00 00       	jmp    80210f <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801ed4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ed7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801eda:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801edd:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801ee0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ee3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801ee7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801eeb:	75 14                	jne    801f01 <alloc_block+0xbf>
  801eed:	83 ec 04             	sub    $0x4,%esp
  801ef0:	68 88 31 80 00       	push   $0x803188
  801ef5:	6a 5b                	push   $0x5b
  801ef7:	68 ab 31 80 00       	push   $0x8031ab
  801efc:	e8 38 e6 ff ff       	call   800539 <_panic>
  801f01:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801f07:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f0a:	89 50 02             	mov    %edx,0x2(%eax)
  801f0d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f10:	8b 40 02             	mov    0x2(%eax),%eax
  801f13:	85 c0                	test   %eax,%eax
  801f15:	74 0d                	je     801f24 <alloc_block+0xe2>
  801f17:	a1 10 41 80 00       	mov    0x804110,%eax
  801f1c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f1f:	89 50 06             	mov    %edx,0x6(%eax)
  801f22:	eb 08                	jmp    801f2c <alloc_block+0xea>
  801f24:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f27:	a3 14 41 80 00       	mov    %eax,0x804114
  801f2c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f2f:	a3 10 41 80 00       	mov    %eax,0x804110
  801f34:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f37:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801f3e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801f43:	40                   	inc    %eax
  801f44:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  801f49:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801f50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f53:	c1 e0 04             	shl    $0x4,%eax
  801f56:	05 60 40 80 00       	add    $0x804060,%eax
  801f5b:	8b 00                	mov    (%eax),%eax
  801f5d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801f60:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801f64:	75 14                	jne    801f7a <alloc_block+0x138>
  801f66:	83 ec 04             	sub    $0x4,%esp
  801f69:	68 c3 31 80 00       	push   $0x8031c3
  801f6e:	6a 60                	push   $0x60
  801f70:	68 ab 31 80 00       	push   $0x8031ab
  801f75:	e8 bf e5 ff ff       	call   800539 <_panic>
  801f7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f7d:	8b 40 02             	mov    0x2(%eax),%eax
  801f80:	85 c0                	test   %eax,%eax
  801f82:	74 11                	je     801f95 <alloc_block+0x153>
  801f84:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f87:	8b 40 02             	mov    0x2(%eax),%eax
  801f8a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f8d:	8b 52 06             	mov    0x6(%edx),%edx
  801f90:	89 50 06             	mov    %edx,0x6(%eax)
  801f93:	eb 14                	jmp    801fa9 <alloc_block+0x167>
  801f95:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f98:	8b 40 06             	mov    0x6(%eax),%eax
  801f9b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f9e:	c1 e2 04             	shl    $0x4,%edx
  801fa1:	81 c2 64 40 80 00    	add    $0x804064,%edx
  801fa7:	89 02                	mov    %eax,(%edx)
  801fa9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fac:	8b 40 06             	mov    0x6(%eax),%eax
  801faf:	85 c0                	test   %eax,%eax
  801fb1:	74 11                	je     801fc4 <alloc_block+0x182>
  801fb3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fb6:	8b 40 06             	mov    0x6(%eax),%eax
  801fb9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fbc:	8b 52 02             	mov    0x2(%edx),%edx
  801fbf:	89 50 02             	mov    %edx,0x2(%eax)
  801fc2:	eb 14                	jmp    801fd8 <alloc_block+0x196>
  801fc4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fc7:	8b 40 02             	mov    0x2(%eax),%eax
  801fca:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801fcd:	c1 e2 04             	shl    $0x4,%edx
  801fd0:	81 c2 60 40 80 00    	add    $0x804060,%edx
  801fd6:	89 02                	mov    %eax,(%edx)
  801fd8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fdb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801fe2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801fec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fef:	c1 e0 04             	shl    $0x4,%eax
  801ff2:	05 6c 40 80 00       	add    $0x80406c,%eax
  801ff7:	8b 00                	mov    (%eax),%eax
  801ff9:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ffc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fff:	c1 e0 04             	shl    $0x4,%eax
  802002:	05 6c 40 80 00       	add    $0x80406c,%eax
  802007:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802009:	e9 de 00 00 00       	jmp    8020ec <alloc_block+0x2aa>
		{
			current_level--;
  80200e:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802011:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802014:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802017:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80201a:	ba 01 00 00 00       	mov    $0x1,%edx
  80201f:	88 c1                	mov    %al,%cl
  802021:	d3 e2                	shl    %cl,%edx
  802023:	89 d0                	mov    %edx,%eax
  802025:	89 c2                	mov    %eax,%edx
  802027:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80202a:	01 d0                	add    %edx,%eax
  80202c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80202f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802032:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802035:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802038:	88 c2                	mov    %al,%dl
  80203a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80203d:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  80203f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802042:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802046:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802049:	88 c2                	mov    %al,%dl
  80204b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80204e:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802050:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802053:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802057:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80205b:	75 14                	jne    802071 <alloc_block+0x22f>
  80205d:	83 ec 04             	sub    $0x4,%esp
  802060:	68 88 31 80 00       	push   $0x803188
  802065:	6a 70                	push   $0x70
  802067:	68 ab 31 80 00       	push   $0x8031ab
  80206c:	e8 c8 e4 ff ff       	call   800539 <_panic>
  802071:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802074:	c1 e0 04             	shl    $0x4,%eax
  802077:	05 60 40 80 00       	add    $0x804060,%eax
  80207c:	8b 10                	mov    (%eax),%edx
  80207e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802081:	89 50 02             	mov    %edx,0x2(%eax)
  802084:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802087:	8b 40 02             	mov    0x2(%eax),%eax
  80208a:	85 c0                	test   %eax,%eax
  80208c:	74 15                	je     8020a3 <alloc_block+0x261>
  80208e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802091:	c1 e0 04             	shl    $0x4,%eax
  802094:	05 60 40 80 00       	add    $0x804060,%eax
  802099:	8b 00                	mov    (%eax),%eax
  80209b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80209e:	89 50 06             	mov    %edx,0x6(%eax)
  8020a1:	eb 11                	jmp    8020b4 <alloc_block+0x272>
  8020a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a6:	c1 e0 04             	shl    $0x4,%eax
  8020a9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8020af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020b2:	89 02                	mov    %eax,(%edx)
  8020b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020b7:	c1 e0 04             	shl    $0x4,%eax
  8020ba:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8020c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020c3:	89 02                	mov    %eax,(%edx)
  8020c5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020c8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8020cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020d2:	c1 e0 04             	shl    $0x4,%eax
  8020d5:	05 6c 40 80 00       	add    $0x80406c,%eax
  8020da:	8b 00                	mov    (%eax),%eax
  8020dc:	8d 50 01             	lea    0x1(%eax),%edx
  8020df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020e2:	c1 e0 04             	shl    $0x4,%eax
  8020e5:	05 6c 40 80 00       	add    $0x80406c,%eax
  8020ea:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8020ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ef:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8020f2:	0f 8f 16 ff ff ff    	jg     80200e <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  8020f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020fb:	88 c2                	mov    %al,%dl
  8020fd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802100:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802102:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802105:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802109:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80210c:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  80210f:	c9                   	leave  
  802110:	c3                   	ret    

00802111 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802111:	55                   	push   %ebp
  802112:	89 e5                	mov    %esp,%ebp
  802114:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802117:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80211b:	0f 84 6e 03 00 00    	je     80248f <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802121:	8b 45 08             	mov    0x8(%ebp),%eax
  802124:	83 e8 0a             	sub    $0xa,%eax
  802127:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  80212a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80212d:	8a 40 01             	mov    0x1(%eax),%al
  802130:	84 c0                	test   %al,%al
  802132:	0f 85 5a 03 00 00    	jne    802492 <free_block+0x381>
			return;

		int current_level = block->level;
  802138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80213b:	8a 00                	mov    (%eax),%al
  80213d:	0f b6 c0             	movzbl %al,%eax
  802140:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802143:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802146:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  80214a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80214d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802150:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802153:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802156:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802159:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80215e:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802161:	e9 34 01 00 00       	jmp    80229a <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802166:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802169:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80216c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  80216f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802172:	ba 01 00 00 00       	mov    $0x1,%edx
  802177:	88 c1                	mov    %al,%cl
  802179:	d3 e2                	shl    %cl,%edx
  80217b:	89 d0                	mov    %edx,%eax
  80217d:	33 45 e0             	xor    -0x20(%ebp),%eax
  802180:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802183:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802186:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802189:	01 d0                	add    %edx,%eax
  80218b:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  80218e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802191:	05 00 10 00 00       	add    $0x1000,%eax
  802196:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802199:	0f 86 07 01 00 00    	jbe    8022a6 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80219f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021a2:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8021a5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021a8:	8a 40 01             	mov    0x1(%eax),%al
  8021ab:	84 c0                	test   %al,%al
  8021ad:	0f 84 f4 00 00 00    	je     8022a7 <free_block+0x196>
  8021b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021b6:	8a 00                	mov    (%eax),%al
  8021b8:	0f b6 c0             	movzbl %al,%eax
  8021bb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8021be:	0f 85 e3 00 00 00    	jne    8022a7 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8021c4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8021c8:	75 17                	jne    8021e1 <free_block+0xd0>
  8021ca:	83 ec 04             	sub    $0x4,%esp
  8021cd:	68 c3 31 80 00       	push   $0x8031c3
  8021d2:	68 9f 00 00 00       	push   $0x9f
  8021d7:	68 ab 31 80 00       	push   $0x8031ab
  8021dc:	e8 58 e3 ff ff       	call   800539 <_panic>
  8021e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021e4:	8b 40 02             	mov    0x2(%eax),%eax
  8021e7:	85 c0                	test   %eax,%eax
  8021e9:	74 11                	je     8021fc <free_block+0xeb>
  8021eb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021ee:	8b 40 02             	mov    0x2(%eax),%eax
  8021f1:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8021f4:	8b 52 06             	mov    0x6(%edx),%edx
  8021f7:	89 50 06             	mov    %edx,0x6(%eax)
  8021fa:	eb 14                	jmp    802210 <free_block+0xff>
  8021fc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021ff:	8b 40 06             	mov    0x6(%eax),%eax
  802202:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802205:	c1 e2 04             	shl    $0x4,%edx
  802208:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80220e:	89 02                	mov    %eax,(%edx)
  802210:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802213:	8b 40 06             	mov    0x6(%eax),%eax
  802216:	85 c0                	test   %eax,%eax
  802218:	74 11                	je     80222b <free_block+0x11a>
  80221a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80221d:	8b 40 06             	mov    0x6(%eax),%eax
  802220:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802223:	8b 52 02             	mov    0x2(%edx),%edx
  802226:	89 50 02             	mov    %edx,0x2(%eax)
  802229:	eb 14                	jmp    80223f <free_block+0x12e>
  80222b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80222e:	8b 40 02             	mov    0x2(%eax),%eax
  802231:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802234:	c1 e2 04             	shl    $0x4,%edx
  802237:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80223d:	89 02                	mov    %eax,(%edx)
  80223f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802242:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802249:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80224c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802253:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802256:	c1 e0 04             	shl    $0x4,%eax
  802259:	05 6c 40 80 00       	add    $0x80406c,%eax
  80225e:	8b 00                	mov    (%eax),%eax
  802260:	8d 50 ff             	lea    -0x1(%eax),%edx
  802263:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802266:	c1 e0 04             	shl    $0x4,%eax
  802269:	05 6c 40 80 00       	add    $0x80406c,%eax
  80226e:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802270:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802273:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802276:	39 c2                	cmp    %eax,%edx
  802278:	73 06                	jae    802280 <free_block+0x16f>
				{
					block = buddy;
  80227a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80227d:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802280:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802283:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802286:	88 c2                	mov    %al,%dl
  802288:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80228b:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80228d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802290:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802294:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802297:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  80229a:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80229e:	0f 8e c2 fe ff ff    	jle    802166 <free_block+0x55>
  8022a4:	eb 01                	jmp    8022a7 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8022a6:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8022a7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8022ab:	0f 85 44 01 00 00    	jne    8023f5 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8022b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022b4:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8022b7:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8022ba:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8022bd:	80 f4 08             	xor    $0x8,%ah
  8022c0:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8022c3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022c6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022c9:	01 d0                	add    %edx,%eax
  8022cb:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8022ce:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8022d1:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8022d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8022d7:	8a 40 01             	mov    0x1(%eax),%al
  8022da:	84 c0                	test   %al,%al
  8022dc:	0f 84 a9 00 00 00    	je     80238b <free_block+0x27a>
  8022e2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8022e5:	8a 00                	mov    (%eax),%al
  8022e7:	3c 0b                	cmp    $0xb,%al
  8022e9:	0f 85 9c 00 00 00    	jne    80238b <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8022ef:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8022f3:	75 17                	jne    80230c <free_block+0x1fb>
  8022f5:	83 ec 04             	sub    $0x4,%esp
  8022f8:	68 c3 31 80 00       	push   $0x8031c3
  8022fd:	68 bb 00 00 00       	push   $0xbb
  802302:	68 ab 31 80 00       	push   $0x8031ab
  802307:	e8 2d e2 ff ff       	call   800539 <_panic>
  80230c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80230f:	8b 40 02             	mov    0x2(%eax),%eax
  802312:	85 c0                	test   %eax,%eax
  802314:	74 11                	je     802327 <free_block+0x216>
  802316:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802319:	8b 40 02             	mov    0x2(%eax),%eax
  80231c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80231f:	8b 52 06             	mov    0x6(%edx),%edx
  802322:	89 50 06             	mov    %edx,0x6(%eax)
  802325:	eb 0b                	jmp    802332 <free_block+0x221>
  802327:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80232a:	8b 40 06             	mov    0x6(%eax),%eax
  80232d:	a3 14 41 80 00       	mov    %eax,0x804114
  802332:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802335:	8b 40 06             	mov    0x6(%eax),%eax
  802338:	85 c0                	test   %eax,%eax
  80233a:	74 11                	je     80234d <free_block+0x23c>
  80233c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80233f:	8b 40 06             	mov    0x6(%eax),%eax
  802342:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802345:	8b 52 02             	mov    0x2(%edx),%edx
  802348:	89 50 02             	mov    %edx,0x2(%eax)
  80234b:	eb 0b                	jmp    802358 <free_block+0x247>
  80234d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802350:	8b 40 02             	mov    0x2(%eax),%eax
  802353:	a3 10 41 80 00       	mov    %eax,0x804110
  802358:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80235b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802362:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802365:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80236c:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802371:	48                   	dec    %eax
  802372:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802377:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80237a:	83 ec 0c             	sub    $0xc,%esp
  80237d:	50                   	push   %eax
  80237e:	e8 c2 f3 ff ff       	call   801745 <delete_buddy_space>
  802383:	83 c4 10             	add    $0x10,%esp
  802386:	e9 08 01 00 00       	jmp    802493 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  80238b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80238f:	75 17                	jne    8023a8 <free_block+0x297>
  802391:	83 ec 04             	sub    $0x4,%esp
  802394:	68 e4 31 80 00       	push   $0x8031e4
  802399:	68 c0 00 00 00       	push   $0xc0
  80239e:	68 ab 31 80 00       	push   $0x8031ab
  8023a3:	e8 91 e1 ff ff       	call   800539 <_panic>
  8023a8:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8023ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023b1:	89 50 06             	mov    %edx,0x6(%eax)
  8023b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023b7:	8b 40 06             	mov    0x6(%eax),%eax
  8023ba:	85 c0                	test   %eax,%eax
  8023bc:	74 0d                	je     8023cb <free_block+0x2ba>
  8023be:	a1 14 41 80 00       	mov    0x804114,%eax
  8023c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023c6:	89 50 02             	mov    %edx,0x2(%eax)
  8023c9:	eb 08                	jmp    8023d3 <free_block+0x2c2>
  8023cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023ce:	a3 10 41 80 00       	mov    %eax,0x804110
  8023d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023d6:	a3 14 41 80 00       	mov    %eax,0x804114
  8023db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023de:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8023e5:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8023ea:	40                   	inc    %eax
  8023eb:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8023f0:	e9 9e 00 00 00       	jmp    802493 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8023f5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8023f9:	75 17                	jne    802412 <free_block+0x301>
  8023fb:	83 ec 04             	sub    $0x4,%esp
  8023fe:	68 e4 31 80 00       	push   $0x8031e4
  802403:	68 c5 00 00 00       	push   $0xc5
  802408:	68 ab 31 80 00       	push   $0x8031ab
  80240d:	e8 27 e1 ff ff       	call   800539 <_panic>
  802412:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802415:	c1 e0 04             	shl    $0x4,%eax
  802418:	05 64 40 80 00       	add    $0x804064,%eax
  80241d:	8b 10                	mov    (%eax),%edx
  80241f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802422:	89 50 06             	mov    %edx,0x6(%eax)
  802425:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802428:	8b 40 06             	mov    0x6(%eax),%eax
  80242b:	85 c0                	test   %eax,%eax
  80242d:	74 15                	je     802444 <free_block+0x333>
  80242f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802432:	c1 e0 04             	shl    $0x4,%eax
  802435:	05 64 40 80 00       	add    $0x804064,%eax
  80243a:	8b 00                	mov    (%eax),%eax
  80243c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80243f:	89 50 02             	mov    %edx,0x2(%eax)
  802442:	eb 11                	jmp    802455 <free_block+0x344>
  802444:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802447:	c1 e0 04             	shl    $0x4,%eax
  80244a:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802450:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802453:	89 02                	mov    %eax,(%edx)
  802455:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802458:	c1 e0 04             	shl    $0x4,%eax
  80245b:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802461:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802464:	89 02                	mov    %eax,(%edx)
  802466:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802469:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802470:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802473:	c1 e0 04             	shl    $0x4,%eax
  802476:	05 6c 40 80 00       	add    $0x80406c,%eax
  80247b:	8b 00                	mov    (%eax),%eax
  80247d:	8d 50 01             	lea    0x1(%eax),%edx
  802480:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802483:	c1 e0 04             	shl    $0x4,%eax
  802486:	05 6c 40 80 00       	add    $0x80406c,%eax
  80248b:	89 10                	mov    %edx,(%eax)
  80248d:	eb 04                	jmp    802493 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80248f:	90                   	nop
  802490:	eb 01                	jmp    802493 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802492:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802493:	c9                   	leave  
  802494:	c3                   	ret    

00802495 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802495:	55                   	push   %ebp
  802496:	89 e5                	mov    %esp,%ebp
  802498:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80249b:	83 ec 04             	sub    $0x4,%esp
  80249e:	68 08 32 80 00       	push   $0x803208
  8024a3:	68 d6 00 00 00       	push   $0xd6
  8024a8:	68 ab 31 80 00       	push   $0x8031ab
  8024ad:	e8 87 e0 ff ff       	call   800539 <_panic>

008024b2 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  8024b2:	55                   	push   %ebp
  8024b3:	89 e5                	mov    %esp,%ebp
  8024b5:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  8024b8:	83 ec 04             	sub    $0x4,%esp
  8024bb:	68 2c 32 80 00       	push   $0x80322c
  8024c0:	6a 07                	push   $0x7
  8024c2:	68 5b 32 80 00       	push   $0x80325b
  8024c7:	e8 6d e0 ff ff       	call   800539 <_panic>

008024cc <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  8024cc:	55                   	push   %ebp
  8024cd:	89 e5                	mov    %esp,%ebp
  8024cf:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  8024d2:	83 ec 04             	sub    $0x4,%esp
  8024d5:	68 6c 32 80 00       	push   $0x80326c
  8024da:	6a 0b                	push   $0xb
  8024dc:	68 5b 32 80 00       	push   $0x80325b
  8024e1:	e8 53 e0 ff ff       	call   800539 <_panic>

008024e6 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  8024e6:	55                   	push   %ebp
  8024e7:	89 e5                	mov    %esp,%ebp
  8024e9:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  8024ec:	83 ec 04             	sub    $0x4,%esp
  8024ef:	68 98 32 80 00       	push   $0x803298
  8024f4:	6a 10                	push   $0x10
  8024f6:	68 5b 32 80 00       	push   $0x80325b
  8024fb:	e8 39 e0 ff ff       	call   800539 <_panic>

00802500 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802500:	55                   	push   %ebp
  802501:	89 e5                	mov    %esp,%ebp
  802503:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802506:	83 ec 04             	sub    $0x4,%esp
  802509:	68 c8 32 80 00       	push   $0x8032c8
  80250e:	6a 15                	push   $0x15
  802510:	68 5b 32 80 00       	push   $0x80325b
  802515:	e8 1f e0 ff ff       	call   800539 <_panic>

0080251a <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  80251a:	55                   	push   %ebp
  80251b:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  80251d:	8b 45 08             	mov    0x8(%ebp),%eax
  802520:	8b 40 10             	mov    0x10(%eax),%eax
}
  802523:	5d                   	pop    %ebp
  802524:	c3                   	ret    
  802525:	66 90                	xchg   %ax,%ax
  802527:	90                   	nop

00802528 <__udivdi3>:
  802528:	55                   	push   %ebp
  802529:	57                   	push   %edi
  80252a:	56                   	push   %esi
  80252b:	53                   	push   %ebx
  80252c:	83 ec 1c             	sub    $0x1c,%esp
  80252f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802533:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802537:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80253b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80253f:	89 ca                	mov    %ecx,%edx
  802541:	89 f8                	mov    %edi,%eax
  802543:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802547:	85 f6                	test   %esi,%esi
  802549:	75 2d                	jne    802578 <__udivdi3+0x50>
  80254b:	39 cf                	cmp    %ecx,%edi
  80254d:	77 65                	ja     8025b4 <__udivdi3+0x8c>
  80254f:	89 fd                	mov    %edi,%ebp
  802551:	85 ff                	test   %edi,%edi
  802553:	75 0b                	jne    802560 <__udivdi3+0x38>
  802555:	b8 01 00 00 00       	mov    $0x1,%eax
  80255a:	31 d2                	xor    %edx,%edx
  80255c:	f7 f7                	div    %edi
  80255e:	89 c5                	mov    %eax,%ebp
  802560:	31 d2                	xor    %edx,%edx
  802562:	89 c8                	mov    %ecx,%eax
  802564:	f7 f5                	div    %ebp
  802566:	89 c1                	mov    %eax,%ecx
  802568:	89 d8                	mov    %ebx,%eax
  80256a:	f7 f5                	div    %ebp
  80256c:	89 cf                	mov    %ecx,%edi
  80256e:	89 fa                	mov    %edi,%edx
  802570:	83 c4 1c             	add    $0x1c,%esp
  802573:	5b                   	pop    %ebx
  802574:	5e                   	pop    %esi
  802575:	5f                   	pop    %edi
  802576:	5d                   	pop    %ebp
  802577:	c3                   	ret    
  802578:	39 ce                	cmp    %ecx,%esi
  80257a:	77 28                	ja     8025a4 <__udivdi3+0x7c>
  80257c:	0f bd fe             	bsr    %esi,%edi
  80257f:	83 f7 1f             	xor    $0x1f,%edi
  802582:	75 40                	jne    8025c4 <__udivdi3+0x9c>
  802584:	39 ce                	cmp    %ecx,%esi
  802586:	72 0a                	jb     802592 <__udivdi3+0x6a>
  802588:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80258c:	0f 87 9e 00 00 00    	ja     802630 <__udivdi3+0x108>
  802592:	b8 01 00 00 00       	mov    $0x1,%eax
  802597:	89 fa                	mov    %edi,%edx
  802599:	83 c4 1c             	add    $0x1c,%esp
  80259c:	5b                   	pop    %ebx
  80259d:	5e                   	pop    %esi
  80259e:	5f                   	pop    %edi
  80259f:	5d                   	pop    %ebp
  8025a0:	c3                   	ret    
  8025a1:	8d 76 00             	lea    0x0(%esi),%esi
  8025a4:	31 ff                	xor    %edi,%edi
  8025a6:	31 c0                	xor    %eax,%eax
  8025a8:	89 fa                	mov    %edi,%edx
  8025aa:	83 c4 1c             	add    $0x1c,%esp
  8025ad:	5b                   	pop    %ebx
  8025ae:	5e                   	pop    %esi
  8025af:	5f                   	pop    %edi
  8025b0:	5d                   	pop    %ebp
  8025b1:	c3                   	ret    
  8025b2:	66 90                	xchg   %ax,%ax
  8025b4:	89 d8                	mov    %ebx,%eax
  8025b6:	f7 f7                	div    %edi
  8025b8:	31 ff                	xor    %edi,%edi
  8025ba:	89 fa                	mov    %edi,%edx
  8025bc:	83 c4 1c             	add    $0x1c,%esp
  8025bf:	5b                   	pop    %ebx
  8025c0:	5e                   	pop    %esi
  8025c1:	5f                   	pop    %edi
  8025c2:	5d                   	pop    %ebp
  8025c3:	c3                   	ret    
  8025c4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8025c9:	89 eb                	mov    %ebp,%ebx
  8025cb:	29 fb                	sub    %edi,%ebx
  8025cd:	89 f9                	mov    %edi,%ecx
  8025cf:	d3 e6                	shl    %cl,%esi
  8025d1:	89 c5                	mov    %eax,%ebp
  8025d3:	88 d9                	mov    %bl,%cl
  8025d5:	d3 ed                	shr    %cl,%ebp
  8025d7:	89 e9                	mov    %ebp,%ecx
  8025d9:	09 f1                	or     %esi,%ecx
  8025db:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8025df:	89 f9                	mov    %edi,%ecx
  8025e1:	d3 e0                	shl    %cl,%eax
  8025e3:	89 c5                	mov    %eax,%ebp
  8025e5:	89 d6                	mov    %edx,%esi
  8025e7:	88 d9                	mov    %bl,%cl
  8025e9:	d3 ee                	shr    %cl,%esi
  8025eb:	89 f9                	mov    %edi,%ecx
  8025ed:	d3 e2                	shl    %cl,%edx
  8025ef:	8b 44 24 08          	mov    0x8(%esp),%eax
  8025f3:	88 d9                	mov    %bl,%cl
  8025f5:	d3 e8                	shr    %cl,%eax
  8025f7:	09 c2                	or     %eax,%edx
  8025f9:	89 d0                	mov    %edx,%eax
  8025fb:	89 f2                	mov    %esi,%edx
  8025fd:	f7 74 24 0c          	divl   0xc(%esp)
  802601:	89 d6                	mov    %edx,%esi
  802603:	89 c3                	mov    %eax,%ebx
  802605:	f7 e5                	mul    %ebp
  802607:	39 d6                	cmp    %edx,%esi
  802609:	72 19                	jb     802624 <__udivdi3+0xfc>
  80260b:	74 0b                	je     802618 <__udivdi3+0xf0>
  80260d:	89 d8                	mov    %ebx,%eax
  80260f:	31 ff                	xor    %edi,%edi
  802611:	e9 58 ff ff ff       	jmp    80256e <__udivdi3+0x46>
  802616:	66 90                	xchg   %ax,%ax
  802618:	8b 54 24 08          	mov    0x8(%esp),%edx
  80261c:	89 f9                	mov    %edi,%ecx
  80261e:	d3 e2                	shl    %cl,%edx
  802620:	39 c2                	cmp    %eax,%edx
  802622:	73 e9                	jae    80260d <__udivdi3+0xe5>
  802624:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802627:	31 ff                	xor    %edi,%edi
  802629:	e9 40 ff ff ff       	jmp    80256e <__udivdi3+0x46>
  80262e:	66 90                	xchg   %ax,%ax
  802630:	31 c0                	xor    %eax,%eax
  802632:	e9 37 ff ff ff       	jmp    80256e <__udivdi3+0x46>
  802637:	90                   	nop

00802638 <__umoddi3>:
  802638:	55                   	push   %ebp
  802639:	57                   	push   %edi
  80263a:	56                   	push   %esi
  80263b:	53                   	push   %ebx
  80263c:	83 ec 1c             	sub    $0x1c,%esp
  80263f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802643:	8b 74 24 34          	mov    0x34(%esp),%esi
  802647:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80264b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80264f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802653:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802657:	89 f3                	mov    %esi,%ebx
  802659:	89 fa                	mov    %edi,%edx
  80265b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80265f:	89 34 24             	mov    %esi,(%esp)
  802662:	85 c0                	test   %eax,%eax
  802664:	75 1a                	jne    802680 <__umoddi3+0x48>
  802666:	39 f7                	cmp    %esi,%edi
  802668:	0f 86 a2 00 00 00    	jbe    802710 <__umoddi3+0xd8>
  80266e:	89 c8                	mov    %ecx,%eax
  802670:	89 f2                	mov    %esi,%edx
  802672:	f7 f7                	div    %edi
  802674:	89 d0                	mov    %edx,%eax
  802676:	31 d2                	xor    %edx,%edx
  802678:	83 c4 1c             	add    $0x1c,%esp
  80267b:	5b                   	pop    %ebx
  80267c:	5e                   	pop    %esi
  80267d:	5f                   	pop    %edi
  80267e:	5d                   	pop    %ebp
  80267f:	c3                   	ret    
  802680:	39 f0                	cmp    %esi,%eax
  802682:	0f 87 ac 00 00 00    	ja     802734 <__umoddi3+0xfc>
  802688:	0f bd e8             	bsr    %eax,%ebp
  80268b:	83 f5 1f             	xor    $0x1f,%ebp
  80268e:	0f 84 ac 00 00 00    	je     802740 <__umoddi3+0x108>
  802694:	bf 20 00 00 00       	mov    $0x20,%edi
  802699:	29 ef                	sub    %ebp,%edi
  80269b:	89 fe                	mov    %edi,%esi
  80269d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8026a1:	89 e9                	mov    %ebp,%ecx
  8026a3:	d3 e0                	shl    %cl,%eax
  8026a5:	89 d7                	mov    %edx,%edi
  8026a7:	89 f1                	mov    %esi,%ecx
  8026a9:	d3 ef                	shr    %cl,%edi
  8026ab:	09 c7                	or     %eax,%edi
  8026ad:	89 e9                	mov    %ebp,%ecx
  8026af:	d3 e2                	shl    %cl,%edx
  8026b1:	89 14 24             	mov    %edx,(%esp)
  8026b4:	89 d8                	mov    %ebx,%eax
  8026b6:	d3 e0                	shl    %cl,%eax
  8026b8:	89 c2                	mov    %eax,%edx
  8026ba:	8b 44 24 08          	mov    0x8(%esp),%eax
  8026be:	d3 e0                	shl    %cl,%eax
  8026c0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8026c4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8026c8:	89 f1                	mov    %esi,%ecx
  8026ca:	d3 e8                	shr    %cl,%eax
  8026cc:	09 d0                	or     %edx,%eax
  8026ce:	d3 eb                	shr    %cl,%ebx
  8026d0:	89 da                	mov    %ebx,%edx
  8026d2:	f7 f7                	div    %edi
  8026d4:	89 d3                	mov    %edx,%ebx
  8026d6:	f7 24 24             	mull   (%esp)
  8026d9:	89 c6                	mov    %eax,%esi
  8026db:	89 d1                	mov    %edx,%ecx
  8026dd:	39 d3                	cmp    %edx,%ebx
  8026df:	0f 82 87 00 00 00    	jb     80276c <__umoddi3+0x134>
  8026e5:	0f 84 91 00 00 00    	je     80277c <__umoddi3+0x144>
  8026eb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8026ef:	29 f2                	sub    %esi,%edx
  8026f1:	19 cb                	sbb    %ecx,%ebx
  8026f3:	89 d8                	mov    %ebx,%eax
  8026f5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8026f9:	d3 e0                	shl    %cl,%eax
  8026fb:	89 e9                	mov    %ebp,%ecx
  8026fd:	d3 ea                	shr    %cl,%edx
  8026ff:	09 d0                	or     %edx,%eax
  802701:	89 e9                	mov    %ebp,%ecx
  802703:	d3 eb                	shr    %cl,%ebx
  802705:	89 da                	mov    %ebx,%edx
  802707:	83 c4 1c             	add    $0x1c,%esp
  80270a:	5b                   	pop    %ebx
  80270b:	5e                   	pop    %esi
  80270c:	5f                   	pop    %edi
  80270d:	5d                   	pop    %ebp
  80270e:	c3                   	ret    
  80270f:	90                   	nop
  802710:	89 fd                	mov    %edi,%ebp
  802712:	85 ff                	test   %edi,%edi
  802714:	75 0b                	jne    802721 <__umoddi3+0xe9>
  802716:	b8 01 00 00 00       	mov    $0x1,%eax
  80271b:	31 d2                	xor    %edx,%edx
  80271d:	f7 f7                	div    %edi
  80271f:	89 c5                	mov    %eax,%ebp
  802721:	89 f0                	mov    %esi,%eax
  802723:	31 d2                	xor    %edx,%edx
  802725:	f7 f5                	div    %ebp
  802727:	89 c8                	mov    %ecx,%eax
  802729:	f7 f5                	div    %ebp
  80272b:	89 d0                	mov    %edx,%eax
  80272d:	e9 44 ff ff ff       	jmp    802676 <__umoddi3+0x3e>
  802732:	66 90                	xchg   %ax,%ax
  802734:	89 c8                	mov    %ecx,%eax
  802736:	89 f2                	mov    %esi,%edx
  802738:	83 c4 1c             	add    $0x1c,%esp
  80273b:	5b                   	pop    %ebx
  80273c:	5e                   	pop    %esi
  80273d:	5f                   	pop    %edi
  80273e:	5d                   	pop    %ebp
  80273f:	c3                   	ret    
  802740:	3b 04 24             	cmp    (%esp),%eax
  802743:	72 06                	jb     80274b <__umoddi3+0x113>
  802745:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802749:	77 0f                	ja     80275a <__umoddi3+0x122>
  80274b:	89 f2                	mov    %esi,%edx
  80274d:	29 f9                	sub    %edi,%ecx
  80274f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802753:	89 14 24             	mov    %edx,(%esp)
  802756:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80275a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80275e:	8b 14 24             	mov    (%esp),%edx
  802761:	83 c4 1c             	add    $0x1c,%esp
  802764:	5b                   	pop    %ebx
  802765:	5e                   	pop    %esi
  802766:	5f                   	pop    %edi
  802767:	5d                   	pop    %ebp
  802768:	c3                   	ret    
  802769:	8d 76 00             	lea    0x0(%esi),%esi
  80276c:	2b 04 24             	sub    (%esp),%eax
  80276f:	19 fa                	sbb    %edi,%edx
  802771:	89 d1                	mov    %edx,%ecx
  802773:	89 c6                	mov    %eax,%esi
  802775:	e9 71 ff ff ff       	jmp    8026eb <__umoddi3+0xb3>
  80277a:	66 90                	xchg   %ax,%ax
  80277c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802780:	72 ea                	jb     80276c <__umoddi3+0x134>
  802782:	89 d9                	mov    %ebx,%ecx
  802784:	e9 62 ff ff ff       	jmp    8026eb <__umoddi3+0xb3>
