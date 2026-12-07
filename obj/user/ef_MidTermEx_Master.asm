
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
  80004b:	68 00 2e 80 00       	push   $0x802e00
  800050:	e8 aa 1d 00 00       	call   801dff <smalloc>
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
  80006f:	68 02 2e 80 00       	push   $0x802e02
  800074:	e8 86 1d 00 00       	call   801dff <smalloc>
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
  8000a4:	68 09 2e 80 00       	push   $0x802e09
  8000a9:	e8 51 1d 00 00       	call   801dff <smalloc>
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
  8000cf:	68 17 2e 80 00       	push   $0x802e17
  8000d4:	50                   	push   %eax
  8000d5:	e8 39 2a 00 00       	call   802b13 <create_semaphore>
  8000da:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  8000dd:	8d 45 c0             	lea    -0x40(%ebp),%eax
  8000e0:	83 ec 04             	sub    $0x4,%esp
  8000e3:	6a 00                	push   $0x0
  8000e5:	68 19 2e 80 00       	push   $0x802e19
  8000ea:	50                   	push   %eax
  8000eb:	e8 23 2a 00 00       	call   802b13 <create_semaphore>
  8000f0:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  8000f3:	8d 45 bc             	lea    -0x44(%ebp),%eax
  8000f6:	83 ec 04             	sub    $0x4,%esp
  8000f9:	6a 01                	push   $0x1
  8000fb:	68 22 2e 80 00       	push   $0x802e22
  800100:	50                   	push   %eax
  800101:	e8 0d 2a 00 00       	call   802b13 <create_semaphore>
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
  800123:	68 35 2e 80 00       	push   $0x802e35
  800128:	e8 c1 1f 00 00       	call   8020ee <sys_create_env>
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
  80014d:	68 3f 2e 80 00       	push   $0x802e3f
  800152:	e8 97 1f 00 00       	call   8020ee <sys_create_env>
  800157:	83 c4 10             	add    $0x10,%esp
  80015a:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (envIdProcessA == E_ENV_CREATION_ERROR || envIdProcessB == E_ENV_CREATION_ERROR)
  80015d:	83 7d d4 ee          	cmpl   $0xffffffee,-0x2c(%ebp)
  800161:	74 06                	je     800169 <_main+0x131>
  800163:	83 7d d0 ee          	cmpl   $0xffffffee,-0x30(%ebp)
  800167:	75 14                	jne    80017d <_main+0x145>
		panic("NO AVAILABLE ENVs...");
  800169:	83 ec 04             	sub    $0x4,%esp
  80016c:	68 49 2e 80 00       	push   $0x802e49
  800171:	6a 2b                	push   $0x2b
  800173:	68 5e 2e 80 00       	push   $0x802e5e
  800178:	e8 bc 03 00 00       	call   800539 <_panic>

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  80017d:	83 ec 0c             	sub    $0xc,%esp
  800180:	ff 75 d4             	pushl  -0x2c(%ebp)
  800183:	e8 84 1f 00 00       	call   80210c <sys_run_env>
  800188:	83 c4 10             	add    $0x10,%esp
	//env_sleep(10000);
	sys_run_env(envIdProcessB);
  80018b:	83 ec 0c             	sub    $0xc,%esp
  80018e:	ff 75 d0             	pushl  -0x30(%ebp)
  800191:	e8 76 1f 00 00       	call   80210c <sys_run_env>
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
  8001a9:	e8 99 29 00 00       	call   802b47 <wait_semaphore>
  8001ae:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  8001b1:	83 ec 0c             	sub    $0xc,%esp
  8001b4:	ff 75 c0             	pushl  -0x40(%ebp)
  8001b7:	e8 8b 29 00 00       	call   802b47 <wait_semaphore>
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
  8001d5:	68 79 2e 80 00       	push   $0x802e79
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
  8001ef:	68 90 2e 80 00       	push   $0x802e90
  8001f4:	6a 42                	push   $0x42
  8001f6:	68 5e 2e 80 00       	push   $0x802e5e
  8001fb:	e8 39 03 00 00       	call   800539 <_panic>

	int32 parentenvID = sys_getparentenvid();
  800200:	e8 70 1f 00 00       	call   802175 <sys_getparentenvid>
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
  80021c:	68 09 2e 80 00       	push   $0x802e09
  800221:	ff 75 cc             	pushl  -0x34(%ebp)
  800224:	e8 0d 1c 00 00       	call   801e36 <sget>
  800229:	83 c4 10             	add    $0x10,%esp
  80022c:	89 45 c8             	mov    %eax,-0x38(%ebp)

		//DISABLE the interrupt to ensure the env_free is done as a whole without preemption
		//to avoid context switch (due to clock interrupt) while freeing the env to prevent:
		//	1. context switching to a wrong process specially in the part of temporarily switching the CPU process for freeing shared variables
		//	2. changing the # free frames
		char changeIntCmd[100] = "__changeInterruptStatus__";
  80022f:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800235:	bb ee 2e 80 00       	mov    $0x802eee,%ebx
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
  800264:	e8 f3 20 00 00       	call   80235c <sys_utilities>
  800269:	83 c4 10             	add    $0x10,%esp
		{
			sys_destroy_env(envIdProcessA);
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	ff 75 d4             	pushl  -0x2c(%ebp)
  800272:	e8 b1 1e 00 00       	call   802128 <sys_destroy_env>
  800277:	83 c4 10             	add    $0x10,%esp
			sys_destroy_env(envIdProcessB);
  80027a:	83 ec 0c             	sub    $0xc,%esp
  80027d:	ff 75 d0             	pushl  -0x30(%ebp)
  800280:	e8 a3 1e 00 00       	call   802128 <sys_destroy_env>
  800285:	83 c4 10             	add    $0x10,%esp
		}
		sys_utilities(changeIntCmd, 1);
  800288:	83 ec 08             	sub    $0x8,%esp
  80028b:	6a 01                	push   $0x1
  80028d:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800293:	50                   	push   %eax
  800294:	e8 c3 20 00 00       	call   80235c <sys_utilities>
  800299:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80029c:	e8 43 1c 00 00       	call   801ee4 <sys_lock_cons>
		{
			(*AllFinish)++ ;
  8002a1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002a4:	8b 00                	mov    (%eax),%eax
  8002a6:	8d 50 01             	lea    0x1(%eax),%edx
  8002a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002ac:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  8002ae:	e8 4b 1c 00 00       	call   801efe <sys_unlock_cons>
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
  8002c9:	e8 8e 1e 00 00       	call   80215c <sys_getenvindex>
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
  80033a:	bb cf 30 80 00       	mov    $0x8030cf,%ebx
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
  800372:	e8 e5 1f 00 00       	call   80235c <sys_utilities>
  800377:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80037a:	e8 65 1b 00 00       	call   801ee4 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80037f:	83 ec 0c             	sub    $0xc,%esp
  800382:	68 6c 2f 80 00       	push   $0x802f6c
  800387:	e8 7b 04 00 00       	call   800807 <cprintf>
  80038c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80038f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800392:	85 c0                	test   %eax,%eax
  800394:	74 58                	je     8003ee <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800396:	e8 df 1f 00 00       	call   80237a <sys_get_optimal_num_faults>
  80039b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80039e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003a4:	bb 33 31 80 00       	mov    $0x803133,%ebx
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
  8003d1:	e8 86 1f 00 00       	call   80235c <sys_utilities>
  8003d6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8003df:	68 94 2f 80 00       	push   $0x802f94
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
  800409:	68 b8 2f 80 00       	push   $0x802fb8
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
  80043a:	68 e4 2f 80 00       	push   $0x802fe4
  80043f:	e8 c3 03 00 00       	call   800807 <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800447:	a1 20 40 80 00       	mov    0x804020,%eax
  80044c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800452:	83 ec 08             	sub    $0x8,%esp
  800455:	50                   	push   %eax
  800456:	68 41 30 80 00       	push   $0x803041
  80045b:	e8 a7 03 00 00       	call   800807 <cprintf>
  800460:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800463:	83 ec 0c             	sub    $0xc,%esp
  800466:	68 5a 30 80 00       	push   $0x80305a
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
  800494:	68 76 30 80 00       	push   $0x803076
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
  8004ad:	68 85 30 80 00       	push   $0x803085
  8004b2:	e8 50 03 00 00       	call   800807 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004ba:	a1 20 40 80 00       	mov    0x804020,%eax
  8004bf:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004c5:	83 ec 08             	sub    $0x8,%esp
  8004c8:	50                   	push   %eax
  8004c9:	68 8c 30 80 00       	push   $0x80308c
  8004ce:	e8 34 03 00 00       	call   800807 <cprintf>
  8004d3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004d6:	a1 20 40 80 00       	mov    0x804020,%eax
  8004db:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004e1:	83 ec 08             	sub    $0x8,%esp
  8004e4:	50                   	push   %eax
  8004e5:	68 ac 30 80 00       	push   $0x8030ac
  8004ea:	e8 18 03 00 00       	call   800807 <cprintf>
  8004ef:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004f2:	83 ec 0c             	sub    $0xc,%esp
  8004f5:	68 6c 2f 80 00       	push   $0x802f6c
  8004fa:	e8 08 03 00 00       	call   800807 <cprintf>
  8004ff:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800502:	e8 f7 19 00 00       	call   801efe <sys_unlock_cons>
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
  800520:	e8 03 1c 00 00       	call   802128 <sys_destroy_env>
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
  800531:	e8 58 1c 00 00       	call   80218e <sys_exit_env>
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
  80055a:	68 98 31 80 00       	push   $0x803198
  80055f:	e8 a3 02 00 00       	call   800807 <cprintf>
  800564:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800567:	a1 04 40 80 00       	mov    0x804004,%eax
  80056c:	83 ec 0c             	sub    $0xc,%esp
  80056f:	ff 75 0c             	pushl  0xc(%ebp)
  800572:	ff 75 08             	pushl  0x8(%ebp)
  800575:	50                   	push   %eax
  800576:	68 a0 31 80 00       	push   $0x8031a0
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
  80059c:	68 c8 31 80 00       	push   $0x8031c8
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
  8005cb:	68 cc 31 80 00       	push   $0x8031cc
  8005d0:	6a 26                	push   $0x26
  8005d2:	68 18 32 80 00       	push   $0x803218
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
  8006a0:	68 24 32 80 00       	push   $0x803224
  8006a5:	6a 3a                	push   $0x3a
  8006a7:	68 18 32 80 00       	push   $0x803218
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
  800713:	68 78 32 80 00       	push   $0x803278
  800718:	6a 44                	push   $0x44
  80071a:	68 18 32 80 00       	push   $0x803218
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
  800772:	e8 29 17 00 00       	call   801ea0 <sys_cputs>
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
  8007f0:	e8 ab 16 00 00       	call   801ea0 <sys_cputs>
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
  80087f:	e8 60 16 00 00       	call   801ee4 <sys_lock_cons>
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
  80089f:	e8 5a 16 00 00       	call   801efe <sys_unlock_cons>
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
  8008e9:	e8 9a 22 00 00       	call   802b88 <__udivdi3>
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
  800939:	e8 5a 23 00 00       	call   802c98 <__umoddi3>
  80093e:	83 c4 10             	add    $0x10,%esp
  800941:	05 f4 34 80 00       	add    $0x8034f4,%eax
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
  800a94:	8b 04 85 18 35 80 00 	mov    0x803518(,%eax,4),%eax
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
  800b75:	8b 34 9d 60 33 80 00 	mov    0x803360(,%ebx,4),%esi
  800b7c:	85 f6                	test   %esi,%esi
  800b7e:	75 19                	jne    800b99 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b80:	53                   	push   %ebx
  800b81:	68 05 35 80 00       	push   $0x803505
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
  800b9a:	68 0e 35 80 00       	push   $0x80350e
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
  800bc7:	be 11 35 80 00       	mov    $0x803511,%esi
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
  8016fb:	e8 e8 0c 00 00       	call   8023e8 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801700:	e8 92 0b 00 00       	call   802297 <sys_get_uheap_strategy>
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
  80172e:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801731:	83 ec 0c             	sub    $0xc,%esp
  801734:	68 00 10 00 00       	push   $0x1000
  801739:	e8 52 01 00 00       	call   801890 <malloc>
  80173e:	83 c4 10             	add    $0x10,%esp
  801741:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801744:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801748:	75 0a                	jne    801754 <create_buddy_space+0x29>
			return NULL;
  80174a:	b8 00 00 00 00       	mov    $0x0,%eax
  80174f:	e9 9f 00 00 00       	jmp    8017f3 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801754:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801757:	a1 20 41 80 00       	mov    0x804120,%eax
  80175c:	29 c2                	sub    %eax,%edx
  80175e:	89 d0                	mov    %edx,%eax
  801760:	c1 e8 0c             	shr    $0xc,%eax
  801763:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801766:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801769:	01 c0                	add    %eax,%eax
  80176b:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801772:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801776:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801779:	05 00 08 00 00       	add    $0x800,%eax
  80177e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801781:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801784:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801787:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80178a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  80178e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801792:	75 14                	jne    8017a8 <create_buddy_space+0x7d>
  801794:	83 ec 04             	sub    $0x4,%esp
  801797:	68 88 36 80 00       	push   $0x803688
  80179c:	6a 2f                	push   $0x2f
  80179e:	68 ab 36 80 00       	push   $0x8036ab
  8017a3:	e8 91 ed ff ff       	call   800539 <_panic>
  8017a8:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8017ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017b1:	89 50 02             	mov    %edx,0x2(%eax)
  8017b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017b7:	8b 40 02             	mov    0x2(%eax),%eax
  8017ba:	85 c0                	test   %eax,%eax
  8017bc:	74 0d                	je     8017cb <create_buddy_space+0xa0>
  8017be:	a1 10 41 80 00       	mov    0x804110,%eax
  8017c3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017c6:	89 50 06             	mov    %edx,0x6(%eax)
  8017c9:	eb 08                	jmp    8017d3 <create_buddy_space+0xa8>
  8017cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017ce:	a3 14 41 80 00       	mov    %eax,0x804114
  8017d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017d6:	a3 10 41 80 00       	mov    %eax,0x804110
  8017db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017de:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8017e5:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8017ea:	40                   	inc    %eax
  8017eb:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  8017f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8017f3:	c9                   	leave  
  8017f4:	c3                   	ret    

008017f5 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8017f5:	55                   	push   %ebp
  8017f6:	89 e5                	mov    %esp,%ebp
  8017f8:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  8017fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801801:	a1 20 41 80 00       	mov    0x804120,%eax
  801806:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801809:	72 16                	jb     801821 <delete_buddy_space+0x2c>
  80180b:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801810:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801813:	73 0c                	jae    801821 <delete_buddy_space+0x2c>
  801815:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801818:	25 ff 0f 00 00       	and    $0xfff,%eax
  80181d:	85 c0                	test   %eax,%eax
  80181f:	74 14                	je     801835 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801821:	ff 75 f4             	pushl  -0xc(%ebp)
  801824:	68 b8 36 80 00       	push   $0x8036b8
  801829:	6a 3e                	push   $0x3e
  80182b:	68 ab 36 80 00       	push   $0x8036ab
  801830:	e8 04 ed ff ff       	call   800539 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801835:	a1 20 41 80 00       	mov    0x804120,%eax
  80183a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80183d:	29 c2                	sub    %eax,%edx
  80183f:	89 d0                	mov    %edx,%eax
  801841:	c1 e8 0c             	shr    $0xc,%eax
  801844:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801847:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80184a:	01 c0                	add    %eax,%eax
  80184c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801853:	c1 e8 1c             	shr    $0x1c,%eax
  801856:	83 f8 02             	cmp    $0x2,%eax
  801859:	74 14                	je     80186f <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  80185b:	ff 75 f4             	pushl  -0xc(%ebp)
  80185e:	68 e4 36 80 00       	push   $0x8036e4
  801863:	6a 41                	push   $0x41
  801865:	68 ab 36 80 00       	push   $0x8036ab
  80186a:	e8 ca ec ff ff       	call   800539 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  80186f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801872:	01 c0                	add    %eax,%eax
  801874:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  80187b:	01 00 00 10 
		free(va);
  80187f:	83 ec 0c             	sub    $0xc,%esp
  801882:	ff 75 08             	pushl  0x8(%ebp)
  801885:	e8 8e 02 00 00       	call   801b18 <free>
  80188a:	83 c4 10             	add    $0x10,%esp
}
  80188d:	90                   	nop
  80188e:	c9                   	leave  
  80188f:	c3                   	ret    

00801890 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801890:	55                   	push   %ebp
  801891:	89 e5                	mov    %esp,%ebp
  801893:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801896:	e8 51 fe ff ff       	call   8016ec <uheap_init>
	if (size == 0) return NULL ;
  80189b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80189f:	75 0a                	jne    8018ab <malloc+0x1b>
  8018a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8018a6:	e9 6b 02 00 00       	jmp    801b16 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  8018ab:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  8018b2:	77 13                	ja     8018c7 <malloc+0x37>
			return alloc_block(size);
  8018b4:	83 ec 0c             	sub    $0xc,%esp
  8018b7:	ff 75 08             	pushl  0x8(%ebp)
  8018ba:	e8 e4 0b 00 00       	call   8024a3 <alloc_block>
  8018bf:	83 c4 10             	add    $0x10,%esp
  8018c2:	e9 4f 02 00 00       	jmp    801b16 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  8018c7:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8018ce:	76 0a                	jbe    8018da <malloc+0x4a>
			return NULL;
  8018d0:	b8 00 00 00 00       	mov    $0x0,%eax
  8018d5:	e9 3c 02 00 00       	jmp    801b16 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8018da:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8018e1:	8b 55 08             	mov    0x8(%ebp),%edx
  8018e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8018e7:	01 d0                	add    %edx,%eax
  8018e9:	48                   	dec    %eax
  8018ea:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8018ed:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018f0:	ba 00 00 00 00       	mov    $0x0,%edx
  8018f5:	f7 75 d4             	divl   -0x2c(%ebp)
  8018f8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018fb:	29 d0                	sub    %edx,%eax
  8018fd:	c1 e8 0c             	shr    $0xc,%eax
  801900:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801903:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  80190a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80190d:	01 c0                	add    %eax,%eax
  80190f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801912:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801915:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80191c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80191f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801926:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80192d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801934:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80193b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801942:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801949:	eb 64                	jmp    8019af <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80194b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80194e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801953:	01 c0                	add    %eax,%eax
  801955:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80195c:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801961:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801964:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801967:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80196a:	75 0e                	jne    80197a <malloc+0xea>
			{
				exLink = cur;
  80196c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80196f:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801972:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801975:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801978:	eb 3b                	jmp    8019b5 <malloc+0x125>
			}
			if (len > wLen)
  80197a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80197d:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801980:	76 12                	jbe    801994 <malloc+0x104>
			{
				wLen = len;
  801982:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801985:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801988:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80198b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  80198e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801991:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801994:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801997:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  80199a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80199d:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8019a2:	01 c0                	add    %eax,%eax
  8019a4:	40                   	inc    %eax
  8019a5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  8019af:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8019b3:	75 96                	jne    80194b <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  8019b5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019b9:	74 4f                	je     801a0a <malloc+0x17a>
		{
			idx = exLink - 1;
  8019bb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019be:	48                   	dec    %eax
  8019bf:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  8019c2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8019c6:	75 1c                	jne    8019e4 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  8019c8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019cb:	01 c0                	add    %eax,%eax
  8019cd:	40                   	inc    %eax
  8019ce:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8019d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8019d8:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8019df:	e9 e2 00 00 00       	jmp    801ac6 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  8019e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019e7:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8019ec:	01 c0                	add    %eax,%eax
  8019ee:	8d 50 01             	lea    0x1(%eax),%edx
  8019f1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019f4:	01 c0                	add    %eax,%eax
  8019f6:	40                   	inc    %eax
  8019f7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019fe:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801a05:	e9 bc 00 00 00       	jmp    801ac6 <malloc+0x236>
		}
		else if (wLen > need)
  801a0a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a0d:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a10:	76 77                	jbe    801a89 <malloc+0x1f9>
		{
			idx = wLink - 1;
  801a12:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801a15:	48                   	dec    %eax
  801a16:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801a19:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a1c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a1f:	01 d0                	add    %edx,%eax
  801a21:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  801a24:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801a27:	01 c0                	add    %eax,%eax
  801a29:	89 c2                	mov    %eax,%edx
  801a2b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a2e:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801a31:	0d 00 00 00 30       	or     $0x30000000,%eax
  801a36:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801a3d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801a40:	01 c0                	add    %eax,%eax
  801a42:	8d 50 01             	lea    0x1(%eax),%edx
  801a45:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a48:	01 c0                	add    %eax,%eax
  801a4a:	40                   	inc    %eax
  801a4b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a52:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801a59:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801a5d:	75 12                	jne    801a71 <malloc+0x1e1>
				__uhm[head] = r + 1;
  801a5f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801a62:	8d 50 01             	lea    0x1(%eax),%edx
  801a65:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801a68:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801a6f:	eb 55                	jmp    801ac6 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801a71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a74:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801a79:	01 c0                	add    %eax,%eax
  801a7b:	40                   	inc    %eax
  801a7c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801a7f:	42                   	inc    %edx
  801a80:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801a87:	eb 3d                	jmp    801ac6 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801a89:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a8f:	a1 20 41 80 00       	mov    0x804120,%eax
  801a94:	29 c2                	sub    %eax,%edx
  801a96:	89 d0                	mov    %edx,%eax
  801a98:	c1 e8 0c             	shr    $0xc,%eax
  801a9b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801a9e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801aa1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801aa4:	01 d0                	add    %edx,%eax
  801aa6:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801aa9:	76 07                	jbe    801ab2 <malloc+0x222>
				return NULL;
  801aab:	b8 00 00 00 00       	mov    $0x0,%eax
  801ab0:	eb 64                	jmp    801b16 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  801ab2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ab5:	c1 e0 0c             	shl    $0xc,%eax
  801ab8:	89 c2                	mov    %eax,%edx
  801aba:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801abf:	01 d0                	add    %edx,%eax
  801ac1:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801ac6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ac9:	01 c0                	add    %eax,%eax
  801acb:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801ace:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801ad4:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801adb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ade:	01 c0                	add    %eax,%eax
  801ae0:	40                   	inc    %eax
  801ae1:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801ae8:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aef:	c1 e0 0c             	shl    $0xc,%eax
  801af2:	89 c2                	mov    %eax,%edx
  801af4:	a1 20 41 80 00       	mov    0x804120,%eax
  801af9:	01 d0                	add    %edx,%eax
  801afb:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  801afe:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b01:	c1 e0 0c             	shl    $0xc,%eax
  801b04:	83 ec 08             	sub    $0x8,%esp
  801b07:	50                   	push   %eax
  801b08:	ff 75 b8             	pushl  -0x48(%ebp)
  801b0b:	e8 bc 08 00 00       	call   8023cc <sys_allocate_user_mem>
  801b10:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  801b13:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  801b16:	c9                   	leave  
  801b17:	c3                   	ret    

00801b18 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801b18:	55                   	push   %ebp
  801b19:	89 e5                	mov    %esp,%ebp
  801b1b:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801b1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b21:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  801b24:	a1 20 41 80 00       	mov    0x804120,%eax
  801b29:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801b2c:	72 0a                	jb     801b38 <free+0x20>
  801b2e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b33:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801b36:	72 17                	jb     801b4f <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801b38:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b3b:	68 18 37 80 00       	push   $0x803718
  801b40:	68 a8 00 00 00       	push   $0xa8
  801b45:	68 ab 36 80 00       	push   $0x8036ab
  801b4a:	e8 ea e9 ff ff       	call   800539 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801b4f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b52:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801b55:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b58:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801b5d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801b60:	a1 20 41 80 00       	mov    0x804120,%eax
  801b65:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801b68:	29 c2                	sub    %eax,%edx
  801b6a:	89 d0                	mov    %edx,%eax
  801b6c:	c1 e8 0c             	shr    $0xc,%eax
  801b6f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801b72:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b75:	01 c0                	add    %eax,%eax
  801b77:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b7e:	c1 e8 1c             	shr    $0x1c,%eax
  801b81:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  801b84:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801b88:	75 1b                	jne    801ba5 <free+0x8d>
  801b8a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b8d:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801b90:	74 13                	je     801ba5 <free+0x8d>
		{
			free_block(virtual_address);
  801b92:	83 ec 0c             	sub    $0xc,%esp
  801b95:	ff 75 08             	pushl  0x8(%ebp)
  801b98:	e8 d5 0b 00 00       	call   802772 <free_block>
  801b9d:	83 c4 10             	add    $0x10,%esp
			return;
  801ba0:	e9 58 02 00 00       	jmp    801dfd <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801ba5:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801ba9:	75 08                	jne    801bb3 <free+0x9b>
  801bab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bae:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801bb1:	74 17                	je     801bca <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801bb3:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bb6:	68 18 37 80 00       	push   $0x803718
  801bbb:	68 b4 00 00 00       	push   $0xb4
  801bc0:	68 ab 36 80 00       	push   $0x8036ab
  801bc5:	e8 6f e9 ff ff       	call   800539 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801bca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801bcd:	01 c0                	add    %eax,%eax
  801bcf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bd6:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801bdb:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  801bde:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801be1:	c1 e0 0c             	shl    $0xc,%eax
  801be4:	83 ec 08             	sub    $0x8,%esp
  801be7:	50                   	push   %eax
  801be8:	ff 75 d4             	pushl  -0x2c(%ebp)
  801beb:	e8 c0 07 00 00       	call   8023b0 <sys_free_user_mem>
  801bf0:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801bf3:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801bfa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801bfd:	01 c0                	add    %eax,%eax
  801bff:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801c02:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801c08:	a1 20 41 80 00       	mov    0x804120,%eax
  801c0d:	29 c2                	sub    %eax,%edx
  801c0f:	89 d0                	mov    %edx,%eax
  801c11:	c1 e8 0c             	shr    $0xc,%eax
  801c14:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801c17:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801c1e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c25:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801c28:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c2f:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801c32:	eb 21                	jmp    801c55 <free+0x13d>
		{
			pp = prv;
  801c34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c37:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801c3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c3d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801c40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c43:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c48:	01 c0                	add    %eax,%eax
  801c4a:	40                   	inc    %eax
  801c4b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c52:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801c55:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c59:	74 09                	je     801c64 <free+0x14c>
  801c5b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c5e:	48                   	dec    %eax
  801c5f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801c62:	72 d0                	jb     801c34 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801c64:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801c67:	01 c0                	add    %eax,%eax
  801c69:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c70:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801c74:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801c77:	01 c0                	add    %eax,%eax
  801c79:	40                   	inc    %eax
  801c7a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c81:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801c85:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801c88:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c8b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c8e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801c91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c94:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c9a:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801c9d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ca1:	74 6b                	je     801d0e <free+0x1f6>
  801ca3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ca6:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801ca9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801cac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801caf:	01 d0                	add    %edx,%eax
  801cb1:	39 c1                	cmp    %eax,%ecx
  801cb3:	75 59                	jne    801d0e <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801cb5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cb8:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801cbd:	01 c0                	add    %eax,%eax
  801cbf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cc6:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801ccb:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801cce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cd1:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801cd6:	01 c0                	add    %eax,%eax
  801cd8:	40                   	inc    %eax
  801cd9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ce0:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801ce3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ce6:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ceb:	01 c0                	add    %eax,%eax
  801ced:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801cf4:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801cf8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cfb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801d00:	01 c0                	add    %eax,%eax
  801d02:	40                   	inc    %eax
  801d03:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801d0a:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801d0e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801d12:	74 44                	je     801d58 <free+0x240>
  801d14:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d17:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801d1c:	01 c0                	add    %eax,%eax
  801d1e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d25:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801d2a:	89 c2                	mov    %eax,%edx
  801d2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d2f:	01 d0                	add    %edx,%eax
  801d31:	48                   	dec    %eax
  801d32:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801d35:	75 21                	jne    801d58 <free+0x240>
		{
			start = prv - 1;
  801d37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d3a:	48                   	dec    %eax
  801d3b:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801d3e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d41:	01 c0                	add    %eax,%eax
  801d43:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d4a:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801d4f:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801d52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d55:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801d58:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801d5b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d5e:	01 d0                	add    %edx,%eax
  801d60:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801d63:	75 3e                	jne    801da3 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801d65:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d68:	01 c0                	add    %eax,%eax
  801d6a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801d71:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801d75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d78:	01 c0                	add    %eax,%eax
  801d7a:	40                   	inc    %eax
  801d7b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801d82:	00 00 00 00 
			link = 0;
  801d86:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801d8d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d90:	c1 e0 0c             	shl    $0xc,%eax
  801d93:	89 c2                	mov    %eax,%edx
  801d95:	a1 20 41 80 00       	mov    0x804120,%eax
  801d9a:	01 d0                	add    %edx,%eax
  801d9c:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801da1:	eb 2e                	jmp    801dd1 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801da3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801da6:	01 c0                	add    %eax,%eax
  801da8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801dab:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801db1:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801db8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dbb:	01 c0                	add    %eax,%eax
  801dbd:	8d 50 01             	lea    0x1(%eax),%edx
  801dc0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dc3:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801dca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dcd:	40                   	inc    %eax
  801dce:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801dd1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801dd5:	75 0f                	jne    801de6 <free+0x2ce>
			__uhm[head] = link;
  801dd7:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801dda:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801ddd:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801de4:	eb 17                	jmp    801dfd <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801de6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801de9:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801dee:	01 c0                	add    %eax,%eax
  801df0:	8d 50 01             	lea    0x1(%eax),%edx
  801df3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801df6:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801dfd:	c9                   	leave  
  801dfe:	c3                   	ret    

00801dff <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801dff:	55                   	push   %ebp
  801e00:	89 e5                	mov    %esp,%ebp
  801e02:	83 ec 18             	sub    $0x18,%esp
  801e05:	8b 45 10             	mov    0x10(%ebp),%eax
  801e08:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e0b:	e8 dc f8 ff ff       	call   8016ec <uheap_init>
	if (size == 0) return NULL ;
  801e10:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e14:	75 07                	jne    801e1d <smalloc+0x1e>
  801e16:	b8 00 00 00 00       	mov    $0x0,%eax
  801e1b:	eb 17                	jmp    801e34 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801e1d:	83 ec 04             	sub    $0x4,%esp
  801e20:	68 3c 37 80 00       	push   $0x80373c
  801e25:	68 fa 00 00 00       	push   $0xfa
  801e2a:	68 ab 36 80 00       	push   $0x8036ab
  801e2f:	e8 05 e7 ff ff       	call   800539 <_panic>
}
  801e34:	c9                   	leave  
  801e35:	c3                   	ret    

00801e36 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801e36:	55                   	push   %ebp
  801e37:	89 e5                	mov    %esp,%ebp
  801e39:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e3c:	e8 ab f8 ff ff       	call   8016ec <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801e41:	83 ec 04             	sub    $0x4,%esp
  801e44:	68 64 37 80 00       	push   $0x803764
  801e49:	68 0a 01 00 00       	push   $0x10a
  801e4e:	68 ab 36 80 00       	push   $0x8036ab
  801e53:	e8 e1 e6 ff ff       	call   800539 <_panic>

00801e58 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801e58:	55                   	push   %ebp
  801e59:	89 e5                	mov    %esp,%ebp
  801e5b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801e5e:	83 ec 04             	sub    $0x4,%esp
  801e61:	68 88 37 80 00       	push   $0x803788
  801e66:	68 19 01 00 00       	push   $0x119
  801e6b:	68 ab 36 80 00       	push   $0x8036ab
  801e70:	e8 c4 e6 ff ff       	call   800539 <_panic>

00801e75 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e75:	55                   	push   %ebp
  801e76:	89 e5                	mov    %esp,%ebp
  801e78:	57                   	push   %edi
  801e79:	56                   	push   %esi
  801e7a:	53                   	push   %ebx
  801e7b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e81:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e84:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e87:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e8a:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e8d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e90:	cd 30                	int    $0x30
  801e92:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e95:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e98:	83 c4 10             	add    $0x10,%esp
  801e9b:	5b                   	pop    %ebx
  801e9c:	5e                   	pop    %esi
  801e9d:	5f                   	pop    %edi
  801e9e:	5d                   	pop    %ebp
  801e9f:	c3                   	ret    

00801ea0 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ea0:	55                   	push   %ebp
  801ea1:	89 e5                	mov    %esp,%ebp
  801ea3:	83 ec 04             	sub    $0x4,%esp
  801ea6:	8b 45 10             	mov    0x10(%ebp),%eax
  801ea9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801eac:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801eaf:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801eb3:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb6:	6a 00                	push   $0x0
  801eb8:	51                   	push   %ecx
  801eb9:	52                   	push   %edx
  801eba:	ff 75 0c             	pushl  0xc(%ebp)
  801ebd:	50                   	push   %eax
  801ebe:	6a 00                	push   $0x0
  801ec0:	e8 b0 ff ff ff       	call   801e75 <syscall>
  801ec5:	83 c4 18             	add    $0x18,%esp
}
  801ec8:	90                   	nop
  801ec9:	c9                   	leave  
  801eca:	c3                   	ret    

00801ecb <sys_cgetc>:

int
sys_cgetc(void)
{
  801ecb:	55                   	push   %ebp
  801ecc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801ece:	6a 00                	push   $0x0
  801ed0:	6a 00                	push   $0x0
  801ed2:	6a 00                	push   $0x0
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 00                	push   $0x0
  801ed8:	6a 02                	push   $0x2
  801eda:	e8 96 ff ff ff       	call   801e75 <syscall>
  801edf:	83 c4 18             	add    $0x18,%esp
}
  801ee2:	c9                   	leave  
  801ee3:	c3                   	ret    

00801ee4 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ee4:	55                   	push   %ebp
  801ee5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ee7:	6a 00                	push   $0x0
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 03                	push   $0x3
  801ef3:	e8 7d ff ff ff       	call   801e75 <syscall>
  801ef8:	83 c4 18             	add    $0x18,%esp
}
  801efb:	90                   	nop
  801efc:	c9                   	leave  
  801efd:	c3                   	ret    

00801efe <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801efe:	55                   	push   %ebp
  801eff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801f01:	6a 00                	push   $0x0
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 04                	push   $0x4
  801f0d:	e8 63 ff ff ff       	call   801e75 <syscall>
  801f12:	83 c4 18             	add    $0x18,%esp
}
  801f15:	90                   	nop
  801f16:	c9                   	leave  
  801f17:	c3                   	ret    

00801f18 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801f18:	55                   	push   %ebp
  801f19:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801f1b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f21:	6a 00                	push   $0x0
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	52                   	push   %edx
  801f28:	50                   	push   %eax
  801f29:	6a 08                	push   $0x8
  801f2b:	e8 45 ff ff ff       	call   801e75 <syscall>
  801f30:	83 c4 18             	add    $0x18,%esp
}
  801f33:	c9                   	leave  
  801f34:	c3                   	ret    

00801f35 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801f35:	55                   	push   %ebp
  801f36:	89 e5                	mov    %esp,%ebp
  801f38:	56                   	push   %esi
  801f39:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801f3a:	8b 75 18             	mov    0x18(%ebp),%esi
  801f3d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f40:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f43:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f46:	8b 45 08             	mov    0x8(%ebp),%eax
  801f49:	56                   	push   %esi
  801f4a:	53                   	push   %ebx
  801f4b:	51                   	push   %ecx
  801f4c:	52                   	push   %edx
  801f4d:	50                   	push   %eax
  801f4e:	6a 09                	push   $0x9
  801f50:	e8 20 ff ff ff       	call   801e75 <syscall>
  801f55:	83 c4 18             	add    $0x18,%esp
}
  801f58:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f5b:	5b                   	pop    %ebx
  801f5c:	5e                   	pop    %esi
  801f5d:	5d                   	pop    %ebp
  801f5e:	c3                   	ret    

00801f5f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f5f:	55                   	push   %ebp
  801f60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f62:	6a 00                	push   $0x0
  801f64:	6a 00                	push   $0x0
  801f66:	6a 00                	push   $0x0
  801f68:	6a 00                	push   $0x0
  801f6a:	ff 75 08             	pushl  0x8(%ebp)
  801f6d:	6a 0a                	push   $0xa
  801f6f:	e8 01 ff ff ff       	call   801e75 <syscall>
  801f74:	83 c4 18             	add    $0x18,%esp
}
  801f77:	c9                   	leave  
  801f78:	c3                   	ret    

00801f79 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f79:	55                   	push   %ebp
  801f7a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 00                	push   $0x0
  801f82:	ff 75 0c             	pushl  0xc(%ebp)
  801f85:	ff 75 08             	pushl  0x8(%ebp)
  801f88:	6a 0b                	push   $0xb
  801f8a:	e8 e6 fe ff ff       	call   801e75 <syscall>
  801f8f:	83 c4 18             	add    $0x18,%esp
}
  801f92:	c9                   	leave  
  801f93:	c3                   	ret    

00801f94 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f94:	55                   	push   %ebp
  801f95:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f97:	6a 00                	push   $0x0
  801f99:	6a 00                	push   $0x0
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	6a 00                	push   $0x0
  801fa1:	6a 0c                	push   $0xc
  801fa3:	e8 cd fe ff ff       	call   801e75 <syscall>
  801fa8:	83 c4 18             	add    $0x18,%esp
}
  801fab:	c9                   	leave  
  801fac:	c3                   	ret    

00801fad <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801fad:	55                   	push   %ebp
  801fae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	6a 00                	push   $0x0
  801fb6:	6a 00                	push   $0x0
  801fb8:	6a 00                	push   $0x0
  801fba:	6a 0d                	push   $0xd
  801fbc:	e8 b4 fe ff ff       	call   801e75 <syscall>
  801fc1:	83 c4 18             	add    $0x18,%esp
}
  801fc4:	c9                   	leave  
  801fc5:	c3                   	ret    

00801fc6 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801fc6:	55                   	push   %ebp
  801fc7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801fc9:	6a 00                	push   $0x0
  801fcb:	6a 00                	push   $0x0
  801fcd:	6a 00                	push   $0x0
  801fcf:	6a 00                	push   $0x0
  801fd1:	6a 00                	push   $0x0
  801fd3:	6a 0e                	push   $0xe
  801fd5:	e8 9b fe ff ff       	call   801e75 <syscall>
  801fda:	83 c4 18             	add    $0x18,%esp
}
  801fdd:	c9                   	leave  
  801fde:	c3                   	ret    

00801fdf <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801fdf:	55                   	push   %ebp
  801fe0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801fe2:	6a 00                	push   $0x0
  801fe4:	6a 00                	push   $0x0
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 00                	push   $0x0
  801fea:	6a 00                	push   $0x0
  801fec:	6a 0f                	push   $0xf
  801fee:	e8 82 fe ff ff       	call   801e75 <syscall>
  801ff3:	83 c4 18             	add    $0x18,%esp
}
  801ff6:	c9                   	leave  
  801ff7:	c3                   	ret    

00801ff8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ff8:	55                   	push   %ebp
  801ff9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	ff 75 08             	pushl  0x8(%ebp)
  802006:	6a 10                	push   $0x10
  802008:	e8 68 fe ff ff       	call   801e75 <syscall>
  80200d:	83 c4 18             	add    $0x18,%esp
}
  802010:	c9                   	leave  
  802011:	c3                   	ret    

00802012 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802012:	55                   	push   %ebp
  802013:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802015:	6a 00                	push   $0x0
  802017:	6a 00                	push   $0x0
  802019:	6a 00                	push   $0x0
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	6a 11                	push   $0x11
  802021:	e8 4f fe ff ff       	call   801e75 <syscall>
  802026:	83 c4 18             	add    $0x18,%esp
}
  802029:	90                   	nop
  80202a:	c9                   	leave  
  80202b:	c3                   	ret    

0080202c <sys_cputc>:

void
sys_cputc(const char c)
{
  80202c:	55                   	push   %ebp
  80202d:	89 e5                	mov    %esp,%ebp
  80202f:	83 ec 04             	sub    $0x4,%esp
  802032:	8b 45 08             	mov    0x8(%ebp),%eax
  802035:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802038:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80203c:	6a 00                	push   $0x0
  80203e:	6a 00                	push   $0x0
  802040:	6a 00                	push   $0x0
  802042:	6a 00                	push   $0x0
  802044:	50                   	push   %eax
  802045:	6a 01                	push   $0x1
  802047:	e8 29 fe ff ff       	call   801e75 <syscall>
  80204c:	83 c4 18             	add    $0x18,%esp
}
  80204f:	90                   	nop
  802050:	c9                   	leave  
  802051:	c3                   	ret    

00802052 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802052:	55                   	push   %ebp
  802053:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802055:	6a 00                	push   $0x0
  802057:	6a 00                	push   $0x0
  802059:	6a 00                	push   $0x0
  80205b:	6a 00                	push   $0x0
  80205d:	6a 00                	push   $0x0
  80205f:	6a 14                	push   $0x14
  802061:	e8 0f fe ff ff       	call   801e75 <syscall>
  802066:	83 c4 18             	add    $0x18,%esp
}
  802069:	90                   	nop
  80206a:	c9                   	leave  
  80206b:	c3                   	ret    

0080206c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80206c:	55                   	push   %ebp
  80206d:	89 e5                	mov    %esp,%ebp
  80206f:	83 ec 04             	sub    $0x4,%esp
  802072:	8b 45 10             	mov    0x10(%ebp),%eax
  802075:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802078:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80207b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80207f:	8b 45 08             	mov    0x8(%ebp),%eax
  802082:	6a 00                	push   $0x0
  802084:	51                   	push   %ecx
  802085:	52                   	push   %edx
  802086:	ff 75 0c             	pushl  0xc(%ebp)
  802089:	50                   	push   %eax
  80208a:	6a 15                	push   $0x15
  80208c:	e8 e4 fd ff ff       	call   801e75 <syscall>
  802091:	83 c4 18             	add    $0x18,%esp
}
  802094:	c9                   	leave  
  802095:	c3                   	ret    

00802096 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802096:	55                   	push   %ebp
  802097:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802099:	8b 55 10             	mov    0x10(%ebp),%edx
  80209c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80209f:	6a 00                	push   $0x0
  8020a1:	6a 00                	push   $0x0
  8020a3:	52                   	push   %edx
  8020a4:	50                   	push   %eax
  8020a5:	ff 75 08             	pushl  0x8(%ebp)
  8020a8:	6a 16                	push   $0x16
  8020aa:	e8 c6 fd ff ff       	call   801e75 <syscall>
  8020af:	83 c4 18             	add    $0x18,%esp
}
  8020b2:	c9                   	leave  
  8020b3:	c3                   	ret    

008020b4 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8020b4:	55                   	push   %ebp
  8020b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8020bd:	6a 00                	push   $0x0
  8020bf:	6a 00                	push   $0x0
  8020c1:	6a 00                	push   $0x0
  8020c3:	52                   	push   %edx
  8020c4:	50                   	push   %eax
  8020c5:	6a 17                	push   $0x17
  8020c7:	e8 a9 fd ff ff       	call   801e75 <syscall>
  8020cc:	83 c4 18             	add    $0x18,%esp
}
  8020cf:	c9                   	leave  
  8020d0:	c3                   	ret    

008020d1 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8020d1:	55                   	push   %ebp
  8020d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020da:	6a 00                	push   $0x0
  8020dc:	6a 00                	push   $0x0
  8020de:	6a 00                	push   $0x0
  8020e0:	52                   	push   %edx
  8020e1:	50                   	push   %eax
  8020e2:	6a 18                	push   $0x18
  8020e4:	e8 8c fd ff ff       	call   801e75 <syscall>
  8020e9:	83 c4 18             	add    $0x18,%esp
}
  8020ec:	c9                   	leave  
  8020ed:	c3                   	ret    

008020ee <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8020ee:	55                   	push   %ebp
  8020ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8020f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f4:	6a 00                	push   $0x0
  8020f6:	ff 75 14             	pushl  0x14(%ebp)
  8020f9:	ff 75 10             	pushl  0x10(%ebp)
  8020fc:	ff 75 0c             	pushl  0xc(%ebp)
  8020ff:	50                   	push   %eax
  802100:	6a 19                	push   $0x19
  802102:	e8 6e fd ff ff       	call   801e75 <syscall>
  802107:	83 c4 18             	add    $0x18,%esp
}
  80210a:	c9                   	leave  
  80210b:	c3                   	ret    

0080210c <sys_run_env>:

void sys_run_env(int32 envId)
{
  80210c:	55                   	push   %ebp
  80210d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80210f:	8b 45 08             	mov    0x8(%ebp),%eax
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	6a 00                	push   $0x0
  802118:	6a 00                	push   $0x0
  80211a:	50                   	push   %eax
  80211b:	6a 1a                	push   $0x1a
  80211d:	e8 53 fd ff ff       	call   801e75 <syscall>
  802122:	83 c4 18             	add    $0x18,%esp
}
  802125:	90                   	nop
  802126:	c9                   	leave  
  802127:	c3                   	ret    

00802128 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802128:	55                   	push   %ebp
  802129:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80212b:	8b 45 08             	mov    0x8(%ebp),%eax
  80212e:	6a 00                	push   $0x0
  802130:	6a 00                	push   $0x0
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	50                   	push   %eax
  802137:	6a 1b                	push   $0x1b
  802139:	e8 37 fd ff ff       	call   801e75 <syscall>
  80213e:	83 c4 18             	add    $0x18,%esp
}
  802141:	c9                   	leave  
  802142:	c3                   	ret    

00802143 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802143:	55                   	push   %ebp
  802144:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802146:	6a 00                	push   $0x0
  802148:	6a 00                	push   $0x0
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	6a 00                	push   $0x0
  802150:	6a 05                	push   $0x5
  802152:	e8 1e fd ff ff       	call   801e75 <syscall>
  802157:	83 c4 18             	add    $0x18,%esp
}
  80215a:	c9                   	leave  
  80215b:	c3                   	ret    

0080215c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80215c:	55                   	push   %ebp
  80215d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80215f:	6a 00                	push   $0x0
  802161:	6a 00                	push   $0x0
  802163:	6a 00                	push   $0x0
  802165:	6a 00                	push   $0x0
  802167:	6a 00                	push   $0x0
  802169:	6a 06                	push   $0x6
  80216b:	e8 05 fd ff ff       	call   801e75 <syscall>
  802170:	83 c4 18             	add    $0x18,%esp
}
  802173:	c9                   	leave  
  802174:	c3                   	ret    

00802175 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802175:	55                   	push   %ebp
  802176:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802178:	6a 00                	push   $0x0
  80217a:	6a 00                	push   $0x0
  80217c:	6a 00                	push   $0x0
  80217e:	6a 00                	push   $0x0
  802180:	6a 00                	push   $0x0
  802182:	6a 07                	push   $0x7
  802184:	e8 ec fc ff ff       	call   801e75 <syscall>
  802189:	83 c4 18             	add    $0x18,%esp
}
  80218c:	c9                   	leave  
  80218d:	c3                   	ret    

0080218e <sys_exit_env>:


void sys_exit_env(void)
{
  80218e:	55                   	push   %ebp
  80218f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802191:	6a 00                	push   $0x0
  802193:	6a 00                	push   $0x0
  802195:	6a 00                	push   $0x0
  802197:	6a 00                	push   $0x0
  802199:	6a 00                	push   $0x0
  80219b:	6a 1c                	push   $0x1c
  80219d:	e8 d3 fc ff ff       	call   801e75 <syscall>
  8021a2:	83 c4 18             	add    $0x18,%esp
}
  8021a5:	90                   	nop
  8021a6:	c9                   	leave  
  8021a7:	c3                   	ret    

008021a8 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8021a8:	55                   	push   %ebp
  8021a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 00                	push   $0x0
  8021af:	ff 75 10             	pushl  0x10(%ebp)
  8021b2:	ff 75 0c             	pushl  0xc(%ebp)
  8021b5:	ff 75 08             	pushl  0x8(%ebp)
  8021b8:	6a 13                	push   $0x13
  8021ba:	e8 b6 fc ff ff       	call   801e75 <syscall>
  8021bf:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c2:	90                   	nop
}
  8021c3:	c9                   	leave  
  8021c4:	c3                   	ret    

008021c5 <sys_rcr2>:
uint32 sys_rcr2()
{
  8021c5:	55                   	push   %ebp
  8021c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	6a 00                	push   $0x0
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 1e                	push   $0x1e
  8021d4:	e8 9c fc ff ff       	call   801e75 <syscall>
  8021d9:	83 c4 18             	add    $0x18,%esp
}
  8021dc:	c9                   	leave  
  8021dd:	c3                   	ret    

008021de <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8021de:	55                   	push   %ebp
  8021df:	89 e5                	mov    %esp,%ebp
  8021e1:	83 ec 04             	sub    $0x4,%esp
  8021e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8021ea:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 00                	push   $0x0
  8021f2:	6a 00                	push   $0x0
  8021f4:	6a 00                	push   $0x0
  8021f6:	50                   	push   %eax
  8021f7:	6a 1f                	push   $0x1f
  8021f9:	e8 77 fc ff ff       	call   801e75 <syscall>
  8021fe:	83 c4 18             	add    $0x18,%esp
	return ;
  802201:	90                   	nop
}
  802202:	c9                   	leave  
  802203:	c3                   	ret    

00802204 <rsttst>:
void rsttst()
{
  802204:	55                   	push   %ebp
  802205:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802207:	6a 00                	push   $0x0
  802209:	6a 00                	push   $0x0
  80220b:	6a 00                	push   $0x0
  80220d:	6a 00                	push   $0x0
  80220f:	6a 00                	push   $0x0
  802211:	6a 21                	push   $0x21
  802213:	e8 5d fc ff ff       	call   801e75 <syscall>
  802218:	83 c4 18             	add    $0x18,%esp
	return ;
  80221b:	90                   	nop
}
  80221c:	c9                   	leave  
  80221d:	c3                   	ret    

0080221e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80221e:	55                   	push   %ebp
  80221f:	89 e5                	mov    %esp,%ebp
  802221:	83 ec 04             	sub    $0x4,%esp
  802224:	8b 45 14             	mov    0x14(%ebp),%eax
  802227:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80222a:	8b 55 18             	mov    0x18(%ebp),%edx
  80222d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802231:	52                   	push   %edx
  802232:	50                   	push   %eax
  802233:	ff 75 10             	pushl  0x10(%ebp)
  802236:	ff 75 0c             	pushl  0xc(%ebp)
  802239:	ff 75 08             	pushl  0x8(%ebp)
  80223c:	6a 20                	push   $0x20
  80223e:	e8 32 fc ff ff       	call   801e75 <syscall>
  802243:	83 c4 18             	add    $0x18,%esp
	return ;
  802246:	90                   	nop
}
  802247:	c9                   	leave  
  802248:	c3                   	ret    

00802249 <chktst>:
void chktst(uint32 n)
{
  802249:	55                   	push   %ebp
  80224a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80224c:	6a 00                	push   $0x0
  80224e:	6a 00                	push   $0x0
  802250:	6a 00                	push   $0x0
  802252:	6a 00                	push   $0x0
  802254:	ff 75 08             	pushl  0x8(%ebp)
  802257:	6a 22                	push   $0x22
  802259:	e8 17 fc ff ff       	call   801e75 <syscall>
  80225e:	83 c4 18             	add    $0x18,%esp
	return ;
  802261:	90                   	nop
}
  802262:	c9                   	leave  
  802263:	c3                   	ret    

00802264 <inctst>:

void inctst()
{
  802264:	55                   	push   %ebp
  802265:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802267:	6a 00                	push   $0x0
  802269:	6a 00                	push   $0x0
  80226b:	6a 00                	push   $0x0
  80226d:	6a 00                	push   $0x0
  80226f:	6a 00                	push   $0x0
  802271:	6a 23                	push   $0x23
  802273:	e8 fd fb ff ff       	call   801e75 <syscall>
  802278:	83 c4 18             	add    $0x18,%esp
	return ;
  80227b:	90                   	nop
}
  80227c:	c9                   	leave  
  80227d:	c3                   	ret    

0080227e <gettst>:
uint32 gettst()
{
  80227e:	55                   	push   %ebp
  80227f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802281:	6a 00                	push   $0x0
  802283:	6a 00                	push   $0x0
  802285:	6a 00                	push   $0x0
  802287:	6a 00                	push   $0x0
  802289:	6a 00                	push   $0x0
  80228b:	6a 24                	push   $0x24
  80228d:	e8 e3 fb ff ff       	call   801e75 <syscall>
  802292:	83 c4 18             	add    $0x18,%esp
}
  802295:	c9                   	leave  
  802296:	c3                   	ret    

00802297 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802297:	55                   	push   %ebp
  802298:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80229a:	6a 00                	push   $0x0
  80229c:	6a 00                	push   $0x0
  80229e:	6a 00                	push   $0x0
  8022a0:	6a 00                	push   $0x0
  8022a2:	6a 00                	push   $0x0
  8022a4:	6a 25                	push   $0x25
  8022a6:	e8 ca fb ff ff       	call   801e75 <syscall>
  8022ab:	83 c4 18             	add    $0x18,%esp
  8022ae:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8022b3:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8022b8:	c9                   	leave  
  8022b9:	c3                   	ret    

008022ba <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8022ba:	55                   	push   %ebp
  8022bb:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8022bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c0:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8022c5:	6a 00                	push   $0x0
  8022c7:	6a 00                	push   $0x0
  8022c9:	6a 00                	push   $0x0
  8022cb:	6a 00                	push   $0x0
  8022cd:	ff 75 08             	pushl  0x8(%ebp)
  8022d0:	6a 26                	push   $0x26
  8022d2:	e8 9e fb ff ff       	call   801e75 <syscall>
  8022d7:	83 c4 18             	add    $0x18,%esp
	return ;
  8022da:	90                   	nop
}
  8022db:	c9                   	leave  
  8022dc:	c3                   	ret    

008022dd <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8022dd:	55                   	push   %ebp
  8022de:	89 e5                	mov    %esp,%ebp
  8022e0:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8022e1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022e4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ed:	6a 00                	push   $0x0
  8022ef:	53                   	push   %ebx
  8022f0:	51                   	push   %ecx
  8022f1:	52                   	push   %edx
  8022f2:	50                   	push   %eax
  8022f3:	6a 27                	push   $0x27
  8022f5:	e8 7b fb ff ff       	call   801e75 <syscall>
  8022fa:	83 c4 18             	add    $0x18,%esp
}
  8022fd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802300:	c9                   	leave  
  802301:	c3                   	ret    

00802302 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802302:	55                   	push   %ebp
  802303:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802305:	8b 55 0c             	mov    0xc(%ebp),%edx
  802308:	8b 45 08             	mov    0x8(%ebp),%eax
  80230b:	6a 00                	push   $0x0
  80230d:	6a 00                	push   $0x0
  80230f:	6a 00                	push   $0x0
  802311:	52                   	push   %edx
  802312:	50                   	push   %eax
  802313:	6a 28                	push   $0x28
  802315:	e8 5b fb ff ff       	call   801e75 <syscall>
  80231a:	83 c4 18             	add    $0x18,%esp
}
  80231d:	c9                   	leave  
  80231e:	c3                   	ret    

0080231f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80231f:	55                   	push   %ebp
  802320:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802322:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802325:	8b 55 0c             	mov    0xc(%ebp),%edx
  802328:	8b 45 08             	mov    0x8(%ebp),%eax
  80232b:	6a 00                	push   $0x0
  80232d:	51                   	push   %ecx
  80232e:	ff 75 10             	pushl  0x10(%ebp)
  802331:	52                   	push   %edx
  802332:	50                   	push   %eax
  802333:	6a 29                	push   $0x29
  802335:	e8 3b fb ff ff       	call   801e75 <syscall>
  80233a:	83 c4 18             	add    $0x18,%esp
}
  80233d:	c9                   	leave  
  80233e:	c3                   	ret    

0080233f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80233f:	55                   	push   %ebp
  802340:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802342:	6a 00                	push   $0x0
  802344:	6a 00                	push   $0x0
  802346:	ff 75 10             	pushl  0x10(%ebp)
  802349:	ff 75 0c             	pushl  0xc(%ebp)
  80234c:	ff 75 08             	pushl  0x8(%ebp)
  80234f:	6a 12                	push   $0x12
  802351:	e8 1f fb ff ff       	call   801e75 <syscall>
  802356:	83 c4 18             	add    $0x18,%esp
	return ;
  802359:	90                   	nop
}
  80235a:	c9                   	leave  
  80235b:	c3                   	ret    

0080235c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80235c:	55                   	push   %ebp
  80235d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80235f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802362:	8b 45 08             	mov    0x8(%ebp),%eax
  802365:	6a 00                	push   $0x0
  802367:	6a 00                	push   $0x0
  802369:	6a 00                	push   $0x0
  80236b:	52                   	push   %edx
  80236c:	50                   	push   %eax
  80236d:	6a 2a                	push   $0x2a
  80236f:	e8 01 fb ff ff       	call   801e75 <syscall>
  802374:	83 c4 18             	add    $0x18,%esp
	return;
  802377:	90                   	nop
}
  802378:	c9                   	leave  
  802379:	c3                   	ret    

0080237a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80237a:	55                   	push   %ebp
  80237b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80237d:	6a 00                	push   $0x0
  80237f:	6a 00                	push   $0x0
  802381:	6a 00                	push   $0x0
  802383:	6a 00                	push   $0x0
  802385:	6a 00                	push   $0x0
  802387:	6a 2b                	push   $0x2b
  802389:	e8 e7 fa ff ff       	call   801e75 <syscall>
  80238e:	83 c4 18             	add    $0x18,%esp
}
  802391:	c9                   	leave  
  802392:	c3                   	ret    

00802393 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802393:	55                   	push   %ebp
  802394:	89 e5                	mov    %esp,%ebp
  802396:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802399:	83 ec 04             	sub    $0x4,%esp
  80239c:	68 ac 37 80 00       	push   $0x8037ac
  8023a1:	68 0a 01 00 00       	push   $0x10a
  8023a6:	68 bc 37 80 00       	push   $0x8037bc
  8023ab:	e8 89 e1 ff ff       	call   800539 <_panic>

008023b0 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8023b0:	55                   	push   %ebp
  8023b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8023b3:	6a 00                	push   $0x0
  8023b5:	6a 00                	push   $0x0
  8023b7:	6a 00                	push   $0x0
  8023b9:	ff 75 0c             	pushl  0xc(%ebp)
  8023bc:	ff 75 08             	pushl  0x8(%ebp)
  8023bf:	6a 33                	push   $0x33
  8023c1:	e8 af fa ff ff       	call   801e75 <syscall>
  8023c6:	83 c4 18             	add    $0x18,%esp
	return;
  8023c9:	90                   	nop
}
  8023ca:	c9                   	leave  
  8023cb:	c3                   	ret    

008023cc <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8023cc:	55                   	push   %ebp
  8023cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8023cf:	6a 00                	push   $0x0
  8023d1:	6a 00                	push   $0x0
  8023d3:	6a 00                	push   $0x0
  8023d5:	ff 75 0c             	pushl  0xc(%ebp)
  8023d8:	ff 75 08             	pushl  0x8(%ebp)
  8023db:	6a 34                	push   $0x34
  8023dd:	e8 93 fa ff ff       	call   801e75 <syscall>
  8023e2:	83 c4 18             	add    $0x18,%esp
	return ;
  8023e5:	90                   	nop
}
  8023e6:	c9                   	leave  
  8023e7:	c3                   	ret    

008023e8 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8023e8:	55                   	push   %ebp
  8023e9:	89 e5                	mov    %esp,%ebp
  8023eb:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023ee:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8023f5:	eb 36                	jmp    80242d <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8023f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023fa:	c1 e0 04             	shl    $0x4,%eax
  8023fd:	05 60 40 80 00       	add    $0x804060,%eax
  802402:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802408:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80240b:	c1 e0 04             	shl    $0x4,%eax
  80240e:	05 64 40 80 00       	add    $0x804064,%eax
  802413:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802419:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80241c:	c1 e0 04             	shl    $0x4,%eax
  80241f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802424:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80242a:	ff 45 fc             	incl   -0x4(%ebp)
  80242d:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802431:	7e c4                	jle    8023f7 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802433:	90                   	nop
  802434:	c9                   	leave  
  802435:	c3                   	ret    

00802436 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802436:	55                   	push   %ebp
  802437:	89 e5                	mov    %esp,%ebp
  802439:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80243c:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802443:	eb 24                	jmp    802469 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802445:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802448:	c1 e0 04             	shl    $0x4,%eax
  80244b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802450:	8b 00                	mov    (%eax),%eax
  802452:	83 ec 04             	sub    $0x4,%esp
  802455:	50                   	push   %eax
  802456:	ff 75 f4             	pushl  -0xc(%ebp)
  802459:	68 cc 37 80 00       	push   $0x8037cc
  80245e:	e8 a4 e3 ff ff       	call   800807 <cprintf>
  802463:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802466:	ff 45 f4             	incl   -0xc(%ebp)
  802469:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80246d:	7e d6                	jle    802445 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80246f:	90                   	nop
  802470:	c9                   	leave  
  802471:	c3                   	ret    

00802472 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802472:	55                   	push   %ebp
  802473:	89 e5                	mov    %esp,%ebp
  802475:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802478:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80247c:	75 07                	jne    802485 <get_block_size+0x13>
			return 0;
  80247e:	b8 00 00 00 00       	mov    $0x0,%eax
  802483:	eb 1c                	jmp    8024a1 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802485:	8b 45 08             	mov    0x8(%ebp),%eax
  802488:	83 e8 0a             	sub    $0xa,%eax
  80248b:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80248e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802491:	8a 00                	mov    (%eax),%al
  802493:	0f b6 c0             	movzbl %al,%eax
  802496:	ba 01 00 00 00       	mov    $0x1,%edx
  80249b:	88 c1                	mov    %al,%cl
  80249d:	d3 e2                	shl    %cl,%edx
  80249f:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  8024a1:	c9                   	leave  
  8024a2:	c3                   	ret    

008024a3 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8024a3:	55                   	push   %ebp
  8024a4:	89 e5                	mov    %esp,%ebp
  8024a6:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8024a9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8024ad:	75 0a                	jne    8024b9 <alloc_block+0x16>
			return NULL;
  8024af:	b8 00 00 00 00       	mov    $0x0,%eax
  8024b4:	e9 b7 02 00 00       	jmp    802770 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8024b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8024bc:	83 c0 0a             	add    $0xa,%eax
  8024bf:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8024c2:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8024c9:	eb 03                	jmp    8024ce <alloc_block+0x2b>
		{
			target_level++;
  8024cb:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8024ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024d1:	ba 01 00 00 00       	mov    $0x1,%edx
  8024d6:	88 c1                	mov    %al,%cl
  8024d8:	d3 e2                	shl    %cl,%edx
  8024da:	89 d0                	mov    %edx,%eax
  8024dc:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8024df:	72 ea                	jb     8024cb <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8024e1:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8024e5:	7e 0a                	jle    8024f1 <alloc_block+0x4e>
			return NULL;
  8024e7:	b8 00 00 00 00       	mov    $0x0,%eax
  8024ec:	e9 7f 02 00 00       	jmp    802770 <alloc_block+0x2cd>

		int current_level = target_level;
  8024f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024f4:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8024f7:	eb 03                	jmp    8024fc <alloc_block+0x59>
		{
			current_level++;
  8024f9:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8024fc:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802500:	7f 11                	jg     802513 <alloc_block+0x70>
  802502:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802505:	c1 e0 04             	shl    $0x4,%eax
  802508:	05 60 40 80 00       	add    $0x804060,%eax
  80250d:	8b 00                	mov    (%eax),%eax
  80250f:	85 c0                	test   %eax,%eax
  802511:	74 e6                	je     8024f9 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802513:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802517:	0f 8e 94 00 00 00    	jle    8025b1 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  80251d:	e8 09 f2 ff ff       	call   80172b <create_buddy_space>
  802522:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802525:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802529:	75 0a                	jne    802535 <alloc_block+0x92>
				return NULL;
  80252b:	b8 00 00 00 00       	mov    $0x0,%eax
  802530:	e9 3b 02 00 00       	jmp    802770 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802535:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802538:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  80253b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80253e:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802541:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802544:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802548:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80254c:	75 14                	jne    802562 <alloc_block+0xbf>
  80254e:	83 ec 04             	sub    $0x4,%esp
  802551:	68 dc 37 80 00       	push   $0x8037dc
  802556:	6a 5b                	push   $0x5b
  802558:	68 ff 37 80 00       	push   $0x8037ff
  80255d:	e8 d7 df ff ff       	call   800539 <_panic>
  802562:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802568:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80256b:	89 50 02             	mov    %edx,0x2(%eax)
  80256e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802571:	8b 40 02             	mov    0x2(%eax),%eax
  802574:	85 c0                	test   %eax,%eax
  802576:	74 0d                	je     802585 <alloc_block+0xe2>
  802578:	a1 10 41 80 00       	mov    0x804110,%eax
  80257d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802580:	89 50 06             	mov    %edx,0x6(%eax)
  802583:	eb 08                	jmp    80258d <alloc_block+0xea>
  802585:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802588:	a3 14 41 80 00       	mov    %eax,0x804114
  80258d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802590:	a3 10 41 80 00       	mov    %eax,0x804110
  802595:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802598:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80259f:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025a4:	40                   	inc    %eax
  8025a5:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8025aa:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8025b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025b4:	c1 e0 04             	shl    $0x4,%eax
  8025b7:	05 60 40 80 00       	add    $0x804060,%eax
  8025bc:	8b 00                	mov    (%eax),%eax
  8025be:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8025c1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8025c5:	75 14                	jne    8025db <alloc_block+0x138>
  8025c7:	83 ec 04             	sub    $0x4,%esp
  8025ca:	68 17 38 80 00       	push   $0x803817
  8025cf:	6a 60                	push   $0x60
  8025d1:	68 ff 37 80 00       	push   $0x8037ff
  8025d6:	e8 5e df ff ff       	call   800539 <_panic>
  8025db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025de:	8b 40 02             	mov    0x2(%eax),%eax
  8025e1:	85 c0                	test   %eax,%eax
  8025e3:	74 11                	je     8025f6 <alloc_block+0x153>
  8025e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025e8:	8b 40 02             	mov    0x2(%eax),%eax
  8025eb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8025ee:	8b 52 06             	mov    0x6(%edx),%edx
  8025f1:	89 50 06             	mov    %edx,0x6(%eax)
  8025f4:	eb 14                	jmp    80260a <alloc_block+0x167>
  8025f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025f9:	8b 40 06             	mov    0x6(%eax),%eax
  8025fc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8025ff:	c1 e2 04             	shl    $0x4,%edx
  802602:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802608:	89 02                	mov    %eax,(%edx)
  80260a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80260d:	8b 40 06             	mov    0x6(%eax),%eax
  802610:	85 c0                	test   %eax,%eax
  802612:	74 11                	je     802625 <alloc_block+0x182>
  802614:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802617:	8b 40 06             	mov    0x6(%eax),%eax
  80261a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80261d:	8b 52 02             	mov    0x2(%edx),%edx
  802620:	89 50 02             	mov    %edx,0x2(%eax)
  802623:	eb 14                	jmp    802639 <alloc_block+0x196>
  802625:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802628:	8b 40 02             	mov    0x2(%eax),%eax
  80262b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80262e:	c1 e2 04             	shl    $0x4,%edx
  802631:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802637:	89 02                	mov    %eax,(%edx)
  802639:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80263c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802643:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802646:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80264d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802650:	c1 e0 04             	shl    $0x4,%eax
  802653:	05 6c 40 80 00       	add    $0x80406c,%eax
  802658:	8b 00                	mov    (%eax),%eax
  80265a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80265d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802660:	c1 e0 04             	shl    $0x4,%eax
  802663:	05 6c 40 80 00       	add    $0x80406c,%eax
  802668:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  80266a:	e9 de 00 00 00       	jmp    80274d <alloc_block+0x2aa>
		{
			current_level--;
  80266f:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802672:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802675:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802678:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80267b:	ba 01 00 00 00       	mov    $0x1,%edx
  802680:	88 c1                	mov    %al,%cl
  802682:	d3 e2                	shl    %cl,%edx
  802684:	89 d0                	mov    %edx,%eax
  802686:	89 c2                	mov    %eax,%edx
  802688:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80268b:	01 d0                	add    %edx,%eax
  80268d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802690:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802693:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802696:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802699:	88 c2                	mov    %al,%dl
  80269b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80269e:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  8026a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026a3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  8026a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026aa:	88 c2                	mov    %al,%dl
  8026ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026af:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8026b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026b4:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8026b8:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8026bc:	75 14                	jne    8026d2 <alloc_block+0x22f>
  8026be:	83 ec 04             	sub    $0x4,%esp
  8026c1:	68 dc 37 80 00       	push   $0x8037dc
  8026c6:	6a 70                	push   $0x70
  8026c8:	68 ff 37 80 00       	push   $0x8037ff
  8026cd:	e8 67 de ff ff       	call   800539 <_panic>
  8026d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026d5:	c1 e0 04             	shl    $0x4,%eax
  8026d8:	05 60 40 80 00       	add    $0x804060,%eax
  8026dd:	8b 10                	mov    (%eax),%edx
  8026df:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026e2:	89 50 02             	mov    %edx,0x2(%eax)
  8026e5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026e8:	8b 40 02             	mov    0x2(%eax),%eax
  8026eb:	85 c0                	test   %eax,%eax
  8026ed:	74 15                	je     802704 <alloc_block+0x261>
  8026ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026f2:	c1 e0 04             	shl    $0x4,%eax
  8026f5:	05 60 40 80 00       	add    $0x804060,%eax
  8026fa:	8b 00                	mov    (%eax),%eax
  8026fc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026ff:	89 50 06             	mov    %edx,0x6(%eax)
  802702:	eb 11                	jmp    802715 <alloc_block+0x272>
  802704:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802707:	c1 e0 04             	shl    $0x4,%eax
  80270a:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802710:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802713:	89 02                	mov    %eax,(%edx)
  802715:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802718:	c1 e0 04             	shl    $0x4,%eax
  80271b:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802721:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802724:	89 02                	mov    %eax,(%edx)
  802726:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802729:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802730:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802733:	c1 e0 04             	shl    $0x4,%eax
  802736:	05 6c 40 80 00       	add    $0x80406c,%eax
  80273b:	8b 00                	mov    (%eax),%eax
  80273d:	8d 50 01             	lea    0x1(%eax),%edx
  802740:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802743:	c1 e0 04             	shl    $0x4,%eax
  802746:	05 6c 40 80 00       	add    $0x80406c,%eax
  80274b:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  80274d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802750:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802753:	0f 8f 16 ff ff ff    	jg     80266f <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802759:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80275c:	88 c2                	mov    %al,%dl
  80275e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802761:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802763:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802766:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  80276a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80276d:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802770:	c9                   	leave  
  802771:	c3                   	ret    

00802772 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802772:	55                   	push   %ebp
  802773:	89 e5                	mov    %esp,%ebp
  802775:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802778:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80277c:	0f 84 6e 03 00 00    	je     802af0 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802782:	8b 45 08             	mov    0x8(%ebp),%eax
  802785:	83 e8 0a             	sub    $0xa,%eax
  802788:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  80278b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80278e:	8a 40 01             	mov    0x1(%eax),%al
  802791:	84 c0                	test   %al,%al
  802793:	0f 85 5a 03 00 00    	jne    802af3 <free_block+0x381>
			return;

		int current_level = block->level;
  802799:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80279c:	8a 00                	mov    (%eax),%al
  80279e:	0f b6 c0             	movzbl %al,%eax
  8027a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  8027a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a7:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8027ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8027b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027b4:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8027b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027ba:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8027bf:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8027c2:	e9 34 01 00 00       	jmp    8028fb <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8027c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027ca:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8027cd:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8027d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027d3:	ba 01 00 00 00       	mov    $0x1,%edx
  8027d8:	88 c1                	mov    %al,%cl
  8027da:	d3 e2                	shl    %cl,%edx
  8027dc:	89 d0                	mov    %edx,%eax
  8027de:	33 45 e0             	xor    -0x20(%ebp),%eax
  8027e1:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8027e4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8027e7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027ea:	01 d0                	add    %edx,%eax
  8027ec:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8027ef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027f2:	05 00 10 00 00       	add    $0x1000,%eax
  8027f7:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8027fa:	0f 86 07 01 00 00    	jbe    802907 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802800:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802803:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802806:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802809:	8a 40 01             	mov    0x1(%eax),%al
  80280c:	84 c0                	test   %al,%al
  80280e:	0f 84 f4 00 00 00    	je     802908 <free_block+0x196>
  802814:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802817:	8a 00                	mov    (%eax),%al
  802819:	0f b6 c0             	movzbl %al,%eax
  80281c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80281f:	0f 85 e3 00 00 00    	jne    802908 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802825:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802829:	75 17                	jne    802842 <free_block+0xd0>
  80282b:	83 ec 04             	sub    $0x4,%esp
  80282e:	68 17 38 80 00       	push   $0x803817
  802833:	68 9f 00 00 00       	push   $0x9f
  802838:	68 ff 37 80 00       	push   $0x8037ff
  80283d:	e8 f7 dc ff ff       	call   800539 <_panic>
  802842:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802845:	8b 40 02             	mov    0x2(%eax),%eax
  802848:	85 c0                	test   %eax,%eax
  80284a:	74 11                	je     80285d <free_block+0xeb>
  80284c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80284f:	8b 40 02             	mov    0x2(%eax),%eax
  802852:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802855:	8b 52 06             	mov    0x6(%edx),%edx
  802858:	89 50 06             	mov    %edx,0x6(%eax)
  80285b:	eb 14                	jmp    802871 <free_block+0xff>
  80285d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802860:	8b 40 06             	mov    0x6(%eax),%eax
  802863:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802866:	c1 e2 04             	shl    $0x4,%edx
  802869:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80286f:	89 02                	mov    %eax,(%edx)
  802871:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802874:	8b 40 06             	mov    0x6(%eax),%eax
  802877:	85 c0                	test   %eax,%eax
  802879:	74 11                	je     80288c <free_block+0x11a>
  80287b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80287e:	8b 40 06             	mov    0x6(%eax),%eax
  802881:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802884:	8b 52 02             	mov    0x2(%edx),%edx
  802887:	89 50 02             	mov    %edx,0x2(%eax)
  80288a:	eb 14                	jmp    8028a0 <free_block+0x12e>
  80288c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80288f:	8b 40 02             	mov    0x2(%eax),%eax
  802892:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802895:	c1 e2 04             	shl    $0x4,%edx
  802898:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80289e:	89 02                	mov    %eax,(%edx)
  8028a0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028a3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028aa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028ad:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b7:	c1 e0 04             	shl    $0x4,%eax
  8028ba:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028bf:	8b 00                	mov    (%eax),%eax
  8028c1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c7:	c1 e0 04             	shl    $0x4,%eax
  8028ca:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028cf:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8028d1:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8028d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d7:	39 c2                	cmp    %eax,%edx
  8028d9:	73 06                	jae    8028e1 <free_block+0x16f>
				{
					block = buddy;
  8028db:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028de:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8028e1:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8028e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028e7:	88 c2                	mov    %al,%dl
  8028e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ec:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8028ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8028f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8028fb:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8028ff:	0f 8e c2 fe ff ff    	jle    8027c7 <free_block+0x55>
  802905:	eb 01                	jmp    802908 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802907:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802908:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80290c:	0f 85 44 01 00 00    	jne    802a56 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802912:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802915:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802918:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80291b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80291e:	80 f4 08             	xor    $0x8,%ah
  802921:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802924:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802927:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80292a:	01 d0                	add    %edx,%eax
  80292c:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80292f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802932:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802935:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802938:	8a 40 01             	mov    0x1(%eax),%al
  80293b:	84 c0                	test   %al,%al
  80293d:	0f 84 a9 00 00 00    	je     8029ec <free_block+0x27a>
  802943:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802946:	8a 00                	mov    (%eax),%al
  802948:	3c 0b                	cmp    $0xb,%al
  80294a:	0f 85 9c 00 00 00    	jne    8029ec <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802950:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802954:	75 17                	jne    80296d <free_block+0x1fb>
  802956:	83 ec 04             	sub    $0x4,%esp
  802959:	68 17 38 80 00       	push   $0x803817
  80295e:	68 bb 00 00 00       	push   $0xbb
  802963:	68 ff 37 80 00       	push   $0x8037ff
  802968:	e8 cc db ff ff       	call   800539 <_panic>
  80296d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802970:	8b 40 02             	mov    0x2(%eax),%eax
  802973:	85 c0                	test   %eax,%eax
  802975:	74 11                	je     802988 <free_block+0x216>
  802977:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80297a:	8b 40 02             	mov    0x2(%eax),%eax
  80297d:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802980:	8b 52 06             	mov    0x6(%edx),%edx
  802983:	89 50 06             	mov    %edx,0x6(%eax)
  802986:	eb 0b                	jmp    802993 <free_block+0x221>
  802988:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80298b:	8b 40 06             	mov    0x6(%eax),%eax
  80298e:	a3 14 41 80 00       	mov    %eax,0x804114
  802993:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802996:	8b 40 06             	mov    0x6(%eax),%eax
  802999:	85 c0                	test   %eax,%eax
  80299b:	74 11                	je     8029ae <free_block+0x23c>
  80299d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8029a0:	8b 40 06             	mov    0x6(%eax),%eax
  8029a3:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8029a6:	8b 52 02             	mov    0x2(%edx),%edx
  8029a9:	89 50 02             	mov    %edx,0x2(%eax)
  8029ac:	eb 0b                	jmp    8029b9 <free_block+0x247>
  8029ae:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8029b1:	8b 40 02             	mov    0x2(%eax),%eax
  8029b4:	a3 10 41 80 00       	mov    %eax,0x804110
  8029b9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8029bc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029c3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8029c6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029cd:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8029d2:	48                   	dec    %eax
  8029d3:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8029d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029db:	83 ec 0c             	sub    $0xc,%esp
  8029de:	50                   	push   %eax
  8029df:	e8 11 ee ff ff       	call   8017f5 <delete_buddy_space>
  8029e4:	83 c4 10             	add    $0x10,%esp
  8029e7:	e9 08 01 00 00       	jmp    802af4 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8029ec:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8029f0:	75 17                	jne    802a09 <free_block+0x297>
  8029f2:	83 ec 04             	sub    $0x4,%esp
  8029f5:	68 38 38 80 00       	push   $0x803838
  8029fa:	68 c0 00 00 00       	push   $0xc0
  8029ff:	68 ff 37 80 00       	push   $0x8037ff
  802a04:	e8 30 db ff ff       	call   800539 <_panic>
  802a09:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802a0f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a12:	89 50 06             	mov    %edx,0x6(%eax)
  802a15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a18:	8b 40 06             	mov    0x6(%eax),%eax
  802a1b:	85 c0                	test   %eax,%eax
  802a1d:	74 0d                	je     802a2c <free_block+0x2ba>
  802a1f:	a1 14 41 80 00       	mov    0x804114,%eax
  802a24:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a27:	89 50 02             	mov    %edx,0x2(%eax)
  802a2a:	eb 08                	jmp    802a34 <free_block+0x2c2>
  802a2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a2f:	a3 10 41 80 00       	mov    %eax,0x804110
  802a34:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a37:	a3 14 41 80 00       	mov    %eax,0x804114
  802a3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a3f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a46:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802a4b:	40                   	inc    %eax
  802a4c:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802a51:	e9 9e 00 00 00       	jmp    802af4 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802a56:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802a5a:	75 17                	jne    802a73 <free_block+0x301>
  802a5c:	83 ec 04             	sub    $0x4,%esp
  802a5f:	68 38 38 80 00       	push   $0x803838
  802a64:	68 c5 00 00 00       	push   $0xc5
  802a69:	68 ff 37 80 00       	push   $0x8037ff
  802a6e:	e8 c6 da ff ff       	call   800539 <_panic>
  802a73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a76:	c1 e0 04             	shl    $0x4,%eax
  802a79:	05 64 40 80 00       	add    $0x804064,%eax
  802a7e:	8b 10                	mov    (%eax),%edx
  802a80:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a83:	89 50 06             	mov    %edx,0x6(%eax)
  802a86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a89:	8b 40 06             	mov    0x6(%eax),%eax
  802a8c:	85 c0                	test   %eax,%eax
  802a8e:	74 15                	je     802aa5 <free_block+0x333>
  802a90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a93:	c1 e0 04             	shl    $0x4,%eax
  802a96:	05 64 40 80 00       	add    $0x804064,%eax
  802a9b:	8b 00                	mov    (%eax),%eax
  802a9d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802aa0:	89 50 02             	mov    %edx,0x2(%eax)
  802aa3:	eb 11                	jmp    802ab6 <free_block+0x344>
  802aa5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa8:	c1 e0 04             	shl    $0x4,%eax
  802aab:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802ab1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ab4:	89 02                	mov    %eax,(%edx)
  802ab6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab9:	c1 e0 04             	shl    $0x4,%eax
  802abc:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ac2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ac5:	89 02                	mov    %eax,(%edx)
  802ac7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aca:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ad1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad4:	c1 e0 04             	shl    $0x4,%eax
  802ad7:	05 6c 40 80 00       	add    $0x80406c,%eax
  802adc:	8b 00                	mov    (%eax),%eax
  802ade:	8d 50 01             	lea    0x1(%eax),%edx
  802ae1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae4:	c1 e0 04             	shl    $0x4,%eax
  802ae7:	05 6c 40 80 00       	add    $0x80406c,%eax
  802aec:	89 10                	mov    %edx,(%eax)
  802aee:	eb 04                	jmp    802af4 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802af0:	90                   	nop
  802af1:	eb 01                	jmp    802af4 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802af3:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802af4:	c9                   	leave  
  802af5:	c3                   	ret    

00802af6 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802af6:	55                   	push   %ebp
  802af7:	89 e5                	mov    %esp,%ebp
  802af9:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802afc:	83 ec 04             	sub    $0x4,%esp
  802aff:	68 5c 38 80 00       	push   $0x80385c
  802b04:	68 d6 00 00 00       	push   $0xd6
  802b09:	68 ff 37 80 00       	push   $0x8037ff
  802b0e:	e8 26 da ff ff       	call   800539 <_panic>

00802b13 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802b13:	55                   	push   %ebp
  802b14:	89 e5                	mov    %esp,%ebp
  802b16:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802b19:	83 ec 04             	sub    $0x4,%esp
  802b1c:	68 80 38 80 00       	push   $0x803880
  802b21:	6a 07                	push   $0x7
  802b23:	68 af 38 80 00       	push   $0x8038af
  802b28:	e8 0c da ff ff       	call   800539 <_panic>

00802b2d <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802b2d:	55                   	push   %ebp
  802b2e:	89 e5                	mov    %esp,%ebp
  802b30:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802b33:	83 ec 04             	sub    $0x4,%esp
  802b36:	68 c0 38 80 00       	push   $0x8038c0
  802b3b:	6a 0b                	push   $0xb
  802b3d:	68 af 38 80 00       	push   $0x8038af
  802b42:	e8 f2 d9 ff ff       	call   800539 <_panic>

00802b47 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802b47:	55                   	push   %ebp
  802b48:	89 e5                	mov    %esp,%ebp
  802b4a:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802b4d:	83 ec 04             	sub    $0x4,%esp
  802b50:	68 ec 38 80 00       	push   $0x8038ec
  802b55:	6a 10                	push   $0x10
  802b57:	68 af 38 80 00       	push   $0x8038af
  802b5c:	e8 d8 d9 ff ff       	call   800539 <_panic>

00802b61 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802b61:	55                   	push   %ebp
  802b62:	89 e5                	mov    %esp,%ebp
  802b64:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802b67:	83 ec 04             	sub    $0x4,%esp
  802b6a:	68 1c 39 80 00       	push   $0x80391c
  802b6f:	6a 15                	push   $0x15
  802b71:	68 af 38 80 00       	push   $0x8038af
  802b76:	e8 be d9 ff ff       	call   800539 <_panic>

00802b7b <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802b7b:	55                   	push   %ebp
  802b7c:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802b7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b81:	8b 40 10             	mov    0x10(%eax),%eax
}
  802b84:	5d                   	pop    %ebp
  802b85:	c3                   	ret    
  802b86:	66 90                	xchg   %ax,%ax

00802b88 <__udivdi3>:
  802b88:	55                   	push   %ebp
  802b89:	57                   	push   %edi
  802b8a:	56                   	push   %esi
  802b8b:	53                   	push   %ebx
  802b8c:	83 ec 1c             	sub    $0x1c,%esp
  802b8f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802b93:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802b97:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802b9b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802b9f:	89 ca                	mov    %ecx,%edx
  802ba1:	89 f8                	mov    %edi,%eax
  802ba3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802ba7:	85 f6                	test   %esi,%esi
  802ba9:	75 2d                	jne    802bd8 <__udivdi3+0x50>
  802bab:	39 cf                	cmp    %ecx,%edi
  802bad:	77 65                	ja     802c14 <__udivdi3+0x8c>
  802baf:	89 fd                	mov    %edi,%ebp
  802bb1:	85 ff                	test   %edi,%edi
  802bb3:	75 0b                	jne    802bc0 <__udivdi3+0x38>
  802bb5:	b8 01 00 00 00       	mov    $0x1,%eax
  802bba:	31 d2                	xor    %edx,%edx
  802bbc:	f7 f7                	div    %edi
  802bbe:	89 c5                	mov    %eax,%ebp
  802bc0:	31 d2                	xor    %edx,%edx
  802bc2:	89 c8                	mov    %ecx,%eax
  802bc4:	f7 f5                	div    %ebp
  802bc6:	89 c1                	mov    %eax,%ecx
  802bc8:	89 d8                	mov    %ebx,%eax
  802bca:	f7 f5                	div    %ebp
  802bcc:	89 cf                	mov    %ecx,%edi
  802bce:	89 fa                	mov    %edi,%edx
  802bd0:	83 c4 1c             	add    $0x1c,%esp
  802bd3:	5b                   	pop    %ebx
  802bd4:	5e                   	pop    %esi
  802bd5:	5f                   	pop    %edi
  802bd6:	5d                   	pop    %ebp
  802bd7:	c3                   	ret    
  802bd8:	39 ce                	cmp    %ecx,%esi
  802bda:	77 28                	ja     802c04 <__udivdi3+0x7c>
  802bdc:	0f bd fe             	bsr    %esi,%edi
  802bdf:	83 f7 1f             	xor    $0x1f,%edi
  802be2:	75 40                	jne    802c24 <__udivdi3+0x9c>
  802be4:	39 ce                	cmp    %ecx,%esi
  802be6:	72 0a                	jb     802bf2 <__udivdi3+0x6a>
  802be8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802bec:	0f 87 9e 00 00 00    	ja     802c90 <__udivdi3+0x108>
  802bf2:	b8 01 00 00 00       	mov    $0x1,%eax
  802bf7:	89 fa                	mov    %edi,%edx
  802bf9:	83 c4 1c             	add    $0x1c,%esp
  802bfc:	5b                   	pop    %ebx
  802bfd:	5e                   	pop    %esi
  802bfe:	5f                   	pop    %edi
  802bff:	5d                   	pop    %ebp
  802c00:	c3                   	ret    
  802c01:	8d 76 00             	lea    0x0(%esi),%esi
  802c04:	31 ff                	xor    %edi,%edi
  802c06:	31 c0                	xor    %eax,%eax
  802c08:	89 fa                	mov    %edi,%edx
  802c0a:	83 c4 1c             	add    $0x1c,%esp
  802c0d:	5b                   	pop    %ebx
  802c0e:	5e                   	pop    %esi
  802c0f:	5f                   	pop    %edi
  802c10:	5d                   	pop    %ebp
  802c11:	c3                   	ret    
  802c12:	66 90                	xchg   %ax,%ax
  802c14:	89 d8                	mov    %ebx,%eax
  802c16:	f7 f7                	div    %edi
  802c18:	31 ff                	xor    %edi,%edi
  802c1a:	89 fa                	mov    %edi,%edx
  802c1c:	83 c4 1c             	add    $0x1c,%esp
  802c1f:	5b                   	pop    %ebx
  802c20:	5e                   	pop    %esi
  802c21:	5f                   	pop    %edi
  802c22:	5d                   	pop    %ebp
  802c23:	c3                   	ret    
  802c24:	bd 20 00 00 00       	mov    $0x20,%ebp
  802c29:	89 eb                	mov    %ebp,%ebx
  802c2b:	29 fb                	sub    %edi,%ebx
  802c2d:	89 f9                	mov    %edi,%ecx
  802c2f:	d3 e6                	shl    %cl,%esi
  802c31:	89 c5                	mov    %eax,%ebp
  802c33:	88 d9                	mov    %bl,%cl
  802c35:	d3 ed                	shr    %cl,%ebp
  802c37:	89 e9                	mov    %ebp,%ecx
  802c39:	09 f1                	or     %esi,%ecx
  802c3b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802c3f:	89 f9                	mov    %edi,%ecx
  802c41:	d3 e0                	shl    %cl,%eax
  802c43:	89 c5                	mov    %eax,%ebp
  802c45:	89 d6                	mov    %edx,%esi
  802c47:	88 d9                	mov    %bl,%cl
  802c49:	d3 ee                	shr    %cl,%esi
  802c4b:	89 f9                	mov    %edi,%ecx
  802c4d:	d3 e2                	shl    %cl,%edx
  802c4f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c53:	88 d9                	mov    %bl,%cl
  802c55:	d3 e8                	shr    %cl,%eax
  802c57:	09 c2                	or     %eax,%edx
  802c59:	89 d0                	mov    %edx,%eax
  802c5b:	89 f2                	mov    %esi,%edx
  802c5d:	f7 74 24 0c          	divl   0xc(%esp)
  802c61:	89 d6                	mov    %edx,%esi
  802c63:	89 c3                	mov    %eax,%ebx
  802c65:	f7 e5                	mul    %ebp
  802c67:	39 d6                	cmp    %edx,%esi
  802c69:	72 19                	jb     802c84 <__udivdi3+0xfc>
  802c6b:	74 0b                	je     802c78 <__udivdi3+0xf0>
  802c6d:	89 d8                	mov    %ebx,%eax
  802c6f:	31 ff                	xor    %edi,%edi
  802c71:	e9 58 ff ff ff       	jmp    802bce <__udivdi3+0x46>
  802c76:	66 90                	xchg   %ax,%ax
  802c78:	8b 54 24 08          	mov    0x8(%esp),%edx
  802c7c:	89 f9                	mov    %edi,%ecx
  802c7e:	d3 e2                	shl    %cl,%edx
  802c80:	39 c2                	cmp    %eax,%edx
  802c82:	73 e9                	jae    802c6d <__udivdi3+0xe5>
  802c84:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802c87:	31 ff                	xor    %edi,%edi
  802c89:	e9 40 ff ff ff       	jmp    802bce <__udivdi3+0x46>
  802c8e:	66 90                	xchg   %ax,%ax
  802c90:	31 c0                	xor    %eax,%eax
  802c92:	e9 37 ff ff ff       	jmp    802bce <__udivdi3+0x46>
  802c97:	90                   	nop

00802c98 <__umoddi3>:
  802c98:	55                   	push   %ebp
  802c99:	57                   	push   %edi
  802c9a:	56                   	push   %esi
  802c9b:	53                   	push   %ebx
  802c9c:	83 ec 1c             	sub    $0x1c,%esp
  802c9f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802ca3:	8b 74 24 34          	mov    0x34(%esp),%esi
  802ca7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802cab:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802caf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802cb3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802cb7:	89 f3                	mov    %esi,%ebx
  802cb9:	89 fa                	mov    %edi,%edx
  802cbb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802cbf:	89 34 24             	mov    %esi,(%esp)
  802cc2:	85 c0                	test   %eax,%eax
  802cc4:	75 1a                	jne    802ce0 <__umoddi3+0x48>
  802cc6:	39 f7                	cmp    %esi,%edi
  802cc8:	0f 86 a2 00 00 00    	jbe    802d70 <__umoddi3+0xd8>
  802cce:	89 c8                	mov    %ecx,%eax
  802cd0:	89 f2                	mov    %esi,%edx
  802cd2:	f7 f7                	div    %edi
  802cd4:	89 d0                	mov    %edx,%eax
  802cd6:	31 d2                	xor    %edx,%edx
  802cd8:	83 c4 1c             	add    $0x1c,%esp
  802cdb:	5b                   	pop    %ebx
  802cdc:	5e                   	pop    %esi
  802cdd:	5f                   	pop    %edi
  802cde:	5d                   	pop    %ebp
  802cdf:	c3                   	ret    
  802ce0:	39 f0                	cmp    %esi,%eax
  802ce2:	0f 87 ac 00 00 00    	ja     802d94 <__umoddi3+0xfc>
  802ce8:	0f bd e8             	bsr    %eax,%ebp
  802ceb:	83 f5 1f             	xor    $0x1f,%ebp
  802cee:	0f 84 ac 00 00 00    	je     802da0 <__umoddi3+0x108>
  802cf4:	bf 20 00 00 00       	mov    $0x20,%edi
  802cf9:	29 ef                	sub    %ebp,%edi
  802cfb:	89 fe                	mov    %edi,%esi
  802cfd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802d01:	89 e9                	mov    %ebp,%ecx
  802d03:	d3 e0                	shl    %cl,%eax
  802d05:	89 d7                	mov    %edx,%edi
  802d07:	89 f1                	mov    %esi,%ecx
  802d09:	d3 ef                	shr    %cl,%edi
  802d0b:	09 c7                	or     %eax,%edi
  802d0d:	89 e9                	mov    %ebp,%ecx
  802d0f:	d3 e2                	shl    %cl,%edx
  802d11:	89 14 24             	mov    %edx,(%esp)
  802d14:	89 d8                	mov    %ebx,%eax
  802d16:	d3 e0                	shl    %cl,%eax
  802d18:	89 c2                	mov    %eax,%edx
  802d1a:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d1e:	d3 e0                	shl    %cl,%eax
  802d20:	89 44 24 04          	mov    %eax,0x4(%esp)
  802d24:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d28:	89 f1                	mov    %esi,%ecx
  802d2a:	d3 e8                	shr    %cl,%eax
  802d2c:	09 d0                	or     %edx,%eax
  802d2e:	d3 eb                	shr    %cl,%ebx
  802d30:	89 da                	mov    %ebx,%edx
  802d32:	f7 f7                	div    %edi
  802d34:	89 d3                	mov    %edx,%ebx
  802d36:	f7 24 24             	mull   (%esp)
  802d39:	89 c6                	mov    %eax,%esi
  802d3b:	89 d1                	mov    %edx,%ecx
  802d3d:	39 d3                	cmp    %edx,%ebx
  802d3f:	0f 82 87 00 00 00    	jb     802dcc <__umoddi3+0x134>
  802d45:	0f 84 91 00 00 00    	je     802ddc <__umoddi3+0x144>
  802d4b:	8b 54 24 04          	mov    0x4(%esp),%edx
  802d4f:	29 f2                	sub    %esi,%edx
  802d51:	19 cb                	sbb    %ecx,%ebx
  802d53:	89 d8                	mov    %ebx,%eax
  802d55:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802d59:	d3 e0                	shl    %cl,%eax
  802d5b:	89 e9                	mov    %ebp,%ecx
  802d5d:	d3 ea                	shr    %cl,%edx
  802d5f:	09 d0                	or     %edx,%eax
  802d61:	89 e9                	mov    %ebp,%ecx
  802d63:	d3 eb                	shr    %cl,%ebx
  802d65:	89 da                	mov    %ebx,%edx
  802d67:	83 c4 1c             	add    $0x1c,%esp
  802d6a:	5b                   	pop    %ebx
  802d6b:	5e                   	pop    %esi
  802d6c:	5f                   	pop    %edi
  802d6d:	5d                   	pop    %ebp
  802d6e:	c3                   	ret    
  802d6f:	90                   	nop
  802d70:	89 fd                	mov    %edi,%ebp
  802d72:	85 ff                	test   %edi,%edi
  802d74:	75 0b                	jne    802d81 <__umoddi3+0xe9>
  802d76:	b8 01 00 00 00       	mov    $0x1,%eax
  802d7b:	31 d2                	xor    %edx,%edx
  802d7d:	f7 f7                	div    %edi
  802d7f:	89 c5                	mov    %eax,%ebp
  802d81:	89 f0                	mov    %esi,%eax
  802d83:	31 d2                	xor    %edx,%edx
  802d85:	f7 f5                	div    %ebp
  802d87:	89 c8                	mov    %ecx,%eax
  802d89:	f7 f5                	div    %ebp
  802d8b:	89 d0                	mov    %edx,%eax
  802d8d:	e9 44 ff ff ff       	jmp    802cd6 <__umoddi3+0x3e>
  802d92:	66 90                	xchg   %ax,%ax
  802d94:	89 c8                	mov    %ecx,%eax
  802d96:	89 f2                	mov    %esi,%edx
  802d98:	83 c4 1c             	add    $0x1c,%esp
  802d9b:	5b                   	pop    %ebx
  802d9c:	5e                   	pop    %esi
  802d9d:	5f                   	pop    %edi
  802d9e:	5d                   	pop    %ebp
  802d9f:	c3                   	ret    
  802da0:	3b 04 24             	cmp    (%esp),%eax
  802da3:	72 06                	jb     802dab <__umoddi3+0x113>
  802da5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802da9:	77 0f                	ja     802dba <__umoddi3+0x122>
  802dab:	89 f2                	mov    %esi,%edx
  802dad:	29 f9                	sub    %edi,%ecx
  802daf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802db3:	89 14 24             	mov    %edx,(%esp)
  802db6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802dba:	8b 44 24 04          	mov    0x4(%esp),%eax
  802dbe:	8b 14 24             	mov    (%esp),%edx
  802dc1:	83 c4 1c             	add    $0x1c,%esp
  802dc4:	5b                   	pop    %ebx
  802dc5:	5e                   	pop    %esi
  802dc6:	5f                   	pop    %edi
  802dc7:	5d                   	pop    %ebp
  802dc8:	c3                   	ret    
  802dc9:	8d 76 00             	lea    0x0(%esi),%esi
  802dcc:	2b 04 24             	sub    (%esp),%eax
  802dcf:	19 fa                	sbb    %edi,%edx
  802dd1:	89 d1                	mov    %edx,%ecx
  802dd3:	89 c6                	mov    %eax,%esi
  802dd5:	e9 71 ff ff ff       	jmp    802d4b <__umoddi3+0xb3>
  802dda:	66 90                	xchg   %ax,%ax
  802ddc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802de0:	72 ea                	jb     802dcc <__umoddi3+0x134>
  802de2:	89 d9                	mov    %ebx,%ecx
  802de4:	e9 62 ff ff ff       	jmp    802d4b <__umoddi3+0xb3>
