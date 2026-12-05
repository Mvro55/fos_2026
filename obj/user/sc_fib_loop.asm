
obj/user/sc_fib_loop:     file format elf32-i386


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
  800031:	e8 38 01 00 00       	call   80016e <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 fibonacci(int n, int64 *memo);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	int index=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	char buff1[256];
//	atomic_readline("Please enter Fibonacci index:", buff1);
//	index = strtol(buff1, NULL, 10);

	index = 200;
  800048:	c7 45 f4 c8 00 00 00 	movl   $0xc8,-0xc(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  80004f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800052:	40                   	inc    %eax
  800053:	c1 e0 03             	shl    $0x3,%eax
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	50                   	push   %eax
  80005a:	e8 b1 15 00 00       	call   801610 <malloc>
  80005f:	83 c4 10             	add    $0x10,%esp
  800062:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 res = fibonacci(index, memo) ;
  800065:	83 ec 08             	sub    $0x8,%esp
  800068:	ff 75 f0             	pushl  -0x10(%ebp)
  80006b:	ff 75 f4             	pushl  -0xc(%ebp)
  80006e:	e8 55 00 00 00       	call   8000c8 <fibonacci>
  800073:	83 c4 10             	add    $0x10,%esp
  800076:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800079:	89 55 ec             	mov    %edx,-0x14(%ebp)

	if (uheapPageAllocBreak > USER_HEAP_START + DYN_ALLOC_MAX_SIZE + PAGE_SIZE)
  80007c:	a1 4c 30 80 00       	mov    0x80304c,%eax
  800081:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  800086:	76 14                	jbe    80009c <_main+0x64>
		panic("page alloc is invoked!!");
  800088:	83 ec 04             	sub    $0x4,%esp
  80008b:	68 e0 25 80 00       	push   $0x8025e0
  800090:	6a 16                	push   $0x16
  800092:	68 f8 25 80 00       	push   $0x8025f8
  800097:	e8 4e 03 00 00       	call   8003ea <_panic>

	free(memo);
  80009c:	83 ec 0c             	sub    $0xc,%esp
  80009f:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a2:	e8 97 15 00 00       	call   80163e <free>
  8000a7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000b3:	68 0b 26 80 00       	push   $0x80260b
  8000b8:	e8 6d 06 00 00       	call   80072a <atomic_cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000c0:	e8 ef 19 00 00       	call   801ab4 <inctst>
	return;
  8000c5:	90                   	nop
}
  8000c6:	c9                   	leave  
  8000c7:	c3                   	ret    

008000c8 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  8000c8:	55                   	push   %ebp
  8000c9:	89 e5                	mov    %esp,%ebp
  8000cb:	56                   	push   %esi
  8000cc:	53                   	push   %ebx
  8000cd:	83 ec 10             	sub    $0x10,%esp
	for (int i = 0; i <= n; ++i)
  8000d0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8000d7:	eb 72                	jmp    80014b <fibonacci+0x83>
	{
		if (i <= 1)
  8000d9:	83 7d f4 01          	cmpl   $0x1,-0xc(%ebp)
  8000dd:	7f 1e                	jg     8000fd <fibonacci+0x35>
			memo[i] = 1;
  8000df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000e2:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  8000e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000ec:	01 d0                	add    %edx,%eax
  8000ee:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  8000f4:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  8000fb:	eb 4b                	jmp    800148 <fibonacci+0x80>
		else
			memo[i] = memo[i-1] + memo[i-2] ;
  8000fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800100:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800107:	8b 45 0c             	mov    0xc(%ebp),%eax
  80010a:	8d 34 02             	lea    (%edx,%eax,1),%esi
  80010d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800110:	05 ff ff ff 1f       	add    $0x1fffffff,%eax
  800115:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80011c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80011f:	01 d0                	add    %edx,%eax
  800121:	8b 08                	mov    (%eax),%ecx
  800123:	8b 58 04             	mov    0x4(%eax),%ebx
  800126:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800129:	05 fe ff ff 1f       	add    $0x1ffffffe,%eax
  80012e:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800135:	8b 45 0c             	mov    0xc(%ebp),%eax
  800138:	01 d0                	add    %edx,%eax
  80013a:	8b 50 04             	mov    0x4(%eax),%edx
  80013d:	8b 00                	mov    (%eax),%eax
  80013f:	01 c8                	add    %ecx,%eax
  800141:	11 da                	adc    %ebx,%edx
  800143:	89 06                	mov    %eax,(%esi)
  800145:	89 56 04             	mov    %edx,0x4(%esi)
}


int64 fibonacci(int n, int64 *memo)
{
	for (int i = 0; i <= n; ++i)
  800148:	ff 45 f4             	incl   -0xc(%ebp)
  80014b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80014e:	3b 45 08             	cmp    0x8(%ebp),%eax
  800151:	7e 86                	jle    8000d9 <fibonacci+0x11>
		if (i <= 1)
			memo[i] = 1;
		else
			memo[i] = memo[i-1] + memo[i-2] ;
	}
	return memo[n];
  800153:	8b 45 08             	mov    0x8(%ebp),%eax
  800156:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80015d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800160:	01 d0                	add    %edx,%eax
  800162:	8b 50 04             	mov    0x4(%eax),%edx
  800165:	8b 00                	mov    (%eax),%eax
}
  800167:	83 c4 10             	add    $0x10,%esp
  80016a:	5b                   	pop    %ebx
  80016b:	5e                   	pop    %esi
  80016c:	5d                   	pop    %ebp
  80016d:	c3                   	ret    

0080016e <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80016e:	55                   	push   %ebp
  80016f:	89 e5                	mov    %esp,%ebp
  800171:	57                   	push   %edi
  800172:	56                   	push   %esi
  800173:	53                   	push   %ebx
  800174:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80017a:	e8 2d 18 00 00       	call   8019ac <sys_getenvindex>
  80017f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800182:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800185:	89 d0                	mov    %edx,%eax
  800187:	c1 e0 03             	shl    $0x3,%eax
  80018a:	01 d0                	add    %edx,%eax
  80018c:	c1 e0 06             	shl    $0x6,%eax
  80018f:	01 d0                	add    %edx,%eax
  800191:	c1 e0 03             	shl    $0x3,%eax
  800194:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800199:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80019e:	a1 20 30 80 00       	mov    0x803020,%eax
  8001a3:	8a 40 10             	mov    0x10(%eax),%al
  8001a6:	84 c0                	test   %al,%al
  8001a8:	74 0d                	je     8001b7 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001aa:	a1 20 30 80 00       	mov    0x803020,%eax
  8001af:	83 c0 10             	add    $0x10,%eax
  8001b2:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001b7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001bb:	7e 0a                	jle    8001c7 <libmain+0x59>
		binaryname = argv[0];
  8001bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001c0:	8b 00                	mov    (%eax),%eax
  8001c2:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 0c             	pushl  0xc(%ebp)
  8001cd:	ff 75 08             	pushl  0x8(%ebp)
  8001d0:	e8 63 fe ff ff       	call   800038 <_main>
  8001d5:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001d8:	a1 00 30 80 00       	mov    0x803000,%eax
  8001dd:	85 c0                	test   %eax,%eax
  8001df:	0f 84 d3 01 00 00    	je     8003b8 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e5:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001eb:	bb 9f 27 80 00       	mov    $0x80279f,%ebx
  8001f0:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001f5:	89 c7                	mov    %eax,%edi
  8001f7:	89 de                	mov    %ebx,%esi
  8001f9:	89 d1                	mov    %edx,%ecx
  8001fb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001fd:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800203:	b9 56 00 00 00       	mov    $0x56,%ecx
  800208:	b0 00                	mov    $0x0,%al
  80020a:	89 d7                	mov    %edx,%edi
  80020c:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80020e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800215:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800218:	83 ec 08             	sub    $0x8,%esp
  80021b:	50                   	push   %eax
  80021c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800222:	50                   	push   %eax
  800223:	e8 84 19 00 00       	call   801bac <sys_utilities>
  800228:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80022b:	e8 04 15 00 00       	call   801734 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800230:	83 ec 0c             	sub    $0xc,%esp
  800233:	68 3c 26 80 00       	push   $0x80263c
  800238:	e8 7b 04 00 00       	call   8006b8 <cprintf>
  80023d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800240:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800243:	85 c0                	test   %eax,%eax
  800245:	74 58                	je     80029f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800247:	e8 7e 19 00 00       	call   801bca <sys_get_optimal_num_faults>
  80024c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800255:	bb 03 28 80 00       	mov    $0x802803,%ebx
  80025a:	ba 11 00 00 00       	mov    $0x11,%edx
  80025f:	89 c7                	mov    %eax,%edi
  800261:	89 de                	mov    %ebx,%esi
  800263:	89 d1                	mov    %edx,%ecx
  800265:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800267:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80026a:	b9 53 00 00 00       	mov    $0x53,%ecx
  80026f:	b0 00                	mov    $0x0,%al
  800271:	89 d7                	mov    %edx,%edi
  800273:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800275:	83 ec 08             	sub    $0x8,%esp
  800278:	ff 75 dc             	pushl  -0x24(%ebp)
  80027b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800281:	50                   	push   %eax
  800282:	e8 25 19 00 00       	call   801bac <sys_utilities>
  800287:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80028a:	83 ec 08             	sub    $0x8,%esp
  80028d:	ff 75 dc             	pushl  -0x24(%ebp)
  800290:	68 64 26 80 00       	push   $0x802664
  800295:	e8 1e 04 00 00       	call   8006b8 <cprintf>
  80029a:	83 c4 10             	add    $0x10,%esp
  80029d:	eb 59                	jmp    8002f8 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029f:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a4:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002aa:	a1 20 30 80 00       	mov    0x803020,%eax
  8002af:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002b5:	83 ec 04             	sub    $0x4,%esp
  8002b8:	52                   	push   %edx
  8002b9:	50                   	push   %eax
  8002ba:	68 88 26 80 00       	push   $0x802688
  8002bf:	e8 f4 03 00 00       	call   8006b8 <cprintf>
  8002c4:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c7:	a1 20 30 80 00       	mov    0x803020,%eax
  8002cc:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002d2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002d7:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002dd:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e2:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002e8:	51                   	push   %ecx
  8002e9:	52                   	push   %edx
  8002ea:	50                   	push   %eax
  8002eb:	68 b4 26 80 00       	push   $0x8026b4
  8002f0:	e8 c3 03 00 00       	call   8006b8 <cprintf>
  8002f5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002fd:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800303:	83 ec 08             	sub    $0x8,%esp
  800306:	50                   	push   %eax
  800307:	68 11 27 80 00       	push   $0x802711
  80030c:	e8 a7 03 00 00       	call   8006b8 <cprintf>
  800311:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800314:	83 ec 0c             	sub    $0xc,%esp
  800317:	68 2a 27 80 00       	push   $0x80272a
  80031c:	e8 97 03 00 00       	call   8006b8 <cprintf>
  800321:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800324:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80032b:	eb 28                	jmp    800355 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80032d:	a1 20 30 80 00       	mov    0x803020,%eax
  800332:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800335:	81 c2 74 04 00 00    	add    $0x474,%edx
  80033b:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80033e:	83 ec 04             	sub    $0x4,%esp
  800341:	50                   	push   %eax
  800342:	ff 75 e4             	pushl  -0x1c(%ebp)
  800345:	68 46 27 80 00       	push   $0x802746
  80034a:	e8 69 03 00 00       	call   8006b8 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800352:	ff 45 e4             	incl   -0x1c(%ebp)
  800355:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800359:	7e d2                	jle    80032d <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 55 27 80 00       	push   $0x802755
  800363:	e8 50 03 00 00       	call   8006b8 <cprintf>
  800368:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80036b:	a1 20 30 80 00       	mov    0x803020,%eax
  800370:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800376:	83 ec 08             	sub    $0x8,%esp
  800379:	50                   	push   %eax
  80037a:	68 5c 27 80 00       	push   $0x80275c
  80037f:	e8 34 03 00 00       	call   8006b8 <cprintf>
  800384:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800387:	a1 20 30 80 00       	mov    0x803020,%eax
  80038c:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800392:	83 ec 08             	sub    $0x8,%esp
  800395:	50                   	push   %eax
  800396:	68 7c 27 80 00       	push   $0x80277c
  80039b:	e8 18 03 00 00       	call   8006b8 <cprintf>
  8003a0:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003a3:	83 ec 0c             	sub    $0xc,%esp
  8003a6:	68 3c 26 80 00       	push   $0x80263c
  8003ab:	e8 08 03 00 00       	call   8006b8 <cprintf>
  8003b0:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003b3:	e8 96 13 00 00       	call   80174e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003b8:	e8 1f 00 00 00       	call   8003dc <exit>
}
  8003bd:	90                   	nop
  8003be:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003c1:	5b                   	pop    %ebx
  8003c2:	5e                   	pop    %esi
  8003c3:	5f                   	pop    %edi
  8003c4:	5d                   	pop    %ebp
  8003c5:	c3                   	ret    

008003c6 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003c6:	55                   	push   %ebp
  8003c7:	89 e5                	mov    %esp,%ebp
  8003c9:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003cc:	83 ec 0c             	sub    $0xc,%esp
  8003cf:	6a 00                	push   $0x0
  8003d1:	e8 a2 15 00 00       	call   801978 <sys_destroy_env>
  8003d6:	83 c4 10             	add    $0x10,%esp
}
  8003d9:	90                   	nop
  8003da:	c9                   	leave  
  8003db:	c3                   	ret    

008003dc <exit>:

void
exit(void)
{
  8003dc:	55                   	push   %ebp
  8003dd:	89 e5                	mov    %esp,%ebp
  8003df:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003e2:	e8 f7 15 00 00       	call   8019de <sys_exit_env>
}
  8003e7:	90                   	nop
  8003e8:	c9                   	leave  
  8003e9:	c3                   	ret    

008003ea <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003ea:	55                   	push   %ebp
  8003eb:	89 e5                	mov    %esp,%ebp
  8003ed:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003f0:	8d 45 10             	lea    0x10(%ebp),%eax
  8003f3:	83 c0 04             	add    $0x4,%eax
  8003f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003f9:	a1 28 31 80 00       	mov    0x803128,%eax
  8003fe:	85 c0                	test   %eax,%eax
  800400:	74 16                	je     800418 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800402:	a1 28 31 80 00       	mov    0x803128,%eax
  800407:	83 ec 08             	sub    $0x8,%esp
  80040a:	50                   	push   %eax
  80040b:	68 68 28 80 00       	push   $0x802868
  800410:	e8 a3 02 00 00       	call   8006b8 <cprintf>
  800415:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800418:	a1 04 30 80 00       	mov    0x803004,%eax
  80041d:	83 ec 0c             	sub    $0xc,%esp
  800420:	ff 75 0c             	pushl  0xc(%ebp)
  800423:	ff 75 08             	pushl  0x8(%ebp)
  800426:	50                   	push   %eax
  800427:	68 70 28 80 00       	push   $0x802870
  80042c:	6a 74                	push   $0x74
  80042e:	e8 b2 02 00 00       	call   8006e5 <cprintf_colored>
  800433:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800436:	8b 45 10             	mov    0x10(%ebp),%eax
  800439:	83 ec 08             	sub    $0x8,%esp
  80043c:	ff 75 f4             	pushl  -0xc(%ebp)
  80043f:	50                   	push   %eax
  800440:	e8 04 02 00 00       	call   800649 <vcprintf>
  800445:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800448:	83 ec 08             	sub    $0x8,%esp
  80044b:	6a 00                	push   $0x0
  80044d:	68 98 28 80 00       	push   $0x802898
  800452:	e8 f2 01 00 00       	call   800649 <vcprintf>
  800457:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80045a:	e8 7d ff ff ff       	call   8003dc <exit>

	// should not return here
	while (1) ;
  80045f:	eb fe                	jmp    80045f <_panic+0x75>

00800461 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800461:	55                   	push   %ebp
  800462:	89 e5                	mov    %esp,%ebp
  800464:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800467:	a1 20 30 80 00       	mov    0x803020,%eax
  80046c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800472:	8b 45 0c             	mov    0xc(%ebp),%eax
  800475:	39 c2                	cmp    %eax,%edx
  800477:	74 14                	je     80048d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800479:	83 ec 04             	sub    $0x4,%esp
  80047c:	68 9c 28 80 00       	push   $0x80289c
  800481:	6a 26                	push   $0x26
  800483:	68 e8 28 80 00       	push   $0x8028e8
  800488:	e8 5d ff ff ff       	call   8003ea <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80048d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800494:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80049b:	e9 c5 00 00 00       	jmp    800565 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8004a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ad:	01 d0                	add    %edx,%eax
  8004af:	8b 00                	mov    (%eax),%eax
  8004b1:	85 c0                	test   %eax,%eax
  8004b3:	75 08                	jne    8004bd <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004b5:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004b8:	e9 a5 00 00 00       	jmp    800562 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004bd:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004c4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004cb:	eb 69                	jmp    800536 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004cd:	a1 20 30 80 00       	mov    0x803020,%eax
  8004d2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004d8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004db:	89 d0                	mov    %edx,%eax
  8004dd:	01 c0                	add    %eax,%eax
  8004df:	01 d0                	add    %edx,%eax
  8004e1:	c1 e0 03             	shl    $0x3,%eax
  8004e4:	01 c8                	add    %ecx,%eax
  8004e6:	8a 40 04             	mov    0x4(%eax),%al
  8004e9:	84 c0                	test   %al,%al
  8004eb:	75 46                	jne    800533 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004ed:	a1 20 30 80 00       	mov    0x803020,%eax
  8004f2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004f8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004fb:	89 d0                	mov    %edx,%eax
  8004fd:	01 c0                	add    %eax,%eax
  8004ff:	01 d0                	add    %edx,%eax
  800501:	c1 e0 03             	shl    $0x3,%eax
  800504:	01 c8                	add    %ecx,%eax
  800506:	8b 00                	mov    (%eax),%eax
  800508:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80050b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80050e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800513:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800515:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800518:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80051f:	8b 45 08             	mov    0x8(%ebp),%eax
  800522:	01 c8                	add    %ecx,%eax
  800524:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800526:	39 c2                	cmp    %eax,%edx
  800528:	75 09                	jne    800533 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80052a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800531:	eb 15                	jmp    800548 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800533:	ff 45 e8             	incl   -0x18(%ebp)
  800536:	a1 20 30 80 00       	mov    0x803020,%eax
  80053b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800541:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800544:	39 c2                	cmp    %eax,%edx
  800546:	77 85                	ja     8004cd <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800548:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80054c:	75 14                	jne    800562 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80054e:	83 ec 04             	sub    $0x4,%esp
  800551:	68 f4 28 80 00       	push   $0x8028f4
  800556:	6a 3a                	push   $0x3a
  800558:	68 e8 28 80 00       	push   $0x8028e8
  80055d:	e8 88 fe ff ff       	call   8003ea <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800562:	ff 45 f0             	incl   -0x10(%ebp)
  800565:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800568:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80056b:	0f 8c 2f ff ff ff    	jl     8004a0 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800571:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800578:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80057f:	eb 26                	jmp    8005a7 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800581:	a1 20 30 80 00       	mov    0x803020,%eax
  800586:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80058c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80058f:	89 d0                	mov    %edx,%eax
  800591:	01 c0                	add    %eax,%eax
  800593:	01 d0                	add    %edx,%eax
  800595:	c1 e0 03             	shl    $0x3,%eax
  800598:	01 c8                	add    %ecx,%eax
  80059a:	8a 40 04             	mov    0x4(%eax),%al
  80059d:	3c 01                	cmp    $0x1,%al
  80059f:	75 03                	jne    8005a4 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8005a1:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005a4:	ff 45 e0             	incl   -0x20(%ebp)
  8005a7:	a1 20 30 80 00       	mov    0x803020,%eax
  8005ac:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b5:	39 c2                	cmp    %eax,%edx
  8005b7:	77 c8                	ja     800581 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005bc:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005bf:	74 14                	je     8005d5 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005c1:	83 ec 04             	sub    $0x4,%esp
  8005c4:	68 48 29 80 00       	push   $0x802948
  8005c9:	6a 44                	push   $0x44
  8005cb:	68 e8 28 80 00       	push   $0x8028e8
  8005d0:	e8 15 fe ff ff       	call   8003ea <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005d5:	90                   	nop
  8005d6:	c9                   	leave  
  8005d7:	c3                   	ret    

008005d8 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005d8:	55                   	push   %ebp
  8005d9:	89 e5                	mov    %esp,%ebp
  8005db:	53                   	push   %ebx
  8005dc:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e2:	8b 00                	mov    (%eax),%eax
  8005e4:	8d 48 01             	lea    0x1(%eax),%ecx
  8005e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005ea:	89 0a                	mov    %ecx,(%edx)
  8005ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8005ef:	88 d1                	mov    %dl,%cl
  8005f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005f4:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fb:	8b 00                	mov    (%eax),%eax
  8005fd:	3d ff 00 00 00       	cmp    $0xff,%eax
  800602:	75 30                	jne    800634 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800604:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80060a:	a0 40 30 80 00       	mov    0x803040,%al
  80060f:	0f b6 c0             	movzbl %al,%eax
  800612:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800615:	8b 09                	mov    (%ecx),%ecx
  800617:	89 cb                	mov    %ecx,%ebx
  800619:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80061c:	83 c1 08             	add    $0x8,%ecx
  80061f:	52                   	push   %edx
  800620:	50                   	push   %eax
  800621:	53                   	push   %ebx
  800622:	51                   	push   %ecx
  800623:	e8 c8 10 00 00       	call   8016f0 <sys_cputs>
  800628:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80062b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800634:	8b 45 0c             	mov    0xc(%ebp),%eax
  800637:	8b 40 04             	mov    0x4(%eax),%eax
  80063a:	8d 50 01             	lea    0x1(%eax),%edx
  80063d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800640:	89 50 04             	mov    %edx,0x4(%eax)
}
  800643:	90                   	nop
  800644:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800647:	c9                   	leave  
  800648:	c3                   	ret    

00800649 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800649:	55                   	push   %ebp
  80064a:	89 e5                	mov    %esp,%ebp
  80064c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800652:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800659:	00 00 00 
	b.cnt = 0;
  80065c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800663:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800666:	ff 75 0c             	pushl  0xc(%ebp)
  800669:	ff 75 08             	pushl  0x8(%ebp)
  80066c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800672:	50                   	push   %eax
  800673:	68 d8 05 80 00       	push   $0x8005d8
  800678:	e8 5a 02 00 00       	call   8008d7 <vprintfmt>
  80067d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800680:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800686:	a0 40 30 80 00       	mov    0x803040,%al
  80068b:	0f b6 c0             	movzbl %al,%eax
  80068e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800694:	52                   	push   %edx
  800695:	50                   	push   %eax
  800696:	51                   	push   %ecx
  800697:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80069d:	83 c0 08             	add    $0x8,%eax
  8006a0:	50                   	push   %eax
  8006a1:	e8 4a 10 00 00       	call   8016f0 <sys_cputs>
  8006a6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006a9:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8006b0:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006b6:	c9                   	leave  
  8006b7:	c3                   	ret    

008006b8 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006b8:	55                   	push   %ebp
  8006b9:	89 e5                	mov    %esp,%ebp
  8006bb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006be:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8006c5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ce:	83 ec 08             	sub    $0x8,%esp
  8006d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d4:	50                   	push   %eax
  8006d5:	e8 6f ff ff ff       	call   800649 <vcprintf>
  8006da:	83 c4 10             	add    $0x10,%esp
  8006dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006e3:	c9                   	leave  
  8006e4:	c3                   	ret    

008006e5 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006e5:	55                   	push   %ebp
  8006e6:	89 e5                	mov    %esp,%ebp
  8006e8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006eb:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f5:	c1 e0 08             	shl    $0x8,%eax
  8006f8:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006fd:	8d 45 0c             	lea    0xc(%ebp),%eax
  800700:	83 c0 04             	add    $0x4,%eax
  800703:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800706:	8b 45 0c             	mov    0xc(%ebp),%eax
  800709:	83 ec 08             	sub    $0x8,%esp
  80070c:	ff 75 f4             	pushl  -0xc(%ebp)
  80070f:	50                   	push   %eax
  800710:	e8 34 ff ff ff       	call   800649 <vcprintf>
  800715:	83 c4 10             	add    $0x10,%esp
  800718:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80071b:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800722:	07 00 00 

	return cnt;
  800725:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800728:	c9                   	leave  
  800729:	c3                   	ret    

0080072a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80072a:	55                   	push   %ebp
  80072b:	89 e5                	mov    %esp,%ebp
  80072d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800730:	e8 ff 0f 00 00       	call   801734 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800735:	8d 45 0c             	lea    0xc(%ebp),%eax
  800738:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80073b:	8b 45 08             	mov    0x8(%ebp),%eax
  80073e:	83 ec 08             	sub    $0x8,%esp
  800741:	ff 75 f4             	pushl  -0xc(%ebp)
  800744:	50                   	push   %eax
  800745:	e8 ff fe ff ff       	call   800649 <vcprintf>
  80074a:	83 c4 10             	add    $0x10,%esp
  80074d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800750:	e8 f9 0f 00 00       	call   80174e <sys_unlock_cons>
	return cnt;
  800755:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800758:	c9                   	leave  
  800759:	c3                   	ret    

0080075a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80075a:	55                   	push   %ebp
  80075b:	89 e5                	mov    %esp,%ebp
  80075d:	53                   	push   %ebx
  80075e:	83 ec 14             	sub    $0x14,%esp
  800761:	8b 45 10             	mov    0x10(%ebp),%eax
  800764:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800767:	8b 45 14             	mov    0x14(%ebp),%eax
  80076a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80076d:	8b 45 18             	mov    0x18(%ebp),%eax
  800770:	ba 00 00 00 00       	mov    $0x0,%edx
  800775:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800778:	77 55                	ja     8007cf <printnum+0x75>
  80077a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80077d:	72 05                	jb     800784 <printnum+0x2a>
  80077f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800782:	77 4b                	ja     8007cf <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800784:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800787:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80078a:	8b 45 18             	mov    0x18(%ebp),%eax
  80078d:	ba 00 00 00 00       	mov    $0x0,%edx
  800792:	52                   	push   %edx
  800793:	50                   	push   %eax
  800794:	ff 75 f4             	pushl  -0xc(%ebp)
  800797:	ff 75 f0             	pushl  -0x10(%ebp)
  80079a:	e8 c5 1b 00 00       	call   802364 <__udivdi3>
  80079f:	83 c4 10             	add    $0x10,%esp
  8007a2:	83 ec 04             	sub    $0x4,%esp
  8007a5:	ff 75 20             	pushl  0x20(%ebp)
  8007a8:	53                   	push   %ebx
  8007a9:	ff 75 18             	pushl  0x18(%ebp)
  8007ac:	52                   	push   %edx
  8007ad:	50                   	push   %eax
  8007ae:	ff 75 0c             	pushl  0xc(%ebp)
  8007b1:	ff 75 08             	pushl  0x8(%ebp)
  8007b4:	e8 a1 ff ff ff       	call   80075a <printnum>
  8007b9:	83 c4 20             	add    $0x20,%esp
  8007bc:	eb 1a                	jmp    8007d8 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007be:	83 ec 08             	sub    $0x8,%esp
  8007c1:	ff 75 0c             	pushl  0xc(%ebp)
  8007c4:	ff 75 20             	pushl  0x20(%ebp)
  8007c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ca:	ff d0                	call   *%eax
  8007cc:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007cf:	ff 4d 1c             	decl   0x1c(%ebp)
  8007d2:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007d6:	7f e6                	jg     8007be <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007d8:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007db:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007e6:	53                   	push   %ebx
  8007e7:	51                   	push   %ecx
  8007e8:	52                   	push   %edx
  8007e9:	50                   	push   %eax
  8007ea:	e8 85 1c 00 00       	call   802474 <__umoddi3>
  8007ef:	83 c4 10             	add    $0x10,%esp
  8007f2:	05 b4 2b 80 00       	add    $0x802bb4,%eax
  8007f7:	8a 00                	mov    (%eax),%al
  8007f9:	0f be c0             	movsbl %al,%eax
  8007fc:	83 ec 08             	sub    $0x8,%esp
  8007ff:	ff 75 0c             	pushl  0xc(%ebp)
  800802:	50                   	push   %eax
  800803:	8b 45 08             	mov    0x8(%ebp),%eax
  800806:	ff d0                	call   *%eax
  800808:	83 c4 10             	add    $0x10,%esp
}
  80080b:	90                   	nop
  80080c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80080f:	c9                   	leave  
  800810:	c3                   	ret    

00800811 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800811:	55                   	push   %ebp
  800812:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800814:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800818:	7e 1c                	jle    800836 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	8b 00                	mov    (%eax),%eax
  80081f:	8d 50 08             	lea    0x8(%eax),%edx
  800822:	8b 45 08             	mov    0x8(%ebp),%eax
  800825:	89 10                	mov    %edx,(%eax)
  800827:	8b 45 08             	mov    0x8(%ebp),%eax
  80082a:	8b 00                	mov    (%eax),%eax
  80082c:	83 e8 08             	sub    $0x8,%eax
  80082f:	8b 50 04             	mov    0x4(%eax),%edx
  800832:	8b 00                	mov    (%eax),%eax
  800834:	eb 40                	jmp    800876 <getuint+0x65>
	else if (lflag)
  800836:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80083a:	74 1e                	je     80085a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80083c:	8b 45 08             	mov    0x8(%ebp),%eax
  80083f:	8b 00                	mov    (%eax),%eax
  800841:	8d 50 04             	lea    0x4(%eax),%edx
  800844:	8b 45 08             	mov    0x8(%ebp),%eax
  800847:	89 10                	mov    %edx,(%eax)
  800849:	8b 45 08             	mov    0x8(%ebp),%eax
  80084c:	8b 00                	mov    (%eax),%eax
  80084e:	83 e8 04             	sub    $0x4,%eax
  800851:	8b 00                	mov    (%eax),%eax
  800853:	ba 00 00 00 00       	mov    $0x0,%edx
  800858:	eb 1c                	jmp    800876 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80085a:	8b 45 08             	mov    0x8(%ebp),%eax
  80085d:	8b 00                	mov    (%eax),%eax
  80085f:	8d 50 04             	lea    0x4(%eax),%edx
  800862:	8b 45 08             	mov    0x8(%ebp),%eax
  800865:	89 10                	mov    %edx,(%eax)
  800867:	8b 45 08             	mov    0x8(%ebp),%eax
  80086a:	8b 00                	mov    (%eax),%eax
  80086c:	83 e8 04             	sub    $0x4,%eax
  80086f:	8b 00                	mov    (%eax),%eax
  800871:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800876:	5d                   	pop    %ebp
  800877:	c3                   	ret    

00800878 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800878:	55                   	push   %ebp
  800879:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80087b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80087f:	7e 1c                	jle    80089d <getint+0x25>
		return va_arg(*ap, long long);
  800881:	8b 45 08             	mov    0x8(%ebp),%eax
  800884:	8b 00                	mov    (%eax),%eax
  800886:	8d 50 08             	lea    0x8(%eax),%edx
  800889:	8b 45 08             	mov    0x8(%ebp),%eax
  80088c:	89 10                	mov    %edx,(%eax)
  80088e:	8b 45 08             	mov    0x8(%ebp),%eax
  800891:	8b 00                	mov    (%eax),%eax
  800893:	83 e8 08             	sub    $0x8,%eax
  800896:	8b 50 04             	mov    0x4(%eax),%edx
  800899:	8b 00                	mov    (%eax),%eax
  80089b:	eb 38                	jmp    8008d5 <getint+0x5d>
	else if (lflag)
  80089d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008a1:	74 1a                	je     8008bd <getint+0x45>
		return va_arg(*ap, long);
  8008a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a6:	8b 00                	mov    (%eax),%eax
  8008a8:	8d 50 04             	lea    0x4(%eax),%edx
  8008ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ae:	89 10                	mov    %edx,(%eax)
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	8b 00                	mov    (%eax),%eax
  8008b5:	83 e8 04             	sub    $0x4,%eax
  8008b8:	8b 00                	mov    (%eax),%eax
  8008ba:	99                   	cltd   
  8008bb:	eb 18                	jmp    8008d5 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c0:	8b 00                	mov    (%eax),%eax
  8008c2:	8d 50 04             	lea    0x4(%eax),%edx
  8008c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c8:	89 10                	mov    %edx,(%eax)
  8008ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cd:	8b 00                	mov    (%eax),%eax
  8008cf:	83 e8 04             	sub    $0x4,%eax
  8008d2:	8b 00                	mov    (%eax),%eax
  8008d4:	99                   	cltd   
}
  8008d5:	5d                   	pop    %ebp
  8008d6:	c3                   	ret    

008008d7 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008d7:	55                   	push   %ebp
  8008d8:	89 e5                	mov    %esp,%ebp
  8008da:	56                   	push   %esi
  8008db:	53                   	push   %ebx
  8008dc:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008df:	eb 17                	jmp    8008f8 <vprintfmt+0x21>
			if (ch == '\0')
  8008e1:	85 db                	test   %ebx,%ebx
  8008e3:	0f 84 c1 03 00 00    	je     800caa <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008e9:	83 ec 08             	sub    $0x8,%esp
  8008ec:	ff 75 0c             	pushl  0xc(%ebp)
  8008ef:	53                   	push   %ebx
  8008f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f3:	ff d0                	call   *%eax
  8008f5:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8008fb:	8d 50 01             	lea    0x1(%eax),%edx
  8008fe:	89 55 10             	mov    %edx,0x10(%ebp)
  800901:	8a 00                	mov    (%eax),%al
  800903:	0f b6 d8             	movzbl %al,%ebx
  800906:	83 fb 25             	cmp    $0x25,%ebx
  800909:	75 d6                	jne    8008e1 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80090b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80090f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800916:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80091d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800924:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80092b:	8b 45 10             	mov    0x10(%ebp),%eax
  80092e:	8d 50 01             	lea    0x1(%eax),%edx
  800931:	89 55 10             	mov    %edx,0x10(%ebp)
  800934:	8a 00                	mov    (%eax),%al
  800936:	0f b6 d8             	movzbl %al,%ebx
  800939:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80093c:	83 f8 5b             	cmp    $0x5b,%eax
  80093f:	0f 87 3d 03 00 00    	ja     800c82 <vprintfmt+0x3ab>
  800945:	8b 04 85 d8 2b 80 00 	mov    0x802bd8(,%eax,4),%eax
  80094c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80094e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800952:	eb d7                	jmp    80092b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800954:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800958:	eb d1                	jmp    80092b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80095a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800961:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800964:	89 d0                	mov    %edx,%eax
  800966:	c1 e0 02             	shl    $0x2,%eax
  800969:	01 d0                	add    %edx,%eax
  80096b:	01 c0                	add    %eax,%eax
  80096d:	01 d8                	add    %ebx,%eax
  80096f:	83 e8 30             	sub    $0x30,%eax
  800972:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800975:	8b 45 10             	mov    0x10(%ebp),%eax
  800978:	8a 00                	mov    (%eax),%al
  80097a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80097d:	83 fb 2f             	cmp    $0x2f,%ebx
  800980:	7e 3e                	jle    8009c0 <vprintfmt+0xe9>
  800982:	83 fb 39             	cmp    $0x39,%ebx
  800985:	7f 39                	jg     8009c0 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800987:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80098a:	eb d5                	jmp    800961 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80098c:	8b 45 14             	mov    0x14(%ebp),%eax
  80098f:	83 c0 04             	add    $0x4,%eax
  800992:	89 45 14             	mov    %eax,0x14(%ebp)
  800995:	8b 45 14             	mov    0x14(%ebp),%eax
  800998:	83 e8 04             	sub    $0x4,%eax
  80099b:	8b 00                	mov    (%eax),%eax
  80099d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8009a0:	eb 1f                	jmp    8009c1 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009a2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009a6:	79 83                	jns    80092b <vprintfmt+0x54>
				width = 0;
  8009a8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009af:	e9 77 ff ff ff       	jmp    80092b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009b4:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009bb:	e9 6b ff ff ff       	jmp    80092b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009c0:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009c1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c5:	0f 89 60 ff ff ff    	jns    80092b <vprintfmt+0x54>
				width = precision, precision = -1;
  8009cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009ce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009d1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009d8:	e9 4e ff ff ff       	jmp    80092b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009dd:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009e0:	e9 46 ff ff ff       	jmp    80092b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e8:	83 c0 04             	add    $0x4,%eax
  8009eb:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f1:	83 e8 04             	sub    $0x4,%eax
  8009f4:	8b 00                	mov    (%eax),%eax
  8009f6:	83 ec 08             	sub    $0x8,%esp
  8009f9:	ff 75 0c             	pushl  0xc(%ebp)
  8009fc:	50                   	push   %eax
  8009fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800a00:	ff d0                	call   *%eax
  800a02:	83 c4 10             	add    $0x10,%esp
			break;
  800a05:	e9 9b 02 00 00       	jmp    800ca5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a0a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0d:	83 c0 04             	add    $0x4,%eax
  800a10:	89 45 14             	mov    %eax,0x14(%ebp)
  800a13:	8b 45 14             	mov    0x14(%ebp),%eax
  800a16:	83 e8 04             	sub    $0x4,%eax
  800a19:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a1b:	85 db                	test   %ebx,%ebx
  800a1d:	79 02                	jns    800a21 <vprintfmt+0x14a>
				err = -err;
  800a1f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a21:	83 fb 64             	cmp    $0x64,%ebx
  800a24:	7f 0b                	jg     800a31 <vprintfmt+0x15a>
  800a26:	8b 34 9d 20 2a 80 00 	mov    0x802a20(,%ebx,4),%esi
  800a2d:	85 f6                	test   %esi,%esi
  800a2f:	75 19                	jne    800a4a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a31:	53                   	push   %ebx
  800a32:	68 c5 2b 80 00       	push   $0x802bc5
  800a37:	ff 75 0c             	pushl  0xc(%ebp)
  800a3a:	ff 75 08             	pushl  0x8(%ebp)
  800a3d:	e8 70 02 00 00       	call   800cb2 <printfmt>
  800a42:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a45:	e9 5b 02 00 00       	jmp    800ca5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a4a:	56                   	push   %esi
  800a4b:	68 ce 2b 80 00       	push   $0x802bce
  800a50:	ff 75 0c             	pushl  0xc(%ebp)
  800a53:	ff 75 08             	pushl  0x8(%ebp)
  800a56:	e8 57 02 00 00       	call   800cb2 <printfmt>
  800a5b:	83 c4 10             	add    $0x10,%esp
			break;
  800a5e:	e9 42 02 00 00       	jmp    800ca5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a63:	8b 45 14             	mov    0x14(%ebp),%eax
  800a66:	83 c0 04             	add    $0x4,%eax
  800a69:	89 45 14             	mov    %eax,0x14(%ebp)
  800a6c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a6f:	83 e8 04             	sub    $0x4,%eax
  800a72:	8b 30                	mov    (%eax),%esi
  800a74:	85 f6                	test   %esi,%esi
  800a76:	75 05                	jne    800a7d <vprintfmt+0x1a6>
				p = "(null)";
  800a78:	be d1 2b 80 00       	mov    $0x802bd1,%esi
			if (width > 0 && padc != '-')
  800a7d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a81:	7e 6d                	jle    800af0 <vprintfmt+0x219>
  800a83:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a87:	74 67                	je     800af0 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a89:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a8c:	83 ec 08             	sub    $0x8,%esp
  800a8f:	50                   	push   %eax
  800a90:	56                   	push   %esi
  800a91:	e8 1e 03 00 00       	call   800db4 <strnlen>
  800a96:	83 c4 10             	add    $0x10,%esp
  800a99:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a9c:	eb 16                	jmp    800ab4 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a9e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800aa2:	83 ec 08             	sub    $0x8,%esp
  800aa5:	ff 75 0c             	pushl  0xc(%ebp)
  800aa8:	50                   	push   %eax
  800aa9:	8b 45 08             	mov    0x8(%ebp),%eax
  800aac:	ff d0                	call   *%eax
  800aae:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800ab1:	ff 4d e4             	decl   -0x1c(%ebp)
  800ab4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ab8:	7f e4                	jg     800a9e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aba:	eb 34                	jmp    800af0 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800abc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ac0:	74 1c                	je     800ade <vprintfmt+0x207>
  800ac2:	83 fb 1f             	cmp    $0x1f,%ebx
  800ac5:	7e 05                	jle    800acc <vprintfmt+0x1f5>
  800ac7:	83 fb 7e             	cmp    $0x7e,%ebx
  800aca:	7e 12                	jle    800ade <vprintfmt+0x207>
					putch('?', putdat);
  800acc:	83 ec 08             	sub    $0x8,%esp
  800acf:	ff 75 0c             	pushl  0xc(%ebp)
  800ad2:	6a 3f                	push   $0x3f
  800ad4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad7:	ff d0                	call   *%eax
  800ad9:	83 c4 10             	add    $0x10,%esp
  800adc:	eb 0f                	jmp    800aed <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ade:	83 ec 08             	sub    $0x8,%esp
  800ae1:	ff 75 0c             	pushl  0xc(%ebp)
  800ae4:	53                   	push   %ebx
  800ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae8:	ff d0                	call   *%eax
  800aea:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aed:	ff 4d e4             	decl   -0x1c(%ebp)
  800af0:	89 f0                	mov    %esi,%eax
  800af2:	8d 70 01             	lea    0x1(%eax),%esi
  800af5:	8a 00                	mov    (%eax),%al
  800af7:	0f be d8             	movsbl %al,%ebx
  800afa:	85 db                	test   %ebx,%ebx
  800afc:	74 24                	je     800b22 <vprintfmt+0x24b>
  800afe:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b02:	78 b8                	js     800abc <vprintfmt+0x1e5>
  800b04:	ff 4d e0             	decl   -0x20(%ebp)
  800b07:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b0b:	79 af                	jns    800abc <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b0d:	eb 13                	jmp    800b22 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b0f:	83 ec 08             	sub    $0x8,%esp
  800b12:	ff 75 0c             	pushl  0xc(%ebp)
  800b15:	6a 20                	push   $0x20
  800b17:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1a:	ff d0                	call   *%eax
  800b1c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b1f:	ff 4d e4             	decl   -0x1c(%ebp)
  800b22:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b26:	7f e7                	jg     800b0f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b28:	e9 78 01 00 00       	jmp    800ca5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b2d:	83 ec 08             	sub    $0x8,%esp
  800b30:	ff 75 e8             	pushl  -0x18(%ebp)
  800b33:	8d 45 14             	lea    0x14(%ebp),%eax
  800b36:	50                   	push   %eax
  800b37:	e8 3c fd ff ff       	call   800878 <getint>
  800b3c:	83 c4 10             	add    $0x10,%esp
  800b3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b42:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b48:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b4b:	85 d2                	test   %edx,%edx
  800b4d:	79 23                	jns    800b72 <vprintfmt+0x29b>
				putch('-', putdat);
  800b4f:	83 ec 08             	sub    $0x8,%esp
  800b52:	ff 75 0c             	pushl  0xc(%ebp)
  800b55:	6a 2d                	push   $0x2d
  800b57:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5a:	ff d0                	call   *%eax
  800b5c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b62:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b65:	f7 d8                	neg    %eax
  800b67:	83 d2 00             	adc    $0x0,%edx
  800b6a:	f7 da                	neg    %edx
  800b6c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b6f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b72:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b79:	e9 bc 00 00 00       	jmp    800c3a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b7e:	83 ec 08             	sub    $0x8,%esp
  800b81:	ff 75 e8             	pushl  -0x18(%ebp)
  800b84:	8d 45 14             	lea    0x14(%ebp),%eax
  800b87:	50                   	push   %eax
  800b88:	e8 84 fc ff ff       	call   800811 <getuint>
  800b8d:	83 c4 10             	add    $0x10,%esp
  800b90:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b93:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b96:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b9d:	e9 98 00 00 00       	jmp    800c3a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ba2:	83 ec 08             	sub    $0x8,%esp
  800ba5:	ff 75 0c             	pushl  0xc(%ebp)
  800ba8:	6a 58                	push   $0x58
  800baa:	8b 45 08             	mov    0x8(%ebp),%eax
  800bad:	ff d0                	call   *%eax
  800baf:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bb2:	83 ec 08             	sub    $0x8,%esp
  800bb5:	ff 75 0c             	pushl  0xc(%ebp)
  800bb8:	6a 58                	push   $0x58
  800bba:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbd:	ff d0                	call   *%eax
  800bbf:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bc2:	83 ec 08             	sub    $0x8,%esp
  800bc5:	ff 75 0c             	pushl  0xc(%ebp)
  800bc8:	6a 58                	push   $0x58
  800bca:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcd:	ff d0                	call   *%eax
  800bcf:	83 c4 10             	add    $0x10,%esp
			break;
  800bd2:	e9 ce 00 00 00       	jmp    800ca5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bd7:	83 ec 08             	sub    $0x8,%esp
  800bda:	ff 75 0c             	pushl  0xc(%ebp)
  800bdd:	6a 30                	push   $0x30
  800bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800be2:	ff d0                	call   *%eax
  800be4:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800be7:	83 ec 08             	sub    $0x8,%esp
  800bea:	ff 75 0c             	pushl  0xc(%ebp)
  800bed:	6a 78                	push   $0x78
  800bef:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf2:	ff d0                	call   *%eax
  800bf4:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bf7:	8b 45 14             	mov    0x14(%ebp),%eax
  800bfa:	83 c0 04             	add    $0x4,%eax
  800bfd:	89 45 14             	mov    %eax,0x14(%ebp)
  800c00:	8b 45 14             	mov    0x14(%ebp),%eax
  800c03:	83 e8 04             	sub    $0x4,%eax
  800c06:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c12:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c19:	eb 1f                	jmp    800c3a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c1b:	83 ec 08             	sub    $0x8,%esp
  800c1e:	ff 75 e8             	pushl  -0x18(%ebp)
  800c21:	8d 45 14             	lea    0x14(%ebp),%eax
  800c24:	50                   	push   %eax
  800c25:	e8 e7 fb ff ff       	call   800811 <getuint>
  800c2a:	83 c4 10             	add    $0x10,%esp
  800c2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c30:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c33:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c3a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c41:	83 ec 04             	sub    $0x4,%esp
  800c44:	52                   	push   %edx
  800c45:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c48:	50                   	push   %eax
  800c49:	ff 75 f4             	pushl  -0xc(%ebp)
  800c4c:	ff 75 f0             	pushl  -0x10(%ebp)
  800c4f:	ff 75 0c             	pushl  0xc(%ebp)
  800c52:	ff 75 08             	pushl  0x8(%ebp)
  800c55:	e8 00 fb ff ff       	call   80075a <printnum>
  800c5a:	83 c4 20             	add    $0x20,%esp
			break;
  800c5d:	eb 46                	jmp    800ca5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c5f:	83 ec 08             	sub    $0x8,%esp
  800c62:	ff 75 0c             	pushl  0xc(%ebp)
  800c65:	53                   	push   %ebx
  800c66:	8b 45 08             	mov    0x8(%ebp),%eax
  800c69:	ff d0                	call   *%eax
  800c6b:	83 c4 10             	add    $0x10,%esp
			break;
  800c6e:	eb 35                	jmp    800ca5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c70:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c77:	eb 2c                	jmp    800ca5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c79:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c80:	eb 23                	jmp    800ca5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c82:	83 ec 08             	sub    $0x8,%esp
  800c85:	ff 75 0c             	pushl  0xc(%ebp)
  800c88:	6a 25                	push   $0x25
  800c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8d:	ff d0                	call   *%eax
  800c8f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c92:	ff 4d 10             	decl   0x10(%ebp)
  800c95:	eb 03                	jmp    800c9a <vprintfmt+0x3c3>
  800c97:	ff 4d 10             	decl   0x10(%ebp)
  800c9a:	8b 45 10             	mov    0x10(%ebp),%eax
  800c9d:	48                   	dec    %eax
  800c9e:	8a 00                	mov    (%eax),%al
  800ca0:	3c 25                	cmp    $0x25,%al
  800ca2:	75 f3                	jne    800c97 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ca4:	90                   	nop
		}
	}
  800ca5:	e9 35 fc ff ff       	jmp    8008df <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800caa:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800cab:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800cae:	5b                   	pop    %ebx
  800caf:	5e                   	pop    %esi
  800cb0:	5d                   	pop    %ebp
  800cb1:	c3                   	ret    

00800cb2 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cb2:	55                   	push   %ebp
  800cb3:	89 e5                	mov    %esp,%ebp
  800cb5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cb8:	8d 45 10             	lea    0x10(%ebp),%eax
  800cbb:	83 c0 04             	add    $0x4,%eax
  800cbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cc1:	8b 45 10             	mov    0x10(%ebp),%eax
  800cc4:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc7:	50                   	push   %eax
  800cc8:	ff 75 0c             	pushl  0xc(%ebp)
  800ccb:	ff 75 08             	pushl  0x8(%ebp)
  800cce:	e8 04 fc ff ff       	call   8008d7 <vprintfmt>
  800cd3:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cd6:	90                   	nop
  800cd7:	c9                   	leave  
  800cd8:	c3                   	ret    

00800cd9 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cd9:	55                   	push   %ebp
  800cda:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdf:	8b 40 08             	mov    0x8(%eax),%eax
  800ce2:	8d 50 01             	lea    0x1(%eax),%edx
  800ce5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce8:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ceb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cee:	8b 10                	mov    (%eax),%edx
  800cf0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf3:	8b 40 04             	mov    0x4(%eax),%eax
  800cf6:	39 c2                	cmp    %eax,%edx
  800cf8:	73 12                	jae    800d0c <sprintputch+0x33>
		*b->buf++ = ch;
  800cfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfd:	8b 00                	mov    (%eax),%eax
  800cff:	8d 48 01             	lea    0x1(%eax),%ecx
  800d02:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d05:	89 0a                	mov    %ecx,(%edx)
  800d07:	8b 55 08             	mov    0x8(%ebp),%edx
  800d0a:	88 10                	mov    %dl,(%eax)
}
  800d0c:	90                   	nop
  800d0d:	5d                   	pop    %ebp
  800d0e:	c3                   	ret    

00800d0f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d0f:	55                   	push   %ebp
  800d10:	89 e5                	mov    %esp,%ebp
  800d12:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d15:	8b 45 08             	mov    0x8(%ebp),%eax
  800d18:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d21:	8b 45 08             	mov    0x8(%ebp),%eax
  800d24:	01 d0                	add    %edx,%eax
  800d26:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d29:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d30:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d34:	74 06                	je     800d3c <vsnprintf+0x2d>
  800d36:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d3a:	7f 07                	jg     800d43 <vsnprintf+0x34>
		return -E_INVAL;
  800d3c:	b8 03 00 00 00       	mov    $0x3,%eax
  800d41:	eb 20                	jmp    800d63 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d43:	ff 75 14             	pushl  0x14(%ebp)
  800d46:	ff 75 10             	pushl  0x10(%ebp)
  800d49:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d4c:	50                   	push   %eax
  800d4d:	68 d9 0c 80 00       	push   $0x800cd9
  800d52:	e8 80 fb ff ff       	call   8008d7 <vprintfmt>
  800d57:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d5a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d5d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d60:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d63:	c9                   	leave  
  800d64:	c3                   	ret    

00800d65 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d65:	55                   	push   %ebp
  800d66:	89 e5                	mov    %esp,%ebp
  800d68:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d6b:	8d 45 10             	lea    0x10(%ebp),%eax
  800d6e:	83 c0 04             	add    $0x4,%eax
  800d71:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d74:	8b 45 10             	mov    0x10(%ebp),%eax
  800d77:	ff 75 f4             	pushl  -0xc(%ebp)
  800d7a:	50                   	push   %eax
  800d7b:	ff 75 0c             	pushl  0xc(%ebp)
  800d7e:	ff 75 08             	pushl  0x8(%ebp)
  800d81:	e8 89 ff ff ff       	call   800d0f <vsnprintf>
  800d86:	83 c4 10             	add    $0x10,%esp
  800d89:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d8f:	c9                   	leave  
  800d90:	c3                   	ret    

00800d91 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d91:	55                   	push   %ebp
  800d92:	89 e5                	mov    %esp,%ebp
  800d94:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d97:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d9e:	eb 06                	jmp    800da6 <strlen+0x15>
		n++;
  800da0:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800da3:	ff 45 08             	incl   0x8(%ebp)
  800da6:	8b 45 08             	mov    0x8(%ebp),%eax
  800da9:	8a 00                	mov    (%eax),%al
  800dab:	84 c0                	test   %al,%al
  800dad:	75 f1                	jne    800da0 <strlen+0xf>
		n++;
	return n;
  800daf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800db2:	c9                   	leave  
  800db3:	c3                   	ret    

00800db4 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800db4:	55                   	push   %ebp
  800db5:	89 e5                	mov    %esp,%ebp
  800db7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc1:	eb 09                	jmp    800dcc <strnlen+0x18>
		n++;
  800dc3:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dc6:	ff 45 08             	incl   0x8(%ebp)
  800dc9:	ff 4d 0c             	decl   0xc(%ebp)
  800dcc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dd0:	74 09                	je     800ddb <strnlen+0x27>
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	8a 00                	mov    (%eax),%al
  800dd7:	84 c0                	test   %al,%al
  800dd9:	75 e8                	jne    800dc3 <strnlen+0xf>
		n++;
	return n;
  800ddb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dde:	c9                   	leave  
  800ddf:	c3                   	ret    

00800de0 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800de0:	55                   	push   %ebp
  800de1:	89 e5                	mov    %esp,%ebp
  800de3:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800de6:	8b 45 08             	mov    0x8(%ebp),%eax
  800de9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dec:	90                   	nop
  800ded:	8b 45 08             	mov    0x8(%ebp),%eax
  800df0:	8d 50 01             	lea    0x1(%eax),%edx
  800df3:	89 55 08             	mov    %edx,0x8(%ebp)
  800df6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df9:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dfc:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dff:	8a 12                	mov    (%edx),%dl
  800e01:	88 10                	mov    %dl,(%eax)
  800e03:	8a 00                	mov    (%eax),%al
  800e05:	84 c0                	test   %al,%al
  800e07:	75 e4                	jne    800ded <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e09:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e0c:	c9                   	leave  
  800e0d:	c3                   	ret    

00800e0e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e0e:	55                   	push   %ebp
  800e0f:	89 e5                	mov    %esp,%ebp
  800e11:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e1a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e21:	eb 1f                	jmp    800e42 <strncpy+0x34>
		*dst++ = *src;
  800e23:	8b 45 08             	mov    0x8(%ebp),%eax
  800e26:	8d 50 01             	lea    0x1(%eax),%edx
  800e29:	89 55 08             	mov    %edx,0x8(%ebp)
  800e2c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e2f:	8a 12                	mov    (%edx),%dl
  800e31:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e36:	8a 00                	mov    (%eax),%al
  800e38:	84 c0                	test   %al,%al
  800e3a:	74 03                	je     800e3f <strncpy+0x31>
			src++;
  800e3c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e3f:	ff 45 fc             	incl   -0x4(%ebp)
  800e42:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e45:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e48:	72 d9                	jb     800e23 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e4a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e4d:	c9                   	leave  
  800e4e:	c3                   	ret    

00800e4f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e4f:	55                   	push   %ebp
  800e50:	89 e5                	mov    %esp,%ebp
  800e52:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e5b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e5f:	74 30                	je     800e91 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e61:	eb 16                	jmp    800e79 <strlcpy+0x2a>
			*dst++ = *src++;
  800e63:	8b 45 08             	mov    0x8(%ebp),%eax
  800e66:	8d 50 01             	lea    0x1(%eax),%edx
  800e69:	89 55 08             	mov    %edx,0x8(%ebp)
  800e6c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e6f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e72:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e75:	8a 12                	mov    (%edx),%dl
  800e77:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e79:	ff 4d 10             	decl   0x10(%ebp)
  800e7c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e80:	74 09                	je     800e8b <strlcpy+0x3c>
  800e82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e85:	8a 00                	mov    (%eax),%al
  800e87:	84 c0                	test   %al,%al
  800e89:	75 d8                	jne    800e63 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e91:	8b 55 08             	mov    0x8(%ebp),%edx
  800e94:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e97:	29 c2                	sub    %eax,%edx
  800e99:	89 d0                	mov    %edx,%eax
}
  800e9b:	c9                   	leave  
  800e9c:	c3                   	ret    

00800e9d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e9d:	55                   	push   %ebp
  800e9e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ea0:	eb 06                	jmp    800ea8 <strcmp+0xb>
		p++, q++;
  800ea2:	ff 45 08             	incl   0x8(%ebp)
  800ea5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	8a 00                	mov    (%eax),%al
  800ead:	84 c0                	test   %al,%al
  800eaf:	74 0e                	je     800ebf <strcmp+0x22>
  800eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb4:	8a 10                	mov    (%eax),%dl
  800eb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	38 c2                	cmp    %al,%dl
  800ebd:	74 e3                	je     800ea2 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec2:	8a 00                	mov    (%eax),%al
  800ec4:	0f b6 d0             	movzbl %al,%edx
  800ec7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eca:	8a 00                	mov    (%eax),%al
  800ecc:	0f b6 c0             	movzbl %al,%eax
  800ecf:	29 c2                	sub    %eax,%edx
  800ed1:	89 d0                	mov    %edx,%eax
}
  800ed3:	5d                   	pop    %ebp
  800ed4:	c3                   	ret    

00800ed5 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ed5:	55                   	push   %ebp
  800ed6:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ed8:	eb 09                	jmp    800ee3 <strncmp+0xe>
		n--, p++, q++;
  800eda:	ff 4d 10             	decl   0x10(%ebp)
  800edd:	ff 45 08             	incl   0x8(%ebp)
  800ee0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ee3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee7:	74 17                	je     800f00 <strncmp+0x2b>
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	84 c0                	test   %al,%al
  800ef0:	74 0e                	je     800f00 <strncmp+0x2b>
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	8a 10                	mov    (%eax),%dl
  800ef7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efa:	8a 00                	mov    (%eax),%al
  800efc:	38 c2                	cmp    %al,%dl
  800efe:	74 da                	je     800eda <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f00:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f04:	75 07                	jne    800f0d <strncmp+0x38>
		return 0;
  800f06:	b8 00 00 00 00       	mov    $0x0,%eax
  800f0b:	eb 14                	jmp    800f21 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f10:	8a 00                	mov    (%eax),%al
  800f12:	0f b6 d0             	movzbl %al,%edx
  800f15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f18:	8a 00                	mov    (%eax),%al
  800f1a:	0f b6 c0             	movzbl %al,%eax
  800f1d:	29 c2                	sub    %eax,%edx
  800f1f:	89 d0                	mov    %edx,%eax
}
  800f21:	5d                   	pop    %ebp
  800f22:	c3                   	ret    

00800f23 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f23:	55                   	push   %ebp
  800f24:	89 e5                	mov    %esp,%ebp
  800f26:	83 ec 04             	sub    $0x4,%esp
  800f29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f2f:	eb 12                	jmp    800f43 <strchr+0x20>
		if (*s == c)
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	8a 00                	mov    (%eax),%al
  800f36:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f39:	75 05                	jne    800f40 <strchr+0x1d>
			return (char *) s;
  800f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3e:	eb 11                	jmp    800f51 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f40:	ff 45 08             	incl   0x8(%ebp)
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
  800f46:	8a 00                	mov    (%eax),%al
  800f48:	84 c0                	test   %al,%al
  800f4a:	75 e5                	jne    800f31 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f4c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f51:	c9                   	leave  
  800f52:	c3                   	ret    

00800f53 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f53:	55                   	push   %ebp
  800f54:	89 e5                	mov    %esp,%ebp
  800f56:	83 ec 04             	sub    $0x4,%esp
  800f59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f5f:	eb 0d                	jmp    800f6e <strfind+0x1b>
		if (*s == c)
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	8a 00                	mov    (%eax),%al
  800f66:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f69:	74 0e                	je     800f79 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f6b:	ff 45 08             	incl   0x8(%ebp)
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	8a 00                	mov    (%eax),%al
  800f73:	84 c0                	test   %al,%al
  800f75:	75 ea                	jne    800f61 <strfind+0xe>
  800f77:	eb 01                	jmp    800f7a <strfind+0x27>
		if (*s == c)
			break;
  800f79:	90                   	nop
	return (char *) s;
  800f7a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f7d:	c9                   	leave  
  800f7e:	c3                   	ret    

00800f7f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f7f:	55                   	push   %ebp
  800f80:	89 e5                	mov    %esp,%ebp
  800f82:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f85:	8b 45 08             	mov    0x8(%ebp),%eax
  800f88:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f8b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8f:	76 63                	jbe    800ff4 <memset+0x75>
		uint64 data_block = c;
  800f91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f94:	99                   	cltd   
  800f95:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f98:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa1:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fa5:	c1 e0 08             	shl    $0x8,%eax
  800fa8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fab:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb4:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fb8:	c1 e0 10             	shl    $0x10,%eax
  800fbb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fbe:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc7:	89 c2                	mov    %eax,%edx
  800fc9:	b8 00 00 00 00       	mov    $0x0,%eax
  800fce:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fd1:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fd4:	eb 18                	jmp    800fee <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fd6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fd9:	8d 41 08             	lea    0x8(%ecx),%eax
  800fdc:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe5:	89 01                	mov    %eax,(%ecx)
  800fe7:	89 51 04             	mov    %edx,0x4(%ecx)
  800fea:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fee:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff2:	77 e2                	ja     800fd6 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ff4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff8:	74 23                	je     80101d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ffa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ffd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801000:	eb 0e                	jmp    801010 <memset+0x91>
			*p8++ = (uint8)c;
  801002:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801005:	8d 50 01             	lea    0x1(%eax),%edx
  801008:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80100b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80100e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801010:	8b 45 10             	mov    0x10(%ebp),%eax
  801013:	8d 50 ff             	lea    -0x1(%eax),%edx
  801016:	89 55 10             	mov    %edx,0x10(%ebp)
  801019:	85 c0                	test   %eax,%eax
  80101b:	75 e5                	jne    801002 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801020:	c9                   	leave  
  801021:	c3                   	ret    

00801022 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801022:	55                   	push   %ebp
  801023:	89 e5                	mov    %esp,%ebp
  801025:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801028:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80102e:	8b 45 08             	mov    0x8(%ebp),%eax
  801031:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801034:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801038:	76 24                	jbe    80105e <memcpy+0x3c>
		while(n >= 8){
  80103a:	eb 1c                	jmp    801058 <memcpy+0x36>
			*d64 = *s64;
  80103c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80103f:	8b 50 04             	mov    0x4(%eax),%edx
  801042:	8b 00                	mov    (%eax),%eax
  801044:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801047:	89 01                	mov    %eax,(%ecx)
  801049:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80104c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801050:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801054:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801058:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80105c:	77 de                	ja     80103c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80105e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801062:	74 31                	je     801095 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801064:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801067:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80106a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801070:	eb 16                	jmp    801088 <memcpy+0x66>
			*d8++ = *s8++;
  801072:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801075:	8d 50 01             	lea    0x1(%eax),%edx
  801078:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80107b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801081:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801084:	8a 12                	mov    (%edx),%dl
  801086:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801088:	8b 45 10             	mov    0x10(%ebp),%eax
  80108b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108e:	89 55 10             	mov    %edx,0x10(%ebp)
  801091:	85 c0                	test   %eax,%eax
  801093:	75 dd                	jne    801072 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801098:	c9                   	leave  
  801099:	c3                   	ret    

0080109a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80109a:	55                   	push   %ebp
  80109b:	89 e5                	mov    %esp,%ebp
  80109d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010af:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010b2:	73 50                	jae    801104 <memmove+0x6a>
  8010b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ba:	01 d0                	add    %edx,%eax
  8010bc:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010bf:	76 43                	jbe    801104 <memmove+0x6a>
		s += n;
  8010c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c4:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ca:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010cd:	eb 10                	jmp    8010df <memmove+0x45>
			*--d = *--s;
  8010cf:	ff 4d f8             	decl   -0x8(%ebp)
  8010d2:	ff 4d fc             	decl   -0x4(%ebp)
  8010d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d8:	8a 10                	mov    (%eax),%dl
  8010da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010dd:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010df:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010e5:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e8:	85 c0                	test   %eax,%eax
  8010ea:	75 e3                	jne    8010cf <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010ec:	eb 23                	jmp    801111 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f1:	8d 50 01             	lea    0x1(%eax),%edx
  8010f4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010f7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010fa:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010fd:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801100:	8a 12                	mov    (%edx),%dl
  801102:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801104:	8b 45 10             	mov    0x10(%ebp),%eax
  801107:	8d 50 ff             	lea    -0x1(%eax),%edx
  80110a:	89 55 10             	mov    %edx,0x10(%ebp)
  80110d:	85 c0                	test   %eax,%eax
  80110f:	75 dd                	jne    8010ee <memmove+0x54>
			*d++ = *s++;

	return dst;
  801111:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801114:	c9                   	leave  
  801115:	c3                   	ret    

00801116 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801116:	55                   	push   %ebp
  801117:	89 e5                	mov    %esp,%ebp
  801119:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80111c:	8b 45 08             	mov    0x8(%ebp),%eax
  80111f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801122:	8b 45 0c             	mov    0xc(%ebp),%eax
  801125:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801128:	eb 2a                	jmp    801154 <memcmp+0x3e>
		if (*s1 != *s2)
  80112a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80112d:	8a 10                	mov    (%eax),%dl
  80112f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801132:	8a 00                	mov    (%eax),%al
  801134:	38 c2                	cmp    %al,%dl
  801136:	74 16                	je     80114e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801138:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113b:	8a 00                	mov    (%eax),%al
  80113d:	0f b6 d0             	movzbl %al,%edx
  801140:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	0f b6 c0             	movzbl %al,%eax
  801148:	29 c2                	sub    %eax,%edx
  80114a:	89 d0                	mov    %edx,%eax
  80114c:	eb 18                	jmp    801166 <memcmp+0x50>
		s1++, s2++;
  80114e:	ff 45 fc             	incl   -0x4(%ebp)
  801151:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801154:	8b 45 10             	mov    0x10(%ebp),%eax
  801157:	8d 50 ff             	lea    -0x1(%eax),%edx
  80115a:	89 55 10             	mov    %edx,0x10(%ebp)
  80115d:	85 c0                	test   %eax,%eax
  80115f:	75 c9                	jne    80112a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801161:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801166:	c9                   	leave  
  801167:	c3                   	ret    

00801168 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801168:	55                   	push   %ebp
  801169:	89 e5                	mov    %esp,%ebp
  80116b:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80116e:	8b 55 08             	mov    0x8(%ebp),%edx
  801171:	8b 45 10             	mov    0x10(%ebp),%eax
  801174:	01 d0                	add    %edx,%eax
  801176:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801179:	eb 15                	jmp    801190 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	8a 00                	mov    (%eax),%al
  801180:	0f b6 d0             	movzbl %al,%edx
  801183:	8b 45 0c             	mov    0xc(%ebp),%eax
  801186:	0f b6 c0             	movzbl %al,%eax
  801189:	39 c2                	cmp    %eax,%edx
  80118b:	74 0d                	je     80119a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80118d:	ff 45 08             	incl   0x8(%ebp)
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801196:	72 e3                	jb     80117b <memfind+0x13>
  801198:	eb 01                	jmp    80119b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80119a:	90                   	nop
	return (void *) s;
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119e:	c9                   	leave  
  80119f:	c3                   	ret    

008011a0 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011a0:	55                   	push   %ebp
  8011a1:	89 e5                	mov    %esp,%ebp
  8011a3:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011a6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011ad:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b4:	eb 03                	jmp    8011b9 <strtol+0x19>
		s++;
  8011b6:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	8a 00                	mov    (%eax),%al
  8011be:	3c 20                	cmp    $0x20,%al
  8011c0:	74 f4                	je     8011b6 <strtol+0x16>
  8011c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c5:	8a 00                	mov    (%eax),%al
  8011c7:	3c 09                	cmp    $0x9,%al
  8011c9:	74 eb                	je     8011b6 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	3c 2b                	cmp    $0x2b,%al
  8011d2:	75 05                	jne    8011d9 <strtol+0x39>
		s++;
  8011d4:	ff 45 08             	incl   0x8(%ebp)
  8011d7:	eb 13                	jmp    8011ec <strtol+0x4c>
	else if (*s == '-')
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	8a 00                	mov    (%eax),%al
  8011de:	3c 2d                	cmp    $0x2d,%al
  8011e0:	75 0a                	jne    8011ec <strtol+0x4c>
		s++, neg = 1;
  8011e2:	ff 45 08             	incl   0x8(%ebp)
  8011e5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011ec:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011f0:	74 06                	je     8011f8 <strtol+0x58>
  8011f2:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011f6:	75 20                	jne    801218 <strtol+0x78>
  8011f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fb:	8a 00                	mov    (%eax),%al
  8011fd:	3c 30                	cmp    $0x30,%al
  8011ff:	75 17                	jne    801218 <strtol+0x78>
  801201:	8b 45 08             	mov    0x8(%ebp),%eax
  801204:	40                   	inc    %eax
  801205:	8a 00                	mov    (%eax),%al
  801207:	3c 78                	cmp    $0x78,%al
  801209:	75 0d                	jne    801218 <strtol+0x78>
		s += 2, base = 16;
  80120b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80120f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801216:	eb 28                	jmp    801240 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801218:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80121c:	75 15                	jne    801233 <strtol+0x93>
  80121e:	8b 45 08             	mov    0x8(%ebp),%eax
  801221:	8a 00                	mov    (%eax),%al
  801223:	3c 30                	cmp    $0x30,%al
  801225:	75 0c                	jne    801233 <strtol+0x93>
		s++, base = 8;
  801227:	ff 45 08             	incl   0x8(%ebp)
  80122a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801231:	eb 0d                	jmp    801240 <strtol+0xa0>
	else if (base == 0)
  801233:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801237:	75 07                	jne    801240 <strtol+0xa0>
		base = 10;
  801239:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801240:	8b 45 08             	mov    0x8(%ebp),%eax
  801243:	8a 00                	mov    (%eax),%al
  801245:	3c 2f                	cmp    $0x2f,%al
  801247:	7e 19                	jle    801262 <strtol+0xc2>
  801249:	8b 45 08             	mov    0x8(%ebp),%eax
  80124c:	8a 00                	mov    (%eax),%al
  80124e:	3c 39                	cmp    $0x39,%al
  801250:	7f 10                	jg     801262 <strtol+0xc2>
			dig = *s - '0';
  801252:	8b 45 08             	mov    0x8(%ebp),%eax
  801255:	8a 00                	mov    (%eax),%al
  801257:	0f be c0             	movsbl %al,%eax
  80125a:	83 e8 30             	sub    $0x30,%eax
  80125d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801260:	eb 42                	jmp    8012a4 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	8a 00                	mov    (%eax),%al
  801267:	3c 60                	cmp    $0x60,%al
  801269:	7e 19                	jle    801284 <strtol+0xe4>
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	8a 00                	mov    (%eax),%al
  801270:	3c 7a                	cmp    $0x7a,%al
  801272:	7f 10                	jg     801284 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801274:	8b 45 08             	mov    0x8(%ebp),%eax
  801277:	8a 00                	mov    (%eax),%al
  801279:	0f be c0             	movsbl %al,%eax
  80127c:	83 e8 57             	sub    $0x57,%eax
  80127f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801282:	eb 20                	jmp    8012a4 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801284:	8b 45 08             	mov    0x8(%ebp),%eax
  801287:	8a 00                	mov    (%eax),%al
  801289:	3c 40                	cmp    $0x40,%al
  80128b:	7e 39                	jle    8012c6 <strtol+0x126>
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
  801290:	8a 00                	mov    (%eax),%al
  801292:	3c 5a                	cmp    $0x5a,%al
  801294:	7f 30                	jg     8012c6 <strtol+0x126>
			dig = *s - 'A' + 10;
  801296:	8b 45 08             	mov    0x8(%ebp),%eax
  801299:	8a 00                	mov    (%eax),%al
  80129b:	0f be c0             	movsbl %al,%eax
  80129e:	83 e8 37             	sub    $0x37,%eax
  8012a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012aa:	7d 19                	jge    8012c5 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012ac:	ff 45 08             	incl   0x8(%ebp)
  8012af:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012b2:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012b6:	89 c2                	mov    %eax,%edx
  8012b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012bb:	01 d0                	add    %edx,%eax
  8012bd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012c0:	e9 7b ff ff ff       	jmp    801240 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012c5:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012c6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ca:	74 08                	je     8012d4 <strtol+0x134>
		*endptr = (char *) s;
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d2:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012d4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d8:	74 07                	je     8012e1 <strtol+0x141>
  8012da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012dd:	f7 d8                	neg    %eax
  8012df:	eb 03                	jmp    8012e4 <strtol+0x144>
  8012e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012e4:	c9                   	leave  
  8012e5:	c3                   	ret    

008012e6 <ltostr>:

void
ltostr(long value, char *str)
{
  8012e6:	55                   	push   %ebp
  8012e7:	89 e5                	mov    %esp,%ebp
  8012e9:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012f3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012fa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012fe:	79 13                	jns    801313 <ltostr+0x2d>
	{
		neg = 1;
  801300:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801307:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80130d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801310:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801313:	8b 45 08             	mov    0x8(%ebp),%eax
  801316:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80131b:	99                   	cltd   
  80131c:	f7 f9                	idiv   %ecx
  80131e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801321:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801324:	8d 50 01             	lea    0x1(%eax),%edx
  801327:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80132a:	89 c2                	mov    %eax,%edx
  80132c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132f:	01 d0                	add    %edx,%eax
  801331:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801334:	83 c2 30             	add    $0x30,%edx
  801337:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801339:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80133c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801341:	f7 e9                	imul   %ecx
  801343:	c1 fa 02             	sar    $0x2,%edx
  801346:	89 c8                	mov    %ecx,%eax
  801348:	c1 f8 1f             	sar    $0x1f,%eax
  80134b:	29 c2                	sub    %eax,%edx
  80134d:	89 d0                	mov    %edx,%eax
  80134f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801352:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801356:	75 bb                	jne    801313 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801358:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80135f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801362:	48                   	dec    %eax
  801363:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801366:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80136a:	74 3d                	je     8013a9 <ltostr+0xc3>
		start = 1 ;
  80136c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801373:	eb 34                	jmp    8013a9 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801375:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801378:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137b:	01 d0                	add    %edx,%eax
  80137d:	8a 00                	mov    (%eax),%al
  80137f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801382:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801385:	8b 45 0c             	mov    0xc(%ebp),%eax
  801388:	01 c2                	add    %eax,%edx
  80138a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80138d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801390:	01 c8                	add    %ecx,%eax
  801392:	8a 00                	mov    (%eax),%al
  801394:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801396:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801399:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139c:	01 c2                	add    %eax,%edx
  80139e:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013a1:	88 02                	mov    %al,(%edx)
		start++ ;
  8013a3:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013a6:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ac:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013af:	7c c4                	jl     801375 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013b1:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b7:	01 d0                	add    %edx,%eax
  8013b9:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013bc:	90                   	nop
  8013bd:	c9                   	leave  
  8013be:	c3                   	ret    

008013bf <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013bf:	55                   	push   %ebp
  8013c0:	89 e5                	mov    %esp,%ebp
  8013c2:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013c5:	ff 75 08             	pushl  0x8(%ebp)
  8013c8:	e8 c4 f9 ff ff       	call   800d91 <strlen>
  8013cd:	83 c4 04             	add    $0x4,%esp
  8013d0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013d3:	ff 75 0c             	pushl  0xc(%ebp)
  8013d6:	e8 b6 f9 ff ff       	call   800d91 <strlen>
  8013db:	83 c4 04             	add    $0x4,%esp
  8013de:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013e1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ef:	eb 17                	jmp    801408 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013f1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f7:	01 c2                	add    %eax,%edx
  8013f9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	01 c8                	add    %ecx,%eax
  801401:	8a 00                	mov    (%eax),%al
  801403:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801405:	ff 45 fc             	incl   -0x4(%ebp)
  801408:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80140b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80140e:	7c e1                	jl     8013f1 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801410:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801417:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80141e:	eb 1f                	jmp    80143f <strcconcat+0x80>
		final[s++] = str2[i] ;
  801420:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801423:	8d 50 01             	lea    0x1(%eax),%edx
  801426:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801429:	89 c2                	mov    %eax,%edx
  80142b:	8b 45 10             	mov    0x10(%ebp),%eax
  80142e:	01 c2                	add    %eax,%edx
  801430:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801433:	8b 45 0c             	mov    0xc(%ebp),%eax
  801436:	01 c8                	add    %ecx,%eax
  801438:	8a 00                	mov    (%eax),%al
  80143a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80143c:	ff 45 f8             	incl   -0x8(%ebp)
  80143f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801442:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801445:	7c d9                	jl     801420 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801447:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80144a:	8b 45 10             	mov    0x10(%ebp),%eax
  80144d:	01 d0                	add    %edx,%eax
  80144f:	c6 00 00             	movb   $0x0,(%eax)
}
  801452:	90                   	nop
  801453:	c9                   	leave  
  801454:	c3                   	ret    

00801455 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801455:	55                   	push   %ebp
  801456:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801458:	8b 45 14             	mov    0x14(%ebp),%eax
  80145b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801461:	8b 45 14             	mov    0x14(%ebp),%eax
  801464:	8b 00                	mov    (%eax),%eax
  801466:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80146d:	8b 45 10             	mov    0x10(%ebp),%eax
  801470:	01 d0                	add    %edx,%eax
  801472:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801478:	eb 0c                	jmp    801486 <strsplit+0x31>
			*string++ = 0;
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
  80147d:	8d 50 01             	lea    0x1(%eax),%edx
  801480:	89 55 08             	mov    %edx,0x8(%ebp)
  801483:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801486:	8b 45 08             	mov    0x8(%ebp),%eax
  801489:	8a 00                	mov    (%eax),%al
  80148b:	84 c0                	test   %al,%al
  80148d:	74 18                	je     8014a7 <strsplit+0x52>
  80148f:	8b 45 08             	mov    0x8(%ebp),%eax
  801492:	8a 00                	mov    (%eax),%al
  801494:	0f be c0             	movsbl %al,%eax
  801497:	50                   	push   %eax
  801498:	ff 75 0c             	pushl  0xc(%ebp)
  80149b:	e8 83 fa ff ff       	call   800f23 <strchr>
  8014a0:	83 c4 08             	add    $0x8,%esp
  8014a3:	85 c0                	test   %eax,%eax
  8014a5:	75 d3                	jne    80147a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014aa:	8a 00                	mov    (%eax),%al
  8014ac:	84 c0                	test   %al,%al
  8014ae:	74 5a                	je     80150a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b3:	8b 00                	mov    (%eax),%eax
  8014b5:	83 f8 0f             	cmp    $0xf,%eax
  8014b8:	75 07                	jne    8014c1 <strsplit+0x6c>
		{
			return 0;
  8014ba:	b8 00 00 00 00       	mov    $0x0,%eax
  8014bf:	eb 66                	jmp    801527 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c4:	8b 00                	mov    (%eax),%eax
  8014c6:	8d 48 01             	lea    0x1(%eax),%ecx
  8014c9:	8b 55 14             	mov    0x14(%ebp),%edx
  8014cc:	89 0a                	mov    %ecx,(%edx)
  8014ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d8:	01 c2                	add    %eax,%edx
  8014da:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dd:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014df:	eb 03                	jmp    8014e4 <strsplit+0x8f>
			string++;
  8014e1:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e7:	8a 00                	mov    (%eax),%al
  8014e9:	84 c0                	test   %al,%al
  8014eb:	74 8b                	je     801478 <strsplit+0x23>
  8014ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f0:	8a 00                	mov    (%eax),%al
  8014f2:	0f be c0             	movsbl %al,%eax
  8014f5:	50                   	push   %eax
  8014f6:	ff 75 0c             	pushl  0xc(%ebp)
  8014f9:	e8 25 fa ff ff       	call   800f23 <strchr>
  8014fe:	83 c4 08             	add    $0x8,%esp
  801501:	85 c0                	test   %eax,%eax
  801503:	74 dc                	je     8014e1 <strsplit+0x8c>
			string++;
	}
  801505:	e9 6e ff ff ff       	jmp    801478 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80150a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80150b:	8b 45 14             	mov    0x14(%ebp),%eax
  80150e:	8b 00                	mov    (%eax),%eax
  801510:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801517:	8b 45 10             	mov    0x10(%ebp),%eax
  80151a:	01 d0                	add    %edx,%eax
  80151c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801522:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801527:	c9                   	leave  
  801528:	c3                   	ret    

00801529 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801529:	55                   	push   %ebp
  80152a:	89 e5                	mov    %esp,%ebp
  80152c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80152f:	8b 45 08             	mov    0x8(%ebp),%eax
  801532:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801535:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80153c:	eb 4a                	jmp    801588 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80153e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801541:	8b 45 08             	mov    0x8(%ebp),%eax
  801544:	01 c2                	add    %eax,%edx
  801546:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801549:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154c:	01 c8                	add    %ecx,%eax
  80154e:	8a 00                	mov    (%eax),%al
  801550:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801552:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801555:	8b 45 0c             	mov    0xc(%ebp),%eax
  801558:	01 d0                	add    %edx,%eax
  80155a:	8a 00                	mov    (%eax),%al
  80155c:	3c 40                	cmp    $0x40,%al
  80155e:	7e 25                	jle    801585 <str2lower+0x5c>
  801560:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801563:	8b 45 0c             	mov    0xc(%ebp),%eax
  801566:	01 d0                	add    %edx,%eax
  801568:	8a 00                	mov    (%eax),%al
  80156a:	3c 5a                	cmp    $0x5a,%al
  80156c:	7f 17                	jg     801585 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80156e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801571:	8b 45 08             	mov    0x8(%ebp),%eax
  801574:	01 d0                	add    %edx,%eax
  801576:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801579:	8b 55 08             	mov    0x8(%ebp),%edx
  80157c:	01 ca                	add    %ecx,%edx
  80157e:	8a 12                	mov    (%edx),%dl
  801580:	83 c2 20             	add    $0x20,%edx
  801583:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801585:	ff 45 fc             	incl   -0x4(%ebp)
  801588:	ff 75 0c             	pushl  0xc(%ebp)
  80158b:	e8 01 f8 ff ff       	call   800d91 <strlen>
  801590:	83 c4 04             	add    $0x4,%esp
  801593:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801596:	7f a6                	jg     80153e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801598:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80159b:	c9                   	leave  
  80159c:	c3                   	ret    

0080159d <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80159d:	55                   	push   %ebp
  80159e:	89 e5                	mov    %esp,%ebp
  8015a0:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015a3:	a1 08 30 80 00       	mov    0x803008,%eax
  8015a8:	85 c0                	test   %eax,%eax
  8015aa:	74 2d                	je     8015d9 <uheap_init+0x3c>
	{
		buddy_init();
  8015ac:	e8 87 06 00 00       	call   801c38 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015b1:	e8 31 05 00 00       	call   801ae7 <sys_get_uheap_strategy>
  8015b6:	a3 48 30 80 00       	mov    %eax,0x803048
		uheapPageAllocStart = USER_HEAP_START;
  8015bb:	c7 05 20 31 80 00 00 	movl   $0x80000000,0x803120
  8015c2:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015c5:	c7 05 4c 30 80 00 00 	movl   $0x80000000,0x80304c
  8015cc:	00 00 80 
		__firstTimeFlag = 0;
  8015cf:	c7 05 08 30 80 00 00 	movl   $0x0,0x803008
  8015d6:	00 00 00 
	}
}
  8015d9:	90                   	nop
  8015da:	c9                   	leave  
  8015db:	c3                   	ret    

008015dc <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8015dc:	55                   	push   %ebp
  8015dd:	89 e5                	mov    %esp,%ebp
  8015df:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  8015e2:	83 ec 04             	sub    $0x4,%esp
  8015e5:	68 48 2d 80 00       	push   $0x802d48
  8015ea:	6a 25                	push   $0x25
  8015ec:	68 79 2d 80 00       	push   $0x802d79
  8015f1:	e8 f4 ed ff ff       	call   8003ea <_panic>

008015f6 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8015f6:	55                   	push   %ebp
  8015f7:	89 e5                	mov    %esp,%ebp
  8015f9:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  8015fc:	83 ec 04             	sub    $0x4,%esp
  8015ff:	68 88 2d 80 00       	push   $0x802d88
  801604:	6a 2f                	push   $0x2f
  801606:	68 79 2d 80 00       	push   $0x802d79
  80160b:	e8 da ed ff ff       	call   8003ea <_panic>

00801610 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801610:	55                   	push   %ebp
  801611:	89 e5                	mov    %esp,%ebp
  801613:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801616:	e8 82 ff ff ff       	call   80159d <uheap_init>
	if (size == 0) return NULL ;
  80161b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80161f:	75 07                	jne    801628 <malloc+0x18>
  801621:	b8 00 00 00 00       	mov    $0x0,%eax
  801626:	eb 14                	jmp    80163c <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801628:	83 ec 04             	sub    $0x4,%esp
  80162b:	68 bc 2d 80 00       	push   $0x802dbc
  801630:	6a 43                	push   $0x43
  801632:	68 79 2d 80 00       	push   $0x802d79
  801637:	e8 ae ed ff ff       	call   8003ea <_panic>
}
  80163c:	c9                   	leave  
  80163d:	c3                   	ret    

0080163e <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80163e:	55                   	push   %ebp
  80163f:	89 e5                	mov    %esp,%ebp
  801641:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801644:	83 ec 04             	sub    $0x4,%esp
  801647:	68 e4 2d 80 00       	push   $0x802de4
  80164c:	6a 4e                	push   $0x4e
  80164e:	68 79 2d 80 00       	push   $0x802d79
  801653:	e8 92 ed ff ff       	call   8003ea <_panic>

00801658 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801658:	55                   	push   %ebp
  801659:	89 e5                	mov    %esp,%ebp
  80165b:	83 ec 18             	sub    $0x18,%esp
  80165e:	8b 45 10             	mov    0x10(%ebp),%eax
  801661:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801664:	e8 34 ff ff ff       	call   80159d <uheap_init>
	if (size == 0) return NULL ;
  801669:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80166d:	75 07                	jne    801676 <smalloc+0x1e>
  80166f:	b8 00 00 00 00       	mov    $0x0,%eax
  801674:	eb 14                	jmp    80168a <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801676:	83 ec 04             	sub    $0x4,%esp
  801679:	68 08 2e 80 00       	push   $0x802e08
  80167e:	6a 5f                	push   $0x5f
  801680:	68 79 2d 80 00       	push   $0x802d79
  801685:	e8 60 ed ff ff       	call   8003ea <_panic>
}
  80168a:	c9                   	leave  
  80168b:	c3                   	ret    

0080168c <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80168c:	55                   	push   %ebp
  80168d:	89 e5                	mov    %esp,%ebp
  80168f:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801692:	e8 06 ff ff ff       	call   80159d <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801697:	83 ec 04             	sub    $0x4,%esp
  80169a:	68 30 2e 80 00       	push   $0x802e30
  80169f:	6a 6f                	push   $0x6f
  8016a1:	68 79 2d 80 00       	push   $0x802d79
  8016a6:	e8 3f ed ff ff       	call   8003ea <_panic>

008016ab <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8016ab:	55                   	push   %ebp
  8016ac:	89 e5                	mov    %esp,%ebp
  8016ae:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8016b1:	83 ec 04             	sub    $0x4,%esp
  8016b4:	68 54 2e 80 00       	push   $0x802e54
  8016b9:	6a 7e                	push   $0x7e
  8016bb:	68 79 2d 80 00       	push   $0x802d79
  8016c0:	e8 25 ed ff ff       	call   8003ea <_panic>

008016c5 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016c5:	55                   	push   %ebp
  8016c6:	89 e5                	mov    %esp,%ebp
  8016c8:	57                   	push   %edi
  8016c9:	56                   	push   %esi
  8016ca:	53                   	push   %ebx
  8016cb:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016d7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016da:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016dd:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016e0:	cd 30                	int    $0x30
  8016e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016e8:	83 c4 10             	add    $0x10,%esp
  8016eb:	5b                   	pop    %ebx
  8016ec:	5e                   	pop    %esi
  8016ed:	5f                   	pop    %edi
  8016ee:	5d                   	pop    %ebp
  8016ef:	c3                   	ret    

008016f0 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016f0:	55                   	push   %ebp
  8016f1:	89 e5                	mov    %esp,%ebp
  8016f3:	83 ec 04             	sub    $0x4,%esp
  8016f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016fc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016ff:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801703:	8b 45 08             	mov    0x8(%ebp),%eax
  801706:	6a 00                	push   $0x0
  801708:	51                   	push   %ecx
  801709:	52                   	push   %edx
  80170a:	ff 75 0c             	pushl  0xc(%ebp)
  80170d:	50                   	push   %eax
  80170e:	6a 00                	push   $0x0
  801710:	e8 b0 ff ff ff       	call   8016c5 <syscall>
  801715:	83 c4 18             	add    $0x18,%esp
}
  801718:	90                   	nop
  801719:	c9                   	leave  
  80171a:	c3                   	ret    

0080171b <sys_cgetc>:

int
sys_cgetc(void)
{
  80171b:	55                   	push   %ebp
  80171c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80171e:	6a 00                	push   $0x0
  801720:	6a 00                	push   $0x0
  801722:	6a 00                	push   $0x0
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	6a 02                	push   $0x2
  80172a:	e8 96 ff ff ff       	call   8016c5 <syscall>
  80172f:	83 c4 18             	add    $0x18,%esp
}
  801732:	c9                   	leave  
  801733:	c3                   	ret    

00801734 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801734:	55                   	push   %ebp
  801735:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	6a 00                	push   $0x0
  80173d:	6a 00                	push   $0x0
  80173f:	6a 00                	push   $0x0
  801741:	6a 03                	push   $0x3
  801743:	e8 7d ff ff ff       	call   8016c5 <syscall>
  801748:	83 c4 18             	add    $0x18,%esp
}
  80174b:	90                   	nop
  80174c:	c9                   	leave  
  80174d:	c3                   	ret    

0080174e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80174e:	55                   	push   %ebp
  80174f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	6a 00                	push   $0x0
  801757:	6a 00                	push   $0x0
  801759:	6a 00                	push   $0x0
  80175b:	6a 04                	push   $0x4
  80175d:	e8 63 ff ff ff       	call   8016c5 <syscall>
  801762:	83 c4 18             	add    $0x18,%esp
}
  801765:	90                   	nop
  801766:	c9                   	leave  
  801767:	c3                   	ret    

00801768 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801768:	55                   	push   %ebp
  801769:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80176b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80176e:	8b 45 08             	mov    0x8(%ebp),%eax
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	6a 00                	push   $0x0
  801777:	52                   	push   %edx
  801778:	50                   	push   %eax
  801779:	6a 08                	push   $0x8
  80177b:	e8 45 ff ff ff       	call   8016c5 <syscall>
  801780:	83 c4 18             	add    $0x18,%esp
}
  801783:	c9                   	leave  
  801784:	c3                   	ret    

00801785 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801785:	55                   	push   %ebp
  801786:	89 e5                	mov    %esp,%ebp
  801788:	56                   	push   %esi
  801789:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80178a:	8b 75 18             	mov    0x18(%ebp),%esi
  80178d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801790:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801793:	8b 55 0c             	mov    0xc(%ebp),%edx
  801796:	8b 45 08             	mov    0x8(%ebp),%eax
  801799:	56                   	push   %esi
  80179a:	53                   	push   %ebx
  80179b:	51                   	push   %ecx
  80179c:	52                   	push   %edx
  80179d:	50                   	push   %eax
  80179e:	6a 09                	push   $0x9
  8017a0:	e8 20 ff ff ff       	call   8016c5 <syscall>
  8017a5:	83 c4 18             	add    $0x18,%esp
}
  8017a8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017ab:	5b                   	pop    %ebx
  8017ac:	5e                   	pop    %esi
  8017ad:	5d                   	pop    %ebp
  8017ae:	c3                   	ret    

008017af <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017af:	55                   	push   %ebp
  8017b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017b2:	6a 00                	push   $0x0
  8017b4:	6a 00                	push   $0x0
  8017b6:	6a 00                	push   $0x0
  8017b8:	6a 00                	push   $0x0
  8017ba:	ff 75 08             	pushl  0x8(%ebp)
  8017bd:	6a 0a                	push   $0xa
  8017bf:	e8 01 ff ff ff       	call   8016c5 <syscall>
  8017c4:	83 c4 18             	add    $0x18,%esp
}
  8017c7:	c9                   	leave  
  8017c8:	c3                   	ret    

008017c9 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017c9:	55                   	push   %ebp
  8017ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017cc:	6a 00                	push   $0x0
  8017ce:	6a 00                	push   $0x0
  8017d0:	6a 00                	push   $0x0
  8017d2:	ff 75 0c             	pushl  0xc(%ebp)
  8017d5:	ff 75 08             	pushl  0x8(%ebp)
  8017d8:	6a 0b                	push   $0xb
  8017da:	e8 e6 fe ff ff       	call   8016c5 <syscall>
  8017df:	83 c4 18             	add    $0x18,%esp
}
  8017e2:	c9                   	leave  
  8017e3:	c3                   	ret    

008017e4 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017e4:	55                   	push   %ebp
  8017e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017e7:	6a 00                	push   $0x0
  8017e9:	6a 00                	push   $0x0
  8017eb:	6a 00                	push   $0x0
  8017ed:	6a 00                	push   $0x0
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 0c                	push   $0xc
  8017f3:	e8 cd fe ff ff       	call   8016c5 <syscall>
  8017f8:	83 c4 18             	add    $0x18,%esp
}
  8017fb:	c9                   	leave  
  8017fc:	c3                   	ret    

008017fd <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017fd:	55                   	push   %ebp
  8017fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	6a 00                	push   $0x0
  801806:	6a 00                	push   $0x0
  801808:	6a 00                	push   $0x0
  80180a:	6a 0d                	push   $0xd
  80180c:	e8 b4 fe ff ff       	call   8016c5 <syscall>
  801811:	83 c4 18             	add    $0x18,%esp
}
  801814:	c9                   	leave  
  801815:	c3                   	ret    

00801816 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801816:	55                   	push   %ebp
  801817:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801819:	6a 00                	push   $0x0
  80181b:	6a 00                	push   $0x0
  80181d:	6a 00                	push   $0x0
  80181f:	6a 00                	push   $0x0
  801821:	6a 00                	push   $0x0
  801823:	6a 0e                	push   $0xe
  801825:	e8 9b fe ff ff       	call   8016c5 <syscall>
  80182a:	83 c4 18             	add    $0x18,%esp
}
  80182d:	c9                   	leave  
  80182e:	c3                   	ret    

0080182f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80182f:	55                   	push   %ebp
  801830:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801832:	6a 00                	push   $0x0
  801834:	6a 00                	push   $0x0
  801836:	6a 00                	push   $0x0
  801838:	6a 00                	push   $0x0
  80183a:	6a 00                	push   $0x0
  80183c:	6a 0f                	push   $0xf
  80183e:	e8 82 fe ff ff       	call   8016c5 <syscall>
  801843:	83 c4 18             	add    $0x18,%esp
}
  801846:	c9                   	leave  
  801847:	c3                   	ret    

00801848 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801848:	55                   	push   %ebp
  801849:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	6a 00                	push   $0x0
  801853:	ff 75 08             	pushl  0x8(%ebp)
  801856:	6a 10                	push   $0x10
  801858:	e8 68 fe ff ff       	call   8016c5 <syscall>
  80185d:	83 c4 18             	add    $0x18,%esp
}
  801860:	c9                   	leave  
  801861:	c3                   	ret    

00801862 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801862:	55                   	push   %ebp
  801863:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 11                	push   $0x11
  801871:	e8 4f fe ff ff       	call   8016c5 <syscall>
  801876:	83 c4 18             	add    $0x18,%esp
}
  801879:	90                   	nop
  80187a:	c9                   	leave  
  80187b:	c3                   	ret    

0080187c <sys_cputc>:

void
sys_cputc(const char c)
{
  80187c:	55                   	push   %ebp
  80187d:	89 e5                	mov    %esp,%ebp
  80187f:	83 ec 04             	sub    $0x4,%esp
  801882:	8b 45 08             	mov    0x8(%ebp),%eax
  801885:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801888:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	50                   	push   %eax
  801895:	6a 01                	push   $0x1
  801897:	e8 29 fe ff ff       	call   8016c5 <syscall>
  80189c:	83 c4 18             	add    $0x18,%esp
}
  80189f:	90                   	nop
  8018a0:	c9                   	leave  
  8018a1:	c3                   	ret    

008018a2 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018a2:	55                   	push   %ebp
  8018a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 14                	push   $0x14
  8018b1:	e8 0f fe ff ff       	call   8016c5 <syscall>
  8018b6:	83 c4 18             	add    $0x18,%esp
}
  8018b9:	90                   	nop
  8018ba:	c9                   	leave  
  8018bb:	c3                   	ret    

008018bc <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018bc:	55                   	push   %ebp
  8018bd:	89 e5                	mov    %esp,%ebp
  8018bf:	83 ec 04             	sub    $0x4,%esp
  8018c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8018c5:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018c8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018cb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d2:	6a 00                	push   $0x0
  8018d4:	51                   	push   %ecx
  8018d5:	52                   	push   %edx
  8018d6:	ff 75 0c             	pushl  0xc(%ebp)
  8018d9:	50                   	push   %eax
  8018da:	6a 15                	push   $0x15
  8018dc:	e8 e4 fd ff ff       	call   8016c5 <syscall>
  8018e1:	83 c4 18             	add    $0x18,%esp
}
  8018e4:	c9                   	leave  
  8018e5:	c3                   	ret    

008018e6 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018e6:	55                   	push   %ebp
  8018e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018e9:	8b 55 10             	mov    0x10(%ebp),%edx
  8018ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 00                	push   $0x0
  8018f3:	52                   	push   %edx
  8018f4:	50                   	push   %eax
  8018f5:	ff 75 08             	pushl  0x8(%ebp)
  8018f8:	6a 16                	push   $0x16
  8018fa:	e8 c6 fd ff ff       	call   8016c5 <syscall>
  8018ff:	83 c4 18             	add    $0x18,%esp
}
  801902:	c9                   	leave  
  801903:	c3                   	ret    

00801904 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801904:	55                   	push   %ebp
  801905:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801907:	8b 55 0c             	mov    0xc(%ebp),%edx
  80190a:	8b 45 08             	mov    0x8(%ebp),%eax
  80190d:	6a 00                	push   $0x0
  80190f:	6a 00                	push   $0x0
  801911:	6a 00                	push   $0x0
  801913:	52                   	push   %edx
  801914:	50                   	push   %eax
  801915:	6a 17                	push   $0x17
  801917:	e8 a9 fd ff ff       	call   8016c5 <syscall>
  80191c:	83 c4 18             	add    $0x18,%esp
}
  80191f:	c9                   	leave  
  801920:	c3                   	ret    

00801921 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801921:	55                   	push   %ebp
  801922:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801924:	8b 55 0c             	mov    0xc(%ebp),%edx
  801927:	8b 45 08             	mov    0x8(%ebp),%eax
  80192a:	6a 00                	push   $0x0
  80192c:	6a 00                	push   $0x0
  80192e:	6a 00                	push   $0x0
  801930:	52                   	push   %edx
  801931:	50                   	push   %eax
  801932:	6a 18                	push   $0x18
  801934:	e8 8c fd ff ff       	call   8016c5 <syscall>
  801939:	83 c4 18             	add    $0x18,%esp
}
  80193c:	c9                   	leave  
  80193d:	c3                   	ret    

0080193e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80193e:	55                   	push   %ebp
  80193f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801941:	8b 45 08             	mov    0x8(%ebp),%eax
  801944:	6a 00                	push   $0x0
  801946:	ff 75 14             	pushl  0x14(%ebp)
  801949:	ff 75 10             	pushl  0x10(%ebp)
  80194c:	ff 75 0c             	pushl  0xc(%ebp)
  80194f:	50                   	push   %eax
  801950:	6a 19                	push   $0x19
  801952:	e8 6e fd ff ff       	call   8016c5 <syscall>
  801957:	83 c4 18             	add    $0x18,%esp
}
  80195a:	c9                   	leave  
  80195b:	c3                   	ret    

0080195c <sys_run_env>:

void sys_run_env(int32 envId)
{
  80195c:	55                   	push   %ebp
  80195d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80195f:	8b 45 08             	mov    0x8(%ebp),%eax
  801962:	6a 00                	push   $0x0
  801964:	6a 00                	push   $0x0
  801966:	6a 00                	push   $0x0
  801968:	6a 00                	push   $0x0
  80196a:	50                   	push   %eax
  80196b:	6a 1a                	push   $0x1a
  80196d:	e8 53 fd ff ff       	call   8016c5 <syscall>
  801972:	83 c4 18             	add    $0x18,%esp
}
  801975:	90                   	nop
  801976:	c9                   	leave  
  801977:	c3                   	ret    

00801978 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801978:	55                   	push   %ebp
  801979:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80197b:	8b 45 08             	mov    0x8(%ebp),%eax
  80197e:	6a 00                	push   $0x0
  801980:	6a 00                	push   $0x0
  801982:	6a 00                	push   $0x0
  801984:	6a 00                	push   $0x0
  801986:	50                   	push   %eax
  801987:	6a 1b                	push   $0x1b
  801989:	e8 37 fd ff ff       	call   8016c5 <syscall>
  80198e:	83 c4 18             	add    $0x18,%esp
}
  801991:	c9                   	leave  
  801992:	c3                   	ret    

00801993 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801993:	55                   	push   %ebp
  801994:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801996:	6a 00                	push   $0x0
  801998:	6a 00                	push   $0x0
  80199a:	6a 00                	push   $0x0
  80199c:	6a 00                	push   $0x0
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 05                	push   $0x5
  8019a2:	e8 1e fd ff ff       	call   8016c5 <syscall>
  8019a7:	83 c4 18             	add    $0x18,%esp
}
  8019aa:	c9                   	leave  
  8019ab:	c3                   	ret    

008019ac <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019ac:	55                   	push   %ebp
  8019ad:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 00                	push   $0x0
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 06                	push   $0x6
  8019bb:	e8 05 fd ff ff       	call   8016c5 <syscall>
  8019c0:	83 c4 18             	add    $0x18,%esp
}
  8019c3:	c9                   	leave  
  8019c4:	c3                   	ret    

008019c5 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019c5:	55                   	push   %ebp
  8019c6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019c8:	6a 00                	push   $0x0
  8019ca:	6a 00                	push   $0x0
  8019cc:	6a 00                	push   $0x0
  8019ce:	6a 00                	push   $0x0
  8019d0:	6a 00                	push   $0x0
  8019d2:	6a 07                	push   $0x7
  8019d4:	e8 ec fc ff ff       	call   8016c5 <syscall>
  8019d9:	83 c4 18             	add    $0x18,%esp
}
  8019dc:	c9                   	leave  
  8019dd:	c3                   	ret    

008019de <sys_exit_env>:


void sys_exit_env(void)
{
  8019de:	55                   	push   %ebp
  8019df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 00                	push   $0x0
  8019e7:	6a 00                	push   $0x0
  8019e9:	6a 00                	push   $0x0
  8019eb:	6a 1c                	push   $0x1c
  8019ed:	e8 d3 fc ff ff       	call   8016c5 <syscall>
  8019f2:	83 c4 18             	add    $0x18,%esp
}
  8019f5:	90                   	nop
  8019f6:	c9                   	leave  
  8019f7:	c3                   	ret    

008019f8 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019f8:	55                   	push   %ebp
  8019f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	ff 75 10             	pushl  0x10(%ebp)
  801a02:	ff 75 0c             	pushl  0xc(%ebp)
  801a05:	ff 75 08             	pushl  0x8(%ebp)
  801a08:	6a 13                	push   $0x13
  801a0a:	e8 b6 fc ff ff       	call   8016c5 <syscall>
  801a0f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a12:	90                   	nop
}
  801a13:	c9                   	leave  
  801a14:	c3                   	ret    

00801a15 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a15:	55                   	push   %ebp
  801a16:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 00                	push   $0x0
  801a1e:	6a 00                	push   $0x0
  801a20:	6a 00                	push   $0x0
  801a22:	6a 1e                	push   $0x1e
  801a24:	e8 9c fc ff ff       	call   8016c5 <syscall>
  801a29:	83 c4 18             	add    $0x18,%esp
}
  801a2c:	c9                   	leave  
  801a2d:	c3                   	ret    

00801a2e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a2e:	55                   	push   %ebp
  801a2f:	89 e5                	mov    %esp,%ebp
  801a31:	83 ec 04             	sub    $0x4,%esp
  801a34:	8b 45 08             	mov    0x8(%ebp),%eax
  801a37:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a3a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a3e:	6a 00                	push   $0x0
  801a40:	6a 00                	push   $0x0
  801a42:	6a 00                	push   $0x0
  801a44:	6a 00                	push   $0x0
  801a46:	50                   	push   %eax
  801a47:	6a 1f                	push   $0x1f
  801a49:	e8 77 fc ff ff       	call   8016c5 <syscall>
  801a4e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a51:	90                   	nop
}
  801a52:	c9                   	leave  
  801a53:	c3                   	ret    

00801a54 <rsttst>:
void rsttst()
{
  801a54:	55                   	push   %ebp
  801a55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a57:	6a 00                	push   $0x0
  801a59:	6a 00                	push   $0x0
  801a5b:	6a 00                	push   $0x0
  801a5d:	6a 00                	push   $0x0
  801a5f:	6a 00                	push   $0x0
  801a61:	6a 21                	push   $0x21
  801a63:	e8 5d fc ff ff       	call   8016c5 <syscall>
  801a68:	83 c4 18             	add    $0x18,%esp
	return ;
  801a6b:	90                   	nop
}
  801a6c:	c9                   	leave  
  801a6d:	c3                   	ret    

00801a6e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a6e:	55                   	push   %ebp
  801a6f:	89 e5                	mov    %esp,%ebp
  801a71:	83 ec 04             	sub    $0x4,%esp
  801a74:	8b 45 14             	mov    0x14(%ebp),%eax
  801a77:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a7a:	8b 55 18             	mov    0x18(%ebp),%edx
  801a7d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a81:	52                   	push   %edx
  801a82:	50                   	push   %eax
  801a83:	ff 75 10             	pushl  0x10(%ebp)
  801a86:	ff 75 0c             	pushl  0xc(%ebp)
  801a89:	ff 75 08             	pushl  0x8(%ebp)
  801a8c:	6a 20                	push   $0x20
  801a8e:	e8 32 fc ff ff       	call   8016c5 <syscall>
  801a93:	83 c4 18             	add    $0x18,%esp
	return ;
  801a96:	90                   	nop
}
  801a97:	c9                   	leave  
  801a98:	c3                   	ret    

00801a99 <chktst>:
void chktst(uint32 n)
{
  801a99:	55                   	push   %ebp
  801a9a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 00                	push   $0x0
  801aa0:	6a 00                	push   $0x0
  801aa2:	6a 00                	push   $0x0
  801aa4:	ff 75 08             	pushl  0x8(%ebp)
  801aa7:	6a 22                	push   $0x22
  801aa9:	e8 17 fc ff ff       	call   8016c5 <syscall>
  801aae:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab1:	90                   	nop
}
  801ab2:	c9                   	leave  
  801ab3:	c3                   	ret    

00801ab4 <inctst>:

void inctst()
{
  801ab4:	55                   	push   %ebp
  801ab5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 00                	push   $0x0
  801abb:	6a 00                	push   $0x0
  801abd:	6a 00                	push   $0x0
  801abf:	6a 00                	push   $0x0
  801ac1:	6a 23                	push   $0x23
  801ac3:	e8 fd fb ff ff       	call   8016c5 <syscall>
  801ac8:	83 c4 18             	add    $0x18,%esp
	return ;
  801acb:	90                   	nop
}
  801acc:	c9                   	leave  
  801acd:	c3                   	ret    

00801ace <gettst>:
uint32 gettst()
{
  801ace:	55                   	push   %ebp
  801acf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	6a 00                	push   $0x0
  801ad7:	6a 00                	push   $0x0
  801ad9:	6a 00                	push   $0x0
  801adb:	6a 24                	push   $0x24
  801add:	e8 e3 fb ff ff       	call   8016c5 <syscall>
  801ae2:	83 c4 18             	add    $0x18,%esp
}
  801ae5:	c9                   	leave  
  801ae6:	c3                   	ret    

00801ae7 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801ae7:	55                   	push   %ebp
  801ae8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 00                	push   $0x0
  801af0:	6a 00                	push   $0x0
  801af2:	6a 00                	push   $0x0
  801af4:	6a 25                	push   $0x25
  801af6:	e8 ca fb ff ff       	call   8016c5 <syscall>
  801afb:	83 c4 18             	add    $0x18,%esp
  801afe:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b03:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b08:	c9                   	leave  
  801b09:	c3                   	ret    

00801b0a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b0a:	55                   	push   %ebp
  801b0b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b10:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b15:	6a 00                	push   $0x0
  801b17:	6a 00                	push   $0x0
  801b19:	6a 00                	push   $0x0
  801b1b:	6a 00                	push   $0x0
  801b1d:	ff 75 08             	pushl  0x8(%ebp)
  801b20:	6a 26                	push   $0x26
  801b22:	e8 9e fb ff ff       	call   8016c5 <syscall>
  801b27:	83 c4 18             	add    $0x18,%esp
	return ;
  801b2a:	90                   	nop
}
  801b2b:	c9                   	leave  
  801b2c:	c3                   	ret    

00801b2d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b2d:	55                   	push   %ebp
  801b2e:	89 e5                	mov    %esp,%ebp
  801b30:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b31:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b34:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b37:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3d:	6a 00                	push   $0x0
  801b3f:	53                   	push   %ebx
  801b40:	51                   	push   %ecx
  801b41:	52                   	push   %edx
  801b42:	50                   	push   %eax
  801b43:	6a 27                	push   $0x27
  801b45:	e8 7b fb ff ff       	call   8016c5 <syscall>
  801b4a:	83 c4 18             	add    $0x18,%esp
}
  801b4d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b50:	c9                   	leave  
  801b51:	c3                   	ret    

00801b52 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b52:	55                   	push   %ebp
  801b53:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b55:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b58:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5b:	6a 00                	push   $0x0
  801b5d:	6a 00                	push   $0x0
  801b5f:	6a 00                	push   $0x0
  801b61:	52                   	push   %edx
  801b62:	50                   	push   %eax
  801b63:	6a 28                	push   $0x28
  801b65:	e8 5b fb ff ff       	call   8016c5 <syscall>
  801b6a:	83 c4 18             	add    $0x18,%esp
}
  801b6d:	c9                   	leave  
  801b6e:	c3                   	ret    

00801b6f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b6f:	55                   	push   %ebp
  801b70:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b72:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b75:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b78:	8b 45 08             	mov    0x8(%ebp),%eax
  801b7b:	6a 00                	push   $0x0
  801b7d:	51                   	push   %ecx
  801b7e:	ff 75 10             	pushl  0x10(%ebp)
  801b81:	52                   	push   %edx
  801b82:	50                   	push   %eax
  801b83:	6a 29                	push   $0x29
  801b85:	e8 3b fb ff ff       	call   8016c5 <syscall>
  801b8a:	83 c4 18             	add    $0x18,%esp
}
  801b8d:	c9                   	leave  
  801b8e:	c3                   	ret    

00801b8f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b8f:	55                   	push   %ebp
  801b90:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b92:	6a 00                	push   $0x0
  801b94:	6a 00                	push   $0x0
  801b96:	ff 75 10             	pushl  0x10(%ebp)
  801b99:	ff 75 0c             	pushl  0xc(%ebp)
  801b9c:	ff 75 08             	pushl  0x8(%ebp)
  801b9f:	6a 12                	push   $0x12
  801ba1:	e8 1f fb ff ff       	call   8016c5 <syscall>
  801ba6:	83 c4 18             	add    $0x18,%esp
	return ;
  801ba9:	90                   	nop
}
  801baa:	c9                   	leave  
  801bab:	c3                   	ret    

00801bac <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bac:	55                   	push   %ebp
  801bad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801baf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb5:	6a 00                	push   $0x0
  801bb7:	6a 00                	push   $0x0
  801bb9:	6a 00                	push   $0x0
  801bbb:	52                   	push   %edx
  801bbc:	50                   	push   %eax
  801bbd:	6a 2a                	push   $0x2a
  801bbf:	e8 01 fb ff ff       	call   8016c5 <syscall>
  801bc4:	83 c4 18             	add    $0x18,%esp
	return;
  801bc7:	90                   	nop
}
  801bc8:	c9                   	leave  
  801bc9:	c3                   	ret    

00801bca <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bca:	55                   	push   %ebp
  801bcb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bcd:	6a 00                	push   $0x0
  801bcf:	6a 00                	push   $0x0
  801bd1:	6a 00                	push   $0x0
  801bd3:	6a 00                	push   $0x0
  801bd5:	6a 00                	push   $0x0
  801bd7:	6a 2b                	push   $0x2b
  801bd9:	e8 e7 fa ff ff       	call   8016c5 <syscall>
  801bde:	83 c4 18             	add    $0x18,%esp
}
  801be1:	c9                   	leave  
  801be2:	c3                   	ret    

00801be3 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801be3:	55                   	push   %ebp
  801be4:	89 e5                	mov    %esp,%ebp
  801be6:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801be9:	83 ec 04             	sub    $0x4,%esp
  801bec:	68 78 2e 80 00       	push   $0x802e78
  801bf1:	68 0a 01 00 00       	push   $0x10a
  801bf6:	68 88 2e 80 00       	push   $0x802e88
  801bfb:	e8 ea e7 ff ff       	call   8003ea <_panic>

00801c00 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c00:	55                   	push   %ebp
  801c01:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c03:	6a 00                	push   $0x0
  801c05:	6a 00                	push   $0x0
  801c07:	6a 00                	push   $0x0
  801c09:	ff 75 0c             	pushl  0xc(%ebp)
  801c0c:	ff 75 08             	pushl  0x8(%ebp)
  801c0f:	6a 33                	push   $0x33
  801c11:	e8 af fa ff ff       	call   8016c5 <syscall>
  801c16:	83 c4 18             	add    $0x18,%esp
	return;
  801c19:	90                   	nop
}
  801c1a:	c9                   	leave  
  801c1b:	c3                   	ret    

00801c1c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c1c:	55                   	push   %ebp
  801c1d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c1f:	6a 00                	push   $0x0
  801c21:	6a 00                	push   $0x0
  801c23:	6a 00                	push   $0x0
  801c25:	ff 75 0c             	pushl  0xc(%ebp)
  801c28:	ff 75 08             	pushl  0x8(%ebp)
  801c2b:	6a 34                	push   $0x34
  801c2d:	e8 93 fa ff ff       	call   8016c5 <syscall>
  801c32:	83 c4 18             	add    $0x18,%esp
	return ;
  801c35:	90                   	nop
}
  801c36:	c9                   	leave  
  801c37:	c3                   	ret    

00801c38 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801c38:	55                   	push   %ebp
  801c39:	89 e5                	mov    %esp,%ebp
  801c3b:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801c3e:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801c45:	eb 36                	jmp    801c7d <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801c47:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c4a:	c1 e0 04             	shl    $0x4,%eax
  801c4d:	05 60 30 80 00       	add    $0x803060,%eax
  801c52:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801c58:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c5b:	c1 e0 04             	shl    $0x4,%eax
  801c5e:	05 64 30 80 00       	add    $0x803064,%eax
  801c63:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801c69:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c6c:	c1 e0 04             	shl    $0x4,%eax
  801c6f:	05 6c 30 80 00       	add    $0x80306c,%eax
  801c74:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801c7a:	ff 45 fc             	incl   -0x4(%ebp)
  801c7d:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801c81:	7e c4                	jle    801c47 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801c83:	90                   	nop
  801c84:	c9                   	leave  
  801c85:	c3                   	ret    

00801c86 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801c86:	55                   	push   %ebp
  801c87:	89 e5                	mov    %esp,%ebp
  801c89:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801c8c:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801c93:	eb 24                	jmp    801cb9 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801c95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c98:	c1 e0 04             	shl    $0x4,%eax
  801c9b:	05 6c 30 80 00       	add    $0x80306c,%eax
  801ca0:	8b 00                	mov    (%eax),%eax
  801ca2:	83 ec 04             	sub    $0x4,%esp
  801ca5:	50                   	push   %eax
  801ca6:	ff 75 f4             	pushl  -0xc(%ebp)
  801ca9:	68 98 2e 80 00       	push   $0x802e98
  801cae:	e8 05 ea ff ff       	call   8006b8 <cprintf>
  801cb3:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801cb6:	ff 45 f4             	incl   -0xc(%ebp)
  801cb9:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801cbd:	7e d6                	jle    801c95 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801cbf:	90                   	nop
  801cc0:	c9                   	leave  
  801cc1:	c3                   	ret    

00801cc2 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801cc2:	55                   	push   %ebp
  801cc3:	89 e5                	mov    %esp,%ebp
  801cc5:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801cc8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ccc:	75 07                	jne    801cd5 <get_block_size+0x13>
			return 0;
  801cce:	b8 00 00 00 00       	mov    $0x0,%eax
  801cd3:	eb 1c                	jmp    801cf1 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd8:	83 e8 0a             	sub    $0xa,%eax
  801cdb:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801cde:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ce1:	8a 00                	mov    (%eax),%al
  801ce3:	0f b6 c0             	movzbl %al,%eax
  801ce6:	ba 01 00 00 00       	mov    $0x1,%edx
  801ceb:	88 c1                	mov    %al,%cl
  801ced:	d3 e2                	shl    %cl,%edx
  801cef:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801cf1:	c9                   	leave  
  801cf2:	c3                   	ret    

00801cf3 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801cf3:	55                   	push   %ebp
  801cf4:	89 e5                	mov    %esp,%ebp
  801cf6:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801cf9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cfd:	75 0a                	jne    801d09 <alloc_block+0x16>
			return NULL;
  801cff:	b8 00 00 00 00       	mov    $0x0,%eax
  801d04:	e9 b7 02 00 00       	jmp    801fc0 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801d09:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0c:	83 c0 0a             	add    $0xa,%eax
  801d0f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801d12:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801d19:	eb 03                	jmp    801d1e <alloc_block+0x2b>
		{
			target_level++;
  801d1b:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801d1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d21:	ba 01 00 00 00       	mov    $0x1,%edx
  801d26:	88 c1                	mov    %al,%cl
  801d28:	d3 e2                	shl    %cl,%edx
  801d2a:	89 d0                	mov    %edx,%eax
  801d2c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d2f:	72 ea                	jb     801d1b <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801d31:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801d35:	7e 0a                	jle    801d41 <alloc_block+0x4e>
			return NULL;
  801d37:	b8 00 00 00 00       	mov    $0x0,%eax
  801d3c:	e9 7f 02 00 00       	jmp    801fc0 <alloc_block+0x2cd>

		int current_level = target_level;
  801d41:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d44:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801d47:	eb 03                	jmp    801d4c <alloc_block+0x59>
		{
			current_level++;
  801d49:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801d4c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801d50:	7f 11                	jg     801d63 <alloc_block+0x70>
  801d52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d55:	c1 e0 04             	shl    $0x4,%eax
  801d58:	05 60 30 80 00       	add    $0x803060,%eax
  801d5d:	8b 00                	mov    (%eax),%eax
  801d5f:	85 c0                	test   %eax,%eax
  801d61:	74 e6                	je     801d49 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801d63:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801d67:	0f 8e 94 00 00 00    	jle    801e01 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801d6d:	e8 6a f8 ff ff       	call   8015dc <create_buddy_space>
  801d72:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801d75:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d79:	75 0a                	jne    801d85 <alloc_block+0x92>
				return NULL;
  801d7b:	b8 00 00 00 00       	mov    $0x0,%eax
  801d80:	e9 3b 02 00 00       	jmp    801fc0 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801d85:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d88:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801d8b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d8e:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801d91:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d94:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801d98:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d9c:	75 14                	jne    801db2 <alloc_block+0xbf>
  801d9e:	83 ec 04             	sub    $0x4,%esp
  801da1:	68 a8 2e 80 00       	push   $0x802ea8
  801da6:	6a 5b                	push   $0x5b
  801da8:	68 cb 2e 80 00       	push   $0x802ecb
  801dad:	e8 38 e6 ff ff       	call   8003ea <_panic>
  801db2:	8b 15 10 31 80 00    	mov    0x803110,%edx
  801db8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dbb:	89 50 02             	mov    %edx,0x2(%eax)
  801dbe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dc1:	8b 40 02             	mov    0x2(%eax),%eax
  801dc4:	85 c0                	test   %eax,%eax
  801dc6:	74 0d                	je     801dd5 <alloc_block+0xe2>
  801dc8:	a1 10 31 80 00       	mov    0x803110,%eax
  801dcd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801dd0:	89 50 06             	mov    %edx,0x6(%eax)
  801dd3:	eb 08                	jmp    801ddd <alloc_block+0xea>
  801dd5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dd8:	a3 14 31 80 00       	mov    %eax,0x803114
  801ddd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801de0:	a3 10 31 80 00       	mov    %eax,0x803110
  801de5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801de8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801def:	a1 1c 31 80 00       	mov    0x80311c,%eax
  801df4:	40                   	inc    %eax
  801df5:	a3 1c 31 80 00       	mov    %eax,0x80311c
			current_level = BUDDY_UPPER_LEVEL;
  801dfa:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801e01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e04:	c1 e0 04             	shl    $0x4,%eax
  801e07:	05 60 30 80 00       	add    $0x803060,%eax
  801e0c:	8b 00                	mov    (%eax),%eax
  801e0e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801e11:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801e15:	75 14                	jne    801e2b <alloc_block+0x138>
  801e17:	83 ec 04             	sub    $0x4,%esp
  801e1a:	68 e3 2e 80 00       	push   $0x802ee3
  801e1f:	6a 60                	push   $0x60
  801e21:	68 cb 2e 80 00       	push   $0x802ecb
  801e26:	e8 bf e5 ff ff       	call   8003ea <_panic>
  801e2b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e2e:	8b 40 02             	mov    0x2(%eax),%eax
  801e31:	85 c0                	test   %eax,%eax
  801e33:	74 11                	je     801e46 <alloc_block+0x153>
  801e35:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e38:	8b 40 02             	mov    0x2(%eax),%eax
  801e3b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e3e:	8b 52 06             	mov    0x6(%edx),%edx
  801e41:	89 50 06             	mov    %edx,0x6(%eax)
  801e44:	eb 14                	jmp    801e5a <alloc_block+0x167>
  801e46:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e49:	8b 40 06             	mov    0x6(%eax),%eax
  801e4c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e4f:	c1 e2 04             	shl    $0x4,%edx
  801e52:	81 c2 64 30 80 00    	add    $0x803064,%edx
  801e58:	89 02                	mov    %eax,(%edx)
  801e5a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e5d:	8b 40 06             	mov    0x6(%eax),%eax
  801e60:	85 c0                	test   %eax,%eax
  801e62:	74 11                	je     801e75 <alloc_block+0x182>
  801e64:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e67:	8b 40 06             	mov    0x6(%eax),%eax
  801e6a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e6d:	8b 52 02             	mov    0x2(%edx),%edx
  801e70:	89 50 02             	mov    %edx,0x2(%eax)
  801e73:	eb 14                	jmp    801e89 <alloc_block+0x196>
  801e75:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e78:	8b 40 02             	mov    0x2(%eax),%eax
  801e7b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e7e:	c1 e2 04             	shl    $0x4,%edx
  801e81:	81 c2 60 30 80 00    	add    $0x803060,%edx
  801e87:	89 02                	mov    %eax,(%edx)
  801e89:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e8c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801e93:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e96:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801e9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea0:	c1 e0 04             	shl    $0x4,%eax
  801ea3:	05 6c 30 80 00       	add    $0x80306c,%eax
  801ea8:	8b 00                	mov    (%eax),%eax
  801eaa:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ead:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eb0:	c1 e0 04             	shl    $0x4,%eax
  801eb3:	05 6c 30 80 00       	add    $0x80306c,%eax
  801eb8:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  801eba:	e9 de 00 00 00       	jmp    801f9d <alloc_block+0x2aa>
		{
			current_level--;
  801ebf:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  801ec2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ec5:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  801ec8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ecb:	ba 01 00 00 00       	mov    $0x1,%edx
  801ed0:	88 c1                	mov    %al,%cl
  801ed2:	d3 e2                	shl    %cl,%edx
  801ed4:	89 d0                	mov    %edx,%eax
  801ed6:	89 c2                	mov    %eax,%edx
  801ed8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801edb:	01 d0                	add    %edx,%eax
  801edd:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801ee0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ee3:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  801ee6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee9:	88 c2                	mov    %al,%dl
  801eeb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eee:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  801ef0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  801ef7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801efa:	88 c2                	mov    %al,%dl
  801efc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801eff:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  801f01:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f04:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  801f08:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801f0c:	75 14                	jne    801f22 <alloc_block+0x22f>
  801f0e:	83 ec 04             	sub    $0x4,%esp
  801f11:	68 a8 2e 80 00       	push   $0x802ea8
  801f16:	6a 70                	push   $0x70
  801f18:	68 cb 2e 80 00       	push   $0x802ecb
  801f1d:	e8 c8 e4 ff ff       	call   8003ea <_panic>
  801f22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f25:	c1 e0 04             	shl    $0x4,%eax
  801f28:	05 60 30 80 00       	add    $0x803060,%eax
  801f2d:	8b 10                	mov    (%eax),%edx
  801f2f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f32:	89 50 02             	mov    %edx,0x2(%eax)
  801f35:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f38:	8b 40 02             	mov    0x2(%eax),%eax
  801f3b:	85 c0                	test   %eax,%eax
  801f3d:	74 15                	je     801f54 <alloc_block+0x261>
  801f3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f42:	c1 e0 04             	shl    $0x4,%eax
  801f45:	05 60 30 80 00       	add    $0x803060,%eax
  801f4a:	8b 00                	mov    (%eax),%eax
  801f4c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801f4f:	89 50 06             	mov    %edx,0x6(%eax)
  801f52:	eb 11                	jmp    801f65 <alloc_block+0x272>
  801f54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f57:	c1 e0 04             	shl    $0x4,%eax
  801f5a:	8d 90 64 30 80 00    	lea    0x803064(%eax),%edx
  801f60:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f63:	89 02                	mov    %eax,(%edx)
  801f65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f68:	c1 e0 04             	shl    $0x4,%eax
  801f6b:	8d 90 60 30 80 00    	lea    0x803060(%eax),%edx
  801f71:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f74:	89 02                	mov    %eax,(%edx)
  801f76:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f79:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801f80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f83:	c1 e0 04             	shl    $0x4,%eax
  801f86:	05 6c 30 80 00       	add    $0x80306c,%eax
  801f8b:	8b 00                	mov    (%eax),%eax
  801f8d:	8d 50 01             	lea    0x1(%eax),%edx
  801f90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f93:	c1 e0 04             	shl    $0x4,%eax
  801f96:	05 6c 30 80 00       	add    $0x80306c,%eax
  801f9b:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  801f9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801fa3:	0f 8f 16 ff ff ff    	jg     801ebf <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  801fa9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fac:	88 c2                	mov    %al,%dl
  801fae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fb1:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  801fb3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fb6:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  801fba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fbd:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  801fc0:	c9                   	leave  
  801fc1:	c3                   	ret    

00801fc2 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  801fc2:	55                   	push   %ebp
  801fc3:	89 e5                	mov    %esp,%ebp
  801fc5:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801fc8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801fcc:	0f 84 6e 03 00 00    	je     802340 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd5:	83 e8 0a             	sub    $0xa,%eax
  801fd8:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  801fdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fde:	8a 40 01             	mov    0x1(%eax),%al
  801fe1:	84 c0                	test   %al,%al
  801fe3:	0f 85 5a 03 00 00    	jne    802343 <free_block+0x381>
			return;

		int current_level = block->level;
  801fe9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fec:	8a 00                	mov    (%eax),%al
  801fee:	0f b6 c0             	movzbl %al,%eax
  801ff1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  801ff4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff7:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  801ffb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ffe:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802001:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802004:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802007:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80200a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80200f:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802012:	e9 34 01 00 00       	jmp    80214b <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802017:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80201a:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80201d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802020:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802023:	ba 01 00 00 00       	mov    $0x1,%edx
  802028:	88 c1                	mov    %al,%cl
  80202a:	d3 e2                	shl    %cl,%edx
  80202c:	89 d0                	mov    %edx,%eax
  80202e:	33 45 e0             	xor    -0x20(%ebp),%eax
  802031:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802034:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802037:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80203a:	01 d0                	add    %edx,%eax
  80203c:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  80203f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802042:	05 00 10 00 00       	add    $0x1000,%eax
  802047:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80204a:	0f 86 07 01 00 00    	jbe    802157 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802050:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802053:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802056:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802059:	8a 40 01             	mov    0x1(%eax),%al
  80205c:	84 c0                	test   %al,%al
  80205e:	0f 84 f4 00 00 00    	je     802158 <free_block+0x196>
  802064:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802067:	8a 00                	mov    (%eax),%al
  802069:	0f b6 c0             	movzbl %al,%eax
  80206c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80206f:	0f 85 e3 00 00 00    	jne    802158 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802075:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802079:	75 17                	jne    802092 <free_block+0xd0>
  80207b:	83 ec 04             	sub    $0x4,%esp
  80207e:	68 e3 2e 80 00       	push   $0x802ee3
  802083:	68 9f 00 00 00       	push   $0x9f
  802088:	68 cb 2e 80 00       	push   $0x802ecb
  80208d:	e8 58 e3 ff ff       	call   8003ea <_panic>
  802092:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802095:	8b 40 02             	mov    0x2(%eax),%eax
  802098:	85 c0                	test   %eax,%eax
  80209a:	74 11                	je     8020ad <free_block+0xeb>
  80209c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80209f:	8b 40 02             	mov    0x2(%eax),%eax
  8020a2:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8020a5:	8b 52 06             	mov    0x6(%edx),%edx
  8020a8:	89 50 06             	mov    %edx,0x6(%eax)
  8020ab:	eb 14                	jmp    8020c1 <free_block+0xff>
  8020ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020b0:	8b 40 06             	mov    0x6(%eax),%eax
  8020b3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8020b6:	c1 e2 04             	shl    $0x4,%edx
  8020b9:	81 c2 64 30 80 00    	add    $0x803064,%edx
  8020bf:	89 02                	mov    %eax,(%edx)
  8020c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020c4:	8b 40 06             	mov    0x6(%eax),%eax
  8020c7:	85 c0                	test   %eax,%eax
  8020c9:	74 11                	je     8020dc <free_block+0x11a>
  8020cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020ce:	8b 40 06             	mov    0x6(%eax),%eax
  8020d1:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8020d4:	8b 52 02             	mov    0x2(%edx),%edx
  8020d7:	89 50 02             	mov    %edx,0x2(%eax)
  8020da:	eb 14                	jmp    8020f0 <free_block+0x12e>
  8020dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020df:	8b 40 02             	mov    0x2(%eax),%eax
  8020e2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8020e5:	c1 e2 04             	shl    $0x4,%edx
  8020e8:	81 c2 60 30 80 00    	add    $0x803060,%edx
  8020ee:	89 02                	mov    %eax,(%edx)
  8020f0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020f3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8020fa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020fd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802104:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802107:	c1 e0 04             	shl    $0x4,%eax
  80210a:	05 6c 30 80 00       	add    $0x80306c,%eax
  80210f:	8b 00                	mov    (%eax),%eax
  802111:	8d 50 ff             	lea    -0x1(%eax),%edx
  802114:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802117:	c1 e0 04             	shl    $0x4,%eax
  80211a:	05 6c 30 80 00       	add    $0x80306c,%eax
  80211f:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802121:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802124:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802127:	39 c2                	cmp    %eax,%edx
  802129:	73 06                	jae    802131 <free_block+0x16f>
				{
					block = buddy;
  80212b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80212e:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802131:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802134:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802137:	88 c2                	mov    %al,%dl
  802139:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80213c:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80213e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802141:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802145:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802148:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  80214b:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80214f:	0f 8e c2 fe ff ff    	jle    802017 <free_block+0x55>
  802155:	eb 01                	jmp    802158 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802157:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802158:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80215c:	0f 85 44 01 00 00    	jne    8022a6 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802162:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802165:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802168:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80216b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80216e:	80 f4 08             	xor    $0x8,%ah
  802171:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802174:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802177:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80217a:	01 d0                	add    %edx,%eax
  80217c:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80217f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802182:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802185:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802188:	8a 40 01             	mov    0x1(%eax),%al
  80218b:	84 c0                	test   %al,%al
  80218d:	0f 84 a9 00 00 00    	je     80223c <free_block+0x27a>
  802193:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802196:	8a 00                	mov    (%eax),%al
  802198:	3c 0b                	cmp    $0xb,%al
  80219a:	0f 85 9c 00 00 00    	jne    80223c <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8021a0:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8021a4:	75 17                	jne    8021bd <free_block+0x1fb>
  8021a6:	83 ec 04             	sub    $0x4,%esp
  8021a9:	68 e3 2e 80 00       	push   $0x802ee3
  8021ae:	68 bb 00 00 00       	push   $0xbb
  8021b3:	68 cb 2e 80 00       	push   $0x802ecb
  8021b8:	e8 2d e2 ff ff       	call   8003ea <_panic>
  8021bd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021c0:	8b 40 02             	mov    0x2(%eax),%eax
  8021c3:	85 c0                	test   %eax,%eax
  8021c5:	74 11                	je     8021d8 <free_block+0x216>
  8021c7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021ca:	8b 40 02             	mov    0x2(%eax),%eax
  8021cd:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8021d0:	8b 52 06             	mov    0x6(%edx),%edx
  8021d3:	89 50 06             	mov    %edx,0x6(%eax)
  8021d6:	eb 0b                	jmp    8021e3 <free_block+0x221>
  8021d8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021db:	8b 40 06             	mov    0x6(%eax),%eax
  8021de:	a3 14 31 80 00       	mov    %eax,0x803114
  8021e3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021e6:	8b 40 06             	mov    0x6(%eax),%eax
  8021e9:	85 c0                	test   %eax,%eax
  8021eb:	74 11                	je     8021fe <free_block+0x23c>
  8021ed:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021f0:	8b 40 06             	mov    0x6(%eax),%eax
  8021f3:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8021f6:	8b 52 02             	mov    0x2(%edx),%edx
  8021f9:	89 50 02             	mov    %edx,0x2(%eax)
  8021fc:	eb 0b                	jmp    802209 <free_block+0x247>
  8021fe:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802201:	8b 40 02             	mov    0x2(%eax),%eax
  802204:	a3 10 31 80 00       	mov    %eax,0x803110
  802209:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80220c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802213:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802216:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80221d:	a1 1c 31 80 00       	mov    0x80311c,%eax
  802222:	48                   	dec    %eax
  802223:	a3 1c 31 80 00       	mov    %eax,0x80311c
				delete_buddy_space((void *)page_start_va);
  802228:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80222b:	83 ec 0c             	sub    $0xc,%esp
  80222e:	50                   	push   %eax
  80222f:	e8 c2 f3 ff ff       	call   8015f6 <delete_buddy_space>
  802234:	83 c4 10             	add    $0x10,%esp
  802237:	e9 08 01 00 00       	jmp    802344 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  80223c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802240:	75 17                	jne    802259 <free_block+0x297>
  802242:	83 ec 04             	sub    $0x4,%esp
  802245:	68 04 2f 80 00       	push   $0x802f04
  80224a:	68 c0 00 00 00       	push   $0xc0
  80224f:	68 cb 2e 80 00       	push   $0x802ecb
  802254:	e8 91 e1 ff ff       	call   8003ea <_panic>
  802259:	8b 15 14 31 80 00    	mov    0x803114,%edx
  80225f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802262:	89 50 06             	mov    %edx,0x6(%eax)
  802265:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802268:	8b 40 06             	mov    0x6(%eax),%eax
  80226b:	85 c0                	test   %eax,%eax
  80226d:	74 0d                	je     80227c <free_block+0x2ba>
  80226f:	a1 14 31 80 00       	mov    0x803114,%eax
  802274:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802277:	89 50 02             	mov    %edx,0x2(%eax)
  80227a:	eb 08                	jmp    802284 <free_block+0x2c2>
  80227c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80227f:	a3 10 31 80 00       	mov    %eax,0x803110
  802284:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802287:	a3 14 31 80 00       	mov    %eax,0x803114
  80228c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80228f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802296:	a1 1c 31 80 00       	mov    0x80311c,%eax
  80229b:	40                   	inc    %eax
  80229c:	a3 1c 31 80 00       	mov    %eax,0x80311c
  8022a1:	e9 9e 00 00 00       	jmp    802344 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8022a6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022aa:	75 17                	jne    8022c3 <free_block+0x301>
  8022ac:	83 ec 04             	sub    $0x4,%esp
  8022af:	68 04 2f 80 00       	push   $0x802f04
  8022b4:	68 c5 00 00 00       	push   $0xc5
  8022b9:	68 cb 2e 80 00       	push   $0x802ecb
  8022be:	e8 27 e1 ff ff       	call   8003ea <_panic>
  8022c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022c6:	c1 e0 04             	shl    $0x4,%eax
  8022c9:	05 64 30 80 00       	add    $0x803064,%eax
  8022ce:	8b 10                	mov    (%eax),%edx
  8022d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022d3:	89 50 06             	mov    %edx,0x6(%eax)
  8022d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022d9:	8b 40 06             	mov    0x6(%eax),%eax
  8022dc:	85 c0                	test   %eax,%eax
  8022de:	74 15                	je     8022f5 <free_block+0x333>
  8022e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022e3:	c1 e0 04             	shl    $0x4,%eax
  8022e6:	05 64 30 80 00       	add    $0x803064,%eax
  8022eb:	8b 00                	mov    (%eax),%eax
  8022ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022f0:	89 50 02             	mov    %edx,0x2(%eax)
  8022f3:	eb 11                	jmp    802306 <free_block+0x344>
  8022f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f8:	c1 e0 04             	shl    $0x4,%eax
  8022fb:	8d 90 60 30 80 00    	lea    0x803060(%eax),%edx
  802301:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802304:	89 02                	mov    %eax,(%edx)
  802306:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802309:	c1 e0 04             	shl    $0x4,%eax
  80230c:	8d 90 64 30 80 00    	lea    0x803064(%eax),%edx
  802312:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802315:	89 02                	mov    %eax,(%edx)
  802317:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80231a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802321:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802324:	c1 e0 04             	shl    $0x4,%eax
  802327:	05 6c 30 80 00       	add    $0x80306c,%eax
  80232c:	8b 00                	mov    (%eax),%eax
  80232e:	8d 50 01             	lea    0x1(%eax),%edx
  802331:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802334:	c1 e0 04             	shl    $0x4,%eax
  802337:	05 6c 30 80 00       	add    $0x80306c,%eax
  80233c:	89 10                	mov    %edx,(%eax)
  80233e:	eb 04                	jmp    802344 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802340:	90                   	nop
  802341:	eb 01                	jmp    802344 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802343:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802344:	c9                   	leave  
  802345:	c3                   	ret    

00802346 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802346:	55                   	push   %ebp
  802347:	89 e5                	mov    %esp,%ebp
  802349:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80234c:	83 ec 04             	sub    $0x4,%esp
  80234f:	68 28 2f 80 00       	push   $0x802f28
  802354:	68 d6 00 00 00       	push   $0xd6
  802359:	68 cb 2e 80 00       	push   $0x802ecb
  80235e:	e8 87 e0 ff ff       	call   8003ea <_panic>
  802363:	90                   	nop

00802364 <__udivdi3>:
  802364:	55                   	push   %ebp
  802365:	57                   	push   %edi
  802366:	56                   	push   %esi
  802367:	53                   	push   %ebx
  802368:	83 ec 1c             	sub    $0x1c,%esp
  80236b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80236f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802373:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802377:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80237b:	89 ca                	mov    %ecx,%edx
  80237d:	89 f8                	mov    %edi,%eax
  80237f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802383:	85 f6                	test   %esi,%esi
  802385:	75 2d                	jne    8023b4 <__udivdi3+0x50>
  802387:	39 cf                	cmp    %ecx,%edi
  802389:	77 65                	ja     8023f0 <__udivdi3+0x8c>
  80238b:	89 fd                	mov    %edi,%ebp
  80238d:	85 ff                	test   %edi,%edi
  80238f:	75 0b                	jne    80239c <__udivdi3+0x38>
  802391:	b8 01 00 00 00       	mov    $0x1,%eax
  802396:	31 d2                	xor    %edx,%edx
  802398:	f7 f7                	div    %edi
  80239a:	89 c5                	mov    %eax,%ebp
  80239c:	31 d2                	xor    %edx,%edx
  80239e:	89 c8                	mov    %ecx,%eax
  8023a0:	f7 f5                	div    %ebp
  8023a2:	89 c1                	mov    %eax,%ecx
  8023a4:	89 d8                	mov    %ebx,%eax
  8023a6:	f7 f5                	div    %ebp
  8023a8:	89 cf                	mov    %ecx,%edi
  8023aa:	89 fa                	mov    %edi,%edx
  8023ac:	83 c4 1c             	add    $0x1c,%esp
  8023af:	5b                   	pop    %ebx
  8023b0:	5e                   	pop    %esi
  8023b1:	5f                   	pop    %edi
  8023b2:	5d                   	pop    %ebp
  8023b3:	c3                   	ret    
  8023b4:	39 ce                	cmp    %ecx,%esi
  8023b6:	77 28                	ja     8023e0 <__udivdi3+0x7c>
  8023b8:	0f bd fe             	bsr    %esi,%edi
  8023bb:	83 f7 1f             	xor    $0x1f,%edi
  8023be:	75 40                	jne    802400 <__udivdi3+0x9c>
  8023c0:	39 ce                	cmp    %ecx,%esi
  8023c2:	72 0a                	jb     8023ce <__udivdi3+0x6a>
  8023c4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8023c8:	0f 87 9e 00 00 00    	ja     80246c <__udivdi3+0x108>
  8023ce:	b8 01 00 00 00       	mov    $0x1,%eax
  8023d3:	89 fa                	mov    %edi,%edx
  8023d5:	83 c4 1c             	add    $0x1c,%esp
  8023d8:	5b                   	pop    %ebx
  8023d9:	5e                   	pop    %esi
  8023da:	5f                   	pop    %edi
  8023db:	5d                   	pop    %ebp
  8023dc:	c3                   	ret    
  8023dd:	8d 76 00             	lea    0x0(%esi),%esi
  8023e0:	31 ff                	xor    %edi,%edi
  8023e2:	31 c0                	xor    %eax,%eax
  8023e4:	89 fa                	mov    %edi,%edx
  8023e6:	83 c4 1c             	add    $0x1c,%esp
  8023e9:	5b                   	pop    %ebx
  8023ea:	5e                   	pop    %esi
  8023eb:	5f                   	pop    %edi
  8023ec:	5d                   	pop    %ebp
  8023ed:	c3                   	ret    
  8023ee:	66 90                	xchg   %ax,%ax
  8023f0:	89 d8                	mov    %ebx,%eax
  8023f2:	f7 f7                	div    %edi
  8023f4:	31 ff                	xor    %edi,%edi
  8023f6:	89 fa                	mov    %edi,%edx
  8023f8:	83 c4 1c             	add    $0x1c,%esp
  8023fb:	5b                   	pop    %ebx
  8023fc:	5e                   	pop    %esi
  8023fd:	5f                   	pop    %edi
  8023fe:	5d                   	pop    %ebp
  8023ff:	c3                   	ret    
  802400:	bd 20 00 00 00       	mov    $0x20,%ebp
  802405:	89 eb                	mov    %ebp,%ebx
  802407:	29 fb                	sub    %edi,%ebx
  802409:	89 f9                	mov    %edi,%ecx
  80240b:	d3 e6                	shl    %cl,%esi
  80240d:	89 c5                	mov    %eax,%ebp
  80240f:	88 d9                	mov    %bl,%cl
  802411:	d3 ed                	shr    %cl,%ebp
  802413:	89 e9                	mov    %ebp,%ecx
  802415:	09 f1                	or     %esi,%ecx
  802417:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80241b:	89 f9                	mov    %edi,%ecx
  80241d:	d3 e0                	shl    %cl,%eax
  80241f:	89 c5                	mov    %eax,%ebp
  802421:	89 d6                	mov    %edx,%esi
  802423:	88 d9                	mov    %bl,%cl
  802425:	d3 ee                	shr    %cl,%esi
  802427:	89 f9                	mov    %edi,%ecx
  802429:	d3 e2                	shl    %cl,%edx
  80242b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80242f:	88 d9                	mov    %bl,%cl
  802431:	d3 e8                	shr    %cl,%eax
  802433:	09 c2                	or     %eax,%edx
  802435:	89 d0                	mov    %edx,%eax
  802437:	89 f2                	mov    %esi,%edx
  802439:	f7 74 24 0c          	divl   0xc(%esp)
  80243d:	89 d6                	mov    %edx,%esi
  80243f:	89 c3                	mov    %eax,%ebx
  802441:	f7 e5                	mul    %ebp
  802443:	39 d6                	cmp    %edx,%esi
  802445:	72 19                	jb     802460 <__udivdi3+0xfc>
  802447:	74 0b                	je     802454 <__udivdi3+0xf0>
  802449:	89 d8                	mov    %ebx,%eax
  80244b:	31 ff                	xor    %edi,%edi
  80244d:	e9 58 ff ff ff       	jmp    8023aa <__udivdi3+0x46>
  802452:	66 90                	xchg   %ax,%ax
  802454:	8b 54 24 08          	mov    0x8(%esp),%edx
  802458:	89 f9                	mov    %edi,%ecx
  80245a:	d3 e2                	shl    %cl,%edx
  80245c:	39 c2                	cmp    %eax,%edx
  80245e:	73 e9                	jae    802449 <__udivdi3+0xe5>
  802460:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802463:	31 ff                	xor    %edi,%edi
  802465:	e9 40 ff ff ff       	jmp    8023aa <__udivdi3+0x46>
  80246a:	66 90                	xchg   %ax,%ax
  80246c:	31 c0                	xor    %eax,%eax
  80246e:	e9 37 ff ff ff       	jmp    8023aa <__udivdi3+0x46>
  802473:	90                   	nop

00802474 <__umoddi3>:
  802474:	55                   	push   %ebp
  802475:	57                   	push   %edi
  802476:	56                   	push   %esi
  802477:	53                   	push   %ebx
  802478:	83 ec 1c             	sub    $0x1c,%esp
  80247b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80247f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802483:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802487:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80248b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80248f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802493:	89 f3                	mov    %esi,%ebx
  802495:	89 fa                	mov    %edi,%edx
  802497:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80249b:	89 34 24             	mov    %esi,(%esp)
  80249e:	85 c0                	test   %eax,%eax
  8024a0:	75 1a                	jne    8024bc <__umoddi3+0x48>
  8024a2:	39 f7                	cmp    %esi,%edi
  8024a4:	0f 86 a2 00 00 00    	jbe    80254c <__umoddi3+0xd8>
  8024aa:	89 c8                	mov    %ecx,%eax
  8024ac:	89 f2                	mov    %esi,%edx
  8024ae:	f7 f7                	div    %edi
  8024b0:	89 d0                	mov    %edx,%eax
  8024b2:	31 d2                	xor    %edx,%edx
  8024b4:	83 c4 1c             	add    $0x1c,%esp
  8024b7:	5b                   	pop    %ebx
  8024b8:	5e                   	pop    %esi
  8024b9:	5f                   	pop    %edi
  8024ba:	5d                   	pop    %ebp
  8024bb:	c3                   	ret    
  8024bc:	39 f0                	cmp    %esi,%eax
  8024be:	0f 87 ac 00 00 00    	ja     802570 <__umoddi3+0xfc>
  8024c4:	0f bd e8             	bsr    %eax,%ebp
  8024c7:	83 f5 1f             	xor    $0x1f,%ebp
  8024ca:	0f 84 ac 00 00 00    	je     80257c <__umoddi3+0x108>
  8024d0:	bf 20 00 00 00       	mov    $0x20,%edi
  8024d5:	29 ef                	sub    %ebp,%edi
  8024d7:	89 fe                	mov    %edi,%esi
  8024d9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8024dd:	89 e9                	mov    %ebp,%ecx
  8024df:	d3 e0                	shl    %cl,%eax
  8024e1:	89 d7                	mov    %edx,%edi
  8024e3:	89 f1                	mov    %esi,%ecx
  8024e5:	d3 ef                	shr    %cl,%edi
  8024e7:	09 c7                	or     %eax,%edi
  8024e9:	89 e9                	mov    %ebp,%ecx
  8024eb:	d3 e2                	shl    %cl,%edx
  8024ed:	89 14 24             	mov    %edx,(%esp)
  8024f0:	89 d8                	mov    %ebx,%eax
  8024f2:	d3 e0                	shl    %cl,%eax
  8024f4:	89 c2                	mov    %eax,%edx
  8024f6:	8b 44 24 08          	mov    0x8(%esp),%eax
  8024fa:	d3 e0                	shl    %cl,%eax
  8024fc:	89 44 24 04          	mov    %eax,0x4(%esp)
  802500:	8b 44 24 08          	mov    0x8(%esp),%eax
  802504:	89 f1                	mov    %esi,%ecx
  802506:	d3 e8                	shr    %cl,%eax
  802508:	09 d0                	or     %edx,%eax
  80250a:	d3 eb                	shr    %cl,%ebx
  80250c:	89 da                	mov    %ebx,%edx
  80250e:	f7 f7                	div    %edi
  802510:	89 d3                	mov    %edx,%ebx
  802512:	f7 24 24             	mull   (%esp)
  802515:	89 c6                	mov    %eax,%esi
  802517:	89 d1                	mov    %edx,%ecx
  802519:	39 d3                	cmp    %edx,%ebx
  80251b:	0f 82 87 00 00 00    	jb     8025a8 <__umoddi3+0x134>
  802521:	0f 84 91 00 00 00    	je     8025b8 <__umoddi3+0x144>
  802527:	8b 54 24 04          	mov    0x4(%esp),%edx
  80252b:	29 f2                	sub    %esi,%edx
  80252d:	19 cb                	sbb    %ecx,%ebx
  80252f:	89 d8                	mov    %ebx,%eax
  802531:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802535:	d3 e0                	shl    %cl,%eax
  802537:	89 e9                	mov    %ebp,%ecx
  802539:	d3 ea                	shr    %cl,%edx
  80253b:	09 d0                	or     %edx,%eax
  80253d:	89 e9                	mov    %ebp,%ecx
  80253f:	d3 eb                	shr    %cl,%ebx
  802541:	89 da                	mov    %ebx,%edx
  802543:	83 c4 1c             	add    $0x1c,%esp
  802546:	5b                   	pop    %ebx
  802547:	5e                   	pop    %esi
  802548:	5f                   	pop    %edi
  802549:	5d                   	pop    %ebp
  80254a:	c3                   	ret    
  80254b:	90                   	nop
  80254c:	89 fd                	mov    %edi,%ebp
  80254e:	85 ff                	test   %edi,%edi
  802550:	75 0b                	jne    80255d <__umoddi3+0xe9>
  802552:	b8 01 00 00 00       	mov    $0x1,%eax
  802557:	31 d2                	xor    %edx,%edx
  802559:	f7 f7                	div    %edi
  80255b:	89 c5                	mov    %eax,%ebp
  80255d:	89 f0                	mov    %esi,%eax
  80255f:	31 d2                	xor    %edx,%edx
  802561:	f7 f5                	div    %ebp
  802563:	89 c8                	mov    %ecx,%eax
  802565:	f7 f5                	div    %ebp
  802567:	89 d0                	mov    %edx,%eax
  802569:	e9 44 ff ff ff       	jmp    8024b2 <__umoddi3+0x3e>
  80256e:	66 90                	xchg   %ax,%ax
  802570:	89 c8                	mov    %ecx,%eax
  802572:	89 f2                	mov    %esi,%edx
  802574:	83 c4 1c             	add    $0x1c,%esp
  802577:	5b                   	pop    %ebx
  802578:	5e                   	pop    %esi
  802579:	5f                   	pop    %edi
  80257a:	5d                   	pop    %ebp
  80257b:	c3                   	ret    
  80257c:	3b 04 24             	cmp    (%esp),%eax
  80257f:	72 06                	jb     802587 <__umoddi3+0x113>
  802581:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802585:	77 0f                	ja     802596 <__umoddi3+0x122>
  802587:	89 f2                	mov    %esi,%edx
  802589:	29 f9                	sub    %edi,%ecx
  80258b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80258f:	89 14 24             	mov    %edx,(%esp)
  802592:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802596:	8b 44 24 04          	mov    0x4(%esp),%eax
  80259a:	8b 14 24             	mov    (%esp),%edx
  80259d:	83 c4 1c             	add    $0x1c,%esp
  8025a0:	5b                   	pop    %ebx
  8025a1:	5e                   	pop    %esi
  8025a2:	5f                   	pop    %edi
  8025a3:	5d                   	pop    %ebp
  8025a4:	c3                   	ret    
  8025a5:	8d 76 00             	lea    0x0(%esi),%esi
  8025a8:	2b 04 24             	sub    (%esp),%eax
  8025ab:	19 fa                	sbb    %edi,%edx
  8025ad:	89 d1                	mov    %edx,%ecx
  8025af:	89 c6                	mov    %eax,%esi
  8025b1:	e9 71 ff ff ff       	jmp    802527 <__umoddi3+0xb3>
  8025b6:	66 90                	xchg   %ax,%ax
  8025b8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8025bc:	72 ea                	jb     8025a8 <__umoddi3+0x134>
  8025be:	89 d9                	mov    %ebx,%ecx
  8025c0:	e9 62 ff ff ff       	jmp    802527 <__umoddi3+0xb3>
