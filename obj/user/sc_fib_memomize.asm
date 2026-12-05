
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
  80005a:	e8 ef 15 00 00       	call   80164e <malloc>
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
  8000ac:	a1 4c 30 80 00       	mov    0x80304c,%eax
  8000b1:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  8000b6:	76 14                	jbe    8000cc <_main+0x94>
		panic("page alloc is invoked!!");
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	68 20 26 80 00       	push   $0x802620
  8000c0:	6a 19                	push   $0x19
  8000c2:	68 38 26 80 00       	push   $0x802638
  8000c7:	e8 5c 03 00 00       	call   800428 <_panic>

	free(memo);
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	e8 a5 15 00 00       	call   80167c <free>
  8000d7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000da:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000dd:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e3:	68 4f 26 80 00       	push   $0x80264f
  8000e8:	e8 7b 06 00 00       	call   800768 <atomic_cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000f0:	e8 fd 19 00 00       	call   801af2 <inctst>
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
  8001b8:	e8 2d 18 00 00       	call   8019ea <sys_getenvindex>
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
  8001d7:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e1:	8a 40 10             	mov    0x10(%eax),%al
  8001e4:	84 c0                	test   %al,%al
  8001e6:	74 0d                	je     8001f5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001e8:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ed:	83 c0 10             	add    $0x10,%eax
  8001f0:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001f5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001f9:	7e 0a                	jle    800205 <libmain+0x59>
		binaryname = argv[0];
  8001fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001fe:	8b 00                	mov    (%eax),%eax
  800200:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800205:	83 ec 08             	sub    $0x8,%esp
  800208:	ff 75 0c             	pushl  0xc(%ebp)
  80020b:	ff 75 08             	pushl  0x8(%ebp)
  80020e:	e8 25 fe ff ff       	call   800038 <_main>
  800213:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800216:	a1 00 30 80 00       	mov    0x803000,%eax
  80021b:	85 c0                	test   %eax,%eax
  80021d:	0f 84 d3 01 00 00    	je     8003f6 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800223:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800229:	bb e3 27 80 00       	mov    $0x8027e3,%ebx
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
  800261:	e8 84 19 00 00       	call   801bea <sys_utilities>
  800266:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800269:	e8 04 15 00 00       	call   801772 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	68 80 26 80 00       	push   $0x802680
  800276:	e8 7b 04 00 00       	call   8006f6 <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80027e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800281:	85 c0                	test   %eax,%eax
  800283:	74 58                	je     8002dd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800285:	e8 7e 19 00 00       	call   801c08 <sys_get_optimal_num_faults>
  80028a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80028d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800293:	bb 47 28 80 00       	mov    $0x802847,%ebx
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
  8002c0:	e8 25 19 00 00       	call   801bea <sys_utilities>
  8002c5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	ff 75 dc             	pushl  -0x24(%ebp)
  8002ce:	68 a8 26 80 00       	push   $0x8026a8
  8002d3:	e8 1e 04 00 00       	call   8006f6 <cprintf>
  8002d8:	83 c4 10             	add    $0x10,%esp
  8002db:	eb 59                	jmp    800336 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002dd:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e2:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002e8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ed:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002f3:	83 ec 04             	sub    $0x4,%esp
  8002f6:	52                   	push   %edx
  8002f7:	50                   	push   %eax
  8002f8:	68 cc 26 80 00       	push   $0x8026cc
  8002fd:	e8 f4 03 00 00       	call   8006f6 <cprintf>
  800302:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800305:	a1 20 30 80 00       	mov    0x803020,%eax
  80030a:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800310:	a1 20 30 80 00       	mov    0x803020,%eax
  800315:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80031b:	a1 20 30 80 00       	mov    0x803020,%eax
  800320:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800326:	51                   	push   %ecx
  800327:	52                   	push   %edx
  800328:	50                   	push   %eax
  800329:	68 f8 26 80 00       	push   $0x8026f8
  80032e:	e8 c3 03 00 00       	call   8006f6 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800336:	a1 20 30 80 00       	mov    0x803020,%eax
  80033b:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 55 27 80 00       	push   $0x802755
  80034a:	e8 a7 03 00 00       	call   8006f6 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800352:	83 ec 0c             	sub    $0xc,%esp
  800355:	68 6e 27 80 00       	push   $0x80276e
  80035a:	e8 97 03 00 00       	call   8006f6 <cprintf>
  80035f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800362:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800369:	eb 28                	jmp    800393 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80036b:	a1 20 30 80 00       	mov    0x803020,%eax
  800370:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800373:	81 c2 74 04 00 00    	add    $0x474,%edx
  800379:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80037c:	83 ec 04             	sub    $0x4,%esp
  80037f:	50                   	push   %eax
  800380:	ff 75 e4             	pushl  -0x1c(%ebp)
  800383:	68 8a 27 80 00       	push   $0x80278a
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
  80039c:	68 99 27 80 00       	push   $0x802799
  8003a1:	e8 50 03 00 00       	call   8006f6 <cprintf>
  8003a6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003a9:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ae:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003b4:	83 ec 08             	sub    $0x8,%esp
  8003b7:	50                   	push   %eax
  8003b8:	68 a0 27 80 00       	push   $0x8027a0
  8003bd:	e8 34 03 00 00       	call   8006f6 <cprintf>
  8003c2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ca:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8003d0:	83 ec 08             	sub    $0x8,%esp
  8003d3:	50                   	push   %eax
  8003d4:	68 c0 27 80 00       	push   $0x8027c0
  8003d9:	e8 18 03 00 00       	call   8006f6 <cprintf>
  8003de:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003e1:	83 ec 0c             	sub    $0xc,%esp
  8003e4:	68 80 26 80 00       	push   $0x802680
  8003e9:	e8 08 03 00 00       	call   8006f6 <cprintf>
  8003ee:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003f1:	e8 96 13 00 00       	call   80178c <sys_unlock_cons>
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
  80040f:	e8 a2 15 00 00       	call   8019b6 <sys_destroy_env>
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
  800420:	e8 f7 15 00 00       	call   801a1c <sys_exit_env>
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
  800437:	a1 28 31 80 00       	mov    0x803128,%eax
  80043c:	85 c0                	test   %eax,%eax
  80043e:	74 16                	je     800456 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800440:	a1 28 31 80 00       	mov    0x803128,%eax
  800445:	83 ec 08             	sub    $0x8,%esp
  800448:	50                   	push   %eax
  800449:	68 ac 28 80 00       	push   $0x8028ac
  80044e:	e8 a3 02 00 00       	call   8006f6 <cprintf>
  800453:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800456:	a1 04 30 80 00       	mov    0x803004,%eax
  80045b:	83 ec 0c             	sub    $0xc,%esp
  80045e:	ff 75 0c             	pushl  0xc(%ebp)
  800461:	ff 75 08             	pushl  0x8(%ebp)
  800464:	50                   	push   %eax
  800465:	68 b4 28 80 00       	push   $0x8028b4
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
  80048b:	68 dc 28 80 00       	push   $0x8028dc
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
  8004a5:	a1 20 30 80 00       	mov    0x803020,%eax
  8004aa:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b3:	39 c2                	cmp    %eax,%edx
  8004b5:	74 14                	je     8004cb <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8004b7:	83 ec 04             	sub    $0x4,%esp
  8004ba:	68 e0 28 80 00       	push   $0x8028e0
  8004bf:	6a 26                	push   $0x26
  8004c1:	68 2c 29 80 00       	push   $0x80292c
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
  80050b:	a1 20 30 80 00       	mov    0x803020,%eax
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
  80052b:	a1 20 30 80 00       	mov    0x803020,%eax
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
  800574:	a1 20 30 80 00       	mov    0x803020,%eax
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
  80058f:	68 38 29 80 00       	push   $0x802938
  800594:	6a 3a                	push   $0x3a
  800596:	68 2c 29 80 00       	push   $0x80292c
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
  8005bf:	a1 20 30 80 00       	mov    0x803020,%eax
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
  8005e5:	a1 20 30 80 00       	mov    0x803020,%eax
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
  800602:	68 8c 29 80 00       	push   $0x80298c
  800607:	6a 44                	push   $0x44
  800609:	68 2c 29 80 00       	push   $0x80292c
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
  800642:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800648:	a0 40 30 80 00       	mov    0x803040,%al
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
  800661:	e8 c8 10 00 00       	call   80172e <sys_cputs>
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
  8006be:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8006c4:	a0 40 30 80 00       	mov    0x803040,%al
  8006c9:	0f b6 c0             	movzbl %al,%eax
  8006cc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8006d2:	52                   	push   %edx
  8006d3:	50                   	push   %eax
  8006d4:	51                   	push   %ecx
  8006d5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006db:	83 c0 08             	add    $0x8,%eax
  8006de:	50                   	push   %eax
  8006df:	e8 4a 10 00 00       	call   80172e <sys_cputs>
  8006e4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006e7:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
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
  8006fc:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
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
  800729:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800730:	8b 45 08             	mov    0x8(%ebp),%eax
  800733:	c1 e0 08             	shl    $0x8,%eax
  800736:	a3 2c 31 80 00       	mov    %eax,0x80312c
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
  800759:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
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
  80076e:	e8 ff 0f 00 00       	call   801772 <sys_lock_cons>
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
  80078e:	e8 f9 0f 00 00       	call   80178c <sys_unlock_cons>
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
  8007d8:	e8 c7 1b 00 00       	call   8023a4 <__udivdi3>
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
  800828:	e8 87 1c 00 00       	call   8024b4 <__umoddi3>
  80082d:	83 c4 10             	add    $0x10,%esp
  800830:	05 f4 2b 80 00       	add    $0x802bf4,%eax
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
  800983:	8b 04 85 18 2c 80 00 	mov    0x802c18(,%eax,4),%eax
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
  800a64:	8b 34 9d 60 2a 80 00 	mov    0x802a60(,%ebx,4),%esi
  800a6b:	85 f6                	test   %esi,%esi
  800a6d:	75 19                	jne    800a88 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a6f:	53                   	push   %ebx
  800a70:	68 05 2c 80 00       	push   $0x802c05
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
  800a89:	68 0e 2c 80 00       	push   $0x802c0e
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
  800ab6:	be 11 2c 80 00       	mov    $0x802c11,%esi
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
  800cae:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800cb5:	eb 2c                	jmp    800ce3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800cb7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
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
  8015e1:	a1 08 30 80 00       	mov    0x803008,%eax
  8015e6:	85 c0                	test   %eax,%eax
  8015e8:	74 2d                	je     801617 <uheap_init+0x3c>
	{
		buddy_init();
  8015ea:	e8 87 06 00 00       	call   801c76 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015ef:	e8 31 05 00 00       	call   801b25 <sys_get_uheap_strategy>
  8015f4:	a3 48 30 80 00       	mov    %eax,0x803048
		uheapPageAllocStart = USER_HEAP_START;
  8015f9:	c7 05 20 31 80 00 00 	movl   $0x80000000,0x803120
  801600:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801603:	c7 05 4c 30 80 00 00 	movl   $0x80000000,0x80304c
  80160a:	00 00 80 
		__firstTimeFlag = 0;
  80160d:	c7 05 08 30 80 00 00 	movl   $0x0,0x803008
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
  80161d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801620:	83 ec 04             	sub    $0x4,%esp
  801623:	68 88 2d 80 00       	push   $0x802d88
  801628:	6a 25                	push   $0x25
  80162a:	68 b9 2d 80 00       	push   $0x802db9
  80162f:	e8 f4 ed ff ff       	call   800428 <_panic>

00801634 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801634:	55                   	push   %ebp
  801635:	89 e5                	mov    %esp,%ebp
  801637:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  80163a:	83 ec 04             	sub    $0x4,%esp
  80163d:	68 c8 2d 80 00       	push   $0x802dc8
  801642:	6a 2f                	push   $0x2f
  801644:	68 b9 2d 80 00       	push   $0x802db9
  801649:	e8 da ed ff ff       	call   800428 <_panic>

0080164e <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80164e:	55                   	push   %ebp
  80164f:	89 e5                	mov    %esp,%ebp
  801651:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801654:	e8 82 ff ff ff       	call   8015db <uheap_init>
	if (size == 0) return NULL ;
  801659:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80165d:	75 07                	jne    801666 <malloc+0x18>
  80165f:	b8 00 00 00 00       	mov    $0x0,%eax
  801664:	eb 14                	jmp    80167a <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801666:	83 ec 04             	sub    $0x4,%esp
  801669:	68 fc 2d 80 00       	push   $0x802dfc
  80166e:	6a 43                	push   $0x43
  801670:	68 b9 2d 80 00       	push   $0x802db9
  801675:	e8 ae ed ff ff       	call   800428 <_panic>
}
  80167a:	c9                   	leave  
  80167b:	c3                   	ret    

0080167c <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80167c:	55                   	push   %ebp
  80167d:	89 e5                	mov    %esp,%ebp
  80167f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801682:	83 ec 04             	sub    $0x4,%esp
  801685:	68 24 2e 80 00       	push   $0x802e24
  80168a:	6a 4e                	push   $0x4e
  80168c:	68 b9 2d 80 00       	push   $0x802db9
  801691:	e8 92 ed ff ff       	call   800428 <_panic>

00801696 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801696:	55                   	push   %ebp
  801697:	89 e5                	mov    %esp,%ebp
  801699:	83 ec 18             	sub    $0x18,%esp
  80169c:	8b 45 10             	mov    0x10(%ebp),%eax
  80169f:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016a2:	e8 34 ff ff ff       	call   8015db <uheap_init>
	if (size == 0) return NULL ;
  8016a7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8016ab:	75 07                	jne    8016b4 <smalloc+0x1e>
  8016ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8016b2:	eb 14                	jmp    8016c8 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8016b4:	83 ec 04             	sub    $0x4,%esp
  8016b7:	68 48 2e 80 00       	push   $0x802e48
  8016bc:	6a 5f                	push   $0x5f
  8016be:	68 b9 2d 80 00       	push   $0x802db9
  8016c3:	e8 60 ed ff ff       	call   800428 <_panic>
}
  8016c8:	c9                   	leave  
  8016c9:	c3                   	ret    

008016ca <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8016ca:	55                   	push   %ebp
  8016cb:	89 e5                	mov    %esp,%ebp
  8016cd:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016d0:	e8 06 ff ff ff       	call   8015db <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8016d5:	83 ec 04             	sub    $0x4,%esp
  8016d8:	68 70 2e 80 00       	push   $0x802e70
  8016dd:	6a 6f                	push   $0x6f
  8016df:	68 b9 2d 80 00       	push   $0x802db9
  8016e4:	e8 3f ed ff ff       	call   800428 <_panic>

008016e9 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8016e9:	55                   	push   %ebp
  8016ea:	89 e5                	mov    %esp,%ebp
  8016ec:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8016ef:	83 ec 04             	sub    $0x4,%esp
  8016f2:	68 94 2e 80 00       	push   $0x802e94
  8016f7:	6a 7e                	push   $0x7e
  8016f9:	68 b9 2d 80 00       	push   $0x802db9
  8016fe:	e8 25 ed ff ff       	call   800428 <_panic>

00801703 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801703:	55                   	push   %ebp
  801704:	89 e5                	mov    %esp,%ebp
  801706:	57                   	push   %edi
  801707:	56                   	push   %esi
  801708:	53                   	push   %ebx
  801709:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80170c:	8b 45 08             	mov    0x8(%ebp),%eax
  80170f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801712:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801715:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801718:	8b 7d 18             	mov    0x18(%ebp),%edi
  80171b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80171e:	cd 30                	int    $0x30
  801720:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801723:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801726:	83 c4 10             	add    $0x10,%esp
  801729:	5b                   	pop    %ebx
  80172a:	5e                   	pop    %esi
  80172b:	5f                   	pop    %edi
  80172c:	5d                   	pop    %ebp
  80172d:	c3                   	ret    

0080172e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80172e:	55                   	push   %ebp
  80172f:	89 e5                	mov    %esp,%ebp
  801731:	83 ec 04             	sub    $0x4,%esp
  801734:	8b 45 10             	mov    0x10(%ebp),%eax
  801737:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80173a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80173d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
  801744:	6a 00                	push   $0x0
  801746:	51                   	push   %ecx
  801747:	52                   	push   %edx
  801748:	ff 75 0c             	pushl  0xc(%ebp)
  80174b:	50                   	push   %eax
  80174c:	6a 00                	push   $0x0
  80174e:	e8 b0 ff ff ff       	call   801703 <syscall>
  801753:	83 c4 18             	add    $0x18,%esp
}
  801756:	90                   	nop
  801757:	c9                   	leave  
  801758:	c3                   	ret    

00801759 <sys_cgetc>:

int
sys_cgetc(void)
{
  801759:	55                   	push   %ebp
  80175a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80175c:	6a 00                	push   $0x0
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	6a 02                	push   $0x2
  801768:	e8 96 ff ff ff       	call   801703 <syscall>
  80176d:	83 c4 18             	add    $0x18,%esp
}
  801770:	c9                   	leave  
  801771:	c3                   	ret    

00801772 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801775:	6a 00                	push   $0x0
  801777:	6a 00                	push   $0x0
  801779:	6a 00                	push   $0x0
  80177b:	6a 00                	push   $0x0
  80177d:	6a 00                	push   $0x0
  80177f:	6a 03                	push   $0x3
  801781:	e8 7d ff ff ff       	call   801703 <syscall>
  801786:	83 c4 18             	add    $0x18,%esp
}
  801789:	90                   	nop
  80178a:	c9                   	leave  
  80178b:	c3                   	ret    

0080178c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80178c:	55                   	push   %ebp
  80178d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80178f:	6a 00                	push   $0x0
  801791:	6a 00                	push   $0x0
  801793:	6a 00                	push   $0x0
  801795:	6a 00                	push   $0x0
  801797:	6a 00                	push   $0x0
  801799:	6a 04                	push   $0x4
  80179b:	e8 63 ff ff ff       	call   801703 <syscall>
  8017a0:	83 c4 18             	add    $0x18,%esp
}
  8017a3:	90                   	nop
  8017a4:	c9                   	leave  
  8017a5:	c3                   	ret    

008017a6 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8017a6:	55                   	push   %ebp
  8017a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8017a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8017af:	6a 00                	push   $0x0
  8017b1:	6a 00                	push   $0x0
  8017b3:	6a 00                	push   $0x0
  8017b5:	52                   	push   %edx
  8017b6:	50                   	push   %eax
  8017b7:	6a 08                	push   $0x8
  8017b9:	e8 45 ff ff ff       	call   801703 <syscall>
  8017be:	83 c4 18             	add    $0x18,%esp
}
  8017c1:	c9                   	leave  
  8017c2:	c3                   	ret    

008017c3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017c3:	55                   	push   %ebp
  8017c4:	89 e5                	mov    %esp,%ebp
  8017c6:	56                   	push   %esi
  8017c7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017c8:	8b 75 18             	mov    0x18(%ebp),%esi
  8017cb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017ce:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d7:	56                   	push   %esi
  8017d8:	53                   	push   %ebx
  8017d9:	51                   	push   %ecx
  8017da:	52                   	push   %edx
  8017db:	50                   	push   %eax
  8017dc:	6a 09                	push   $0x9
  8017de:	e8 20 ff ff ff       	call   801703 <syscall>
  8017e3:	83 c4 18             	add    $0x18,%esp
}
  8017e6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017e9:	5b                   	pop    %ebx
  8017ea:	5e                   	pop    %esi
  8017eb:	5d                   	pop    %ebp
  8017ec:	c3                   	ret    

008017ed <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017ed:	55                   	push   %ebp
  8017ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	ff 75 08             	pushl  0x8(%ebp)
  8017fb:	6a 0a                	push   $0xa
  8017fd:	e8 01 ff ff ff       	call   801703 <syscall>
  801802:	83 c4 18             	add    $0x18,%esp
}
  801805:	c9                   	leave  
  801806:	c3                   	ret    

00801807 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801807:	55                   	push   %ebp
  801808:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	ff 75 0c             	pushl  0xc(%ebp)
  801813:	ff 75 08             	pushl  0x8(%ebp)
  801816:	6a 0b                	push   $0xb
  801818:	e8 e6 fe ff ff       	call   801703 <syscall>
  80181d:	83 c4 18             	add    $0x18,%esp
}
  801820:	c9                   	leave  
  801821:	c3                   	ret    

00801822 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801822:	55                   	push   %ebp
  801823:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 0c                	push   $0xc
  801831:	e8 cd fe ff ff       	call   801703 <syscall>
  801836:	83 c4 18             	add    $0x18,%esp
}
  801839:	c9                   	leave  
  80183a:	c3                   	ret    

0080183b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80183b:	55                   	push   %ebp
  80183c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80183e:	6a 00                	push   $0x0
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 0d                	push   $0xd
  80184a:	e8 b4 fe ff ff       	call   801703 <syscall>
  80184f:	83 c4 18             	add    $0x18,%esp
}
  801852:	c9                   	leave  
  801853:	c3                   	ret    

00801854 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801854:	55                   	push   %ebp
  801855:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801857:	6a 00                	push   $0x0
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 0e                	push   $0xe
  801863:	e8 9b fe ff ff       	call   801703 <syscall>
  801868:	83 c4 18             	add    $0x18,%esp
}
  80186b:	c9                   	leave  
  80186c:	c3                   	ret    

0080186d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80186d:	55                   	push   %ebp
  80186e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801870:	6a 00                	push   $0x0
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	6a 00                	push   $0x0
  801878:	6a 00                	push   $0x0
  80187a:	6a 0f                	push   $0xf
  80187c:	e8 82 fe ff ff       	call   801703 <syscall>
  801881:	83 c4 18             	add    $0x18,%esp
}
  801884:	c9                   	leave  
  801885:	c3                   	ret    

00801886 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801886:	55                   	push   %ebp
  801887:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	6a 00                	push   $0x0
  801891:	ff 75 08             	pushl  0x8(%ebp)
  801894:	6a 10                	push   $0x10
  801896:	e8 68 fe ff ff       	call   801703 <syscall>
  80189b:	83 c4 18             	add    $0x18,%esp
}
  80189e:	c9                   	leave  
  80189f:	c3                   	ret    

008018a0 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8018a0:	55                   	push   %ebp
  8018a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8018a3:	6a 00                	push   $0x0
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 11                	push   $0x11
  8018af:	e8 4f fe ff ff       	call   801703 <syscall>
  8018b4:	83 c4 18             	add    $0x18,%esp
}
  8018b7:	90                   	nop
  8018b8:	c9                   	leave  
  8018b9:	c3                   	ret    

008018ba <sys_cputc>:

void
sys_cputc(const char c)
{
  8018ba:	55                   	push   %ebp
  8018bb:	89 e5                	mov    %esp,%ebp
  8018bd:	83 ec 04             	sub    $0x4,%esp
  8018c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018c6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 00                	push   $0x0
  8018d2:	50                   	push   %eax
  8018d3:	6a 01                	push   $0x1
  8018d5:	e8 29 fe ff ff       	call   801703 <syscall>
  8018da:	83 c4 18             	add    $0x18,%esp
}
  8018dd:	90                   	nop
  8018de:	c9                   	leave  
  8018df:	c3                   	ret    

008018e0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018e0:	55                   	push   %ebp
  8018e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 14                	push   $0x14
  8018ef:	e8 0f fe ff ff       	call   801703 <syscall>
  8018f4:	83 c4 18             	add    $0x18,%esp
}
  8018f7:	90                   	nop
  8018f8:	c9                   	leave  
  8018f9:	c3                   	ret    

008018fa <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018fa:	55                   	push   %ebp
  8018fb:	89 e5                	mov    %esp,%ebp
  8018fd:	83 ec 04             	sub    $0x4,%esp
  801900:	8b 45 10             	mov    0x10(%ebp),%eax
  801903:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801906:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801909:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80190d:	8b 45 08             	mov    0x8(%ebp),%eax
  801910:	6a 00                	push   $0x0
  801912:	51                   	push   %ecx
  801913:	52                   	push   %edx
  801914:	ff 75 0c             	pushl  0xc(%ebp)
  801917:	50                   	push   %eax
  801918:	6a 15                	push   $0x15
  80191a:	e8 e4 fd ff ff       	call   801703 <syscall>
  80191f:	83 c4 18             	add    $0x18,%esp
}
  801922:	c9                   	leave  
  801923:	c3                   	ret    

00801924 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801924:	55                   	push   %ebp
  801925:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801927:	8b 55 10             	mov    0x10(%ebp),%edx
  80192a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192d:	6a 00                	push   $0x0
  80192f:	6a 00                	push   $0x0
  801931:	52                   	push   %edx
  801932:	50                   	push   %eax
  801933:	ff 75 08             	pushl  0x8(%ebp)
  801936:	6a 16                	push   $0x16
  801938:	e8 c6 fd ff ff       	call   801703 <syscall>
  80193d:	83 c4 18             	add    $0x18,%esp
}
  801940:	c9                   	leave  
  801941:	c3                   	ret    

00801942 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801942:	55                   	push   %ebp
  801943:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801945:	8b 55 0c             	mov    0xc(%ebp),%edx
  801948:	8b 45 08             	mov    0x8(%ebp),%eax
  80194b:	6a 00                	push   $0x0
  80194d:	6a 00                	push   $0x0
  80194f:	6a 00                	push   $0x0
  801951:	52                   	push   %edx
  801952:	50                   	push   %eax
  801953:	6a 17                	push   $0x17
  801955:	e8 a9 fd ff ff       	call   801703 <syscall>
  80195a:	83 c4 18             	add    $0x18,%esp
}
  80195d:	c9                   	leave  
  80195e:	c3                   	ret    

0080195f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80195f:	55                   	push   %ebp
  801960:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801962:	8b 55 0c             	mov    0xc(%ebp),%edx
  801965:	8b 45 08             	mov    0x8(%ebp),%eax
  801968:	6a 00                	push   $0x0
  80196a:	6a 00                	push   $0x0
  80196c:	6a 00                	push   $0x0
  80196e:	52                   	push   %edx
  80196f:	50                   	push   %eax
  801970:	6a 18                	push   $0x18
  801972:	e8 8c fd ff ff       	call   801703 <syscall>
  801977:	83 c4 18             	add    $0x18,%esp
}
  80197a:	c9                   	leave  
  80197b:	c3                   	ret    

0080197c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80197c:	55                   	push   %ebp
  80197d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80197f:	8b 45 08             	mov    0x8(%ebp),%eax
  801982:	6a 00                	push   $0x0
  801984:	ff 75 14             	pushl  0x14(%ebp)
  801987:	ff 75 10             	pushl  0x10(%ebp)
  80198a:	ff 75 0c             	pushl  0xc(%ebp)
  80198d:	50                   	push   %eax
  80198e:	6a 19                	push   $0x19
  801990:	e8 6e fd ff ff       	call   801703 <syscall>
  801995:	83 c4 18             	add    $0x18,%esp
}
  801998:	c9                   	leave  
  801999:	c3                   	ret    

0080199a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80199a:	55                   	push   %ebp
  80199b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80199d:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	50                   	push   %eax
  8019a9:	6a 1a                	push   $0x1a
  8019ab:	e8 53 fd ff ff       	call   801703 <syscall>
  8019b0:	83 c4 18             	add    $0x18,%esp
}
  8019b3:	90                   	nop
  8019b4:	c9                   	leave  
  8019b5:	c3                   	ret    

008019b6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019b6:	55                   	push   %ebp
  8019b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bc:	6a 00                	push   $0x0
  8019be:	6a 00                	push   $0x0
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	50                   	push   %eax
  8019c5:	6a 1b                	push   $0x1b
  8019c7:	e8 37 fd ff ff       	call   801703 <syscall>
  8019cc:	83 c4 18             	add    $0x18,%esp
}
  8019cf:	c9                   	leave  
  8019d0:	c3                   	ret    

008019d1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019d1:	55                   	push   %ebp
  8019d2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 05                	push   $0x5
  8019e0:	e8 1e fd ff ff       	call   801703 <syscall>
  8019e5:	83 c4 18             	add    $0x18,%esp
}
  8019e8:	c9                   	leave  
  8019e9:	c3                   	ret    

008019ea <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019ea:	55                   	push   %ebp
  8019eb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019ed:	6a 00                	push   $0x0
  8019ef:	6a 00                	push   $0x0
  8019f1:	6a 00                	push   $0x0
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 00                	push   $0x0
  8019f7:	6a 06                	push   $0x6
  8019f9:	e8 05 fd ff ff       	call   801703 <syscall>
  8019fe:	83 c4 18             	add    $0x18,%esp
}
  801a01:	c9                   	leave  
  801a02:	c3                   	ret    

00801a03 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a03:	55                   	push   %ebp
  801a04:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a06:	6a 00                	push   $0x0
  801a08:	6a 00                	push   $0x0
  801a0a:	6a 00                	push   $0x0
  801a0c:	6a 00                	push   $0x0
  801a0e:	6a 00                	push   $0x0
  801a10:	6a 07                	push   $0x7
  801a12:	e8 ec fc ff ff       	call   801703 <syscall>
  801a17:	83 c4 18             	add    $0x18,%esp
}
  801a1a:	c9                   	leave  
  801a1b:	c3                   	ret    

00801a1c <sys_exit_env>:


void sys_exit_env(void)
{
  801a1c:	55                   	push   %ebp
  801a1d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a1f:	6a 00                	push   $0x0
  801a21:	6a 00                	push   $0x0
  801a23:	6a 00                	push   $0x0
  801a25:	6a 00                	push   $0x0
  801a27:	6a 00                	push   $0x0
  801a29:	6a 1c                	push   $0x1c
  801a2b:	e8 d3 fc ff ff       	call   801703 <syscall>
  801a30:	83 c4 18             	add    $0x18,%esp
}
  801a33:	90                   	nop
  801a34:	c9                   	leave  
  801a35:	c3                   	ret    

00801a36 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a36:	55                   	push   %ebp
  801a37:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a39:	6a 00                	push   $0x0
  801a3b:	6a 00                	push   $0x0
  801a3d:	ff 75 10             	pushl  0x10(%ebp)
  801a40:	ff 75 0c             	pushl  0xc(%ebp)
  801a43:	ff 75 08             	pushl  0x8(%ebp)
  801a46:	6a 13                	push   $0x13
  801a48:	e8 b6 fc ff ff       	call   801703 <syscall>
  801a4d:	83 c4 18             	add    $0x18,%esp
	return ;
  801a50:	90                   	nop
}
  801a51:	c9                   	leave  
  801a52:	c3                   	ret    

00801a53 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a53:	55                   	push   %ebp
  801a54:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a56:	6a 00                	push   $0x0
  801a58:	6a 00                	push   $0x0
  801a5a:	6a 00                	push   $0x0
  801a5c:	6a 00                	push   $0x0
  801a5e:	6a 00                	push   $0x0
  801a60:	6a 1e                	push   $0x1e
  801a62:	e8 9c fc ff ff       	call   801703 <syscall>
  801a67:	83 c4 18             	add    $0x18,%esp
}
  801a6a:	c9                   	leave  
  801a6b:	c3                   	ret    

00801a6c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a6c:	55                   	push   %ebp
  801a6d:	89 e5                	mov    %esp,%ebp
  801a6f:	83 ec 04             	sub    $0x4,%esp
  801a72:	8b 45 08             	mov    0x8(%ebp),%eax
  801a75:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a78:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 00                	push   $0x0
  801a82:	6a 00                	push   $0x0
  801a84:	50                   	push   %eax
  801a85:	6a 1f                	push   $0x1f
  801a87:	e8 77 fc ff ff       	call   801703 <syscall>
  801a8c:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8f:	90                   	nop
}
  801a90:	c9                   	leave  
  801a91:	c3                   	ret    

00801a92 <rsttst>:
void rsttst()
{
  801a92:	55                   	push   %ebp
  801a93:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a95:	6a 00                	push   $0x0
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 00                	push   $0x0
  801a9f:	6a 21                	push   $0x21
  801aa1:	e8 5d fc ff ff       	call   801703 <syscall>
  801aa6:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa9:	90                   	nop
}
  801aaa:	c9                   	leave  
  801aab:	c3                   	ret    

00801aac <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801aac:	55                   	push   %ebp
  801aad:	89 e5                	mov    %esp,%ebp
  801aaf:	83 ec 04             	sub    $0x4,%esp
  801ab2:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801ab8:	8b 55 18             	mov    0x18(%ebp),%edx
  801abb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801abf:	52                   	push   %edx
  801ac0:	50                   	push   %eax
  801ac1:	ff 75 10             	pushl  0x10(%ebp)
  801ac4:	ff 75 0c             	pushl  0xc(%ebp)
  801ac7:	ff 75 08             	pushl  0x8(%ebp)
  801aca:	6a 20                	push   $0x20
  801acc:	e8 32 fc ff ff       	call   801703 <syscall>
  801ad1:	83 c4 18             	add    $0x18,%esp
	return ;
  801ad4:	90                   	nop
}
  801ad5:	c9                   	leave  
  801ad6:	c3                   	ret    

00801ad7 <chktst>:
void chktst(uint32 n)
{
  801ad7:	55                   	push   %ebp
  801ad8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801ada:	6a 00                	push   $0x0
  801adc:	6a 00                	push   $0x0
  801ade:	6a 00                	push   $0x0
  801ae0:	6a 00                	push   $0x0
  801ae2:	ff 75 08             	pushl  0x8(%ebp)
  801ae5:	6a 22                	push   $0x22
  801ae7:	e8 17 fc ff ff       	call   801703 <syscall>
  801aec:	83 c4 18             	add    $0x18,%esp
	return ;
  801aef:	90                   	nop
}
  801af0:	c9                   	leave  
  801af1:	c3                   	ret    

00801af2 <inctst>:

void inctst()
{
  801af2:	55                   	push   %ebp
  801af3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801af5:	6a 00                	push   $0x0
  801af7:	6a 00                	push   $0x0
  801af9:	6a 00                	push   $0x0
  801afb:	6a 00                	push   $0x0
  801afd:	6a 00                	push   $0x0
  801aff:	6a 23                	push   $0x23
  801b01:	e8 fd fb ff ff       	call   801703 <syscall>
  801b06:	83 c4 18             	add    $0x18,%esp
	return ;
  801b09:	90                   	nop
}
  801b0a:	c9                   	leave  
  801b0b:	c3                   	ret    

00801b0c <gettst>:
uint32 gettst()
{
  801b0c:	55                   	push   %ebp
  801b0d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b0f:	6a 00                	push   $0x0
  801b11:	6a 00                	push   $0x0
  801b13:	6a 00                	push   $0x0
  801b15:	6a 00                	push   $0x0
  801b17:	6a 00                	push   $0x0
  801b19:	6a 24                	push   $0x24
  801b1b:	e8 e3 fb ff ff       	call   801703 <syscall>
  801b20:	83 c4 18             	add    $0x18,%esp
}
  801b23:	c9                   	leave  
  801b24:	c3                   	ret    

00801b25 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b25:	55                   	push   %ebp
  801b26:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b28:	6a 00                	push   $0x0
  801b2a:	6a 00                	push   $0x0
  801b2c:	6a 00                	push   $0x0
  801b2e:	6a 00                	push   $0x0
  801b30:	6a 00                	push   $0x0
  801b32:	6a 25                	push   $0x25
  801b34:	e8 ca fb ff ff       	call   801703 <syscall>
  801b39:	83 c4 18             	add    $0x18,%esp
  801b3c:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b41:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b46:	c9                   	leave  
  801b47:	c3                   	ret    

00801b48 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b48:	55                   	push   %ebp
  801b49:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4e:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b53:	6a 00                	push   $0x0
  801b55:	6a 00                	push   $0x0
  801b57:	6a 00                	push   $0x0
  801b59:	6a 00                	push   $0x0
  801b5b:	ff 75 08             	pushl  0x8(%ebp)
  801b5e:	6a 26                	push   $0x26
  801b60:	e8 9e fb ff ff       	call   801703 <syscall>
  801b65:	83 c4 18             	add    $0x18,%esp
	return ;
  801b68:	90                   	nop
}
  801b69:	c9                   	leave  
  801b6a:	c3                   	ret    

00801b6b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b6b:	55                   	push   %ebp
  801b6c:	89 e5                	mov    %esp,%ebp
  801b6e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b6f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b72:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b75:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b78:	8b 45 08             	mov    0x8(%ebp),%eax
  801b7b:	6a 00                	push   $0x0
  801b7d:	53                   	push   %ebx
  801b7e:	51                   	push   %ecx
  801b7f:	52                   	push   %edx
  801b80:	50                   	push   %eax
  801b81:	6a 27                	push   $0x27
  801b83:	e8 7b fb ff ff       	call   801703 <syscall>
  801b88:	83 c4 18             	add    $0x18,%esp
}
  801b8b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b8e:	c9                   	leave  
  801b8f:	c3                   	ret    

00801b90 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b90:	55                   	push   %ebp
  801b91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b93:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b96:	8b 45 08             	mov    0x8(%ebp),%eax
  801b99:	6a 00                	push   $0x0
  801b9b:	6a 00                	push   $0x0
  801b9d:	6a 00                	push   $0x0
  801b9f:	52                   	push   %edx
  801ba0:	50                   	push   %eax
  801ba1:	6a 28                	push   $0x28
  801ba3:	e8 5b fb ff ff       	call   801703 <syscall>
  801ba8:	83 c4 18             	add    $0x18,%esp
}
  801bab:	c9                   	leave  
  801bac:	c3                   	ret    

00801bad <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801bad:	55                   	push   %ebp
  801bae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801bb0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bb3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bb6:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb9:	6a 00                	push   $0x0
  801bbb:	51                   	push   %ecx
  801bbc:	ff 75 10             	pushl  0x10(%ebp)
  801bbf:	52                   	push   %edx
  801bc0:	50                   	push   %eax
  801bc1:	6a 29                	push   $0x29
  801bc3:	e8 3b fb ff ff       	call   801703 <syscall>
  801bc8:	83 c4 18             	add    $0x18,%esp
}
  801bcb:	c9                   	leave  
  801bcc:	c3                   	ret    

00801bcd <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bcd:	55                   	push   %ebp
  801bce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bd0:	6a 00                	push   $0x0
  801bd2:	6a 00                	push   $0x0
  801bd4:	ff 75 10             	pushl  0x10(%ebp)
  801bd7:	ff 75 0c             	pushl  0xc(%ebp)
  801bda:	ff 75 08             	pushl  0x8(%ebp)
  801bdd:	6a 12                	push   $0x12
  801bdf:	e8 1f fb ff ff       	call   801703 <syscall>
  801be4:	83 c4 18             	add    $0x18,%esp
	return ;
  801be7:	90                   	nop
}
  801be8:	c9                   	leave  
  801be9:	c3                   	ret    

00801bea <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bea:	55                   	push   %ebp
  801beb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bed:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf3:	6a 00                	push   $0x0
  801bf5:	6a 00                	push   $0x0
  801bf7:	6a 00                	push   $0x0
  801bf9:	52                   	push   %edx
  801bfa:	50                   	push   %eax
  801bfb:	6a 2a                	push   $0x2a
  801bfd:	e8 01 fb ff ff       	call   801703 <syscall>
  801c02:	83 c4 18             	add    $0x18,%esp
	return;
  801c05:	90                   	nop
}
  801c06:	c9                   	leave  
  801c07:	c3                   	ret    

00801c08 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c08:	55                   	push   %ebp
  801c09:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c0b:	6a 00                	push   $0x0
  801c0d:	6a 00                	push   $0x0
  801c0f:	6a 00                	push   $0x0
  801c11:	6a 00                	push   $0x0
  801c13:	6a 00                	push   $0x0
  801c15:	6a 2b                	push   $0x2b
  801c17:	e8 e7 fa ff ff       	call   801703 <syscall>
  801c1c:	83 c4 18             	add    $0x18,%esp
}
  801c1f:	c9                   	leave  
  801c20:	c3                   	ret    

00801c21 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c21:	55                   	push   %ebp
  801c22:	89 e5                	mov    %esp,%ebp
  801c24:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c27:	83 ec 04             	sub    $0x4,%esp
  801c2a:	68 b8 2e 80 00       	push   $0x802eb8
  801c2f:	68 0a 01 00 00       	push   $0x10a
  801c34:	68 c8 2e 80 00       	push   $0x802ec8
  801c39:	e8 ea e7 ff ff       	call   800428 <_panic>

00801c3e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c3e:	55                   	push   %ebp
  801c3f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c41:	6a 00                	push   $0x0
  801c43:	6a 00                	push   $0x0
  801c45:	6a 00                	push   $0x0
  801c47:	ff 75 0c             	pushl  0xc(%ebp)
  801c4a:	ff 75 08             	pushl  0x8(%ebp)
  801c4d:	6a 33                	push   $0x33
  801c4f:	e8 af fa ff ff       	call   801703 <syscall>
  801c54:	83 c4 18             	add    $0x18,%esp
	return;
  801c57:	90                   	nop
}
  801c58:	c9                   	leave  
  801c59:	c3                   	ret    

00801c5a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c5a:	55                   	push   %ebp
  801c5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c5d:	6a 00                	push   $0x0
  801c5f:	6a 00                	push   $0x0
  801c61:	6a 00                	push   $0x0
  801c63:	ff 75 0c             	pushl  0xc(%ebp)
  801c66:	ff 75 08             	pushl  0x8(%ebp)
  801c69:	6a 34                	push   $0x34
  801c6b:	e8 93 fa ff ff       	call   801703 <syscall>
  801c70:	83 c4 18             	add    $0x18,%esp
	return ;
  801c73:	90                   	nop
}
  801c74:	c9                   	leave  
  801c75:	c3                   	ret    

00801c76 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801c76:	55                   	push   %ebp
  801c77:	89 e5                	mov    %esp,%ebp
  801c79:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801c7c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801c83:	eb 36                	jmp    801cbb <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801c85:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c88:	c1 e0 04             	shl    $0x4,%eax
  801c8b:	05 60 30 80 00       	add    $0x803060,%eax
  801c90:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801c96:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c99:	c1 e0 04             	shl    $0x4,%eax
  801c9c:	05 64 30 80 00       	add    $0x803064,%eax
  801ca1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801ca7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801caa:	c1 e0 04             	shl    $0x4,%eax
  801cad:	05 6c 30 80 00       	add    $0x80306c,%eax
  801cb2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801cb8:	ff 45 fc             	incl   -0x4(%ebp)
  801cbb:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801cbf:	7e c4                	jle    801c85 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801cc1:	90                   	nop
  801cc2:	c9                   	leave  
  801cc3:	c3                   	ret    

00801cc4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801cc4:	55                   	push   %ebp
  801cc5:	89 e5                	mov    %esp,%ebp
  801cc7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801cca:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801cd1:	eb 24                	jmp    801cf7 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801cd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd6:	c1 e0 04             	shl    $0x4,%eax
  801cd9:	05 6c 30 80 00       	add    $0x80306c,%eax
  801cde:	8b 00                	mov    (%eax),%eax
  801ce0:	83 ec 04             	sub    $0x4,%esp
  801ce3:	50                   	push   %eax
  801ce4:	ff 75 f4             	pushl  -0xc(%ebp)
  801ce7:	68 d8 2e 80 00       	push   $0x802ed8
  801cec:	e8 05 ea ff ff       	call   8006f6 <cprintf>
  801cf1:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801cf4:	ff 45 f4             	incl   -0xc(%ebp)
  801cf7:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801cfb:	7e d6                	jle    801cd3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801cfd:	90                   	nop
  801cfe:	c9                   	leave  
  801cff:	c3                   	ret    

00801d00 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801d00:	55                   	push   %ebp
  801d01:	89 e5                	mov    %esp,%ebp
  801d03:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801d06:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d0a:	75 07                	jne    801d13 <get_block_size+0x13>
			return 0;
  801d0c:	b8 00 00 00 00       	mov    $0x0,%eax
  801d11:	eb 1c                	jmp    801d2f <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801d13:	8b 45 08             	mov    0x8(%ebp),%eax
  801d16:	83 e8 0a             	sub    $0xa,%eax
  801d19:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801d1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d1f:	8a 00                	mov    (%eax),%al
  801d21:	0f b6 c0             	movzbl %al,%eax
  801d24:	ba 01 00 00 00       	mov    $0x1,%edx
  801d29:	88 c1                	mov    %al,%cl
  801d2b:	d3 e2                	shl    %cl,%edx
  801d2d:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801d2f:	c9                   	leave  
  801d30:	c3                   	ret    

00801d31 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801d31:	55                   	push   %ebp
  801d32:	89 e5                	mov    %esp,%ebp
  801d34:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801d37:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d3b:	75 0a                	jne    801d47 <alloc_block+0x16>
			return NULL;
  801d3d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d42:	e9 b7 02 00 00       	jmp    801ffe <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801d47:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4a:	83 c0 0a             	add    $0xa,%eax
  801d4d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801d50:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801d57:	eb 03                	jmp    801d5c <alloc_block+0x2b>
		{
			target_level++;
  801d59:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801d5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d5f:	ba 01 00 00 00       	mov    $0x1,%edx
  801d64:	88 c1                	mov    %al,%cl
  801d66:	d3 e2                	shl    %cl,%edx
  801d68:	89 d0                	mov    %edx,%eax
  801d6a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d6d:	72 ea                	jb     801d59 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801d6f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801d73:	7e 0a                	jle    801d7f <alloc_block+0x4e>
			return NULL;
  801d75:	b8 00 00 00 00       	mov    $0x0,%eax
  801d7a:	e9 7f 02 00 00       	jmp    801ffe <alloc_block+0x2cd>

		int current_level = target_level;
  801d7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d82:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801d85:	eb 03                	jmp    801d8a <alloc_block+0x59>
		{
			current_level++;
  801d87:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801d8a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801d8e:	7f 11                	jg     801da1 <alloc_block+0x70>
  801d90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d93:	c1 e0 04             	shl    $0x4,%eax
  801d96:	05 60 30 80 00       	add    $0x803060,%eax
  801d9b:	8b 00                	mov    (%eax),%eax
  801d9d:	85 c0                	test   %eax,%eax
  801d9f:	74 e6                	je     801d87 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801da1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801da5:	0f 8e 94 00 00 00    	jle    801e3f <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801dab:	e8 6a f8 ff ff       	call   80161a <create_buddy_space>
  801db0:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801db3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801db7:	75 0a                	jne    801dc3 <alloc_block+0x92>
				return NULL;
  801db9:	b8 00 00 00 00       	mov    $0x0,%eax
  801dbe:	e9 3b 02 00 00       	jmp    801ffe <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801dc3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801dc9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dcc:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801dcf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dd2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801dd6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801dda:	75 14                	jne    801df0 <alloc_block+0xbf>
  801ddc:	83 ec 04             	sub    $0x4,%esp
  801ddf:	68 e8 2e 80 00       	push   $0x802ee8
  801de4:	6a 5b                	push   $0x5b
  801de6:	68 0b 2f 80 00       	push   $0x802f0b
  801deb:	e8 38 e6 ff ff       	call   800428 <_panic>
  801df0:	8b 15 10 31 80 00    	mov    0x803110,%edx
  801df6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801df9:	89 50 02             	mov    %edx,0x2(%eax)
  801dfc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dff:	8b 40 02             	mov    0x2(%eax),%eax
  801e02:	85 c0                	test   %eax,%eax
  801e04:	74 0d                	je     801e13 <alloc_block+0xe2>
  801e06:	a1 10 31 80 00       	mov    0x803110,%eax
  801e0b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801e0e:	89 50 06             	mov    %edx,0x6(%eax)
  801e11:	eb 08                	jmp    801e1b <alloc_block+0xea>
  801e13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e16:	a3 14 31 80 00       	mov    %eax,0x803114
  801e1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e1e:	a3 10 31 80 00       	mov    %eax,0x803110
  801e23:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e26:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801e2d:	a1 1c 31 80 00       	mov    0x80311c,%eax
  801e32:	40                   	inc    %eax
  801e33:	a3 1c 31 80 00       	mov    %eax,0x80311c
			current_level = BUDDY_UPPER_LEVEL;
  801e38:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801e3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e42:	c1 e0 04             	shl    $0x4,%eax
  801e45:	05 60 30 80 00       	add    $0x803060,%eax
  801e4a:	8b 00                	mov    (%eax),%eax
  801e4c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801e4f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801e53:	75 14                	jne    801e69 <alloc_block+0x138>
  801e55:	83 ec 04             	sub    $0x4,%esp
  801e58:	68 23 2f 80 00       	push   $0x802f23
  801e5d:	6a 60                	push   $0x60
  801e5f:	68 0b 2f 80 00       	push   $0x802f0b
  801e64:	e8 bf e5 ff ff       	call   800428 <_panic>
  801e69:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e6c:	8b 40 02             	mov    0x2(%eax),%eax
  801e6f:	85 c0                	test   %eax,%eax
  801e71:	74 11                	je     801e84 <alloc_block+0x153>
  801e73:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e76:	8b 40 02             	mov    0x2(%eax),%eax
  801e79:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e7c:	8b 52 06             	mov    0x6(%edx),%edx
  801e7f:	89 50 06             	mov    %edx,0x6(%eax)
  801e82:	eb 14                	jmp    801e98 <alloc_block+0x167>
  801e84:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e87:	8b 40 06             	mov    0x6(%eax),%eax
  801e8a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e8d:	c1 e2 04             	shl    $0x4,%edx
  801e90:	81 c2 64 30 80 00    	add    $0x803064,%edx
  801e96:	89 02                	mov    %eax,(%edx)
  801e98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e9b:	8b 40 06             	mov    0x6(%eax),%eax
  801e9e:	85 c0                	test   %eax,%eax
  801ea0:	74 11                	je     801eb3 <alloc_block+0x182>
  801ea2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ea5:	8b 40 06             	mov    0x6(%eax),%eax
  801ea8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801eab:	8b 52 02             	mov    0x2(%edx),%edx
  801eae:	89 50 02             	mov    %edx,0x2(%eax)
  801eb1:	eb 14                	jmp    801ec7 <alloc_block+0x196>
  801eb3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eb6:	8b 40 02             	mov    0x2(%eax),%eax
  801eb9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801ebc:	c1 e2 04             	shl    $0x4,%edx
  801ebf:	81 c2 60 30 80 00    	add    $0x803060,%edx
  801ec5:	89 02                	mov    %eax,(%edx)
  801ec7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eca:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801ed1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ed4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801edb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ede:	c1 e0 04             	shl    $0x4,%eax
  801ee1:	05 6c 30 80 00       	add    $0x80306c,%eax
  801ee6:	8b 00                	mov    (%eax),%eax
  801ee8:	8d 50 ff             	lea    -0x1(%eax),%edx
  801eeb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eee:	c1 e0 04             	shl    $0x4,%eax
  801ef1:	05 6c 30 80 00       	add    $0x80306c,%eax
  801ef6:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  801ef8:	e9 de 00 00 00       	jmp    801fdb <alloc_block+0x2aa>
		{
			current_level--;
  801efd:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  801f00:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f03:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  801f06:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f09:	ba 01 00 00 00       	mov    $0x1,%edx
  801f0e:	88 c1                	mov    %al,%cl
  801f10:	d3 e2                	shl    %cl,%edx
  801f12:	89 d0                	mov    %edx,%eax
  801f14:	89 c2                	mov    %eax,%edx
  801f16:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f19:	01 d0                	add    %edx,%eax
  801f1b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801f1e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f21:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  801f24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f27:	88 c2                	mov    %al,%dl
  801f29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f2c:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  801f2e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f31:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  801f35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f38:	88 c2                	mov    %al,%dl
  801f3a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f3d:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  801f3f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f42:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  801f46:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801f4a:	75 14                	jne    801f60 <alloc_block+0x22f>
  801f4c:	83 ec 04             	sub    $0x4,%esp
  801f4f:	68 e8 2e 80 00       	push   $0x802ee8
  801f54:	6a 70                	push   $0x70
  801f56:	68 0b 2f 80 00       	push   $0x802f0b
  801f5b:	e8 c8 e4 ff ff       	call   800428 <_panic>
  801f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f63:	c1 e0 04             	shl    $0x4,%eax
  801f66:	05 60 30 80 00       	add    $0x803060,%eax
  801f6b:	8b 10                	mov    (%eax),%edx
  801f6d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f70:	89 50 02             	mov    %edx,0x2(%eax)
  801f73:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f76:	8b 40 02             	mov    0x2(%eax),%eax
  801f79:	85 c0                	test   %eax,%eax
  801f7b:	74 15                	je     801f92 <alloc_block+0x261>
  801f7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f80:	c1 e0 04             	shl    $0x4,%eax
  801f83:	05 60 30 80 00       	add    $0x803060,%eax
  801f88:	8b 00                	mov    (%eax),%eax
  801f8a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801f8d:	89 50 06             	mov    %edx,0x6(%eax)
  801f90:	eb 11                	jmp    801fa3 <alloc_block+0x272>
  801f92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f95:	c1 e0 04             	shl    $0x4,%eax
  801f98:	8d 90 64 30 80 00    	lea    0x803064(%eax),%edx
  801f9e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fa1:	89 02                	mov    %eax,(%edx)
  801fa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa6:	c1 e0 04             	shl    $0x4,%eax
  801fa9:	8d 90 60 30 80 00    	lea    0x803060(%eax),%edx
  801faf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fb2:	89 02                	mov    %eax,(%edx)
  801fb4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fb7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801fbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc1:	c1 e0 04             	shl    $0x4,%eax
  801fc4:	05 6c 30 80 00       	add    $0x80306c,%eax
  801fc9:	8b 00                	mov    (%eax),%eax
  801fcb:	8d 50 01             	lea    0x1(%eax),%edx
  801fce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fd1:	c1 e0 04             	shl    $0x4,%eax
  801fd4:	05 6c 30 80 00       	add    $0x80306c,%eax
  801fd9:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  801fdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fde:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801fe1:	0f 8f 16 ff ff ff    	jg     801efd <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  801fe7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fea:	88 c2                	mov    %al,%dl
  801fec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fef:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  801ff1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ff4:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  801ff8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ffb:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  801ffe:	c9                   	leave  
  801fff:	c3                   	ret    

00802000 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802000:	55                   	push   %ebp
  802001:	89 e5                	mov    %esp,%ebp
  802003:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802006:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80200a:	0f 84 6e 03 00 00    	je     80237e <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802010:	8b 45 08             	mov    0x8(%ebp),%eax
  802013:	83 e8 0a             	sub    $0xa,%eax
  802016:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802019:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80201c:	8a 40 01             	mov    0x1(%eax),%al
  80201f:	84 c0                	test   %al,%al
  802021:	0f 85 5a 03 00 00    	jne    802381 <free_block+0x381>
			return;

		int current_level = block->level;
  802027:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80202a:	8a 00                	mov    (%eax),%al
  80202c:	0f b6 c0             	movzbl %al,%eax
  80202f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802032:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802035:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802039:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80203c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  80203f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802042:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802045:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802048:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80204d:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802050:	e9 34 01 00 00       	jmp    802189 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802055:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802058:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80205b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  80205e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802061:	ba 01 00 00 00       	mov    $0x1,%edx
  802066:	88 c1                	mov    %al,%cl
  802068:	d3 e2                	shl    %cl,%edx
  80206a:	89 d0                	mov    %edx,%eax
  80206c:	33 45 e0             	xor    -0x20(%ebp),%eax
  80206f:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802072:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802075:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802078:	01 d0                	add    %edx,%eax
  80207a:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  80207d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802080:	05 00 10 00 00       	add    $0x1000,%eax
  802085:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802088:	0f 86 07 01 00 00    	jbe    802195 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80208e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802091:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802094:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802097:	8a 40 01             	mov    0x1(%eax),%al
  80209a:	84 c0                	test   %al,%al
  80209c:	0f 84 f4 00 00 00    	je     802196 <free_block+0x196>
  8020a2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020a5:	8a 00                	mov    (%eax),%al
  8020a7:	0f b6 c0             	movzbl %al,%eax
  8020aa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8020ad:	0f 85 e3 00 00 00    	jne    802196 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8020b3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8020b7:	75 17                	jne    8020d0 <free_block+0xd0>
  8020b9:	83 ec 04             	sub    $0x4,%esp
  8020bc:	68 23 2f 80 00       	push   $0x802f23
  8020c1:	68 9f 00 00 00       	push   $0x9f
  8020c6:	68 0b 2f 80 00       	push   $0x802f0b
  8020cb:	e8 58 e3 ff ff       	call   800428 <_panic>
  8020d0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020d3:	8b 40 02             	mov    0x2(%eax),%eax
  8020d6:	85 c0                	test   %eax,%eax
  8020d8:	74 11                	je     8020eb <free_block+0xeb>
  8020da:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020dd:	8b 40 02             	mov    0x2(%eax),%eax
  8020e0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8020e3:	8b 52 06             	mov    0x6(%edx),%edx
  8020e6:	89 50 06             	mov    %edx,0x6(%eax)
  8020e9:	eb 14                	jmp    8020ff <free_block+0xff>
  8020eb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020ee:	8b 40 06             	mov    0x6(%eax),%eax
  8020f1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8020f4:	c1 e2 04             	shl    $0x4,%edx
  8020f7:	81 c2 64 30 80 00    	add    $0x803064,%edx
  8020fd:	89 02                	mov    %eax,(%edx)
  8020ff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802102:	8b 40 06             	mov    0x6(%eax),%eax
  802105:	85 c0                	test   %eax,%eax
  802107:	74 11                	je     80211a <free_block+0x11a>
  802109:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80210c:	8b 40 06             	mov    0x6(%eax),%eax
  80210f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802112:	8b 52 02             	mov    0x2(%edx),%edx
  802115:	89 50 02             	mov    %edx,0x2(%eax)
  802118:	eb 14                	jmp    80212e <free_block+0x12e>
  80211a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80211d:	8b 40 02             	mov    0x2(%eax),%eax
  802120:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802123:	c1 e2 04             	shl    $0x4,%edx
  802126:	81 c2 60 30 80 00    	add    $0x803060,%edx
  80212c:	89 02                	mov    %eax,(%edx)
  80212e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802131:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802138:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80213b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802142:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802145:	c1 e0 04             	shl    $0x4,%eax
  802148:	05 6c 30 80 00       	add    $0x80306c,%eax
  80214d:	8b 00                	mov    (%eax),%eax
  80214f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802155:	c1 e0 04             	shl    $0x4,%eax
  802158:	05 6c 30 80 00       	add    $0x80306c,%eax
  80215d:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80215f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802162:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802165:	39 c2                	cmp    %eax,%edx
  802167:	73 06                	jae    80216f <free_block+0x16f>
				{
					block = buddy;
  802169:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80216c:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80216f:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802172:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802175:	88 c2                	mov    %al,%dl
  802177:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80217a:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80217c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80217f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802183:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802186:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802189:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80218d:	0f 8e c2 fe ff ff    	jle    802055 <free_block+0x55>
  802193:	eb 01                	jmp    802196 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802195:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802196:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80219a:	0f 85 44 01 00 00    	jne    8022e4 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8021a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021a3:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8021a6:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8021a9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021ac:	80 f4 08             	xor    $0x8,%ah
  8021af:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8021b2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8021b5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8021b8:	01 d0                	add    %edx,%eax
  8021ba:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8021bd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8021c0:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8021c3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021c6:	8a 40 01             	mov    0x1(%eax),%al
  8021c9:	84 c0                	test   %al,%al
  8021cb:	0f 84 a9 00 00 00    	je     80227a <free_block+0x27a>
  8021d1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021d4:	8a 00                	mov    (%eax),%al
  8021d6:	3c 0b                	cmp    $0xb,%al
  8021d8:	0f 85 9c 00 00 00    	jne    80227a <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8021de:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8021e2:	75 17                	jne    8021fb <free_block+0x1fb>
  8021e4:	83 ec 04             	sub    $0x4,%esp
  8021e7:	68 23 2f 80 00       	push   $0x802f23
  8021ec:	68 bb 00 00 00       	push   $0xbb
  8021f1:	68 0b 2f 80 00       	push   $0x802f0b
  8021f6:	e8 2d e2 ff ff       	call   800428 <_panic>
  8021fb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021fe:	8b 40 02             	mov    0x2(%eax),%eax
  802201:	85 c0                	test   %eax,%eax
  802203:	74 11                	je     802216 <free_block+0x216>
  802205:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802208:	8b 40 02             	mov    0x2(%eax),%eax
  80220b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80220e:	8b 52 06             	mov    0x6(%edx),%edx
  802211:	89 50 06             	mov    %edx,0x6(%eax)
  802214:	eb 0b                	jmp    802221 <free_block+0x221>
  802216:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802219:	8b 40 06             	mov    0x6(%eax),%eax
  80221c:	a3 14 31 80 00       	mov    %eax,0x803114
  802221:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802224:	8b 40 06             	mov    0x6(%eax),%eax
  802227:	85 c0                	test   %eax,%eax
  802229:	74 11                	je     80223c <free_block+0x23c>
  80222b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80222e:	8b 40 06             	mov    0x6(%eax),%eax
  802231:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802234:	8b 52 02             	mov    0x2(%edx),%edx
  802237:	89 50 02             	mov    %edx,0x2(%eax)
  80223a:	eb 0b                	jmp    802247 <free_block+0x247>
  80223c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80223f:	8b 40 02             	mov    0x2(%eax),%eax
  802242:	a3 10 31 80 00       	mov    %eax,0x803110
  802247:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80224a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802251:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802254:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80225b:	a1 1c 31 80 00       	mov    0x80311c,%eax
  802260:	48                   	dec    %eax
  802261:	a3 1c 31 80 00       	mov    %eax,0x80311c
				delete_buddy_space((void *)page_start_va);
  802266:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802269:	83 ec 0c             	sub    $0xc,%esp
  80226c:	50                   	push   %eax
  80226d:	e8 c2 f3 ff ff       	call   801634 <delete_buddy_space>
  802272:	83 c4 10             	add    $0x10,%esp
  802275:	e9 08 01 00 00       	jmp    802382 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  80227a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80227e:	75 17                	jne    802297 <free_block+0x297>
  802280:	83 ec 04             	sub    $0x4,%esp
  802283:	68 44 2f 80 00       	push   $0x802f44
  802288:	68 c0 00 00 00       	push   $0xc0
  80228d:	68 0b 2f 80 00       	push   $0x802f0b
  802292:	e8 91 e1 ff ff       	call   800428 <_panic>
  802297:	8b 15 14 31 80 00    	mov    0x803114,%edx
  80229d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022a0:	89 50 06             	mov    %edx,0x6(%eax)
  8022a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022a6:	8b 40 06             	mov    0x6(%eax),%eax
  8022a9:	85 c0                	test   %eax,%eax
  8022ab:	74 0d                	je     8022ba <free_block+0x2ba>
  8022ad:	a1 14 31 80 00       	mov    0x803114,%eax
  8022b2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022b5:	89 50 02             	mov    %edx,0x2(%eax)
  8022b8:	eb 08                	jmp    8022c2 <free_block+0x2c2>
  8022ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022bd:	a3 10 31 80 00       	mov    %eax,0x803110
  8022c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c5:	a3 14 31 80 00       	mov    %eax,0x803114
  8022ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022cd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8022d4:	a1 1c 31 80 00       	mov    0x80311c,%eax
  8022d9:	40                   	inc    %eax
  8022da:	a3 1c 31 80 00       	mov    %eax,0x80311c
  8022df:	e9 9e 00 00 00       	jmp    802382 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8022e4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022e8:	75 17                	jne    802301 <free_block+0x301>
  8022ea:	83 ec 04             	sub    $0x4,%esp
  8022ed:	68 44 2f 80 00       	push   $0x802f44
  8022f2:	68 c5 00 00 00       	push   $0xc5
  8022f7:	68 0b 2f 80 00       	push   $0x802f0b
  8022fc:	e8 27 e1 ff ff       	call   800428 <_panic>
  802301:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802304:	c1 e0 04             	shl    $0x4,%eax
  802307:	05 64 30 80 00       	add    $0x803064,%eax
  80230c:	8b 10                	mov    (%eax),%edx
  80230e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802311:	89 50 06             	mov    %edx,0x6(%eax)
  802314:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802317:	8b 40 06             	mov    0x6(%eax),%eax
  80231a:	85 c0                	test   %eax,%eax
  80231c:	74 15                	je     802333 <free_block+0x333>
  80231e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802321:	c1 e0 04             	shl    $0x4,%eax
  802324:	05 64 30 80 00       	add    $0x803064,%eax
  802329:	8b 00                	mov    (%eax),%eax
  80232b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80232e:	89 50 02             	mov    %edx,0x2(%eax)
  802331:	eb 11                	jmp    802344 <free_block+0x344>
  802333:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802336:	c1 e0 04             	shl    $0x4,%eax
  802339:	8d 90 60 30 80 00    	lea    0x803060(%eax),%edx
  80233f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802342:	89 02                	mov    %eax,(%edx)
  802344:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802347:	c1 e0 04             	shl    $0x4,%eax
  80234a:	8d 90 64 30 80 00    	lea    0x803064(%eax),%edx
  802350:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802353:	89 02                	mov    %eax,(%edx)
  802355:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802358:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80235f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802362:	c1 e0 04             	shl    $0x4,%eax
  802365:	05 6c 30 80 00       	add    $0x80306c,%eax
  80236a:	8b 00                	mov    (%eax),%eax
  80236c:	8d 50 01             	lea    0x1(%eax),%edx
  80236f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802372:	c1 e0 04             	shl    $0x4,%eax
  802375:	05 6c 30 80 00       	add    $0x80306c,%eax
  80237a:	89 10                	mov    %edx,(%eax)
  80237c:	eb 04                	jmp    802382 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80237e:	90                   	nop
  80237f:	eb 01                	jmp    802382 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802381:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802382:	c9                   	leave  
  802383:	c3                   	ret    

00802384 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802384:	55                   	push   %ebp
  802385:	89 e5                	mov    %esp,%ebp
  802387:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80238a:	83 ec 04             	sub    $0x4,%esp
  80238d:	68 68 2f 80 00       	push   $0x802f68
  802392:	68 d6 00 00 00       	push   $0xd6
  802397:	68 0b 2f 80 00       	push   $0x802f0b
  80239c:	e8 87 e0 ff ff       	call   800428 <_panic>
  8023a1:	66 90                	xchg   %ax,%ax
  8023a3:	90                   	nop

008023a4 <__udivdi3>:
  8023a4:	55                   	push   %ebp
  8023a5:	57                   	push   %edi
  8023a6:	56                   	push   %esi
  8023a7:	53                   	push   %ebx
  8023a8:	83 ec 1c             	sub    $0x1c,%esp
  8023ab:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8023af:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8023b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8023b7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8023bb:	89 ca                	mov    %ecx,%edx
  8023bd:	89 f8                	mov    %edi,%eax
  8023bf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8023c3:	85 f6                	test   %esi,%esi
  8023c5:	75 2d                	jne    8023f4 <__udivdi3+0x50>
  8023c7:	39 cf                	cmp    %ecx,%edi
  8023c9:	77 65                	ja     802430 <__udivdi3+0x8c>
  8023cb:	89 fd                	mov    %edi,%ebp
  8023cd:	85 ff                	test   %edi,%edi
  8023cf:	75 0b                	jne    8023dc <__udivdi3+0x38>
  8023d1:	b8 01 00 00 00       	mov    $0x1,%eax
  8023d6:	31 d2                	xor    %edx,%edx
  8023d8:	f7 f7                	div    %edi
  8023da:	89 c5                	mov    %eax,%ebp
  8023dc:	31 d2                	xor    %edx,%edx
  8023de:	89 c8                	mov    %ecx,%eax
  8023e0:	f7 f5                	div    %ebp
  8023e2:	89 c1                	mov    %eax,%ecx
  8023e4:	89 d8                	mov    %ebx,%eax
  8023e6:	f7 f5                	div    %ebp
  8023e8:	89 cf                	mov    %ecx,%edi
  8023ea:	89 fa                	mov    %edi,%edx
  8023ec:	83 c4 1c             	add    $0x1c,%esp
  8023ef:	5b                   	pop    %ebx
  8023f0:	5e                   	pop    %esi
  8023f1:	5f                   	pop    %edi
  8023f2:	5d                   	pop    %ebp
  8023f3:	c3                   	ret    
  8023f4:	39 ce                	cmp    %ecx,%esi
  8023f6:	77 28                	ja     802420 <__udivdi3+0x7c>
  8023f8:	0f bd fe             	bsr    %esi,%edi
  8023fb:	83 f7 1f             	xor    $0x1f,%edi
  8023fe:	75 40                	jne    802440 <__udivdi3+0x9c>
  802400:	39 ce                	cmp    %ecx,%esi
  802402:	72 0a                	jb     80240e <__udivdi3+0x6a>
  802404:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802408:	0f 87 9e 00 00 00    	ja     8024ac <__udivdi3+0x108>
  80240e:	b8 01 00 00 00       	mov    $0x1,%eax
  802413:	89 fa                	mov    %edi,%edx
  802415:	83 c4 1c             	add    $0x1c,%esp
  802418:	5b                   	pop    %ebx
  802419:	5e                   	pop    %esi
  80241a:	5f                   	pop    %edi
  80241b:	5d                   	pop    %ebp
  80241c:	c3                   	ret    
  80241d:	8d 76 00             	lea    0x0(%esi),%esi
  802420:	31 ff                	xor    %edi,%edi
  802422:	31 c0                	xor    %eax,%eax
  802424:	89 fa                	mov    %edi,%edx
  802426:	83 c4 1c             	add    $0x1c,%esp
  802429:	5b                   	pop    %ebx
  80242a:	5e                   	pop    %esi
  80242b:	5f                   	pop    %edi
  80242c:	5d                   	pop    %ebp
  80242d:	c3                   	ret    
  80242e:	66 90                	xchg   %ax,%ax
  802430:	89 d8                	mov    %ebx,%eax
  802432:	f7 f7                	div    %edi
  802434:	31 ff                	xor    %edi,%edi
  802436:	89 fa                	mov    %edi,%edx
  802438:	83 c4 1c             	add    $0x1c,%esp
  80243b:	5b                   	pop    %ebx
  80243c:	5e                   	pop    %esi
  80243d:	5f                   	pop    %edi
  80243e:	5d                   	pop    %ebp
  80243f:	c3                   	ret    
  802440:	bd 20 00 00 00       	mov    $0x20,%ebp
  802445:	89 eb                	mov    %ebp,%ebx
  802447:	29 fb                	sub    %edi,%ebx
  802449:	89 f9                	mov    %edi,%ecx
  80244b:	d3 e6                	shl    %cl,%esi
  80244d:	89 c5                	mov    %eax,%ebp
  80244f:	88 d9                	mov    %bl,%cl
  802451:	d3 ed                	shr    %cl,%ebp
  802453:	89 e9                	mov    %ebp,%ecx
  802455:	09 f1                	or     %esi,%ecx
  802457:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80245b:	89 f9                	mov    %edi,%ecx
  80245d:	d3 e0                	shl    %cl,%eax
  80245f:	89 c5                	mov    %eax,%ebp
  802461:	89 d6                	mov    %edx,%esi
  802463:	88 d9                	mov    %bl,%cl
  802465:	d3 ee                	shr    %cl,%esi
  802467:	89 f9                	mov    %edi,%ecx
  802469:	d3 e2                	shl    %cl,%edx
  80246b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80246f:	88 d9                	mov    %bl,%cl
  802471:	d3 e8                	shr    %cl,%eax
  802473:	09 c2                	or     %eax,%edx
  802475:	89 d0                	mov    %edx,%eax
  802477:	89 f2                	mov    %esi,%edx
  802479:	f7 74 24 0c          	divl   0xc(%esp)
  80247d:	89 d6                	mov    %edx,%esi
  80247f:	89 c3                	mov    %eax,%ebx
  802481:	f7 e5                	mul    %ebp
  802483:	39 d6                	cmp    %edx,%esi
  802485:	72 19                	jb     8024a0 <__udivdi3+0xfc>
  802487:	74 0b                	je     802494 <__udivdi3+0xf0>
  802489:	89 d8                	mov    %ebx,%eax
  80248b:	31 ff                	xor    %edi,%edi
  80248d:	e9 58 ff ff ff       	jmp    8023ea <__udivdi3+0x46>
  802492:	66 90                	xchg   %ax,%ax
  802494:	8b 54 24 08          	mov    0x8(%esp),%edx
  802498:	89 f9                	mov    %edi,%ecx
  80249a:	d3 e2                	shl    %cl,%edx
  80249c:	39 c2                	cmp    %eax,%edx
  80249e:	73 e9                	jae    802489 <__udivdi3+0xe5>
  8024a0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8024a3:	31 ff                	xor    %edi,%edi
  8024a5:	e9 40 ff ff ff       	jmp    8023ea <__udivdi3+0x46>
  8024aa:	66 90                	xchg   %ax,%ax
  8024ac:	31 c0                	xor    %eax,%eax
  8024ae:	e9 37 ff ff ff       	jmp    8023ea <__udivdi3+0x46>
  8024b3:	90                   	nop

008024b4 <__umoddi3>:
  8024b4:	55                   	push   %ebp
  8024b5:	57                   	push   %edi
  8024b6:	56                   	push   %esi
  8024b7:	53                   	push   %ebx
  8024b8:	83 ec 1c             	sub    $0x1c,%esp
  8024bb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8024bf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8024c3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8024c7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8024cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8024cf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8024d3:	89 f3                	mov    %esi,%ebx
  8024d5:	89 fa                	mov    %edi,%edx
  8024d7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8024db:	89 34 24             	mov    %esi,(%esp)
  8024de:	85 c0                	test   %eax,%eax
  8024e0:	75 1a                	jne    8024fc <__umoddi3+0x48>
  8024e2:	39 f7                	cmp    %esi,%edi
  8024e4:	0f 86 a2 00 00 00    	jbe    80258c <__umoddi3+0xd8>
  8024ea:	89 c8                	mov    %ecx,%eax
  8024ec:	89 f2                	mov    %esi,%edx
  8024ee:	f7 f7                	div    %edi
  8024f0:	89 d0                	mov    %edx,%eax
  8024f2:	31 d2                	xor    %edx,%edx
  8024f4:	83 c4 1c             	add    $0x1c,%esp
  8024f7:	5b                   	pop    %ebx
  8024f8:	5e                   	pop    %esi
  8024f9:	5f                   	pop    %edi
  8024fa:	5d                   	pop    %ebp
  8024fb:	c3                   	ret    
  8024fc:	39 f0                	cmp    %esi,%eax
  8024fe:	0f 87 ac 00 00 00    	ja     8025b0 <__umoddi3+0xfc>
  802504:	0f bd e8             	bsr    %eax,%ebp
  802507:	83 f5 1f             	xor    $0x1f,%ebp
  80250a:	0f 84 ac 00 00 00    	je     8025bc <__umoddi3+0x108>
  802510:	bf 20 00 00 00       	mov    $0x20,%edi
  802515:	29 ef                	sub    %ebp,%edi
  802517:	89 fe                	mov    %edi,%esi
  802519:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80251d:	89 e9                	mov    %ebp,%ecx
  80251f:	d3 e0                	shl    %cl,%eax
  802521:	89 d7                	mov    %edx,%edi
  802523:	89 f1                	mov    %esi,%ecx
  802525:	d3 ef                	shr    %cl,%edi
  802527:	09 c7                	or     %eax,%edi
  802529:	89 e9                	mov    %ebp,%ecx
  80252b:	d3 e2                	shl    %cl,%edx
  80252d:	89 14 24             	mov    %edx,(%esp)
  802530:	89 d8                	mov    %ebx,%eax
  802532:	d3 e0                	shl    %cl,%eax
  802534:	89 c2                	mov    %eax,%edx
  802536:	8b 44 24 08          	mov    0x8(%esp),%eax
  80253a:	d3 e0                	shl    %cl,%eax
  80253c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802540:	8b 44 24 08          	mov    0x8(%esp),%eax
  802544:	89 f1                	mov    %esi,%ecx
  802546:	d3 e8                	shr    %cl,%eax
  802548:	09 d0                	or     %edx,%eax
  80254a:	d3 eb                	shr    %cl,%ebx
  80254c:	89 da                	mov    %ebx,%edx
  80254e:	f7 f7                	div    %edi
  802550:	89 d3                	mov    %edx,%ebx
  802552:	f7 24 24             	mull   (%esp)
  802555:	89 c6                	mov    %eax,%esi
  802557:	89 d1                	mov    %edx,%ecx
  802559:	39 d3                	cmp    %edx,%ebx
  80255b:	0f 82 87 00 00 00    	jb     8025e8 <__umoddi3+0x134>
  802561:	0f 84 91 00 00 00    	je     8025f8 <__umoddi3+0x144>
  802567:	8b 54 24 04          	mov    0x4(%esp),%edx
  80256b:	29 f2                	sub    %esi,%edx
  80256d:	19 cb                	sbb    %ecx,%ebx
  80256f:	89 d8                	mov    %ebx,%eax
  802571:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802575:	d3 e0                	shl    %cl,%eax
  802577:	89 e9                	mov    %ebp,%ecx
  802579:	d3 ea                	shr    %cl,%edx
  80257b:	09 d0                	or     %edx,%eax
  80257d:	89 e9                	mov    %ebp,%ecx
  80257f:	d3 eb                	shr    %cl,%ebx
  802581:	89 da                	mov    %ebx,%edx
  802583:	83 c4 1c             	add    $0x1c,%esp
  802586:	5b                   	pop    %ebx
  802587:	5e                   	pop    %esi
  802588:	5f                   	pop    %edi
  802589:	5d                   	pop    %ebp
  80258a:	c3                   	ret    
  80258b:	90                   	nop
  80258c:	89 fd                	mov    %edi,%ebp
  80258e:	85 ff                	test   %edi,%edi
  802590:	75 0b                	jne    80259d <__umoddi3+0xe9>
  802592:	b8 01 00 00 00       	mov    $0x1,%eax
  802597:	31 d2                	xor    %edx,%edx
  802599:	f7 f7                	div    %edi
  80259b:	89 c5                	mov    %eax,%ebp
  80259d:	89 f0                	mov    %esi,%eax
  80259f:	31 d2                	xor    %edx,%edx
  8025a1:	f7 f5                	div    %ebp
  8025a3:	89 c8                	mov    %ecx,%eax
  8025a5:	f7 f5                	div    %ebp
  8025a7:	89 d0                	mov    %edx,%eax
  8025a9:	e9 44 ff ff ff       	jmp    8024f2 <__umoddi3+0x3e>
  8025ae:	66 90                	xchg   %ax,%ax
  8025b0:	89 c8                	mov    %ecx,%eax
  8025b2:	89 f2                	mov    %esi,%edx
  8025b4:	83 c4 1c             	add    $0x1c,%esp
  8025b7:	5b                   	pop    %ebx
  8025b8:	5e                   	pop    %esi
  8025b9:	5f                   	pop    %edi
  8025ba:	5d                   	pop    %ebp
  8025bb:	c3                   	ret    
  8025bc:	3b 04 24             	cmp    (%esp),%eax
  8025bf:	72 06                	jb     8025c7 <__umoddi3+0x113>
  8025c1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8025c5:	77 0f                	ja     8025d6 <__umoddi3+0x122>
  8025c7:	89 f2                	mov    %esi,%edx
  8025c9:	29 f9                	sub    %edi,%ecx
  8025cb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8025cf:	89 14 24             	mov    %edx,(%esp)
  8025d2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8025d6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8025da:	8b 14 24             	mov    (%esp),%edx
  8025dd:	83 c4 1c             	add    $0x1c,%esp
  8025e0:	5b                   	pop    %ebx
  8025e1:	5e                   	pop    %esi
  8025e2:	5f                   	pop    %edi
  8025e3:	5d                   	pop    %ebp
  8025e4:	c3                   	ret    
  8025e5:	8d 76 00             	lea    0x0(%esi),%esi
  8025e8:	2b 04 24             	sub    (%esp),%eax
  8025eb:	19 fa                	sbb    %edi,%edx
  8025ed:	89 d1                	mov    %edx,%ecx
  8025ef:	89 c6                	mov    %eax,%esi
  8025f1:	e9 71 ff ff ff       	jmp    802567 <__umoddi3+0xb3>
  8025f6:	66 90                	xchg   %ax,%ax
  8025f8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8025fc:	72 ea                	jb     8025e8 <__umoddi3+0x134>
  8025fe:	89 d9                	mov    %ebx,%ecx
  802600:	e9 62 ff ff ff       	jmp    802567 <__umoddi3+0xb3>
