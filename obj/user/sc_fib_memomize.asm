
obj/user/sc_fib_memomize:     file format elf32-i386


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
  800031:	e8 76 01 00 00       	call   8001ac <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 fibonacci(int n, int64 *memo);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 28 01 00 00    	sub    $0x128,%esp
	int index=0;
  800041:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	char buff1[256];
//	atomic_readline("Please enter Fibonacci index:", buff1);
//	index = strtol(buff1, NULL, 10);

	index = 200;
  800048:	c7 45 f0 c8 00 00 00 	movl   $0xc8,-0x10(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  80004f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800052:	40                   	inc    %eax
  800053:	c1 e0 03             	shl    $0x3,%eax
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	50                   	push   %eax
  80005a:	e8 20 17 00 00       	call   80177f <malloc>
  80005f:	83 c4 10             	add    $0x10,%esp
  800062:	89 45 ec             	mov    %eax,-0x14(%ebp)
	for (int i = 0; i <= index; ++i)
  800065:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80006c:	eb 1f                	jmp    80008d <_main+0x55>
	{
		memo[i] = 0;
  80006e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800071:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800078:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80007b:	01 d0                	add    %edx,%eax
  80007d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  800083:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
//	index = strtol(buff1, NULL, 10);

	index = 200;

	int64 *memo = malloc((index+1) * sizeof(int64));
	for (int i = 0; i <= index; ++i)
  80008a:	ff 45 f4             	incl   -0xc(%ebp)
  80008d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800090:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800093:	7e d9                	jle    80006e <_main+0x36>
	{
		memo[i] = 0;
	}
	int64 res = fibonacci(index, memo) ;
  800095:	83 ec 08             	sub    $0x8,%esp
  800098:	ff 75 ec             	pushl  -0x14(%ebp)
  80009b:	ff 75 f0             	pushl  -0x10(%ebp)
  80009e:	e8 55 00 00 00       	call   8000f8 <fibonacci>
  8000a3:	83 c4 10             	add    $0x10,%esp
  8000a6:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000a9:	89 55 e4             	mov    %edx,-0x1c(%ebp)

	if (uheapPageAllocBreak > USER_HEAP_START + DYN_ALLOC_MAX_SIZE + PAGE_SIZE)
  8000ac:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8000b1:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  8000b6:	76 14                	jbe    8000cc <_main+0x94>
		panic("page alloc is invoked!!");
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	68 80 2c 80 00       	push   $0x802c80
  8000c0:	6a 19                	push   $0x19
  8000c2:	68 98 2c 80 00       	push   $0x802c98
  8000c7:	e8 5c 03 00 00       	call   800428 <_panic>

	free(memo);
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	e8 30 19 00 00       	call   801a07 <free>
  8000d7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000da:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000dd:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e3:	68 af 2c 80 00       	push   $0x802caf
  8000e8:	e8 7b 06 00 00       	call   800768 <atomic_cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000f0:	e8 5e 20 00 00       	call   802153 <inctst>
	return;
  8000f5:	90                   	nop
}
  8000f6:	c9                   	leave  
  8000f7:	c3                   	ret    

008000f8 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  8000f8:	55                   	push   %ebp
  8000f9:	89 e5                	mov    %esp,%ebp
  8000fb:	57                   	push   %edi
  8000fc:	56                   	push   %esi
  8000fd:	53                   	push   %ebx
  8000fe:	83 ec 0c             	sub    $0xc,%esp
	if (memo[n]!=0)	return memo[n];
  800101:	8b 45 08             	mov    0x8(%ebp),%eax
  800104:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80010b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80010e:	01 d0                	add    %edx,%eax
  800110:	8b 50 04             	mov    0x4(%eax),%edx
  800113:	8b 00                	mov    (%eax),%eax
  800115:	09 d0                	or     %edx,%eax
  800117:	85 c0                	test   %eax,%eax
  800119:	74 16                	je     800131 <fibonacci+0x39>
  80011b:	8b 45 08             	mov    0x8(%ebp),%eax
  80011e:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800125:	8b 45 0c             	mov    0xc(%ebp),%eax
  800128:	01 d0                	add    %edx,%eax
  80012a:	8b 50 04             	mov    0x4(%eax),%edx
  80012d:	8b 00                	mov    (%eax),%eax
  80012f:	eb 73                	jmp    8001a4 <fibonacci+0xac>
	if (n <= 1)
  800131:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  800135:	7f 23                	jg     80015a <fibonacci+0x62>
		return memo[n] = 1 ;
  800137:	8b 45 08             	mov    0x8(%ebp),%eax
  80013a:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800141:	8b 45 0c             	mov    0xc(%ebp),%eax
  800144:	01 d0                	add    %edx,%eax
  800146:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  80014c:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  800153:	8b 50 04             	mov    0x4(%eax),%edx
  800156:	8b 00                	mov    (%eax),%eax
  800158:	eb 4a                	jmp    8001a4 <fibonacci+0xac>
	return (memo[n] = fibonacci(n-1, memo) + fibonacci(n-2, memo)) ;
  80015a:	8b 45 08             	mov    0x8(%ebp),%eax
  80015d:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800164:	8b 45 0c             	mov    0xc(%ebp),%eax
  800167:	8d 3c 02             	lea    (%edx,%eax,1),%edi
  80016a:	8b 45 08             	mov    0x8(%ebp),%eax
  80016d:	48                   	dec    %eax
  80016e:	83 ec 08             	sub    $0x8,%esp
  800171:	ff 75 0c             	pushl  0xc(%ebp)
  800174:	50                   	push   %eax
  800175:	e8 7e ff ff ff       	call   8000f8 <fibonacci>
  80017a:	83 c4 10             	add    $0x10,%esp
  80017d:	89 c3                	mov    %eax,%ebx
  80017f:	89 d6                	mov    %edx,%esi
  800181:	8b 45 08             	mov    0x8(%ebp),%eax
  800184:	83 e8 02             	sub    $0x2,%eax
  800187:	83 ec 08             	sub    $0x8,%esp
  80018a:	ff 75 0c             	pushl  0xc(%ebp)
  80018d:	50                   	push   %eax
  80018e:	e8 65 ff ff ff       	call   8000f8 <fibonacci>
  800193:	83 c4 10             	add    $0x10,%esp
  800196:	01 d8                	add    %ebx,%eax
  800198:	11 f2                	adc    %esi,%edx
  80019a:	89 07                	mov    %eax,(%edi)
  80019c:	89 57 04             	mov    %edx,0x4(%edi)
  80019f:	8b 07                	mov    (%edi),%eax
  8001a1:	8b 57 04             	mov    0x4(%edi),%edx
}
  8001a4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001a7:	5b                   	pop    %ebx
  8001a8:	5e                   	pop    %esi
  8001a9:	5f                   	pop    %edi
  8001aa:	5d                   	pop    %ebp
  8001ab:	c3                   	ret    

008001ac <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001ac:	55                   	push   %ebp
  8001ad:	89 e5                	mov    %esp,%ebp
  8001af:	57                   	push   %edi
  8001b0:	56                   	push   %esi
  8001b1:	53                   	push   %ebx
  8001b2:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8001b8:	e8 8e 1e 00 00       	call   80204b <sys_getenvindex>
  8001bd:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8001c0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8001c3:	89 d0                	mov    %edx,%eax
  8001c5:	c1 e0 03             	shl    $0x3,%eax
  8001c8:	01 d0                	add    %edx,%eax
  8001ca:	c1 e0 06             	shl    $0x6,%eax
  8001cd:	01 d0                	add    %edx,%eax
  8001cf:	c1 e0 03             	shl    $0x3,%eax
  8001d2:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001d7:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001dc:	a1 20 40 80 00       	mov    0x804020,%eax
  8001e1:	8a 40 10             	mov    0x10(%eax),%al
  8001e4:	84 c0                	test   %al,%al
  8001e6:	74 0d                	je     8001f5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ed:	83 c0 10             	add    $0x10,%eax
  8001f0:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001f5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001f9:	7e 0a                	jle    800205 <libmain+0x59>
		binaryname = argv[0];
  8001fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001fe:	8b 00                	mov    (%eax),%eax
  800200:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800205:	83 ec 08             	sub    $0x8,%esp
  800208:	ff 75 0c             	pushl  0xc(%ebp)
  80020b:	ff 75 08             	pushl  0x8(%ebp)
  80020e:	e8 25 fe ff ff       	call   800038 <_main>
  800213:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800216:	a1 00 40 80 00       	mov    0x804000,%eax
  80021b:	85 c0                	test   %eax,%eax
  80021d:	0f 84 d3 01 00 00    	je     8003f6 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800223:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800229:	bb 43 2e 80 00       	mov    $0x802e43,%ebx
  80022e:	ba 0e 00 00 00       	mov    $0xe,%edx
  800233:	89 c7                	mov    %eax,%edi
  800235:	89 de                	mov    %ebx,%esi
  800237:	89 d1                	mov    %edx,%ecx
  800239:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80023b:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800241:	b9 56 00 00 00       	mov    $0x56,%ecx
  800246:	b0 00                	mov    $0x0,%al
  800248:	89 d7                	mov    %edx,%edi
  80024a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80024c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800253:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800256:	83 ec 08             	sub    $0x8,%esp
  800259:	50                   	push   %eax
  80025a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800260:	50                   	push   %eax
  800261:	e8 e5 1f 00 00       	call   80224b <sys_utilities>
  800266:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800269:	e8 65 1b 00 00       	call   801dd3 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	68 e0 2c 80 00       	push   $0x802ce0
  800276:	e8 7b 04 00 00       	call   8006f6 <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80027e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800281:	85 c0                	test   %eax,%eax
  800283:	74 58                	je     8002dd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800285:	e8 df 1f 00 00       	call   802269 <sys_get_optimal_num_faults>
  80028a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80028d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800293:	bb a7 2e 80 00       	mov    $0x802ea7,%ebx
  800298:	ba 11 00 00 00       	mov    $0x11,%edx
  80029d:	89 c7                	mov    %eax,%edi
  80029f:	89 de                	mov    %ebx,%esi
  8002a1:	89 d1                	mov    %edx,%ecx
  8002a3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002a5:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8002a8:	b9 53 00 00 00       	mov    $0x53,%ecx
  8002ad:	b0 00                	mov    $0x0,%al
  8002af:	89 d7                	mov    %edx,%edi
  8002b1:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8002b3:	83 ec 08             	sub    $0x8,%esp
  8002b6:	ff 75 dc             	pushl  -0x24(%ebp)
  8002b9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002bf:	50                   	push   %eax
  8002c0:	e8 86 1f 00 00       	call   80224b <sys_utilities>
  8002c5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	ff 75 dc             	pushl  -0x24(%ebp)
  8002ce:	68 08 2d 80 00       	push   $0x802d08
  8002d3:	e8 1e 04 00 00       	call   8006f6 <cprintf>
  8002d8:	83 c4 10             	add    $0x10,%esp
  8002db:	eb 59                	jmp    800336 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002dd:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e2:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ed:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002f3:	83 ec 04             	sub    $0x4,%esp
  8002f6:	52                   	push   %edx
  8002f7:	50                   	push   %eax
  8002f8:	68 2c 2d 80 00       	push   $0x802d2c
  8002fd:	e8 f4 03 00 00       	call   8006f6 <cprintf>
  800302:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800305:	a1 20 40 80 00       	mov    0x804020,%eax
  80030a:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800310:	a1 20 40 80 00       	mov    0x804020,%eax
  800315:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80031b:	a1 20 40 80 00       	mov    0x804020,%eax
  800320:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800326:	51                   	push   %ecx
  800327:	52                   	push   %edx
  800328:	50                   	push   %eax
  800329:	68 58 2d 80 00       	push   $0x802d58
  80032e:	e8 c3 03 00 00       	call   8006f6 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 b5 2d 80 00       	push   $0x802db5
  80034a:	e8 a7 03 00 00       	call   8006f6 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800352:	83 ec 0c             	sub    $0xc,%esp
  800355:	68 ce 2d 80 00       	push   $0x802dce
  80035a:	e8 97 03 00 00       	call   8006f6 <cprintf>
  80035f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800362:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800369:	eb 28                	jmp    800393 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80036b:	a1 20 40 80 00       	mov    0x804020,%eax
  800370:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800373:	81 c2 74 04 00 00    	add    $0x474,%edx
  800379:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80037c:	83 ec 04             	sub    $0x4,%esp
  80037f:	50                   	push   %eax
  800380:	ff 75 e4             	pushl  -0x1c(%ebp)
  800383:	68 ea 2d 80 00       	push   $0x802dea
  800388:	e8 69 03 00 00       	call   8006f6 <cprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800390:	ff 45 e4             	incl   -0x1c(%ebp)
  800393:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800397:	7e d2                	jle    80036b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800399:	83 ec 0c             	sub    $0xc,%esp
  80039c:	68 f9 2d 80 00       	push   $0x802df9
  8003a1:	e8 50 03 00 00       	call   8006f6 <cprintf>
  8003a6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003a9:	a1 20 40 80 00       	mov    0x804020,%eax
  8003ae:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003b4:	83 ec 08             	sub    $0x8,%esp
  8003b7:	50                   	push   %eax
  8003b8:	68 00 2e 80 00       	push   $0x802e00
  8003bd:	e8 34 03 00 00       	call   8006f6 <cprintf>
  8003c2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003c5:	a1 20 40 80 00       	mov    0x804020,%eax
  8003ca:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8003d0:	83 ec 08             	sub    $0x8,%esp
  8003d3:	50                   	push   %eax
  8003d4:	68 20 2e 80 00       	push   $0x802e20
  8003d9:	e8 18 03 00 00       	call   8006f6 <cprintf>
  8003de:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003e1:	83 ec 0c             	sub    $0xc,%esp
  8003e4:	68 e0 2c 80 00       	push   $0x802ce0
  8003e9:	e8 08 03 00 00       	call   8006f6 <cprintf>
  8003ee:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003f1:	e8 f7 19 00 00       	call   801ded <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003f6:	e8 1f 00 00 00       	call   80041a <exit>
}
  8003fb:	90                   	nop
  8003fc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ff:	5b                   	pop    %ebx
  800400:	5e                   	pop    %esi
  800401:	5f                   	pop    %edi
  800402:	5d                   	pop    %ebp
  800403:	c3                   	ret    

00800404 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800404:	55                   	push   %ebp
  800405:	89 e5                	mov    %esp,%ebp
  800407:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80040a:	83 ec 0c             	sub    $0xc,%esp
  80040d:	6a 00                	push   $0x0
  80040f:	e8 03 1c 00 00       	call   802017 <sys_destroy_env>
  800414:	83 c4 10             	add    $0x10,%esp
}
  800417:	90                   	nop
  800418:	c9                   	leave  
  800419:	c3                   	ret    

0080041a <exit>:

void
exit(void)
{
  80041a:	55                   	push   %ebp
  80041b:	89 e5                	mov    %esp,%ebp
  80041d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800420:	e8 58 1c 00 00       	call   80207d <sys_exit_env>
}
  800425:	90                   	nop
  800426:	c9                   	leave  
  800427:	c3                   	ret    

00800428 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800428:	55                   	push   %ebp
  800429:	89 e5                	mov    %esp,%ebp
  80042b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80042e:	8d 45 10             	lea    0x10(%ebp),%eax
  800431:	83 c0 04             	add    $0x4,%eax
  800434:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800437:	a1 28 41 80 00       	mov    0x804128,%eax
  80043c:	85 c0                	test   %eax,%eax
  80043e:	74 16                	je     800456 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800440:	a1 28 41 80 00       	mov    0x804128,%eax
  800445:	83 ec 08             	sub    $0x8,%esp
  800448:	50                   	push   %eax
  800449:	68 0c 2f 80 00       	push   $0x802f0c
  80044e:	e8 a3 02 00 00       	call   8006f6 <cprintf>
  800453:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800456:	a1 04 40 80 00       	mov    0x804004,%eax
  80045b:	83 ec 0c             	sub    $0xc,%esp
  80045e:	ff 75 0c             	pushl  0xc(%ebp)
  800461:	ff 75 08             	pushl  0x8(%ebp)
  800464:	50                   	push   %eax
  800465:	68 14 2f 80 00       	push   $0x802f14
  80046a:	6a 74                	push   $0x74
  80046c:	e8 b2 02 00 00       	call   800723 <cprintf_colored>
  800471:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800474:	8b 45 10             	mov    0x10(%ebp),%eax
  800477:	83 ec 08             	sub    $0x8,%esp
  80047a:	ff 75 f4             	pushl  -0xc(%ebp)
  80047d:	50                   	push   %eax
  80047e:	e8 04 02 00 00       	call   800687 <vcprintf>
  800483:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800486:	83 ec 08             	sub    $0x8,%esp
  800489:	6a 00                	push   $0x0
  80048b:	68 3c 2f 80 00       	push   $0x802f3c
  800490:	e8 f2 01 00 00       	call   800687 <vcprintf>
  800495:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800498:	e8 7d ff ff ff       	call   80041a <exit>

	// should not return here
	while (1) ;
  80049d:	eb fe                	jmp    80049d <_panic+0x75>

0080049f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80049f:	55                   	push   %ebp
  8004a0:	89 e5                	mov    %esp,%ebp
  8004a2:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8004a5:	a1 20 40 80 00       	mov    0x804020,%eax
  8004aa:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b3:	39 c2                	cmp    %eax,%edx
  8004b5:	74 14                	je     8004cb <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8004b7:	83 ec 04             	sub    $0x4,%esp
  8004ba:	68 40 2f 80 00       	push   $0x802f40
  8004bf:	6a 26                	push   $0x26
  8004c1:	68 8c 2f 80 00       	push   $0x802f8c
  8004c6:	e8 5d ff ff ff       	call   800428 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8004cb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8004d2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8004d9:	e9 c5 00 00 00       	jmp    8005a3 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8004de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004e1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8004eb:	01 d0                	add    %edx,%eax
  8004ed:	8b 00                	mov    (%eax),%eax
  8004ef:	85 c0                	test   %eax,%eax
  8004f1:	75 08                	jne    8004fb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004f3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004f6:	e9 a5 00 00 00       	jmp    8005a0 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004fb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800502:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800509:	eb 69                	jmp    800574 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80050b:	a1 20 40 80 00       	mov    0x804020,%eax
  800510:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800516:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800519:	89 d0                	mov    %edx,%eax
  80051b:	01 c0                	add    %eax,%eax
  80051d:	01 d0                	add    %edx,%eax
  80051f:	c1 e0 03             	shl    $0x3,%eax
  800522:	01 c8                	add    %ecx,%eax
  800524:	8a 40 04             	mov    0x4(%eax),%al
  800527:	84 c0                	test   %al,%al
  800529:	75 46                	jne    800571 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80052b:	a1 20 40 80 00       	mov    0x804020,%eax
  800530:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800536:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800539:	89 d0                	mov    %edx,%eax
  80053b:	01 c0                	add    %eax,%eax
  80053d:	01 d0                	add    %edx,%eax
  80053f:	c1 e0 03             	shl    $0x3,%eax
  800542:	01 c8                	add    %ecx,%eax
  800544:	8b 00                	mov    (%eax),%eax
  800546:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800549:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800551:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800553:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800556:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80055d:	8b 45 08             	mov    0x8(%ebp),%eax
  800560:	01 c8                	add    %ecx,%eax
  800562:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800564:	39 c2                	cmp    %eax,%edx
  800566:	75 09                	jne    800571 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800568:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80056f:	eb 15                	jmp    800586 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800571:	ff 45 e8             	incl   -0x18(%ebp)
  800574:	a1 20 40 80 00       	mov    0x804020,%eax
  800579:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80057f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800582:	39 c2                	cmp    %eax,%edx
  800584:	77 85                	ja     80050b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800586:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80058a:	75 14                	jne    8005a0 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80058c:	83 ec 04             	sub    $0x4,%esp
  80058f:	68 98 2f 80 00       	push   $0x802f98
  800594:	6a 3a                	push   $0x3a
  800596:	68 8c 2f 80 00       	push   $0x802f8c
  80059b:	e8 88 fe ff ff       	call   800428 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8005a0:	ff 45 f0             	incl   -0x10(%ebp)
  8005a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8005a9:	0f 8c 2f ff ff ff    	jl     8004de <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8005af:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005b6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8005bd:	eb 26                	jmp    8005e5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8005bf:	a1 20 40 80 00       	mov    0x804020,%eax
  8005c4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005ca:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005cd:	89 d0                	mov    %edx,%eax
  8005cf:	01 c0                	add    %eax,%eax
  8005d1:	01 d0                	add    %edx,%eax
  8005d3:	c1 e0 03             	shl    $0x3,%eax
  8005d6:	01 c8                	add    %ecx,%eax
  8005d8:	8a 40 04             	mov    0x4(%eax),%al
  8005db:	3c 01                	cmp    $0x1,%al
  8005dd:	75 03                	jne    8005e2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8005df:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005e2:	ff 45 e0             	incl   -0x20(%ebp)
  8005e5:	a1 20 40 80 00       	mov    0x804020,%eax
  8005ea:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005f3:	39 c2                	cmp    %eax,%edx
  8005f5:	77 c8                	ja     8005bf <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005fa:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005fd:	74 14                	je     800613 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005ff:	83 ec 04             	sub    $0x4,%esp
  800602:	68 ec 2f 80 00       	push   $0x802fec
  800607:	6a 44                	push   $0x44
  800609:	68 8c 2f 80 00       	push   $0x802f8c
  80060e:	e8 15 fe ff ff       	call   800428 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800613:	90                   	nop
  800614:	c9                   	leave  
  800615:	c3                   	ret    

00800616 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800616:	55                   	push   %ebp
  800617:	89 e5                	mov    %esp,%ebp
  800619:	53                   	push   %ebx
  80061a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80061d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800620:	8b 00                	mov    (%eax),%eax
  800622:	8d 48 01             	lea    0x1(%eax),%ecx
  800625:	8b 55 0c             	mov    0xc(%ebp),%edx
  800628:	89 0a                	mov    %ecx,(%edx)
  80062a:	8b 55 08             	mov    0x8(%ebp),%edx
  80062d:	88 d1                	mov    %dl,%cl
  80062f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800632:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800636:	8b 45 0c             	mov    0xc(%ebp),%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800640:	75 30                	jne    800672 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800642:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800648:	a0 40 40 80 00       	mov    0x804040,%al
  80064d:	0f b6 c0             	movzbl %al,%eax
  800650:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800653:	8b 09                	mov    (%ecx),%ecx
  800655:	89 cb                	mov    %ecx,%ebx
  800657:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80065a:	83 c1 08             	add    $0x8,%ecx
  80065d:	52                   	push   %edx
  80065e:	50                   	push   %eax
  80065f:	53                   	push   %ebx
  800660:	51                   	push   %ecx
  800661:	e8 29 17 00 00       	call   801d8f <sys_cputs>
  800666:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800669:	8b 45 0c             	mov    0xc(%ebp),%eax
  80066c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800672:	8b 45 0c             	mov    0xc(%ebp),%eax
  800675:	8b 40 04             	mov    0x4(%eax),%eax
  800678:	8d 50 01             	lea    0x1(%eax),%edx
  80067b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80067e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800681:	90                   	nop
  800682:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800685:	c9                   	leave  
  800686:	c3                   	ret    

00800687 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800687:	55                   	push   %ebp
  800688:	89 e5                	mov    %esp,%ebp
  80068a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800690:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800697:	00 00 00 
	b.cnt = 0;
  80069a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8006a1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8006a4:	ff 75 0c             	pushl  0xc(%ebp)
  8006a7:	ff 75 08             	pushl  0x8(%ebp)
  8006aa:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006b0:	50                   	push   %eax
  8006b1:	68 16 06 80 00       	push   $0x800616
  8006b6:	e8 5a 02 00 00       	call   800915 <vprintfmt>
  8006bb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8006be:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  8006c4:	a0 40 40 80 00       	mov    0x804040,%al
  8006c9:	0f b6 c0             	movzbl %al,%eax
  8006cc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8006d2:	52                   	push   %edx
  8006d3:	50                   	push   %eax
  8006d4:	51                   	push   %ecx
  8006d5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006db:	83 c0 08             	add    $0x8,%eax
  8006de:	50                   	push   %eax
  8006df:	e8 ab 16 00 00       	call   801d8f <sys_cputs>
  8006e4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006e7:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8006ee:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006f4:	c9                   	leave  
  8006f5:	c3                   	ret    

008006f6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006f6:	55                   	push   %ebp
  8006f7:	89 e5                	mov    %esp,%ebp
  8006f9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006fc:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800703:	8d 45 0c             	lea    0xc(%ebp),%eax
  800706:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800709:	8b 45 08             	mov    0x8(%ebp),%eax
  80070c:	83 ec 08             	sub    $0x8,%esp
  80070f:	ff 75 f4             	pushl  -0xc(%ebp)
  800712:	50                   	push   %eax
  800713:	e8 6f ff ff ff       	call   800687 <vcprintf>
  800718:	83 c4 10             	add    $0x10,%esp
  80071b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80071e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800721:	c9                   	leave  
  800722:	c3                   	ret    

00800723 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800723:	55                   	push   %ebp
  800724:	89 e5                	mov    %esp,%ebp
  800726:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800729:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800730:	8b 45 08             	mov    0x8(%ebp),%eax
  800733:	c1 e0 08             	shl    $0x8,%eax
  800736:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  80073b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80073e:	83 c0 04             	add    $0x4,%eax
  800741:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800744:	8b 45 0c             	mov    0xc(%ebp),%eax
  800747:	83 ec 08             	sub    $0x8,%esp
  80074a:	ff 75 f4             	pushl  -0xc(%ebp)
  80074d:	50                   	push   %eax
  80074e:	e8 34 ff ff ff       	call   800687 <vcprintf>
  800753:	83 c4 10             	add    $0x10,%esp
  800756:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800759:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800760:	07 00 00 

	return cnt;
  800763:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800766:	c9                   	leave  
  800767:	c3                   	ret    

00800768 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800768:	55                   	push   %ebp
  800769:	89 e5                	mov    %esp,%ebp
  80076b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80076e:	e8 60 16 00 00       	call   801dd3 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800773:	8d 45 0c             	lea    0xc(%ebp),%eax
  800776:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800779:	8b 45 08             	mov    0x8(%ebp),%eax
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	ff 75 f4             	pushl  -0xc(%ebp)
  800782:	50                   	push   %eax
  800783:	e8 ff fe ff ff       	call   800687 <vcprintf>
  800788:	83 c4 10             	add    $0x10,%esp
  80078b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80078e:	e8 5a 16 00 00       	call   801ded <sys_unlock_cons>
	return cnt;
  800793:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800796:	c9                   	leave  
  800797:	c3                   	ret    

00800798 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800798:	55                   	push   %ebp
  800799:	89 e5                	mov    %esp,%ebp
  80079b:	53                   	push   %ebx
  80079c:	83 ec 14             	sub    $0x14,%esp
  80079f:	8b 45 10             	mov    0x10(%ebp),%eax
  8007a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8007ab:	8b 45 18             	mov    0x18(%ebp),%eax
  8007ae:	ba 00 00 00 00       	mov    $0x0,%edx
  8007b3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007b6:	77 55                	ja     80080d <printnum+0x75>
  8007b8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007bb:	72 05                	jb     8007c2 <printnum+0x2a>
  8007bd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8007c0:	77 4b                	ja     80080d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8007c2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8007c5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8007c8:	8b 45 18             	mov    0x18(%ebp),%eax
  8007cb:	ba 00 00 00 00       	mov    $0x0,%edx
  8007d0:	52                   	push   %edx
  8007d1:	50                   	push   %eax
  8007d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8007d5:	ff 75 f0             	pushl  -0x10(%ebp)
  8007d8:	e8 27 22 00 00       	call   802a04 <__udivdi3>
  8007dd:	83 c4 10             	add    $0x10,%esp
  8007e0:	83 ec 04             	sub    $0x4,%esp
  8007e3:	ff 75 20             	pushl  0x20(%ebp)
  8007e6:	53                   	push   %ebx
  8007e7:	ff 75 18             	pushl  0x18(%ebp)
  8007ea:	52                   	push   %edx
  8007eb:	50                   	push   %eax
  8007ec:	ff 75 0c             	pushl  0xc(%ebp)
  8007ef:	ff 75 08             	pushl  0x8(%ebp)
  8007f2:	e8 a1 ff ff ff       	call   800798 <printnum>
  8007f7:	83 c4 20             	add    $0x20,%esp
  8007fa:	eb 1a                	jmp    800816 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007fc:	83 ec 08             	sub    $0x8,%esp
  8007ff:	ff 75 0c             	pushl  0xc(%ebp)
  800802:	ff 75 20             	pushl  0x20(%ebp)
  800805:	8b 45 08             	mov    0x8(%ebp),%eax
  800808:	ff d0                	call   *%eax
  80080a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80080d:	ff 4d 1c             	decl   0x1c(%ebp)
  800810:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800814:	7f e6                	jg     8007fc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800816:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800819:	bb 00 00 00 00       	mov    $0x0,%ebx
  80081e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800821:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800824:	53                   	push   %ebx
  800825:	51                   	push   %ecx
  800826:	52                   	push   %edx
  800827:	50                   	push   %eax
  800828:	e8 e7 22 00 00       	call   802b14 <__umoddi3>
  80082d:	83 c4 10             	add    $0x10,%esp
  800830:	05 54 32 80 00       	add    $0x803254,%eax
  800835:	8a 00                	mov    (%eax),%al
  800837:	0f be c0             	movsbl %al,%eax
  80083a:	83 ec 08             	sub    $0x8,%esp
  80083d:	ff 75 0c             	pushl  0xc(%ebp)
  800840:	50                   	push   %eax
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	ff d0                	call   *%eax
  800846:	83 c4 10             	add    $0x10,%esp
}
  800849:	90                   	nop
  80084a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80084d:	c9                   	leave  
  80084e:	c3                   	ret    

0080084f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80084f:	55                   	push   %ebp
  800850:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800852:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800856:	7e 1c                	jle    800874 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800858:	8b 45 08             	mov    0x8(%ebp),%eax
  80085b:	8b 00                	mov    (%eax),%eax
  80085d:	8d 50 08             	lea    0x8(%eax),%edx
  800860:	8b 45 08             	mov    0x8(%ebp),%eax
  800863:	89 10                	mov    %edx,(%eax)
  800865:	8b 45 08             	mov    0x8(%ebp),%eax
  800868:	8b 00                	mov    (%eax),%eax
  80086a:	83 e8 08             	sub    $0x8,%eax
  80086d:	8b 50 04             	mov    0x4(%eax),%edx
  800870:	8b 00                	mov    (%eax),%eax
  800872:	eb 40                	jmp    8008b4 <getuint+0x65>
	else if (lflag)
  800874:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800878:	74 1e                	je     800898 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80087a:	8b 45 08             	mov    0x8(%ebp),%eax
  80087d:	8b 00                	mov    (%eax),%eax
  80087f:	8d 50 04             	lea    0x4(%eax),%edx
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	89 10                	mov    %edx,(%eax)
  800887:	8b 45 08             	mov    0x8(%ebp),%eax
  80088a:	8b 00                	mov    (%eax),%eax
  80088c:	83 e8 04             	sub    $0x4,%eax
  80088f:	8b 00                	mov    (%eax),%eax
  800891:	ba 00 00 00 00       	mov    $0x0,%edx
  800896:	eb 1c                	jmp    8008b4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800898:	8b 45 08             	mov    0x8(%ebp),%eax
  80089b:	8b 00                	mov    (%eax),%eax
  80089d:	8d 50 04             	lea    0x4(%eax),%edx
  8008a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a3:	89 10                	mov    %edx,(%eax)
  8008a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a8:	8b 00                	mov    (%eax),%eax
  8008aa:	83 e8 04             	sub    $0x4,%eax
  8008ad:	8b 00                	mov    (%eax),%eax
  8008af:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8008b4:	5d                   	pop    %ebp
  8008b5:	c3                   	ret    

008008b6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8008b6:	55                   	push   %ebp
  8008b7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008b9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008bd:	7e 1c                	jle    8008db <getint+0x25>
		return va_arg(*ap, long long);
  8008bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c2:	8b 00                	mov    (%eax),%eax
  8008c4:	8d 50 08             	lea    0x8(%eax),%edx
  8008c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ca:	89 10                	mov    %edx,(%eax)
  8008cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cf:	8b 00                	mov    (%eax),%eax
  8008d1:	83 e8 08             	sub    $0x8,%eax
  8008d4:	8b 50 04             	mov    0x4(%eax),%edx
  8008d7:	8b 00                	mov    (%eax),%eax
  8008d9:	eb 38                	jmp    800913 <getint+0x5d>
	else if (lflag)
  8008db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008df:	74 1a                	je     8008fb <getint+0x45>
		return va_arg(*ap, long);
  8008e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e4:	8b 00                	mov    (%eax),%eax
  8008e6:	8d 50 04             	lea    0x4(%eax),%edx
  8008e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ec:	89 10                	mov    %edx,(%eax)
  8008ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f1:	8b 00                	mov    (%eax),%eax
  8008f3:	83 e8 04             	sub    $0x4,%eax
  8008f6:	8b 00                	mov    (%eax),%eax
  8008f8:	99                   	cltd   
  8008f9:	eb 18                	jmp    800913 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fe:	8b 00                	mov    (%eax),%eax
  800900:	8d 50 04             	lea    0x4(%eax),%edx
  800903:	8b 45 08             	mov    0x8(%ebp),%eax
  800906:	89 10                	mov    %edx,(%eax)
  800908:	8b 45 08             	mov    0x8(%ebp),%eax
  80090b:	8b 00                	mov    (%eax),%eax
  80090d:	83 e8 04             	sub    $0x4,%eax
  800910:	8b 00                	mov    (%eax),%eax
  800912:	99                   	cltd   
}
  800913:	5d                   	pop    %ebp
  800914:	c3                   	ret    

00800915 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800915:	55                   	push   %ebp
  800916:	89 e5                	mov    %esp,%ebp
  800918:	56                   	push   %esi
  800919:	53                   	push   %ebx
  80091a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80091d:	eb 17                	jmp    800936 <vprintfmt+0x21>
			if (ch == '\0')
  80091f:	85 db                	test   %ebx,%ebx
  800921:	0f 84 c1 03 00 00    	je     800ce8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800927:	83 ec 08             	sub    $0x8,%esp
  80092a:	ff 75 0c             	pushl  0xc(%ebp)
  80092d:	53                   	push   %ebx
  80092e:	8b 45 08             	mov    0x8(%ebp),%eax
  800931:	ff d0                	call   *%eax
  800933:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800936:	8b 45 10             	mov    0x10(%ebp),%eax
  800939:	8d 50 01             	lea    0x1(%eax),%edx
  80093c:	89 55 10             	mov    %edx,0x10(%ebp)
  80093f:	8a 00                	mov    (%eax),%al
  800941:	0f b6 d8             	movzbl %al,%ebx
  800944:	83 fb 25             	cmp    $0x25,%ebx
  800947:	75 d6                	jne    80091f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800949:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80094d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800954:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80095b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800962:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800969:	8b 45 10             	mov    0x10(%ebp),%eax
  80096c:	8d 50 01             	lea    0x1(%eax),%edx
  80096f:	89 55 10             	mov    %edx,0x10(%ebp)
  800972:	8a 00                	mov    (%eax),%al
  800974:	0f b6 d8             	movzbl %al,%ebx
  800977:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80097a:	83 f8 5b             	cmp    $0x5b,%eax
  80097d:	0f 87 3d 03 00 00    	ja     800cc0 <vprintfmt+0x3ab>
  800983:	8b 04 85 78 32 80 00 	mov    0x803278(,%eax,4),%eax
  80098a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80098c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800990:	eb d7                	jmp    800969 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800992:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800996:	eb d1                	jmp    800969 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800998:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80099f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009a2:	89 d0                	mov    %edx,%eax
  8009a4:	c1 e0 02             	shl    $0x2,%eax
  8009a7:	01 d0                	add    %edx,%eax
  8009a9:	01 c0                	add    %eax,%eax
  8009ab:	01 d8                	add    %ebx,%eax
  8009ad:	83 e8 30             	sub    $0x30,%eax
  8009b0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8009b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8009b6:	8a 00                	mov    (%eax),%al
  8009b8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8009bb:	83 fb 2f             	cmp    $0x2f,%ebx
  8009be:	7e 3e                	jle    8009fe <vprintfmt+0xe9>
  8009c0:	83 fb 39             	cmp    $0x39,%ebx
  8009c3:	7f 39                	jg     8009fe <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009c5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8009c8:	eb d5                	jmp    80099f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8009ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8009cd:	83 c0 04             	add    $0x4,%eax
  8009d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d6:	83 e8 04             	sub    $0x4,%eax
  8009d9:	8b 00                	mov    (%eax),%eax
  8009db:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8009de:	eb 1f                	jmp    8009ff <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009e4:	79 83                	jns    800969 <vprintfmt+0x54>
				width = 0;
  8009e6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009ed:	e9 77 ff ff ff       	jmp    800969 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009f2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009f9:	e9 6b ff ff ff       	jmp    800969 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009fe:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009ff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a03:	0f 89 60 ff ff ff    	jns    800969 <vprintfmt+0x54>
				width = precision, precision = -1;
  800a09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a0c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a0f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a16:	e9 4e ff ff ff       	jmp    800969 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a1b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a1e:	e9 46 ff ff ff       	jmp    800969 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a23:	8b 45 14             	mov    0x14(%ebp),%eax
  800a26:	83 c0 04             	add    $0x4,%eax
  800a29:	89 45 14             	mov    %eax,0x14(%ebp)
  800a2c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a2f:	83 e8 04             	sub    $0x4,%eax
  800a32:	8b 00                	mov    (%eax),%eax
  800a34:	83 ec 08             	sub    $0x8,%esp
  800a37:	ff 75 0c             	pushl  0xc(%ebp)
  800a3a:	50                   	push   %eax
  800a3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3e:	ff d0                	call   *%eax
  800a40:	83 c4 10             	add    $0x10,%esp
			break;
  800a43:	e9 9b 02 00 00       	jmp    800ce3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a48:	8b 45 14             	mov    0x14(%ebp),%eax
  800a4b:	83 c0 04             	add    $0x4,%eax
  800a4e:	89 45 14             	mov    %eax,0x14(%ebp)
  800a51:	8b 45 14             	mov    0x14(%ebp),%eax
  800a54:	83 e8 04             	sub    $0x4,%eax
  800a57:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a59:	85 db                	test   %ebx,%ebx
  800a5b:	79 02                	jns    800a5f <vprintfmt+0x14a>
				err = -err;
  800a5d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a5f:	83 fb 64             	cmp    $0x64,%ebx
  800a62:	7f 0b                	jg     800a6f <vprintfmt+0x15a>
  800a64:	8b 34 9d c0 30 80 00 	mov    0x8030c0(,%ebx,4),%esi
  800a6b:	85 f6                	test   %esi,%esi
  800a6d:	75 19                	jne    800a88 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a6f:	53                   	push   %ebx
  800a70:	68 65 32 80 00       	push   $0x803265
  800a75:	ff 75 0c             	pushl  0xc(%ebp)
  800a78:	ff 75 08             	pushl  0x8(%ebp)
  800a7b:	e8 70 02 00 00       	call   800cf0 <printfmt>
  800a80:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a83:	e9 5b 02 00 00       	jmp    800ce3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a88:	56                   	push   %esi
  800a89:	68 6e 32 80 00       	push   $0x80326e
  800a8e:	ff 75 0c             	pushl  0xc(%ebp)
  800a91:	ff 75 08             	pushl  0x8(%ebp)
  800a94:	e8 57 02 00 00       	call   800cf0 <printfmt>
  800a99:	83 c4 10             	add    $0x10,%esp
			break;
  800a9c:	e9 42 02 00 00       	jmp    800ce3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800aa1:	8b 45 14             	mov    0x14(%ebp),%eax
  800aa4:	83 c0 04             	add    $0x4,%eax
  800aa7:	89 45 14             	mov    %eax,0x14(%ebp)
  800aaa:	8b 45 14             	mov    0x14(%ebp),%eax
  800aad:	83 e8 04             	sub    $0x4,%eax
  800ab0:	8b 30                	mov    (%eax),%esi
  800ab2:	85 f6                	test   %esi,%esi
  800ab4:	75 05                	jne    800abb <vprintfmt+0x1a6>
				p = "(null)";
  800ab6:	be 71 32 80 00       	mov    $0x803271,%esi
			if (width > 0 && padc != '-')
  800abb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800abf:	7e 6d                	jle    800b2e <vprintfmt+0x219>
  800ac1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ac5:	74 67                	je     800b2e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ac7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aca:	83 ec 08             	sub    $0x8,%esp
  800acd:	50                   	push   %eax
  800ace:	56                   	push   %esi
  800acf:	e8 1e 03 00 00       	call   800df2 <strnlen>
  800ad4:	83 c4 10             	add    $0x10,%esp
  800ad7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800ada:	eb 16                	jmp    800af2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800adc:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ae0:	83 ec 08             	sub    $0x8,%esp
  800ae3:	ff 75 0c             	pushl  0xc(%ebp)
  800ae6:	50                   	push   %eax
  800ae7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aea:	ff d0                	call   *%eax
  800aec:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800aef:	ff 4d e4             	decl   -0x1c(%ebp)
  800af2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af6:	7f e4                	jg     800adc <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800af8:	eb 34                	jmp    800b2e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800afa:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800afe:	74 1c                	je     800b1c <vprintfmt+0x207>
  800b00:	83 fb 1f             	cmp    $0x1f,%ebx
  800b03:	7e 05                	jle    800b0a <vprintfmt+0x1f5>
  800b05:	83 fb 7e             	cmp    $0x7e,%ebx
  800b08:	7e 12                	jle    800b1c <vprintfmt+0x207>
					putch('?', putdat);
  800b0a:	83 ec 08             	sub    $0x8,%esp
  800b0d:	ff 75 0c             	pushl  0xc(%ebp)
  800b10:	6a 3f                	push   $0x3f
  800b12:	8b 45 08             	mov    0x8(%ebp),%eax
  800b15:	ff d0                	call   *%eax
  800b17:	83 c4 10             	add    $0x10,%esp
  800b1a:	eb 0f                	jmp    800b2b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b1c:	83 ec 08             	sub    $0x8,%esp
  800b1f:	ff 75 0c             	pushl  0xc(%ebp)
  800b22:	53                   	push   %ebx
  800b23:	8b 45 08             	mov    0x8(%ebp),%eax
  800b26:	ff d0                	call   *%eax
  800b28:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b2b:	ff 4d e4             	decl   -0x1c(%ebp)
  800b2e:	89 f0                	mov    %esi,%eax
  800b30:	8d 70 01             	lea    0x1(%eax),%esi
  800b33:	8a 00                	mov    (%eax),%al
  800b35:	0f be d8             	movsbl %al,%ebx
  800b38:	85 db                	test   %ebx,%ebx
  800b3a:	74 24                	je     800b60 <vprintfmt+0x24b>
  800b3c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b40:	78 b8                	js     800afa <vprintfmt+0x1e5>
  800b42:	ff 4d e0             	decl   -0x20(%ebp)
  800b45:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b49:	79 af                	jns    800afa <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b4b:	eb 13                	jmp    800b60 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b4d:	83 ec 08             	sub    $0x8,%esp
  800b50:	ff 75 0c             	pushl  0xc(%ebp)
  800b53:	6a 20                	push   $0x20
  800b55:	8b 45 08             	mov    0x8(%ebp),%eax
  800b58:	ff d0                	call   *%eax
  800b5a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b5d:	ff 4d e4             	decl   -0x1c(%ebp)
  800b60:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b64:	7f e7                	jg     800b4d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b66:	e9 78 01 00 00       	jmp    800ce3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b6b:	83 ec 08             	sub    $0x8,%esp
  800b6e:	ff 75 e8             	pushl  -0x18(%ebp)
  800b71:	8d 45 14             	lea    0x14(%ebp),%eax
  800b74:	50                   	push   %eax
  800b75:	e8 3c fd ff ff       	call   8008b6 <getint>
  800b7a:	83 c4 10             	add    $0x10,%esp
  800b7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b80:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b86:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b89:	85 d2                	test   %edx,%edx
  800b8b:	79 23                	jns    800bb0 <vprintfmt+0x29b>
				putch('-', putdat);
  800b8d:	83 ec 08             	sub    $0x8,%esp
  800b90:	ff 75 0c             	pushl  0xc(%ebp)
  800b93:	6a 2d                	push   $0x2d
  800b95:	8b 45 08             	mov    0x8(%ebp),%eax
  800b98:	ff d0                	call   *%eax
  800b9a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ba0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ba3:	f7 d8                	neg    %eax
  800ba5:	83 d2 00             	adc    $0x0,%edx
  800ba8:	f7 da                	neg    %edx
  800baa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bad:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800bb0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bb7:	e9 bc 00 00 00       	jmp    800c78 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800bbc:	83 ec 08             	sub    $0x8,%esp
  800bbf:	ff 75 e8             	pushl  -0x18(%ebp)
  800bc2:	8d 45 14             	lea    0x14(%ebp),%eax
  800bc5:	50                   	push   %eax
  800bc6:	e8 84 fc ff ff       	call   80084f <getuint>
  800bcb:	83 c4 10             	add    $0x10,%esp
  800bce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800bd4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bdb:	e9 98 00 00 00       	jmp    800c78 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800be0:	83 ec 08             	sub    $0x8,%esp
  800be3:	ff 75 0c             	pushl  0xc(%ebp)
  800be6:	6a 58                	push   $0x58
  800be8:	8b 45 08             	mov    0x8(%ebp),%eax
  800beb:	ff d0                	call   *%eax
  800bed:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bf0:	83 ec 08             	sub    $0x8,%esp
  800bf3:	ff 75 0c             	pushl  0xc(%ebp)
  800bf6:	6a 58                	push   $0x58
  800bf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfb:	ff d0                	call   *%eax
  800bfd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c00:	83 ec 08             	sub    $0x8,%esp
  800c03:	ff 75 0c             	pushl  0xc(%ebp)
  800c06:	6a 58                	push   $0x58
  800c08:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0b:	ff d0                	call   *%eax
  800c0d:	83 c4 10             	add    $0x10,%esp
			break;
  800c10:	e9 ce 00 00 00       	jmp    800ce3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c15:	83 ec 08             	sub    $0x8,%esp
  800c18:	ff 75 0c             	pushl  0xc(%ebp)
  800c1b:	6a 30                	push   $0x30
  800c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c20:	ff d0                	call   *%eax
  800c22:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c25:	83 ec 08             	sub    $0x8,%esp
  800c28:	ff 75 0c             	pushl  0xc(%ebp)
  800c2b:	6a 78                	push   $0x78
  800c2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c30:	ff d0                	call   *%eax
  800c32:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c35:	8b 45 14             	mov    0x14(%ebp),%eax
  800c38:	83 c0 04             	add    $0x4,%eax
  800c3b:	89 45 14             	mov    %eax,0x14(%ebp)
  800c3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800c41:	83 e8 04             	sub    $0x4,%eax
  800c44:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c46:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c49:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c50:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c57:	eb 1f                	jmp    800c78 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c59:	83 ec 08             	sub    $0x8,%esp
  800c5c:	ff 75 e8             	pushl  -0x18(%ebp)
  800c5f:	8d 45 14             	lea    0x14(%ebp),%eax
  800c62:	50                   	push   %eax
  800c63:	e8 e7 fb ff ff       	call   80084f <getuint>
  800c68:	83 c4 10             	add    $0x10,%esp
  800c6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c71:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c78:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c7f:	83 ec 04             	sub    $0x4,%esp
  800c82:	52                   	push   %edx
  800c83:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c86:	50                   	push   %eax
  800c87:	ff 75 f4             	pushl  -0xc(%ebp)
  800c8a:	ff 75 f0             	pushl  -0x10(%ebp)
  800c8d:	ff 75 0c             	pushl  0xc(%ebp)
  800c90:	ff 75 08             	pushl  0x8(%ebp)
  800c93:	e8 00 fb ff ff       	call   800798 <printnum>
  800c98:	83 c4 20             	add    $0x20,%esp
			break;
  800c9b:	eb 46                	jmp    800ce3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c9d:	83 ec 08             	sub    $0x8,%esp
  800ca0:	ff 75 0c             	pushl  0xc(%ebp)
  800ca3:	53                   	push   %ebx
  800ca4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca7:	ff d0                	call   *%eax
  800ca9:	83 c4 10             	add    $0x10,%esp
			break;
  800cac:	eb 35                	jmp    800ce3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800cae:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800cb5:	eb 2c                	jmp    800ce3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800cb7:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800cbe:	eb 23                	jmp    800ce3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800cc0:	83 ec 08             	sub    $0x8,%esp
  800cc3:	ff 75 0c             	pushl  0xc(%ebp)
  800cc6:	6a 25                	push   $0x25
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccb:	ff d0                	call   *%eax
  800ccd:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800cd0:	ff 4d 10             	decl   0x10(%ebp)
  800cd3:	eb 03                	jmp    800cd8 <vprintfmt+0x3c3>
  800cd5:	ff 4d 10             	decl   0x10(%ebp)
  800cd8:	8b 45 10             	mov    0x10(%ebp),%eax
  800cdb:	48                   	dec    %eax
  800cdc:	8a 00                	mov    (%eax),%al
  800cde:	3c 25                	cmp    $0x25,%al
  800ce0:	75 f3                	jne    800cd5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ce2:	90                   	nop
		}
	}
  800ce3:	e9 35 fc ff ff       	jmp    80091d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ce8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ce9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800cec:	5b                   	pop    %ebx
  800ced:	5e                   	pop    %esi
  800cee:	5d                   	pop    %ebp
  800cef:	c3                   	ret    

00800cf0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cf0:	55                   	push   %ebp
  800cf1:	89 e5                	mov    %esp,%ebp
  800cf3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cf6:	8d 45 10             	lea    0x10(%ebp),%eax
  800cf9:	83 c0 04             	add    $0x4,%eax
  800cfc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cff:	8b 45 10             	mov    0x10(%ebp),%eax
  800d02:	ff 75 f4             	pushl  -0xc(%ebp)
  800d05:	50                   	push   %eax
  800d06:	ff 75 0c             	pushl  0xc(%ebp)
  800d09:	ff 75 08             	pushl  0x8(%ebp)
  800d0c:	e8 04 fc ff ff       	call   800915 <vprintfmt>
  800d11:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d14:	90                   	nop
  800d15:	c9                   	leave  
  800d16:	c3                   	ret    

00800d17 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d17:	55                   	push   %ebp
  800d18:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1d:	8b 40 08             	mov    0x8(%eax),%eax
  800d20:	8d 50 01             	lea    0x1(%eax),%edx
  800d23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d26:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d2c:	8b 10                	mov    (%eax),%edx
  800d2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d31:	8b 40 04             	mov    0x4(%eax),%eax
  800d34:	39 c2                	cmp    %eax,%edx
  800d36:	73 12                	jae    800d4a <sprintputch+0x33>
		*b->buf++ = ch;
  800d38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d3b:	8b 00                	mov    (%eax),%eax
  800d3d:	8d 48 01             	lea    0x1(%eax),%ecx
  800d40:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d43:	89 0a                	mov    %ecx,(%edx)
  800d45:	8b 55 08             	mov    0x8(%ebp),%edx
  800d48:	88 10                	mov    %dl,(%eax)
}
  800d4a:	90                   	nop
  800d4b:	5d                   	pop    %ebp
  800d4c:	c3                   	ret    

00800d4d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d4d:	55                   	push   %ebp
  800d4e:	89 e5                	mov    %esp,%ebp
  800d50:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d53:	8b 45 08             	mov    0x8(%ebp),%eax
  800d56:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d5c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d62:	01 d0                	add    %edx,%eax
  800d64:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d67:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d6e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d72:	74 06                	je     800d7a <vsnprintf+0x2d>
  800d74:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d78:	7f 07                	jg     800d81 <vsnprintf+0x34>
		return -E_INVAL;
  800d7a:	b8 03 00 00 00       	mov    $0x3,%eax
  800d7f:	eb 20                	jmp    800da1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d81:	ff 75 14             	pushl  0x14(%ebp)
  800d84:	ff 75 10             	pushl  0x10(%ebp)
  800d87:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d8a:	50                   	push   %eax
  800d8b:	68 17 0d 80 00       	push   $0x800d17
  800d90:	e8 80 fb ff ff       	call   800915 <vprintfmt>
  800d95:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d9b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800da1:	c9                   	leave  
  800da2:	c3                   	ret    

00800da3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800da3:	55                   	push   %ebp
  800da4:	89 e5                	mov    %esp,%ebp
  800da6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800da9:	8d 45 10             	lea    0x10(%ebp),%eax
  800dac:	83 c0 04             	add    $0x4,%eax
  800daf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800db2:	8b 45 10             	mov    0x10(%ebp),%eax
  800db5:	ff 75 f4             	pushl  -0xc(%ebp)
  800db8:	50                   	push   %eax
  800db9:	ff 75 0c             	pushl  0xc(%ebp)
  800dbc:	ff 75 08             	pushl  0x8(%ebp)
  800dbf:	e8 89 ff ff ff       	call   800d4d <vsnprintf>
  800dc4:	83 c4 10             	add    $0x10,%esp
  800dc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800dca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dcd:	c9                   	leave  
  800dce:	c3                   	ret    

00800dcf <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800dcf:	55                   	push   %ebp
  800dd0:	89 e5                	mov    %esp,%ebp
  800dd2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800dd5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ddc:	eb 06                	jmp    800de4 <strlen+0x15>
		n++;
  800dde:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800de1:	ff 45 08             	incl   0x8(%ebp)
  800de4:	8b 45 08             	mov    0x8(%ebp),%eax
  800de7:	8a 00                	mov    (%eax),%al
  800de9:	84 c0                	test   %al,%al
  800deb:	75 f1                	jne    800dde <strlen+0xf>
		n++;
	return n;
  800ded:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800df0:	c9                   	leave  
  800df1:	c3                   	ret    

00800df2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800df2:	55                   	push   %ebp
  800df3:	89 e5                	mov    %esp,%ebp
  800df5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800df8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dff:	eb 09                	jmp    800e0a <strnlen+0x18>
		n++;
  800e01:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e04:	ff 45 08             	incl   0x8(%ebp)
  800e07:	ff 4d 0c             	decl   0xc(%ebp)
  800e0a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e0e:	74 09                	je     800e19 <strnlen+0x27>
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	8a 00                	mov    (%eax),%al
  800e15:	84 c0                	test   %al,%al
  800e17:	75 e8                	jne    800e01 <strnlen+0xf>
		n++;
	return n;
  800e19:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e1c:	c9                   	leave  
  800e1d:	c3                   	ret    

00800e1e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e1e:	55                   	push   %ebp
  800e1f:	89 e5                	mov    %esp,%ebp
  800e21:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e24:	8b 45 08             	mov    0x8(%ebp),%eax
  800e27:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e2a:	90                   	nop
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	8d 50 01             	lea    0x1(%eax),%edx
  800e31:	89 55 08             	mov    %edx,0x8(%ebp)
  800e34:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e37:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e3a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e3d:	8a 12                	mov    (%edx),%dl
  800e3f:	88 10                	mov    %dl,(%eax)
  800e41:	8a 00                	mov    (%eax),%al
  800e43:	84 c0                	test   %al,%al
  800e45:	75 e4                	jne    800e2b <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e47:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e4a:	c9                   	leave  
  800e4b:	c3                   	ret    

00800e4c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e4c:	55                   	push   %ebp
  800e4d:	89 e5                	mov    %esp,%ebp
  800e4f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e58:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e5f:	eb 1f                	jmp    800e80 <strncpy+0x34>
		*dst++ = *src;
  800e61:	8b 45 08             	mov    0x8(%ebp),%eax
  800e64:	8d 50 01             	lea    0x1(%eax),%edx
  800e67:	89 55 08             	mov    %edx,0x8(%ebp)
  800e6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e6d:	8a 12                	mov    (%edx),%dl
  800e6f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e74:	8a 00                	mov    (%eax),%al
  800e76:	84 c0                	test   %al,%al
  800e78:	74 03                	je     800e7d <strncpy+0x31>
			src++;
  800e7a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e7d:	ff 45 fc             	incl   -0x4(%ebp)
  800e80:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e83:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e86:	72 d9                	jb     800e61 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e88:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e8b:	c9                   	leave  
  800e8c:	c3                   	ret    

00800e8d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e8d:	55                   	push   %ebp
  800e8e:	89 e5                	mov    %esp,%ebp
  800e90:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e99:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e9d:	74 30                	je     800ecf <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e9f:	eb 16                	jmp    800eb7 <strlcpy+0x2a>
			*dst++ = *src++;
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	8d 50 01             	lea    0x1(%eax),%edx
  800ea7:	89 55 08             	mov    %edx,0x8(%ebp)
  800eaa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ead:	8d 4a 01             	lea    0x1(%edx),%ecx
  800eb0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800eb3:	8a 12                	mov    (%edx),%dl
  800eb5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800eb7:	ff 4d 10             	decl   0x10(%ebp)
  800eba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ebe:	74 09                	je     800ec9 <strlcpy+0x3c>
  800ec0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec3:	8a 00                	mov    (%eax),%al
  800ec5:	84 c0                	test   %al,%al
  800ec7:	75 d8                	jne    800ea1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800ec9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecc:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ecf:	8b 55 08             	mov    0x8(%ebp),%edx
  800ed2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ed5:	29 c2                	sub    %eax,%edx
  800ed7:	89 d0                	mov    %edx,%eax
}
  800ed9:	c9                   	leave  
  800eda:	c3                   	ret    

00800edb <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800edb:	55                   	push   %ebp
  800edc:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ede:	eb 06                	jmp    800ee6 <strcmp+0xb>
		p++, q++;
  800ee0:	ff 45 08             	incl   0x8(%ebp)
  800ee3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee9:	8a 00                	mov    (%eax),%al
  800eeb:	84 c0                	test   %al,%al
  800eed:	74 0e                	je     800efd <strcmp+0x22>
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	8a 10                	mov    (%eax),%dl
  800ef4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef7:	8a 00                	mov    (%eax),%al
  800ef9:	38 c2                	cmp    %al,%dl
  800efb:	74 e3                	je     800ee0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8a 00                	mov    (%eax),%al
  800f02:	0f b6 d0             	movzbl %al,%edx
  800f05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f08:	8a 00                	mov    (%eax),%al
  800f0a:	0f b6 c0             	movzbl %al,%eax
  800f0d:	29 c2                	sub    %eax,%edx
  800f0f:	89 d0                	mov    %edx,%eax
}
  800f11:	5d                   	pop    %ebp
  800f12:	c3                   	ret    

00800f13 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f13:	55                   	push   %ebp
  800f14:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f16:	eb 09                	jmp    800f21 <strncmp+0xe>
		n--, p++, q++;
  800f18:	ff 4d 10             	decl   0x10(%ebp)
  800f1b:	ff 45 08             	incl   0x8(%ebp)
  800f1e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f21:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f25:	74 17                	je     800f3e <strncmp+0x2b>
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	8a 00                	mov    (%eax),%al
  800f2c:	84 c0                	test   %al,%al
  800f2e:	74 0e                	je     800f3e <strncmp+0x2b>
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8a 10                	mov    (%eax),%dl
  800f35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f38:	8a 00                	mov    (%eax),%al
  800f3a:	38 c2                	cmp    %al,%dl
  800f3c:	74 da                	je     800f18 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f3e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f42:	75 07                	jne    800f4b <strncmp+0x38>
		return 0;
  800f44:	b8 00 00 00 00       	mov    $0x0,%eax
  800f49:	eb 14                	jmp    800f5f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	8a 00                	mov    (%eax),%al
  800f50:	0f b6 d0             	movzbl %al,%edx
  800f53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f56:	8a 00                	mov    (%eax),%al
  800f58:	0f b6 c0             	movzbl %al,%eax
  800f5b:	29 c2                	sub    %eax,%edx
  800f5d:	89 d0                	mov    %edx,%eax
}
  800f5f:	5d                   	pop    %ebp
  800f60:	c3                   	ret    

00800f61 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f61:	55                   	push   %ebp
  800f62:	89 e5                	mov    %esp,%ebp
  800f64:	83 ec 04             	sub    $0x4,%esp
  800f67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f6d:	eb 12                	jmp    800f81 <strchr+0x20>
		if (*s == c)
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	8a 00                	mov    (%eax),%al
  800f74:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f77:	75 05                	jne    800f7e <strchr+0x1d>
			return (char *) s;
  800f79:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7c:	eb 11                	jmp    800f8f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f7e:	ff 45 08             	incl   0x8(%ebp)
  800f81:	8b 45 08             	mov    0x8(%ebp),%eax
  800f84:	8a 00                	mov    (%eax),%al
  800f86:	84 c0                	test   %al,%al
  800f88:	75 e5                	jne    800f6f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f8a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f8f:	c9                   	leave  
  800f90:	c3                   	ret    

00800f91 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f91:	55                   	push   %ebp
  800f92:	89 e5                	mov    %esp,%ebp
  800f94:	83 ec 04             	sub    $0x4,%esp
  800f97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f9d:	eb 0d                	jmp    800fac <strfind+0x1b>
		if (*s == c)
  800f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa2:	8a 00                	mov    (%eax),%al
  800fa4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fa7:	74 0e                	je     800fb7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fa9:	ff 45 08             	incl   0x8(%ebp)
  800fac:	8b 45 08             	mov    0x8(%ebp),%eax
  800faf:	8a 00                	mov    (%eax),%al
  800fb1:	84 c0                	test   %al,%al
  800fb3:	75 ea                	jne    800f9f <strfind+0xe>
  800fb5:	eb 01                	jmp    800fb8 <strfind+0x27>
		if (*s == c)
			break;
  800fb7:	90                   	nop
	return (char *) s;
  800fb8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fbb:	c9                   	leave  
  800fbc:	c3                   	ret    

00800fbd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fbd:	55                   	push   %ebp
  800fbe:	89 e5                	mov    %esp,%ebp
  800fc0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fc9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fcd:	76 63                	jbe    801032 <memset+0x75>
		uint64 data_block = c;
  800fcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd2:	99                   	cltd   
  800fd3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fd6:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fdc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fdf:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fe3:	c1 e0 08             	shl    $0x8,%eax
  800fe6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fe9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ff6:	c1 e0 10             	shl    $0x10,%eax
  800ff9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ffc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801002:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801005:	89 c2                	mov    %eax,%edx
  801007:	b8 00 00 00 00       	mov    $0x0,%eax
  80100c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80100f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801012:	eb 18                	jmp    80102c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801014:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801017:	8d 41 08             	lea    0x8(%ecx),%eax
  80101a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80101d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801020:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801023:	89 01                	mov    %eax,(%ecx)
  801025:	89 51 04             	mov    %edx,0x4(%ecx)
  801028:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80102c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801030:	77 e2                	ja     801014 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801032:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801036:	74 23                	je     80105b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801038:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80103b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80103e:	eb 0e                	jmp    80104e <memset+0x91>
			*p8++ = (uint8)c;
  801040:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801043:	8d 50 01             	lea    0x1(%eax),%edx
  801046:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801049:	8b 55 0c             	mov    0xc(%ebp),%edx
  80104c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80104e:	8b 45 10             	mov    0x10(%ebp),%eax
  801051:	8d 50 ff             	lea    -0x1(%eax),%edx
  801054:	89 55 10             	mov    %edx,0x10(%ebp)
  801057:	85 c0                	test   %eax,%eax
  801059:	75 e5                	jne    801040 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80105b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105e:	c9                   	leave  
  80105f:	c3                   	ret    

00801060 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801060:	55                   	push   %ebp
  801061:	89 e5                	mov    %esp,%ebp
  801063:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801066:	8b 45 0c             	mov    0xc(%ebp),%eax
  801069:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80106c:	8b 45 08             	mov    0x8(%ebp),%eax
  80106f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801072:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801076:	76 24                	jbe    80109c <memcpy+0x3c>
		while(n >= 8){
  801078:	eb 1c                	jmp    801096 <memcpy+0x36>
			*d64 = *s64;
  80107a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80107d:	8b 50 04             	mov    0x4(%eax),%edx
  801080:	8b 00                	mov    (%eax),%eax
  801082:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801085:	89 01                	mov    %eax,(%ecx)
  801087:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80108a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80108e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801092:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801096:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80109a:	77 de                	ja     80107a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80109c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010a0:	74 31                	je     8010d3 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010ae:	eb 16                	jmp    8010c6 <memcpy+0x66>
			*d8++ = *s8++;
  8010b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b3:	8d 50 01             	lea    0x1(%eax),%edx
  8010b6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010bc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010bf:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010c2:	8a 12                	mov    (%edx),%dl
  8010c4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010cc:	89 55 10             	mov    %edx,0x10(%ebp)
  8010cf:	85 c0                	test   %eax,%eax
  8010d1:	75 dd                	jne    8010b0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010d3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d6:	c9                   	leave  
  8010d7:	c3                   	ret    

008010d8 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010d8:	55                   	push   %ebp
  8010d9:	89 e5                	mov    %esp,%ebp
  8010db:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ed:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010f0:	73 50                	jae    801142 <memmove+0x6a>
  8010f2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f8:	01 d0                	add    %edx,%eax
  8010fa:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010fd:	76 43                	jbe    801142 <memmove+0x6a>
		s += n;
  8010ff:	8b 45 10             	mov    0x10(%ebp),%eax
  801102:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801105:	8b 45 10             	mov    0x10(%ebp),%eax
  801108:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80110b:	eb 10                	jmp    80111d <memmove+0x45>
			*--d = *--s;
  80110d:	ff 4d f8             	decl   -0x8(%ebp)
  801110:	ff 4d fc             	decl   -0x4(%ebp)
  801113:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801116:	8a 10                	mov    (%eax),%dl
  801118:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80111b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80111d:	8b 45 10             	mov    0x10(%ebp),%eax
  801120:	8d 50 ff             	lea    -0x1(%eax),%edx
  801123:	89 55 10             	mov    %edx,0x10(%ebp)
  801126:	85 c0                	test   %eax,%eax
  801128:	75 e3                	jne    80110d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80112a:	eb 23                	jmp    80114f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80112c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80112f:	8d 50 01             	lea    0x1(%eax),%edx
  801132:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801135:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801138:	8d 4a 01             	lea    0x1(%edx),%ecx
  80113b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80113e:	8a 12                	mov    (%edx),%dl
  801140:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801142:	8b 45 10             	mov    0x10(%ebp),%eax
  801145:	8d 50 ff             	lea    -0x1(%eax),%edx
  801148:	89 55 10             	mov    %edx,0x10(%ebp)
  80114b:	85 c0                	test   %eax,%eax
  80114d:	75 dd                	jne    80112c <memmove+0x54>
			*d++ = *s++;

	return dst;
  80114f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801152:	c9                   	leave  
  801153:	c3                   	ret    

00801154 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801154:	55                   	push   %ebp
  801155:	89 e5                	mov    %esp,%ebp
  801157:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80115a:	8b 45 08             	mov    0x8(%ebp),%eax
  80115d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801160:	8b 45 0c             	mov    0xc(%ebp),%eax
  801163:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801166:	eb 2a                	jmp    801192 <memcmp+0x3e>
		if (*s1 != *s2)
  801168:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80116b:	8a 10                	mov    (%eax),%dl
  80116d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801170:	8a 00                	mov    (%eax),%al
  801172:	38 c2                	cmp    %al,%dl
  801174:	74 16                	je     80118c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801176:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801179:	8a 00                	mov    (%eax),%al
  80117b:	0f b6 d0             	movzbl %al,%edx
  80117e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801181:	8a 00                	mov    (%eax),%al
  801183:	0f b6 c0             	movzbl %al,%eax
  801186:	29 c2                	sub    %eax,%edx
  801188:	89 d0                	mov    %edx,%eax
  80118a:	eb 18                	jmp    8011a4 <memcmp+0x50>
		s1++, s2++;
  80118c:	ff 45 fc             	incl   -0x4(%ebp)
  80118f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801192:	8b 45 10             	mov    0x10(%ebp),%eax
  801195:	8d 50 ff             	lea    -0x1(%eax),%edx
  801198:	89 55 10             	mov    %edx,0x10(%ebp)
  80119b:	85 c0                	test   %eax,%eax
  80119d:	75 c9                	jne    801168 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80119f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011a4:	c9                   	leave  
  8011a5:	c3                   	ret    

008011a6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011a6:	55                   	push   %ebp
  8011a7:	89 e5                	mov    %esp,%ebp
  8011a9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8011af:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b2:	01 d0                	add    %edx,%eax
  8011b4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011b7:	eb 15                	jmp    8011ce <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	8a 00                	mov    (%eax),%al
  8011be:	0f b6 d0             	movzbl %al,%edx
  8011c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c4:	0f b6 c0             	movzbl %al,%eax
  8011c7:	39 c2                	cmp    %eax,%edx
  8011c9:	74 0d                	je     8011d8 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011cb:	ff 45 08             	incl   0x8(%ebp)
  8011ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011d4:	72 e3                	jb     8011b9 <memfind+0x13>
  8011d6:	eb 01                	jmp    8011d9 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011d8:	90                   	nop
	return (void *) s;
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011dc:	c9                   	leave  
  8011dd:	c3                   	ret    

008011de <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011de:	55                   	push   %ebp
  8011df:	89 e5                	mov    %esp,%ebp
  8011e1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011eb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011f2:	eb 03                	jmp    8011f7 <strtol+0x19>
		s++;
  8011f4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fa:	8a 00                	mov    (%eax),%al
  8011fc:	3c 20                	cmp    $0x20,%al
  8011fe:	74 f4                	je     8011f4 <strtol+0x16>
  801200:	8b 45 08             	mov    0x8(%ebp),%eax
  801203:	8a 00                	mov    (%eax),%al
  801205:	3c 09                	cmp    $0x9,%al
  801207:	74 eb                	je     8011f4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801209:	8b 45 08             	mov    0x8(%ebp),%eax
  80120c:	8a 00                	mov    (%eax),%al
  80120e:	3c 2b                	cmp    $0x2b,%al
  801210:	75 05                	jne    801217 <strtol+0x39>
		s++;
  801212:	ff 45 08             	incl   0x8(%ebp)
  801215:	eb 13                	jmp    80122a <strtol+0x4c>
	else if (*s == '-')
  801217:	8b 45 08             	mov    0x8(%ebp),%eax
  80121a:	8a 00                	mov    (%eax),%al
  80121c:	3c 2d                	cmp    $0x2d,%al
  80121e:	75 0a                	jne    80122a <strtol+0x4c>
		s++, neg = 1;
  801220:	ff 45 08             	incl   0x8(%ebp)
  801223:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80122a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80122e:	74 06                	je     801236 <strtol+0x58>
  801230:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801234:	75 20                	jne    801256 <strtol+0x78>
  801236:	8b 45 08             	mov    0x8(%ebp),%eax
  801239:	8a 00                	mov    (%eax),%al
  80123b:	3c 30                	cmp    $0x30,%al
  80123d:	75 17                	jne    801256 <strtol+0x78>
  80123f:	8b 45 08             	mov    0x8(%ebp),%eax
  801242:	40                   	inc    %eax
  801243:	8a 00                	mov    (%eax),%al
  801245:	3c 78                	cmp    $0x78,%al
  801247:	75 0d                	jne    801256 <strtol+0x78>
		s += 2, base = 16;
  801249:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80124d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801254:	eb 28                	jmp    80127e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801256:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80125a:	75 15                	jne    801271 <strtol+0x93>
  80125c:	8b 45 08             	mov    0x8(%ebp),%eax
  80125f:	8a 00                	mov    (%eax),%al
  801261:	3c 30                	cmp    $0x30,%al
  801263:	75 0c                	jne    801271 <strtol+0x93>
		s++, base = 8;
  801265:	ff 45 08             	incl   0x8(%ebp)
  801268:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80126f:	eb 0d                	jmp    80127e <strtol+0xa0>
	else if (base == 0)
  801271:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801275:	75 07                	jne    80127e <strtol+0xa0>
		base = 10;
  801277:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80127e:	8b 45 08             	mov    0x8(%ebp),%eax
  801281:	8a 00                	mov    (%eax),%al
  801283:	3c 2f                	cmp    $0x2f,%al
  801285:	7e 19                	jle    8012a0 <strtol+0xc2>
  801287:	8b 45 08             	mov    0x8(%ebp),%eax
  80128a:	8a 00                	mov    (%eax),%al
  80128c:	3c 39                	cmp    $0x39,%al
  80128e:	7f 10                	jg     8012a0 <strtol+0xc2>
			dig = *s - '0';
  801290:	8b 45 08             	mov    0x8(%ebp),%eax
  801293:	8a 00                	mov    (%eax),%al
  801295:	0f be c0             	movsbl %al,%eax
  801298:	83 e8 30             	sub    $0x30,%eax
  80129b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80129e:	eb 42                	jmp    8012e2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a3:	8a 00                	mov    (%eax),%al
  8012a5:	3c 60                	cmp    $0x60,%al
  8012a7:	7e 19                	jle    8012c2 <strtol+0xe4>
  8012a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ac:	8a 00                	mov    (%eax),%al
  8012ae:	3c 7a                	cmp    $0x7a,%al
  8012b0:	7f 10                	jg     8012c2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b5:	8a 00                	mov    (%eax),%al
  8012b7:	0f be c0             	movsbl %al,%eax
  8012ba:	83 e8 57             	sub    $0x57,%eax
  8012bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c0:	eb 20                	jmp    8012e2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c5:	8a 00                	mov    (%eax),%al
  8012c7:	3c 40                	cmp    $0x40,%al
  8012c9:	7e 39                	jle    801304 <strtol+0x126>
  8012cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ce:	8a 00                	mov    (%eax),%al
  8012d0:	3c 5a                	cmp    $0x5a,%al
  8012d2:	7f 30                	jg     801304 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d7:	8a 00                	mov    (%eax),%al
  8012d9:	0f be c0             	movsbl %al,%eax
  8012dc:	83 e8 37             	sub    $0x37,%eax
  8012df:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012e5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012e8:	7d 19                	jge    801303 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012ea:	ff 45 08             	incl   0x8(%ebp)
  8012ed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012f0:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012f4:	89 c2                	mov    %eax,%edx
  8012f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012f9:	01 d0                	add    %edx,%eax
  8012fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012fe:	e9 7b ff ff ff       	jmp    80127e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801303:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801304:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801308:	74 08                	je     801312 <strtol+0x134>
		*endptr = (char *) s;
  80130a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130d:	8b 55 08             	mov    0x8(%ebp),%edx
  801310:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801312:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801316:	74 07                	je     80131f <strtol+0x141>
  801318:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80131b:	f7 d8                	neg    %eax
  80131d:	eb 03                	jmp    801322 <strtol+0x144>
  80131f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801322:	c9                   	leave  
  801323:	c3                   	ret    

00801324 <ltostr>:

void
ltostr(long value, char *str)
{
  801324:	55                   	push   %ebp
  801325:	89 e5                	mov    %esp,%ebp
  801327:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80132a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801331:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801338:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80133c:	79 13                	jns    801351 <ltostr+0x2d>
	{
		neg = 1;
  80133e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801345:	8b 45 0c             	mov    0xc(%ebp),%eax
  801348:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80134b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80134e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801351:	8b 45 08             	mov    0x8(%ebp),%eax
  801354:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801359:	99                   	cltd   
  80135a:	f7 f9                	idiv   %ecx
  80135c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80135f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801362:	8d 50 01             	lea    0x1(%eax),%edx
  801365:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801368:	89 c2                	mov    %eax,%edx
  80136a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136d:	01 d0                	add    %edx,%eax
  80136f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801372:	83 c2 30             	add    $0x30,%edx
  801375:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801377:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80137a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80137f:	f7 e9                	imul   %ecx
  801381:	c1 fa 02             	sar    $0x2,%edx
  801384:	89 c8                	mov    %ecx,%eax
  801386:	c1 f8 1f             	sar    $0x1f,%eax
  801389:	29 c2                	sub    %eax,%edx
  80138b:	89 d0                	mov    %edx,%eax
  80138d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801390:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801394:	75 bb                	jne    801351 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801396:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80139d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013a0:	48                   	dec    %eax
  8013a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013a4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013a8:	74 3d                	je     8013e7 <ltostr+0xc3>
		start = 1 ;
  8013aa:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013b1:	eb 34                	jmp    8013e7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b9:	01 d0                	add    %edx,%eax
  8013bb:	8a 00                	mov    (%eax),%al
  8013bd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c6:	01 c2                	add    %eax,%edx
  8013c8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ce:	01 c8                	add    %ecx,%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013d4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013da:	01 c2                	add    %eax,%edx
  8013dc:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013df:	88 02                	mov    %al,(%edx)
		start++ ;
  8013e1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013e4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013ed:	7c c4                	jl     8013b3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013ef:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f5:	01 d0                	add    %edx,%eax
  8013f7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013fa:	90                   	nop
  8013fb:	c9                   	leave  
  8013fc:	c3                   	ret    

008013fd <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013fd:	55                   	push   %ebp
  8013fe:	89 e5                	mov    %esp,%ebp
  801400:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801403:	ff 75 08             	pushl  0x8(%ebp)
  801406:	e8 c4 f9 ff ff       	call   800dcf <strlen>
  80140b:	83 c4 04             	add    $0x4,%esp
  80140e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801411:	ff 75 0c             	pushl  0xc(%ebp)
  801414:	e8 b6 f9 ff ff       	call   800dcf <strlen>
  801419:	83 c4 04             	add    $0x4,%esp
  80141c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80141f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801426:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80142d:	eb 17                	jmp    801446 <strcconcat+0x49>
		final[s] = str1[s] ;
  80142f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801432:	8b 45 10             	mov    0x10(%ebp),%eax
  801435:	01 c2                	add    %eax,%edx
  801437:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80143a:	8b 45 08             	mov    0x8(%ebp),%eax
  80143d:	01 c8                	add    %ecx,%eax
  80143f:	8a 00                	mov    (%eax),%al
  801441:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801443:	ff 45 fc             	incl   -0x4(%ebp)
  801446:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801449:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80144c:	7c e1                	jl     80142f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80144e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801455:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80145c:	eb 1f                	jmp    80147d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80145e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801461:	8d 50 01             	lea    0x1(%eax),%edx
  801464:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801467:	89 c2                	mov    %eax,%edx
  801469:	8b 45 10             	mov    0x10(%ebp),%eax
  80146c:	01 c2                	add    %eax,%edx
  80146e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801471:	8b 45 0c             	mov    0xc(%ebp),%eax
  801474:	01 c8                	add    %ecx,%eax
  801476:	8a 00                	mov    (%eax),%al
  801478:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80147a:	ff 45 f8             	incl   -0x8(%ebp)
  80147d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801480:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801483:	7c d9                	jl     80145e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801485:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801488:	8b 45 10             	mov    0x10(%ebp),%eax
  80148b:	01 d0                	add    %edx,%eax
  80148d:	c6 00 00             	movb   $0x0,(%eax)
}
  801490:	90                   	nop
  801491:	c9                   	leave  
  801492:	c3                   	ret    

00801493 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801493:	55                   	push   %ebp
  801494:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801496:	8b 45 14             	mov    0x14(%ebp),%eax
  801499:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80149f:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a2:	8b 00                	mov    (%eax),%eax
  8014a4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ae:	01 d0                	add    %edx,%eax
  8014b0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014b6:	eb 0c                	jmp    8014c4 <strsplit+0x31>
			*string++ = 0;
  8014b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bb:	8d 50 01             	lea    0x1(%eax),%edx
  8014be:	89 55 08             	mov    %edx,0x8(%ebp)
  8014c1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	84 c0                	test   %al,%al
  8014cb:	74 18                	je     8014e5 <strsplit+0x52>
  8014cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d0:	8a 00                	mov    (%eax),%al
  8014d2:	0f be c0             	movsbl %al,%eax
  8014d5:	50                   	push   %eax
  8014d6:	ff 75 0c             	pushl  0xc(%ebp)
  8014d9:	e8 83 fa ff ff       	call   800f61 <strchr>
  8014de:	83 c4 08             	add    $0x8,%esp
  8014e1:	85 c0                	test   %eax,%eax
  8014e3:	75 d3                	jne    8014b8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e8:	8a 00                	mov    (%eax),%al
  8014ea:	84 c0                	test   %al,%al
  8014ec:	74 5a                	je     801548 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f1:	8b 00                	mov    (%eax),%eax
  8014f3:	83 f8 0f             	cmp    $0xf,%eax
  8014f6:	75 07                	jne    8014ff <strsplit+0x6c>
		{
			return 0;
  8014f8:	b8 00 00 00 00       	mov    $0x0,%eax
  8014fd:	eb 66                	jmp    801565 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014ff:	8b 45 14             	mov    0x14(%ebp),%eax
  801502:	8b 00                	mov    (%eax),%eax
  801504:	8d 48 01             	lea    0x1(%eax),%ecx
  801507:	8b 55 14             	mov    0x14(%ebp),%edx
  80150a:	89 0a                	mov    %ecx,(%edx)
  80150c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801513:	8b 45 10             	mov    0x10(%ebp),%eax
  801516:	01 c2                	add    %eax,%edx
  801518:	8b 45 08             	mov    0x8(%ebp),%eax
  80151b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80151d:	eb 03                	jmp    801522 <strsplit+0x8f>
			string++;
  80151f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801522:	8b 45 08             	mov    0x8(%ebp),%eax
  801525:	8a 00                	mov    (%eax),%al
  801527:	84 c0                	test   %al,%al
  801529:	74 8b                	je     8014b6 <strsplit+0x23>
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	8a 00                	mov    (%eax),%al
  801530:	0f be c0             	movsbl %al,%eax
  801533:	50                   	push   %eax
  801534:	ff 75 0c             	pushl  0xc(%ebp)
  801537:	e8 25 fa ff ff       	call   800f61 <strchr>
  80153c:	83 c4 08             	add    $0x8,%esp
  80153f:	85 c0                	test   %eax,%eax
  801541:	74 dc                	je     80151f <strsplit+0x8c>
			string++;
	}
  801543:	e9 6e ff ff ff       	jmp    8014b6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801548:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801549:	8b 45 14             	mov    0x14(%ebp),%eax
  80154c:	8b 00                	mov    (%eax),%eax
  80154e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801555:	8b 45 10             	mov    0x10(%ebp),%eax
  801558:	01 d0                	add    %edx,%eax
  80155a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801560:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801565:	c9                   	leave  
  801566:	c3                   	ret    

00801567 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801567:	55                   	push   %ebp
  801568:	89 e5                	mov    %esp,%ebp
  80156a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80156d:	8b 45 08             	mov    0x8(%ebp),%eax
  801570:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801573:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80157a:	eb 4a                	jmp    8015c6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80157c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80157f:	8b 45 08             	mov    0x8(%ebp),%eax
  801582:	01 c2                	add    %eax,%edx
  801584:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801587:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158a:	01 c8                	add    %ecx,%eax
  80158c:	8a 00                	mov    (%eax),%al
  80158e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801590:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801593:	8b 45 0c             	mov    0xc(%ebp),%eax
  801596:	01 d0                	add    %edx,%eax
  801598:	8a 00                	mov    (%eax),%al
  80159a:	3c 40                	cmp    $0x40,%al
  80159c:	7e 25                	jle    8015c3 <str2lower+0x5c>
  80159e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a4:	01 d0                	add    %edx,%eax
  8015a6:	8a 00                	mov    (%eax),%al
  8015a8:	3c 5a                	cmp    $0x5a,%al
  8015aa:	7f 17                	jg     8015c3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015ac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015af:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b2:	01 d0                	add    %edx,%eax
  8015b4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015b7:	8b 55 08             	mov    0x8(%ebp),%edx
  8015ba:	01 ca                	add    %ecx,%edx
  8015bc:	8a 12                	mov    (%edx),%dl
  8015be:	83 c2 20             	add    $0x20,%edx
  8015c1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015c3:	ff 45 fc             	incl   -0x4(%ebp)
  8015c6:	ff 75 0c             	pushl  0xc(%ebp)
  8015c9:	e8 01 f8 ff ff       	call   800dcf <strlen>
  8015ce:	83 c4 04             	add    $0x4,%esp
  8015d1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015d4:	7f a6                	jg     80157c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015d9:	c9                   	leave  
  8015da:	c3                   	ret    

008015db <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015db:	55                   	push   %ebp
  8015dc:	89 e5                	mov    %esp,%ebp
  8015de:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015e1:	a1 08 40 80 00       	mov    0x804008,%eax
  8015e6:	85 c0                	test   %eax,%eax
  8015e8:	74 2d                	je     801617 <uheap_init+0x3c>
	{
		buddy_init();
  8015ea:	e8 e8 0c 00 00       	call   8022d7 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015ef:	e8 92 0b 00 00       	call   802186 <sys_get_uheap_strategy>
  8015f4:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8015f9:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801600:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801603:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  80160a:	00 00 80 
		__firstTimeFlag = 0;
  80160d:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801614:	00 00 00 
	}
}
  801617:	90                   	nop
  801618:	c9                   	leave  
  801619:	c3                   	ret    

0080161a <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80161a:	55                   	push   %ebp
  80161b:	89 e5                	mov    %esp,%ebp
  80161d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801620:	83 ec 0c             	sub    $0xc,%esp
  801623:	68 00 10 00 00       	push   $0x1000
  801628:	e8 52 01 00 00       	call   80177f <malloc>
  80162d:	83 c4 10             	add    $0x10,%esp
  801630:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801633:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801637:	75 0a                	jne    801643 <create_buddy_space+0x29>
			return NULL;
  801639:	b8 00 00 00 00       	mov    $0x0,%eax
  80163e:	e9 9f 00 00 00       	jmp    8016e2 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801643:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801646:	a1 20 41 80 00       	mov    0x804120,%eax
  80164b:	29 c2                	sub    %eax,%edx
  80164d:	89 d0                	mov    %edx,%eax
  80164f:	c1 e8 0c             	shr    $0xc,%eax
  801652:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801655:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801658:	01 c0                	add    %eax,%eax
  80165a:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801661:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801665:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801668:	05 00 08 00 00       	add    $0x800,%eax
  80166d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801670:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801673:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801676:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801679:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  80167d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801681:	75 14                	jne    801697 <create_buddy_space+0x7d>
  801683:	83 ec 04             	sub    $0x4,%esp
  801686:	68 e8 33 80 00       	push   $0x8033e8
  80168b:	6a 2f                	push   $0x2f
  80168d:	68 0b 34 80 00       	push   $0x80340b
  801692:	e8 91 ed ff ff       	call   800428 <_panic>
  801697:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80169d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016a0:	89 50 02             	mov    %edx,0x2(%eax)
  8016a3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016a6:	8b 40 02             	mov    0x2(%eax),%eax
  8016a9:	85 c0                	test   %eax,%eax
  8016ab:	74 0d                	je     8016ba <create_buddy_space+0xa0>
  8016ad:	a1 10 41 80 00       	mov    0x804110,%eax
  8016b2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8016b5:	89 50 06             	mov    %edx,0x6(%eax)
  8016b8:	eb 08                	jmp    8016c2 <create_buddy_space+0xa8>
  8016ba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016bd:	a3 14 41 80 00       	mov    %eax,0x804114
  8016c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016c5:	a3 10 41 80 00       	mov    %eax,0x804110
  8016ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016cd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8016d4:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8016d9:	40                   	inc    %eax
  8016da:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  8016df:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016e2:	c9                   	leave  
  8016e3:	c3                   	ret    

008016e4 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8016e4:	55                   	push   %ebp
  8016e5:	89 e5                	mov    %esp,%ebp
  8016e7:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  8016ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  8016f0:	a1 20 41 80 00       	mov    0x804120,%eax
  8016f5:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8016f8:	72 16                	jb     801710 <delete_buddy_space+0x2c>
  8016fa:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8016ff:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801702:	73 0c                	jae    801710 <delete_buddy_space+0x2c>
  801704:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801707:	25 ff 0f 00 00       	and    $0xfff,%eax
  80170c:	85 c0                	test   %eax,%eax
  80170e:	74 14                	je     801724 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801710:	ff 75 f4             	pushl  -0xc(%ebp)
  801713:	68 18 34 80 00       	push   $0x803418
  801718:	6a 3e                	push   $0x3e
  80171a:	68 0b 34 80 00       	push   $0x80340b
  80171f:	e8 04 ed ff ff       	call   800428 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801724:	a1 20 41 80 00       	mov    0x804120,%eax
  801729:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80172c:	29 c2                	sub    %eax,%edx
  80172e:	89 d0                	mov    %edx,%eax
  801730:	c1 e8 0c             	shr    $0xc,%eax
  801733:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801736:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801739:	01 c0                	add    %eax,%eax
  80173b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801742:	c1 e8 1c             	shr    $0x1c,%eax
  801745:	83 f8 02             	cmp    $0x2,%eax
  801748:	74 14                	je     80175e <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  80174a:	ff 75 f4             	pushl  -0xc(%ebp)
  80174d:	68 44 34 80 00       	push   $0x803444
  801752:	6a 41                	push   $0x41
  801754:	68 0b 34 80 00       	push   $0x80340b
  801759:	e8 ca ec ff ff       	call   800428 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  80175e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801761:	01 c0                	add    %eax,%eax
  801763:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  80176a:	01 00 00 10 
		free(va);
  80176e:	83 ec 0c             	sub    $0xc,%esp
  801771:	ff 75 08             	pushl  0x8(%ebp)
  801774:	e8 8e 02 00 00       	call   801a07 <free>
  801779:	83 c4 10             	add    $0x10,%esp
}
  80177c:	90                   	nop
  80177d:	c9                   	leave  
  80177e:	c3                   	ret    

0080177f <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80177f:	55                   	push   %ebp
  801780:	89 e5                	mov    %esp,%ebp
  801782:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801785:	e8 51 fe ff ff       	call   8015db <uheap_init>
	if (size == 0) return NULL ;
  80178a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80178e:	75 0a                	jne    80179a <malloc+0x1b>
  801790:	b8 00 00 00 00       	mov    $0x0,%eax
  801795:	e9 6b 02 00 00       	jmp    801a05 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  80179a:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  8017a1:	77 13                	ja     8017b6 <malloc+0x37>
			return alloc_block(size);
  8017a3:	83 ec 0c             	sub    $0xc,%esp
  8017a6:	ff 75 08             	pushl  0x8(%ebp)
  8017a9:	e8 e4 0b 00 00       	call   802392 <alloc_block>
  8017ae:	83 c4 10             	add    $0x10,%esp
  8017b1:	e9 4f 02 00 00       	jmp    801a05 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  8017b6:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8017bd:	76 0a                	jbe    8017c9 <malloc+0x4a>
			return NULL;
  8017bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8017c4:	e9 3c 02 00 00       	jmp    801a05 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8017c9:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8017d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8017d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017d6:	01 d0                	add    %edx,%eax
  8017d8:	48                   	dec    %eax
  8017d9:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8017dc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8017df:	ba 00 00 00 00       	mov    $0x0,%edx
  8017e4:	f7 75 d4             	divl   -0x2c(%ebp)
  8017e7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8017ea:	29 d0                	sub    %edx,%eax
  8017ec:	c1 e8 0c             	shr    $0xc,%eax
  8017ef:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8017f2:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  8017f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8017fc:	01 c0                	add    %eax,%eax
  8017fe:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801801:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801804:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80180b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80180e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801815:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80181c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801823:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80182a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801831:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801838:	eb 64                	jmp    80189e <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80183a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80183d:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801842:	01 c0                	add    %eax,%eax
  801844:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80184b:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801850:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801853:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801856:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801859:	75 0e                	jne    801869 <malloc+0xea>
			{
				exLink = cur;
  80185b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185e:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801861:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801864:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801867:	eb 3b                	jmp    8018a4 <malloc+0x125>
			}
			if (len > wLen)
  801869:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80186c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80186f:	76 12                	jbe    801883 <malloc+0x104>
			{
				wLen = len;
  801871:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801874:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801877:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  80187d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801880:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801883:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801886:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801889:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80188c:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801891:	01 c0                	add    %eax,%eax
  801893:	40                   	inc    %eax
  801894:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80189b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  80189e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8018a2:	75 96                	jne    80183a <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  8018a4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8018a8:	74 4f                	je     8018f9 <malloc+0x17a>
		{
			idx = exLink - 1;
  8018aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018ad:	48                   	dec    %eax
  8018ae:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  8018b1:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8018b5:	75 1c                	jne    8018d3 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  8018b7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018ba:	01 c0                	add    %eax,%eax
  8018bc:	40                   	inc    %eax
  8018bd:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8018c4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8018c7:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8018ce:	e9 e2 00 00 00       	jmp    8019b5 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  8018d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018d6:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8018db:	01 c0                	add    %eax,%eax
  8018dd:	8d 50 01             	lea    0x1(%eax),%edx
  8018e0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018e3:	01 c0                	add    %eax,%eax
  8018e5:	40                   	inc    %eax
  8018e6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018ed:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  8018f4:	e9 bc 00 00 00       	jmp    8019b5 <malloc+0x236>
		}
		else if (wLen > need)
  8018f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018fc:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8018ff:	76 77                	jbe    801978 <malloc+0x1f9>
		{
			idx = wLink - 1;
  801901:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801904:	48                   	dec    %eax
  801905:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801908:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80190b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80190e:	01 d0                	add    %edx,%eax
  801910:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  801913:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801916:	01 c0                	add    %eax,%eax
  801918:	89 c2                	mov    %eax,%edx
  80191a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80191d:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801920:	0d 00 00 00 30       	or     $0x30000000,%eax
  801925:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  80192c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80192f:	01 c0                	add    %eax,%eax
  801931:	8d 50 01             	lea    0x1(%eax),%edx
  801934:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801937:	01 c0                	add    %eax,%eax
  801939:	40                   	inc    %eax
  80193a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801941:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801948:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80194c:	75 12                	jne    801960 <malloc+0x1e1>
				__uhm[head] = r + 1;
  80194e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801951:	8d 50 01             	lea    0x1(%eax),%edx
  801954:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801957:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80195e:	eb 55                	jmp    8019b5 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801960:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801963:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801968:	01 c0                	add    %eax,%eax
  80196a:	40                   	inc    %eax
  80196b:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80196e:	42                   	inc    %edx
  80196f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801976:	eb 3d                	jmp    8019b5 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801978:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  80197e:	a1 20 41 80 00       	mov    0x804120,%eax
  801983:	29 c2                	sub    %eax,%edx
  801985:	89 d0                	mov    %edx,%eax
  801987:	c1 e8 0c             	shr    $0xc,%eax
  80198a:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  80198d:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801990:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801993:	01 d0                	add    %edx,%eax
  801995:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801998:	76 07                	jbe    8019a1 <malloc+0x222>
				return NULL;
  80199a:	b8 00 00 00 00       	mov    $0x0,%eax
  80199f:	eb 64                	jmp    801a05 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  8019a1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019a4:	c1 e0 0c             	shl    $0xc,%eax
  8019a7:	89 c2                	mov    %eax,%edx
  8019a9:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019ae:	01 d0                	add    %edx,%eax
  8019b0:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  8019b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019b8:	01 c0                	add    %eax,%eax
  8019ba:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8019bd:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  8019c3:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  8019ca:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019cd:	01 c0                	add    %eax,%eax
  8019cf:	40                   	inc    %eax
  8019d0:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8019d7:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  8019db:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019de:	c1 e0 0c             	shl    $0xc,%eax
  8019e1:	89 c2                	mov    %eax,%edx
  8019e3:	a1 20 41 80 00       	mov    0x804120,%eax
  8019e8:	01 d0                	add    %edx,%eax
  8019ea:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  8019ed:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019f0:	c1 e0 0c             	shl    $0xc,%eax
  8019f3:	83 ec 08             	sub    $0x8,%esp
  8019f6:	50                   	push   %eax
  8019f7:	ff 75 b8             	pushl  -0x48(%ebp)
  8019fa:	e8 bc 08 00 00       	call   8022bb <sys_allocate_user_mem>
  8019ff:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  801a02:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  801a05:	c9                   	leave  
  801a06:	c3                   	ret    

00801a07 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a07:	55                   	push   %ebp
  801a08:	89 e5                	mov    %esp,%ebp
  801a0a:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801a0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a10:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  801a13:	a1 20 41 80 00       	mov    0x804120,%eax
  801a18:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801a1b:	72 0a                	jb     801a27 <free+0x20>
  801a1d:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a22:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801a25:	72 17                	jb     801a3e <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801a27:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a2a:	68 78 34 80 00       	push   $0x803478
  801a2f:	68 a8 00 00 00       	push   $0xa8
  801a34:	68 0b 34 80 00       	push   $0x80340b
  801a39:	e8 ea e9 ff ff       	call   800428 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801a3e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a41:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801a44:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a47:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801a4c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801a4f:	a1 20 41 80 00       	mov    0x804120,%eax
  801a54:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801a57:	29 c2                	sub    %eax,%edx
  801a59:	89 d0                	mov    %edx,%eax
  801a5b:	c1 e8 0c             	shr    $0xc,%eax
  801a5e:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801a61:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a64:	01 c0                	add    %eax,%eax
  801a66:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a6d:	c1 e8 1c             	shr    $0x1c,%eax
  801a70:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  801a73:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801a77:	75 1b                	jne    801a94 <free+0x8d>
  801a79:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a7c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a7f:	74 13                	je     801a94 <free+0x8d>
		{
			free_block(virtual_address);
  801a81:	83 ec 0c             	sub    $0xc,%esp
  801a84:	ff 75 08             	pushl  0x8(%ebp)
  801a87:	e8 d5 0b 00 00       	call   802661 <free_block>
  801a8c:	83 c4 10             	add    $0x10,%esp
			return;
  801a8f:	e9 58 02 00 00       	jmp    801cec <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801a94:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801a98:	75 08                	jne    801aa2 <free+0x9b>
  801a9a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a9d:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801aa0:	74 17                	je     801ab9 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801aa2:	ff 75 d4             	pushl  -0x2c(%ebp)
  801aa5:	68 78 34 80 00       	push   $0x803478
  801aaa:	68 b4 00 00 00       	push   $0xb4
  801aaf:	68 0b 34 80 00       	push   $0x80340b
  801ab4:	e8 6f e9 ff ff       	call   800428 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801ab9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801abc:	01 c0                	add    %eax,%eax
  801abe:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ac5:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801aca:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  801acd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801ad0:	c1 e0 0c             	shl    $0xc,%eax
  801ad3:	83 ec 08             	sub    $0x8,%esp
  801ad6:	50                   	push   %eax
  801ad7:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ada:	e8 c0 07 00 00       	call   80229f <sys_free_user_mem>
  801adf:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801ae2:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801ae9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801aec:	01 c0                	add    %eax,%eax
  801aee:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801af1:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801af7:	a1 20 41 80 00       	mov    0x804120,%eax
  801afc:	29 c2                	sub    %eax,%edx
  801afe:	89 d0                	mov    %edx,%eax
  801b00:	c1 e8 0c             	shr    $0xc,%eax
  801b03:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801b06:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801b0d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b14:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801b17:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b1e:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801b21:	eb 21                	jmp    801b44 <free+0x13d>
		{
			pp = prv;
  801b23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b26:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801b29:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801b2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b32:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b37:	01 c0                	add    %eax,%eax
  801b39:	40                   	inc    %eax
  801b3a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b41:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801b44:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b48:	74 09                	je     801b53 <free+0x14c>
  801b4a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b4d:	48                   	dec    %eax
  801b4e:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b51:	72 d0                	jb     801b23 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801b53:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b56:	01 c0                	add    %eax,%eax
  801b58:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b5f:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801b63:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b66:	01 c0                	add    %eax,%eax
  801b68:	40                   	inc    %eax
  801b69:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b70:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801b74:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b77:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801b7a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b7d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801b80:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b83:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801b86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b89:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801b8c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b90:	74 6b                	je     801bfd <free+0x1f6>
  801b92:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b95:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801b98:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801b9b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b9e:	01 d0                	add    %edx,%eax
  801ba0:	39 c1                	cmp    %eax,%ecx
  801ba2:	75 59                	jne    801bfd <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801ba4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ba7:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bac:	01 c0                	add    %eax,%eax
  801bae:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bb5:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801bba:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801bbd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bc0:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bc5:	01 c0                	add    %eax,%eax
  801bc7:	40                   	inc    %eax
  801bc8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bcf:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801bd2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bd5:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bda:	01 c0                	add    %eax,%eax
  801bdc:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801be3:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801be7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bea:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bef:	01 c0                	add    %eax,%eax
  801bf1:	40                   	inc    %eax
  801bf2:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bf9:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801bfd:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c01:	74 44                	je     801c47 <free+0x240>
  801c03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c06:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c0b:	01 c0                	add    %eax,%eax
  801c0d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c14:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801c19:	89 c2                	mov    %eax,%edx
  801c1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c1e:	01 d0                	add    %edx,%eax
  801c20:	48                   	dec    %eax
  801c21:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801c24:	75 21                	jne    801c47 <free+0x240>
		{
			start = prv - 1;
  801c26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c29:	48                   	dec    %eax
  801c2a:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801c2d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c30:	01 c0                	add    %eax,%eax
  801c32:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c39:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801c3e:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801c41:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c44:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801c47:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c4a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c4d:	01 d0                	add    %edx,%eax
  801c4f:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801c52:	75 3e                	jne    801c92 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801c54:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c57:	01 c0                	add    %eax,%eax
  801c59:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c60:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801c64:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c67:	01 c0                	add    %eax,%eax
  801c69:	40                   	inc    %eax
  801c6a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c71:	00 00 00 00 
			link = 0;
  801c75:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801c7c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c7f:	c1 e0 0c             	shl    $0xc,%eax
  801c82:	89 c2                	mov    %eax,%edx
  801c84:	a1 20 41 80 00       	mov    0x804120,%eax
  801c89:	01 d0                	add    %edx,%eax
  801c8b:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801c90:	eb 2e                	jmp    801cc0 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801c92:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c95:	01 c0                	add    %eax,%eax
  801c97:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c9a:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801ca0:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801ca7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801caa:	01 c0                	add    %eax,%eax
  801cac:	8d 50 01             	lea    0x1(%eax),%edx
  801caf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cb2:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801cb9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cbc:	40                   	inc    %eax
  801cbd:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801cc0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801cc4:	75 0f                	jne    801cd5 <free+0x2ce>
			__uhm[head] = link;
  801cc6:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801cc9:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801ccc:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801cd3:	eb 17                	jmp    801cec <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801cd5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cd8:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801cdd:	01 c0                	add    %eax,%eax
  801cdf:	8d 50 01             	lea    0x1(%eax),%edx
  801ce2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ce5:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801cec:	c9                   	leave  
  801ced:	c3                   	ret    

00801cee <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801cee:	55                   	push   %ebp
  801cef:	89 e5                	mov    %esp,%ebp
  801cf1:	83 ec 18             	sub    $0x18,%esp
  801cf4:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf7:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cfa:	e8 dc f8 ff ff       	call   8015db <uheap_init>
	if (size == 0) return NULL ;
  801cff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d03:	75 07                	jne    801d0c <smalloc+0x1e>
  801d05:	b8 00 00 00 00       	mov    $0x0,%eax
  801d0a:	eb 17                	jmp    801d23 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801d0c:	83 ec 04             	sub    $0x4,%esp
  801d0f:	68 9c 34 80 00       	push   $0x80349c
  801d14:	68 fa 00 00 00       	push   $0xfa
  801d19:	68 0b 34 80 00       	push   $0x80340b
  801d1e:	e8 05 e7 ff ff       	call   800428 <_panic>
}
  801d23:	c9                   	leave  
  801d24:	c3                   	ret    

00801d25 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d25:	55                   	push   %ebp
  801d26:	89 e5                	mov    %esp,%ebp
  801d28:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d2b:	e8 ab f8 ff ff       	call   8015db <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801d30:	83 ec 04             	sub    $0x4,%esp
  801d33:	68 c4 34 80 00       	push   $0x8034c4
  801d38:	68 0a 01 00 00       	push   $0x10a
  801d3d:	68 0b 34 80 00       	push   $0x80340b
  801d42:	e8 e1 e6 ff ff       	call   800428 <_panic>

00801d47 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d47:	55                   	push   %ebp
  801d48:	89 e5                	mov    %esp,%ebp
  801d4a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d4d:	83 ec 04             	sub    $0x4,%esp
  801d50:	68 e8 34 80 00       	push   $0x8034e8
  801d55:	68 19 01 00 00       	push   $0x119
  801d5a:	68 0b 34 80 00       	push   $0x80340b
  801d5f:	e8 c4 e6 ff ff       	call   800428 <_panic>

00801d64 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d64:	55                   	push   %ebp
  801d65:	89 e5                	mov    %esp,%ebp
  801d67:	57                   	push   %edi
  801d68:	56                   	push   %esi
  801d69:	53                   	push   %ebx
  801d6a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d70:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d73:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d76:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d79:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d7c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d7f:	cd 30                	int    $0x30
  801d81:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d84:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d87:	83 c4 10             	add    $0x10,%esp
  801d8a:	5b                   	pop    %ebx
  801d8b:	5e                   	pop    %esi
  801d8c:	5f                   	pop    %edi
  801d8d:	5d                   	pop    %ebp
  801d8e:	c3                   	ret    

00801d8f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d8f:	55                   	push   %ebp
  801d90:	89 e5                	mov    %esp,%ebp
  801d92:	83 ec 04             	sub    $0x4,%esp
  801d95:	8b 45 10             	mov    0x10(%ebp),%eax
  801d98:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d9b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d9e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801da2:	8b 45 08             	mov    0x8(%ebp),%eax
  801da5:	6a 00                	push   $0x0
  801da7:	51                   	push   %ecx
  801da8:	52                   	push   %edx
  801da9:	ff 75 0c             	pushl  0xc(%ebp)
  801dac:	50                   	push   %eax
  801dad:	6a 00                	push   $0x0
  801daf:	e8 b0 ff ff ff       	call   801d64 <syscall>
  801db4:	83 c4 18             	add    $0x18,%esp
}
  801db7:	90                   	nop
  801db8:	c9                   	leave  
  801db9:	c3                   	ret    

00801dba <sys_cgetc>:

int
sys_cgetc(void)
{
  801dba:	55                   	push   %ebp
  801dbb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801dbd:	6a 00                	push   $0x0
  801dbf:	6a 00                	push   $0x0
  801dc1:	6a 00                	push   $0x0
  801dc3:	6a 00                	push   $0x0
  801dc5:	6a 00                	push   $0x0
  801dc7:	6a 02                	push   $0x2
  801dc9:	e8 96 ff ff ff       	call   801d64 <syscall>
  801dce:	83 c4 18             	add    $0x18,%esp
}
  801dd1:	c9                   	leave  
  801dd2:	c3                   	ret    

00801dd3 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801dd3:	55                   	push   %ebp
  801dd4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801dd6:	6a 00                	push   $0x0
  801dd8:	6a 00                	push   $0x0
  801dda:	6a 00                	push   $0x0
  801ddc:	6a 00                	push   $0x0
  801dde:	6a 00                	push   $0x0
  801de0:	6a 03                	push   $0x3
  801de2:	e8 7d ff ff ff       	call   801d64 <syscall>
  801de7:	83 c4 18             	add    $0x18,%esp
}
  801dea:	90                   	nop
  801deb:	c9                   	leave  
  801dec:	c3                   	ret    

00801ded <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801ded:	55                   	push   %ebp
  801dee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801df0:	6a 00                	push   $0x0
  801df2:	6a 00                	push   $0x0
  801df4:	6a 00                	push   $0x0
  801df6:	6a 00                	push   $0x0
  801df8:	6a 00                	push   $0x0
  801dfa:	6a 04                	push   $0x4
  801dfc:	e8 63 ff ff ff       	call   801d64 <syscall>
  801e01:	83 c4 18             	add    $0x18,%esp
}
  801e04:	90                   	nop
  801e05:	c9                   	leave  
  801e06:	c3                   	ret    

00801e07 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e07:	55                   	push   %ebp
  801e08:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	52                   	push   %edx
  801e17:	50                   	push   %eax
  801e18:	6a 08                	push   $0x8
  801e1a:	e8 45 ff ff ff       	call   801d64 <syscall>
  801e1f:	83 c4 18             	add    $0x18,%esp
}
  801e22:	c9                   	leave  
  801e23:	c3                   	ret    

00801e24 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e24:	55                   	push   %ebp
  801e25:	89 e5                	mov    %esp,%ebp
  801e27:	56                   	push   %esi
  801e28:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e29:	8b 75 18             	mov    0x18(%ebp),%esi
  801e2c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e2f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e32:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e35:	8b 45 08             	mov    0x8(%ebp),%eax
  801e38:	56                   	push   %esi
  801e39:	53                   	push   %ebx
  801e3a:	51                   	push   %ecx
  801e3b:	52                   	push   %edx
  801e3c:	50                   	push   %eax
  801e3d:	6a 09                	push   $0x9
  801e3f:	e8 20 ff ff ff       	call   801d64 <syscall>
  801e44:	83 c4 18             	add    $0x18,%esp
}
  801e47:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e4a:	5b                   	pop    %ebx
  801e4b:	5e                   	pop    %esi
  801e4c:	5d                   	pop    %ebp
  801e4d:	c3                   	ret    

00801e4e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e4e:	55                   	push   %ebp
  801e4f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e51:	6a 00                	push   $0x0
  801e53:	6a 00                	push   $0x0
  801e55:	6a 00                	push   $0x0
  801e57:	6a 00                	push   $0x0
  801e59:	ff 75 08             	pushl  0x8(%ebp)
  801e5c:	6a 0a                	push   $0xa
  801e5e:	e8 01 ff ff ff       	call   801d64 <syscall>
  801e63:	83 c4 18             	add    $0x18,%esp
}
  801e66:	c9                   	leave  
  801e67:	c3                   	ret    

00801e68 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e68:	55                   	push   %ebp
  801e69:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	ff 75 0c             	pushl  0xc(%ebp)
  801e74:	ff 75 08             	pushl  0x8(%ebp)
  801e77:	6a 0b                	push   $0xb
  801e79:	e8 e6 fe ff ff       	call   801d64 <syscall>
  801e7e:	83 c4 18             	add    $0x18,%esp
}
  801e81:	c9                   	leave  
  801e82:	c3                   	ret    

00801e83 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e83:	55                   	push   %ebp
  801e84:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 00                	push   $0x0
  801e8c:	6a 00                	push   $0x0
  801e8e:	6a 00                	push   $0x0
  801e90:	6a 0c                	push   $0xc
  801e92:	e8 cd fe ff ff       	call   801d64 <syscall>
  801e97:	83 c4 18             	add    $0x18,%esp
}
  801e9a:	c9                   	leave  
  801e9b:	c3                   	ret    

00801e9c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e9c:	55                   	push   %ebp
  801e9d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e9f:	6a 00                	push   $0x0
  801ea1:	6a 00                	push   $0x0
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 00                	push   $0x0
  801ea9:	6a 0d                	push   $0xd
  801eab:	e8 b4 fe ff ff       	call   801d64 <syscall>
  801eb0:	83 c4 18             	add    $0x18,%esp
}
  801eb3:	c9                   	leave  
  801eb4:	c3                   	ret    

00801eb5 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801eb5:	55                   	push   %ebp
  801eb6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801eb8:	6a 00                	push   $0x0
  801eba:	6a 00                	push   $0x0
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 00                	push   $0x0
  801ec0:	6a 00                	push   $0x0
  801ec2:	6a 0e                	push   $0xe
  801ec4:	e8 9b fe ff ff       	call   801d64 <syscall>
  801ec9:	83 c4 18             	add    $0x18,%esp
}
  801ecc:	c9                   	leave  
  801ecd:	c3                   	ret    

00801ece <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ece:	55                   	push   %ebp
  801ecf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ed1:	6a 00                	push   $0x0
  801ed3:	6a 00                	push   $0x0
  801ed5:	6a 00                	push   $0x0
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 0f                	push   $0xf
  801edd:	e8 82 fe ff ff       	call   801d64 <syscall>
  801ee2:	83 c4 18             	add    $0x18,%esp
}
  801ee5:	c9                   	leave  
  801ee6:	c3                   	ret    

00801ee7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ee7:	55                   	push   %ebp
  801ee8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801eea:	6a 00                	push   $0x0
  801eec:	6a 00                	push   $0x0
  801eee:	6a 00                	push   $0x0
  801ef0:	6a 00                	push   $0x0
  801ef2:	ff 75 08             	pushl  0x8(%ebp)
  801ef5:	6a 10                	push   $0x10
  801ef7:	e8 68 fe ff ff       	call   801d64 <syscall>
  801efc:	83 c4 18             	add    $0x18,%esp
}
  801eff:	c9                   	leave  
  801f00:	c3                   	ret    

00801f01 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f01:	55                   	push   %ebp
  801f02:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f04:	6a 00                	push   $0x0
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	6a 00                	push   $0x0
  801f0e:	6a 11                	push   $0x11
  801f10:	e8 4f fe ff ff       	call   801d64 <syscall>
  801f15:	83 c4 18             	add    $0x18,%esp
}
  801f18:	90                   	nop
  801f19:	c9                   	leave  
  801f1a:	c3                   	ret    

00801f1b <sys_cputc>:

void
sys_cputc(const char c)
{
  801f1b:	55                   	push   %ebp
  801f1c:	89 e5                	mov    %esp,%ebp
  801f1e:	83 ec 04             	sub    $0x4,%esp
  801f21:	8b 45 08             	mov    0x8(%ebp),%eax
  801f24:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f27:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 00                	push   $0x0
  801f2f:	6a 00                	push   $0x0
  801f31:	6a 00                	push   $0x0
  801f33:	50                   	push   %eax
  801f34:	6a 01                	push   $0x1
  801f36:	e8 29 fe ff ff       	call   801d64 <syscall>
  801f3b:	83 c4 18             	add    $0x18,%esp
}
  801f3e:	90                   	nop
  801f3f:	c9                   	leave  
  801f40:	c3                   	ret    

00801f41 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f41:	55                   	push   %ebp
  801f42:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f44:	6a 00                	push   $0x0
  801f46:	6a 00                	push   $0x0
  801f48:	6a 00                	push   $0x0
  801f4a:	6a 00                	push   $0x0
  801f4c:	6a 00                	push   $0x0
  801f4e:	6a 14                	push   $0x14
  801f50:	e8 0f fe ff ff       	call   801d64 <syscall>
  801f55:	83 c4 18             	add    $0x18,%esp
}
  801f58:	90                   	nop
  801f59:	c9                   	leave  
  801f5a:	c3                   	ret    

00801f5b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f5b:	55                   	push   %ebp
  801f5c:	89 e5                	mov    %esp,%ebp
  801f5e:	83 ec 04             	sub    $0x4,%esp
  801f61:	8b 45 10             	mov    0x10(%ebp),%eax
  801f64:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f67:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f6a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f71:	6a 00                	push   $0x0
  801f73:	51                   	push   %ecx
  801f74:	52                   	push   %edx
  801f75:	ff 75 0c             	pushl  0xc(%ebp)
  801f78:	50                   	push   %eax
  801f79:	6a 15                	push   $0x15
  801f7b:	e8 e4 fd ff ff       	call   801d64 <syscall>
  801f80:	83 c4 18             	add    $0x18,%esp
}
  801f83:	c9                   	leave  
  801f84:	c3                   	ret    

00801f85 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f85:	55                   	push   %ebp
  801f86:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f88:	8b 55 10             	mov    0x10(%ebp),%edx
  801f8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	52                   	push   %edx
  801f93:	50                   	push   %eax
  801f94:	ff 75 08             	pushl  0x8(%ebp)
  801f97:	6a 16                	push   $0x16
  801f99:	e8 c6 fd ff ff       	call   801d64 <syscall>
  801f9e:	83 c4 18             	add    $0x18,%esp
}
  801fa1:	c9                   	leave  
  801fa2:	c3                   	ret    

00801fa3 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fa3:	55                   	push   %ebp
  801fa4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fa6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fa9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fac:	6a 00                	push   $0x0
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	52                   	push   %edx
  801fb3:	50                   	push   %eax
  801fb4:	6a 17                	push   $0x17
  801fb6:	e8 a9 fd ff ff       	call   801d64 <syscall>
  801fbb:	83 c4 18             	add    $0x18,%esp
}
  801fbe:	c9                   	leave  
  801fbf:	c3                   	ret    

00801fc0 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fc0:	55                   	push   %ebp
  801fc1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc6:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc9:	6a 00                	push   $0x0
  801fcb:	6a 00                	push   $0x0
  801fcd:	6a 00                	push   $0x0
  801fcf:	52                   	push   %edx
  801fd0:	50                   	push   %eax
  801fd1:	6a 18                	push   $0x18
  801fd3:	e8 8c fd ff ff       	call   801d64 <syscall>
  801fd8:	83 c4 18             	add    $0x18,%esp
}
  801fdb:	c9                   	leave  
  801fdc:	c3                   	ret    

00801fdd <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fdd:	55                   	push   %ebp
  801fde:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801fe0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe3:	6a 00                	push   $0x0
  801fe5:	ff 75 14             	pushl  0x14(%ebp)
  801fe8:	ff 75 10             	pushl  0x10(%ebp)
  801feb:	ff 75 0c             	pushl  0xc(%ebp)
  801fee:	50                   	push   %eax
  801fef:	6a 19                	push   $0x19
  801ff1:	e8 6e fd ff ff       	call   801d64 <syscall>
  801ff6:	83 c4 18             	add    $0x18,%esp
}
  801ff9:	c9                   	leave  
  801ffa:	c3                   	ret    

00801ffb <sys_run_env>:

void sys_run_env(int32 envId)
{
  801ffb:	55                   	push   %ebp
  801ffc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801ffe:	8b 45 08             	mov    0x8(%ebp),%eax
  802001:	6a 00                	push   $0x0
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	6a 00                	push   $0x0
  802009:	50                   	push   %eax
  80200a:	6a 1a                	push   $0x1a
  80200c:	e8 53 fd ff ff       	call   801d64 <syscall>
  802011:	83 c4 18             	add    $0x18,%esp
}
  802014:	90                   	nop
  802015:	c9                   	leave  
  802016:	c3                   	ret    

00802017 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802017:	55                   	push   %ebp
  802018:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80201a:	8b 45 08             	mov    0x8(%ebp),%eax
  80201d:	6a 00                	push   $0x0
  80201f:	6a 00                	push   $0x0
  802021:	6a 00                	push   $0x0
  802023:	6a 00                	push   $0x0
  802025:	50                   	push   %eax
  802026:	6a 1b                	push   $0x1b
  802028:	e8 37 fd ff ff       	call   801d64 <syscall>
  80202d:	83 c4 18             	add    $0x18,%esp
}
  802030:	c9                   	leave  
  802031:	c3                   	ret    

00802032 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802032:	55                   	push   %ebp
  802033:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802035:	6a 00                	push   $0x0
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 00                	push   $0x0
  80203d:	6a 00                	push   $0x0
  80203f:	6a 05                	push   $0x5
  802041:	e8 1e fd ff ff       	call   801d64 <syscall>
  802046:	83 c4 18             	add    $0x18,%esp
}
  802049:	c9                   	leave  
  80204a:	c3                   	ret    

0080204b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80204b:	55                   	push   %ebp
  80204c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80204e:	6a 00                	push   $0x0
  802050:	6a 00                	push   $0x0
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	6a 06                	push   $0x6
  80205a:	e8 05 fd ff ff       	call   801d64 <syscall>
  80205f:	83 c4 18             	add    $0x18,%esp
}
  802062:	c9                   	leave  
  802063:	c3                   	ret    

00802064 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802064:	55                   	push   %ebp
  802065:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802067:	6a 00                	push   $0x0
  802069:	6a 00                	push   $0x0
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	6a 00                	push   $0x0
  802071:	6a 07                	push   $0x7
  802073:	e8 ec fc ff ff       	call   801d64 <syscall>
  802078:	83 c4 18             	add    $0x18,%esp
}
  80207b:	c9                   	leave  
  80207c:	c3                   	ret    

0080207d <sys_exit_env>:


void sys_exit_env(void)
{
  80207d:	55                   	push   %ebp
  80207e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802080:	6a 00                	push   $0x0
  802082:	6a 00                	push   $0x0
  802084:	6a 00                	push   $0x0
  802086:	6a 00                	push   $0x0
  802088:	6a 00                	push   $0x0
  80208a:	6a 1c                	push   $0x1c
  80208c:	e8 d3 fc ff ff       	call   801d64 <syscall>
  802091:	83 c4 18             	add    $0x18,%esp
}
  802094:	90                   	nop
  802095:	c9                   	leave  
  802096:	c3                   	ret    

00802097 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802097:	55                   	push   %ebp
  802098:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	ff 75 10             	pushl  0x10(%ebp)
  8020a1:	ff 75 0c             	pushl  0xc(%ebp)
  8020a4:	ff 75 08             	pushl  0x8(%ebp)
  8020a7:	6a 13                	push   $0x13
  8020a9:	e8 b6 fc ff ff       	call   801d64 <syscall>
  8020ae:	83 c4 18             	add    $0x18,%esp
	return ;
  8020b1:	90                   	nop
}
  8020b2:	c9                   	leave  
  8020b3:	c3                   	ret    

008020b4 <sys_rcr2>:
uint32 sys_rcr2()
{
  8020b4:	55                   	push   %ebp
  8020b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 00                	push   $0x0
  8020bd:	6a 00                	push   $0x0
  8020bf:	6a 00                	push   $0x0
  8020c1:	6a 1e                	push   $0x1e
  8020c3:	e8 9c fc ff ff       	call   801d64 <syscall>
  8020c8:	83 c4 18             	add    $0x18,%esp
}
  8020cb:	c9                   	leave  
  8020cc:	c3                   	ret    

008020cd <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020cd:	55                   	push   %ebp
  8020ce:	89 e5                	mov    %esp,%ebp
  8020d0:	83 ec 04             	sub    $0x4,%esp
  8020d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020d9:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020dd:	6a 00                	push   $0x0
  8020df:	6a 00                	push   $0x0
  8020e1:	6a 00                	push   $0x0
  8020e3:	6a 00                	push   $0x0
  8020e5:	50                   	push   %eax
  8020e6:	6a 1f                	push   $0x1f
  8020e8:	e8 77 fc ff ff       	call   801d64 <syscall>
  8020ed:	83 c4 18             	add    $0x18,%esp
	return ;
  8020f0:	90                   	nop
}
  8020f1:	c9                   	leave  
  8020f2:	c3                   	ret    

008020f3 <rsttst>:
void rsttst()
{
  8020f3:	55                   	push   %ebp
  8020f4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	6a 00                	push   $0x0
  8020fc:	6a 00                	push   $0x0
  8020fe:	6a 00                	push   $0x0
  802100:	6a 21                	push   $0x21
  802102:	e8 5d fc ff ff       	call   801d64 <syscall>
  802107:	83 c4 18             	add    $0x18,%esp
	return ;
  80210a:	90                   	nop
}
  80210b:	c9                   	leave  
  80210c:	c3                   	ret    

0080210d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80210d:	55                   	push   %ebp
  80210e:	89 e5                	mov    %esp,%ebp
  802110:	83 ec 04             	sub    $0x4,%esp
  802113:	8b 45 14             	mov    0x14(%ebp),%eax
  802116:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802119:	8b 55 18             	mov    0x18(%ebp),%edx
  80211c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802120:	52                   	push   %edx
  802121:	50                   	push   %eax
  802122:	ff 75 10             	pushl  0x10(%ebp)
  802125:	ff 75 0c             	pushl  0xc(%ebp)
  802128:	ff 75 08             	pushl  0x8(%ebp)
  80212b:	6a 20                	push   $0x20
  80212d:	e8 32 fc ff ff       	call   801d64 <syscall>
  802132:	83 c4 18             	add    $0x18,%esp
	return ;
  802135:	90                   	nop
}
  802136:	c9                   	leave  
  802137:	c3                   	ret    

00802138 <chktst>:
void chktst(uint32 n)
{
  802138:	55                   	push   %ebp
  802139:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80213b:	6a 00                	push   $0x0
  80213d:	6a 00                	push   $0x0
  80213f:	6a 00                	push   $0x0
  802141:	6a 00                	push   $0x0
  802143:	ff 75 08             	pushl  0x8(%ebp)
  802146:	6a 22                	push   $0x22
  802148:	e8 17 fc ff ff       	call   801d64 <syscall>
  80214d:	83 c4 18             	add    $0x18,%esp
	return ;
  802150:	90                   	nop
}
  802151:	c9                   	leave  
  802152:	c3                   	ret    

00802153 <inctst>:

void inctst()
{
  802153:	55                   	push   %ebp
  802154:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802156:	6a 00                	push   $0x0
  802158:	6a 00                	push   $0x0
  80215a:	6a 00                	push   $0x0
  80215c:	6a 00                	push   $0x0
  80215e:	6a 00                	push   $0x0
  802160:	6a 23                	push   $0x23
  802162:	e8 fd fb ff ff       	call   801d64 <syscall>
  802167:	83 c4 18             	add    $0x18,%esp
	return ;
  80216a:	90                   	nop
}
  80216b:	c9                   	leave  
  80216c:	c3                   	ret    

0080216d <gettst>:
uint32 gettst()
{
  80216d:	55                   	push   %ebp
  80216e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	6a 00                	push   $0x0
  80217a:	6a 24                	push   $0x24
  80217c:	e8 e3 fb ff ff       	call   801d64 <syscall>
  802181:	83 c4 18             	add    $0x18,%esp
}
  802184:	c9                   	leave  
  802185:	c3                   	ret    

00802186 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802186:	55                   	push   %ebp
  802187:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802189:	6a 00                	push   $0x0
  80218b:	6a 00                	push   $0x0
  80218d:	6a 00                	push   $0x0
  80218f:	6a 00                	push   $0x0
  802191:	6a 00                	push   $0x0
  802193:	6a 25                	push   $0x25
  802195:	e8 ca fb ff ff       	call   801d64 <syscall>
  80219a:	83 c4 18             	add    $0x18,%esp
  80219d:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021a2:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021a7:	c9                   	leave  
  8021a8:	c3                   	ret    

008021a9 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021a9:	55                   	push   %ebp
  8021aa:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8021af:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021b4:	6a 00                	push   $0x0
  8021b6:	6a 00                	push   $0x0
  8021b8:	6a 00                	push   $0x0
  8021ba:	6a 00                	push   $0x0
  8021bc:	ff 75 08             	pushl  0x8(%ebp)
  8021bf:	6a 26                	push   $0x26
  8021c1:	e8 9e fb ff ff       	call   801d64 <syscall>
  8021c6:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c9:	90                   	nop
}
  8021ca:	c9                   	leave  
  8021cb:	c3                   	ret    

008021cc <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021cc:	55                   	push   %ebp
  8021cd:	89 e5                	mov    %esp,%ebp
  8021cf:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021d0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021d3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021dc:	6a 00                	push   $0x0
  8021de:	53                   	push   %ebx
  8021df:	51                   	push   %ecx
  8021e0:	52                   	push   %edx
  8021e1:	50                   	push   %eax
  8021e2:	6a 27                	push   $0x27
  8021e4:	e8 7b fb ff ff       	call   801d64 <syscall>
  8021e9:	83 c4 18             	add    $0x18,%esp
}
  8021ec:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021ef:	c9                   	leave  
  8021f0:	c3                   	ret    

008021f1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021f1:	55                   	push   %ebp
  8021f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8021fa:	6a 00                	push   $0x0
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 00                	push   $0x0
  802200:	52                   	push   %edx
  802201:	50                   	push   %eax
  802202:	6a 28                	push   $0x28
  802204:	e8 5b fb ff ff       	call   801d64 <syscall>
  802209:	83 c4 18             	add    $0x18,%esp
}
  80220c:	c9                   	leave  
  80220d:	c3                   	ret    

0080220e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80220e:	55                   	push   %ebp
  80220f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802211:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802214:	8b 55 0c             	mov    0xc(%ebp),%edx
  802217:	8b 45 08             	mov    0x8(%ebp),%eax
  80221a:	6a 00                	push   $0x0
  80221c:	51                   	push   %ecx
  80221d:	ff 75 10             	pushl  0x10(%ebp)
  802220:	52                   	push   %edx
  802221:	50                   	push   %eax
  802222:	6a 29                	push   $0x29
  802224:	e8 3b fb ff ff       	call   801d64 <syscall>
  802229:	83 c4 18             	add    $0x18,%esp
}
  80222c:	c9                   	leave  
  80222d:	c3                   	ret    

0080222e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80222e:	55                   	push   %ebp
  80222f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802231:	6a 00                	push   $0x0
  802233:	6a 00                	push   $0x0
  802235:	ff 75 10             	pushl  0x10(%ebp)
  802238:	ff 75 0c             	pushl  0xc(%ebp)
  80223b:	ff 75 08             	pushl  0x8(%ebp)
  80223e:	6a 12                	push   $0x12
  802240:	e8 1f fb ff ff       	call   801d64 <syscall>
  802245:	83 c4 18             	add    $0x18,%esp
	return ;
  802248:	90                   	nop
}
  802249:	c9                   	leave  
  80224a:	c3                   	ret    

0080224b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80224b:	55                   	push   %ebp
  80224c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80224e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802251:	8b 45 08             	mov    0x8(%ebp),%eax
  802254:	6a 00                	push   $0x0
  802256:	6a 00                	push   $0x0
  802258:	6a 00                	push   $0x0
  80225a:	52                   	push   %edx
  80225b:	50                   	push   %eax
  80225c:	6a 2a                	push   $0x2a
  80225e:	e8 01 fb ff ff       	call   801d64 <syscall>
  802263:	83 c4 18             	add    $0x18,%esp
	return;
  802266:	90                   	nop
}
  802267:	c9                   	leave  
  802268:	c3                   	ret    

00802269 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802269:	55                   	push   %ebp
  80226a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80226c:	6a 00                	push   $0x0
  80226e:	6a 00                	push   $0x0
  802270:	6a 00                	push   $0x0
  802272:	6a 00                	push   $0x0
  802274:	6a 00                	push   $0x0
  802276:	6a 2b                	push   $0x2b
  802278:	e8 e7 fa ff ff       	call   801d64 <syscall>
  80227d:	83 c4 18             	add    $0x18,%esp
}
  802280:	c9                   	leave  
  802281:	c3                   	ret    

00802282 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802282:	55                   	push   %ebp
  802283:	89 e5                	mov    %esp,%ebp
  802285:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802288:	83 ec 04             	sub    $0x4,%esp
  80228b:	68 0c 35 80 00       	push   $0x80350c
  802290:	68 0a 01 00 00       	push   $0x10a
  802295:	68 1c 35 80 00       	push   $0x80351c
  80229a:	e8 89 e1 ff ff       	call   800428 <_panic>

0080229f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80229f:	55                   	push   %ebp
  8022a0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022a2:	6a 00                	push   $0x0
  8022a4:	6a 00                	push   $0x0
  8022a6:	6a 00                	push   $0x0
  8022a8:	ff 75 0c             	pushl  0xc(%ebp)
  8022ab:	ff 75 08             	pushl  0x8(%ebp)
  8022ae:	6a 33                	push   $0x33
  8022b0:	e8 af fa ff ff       	call   801d64 <syscall>
  8022b5:	83 c4 18             	add    $0x18,%esp
	return;
  8022b8:	90                   	nop
}
  8022b9:	c9                   	leave  
  8022ba:	c3                   	ret    

008022bb <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022bb:	55                   	push   %ebp
  8022bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022be:	6a 00                	push   $0x0
  8022c0:	6a 00                	push   $0x0
  8022c2:	6a 00                	push   $0x0
  8022c4:	ff 75 0c             	pushl  0xc(%ebp)
  8022c7:	ff 75 08             	pushl  0x8(%ebp)
  8022ca:	6a 34                	push   $0x34
  8022cc:	e8 93 fa ff ff       	call   801d64 <syscall>
  8022d1:	83 c4 18             	add    $0x18,%esp
	return ;
  8022d4:	90                   	nop
}
  8022d5:	c9                   	leave  
  8022d6:	c3                   	ret    

008022d7 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022d7:	55                   	push   %ebp
  8022d8:	89 e5                	mov    %esp,%ebp
  8022da:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022dd:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022e4:	eb 36                	jmp    80231c <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022e9:	c1 e0 04             	shl    $0x4,%eax
  8022ec:	05 60 40 80 00       	add    $0x804060,%eax
  8022f1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022fa:	c1 e0 04             	shl    $0x4,%eax
  8022fd:	05 64 40 80 00       	add    $0x804064,%eax
  802302:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802308:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80230b:	c1 e0 04             	shl    $0x4,%eax
  80230e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802313:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802319:	ff 45 fc             	incl   -0x4(%ebp)
  80231c:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802320:	7e c4                	jle    8022e6 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802322:	90                   	nop
  802323:	c9                   	leave  
  802324:	c3                   	ret    

00802325 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802325:	55                   	push   %ebp
  802326:	89 e5                	mov    %esp,%ebp
  802328:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80232b:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802332:	eb 24                	jmp    802358 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802334:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802337:	c1 e0 04             	shl    $0x4,%eax
  80233a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80233f:	8b 00                	mov    (%eax),%eax
  802341:	83 ec 04             	sub    $0x4,%esp
  802344:	50                   	push   %eax
  802345:	ff 75 f4             	pushl  -0xc(%ebp)
  802348:	68 2c 35 80 00       	push   $0x80352c
  80234d:	e8 a4 e3 ff ff       	call   8006f6 <cprintf>
  802352:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802355:	ff 45 f4             	incl   -0xc(%ebp)
  802358:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80235c:	7e d6                	jle    802334 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80235e:	90                   	nop
  80235f:	c9                   	leave  
  802360:	c3                   	ret    

00802361 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802361:	55                   	push   %ebp
  802362:	89 e5                	mov    %esp,%ebp
  802364:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802367:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80236b:	75 07                	jne    802374 <get_block_size+0x13>
			return 0;
  80236d:	b8 00 00 00 00       	mov    $0x0,%eax
  802372:	eb 1c                	jmp    802390 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802374:	8b 45 08             	mov    0x8(%ebp),%eax
  802377:	83 e8 0a             	sub    $0xa,%eax
  80237a:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80237d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802380:	8a 00                	mov    (%eax),%al
  802382:	0f b6 c0             	movzbl %al,%eax
  802385:	ba 01 00 00 00       	mov    $0x1,%edx
  80238a:	88 c1                	mov    %al,%cl
  80238c:	d3 e2                	shl    %cl,%edx
  80238e:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802390:	c9                   	leave  
  802391:	c3                   	ret    

00802392 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802392:	55                   	push   %ebp
  802393:	89 e5                	mov    %esp,%ebp
  802395:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802398:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80239c:	75 0a                	jne    8023a8 <alloc_block+0x16>
			return NULL;
  80239e:	b8 00 00 00 00       	mov    $0x0,%eax
  8023a3:	e9 b7 02 00 00       	jmp    80265f <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8023a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ab:	83 c0 0a             	add    $0xa,%eax
  8023ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8023b1:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8023b8:	eb 03                	jmp    8023bd <alloc_block+0x2b>
		{
			target_level++;
  8023ba:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8023bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023c0:	ba 01 00 00 00       	mov    $0x1,%edx
  8023c5:	88 c1                	mov    %al,%cl
  8023c7:	d3 e2                	shl    %cl,%edx
  8023c9:	89 d0                	mov    %edx,%eax
  8023cb:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8023ce:	72 ea                	jb     8023ba <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8023d0:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023d4:	7e 0a                	jle    8023e0 <alloc_block+0x4e>
			return NULL;
  8023d6:	b8 00 00 00 00       	mov    $0x0,%eax
  8023db:	e9 7f 02 00 00       	jmp    80265f <alloc_block+0x2cd>

		int current_level = target_level;
  8023e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e3:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023e6:	eb 03                	jmp    8023eb <alloc_block+0x59>
		{
			current_level++;
  8023e8:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023eb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023ef:	7f 11                	jg     802402 <alloc_block+0x70>
  8023f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023f4:	c1 e0 04             	shl    $0x4,%eax
  8023f7:	05 60 40 80 00       	add    $0x804060,%eax
  8023fc:	8b 00                	mov    (%eax),%eax
  8023fe:	85 c0                	test   %eax,%eax
  802400:	74 e6                	je     8023e8 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802402:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802406:	0f 8e 94 00 00 00    	jle    8024a0 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  80240c:	e8 09 f2 ff ff       	call   80161a <create_buddy_space>
  802411:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802414:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802418:	75 0a                	jne    802424 <alloc_block+0x92>
				return NULL;
  80241a:	b8 00 00 00 00       	mov    $0x0,%eax
  80241f:	e9 3b 02 00 00       	jmp    80265f <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802424:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802427:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  80242a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80242d:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802430:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802433:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802437:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80243b:	75 14                	jne    802451 <alloc_block+0xbf>
  80243d:	83 ec 04             	sub    $0x4,%esp
  802440:	68 3c 35 80 00       	push   $0x80353c
  802445:	6a 5b                	push   $0x5b
  802447:	68 5f 35 80 00       	push   $0x80355f
  80244c:	e8 d7 df ff ff       	call   800428 <_panic>
  802451:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802457:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80245a:	89 50 02             	mov    %edx,0x2(%eax)
  80245d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802460:	8b 40 02             	mov    0x2(%eax),%eax
  802463:	85 c0                	test   %eax,%eax
  802465:	74 0d                	je     802474 <alloc_block+0xe2>
  802467:	a1 10 41 80 00       	mov    0x804110,%eax
  80246c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80246f:	89 50 06             	mov    %edx,0x6(%eax)
  802472:	eb 08                	jmp    80247c <alloc_block+0xea>
  802474:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802477:	a3 14 41 80 00       	mov    %eax,0x804114
  80247c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80247f:	a3 10 41 80 00       	mov    %eax,0x804110
  802484:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802487:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80248e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802493:	40                   	inc    %eax
  802494:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802499:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8024a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a3:	c1 e0 04             	shl    $0x4,%eax
  8024a6:	05 60 40 80 00       	add    $0x804060,%eax
  8024ab:	8b 00                	mov    (%eax),%eax
  8024ad:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8024b0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8024b4:	75 14                	jne    8024ca <alloc_block+0x138>
  8024b6:	83 ec 04             	sub    $0x4,%esp
  8024b9:	68 77 35 80 00       	push   $0x803577
  8024be:	6a 60                	push   $0x60
  8024c0:	68 5f 35 80 00       	push   $0x80355f
  8024c5:	e8 5e df ff ff       	call   800428 <_panic>
  8024ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024cd:	8b 40 02             	mov    0x2(%eax),%eax
  8024d0:	85 c0                	test   %eax,%eax
  8024d2:	74 11                	je     8024e5 <alloc_block+0x153>
  8024d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024d7:	8b 40 02             	mov    0x2(%eax),%eax
  8024da:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8024dd:	8b 52 06             	mov    0x6(%edx),%edx
  8024e0:	89 50 06             	mov    %edx,0x6(%eax)
  8024e3:	eb 14                	jmp    8024f9 <alloc_block+0x167>
  8024e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024e8:	8b 40 06             	mov    0x6(%eax),%eax
  8024eb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8024ee:	c1 e2 04             	shl    $0x4,%edx
  8024f1:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8024f7:	89 02                	mov    %eax,(%edx)
  8024f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024fc:	8b 40 06             	mov    0x6(%eax),%eax
  8024ff:	85 c0                	test   %eax,%eax
  802501:	74 11                	je     802514 <alloc_block+0x182>
  802503:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802506:	8b 40 06             	mov    0x6(%eax),%eax
  802509:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80250c:	8b 52 02             	mov    0x2(%edx),%edx
  80250f:	89 50 02             	mov    %edx,0x2(%eax)
  802512:	eb 14                	jmp    802528 <alloc_block+0x196>
  802514:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802517:	8b 40 02             	mov    0x2(%eax),%eax
  80251a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80251d:	c1 e2 04             	shl    $0x4,%edx
  802520:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802526:	89 02                	mov    %eax,(%edx)
  802528:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80252b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802532:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802535:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80253c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80253f:	c1 e0 04             	shl    $0x4,%eax
  802542:	05 6c 40 80 00       	add    $0x80406c,%eax
  802547:	8b 00                	mov    (%eax),%eax
  802549:	8d 50 ff             	lea    -0x1(%eax),%edx
  80254c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80254f:	c1 e0 04             	shl    $0x4,%eax
  802552:	05 6c 40 80 00       	add    $0x80406c,%eax
  802557:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802559:	e9 de 00 00 00       	jmp    80263c <alloc_block+0x2aa>
		{
			current_level--;
  80255e:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802561:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802564:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802567:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80256a:	ba 01 00 00 00       	mov    $0x1,%edx
  80256f:	88 c1                	mov    %al,%cl
  802571:	d3 e2                	shl    %cl,%edx
  802573:	89 d0                	mov    %edx,%eax
  802575:	89 c2                	mov    %eax,%edx
  802577:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80257a:	01 d0                	add    %edx,%eax
  80257c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80257f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802582:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802585:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802588:	88 c2                	mov    %al,%dl
  80258a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80258d:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  80258f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802592:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802596:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802599:	88 c2                	mov    %al,%dl
  80259b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80259e:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8025a0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025a3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8025a7:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025ab:	75 14                	jne    8025c1 <alloc_block+0x22f>
  8025ad:	83 ec 04             	sub    $0x4,%esp
  8025b0:	68 3c 35 80 00       	push   $0x80353c
  8025b5:	6a 70                	push   $0x70
  8025b7:	68 5f 35 80 00       	push   $0x80355f
  8025bc:	e8 67 de ff ff       	call   800428 <_panic>
  8025c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025c4:	c1 e0 04             	shl    $0x4,%eax
  8025c7:	05 60 40 80 00       	add    $0x804060,%eax
  8025cc:	8b 10                	mov    (%eax),%edx
  8025ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d1:	89 50 02             	mov    %edx,0x2(%eax)
  8025d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d7:	8b 40 02             	mov    0x2(%eax),%eax
  8025da:	85 c0                	test   %eax,%eax
  8025dc:	74 15                	je     8025f3 <alloc_block+0x261>
  8025de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025e1:	c1 e0 04             	shl    $0x4,%eax
  8025e4:	05 60 40 80 00       	add    $0x804060,%eax
  8025e9:	8b 00                	mov    (%eax),%eax
  8025eb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025ee:	89 50 06             	mov    %edx,0x6(%eax)
  8025f1:	eb 11                	jmp    802604 <alloc_block+0x272>
  8025f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025f6:	c1 e0 04             	shl    $0x4,%eax
  8025f9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025ff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802602:	89 02                	mov    %eax,(%edx)
  802604:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802607:	c1 e0 04             	shl    $0x4,%eax
  80260a:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802610:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802613:	89 02                	mov    %eax,(%edx)
  802615:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802618:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80261f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802622:	c1 e0 04             	shl    $0x4,%eax
  802625:	05 6c 40 80 00       	add    $0x80406c,%eax
  80262a:	8b 00                	mov    (%eax),%eax
  80262c:	8d 50 01             	lea    0x1(%eax),%edx
  80262f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802632:	c1 e0 04             	shl    $0x4,%eax
  802635:	05 6c 40 80 00       	add    $0x80406c,%eax
  80263a:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  80263c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80263f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802642:	0f 8f 16 ff ff ff    	jg     80255e <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802648:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80264b:	88 c2                	mov    %al,%dl
  80264d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802650:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802652:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802655:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802659:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80265c:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  80265f:	c9                   	leave  
  802660:	c3                   	ret    

00802661 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802661:	55                   	push   %ebp
  802662:	89 e5                	mov    %esp,%ebp
  802664:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802667:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80266b:	0f 84 6e 03 00 00    	je     8029df <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802671:	8b 45 08             	mov    0x8(%ebp),%eax
  802674:	83 e8 0a             	sub    $0xa,%eax
  802677:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  80267a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80267d:	8a 40 01             	mov    0x1(%eax),%al
  802680:	84 c0                	test   %al,%al
  802682:	0f 85 5a 03 00 00    	jne    8029e2 <free_block+0x381>
			return;

		int current_level = block->level;
  802688:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80268b:	8a 00                	mov    (%eax),%al
  80268d:	0f b6 c0             	movzbl %al,%eax
  802690:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802693:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802696:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  80269a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80269d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8026a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8026a6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026a9:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8026ae:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8026b1:	e9 34 01 00 00       	jmp    8027ea <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8026b6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b9:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8026bc:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8026bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026c2:	ba 01 00 00 00       	mov    $0x1,%edx
  8026c7:	88 c1                	mov    %al,%cl
  8026c9:	d3 e2                	shl    %cl,%edx
  8026cb:	89 d0                	mov    %edx,%eax
  8026cd:	33 45 e0             	xor    -0x20(%ebp),%eax
  8026d0:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8026d3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026d6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026d9:	01 d0                	add    %edx,%eax
  8026db:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8026de:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026e1:	05 00 10 00 00       	add    $0x1000,%eax
  8026e6:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8026e9:	0f 86 07 01 00 00    	jbe    8027f6 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8026ef:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8026f2:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8026f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026f8:	8a 40 01             	mov    0x1(%eax),%al
  8026fb:	84 c0                	test   %al,%al
  8026fd:	0f 84 f4 00 00 00    	je     8027f7 <free_block+0x196>
  802703:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802706:	8a 00                	mov    (%eax),%al
  802708:	0f b6 c0             	movzbl %al,%eax
  80270b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80270e:	0f 85 e3 00 00 00    	jne    8027f7 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802714:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802718:	75 17                	jne    802731 <free_block+0xd0>
  80271a:	83 ec 04             	sub    $0x4,%esp
  80271d:	68 77 35 80 00       	push   $0x803577
  802722:	68 9f 00 00 00       	push   $0x9f
  802727:	68 5f 35 80 00       	push   $0x80355f
  80272c:	e8 f7 dc ff ff       	call   800428 <_panic>
  802731:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802734:	8b 40 02             	mov    0x2(%eax),%eax
  802737:	85 c0                	test   %eax,%eax
  802739:	74 11                	je     80274c <free_block+0xeb>
  80273b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80273e:	8b 40 02             	mov    0x2(%eax),%eax
  802741:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802744:	8b 52 06             	mov    0x6(%edx),%edx
  802747:	89 50 06             	mov    %edx,0x6(%eax)
  80274a:	eb 14                	jmp    802760 <free_block+0xff>
  80274c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80274f:	8b 40 06             	mov    0x6(%eax),%eax
  802752:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802755:	c1 e2 04             	shl    $0x4,%edx
  802758:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80275e:	89 02                	mov    %eax,(%edx)
  802760:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802763:	8b 40 06             	mov    0x6(%eax),%eax
  802766:	85 c0                	test   %eax,%eax
  802768:	74 11                	je     80277b <free_block+0x11a>
  80276a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80276d:	8b 40 06             	mov    0x6(%eax),%eax
  802770:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802773:	8b 52 02             	mov    0x2(%edx),%edx
  802776:	89 50 02             	mov    %edx,0x2(%eax)
  802779:	eb 14                	jmp    80278f <free_block+0x12e>
  80277b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80277e:	8b 40 02             	mov    0x2(%eax),%eax
  802781:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802784:	c1 e2 04             	shl    $0x4,%edx
  802787:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80278d:	89 02                	mov    %eax,(%edx)
  80278f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802792:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802799:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80279c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027a6:	c1 e0 04             	shl    $0x4,%eax
  8027a9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027ae:	8b 00                	mov    (%eax),%eax
  8027b0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b6:	c1 e0 04             	shl    $0x4,%eax
  8027b9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027be:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8027c0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8027c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c6:	39 c2                	cmp    %eax,%edx
  8027c8:	73 06                	jae    8027d0 <free_block+0x16f>
				{
					block = buddy;
  8027ca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8027d0:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8027d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027d6:	88 c2                	mov    %al,%dl
  8027d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027db:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8027dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8027e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8027ea:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8027ee:	0f 8e c2 fe ff ff    	jle    8026b6 <free_block+0x55>
  8027f4:	eb 01                	jmp    8027f7 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8027f6:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8027f7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8027fb:	0f 85 44 01 00 00    	jne    802945 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802801:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802804:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802807:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80280a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80280d:	80 f4 08             	xor    $0x8,%ah
  802810:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802813:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802816:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802819:	01 d0                	add    %edx,%eax
  80281b:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80281e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802821:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802824:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802827:	8a 40 01             	mov    0x1(%eax),%al
  80282a:	84 c0                	test   %al,%al
  80282c:	0f 84 a9 00 00 00    	je     8028db <free_block+0x27a>
  802832:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802835:	8a 00                	mov    (%eax),%al
  802837:	3c 0b                	cmp    $0xb,%al
  802839:	0f 85 9c 00 00 00    	jne    8028db <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  80283f:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802843:	75 17                	jne    80285c <free_block+0x1fb>
  802845:	83 ec 04             	sub    $0x4,%esp
  802848:	68 77 35 80 00       	push   $0x803577
  80284d:	68 bb 00 00 00       	push   $0xbb
  802852:	68 5f 35 80 00       	push   $0x80355f
  802857:	e8 cc db ff ff       	call   800428 <_panic>
  80285c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80285f:	8b 40 02             	mov    0x2(%eax),%eax
  802862:	85 c0                	test   %eax,%eax
  802864:	74 11                	je     802877 <free_block+0x216>
  802866:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802869:	8b 40 02             	mov    0x2(%eax),%eax
  80286c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80286f:	8b 52 06             	mov    0x6(%edx),%edx
  802872:	89 50 06             	mov    %edx,0x6(%eax)
  802875:	eb 0b                	jmp    802882 <free_block+0x221>
  802877:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80287a:	8b 40 06             	mov    0x6(%eax),%eax
  80287d:	a3 14 41 80 00       	mov    %eax,0x804114
  802882:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802885:	8b 40 06             	mov    0x6(%eax),%eax
  802888:	85 c0                	test   %eax,%eax
  80288a:	74 11                	je     80289d <free_block+0x23c>
  80288c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80288f:	8b 40 06             	mov    0x6(%eax),%eax
  802892:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802895:	8b 52 02             	mov    0x2(%edx),%edx
  802898:	89 50 02             	mov    %edx,0x2(%eax)
  80289b:	eb 0b                	jmp    8028a8 <free_block+0x247>
  80289d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028a0:	8b 40 02             	mov    0x2(%eax),%eax
  8028a3:	a3 10 41 80 00       	mov    %eax,0x804110
  8028a8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028ab:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028b2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028b5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028bc:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028c1:	48                   	dec    %eax
  8028c2:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8028c7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ca:	83 ec 0c             	sub    $0xc,%esp
  8028cd:	50                   	push   %eax
  8028ce:	e8 11 ee ff ff       	call   8016e4 <delete_buddy_space>
  8028d3:	83 c4 10             	add    $0x10,%esp
  8028d6:	e9 08 01 00 00       	jmp    8029e3 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8028db:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8028df:	75 17                	jne    8028f8 <free_block+0x297>
  8028e1:	83 ec 04             	sub    $0x4,%esp
  8028e4:	68 98 35 80 00       	push   $0x803598
  8028e9:	68 c0 00 00 00       	push   $0xc0
  8028ee:	68 5f 35 80 00       	push   $0x80355f
  8028f3:	e8 30 db ff ff       	call   800428 <_panic>
  8028f8:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8028fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802901:	89 50 06             	mov    %edx,0x6(%eax)
  802904:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802907:	8b 40 06             	mov    0x6(%eax),%eax
  80290a:	85 c0                	test   %eax,%eax
  80290c:	74 0d                	je     80291b <free_block+0x2ba>
  80290e:	a1 14 41 80 00       	mov    0x804114,%eax
  802913:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802916:	89 50 02             	mov    %edx,0x2(%eax)
  802919:	eb 08                	jmp    802923 <free_block+0x2c2>
  80291b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291e:	a3 10 41 80 00       	mov    %eax,0x804110
  802923:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802926:	a3 14 41 80 00       	mov    %eax,0x804114
  80292b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802935:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80293a:	40                   	inc    %eax
  80293b:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802940:	e9 9e 00 00 00       	jmp    8029e3 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802945:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802949:	75 17                	jne    802962 <free_block+0x301>
  80294b:	83 ec 04             	sub    $0x4,%esp
  80294e:	68 98 35 80 00       	push   $0x803598
  802953:	68 c5 00 00 00       	push   $0xc5
  802958:	68 5f 35 80 00       	push   $0x80355f
  80295d:	e8 c6 da ff ff       	call   800428 <_panic>
  802962:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802965:	c1 e0 04             	shl    $0x4,%eax
  802968:	05 64 40 80 00       	add    $0x804064,%eax
  80296d:	8b 10                	mov    (%eax),%edx
  80296f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802972:	89 50 06             	mov    %edx,0x6(%eax)
  802975:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802978:	8b 40 06             	mov    0x6(%eax),%eax
  80297b:	85 c0                	test   %eax,%eax
  80297d:	74 15                	je     802994 <free_block+0x333>
  80297f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802982:	c1 e0 04             	shl    $0x4,%eax
  802985:	05 64 40 80 00       	add    $0x804064,%eax
  80298a:	8b 00                	mov    (%eax),%eax
  80298c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80298f:	89 50 02             	mov    %edx,0x2(%eax)
  802992:	eb 11                	jmp    8029a5 <free_block+0x344>
  802994:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802997:	c1 e0 04             	shl    $0x4,%eax
  80299a:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8029a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a3:	89 02                	mov    %eax,(%edx)
  8029a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a8:	c1 e0 04             	shl    $0x4,%eax
  8029ab:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8029b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b4:	89 02                	mov    %eax,(%edx)
  8029b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c3:	c1 e0 04             	shl    $0x4,%eax
  8029c6:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029cb:	8b 00                	mov    (%eax),%eax
  8029cd:	8d 50 01             	lea    0x1(%eax),%edx
  8029d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d3:	c1 e0 04             	shl    $0x4,%eax
  8029d6:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029db:	89 10                	mov    %edx,(%eax)
  8029dd:	eb 04                	jmp    8029e3 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8029df:	90                   	nop
  8029e0:	eb 01                	jmp    8029e3 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8029e2:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8029e3:	c9                   	leave  
  8029e4:	c3                   	ret    

008029e5 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029e5:	55                   	push   %ebp
  8029e6:	89 e5                	mov    %esp,%ebp
  8029e8:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029eb:	83 ec 04             	sub    $0x4,%esp
  8029ee:	68 bc 35 80 00       	push   $0x8035bc
  8029f3:	68 d6 00 00 00       	push   $0xd6
  8029f8:	68 5f 35 80 00       	push   $0x80355f
  8029fd:	e8 26 da ff ff       	call   800428 <_panic>
  802a02:	66 90                	xchg   %ax,%ax

00802a04 <__udivdi3>:
  802a04:	55                   	push   %ebp
  802a05:	57                   	push   %edi
  802a06:	56                   	push   %esi
  802a07:	53                   	push   %ebx
  802a08:	83 ec 1c             	sub    $0x1c,%esp
  802a0b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802a0f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802a13:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a17:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802a1b:	89 ca                	mov    %ecx,%edx
  802a1d:	89 f8                	mov    %edi,%eax
  802a1f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802a23:	85 f6                	test   %esi,%esi
  802a25:	75 2d                	jne    802a54 <__udivdi3+0x50>
  802a27:	39 cf                	cmp    %ecx,%edi
  802a29:	77 65                	ja     802a90 <__udivdi3+0x8c>
  802a2b:	89 fd                	mov    %edi,%ebp
  802a2d:	85 ff                	test   %edi,%edi
  802a2f:	75 0b                	jne    802a3c <__udivdi3+0x38>
  802a31:	b8 01 00 00 00       	mov    $0x1,%eax
  802a36:	31 d2                	xor    %edx,%edx
  802a38:	f7 f7                	div    %edi
  802a3a:	89 c5                	mov    %eax,%ebp
  802a3c:	31 d2                	xor    %edx,%edx
  802a3e:	89 c8                	mov    %ecx,%eax
  802a40:	f7 f5                	div    %ebp
  802a42:	89 c1                	mov    %eax,%ecx
  802a44:	89 d8                	mov    %ebx,%eax
  802a46:	f7 f5                	div    %ebp
  802a48:	89 cf                	mov    %ecx,%edi
  802a4a:	89 fa                	mov    %edi,%edx
  802a4c:	83 c4 1c             	add    $0x1c,%esp
  802a4f:	5b                   	pop    %ebx
  802a50:	5e                   	pop    %esi
  802a51:	5f                   	pop    %edi
  802a52:	5d                   	pop    %ebp
  802a53:	c3                   	ret    
  802a54:	39 ce                	cmp    %ecx,%esi
  802a56:	77 28                	ja     802a80 <__udivdi3+0x7c>
  802a58:	0f bd fe             	bsr    %esi,%edi
  802a5b:	83 f7 1f             	xor    $0x1f,%edi
  802a5e:	75 40                	jne    802aa0 <__udivdi3+0x9c>
  802a60:	39 ce                	cmp    %ecx,%esi
  802a62:	72 0a                	jb     802a6e <__udivdi3+0x6a>
  802a64:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802a68:	0f 87 9e 00 00 00    	ja     802b0c <__udivdi3+0x108>
  802a6e:	b8 01 00 00 00       	mov    $0x1,%eax
  802a73:	89 fa                	mov    %edi,%edx
  802a75:	83 c4 1c             	add    $0x1c,%esp
  802a78:	5b                   	pop    %ebx
  802a79:	5e                   	pop    %esi
  802a7a:	5f                   	pop    %edi
  802a7b:	5d                   	pop    %ebp
  802a7c:	c3                   	ret    
  802a7d:	8d 76 00             	lea    0x0(%esi),%esi
  802a80:	31 ff                	xor    %edi,%edi
  802a82:	31 c0                	xor    %eax,%eax
  802a84:	89 fa                	mov    %edi,%edx
  802a86:	83 c4 1c             	add    $0x1c,%esp
  802a89:	5b                   	pop    %ebx
  802a8a:	5e                   	pop    %esi
  802a8b:	5f                   	pop    %edi
  802a8c:	5d                   	pop    %ebp
  802a8d:	c3                   	ret    
  802a8e:	66 90                	xchg   %ax,%ax
  802a90:	89 d8                	mov    %ebx,%eax
  802a92:	f7 f7                	div    %edi
  802a94:	31 ff                	xor    %edi,%edi
  802a96:	89 fa                	mov    %edi,%edx
  802a98:	83 c4 1c             	add    $0x1c,%esp
  802a9b:	5b                   	pop    %ebx
  802a9c:	5e                   	pop    %esi
  802a9d:	5f                   	pop    %edi
  802a9e:	5d                   	pop    %ebp
  802a9f:	c3                   	ret    
  802aa0:	bd 20 00 00 00       	mov    $0x20,%ebp
  802aa5:	89 eb                	mov    %ebp,%ebx
  802aa7:	29 fb                	sub    %edi,%ebx
  802aa9:	89 f9                	mov    %edi,%ecx
  802aab:	d3 e6                	shl    %cl,%esi
  802aad:	89 c5                	mov    %eax,%ebp
  802aaf:	88 d9                	mov    %bl,%cl
  802ab1:	d3 ed                	shr    %cl,%ebp
  802ab3:	89 e9                	mov    %ebp,%ecx
  802ab5:	09 f1                	or     %esi,%ecx
  802ab7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802abb:	89 f9                	mov    %edi,%ecx
  802abd:	d3 e0                	shl    %cl,%eax
  802abf:	89 c5                	mov    %eax,%ebp
  802ac1:	89 d6                	mov    %edx,%esi
  802ac3:	88 d9                	mov    %bl,%cl
  802ac5:	d3 ee                	shr    %cl,%esi
  802ac7:	89 f9                	mov    %edi,%ecx
  802ac9:	d3 e2                	shl    %cl,%edx
  802acb:	8b 44 24 08          	mov    0x8(%esp),%eax
  802acf:	88 d9                	mov    %bl,%cl
  802ad1:	d3 e8                	shr    %cl,%eax
  802ad3:	09 c2                	or     %eax,%edx
  802ad5:	89 d0                	mov    %edx,%eax
  802ad7:	89 f2                	mov    %esi,%edx
  802ad9:	f7 74 24 0c          	divl   0xc(%esp)
  802add:	89 d6                	mov    %edx,%esi
  802adf:	89 c3                	mov    %eax,%ebx
  802ae1:	f7 e5                	mul    %ebp
  802ae3:	39 d6                	cmp    %edx,%esi
  802ae5:	72 19                	jb     802b00 <__udivdi3+0xfc>
  802ae7:	74 0b                	je     802af4 <__udivdi3+0xf0>
  802ae9:	89 d8                	mov    %ebx,%eax
  802aeb:	31 ff                	xor    %edi,%edi
  802aed:	e9 58 ff ff ff       	jmp    802a4a <__udivdi3+0x46>
  802af2:	66 90                	xchg   %ax,%ax
  802af4:	8b 54 24 08          	mov    0x8(%esp),%edx
  802af8:	89 f9                	mov    %edi,%ecx
  802afa:	d3 e2                	shl    %cl,%edx
  802afc:	39 c2                	cmp    %eax,%edx
  802afe:	73 e9                	jae    802ae9 <__udivdi3+0xe5>
  802b00:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802b03:	31 ff                	xor    %edi,%edi
  802b05:	e9 40 ff ff ff       	jmp    802a4a <__udivdi3+0x46>
  802b0a:	66 90                	xchg   %ax,%ax
  802b0c:	31 c0                	xor    %eax,%eax
  802b0e:	e9 37 ff ff ff       	jmp    802a4a <__udivdi3+0x46>
  802b13:	90                   	nop

00802b14 <__umoddi3>:
  802b14:	55                   	push   %ebp
  802b15:	57                   	push   %edi
  802b16:	56                   	push   %esi
  802b17:	53                   	push   %ebx
  802b18:	83 ec 1c             	sub    $0x1c,%esp
  802b1b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802b1f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802b23:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802b27:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802b2b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802b2f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802b33:	89 f3                	mov    %esi,%ebx
  802b35:	89 fa                	mov    %edi,%edx
  802b37:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802b3b:	89 34 24             	mov    %esi,(%esp)
  802b3e:	85 c0                	test   %eax,%eax
  802b40:	75 1a                	jne    802b5c <__umoddi3+0x48>
  802b42:	39 f7                	cmp    %esi,%edi
  802b44:	0f 86 a2 00 00 00    	jbe    802bec <__umoddi3+0xd8>
  802b4a:	89 c8                	mov    %ecx,%eax
  802b4c:	89 f2                	mov    %esi,%edx
  802b4e:	f7 f7                	div    %edi
  802b50:	89 d0                	mov    %edx,%eax
  802b52:	31 d2                	xor    %edx,%edx
  802b54:	83 c4 1c             	add    $0x1c,%esp
  802b57:	5b                   	pop    %ebx
  802b58:	5e                   	pop    %esi
  802b59:	5f                   	pop    %edi
  802b5a:	5d                   	pop    %ebp
  802b5b:	c3                   	ret    
  802b5c:	39 f0                	cmp    %esi,%eax
  802b5e:	0f 87 ac 00 00 00    	ja     802c10 <__umoddi3+0xfc>
  802b64:	0f bd e8             	bsr    %eax,%ebp
  802b67:	83 f5 1f             	xor    $0x1f,%ebp
  802b6a:	0f 84 ac 00 00 00    	je     802c1c <__umoddi3+0x108>
  802b70:	bf 20 00 00 00       	mov    $0x20,%edi
  802b75:	29 ef                	sub    %ebp,%edi
  802b77:	89 fe                	mov    %edi,%esi
  802b79:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802b7d:	89 e9                	mov    %ebp,%ecx
  802b7f:	d3 e0                	shl    %cl,%eax
  802b81:	89 d7                	mov    %edx,%edi
  802b83:	89 f1                	mov    %esi,%ecx
  802b85:	d3 ef                	shr    %cl,%edi
  802b87:	09 c7                	or     %eax,%edi
  802b89:	89 e9                	mov    %ebp,%ecx
  802b8b:	d3 e2                	shl    %cl,%edx
  802b8d:	89 14 24             	mov    %edx,(%esp)
  802b90:	89 d8                	mov    %ebx,%eax
  802b92:	d3 e0                	shl    %cl,%eax
  802b94:	89 c2                	mov    %eax,%edx
  802b96:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b9a:	d3 e0                	shl    %cl,%eax
  802b9c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802ba0:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ba4:	89 f1                	mov    %esi,%ecx
  802ba6:	d3 e8                	shr    %cl,%eax
  802ba8:	09 d0                	or     %edx,%eax
  802baa:	d3 eb                	shr    %cl,%ebx
  802bac:	89 da                	mov    %ebx,%edx
  802bae:	f7 f7                	div    %edi
  802bb0:	89 d3                	mov    %edx,%ebx
  802bb2:	f7 24 24             	mull   (%esp)
  802bb5:	89 c6                	mov    %eax,%esi
  802bb7:	89 d1                	mov    %edx,%ecx
  802bb9:	39 d3                	cmp    %edx,%ebx
  802bbb:	0f 82 87 00 00 00    	jb     802c48 <__umoddi3+0x134>
  802bc1:	0f 84 91 00 00 00    	je     802c58 <__umoddi3+0x144>
  802bc7:	8b 54 24 04          	mov    0x4(%esp),%edx
  802bcb:	29 f2                	sub    %esi,%edx
  802bcd:	19 cb                	sbb    %ecx,%ebx
  802bcf:	89 d8                	mov    %ebx,%eax
  802bd1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802bd5:	d3 e0                	shl    %cl,%eax
  802bd7:	89 e9                	mov    %ebp,%ecx
  802bd9:	d3 ea                	shr    %cl,%edx
  802bdb:	09 d0                	or     %edx,%eax
  802bdd:	89 e9                	mov    %ebp,%ecx
  802bdf:	d3 eb                	shr    %cl,%ebx
  802be1:	89 da                	mov    %ebx,%edx
  802be3:	83 c4 1c             	add    $0x1c,%esp
  802be6:	5b                   	pop    %ebx
  802be7:	5e                   	pop    %esi
  802be8:	5f                   	pop    %edi
  802be9:	5d                   	pop    %ebp
  802bea:	c3                   	ret    
  802beb:	90                   	nop
  802bec:	89 fd                	mov    %edi,%ebp
  802bee:	85 ff                	test   %edi,%edi
  802bf0:	75 0b                	jne    802bfd <__umoddi3+0xe9>
  802bf2:	b8 01 00 00 00       	mov    $0x1,%eax
  802bf7:	31 d2                	xor    %edx,%edx
  802bf9:	f7 f7                	div    %edi
  802bfb:	89 c5                	mov    %eax,%ebp
  802bfd:	89 f0                	mov    %esi,%eax
  802bff:	31 d2                	xor    %edx,%edx
  802c01:	f7 f5                	div    %ebp
  802c03:	89 c8                	mov    %ecx,%eax
  802c05:	f7 f5                	div    %ebp
  802c07:	89 d0                	mov    %edx,%eax
  802c09:	e9 44 ff ff ff       	jmp    802b52 <__umoddi3+0x3e>
  802c0e:	66 90                	xchg   %ax,%ax
  802c10:	89 c8                	mov    %ecx,%eax
  802c12:	89 f2                	mov    %esi,%edx
  802c14:	83 c4 1c             	add    $0x1c,%esp
  802c17:	5b                   	pop    %ebx
  802c18:	5e                   	pop    %esi
  802c19:	5f                   	pop    %edi
  802c1a:	5d                   	pop    %ebp
  802c1b:	c3                   	ret    
  802c1c:	3b 04 24             	cmp    (%esp),%eax
  802c1f:	72 06                	jb     802c27 <__umoddi3+0x113>
  802c21:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802c25:	77 0f                	ja     802c36 <__umoddi3+0x122>
  802c27:	89 f2                	mov    %esi,%edx
  802c29:	29 f9                	sub    %edi,%ecx
  802c2b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802c2f:	89 14 24             	mov    %edx,(%esp)
  802c32:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802c36:	8b 44 24 04          	mov    0x4(%esp),%eax
  802c3a:	8b 14 24             	mov    (%esp),%edx
  802c3d:	83 c4 1c             	add    $0x1c,%esp
  802c40:	5b                   	pop    %ebx
  802c41:	5e                   	pop    %esi
  802c42:	5f                   	pop    %edi
  802c43:	5d                   	pop    %ebp
  802c44:	c3                   	ret    
  802c45:	8d 76 00             	lea    0x0(%esi),%esi
  802c48:	2b 04 24             	sub    (%esp),%eax
  802c4b:	19 fa                	sbb    %edi,%edx
  802c4d:	89 d1                	mov    %edx,%ecx
  802c4f:	89 c6                	mov    %eax,%esi
  802c51:	e9 71 ff ff ff       	jmp    802bc7 <__umoddi3+0xb3>
  802c56:	66 90                	xchg   %ax,%ax
  802c58:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802c5c:	72 ea                	jb     802c48 <__umoddi3+0x134>
  802c5e:	89 d9                	mov    %ebx,%ecx
  802c60:	e9 62 ff ff ff       	jmp    802bc7 <__umoddi3+0xb3>
