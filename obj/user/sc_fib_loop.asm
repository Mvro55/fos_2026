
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
  80005a:	e8 e2 16 00 00       	call   801741 <malloc>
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
  80007c:	a1 4c 40 80 00       	mov    0x80404c,%eax
  800081:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  800086:	76 14                	jbe    80009c <_main+0x64>
		panic("page alloc is invoked!!");
  800088:	83 ec 04             	sub    $0x4,%esp
  80008b:	68 40 2c 80 00       	push   $0x802c40
  800090:	6a 16                	push   $0x16
  800092:	68 58 2c 80 00       	push   $0x802c58
  800097:	e8 4e 03 00 00       	call   8003ea <_panic>

	free(memo);
  80009c:	83 ec 0c             	sub    $0xc,%esp
  80009f:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a2:	e8 22 19 00 00       	call   8019c9 <free>
  8000a7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000b3:	68 6b 2c 80 00       	push   $0x802c6b
  8000b8:	e8 6d 06 00 00       	call   80072a <atomic_cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000c0:	e8 50 20 00 00       	call   802115 <inctst>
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
  80017a:	e8 8e 1e 00 00       	call   80200d <sys_getenvindex>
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
  800199:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80019e:	a1 20 40 80 00       	mov    0x804020,%eax
  8001a3:	8a 40 10             	mov    0x10(%eax),%al
  8001a6:	84 c0                	test   %al,%al
  8001a8:	74 0d                	je     8001b7 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8001af:	83 c0 10             	add    $0x10,%eax
  8001b2:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001b7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001bb:	7e 0a                	jle    8001c7 <libmain+0x59>
		binaryname = argv[0];
  8001bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001c0:	8b 00                	mov    (%eax),%eax
  8001c2:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 0c             	pushl  0xc(%ebp)
  8001cd:	ff 75 08             	pushl  0x8(%ebp)
  8001d0:	e8 63 fe ff ff       	call   800038 <_main>
  8001d5:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001d8:	a1 00 40 80 00       	mov    0x804000,%eax
  8001dd:	85 c0                	test   %eax,%eax
  8001df:	0f 84 d3 01 00 00    	je     8003b8 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e5:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001eb:	bb ff 2d 80 00       	mov    $0x802dff,%ebx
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
  800223:	e8 e5 1f 00 00       	call   80220d <sys_utilities>
  800228:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80022b:	e8 65 1b 00 00       	call   801d95 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800230:	83 ec 0c             	sub    $0xc,%esp
  800233:	68 9c 2c 80 00       	push   $0x802c9c
  800238:	e8 7b 04 00 00       	call   8006b8 <cprintf>
  80023d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800240:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800243:	85 c0                	test   %eax,%eax
  800245:	74 58                	je     80029f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800247:	e8 df 1f 00 00       	call   80222b <sys_get_optimal_num_faults>
  80024c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800255:	bb 63 2e 80 00       	mov    $0x802e63,%ebx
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
  800282:	e8 86 1f 00 00       	call   80220d <sys_utilities>
  800287:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80028a:	83 ec 08             	sub    $0x8,%esp
  80028d:	ff 75 dc             	pushl  -0x24(%ebp)
  800290:	68 c4 2c 80 00       	push   $0x802cc4
  800295:	e8 1e 04 00 00       	call   8006b8 <cprintf>
  80029a:	83 c4 10             	add    $0x10,%esp
  80029d:	eb 59                	jmp    8002f8 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029f:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a4:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8002af:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002b5:	83 ec 04             	sub    $0x4,%esp
  8002b8:	52                   	push   %edx
  8002b9:	50                   	push   %eax
  8002ba:	68 e8 2c 80 00       	push   $0x802ce8
  8002bf:	e8 f4 03 00 00       	call   8006b8 <cprintf>
  8002c4:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002cc:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d7:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002dd:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e2:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002e8:	51                   	push   %ecx
  8002e9:	52                   	push   %edx
  8002ea:	50                   	push   %eax
  8002eb:	68 14 2d 80 00       	push   $0x802d14
  8002f0:	e8 c3 03 00 00       	call   8006b8 <cprintf>
  8002f5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fd:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800303:	83 ec 08             	sub    $0x8,%esp
  800306:	50                   	push   %eax
  800307:	68 71 2d 80 00       	push   $0x802d71
  80030c:	e8 a7 03 00 00       	call   8006b8 <cprintf>
  800311:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800314:	83 ec 0c             	sub    $0xc,%esp
  800317:	68 8a 2d 80 00       	push   $0x802d8a
  80031c:	e8 97 03 00 00       	call   8006b8 <cprintf>
  800321:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800324:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80032b:	eb 28                	jmp    800355 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80032d:	a1 20 40 80 00       	mov    0x804020,%eax
  800332:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800335:	81 c2 74 04 00 00    	add    $0x474,%edx
  80033b:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80033e:	83 ec 04             	sub    $0x4,%esp
  800341:	50                   	push   %eax
  800342:	ff 75 e4             	pushl  -0x1c(%ebp)
  800345:	68 a6 2d 80 00       	push   $0x802da6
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
  80035e:	68 b5 2d 80 00       	push   $0x802db5
  800363:	e8 50 03 00 00       	call   8006b8 <cprintf>
  800368:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80036b:	a1 20 40 80 00       	mov    0x804020,%eax
  800370:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800376:	83 ec 08             	sub    $0x8,%esp
  800379:	50                   	push   %eax
  80037a:	68 bc 2d 80 00       	push   $0x802dbc
  80037f:	e8 34 03 00 00       	call   8006b8 <cprintf>
  800384:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800387:	a1 20 40 80 00       	mov    0x804020,%eax
  80038c:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800392:	83 ec 08             	sub    $0x8,%esp
  800395:	50                   	push   %eax
  800396:	68 dc 2d 80 00       	push   $0x802ddc
  80039b:	e8 18 03 00 00       	call   8006b8 <cprintf>
  8003a0:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003a3:	83 ec 0c             	sub    $0xc,%esp
  8003a6:	68 9c 2c 80 00       	push   $0x802c9c
  8003ab:	e8 08 03 00 00       	call   8006b8 <cprintf>
  8003b0:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003b3:	e8 f7 19 00 00       	call   801daf <sys_unlock_cons>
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
  8003d1:	e8 03 1c 00 00       	call   801fd9 <sys_destroy_env>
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
  8003e2:	e8 58 1c 00 00       	call   80203f <sys_exit_env>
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
  8003f9:	a1 28 41 80 00       	mov    0x804128,%eax
  8003fe:	85 c0                	test   %eax,%eax
  800400:	74 16                	je     800418 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800402:	a1 28 41 80 00       	mov    0x804128,%eax
  800407:	83 ec 08             	sub    $0x8,%esp
  80040a:	50                   	push   %eax
  80040b:	68 c8 2e 80 00       	push   $0x802ec8
  800410:	e8 a3 02 00 00       	call   8006b8 <cprintf>
  800415:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800418:	a1 04 40 80 00       	mov    0x804004,%eax
  80041d:	83 ec 0c             	sub    $0xc,%esp
  800420:	ff 75 0c             	pushl  0xc(%ebp)
  800423:	ff 75 08             	pushl  0x8(%ebp)
  800426:	50                   	push   %eax
  800427:	68 d0 2e 80 00       	push   $0x802ed0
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
  80044d:	68 f8 2e 80 00       	push   $0x802ef8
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
  800467:	a1 20 40 80 00       	mov    0x804020,%eax
  80046c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800472:	8b 45 0c             	mov    0xc(%ebp),%eax
  800475:	39 c2                	cmp    %eax,%edx
  800477:	74 14                	je     80048d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800479:	83 ec 04             	sub    $0x4,%esp
  80047c:	68 fc 2e 80 00       	push   $0x802efc
  800481:	6a 26                	push   $0x26
  800483:	68 48 2f 80 00       	push   $0x802f48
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
  8004cd:	a1 20 40 80 00       	mov    0x804020,%eax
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
  8004ed:	a1 20 40 80 00       	mov    0x804020,%eax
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
  800536:	a1 20 40 80 00       	mov    0x804020,%eax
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
  800551:	68 54 2f 80 00       	push   $0x802f54
  800556:	6a 3a                	push   $0x3a
  800558:	68 48 2f 80 00       	push   $0x802f48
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
  800581:	a1 20 40 80 00       	mov    0x804020,%eax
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
  8005a7:	a1 20 40 80 00       	mov    0x804020,%eax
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
  8005c4:	68 a8 2f 80 00       	push   $0x802fa8
  8005c9:	6a 44                	push   $0x44
  8005cb:	68 48 2f 80 00       	push   $0x802f48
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
  800604:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  80060a:	a0 40 40 80 00       	mov    0x804040,%al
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
  800623:	e8 29 17 00 00       	call   801d51 <sys_cputs>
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
  800680:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800686:	a0 40 40 80 00       	mov    0x804040,%al
  80068b:	0f b6 c0             	movzbl %al,%eax
  80068e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800694:	52                   	push   %edx
  800695:	50                   	push   %eax
  800696:	51                   	push   %ecx
  800697:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80069d:	83 c0 08             	add    $0x8,%eax
  8006a0:	50                   	push   %eax
  8006a1:	e8 ab 16 00 00       	call   801d51 <sys_cputs>
  8006a6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006a9:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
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
  8006be:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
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
  8006eb:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f5:	c1 e0 08             	shl    $0x8,%eax
  8006f8:	a3 2c 41 80 00       	mov    %eax,0x80412c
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
  80071b:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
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
  800730:	e8 60 16 00 00       	call   801d95 <sys_lock_cons>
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
  800750:	e8 5a 16 00 00       	call   801daf <sys_unlock_cons>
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
  80079a:	e8 25 22 00 00       	call   8029c4 <__udivdi3>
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
  8007ea:	e8 e5 22 00 00       	call   802ad4 <__umoddi3>
  8007ef:	83 c4 10             	add    $0x10,%esp
  8007f2:	05 14 32 80 00       	add    $0x803214,%eax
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
  800945:	8b 04 85 38 32 80 00 	mov    0x803238(,%eax,4),%eax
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
  800a26:	8b 34 9d 80 30 80 00 	mov    0x803080(,%ebx,4),%esi
  800a2d:	85 f6                	test   %esi,%esi
  800a2f:	75 19                	jne    800a4a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a31:	53                   	push   %ebx
  800a32:	68 25 32 80 00       	push   $0x803225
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
  800a4b:	68 2e 32 80 00       	push   $0x80322e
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
  800a78:	be 31 32 80 00       	mov    $0x803231,%esi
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
  800c70:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c77:	eb 2c                	jmp    800ca5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c79:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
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
  8015a3:	a1 08 40 80 00       	mov    0x804008,%eax
  8015a8:	85 c0                	test   %eax,%eax
  8015aa:	74 2d                	je     8015d9 <uheap_init+0x3c>
	{
		buddy_init();
  8015ac:	e8 e8 0c 00 00       	call   802299 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015b1:	e8 92 0b 00 00       	call   802148 <sys_get_uheap_strategy>
  8015b6:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8015bb:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  8015c2:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015c5:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8015cc:	00 00 80 
		__firstTimeFlag = 0;
  8015cf:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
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
  8015df:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  8015e2:	83 ec 0c             	sub    $0xc,%esp
  8015e5:	68 00 10 00 00       	push   $0x1000
  8015ea:	e8 52 01 00 00       	call   801741 <malloc>
  8015ef:	83 c4 10             	add    $0x10,%esp
  8015f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  8015f5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015f9:	75 0a                	jne    801605 <create_buddy_space+0x29>
			return NULL;
  8015fb:	b8 00 00 00 00       	mov    $0x0,%eax
  801600:	e9 9f 00 00 00       	jmp    8016a4 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801605:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801608:	a1 20 41 80 00       	mov    0x804120,%eax
  80160d:	29 c2                	sub    %eax,%edx
  80160f:	89 d0                	mov    %edx,%eax
  801611:	c1 e8 0c             	shr    $0xc,%eax
  801614:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801617:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80161a:	01 c0                	add    %eax,%eax
  80161c:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801623:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801627:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80162a:	05 00 08 00 00       	add    $0x800,%eax
  80162f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801632:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801635:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801638:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80163b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  80163f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801643:	75 14                	jne    801659 <create_buddy_space+0x7d>
  801645:	83 ec 04             	sub    $0x4,%esp
  801648:	68 a8 33 80 00       	push   $0x8033a8
  80164d:	6a 2f                	push   $0x2f
  80164f:	68 cb 33 80 00       	push   $0x8033cb
  801654:	e8 91 ed ff ff       	call   8003ea <_panic>
  801659:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80165f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801662:	89 50 02             	mov    %edx,0x2(%eax)
  801665:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801668:	8b 40 02             	mov    0x2(%eax),%eax
  80166b:	85 c0                	test   %eax,%eax
  80166d:	74 0d                	je     80167c <create_buddy_space+0xa0>
  80166f:	a1 10 41 80 00       	mov    0x804110,%eax
  801674:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801677:	89 50 06             	mov    %edx,0x6(%eax)
  80167a:	eb 08                	jmp    801684 <create_buddy_space+0xa8>
  80167c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80167f:	a3 14 41 80 00       	mov    %eax,0x804114
  801684:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801687:	a3 10 41 80 00       	mov    %eax,0x804110
  80168c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80168f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801696:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80169b:	40                   	inc    %eax
  80169c:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  8016a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016a4:	c9                   	leave  
  8016a5:	c3                   	ret    

008016a6 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8016a6:	55                   	push   %ebp
  8016a7:	89 e5                	mov    %esp,%ebp
  8016a9:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  8016ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8016af:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  8016b2:	a1 20 41 80 00       	mov    0x804120,%eax
  8016b7:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8016ba:	72 16                	jb     8016d2 <delete_buddy_space+0x2c>
  8016bc:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8016c1:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8016c4:	73 0c                	jae    8016d2 <delete_buddy_space+0x2c>
  8016c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016c9:	25 ff 0f 00 00       	and    $0xfff,%eax
  8016ce:	85 c0                	test   %eax,%eax
  8016d0:	74 14                	je     8016e6 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  8016d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8016d5:	68 d8 33 80 00       	push   $0x8033d8
  8016da:	6a 3e                	push   $0x3e
  8016dc:	68 cb 33 80 00       	push   $0x8033cb
  8016e1:	e8 04 ed ff ff       	call   8003ea <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  8016e6:	a1 20 41 80 00       	mov    0x804120,%eax
  8016eb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016ee:	29 c2                	sub    %eax,%edx
  8016f0:	89 d0                	mov    %edx,%eax
  8016f2:	c1 e8 0c             	shr    $0xc,%eax
  8016f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  8016f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016fb:	01 c0                	add    %eax,%eax
  8016fd:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801704:	c1 e8 1c             	shr    $0x1c,%eax
  801707:	83 f8 02             	cmp    $0x2,%eax
  80170a:	74 14                	je     801720 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  80170c:	ff 75 f4             	pushl  -0xc(%ebp)
  80170f:	68 04 34 80 00       	push   $0x803404
  801714:	6a 41                	push   $0x41
  801716:	68 cb 33 80 00       	push   $0x8033cb
  80171b:	e8 ca ec ff ff       	call   8003ea <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801720:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801723:	01 c0                	add    %eax,%eax
  801725:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  80172c:	01 00 00 10 
		free(va);
  801730:	83 ec 0c             	sub    $0xc,%esp
  801733:	ff 75 08             	pushl  0x8(%ebp)
  801736:	e8 8e 02 00 00       	call   8019c9 <free>
  80173b:	83 c4 10             	add    $0x10,%esp
}
  80173e:	90                   	nop
  80173f:	c9                   	leave  
  801740:	c3                   	ret    

00801741 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801741:	55                   	push   %ebp
  801742:	89 e5                	mov    %esp,%ebp
  801744:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801747:	e8 51 fe ff ff       	call   80159d <uheap_init>
	if (size == 0) return NULL ;
  80174c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801750:	75 0a                	jne    80175c <malloc+0x1b>
  801752:	b8 00 00 00 00       	mov    $0x0,%eax
  801757:	e9 6b 02 00 00       	jmp    8019c7 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  80175c:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801763:	77 13                	ja     801778 <malloc+0x37>
			return alloc_block(size);
  801765:	83 ec 0c             	sub    $0xc,%esp
  801768:	ff 75 08             	pushl  0x8(%ebp)
  80176b:	e8 e4 0b 00 00       	call   802354 <alloc_block>
  801770:	83 c4 10             	add    $0x10,%esp
  801773:	e9 4f 02 00 00       	jmp    8019c7 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801778:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80177f:	76 0a                	jbe    80178b <malloc+0x4a>
			return NULL;
  801781:	b8 00 00 00 00       	mov    $0x0,%eax
  801786:	e9 3c 02 00 00       	jmp    8019c7 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  80178b:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801792:	8b 55 08             	mov    0x8(%ebp),%edx
  801795:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801798:	01 d0                	add    %edx,%eax
  80179a:	48                   	dec    %eax
  80179b:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80179e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8017a1:	ba 00 00 00 00       	mov    $0x0,%edx
  8017a6:	f7 75 d4             	divl   -0x2c(%ebp)
  8017a9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8017ac:	29 d0                	sub    %edx,%eax
  8017ae:	c1 e8 0c             	shr    $0xc,%eax
  8017b1:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8017b4:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  8017bb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8017be:	01 c0                	add    %eax,%eax
  8017c0:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  8017c3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8017c6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017d0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  8017d7:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8017de:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017e5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8017ec:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8017f3:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  8017fa:	eb 64                	jmp    801860 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8017fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017ff:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801804:	01 c0                	add    %eax,%eax
  801806:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80180d:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801812:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801815:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801818:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80181b:	75 0e                	jne    80182b <malloc+0xea>
			{
				exLink = cur;
  80181d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801820:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801823:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801826:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801829:	eb 3b                	jmp    801866 <malloc+0x125>
			}
			if (len > wLen)
  80182b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80182e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801831:	76 12                	jbe    801845 <malloc+0x104>
			{
				wLen = len;
  801833:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801836:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801839:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80183c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  80183f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801842:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801845:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801848:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  80184b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801853:	01 c0                	add    %eax,%eax
  801855:	40                   	inc    %eax
  801856:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80185d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  801860:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801864:	75 96                	jne    8017fc <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801866:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80186a:	74 4f                	je     8018bb <malloc+0x17a>
		{
			idx = exLink - 1;
  80186c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80186f:	48                   	dec    %eax
  801870:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  801873:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801877:	75 1c                	jne    801895 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801879:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80187c:	01 c0                	add    %eax,%eax
  80187e:	40                   	inc    %eax
  80187f:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801886:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801889:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801890:	e9 e2 00 00 00       	jmp    801977 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  801895:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801898:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80189d:	01 c0                	add    %eax,%eax
  80189f:	8d 50 01             	lea    0x1(%eax),%edx
  8018a2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018a5:	01 c0                	add    %eax,%eax
  8018a7:	40                   	inc    %eax
  8018a8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018af:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  8018b6:	e9 bc 00 00 00       	jmp    801977 <malloc+0x236>
		}
		else if (wLen > need)
  8018bb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018be:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8018c1:	76 77                	jbe    80193a <malloc+0x1f9>
		{
			idx = wLink - 1;
  8018c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018c6:	48                   	dec    %eax
  8018c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  8018ca:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8018cd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018d0:	01 d0                	add    %edx,%eax
  8018d2:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  8018d5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8018d8:	01 c0                	add    %eax,%eax
  8018da:	89 c2                	mov    %eax,%edx
  8018dc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018df:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8018e2:	0d 00 00 00 30       	or     $0x30000000,%eax
  8018e7:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8018ee:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8018f1:	01 c0                	add    %eax,%eax
  8018f3:	8d 50 01             	lea    0x1(%eax),%edx
  8018f6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018f9:	01 c0                	add    %eax,%eax
  8018fb:	40                   	inc    %eax
  8018fc:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801903:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  80190a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80190e:	75 12                	jne    801922 <malloc+0x1e1>
				__uhm[head] = r + 1;
  801910:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801913:	8d 50 01             	lea    0x1(%eax),%edx
  801916:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801919:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801920:	eb 55                	jmp    801977 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801922:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801925:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80192a:	01 c0                	add    %eax,%eax
  80192c:	40                   	inc    %eax
  80192d:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801930:	42                   	inc    %edx
  801931:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801938:	eb 3d                	jmp    801977 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  80193a:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801940:	a1 20 41 80 00       	mov    0x804120,%eax
  801945:	29 c2                	sub    %eax,%edx
  801947:	89 d0                	mov    %edx,%eax
  801949:	c1 e8 0c             	shr    $0xc,%eax
  80194c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  80194f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801952:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801955:	01 d0                	add    %edx,%eax
  801957:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80195a:	76 07                	jbe    801963 <malloc+0x222>
				return NULL;
  80195c:	b8 00 00 00 00       	mov    $0x0,%eax
  801961:	eb 64                	jmp    8019c7 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  801963:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801966:	c1 e0 0c             	shl    $0xc,%eax
  801969:	89 c2                	mov    %eax,%edx
  80196b:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801970:	01 d0                	add    %edx,%eax
  801972:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801977:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80197a:	01 c0                	add    %eax,%eax
  80197c:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80197f:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801985:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  80198c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80198f:	01 c0                	add    %eax,%eax
  801991:	40                   	inc    %eax
  801992:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801999:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  80199d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019a0:	c1 e0 0c             	shl    $0xc,%eax
  8019a3:	89 c2                	mov    %eax,%edx
  8019a5:	a1 20 41 80 00       	mov    0x804120,%eax
  8019aa:	01 d0                	add    %edx,%eax
  8019ac:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  8019af:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019b2:	c1 e0 0c             	shl    $0xc,%eax
  8019b5:	83 ec 08             	sub    $0x8,%esp
  8019b8:	50                   	push   %eax
  8019b9:	ff 75 b8             	pushl  -0x48(%ebp)
  8019bc:	e8 bc 08 00 00       	call   80227d <sys_allocate_user_mem>
  8019c1:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  8019c4:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8019c7:	c9                   	leave  
  8019c8:	c3                   	ret    

008019c9 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019c9:	55                   	push   %ebp
  8019ca:	89 e5                	mov    %esp,%ebp
  8019cc:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  8019cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  8019d5:	a1 20 41 80 00       	mov    0x804120,%eax
  8019da:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8019dd:	72 0a                	jb     8019e9 <free+0x20>
  8019df:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019e4:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8019e7:	72 17                	jb     801a00 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8019e9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019ec:	68 38 34 80 00       	push   $0x803438
  8019f1:	68 a8 00 00 00       	push   $0xa8
  8019f6:	68 cb 33 80 00       	push   $0x8033cb
  8019fb:	e8 ea e9 ff ff       	call   8003ea <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801a00:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a03:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801a06:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a09:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801a0e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801a11:	a1 20 41 80 00       	mov    0x804120,%eax
  801a16:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801a19:	29 c2                	sub    %eax,%edx
  801a1b:	89 d0                	mov    %edx,%eax
  801a1d:	c1 e8 0c             	shr    $0xc,%eax
  801a20:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801a23:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a26:	01 c0                	add    %eax,%eax
  801a28:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a2f:	c1 e8 1c             	shr    $0x1c,%eax
  801a32:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  801a35:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801a39:	75 1b                	jne    801a56 <free+0x8d>
  801a3b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a3e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a41:	74 13                	je     801a56 <free+0x8d>
		{
			free_block(virtual_address);
  801a43:	83 ec 0c             	sub    $0xc,%esp
  801a46:	ff 75 08             	pushl  0x8(%ebp)
  801a49:	e8 d5 0b 00 00       	call   802623 <free_block>
  801a4e:	83 c4 10             	add    $0x10,%esp
			return;
  801a51:	e9 58 02 00 00       	jmp    801cae <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801a56:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801a5a:	75 08                	jne    801a64 <free+0x9b>
  801a5c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a5f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a62:	74 17                	je     801a7b <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801a64:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a67:	68 38 34 80 00       	push   $0x803438
  801a6c:	68 b4 00 00 00       	push   $0xb4
  801a71:	68 cb 33 80 00       	push   $0x8033cb
  801a76:	e8 6f e9 ff ff       	call   8003ea <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801a7b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a7e:	01 c0                	add    %eax,%eax
  801a80:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a87:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801a8c:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  801a8f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801a92:	c1 e0 0c             	shl    $0xc,%eax
  801a95:	83 ec 08             	sub    $0x8,%esp
  801a98:	50                   	push   %eax
  801a99:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a9c:	e8 c0 07 00 00       	call   802261 <sys_free_user_mem>
  801aa1:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801aa4:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801aab:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801aae:	01 c0                	add    %eax,%eax
  801ab0:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801ab3:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801ab9:	a1 20 41 80 00       	mov    0x804120,%eax
  801abe:	29 c2                	sub    %eax,%edx
  801ac0:	89 d0                	mov    %edx,%eax
  801ac2:	c1 e8 0c             	shr    $0xc,%eax
  801ac5:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801ac8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801acf:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ad6:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801ad9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ae0:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801ae3:	eb 21                	jmp    801b06 <free+0x13d>
		{
			pp = prv;
  801ae5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ae8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801aeb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801aee:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801af1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801af4:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801af9:	01 c0                	add    %eax,%eax
  801afb:	40                   	inc    %eax
  801afc:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b03:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801b06:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b0a:	74 09                	je     801b15 <free+0x14c>
  801b0c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b0f:	48                   	dec    %eax
  801b10:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b13:	72 d0                	jb     801ae5 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801b15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b18:	01 c0                	add    %eax,%eax
  801b1a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b21:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801b25:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b28:	01 c0                	add    %eax,%eax
  801b2a:	40                   	inc    %eax
  801b2b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b32:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801b36:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b39:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801b3c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b3f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801b42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b45:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801b48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b4b:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801b4e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b52:	74 6b                	je     801bbf <free+0x1f6>
  801b54:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b57:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801b5a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801b5d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b60:	01 d0                	add    %edx,%eax
  801b62:	39 c1                	cmp    %eax,%ecx
  801b64:	75 59                	jne    801bbf <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801b66:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b69:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b6e:	01 c0                	add    %eax,%eax
  801b70:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b77:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b7c:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801b7f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b82:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b87:	01 c0                	add    %eax,%eax
  801b89:	40                   	inc    %eax
  801b8a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b91:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801b94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b97:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b9c:	01 c0                	add    %eax,%eax
  801b9e:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801ba5:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801ba9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bac:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bb1:	01 c0                	add    %eax,%eax
  801bb3:	40                   	inc    %eax
  801bb4:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bbb:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801bbf:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bc3:	74 44                	je     801c09 <free+0x240>
  801bc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bc8:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bcd:	01 c0                	add    %eax,%eax
  801bcf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bd6:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801bdb:	89 c2                	mov    %eax,%edx
  801bdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801be0:	01 d0                	add    %edx,%eax
  801be2:	48                   	dec    %eax
  801be3:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801be6:	75 21                	jne    801c09 <free+0x240>
		{
			start = prv - 1;
  801be8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801beb:	48                   	dec    %eax
  801bec:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801bef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bf2:	01 c0                	add    %eax,%eax
  801bf4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bfb:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801c00:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801c03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c06:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801c09:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c0f:	01 d0                	add    %edx,%eax
  801c11:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801c14:	75 3e                	jne    801c54 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801c16:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c19:	01 c0                	add    %eax,%eax
  801c1b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c22:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801c26:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c29:	01 c0                	add    %eax,%eax
  801c2b:	40                   	inc    %eax
  801c2c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c33:	00 00 00 00 
			link = 0;
  801c37:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801c3e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c41:	c1 e0 0c             	shl    $0xc,%eax
  801c44:	89 c2                	mov    %eax,%edx
  801c46:	a1 20 41 80 00       	mov    0x804120,%eax
  801c4b:	01 d0                	add    %edx,%eax
  801c4d:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801c52:	eb 2e                	jmp    801c82 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801c54:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c57:	01 c0                	add    %eax,%eax
  801c59:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c5c:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801c62:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801c69:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c6c:	01 c0                	add    %eax,%eax
  801c6e:	8d 50 01             	lea    0x1(%eax),%edx
  801c71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c74:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801c7b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c7e:	40                   	inc    %eax
  801c7f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801c82:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801c86:	75 0f                	jne    801c97 <free+0x2ce>
			__uhm[head] = link;
  801c88:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801c8b:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c8e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801c95:	eb 17                	jmp    801cae <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801c97:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c9a:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c9f:	01 c0                	add    %eax,%eax
  801ca1:	8d 50 01             	lea    0x1(%eax),%edx
  801ca4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ca7:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801cae:	c9                   	leave  
  801caf:	c3                   	ret    

00801cb0 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801cb0:	55                   	push   %ebp
  801cb1:	89 e5                	mov    %esp,%ebp
  801cb3:	83 ec 18             	sub    $0x18,%esp
  801cb6:	8b 45 10             	mov    0x10(%ebp),%eax
  801cb9:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cbc:	e8 dc f8 ff ff       	call   80159d <uheap_init>
	if (size == 0) return NULL ;
  801cc1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801cc5:	75 07                	jne    801cce <smalloc+0x1e>
  801cc7:	b8 00 00 00 00       	mov    $0x0,%eax
  801ccc:	eb 17                	jmp    801ce5 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801cce:	83 ec 04             	sub    $0x4,%esp
  801cd1:	68 5c 34 80 00       	push   $0x80345c
  801cd6:	68 fa 00 00 00       	push   $0xfa
  801cdb:	68 cb 33 80 00       	push   $0x8033cb
  801ce0:	e8 05 e7 ff ff       	call   8003ea <_panic>
}
  801ce5:	c9                   	leave  
  801ce6:	c3                   	ret    

00801ce7 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801ce7:	55                   	push   %ebp
  801ce8:	89 e5                	mov    %esp,%ebp
  801cea:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ced:	e8 ab f8 ff ff       	call   80159d <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801cf2:	83 ec 04             	sub    $0x4,%esp
  801cf5:	68 84 34 80 00       	push   $0x803484
  801cfa:	68 0a 01 00 00       	push   $0x10a
  801cff:	68 cb 33 80 00       	push   $0x8033cb
  801d04:	e8 e1 e6 ff ff       	call   8003ea <_panic>

00801d09 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d09:	55                   	push   %ebp
  801d0a:	89 e5                	mov    %esp,%ebp
  801d0c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d0f:	83 ec 04             	sub    $0x4,%esp
  801d12:	68 a8 34 80 00       	push   $0x8034a8
  801d17:	68 19 01 00 00       	push   $0x119
  801d1c:	68 cb 33 80 00       	push   $0x8033cb
  801d21:	e8 c4 e6 ff ff       	call   8003ea <_panic>

00801d26 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d26:	55                   	push   %ebp
  801d27:	89 e5                	mov    %esp,%ebp
  801d29:	57                   	push   %edi
  801d2a:	56                   	push   %esi
  801d2b:	53                   	push   %ebx
  801d2c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d32:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d35:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d38:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d3b:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d3e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d41:	cd 30                	int    $0x30
  801d43:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d46:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d49:	83 c4 10             	add    $0x10,%esp
  801d4c:	5b                   	pop    %ebx
  801d4d:	5e                   	pop    %esi
  801d4e:	5f                   	pop    %edi
  801d4f:	5d                   	pop    %ebp
  801d50:	c3                   	ret    

00801d51 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d51:	55                   	push   %ebp
  801d52:	89 e5                	mov    %esp,%ebp
  801d54:	83 ec 04             	sub    $0x4,%esp
  801d57:	8b 45 10             	mov    0x10(%ebp),%eax
  801d5a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d5d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d60:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d64:	8b 45 08             	mov    0x8(%ebp),%eax
  801d67:	6a 00                	push   $0x0
  801d69:	51                   	push   %ecx
  801d6a:	52                   	push   %edx
  801d6b:	ff 75 0c             	pushl  0xc(%ebp)
  801d6e:	50                   	push   %eax
  801d6f:	6a 00                	push   $0x0
  801d71:	e8 b0 ff ff ff       	call   801d26 <syscall>
  801d76:	83 c4 18             	add    $0x18,%esp
}
  801d79:	90                   	nop
  801d7a:	c9                   	leave  
  801d7b:	c3                   	ret    

00801d7c <sys_cgetc>:

int
sys_cgetc(void)
{
  801d7c:	55                   	push   %ebp
  801d7d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801d7f:	6a 00                	push   $0x0
  801d81:	6a 00                	push   $0x0
  801d83:	6a 00                	push   $0x0
  801d85:	6a 00                	push   $0x0
  801d87:	6a 00                	push   $0x0
  801d89:	6a 02                	push   $0x2
  801d8b:	e8 96 ff ff ff       	call   801d26 <syscall>
  801d90:	83 c4 18             	add    $0x18,%esp
}
  801d93:	c9                   	leave  
  801d94:	c3                   	ret    

00801d95 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d95:	55                   	push   %ebp
  801d96:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d98:	6a 00                	push   $0x0
  801d9a:	6a 00                	push   $0x0
  801d9c:	6a 00                	push   $0x0
  801d9e:	6a 00                	push   $0x0
  801da0:	6a 00                	push   $0x0
  801da2:	6a 03                	push   $0x3
  801da4:	e8 7d ff ff ff       	call   801d26 <syscall>
  801da9:	83 c4 18             	add    $0x18,%esp
}
  801dac:	90                   	nop
  801dad:	c9                   	leave  
  801dae:	c3                   	ret    

00801daf <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801daf:	55                   	push   %ebp
  801db0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801db2:	6a 00                	push   $0x0
  801db4:	6a 00                	push   $0x0
  801db6:	6a 00                	push   $0x0
  801db8:	6a 00                	push   $0x0
  801dba:	6a 00                	push   $0x0
  801dbc:	6a 04                	push   $0x4
  801dbe:	e8 63 ff ff ff       	call   801d26 <syscall>
  801dc3:	83 c4 18             	add    $0x18,%esp
}
  801dc6:	90                   	nop
  801dc7:	c9                   	leave  
  801dc8:	c3                   	ret    

00801dc9 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801dc9:	55                   	push   %ebp
  801dca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801dcc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dcf:	8b 45 08             	mov    0x8(%ebp),%eax
  801dd2:	6a 00                	push   $0x0
  801dd4:	6a 00                	push   $0x0
  801dd6:	6a 00                	push   $0x0
  801dd8:	52                   	push   %edx
  801dd9:	50                   	push   %eax
  801dda:	6a 08                	push   $0x8
  801ddc:	e8 45 ff ff ff       	call   801d26 <syscall>
  801de1:	83 c4 18             	add    $0x18,%esp
}
  801de4:	c9                   	leave  
  801de5:	c3                   	ret    

00801de6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801de6:	55                   	push   %ebp
  801de7:	89 e5                	mov    %esp,%ebp
  801de9:	56                   	push   %esi
  801dea:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801deb:	8b 75 18             	mov    0x18(%ebp),%esi
  801dee:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801df1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801df4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801df7:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfa:	56                   	push   %esi
  801dfb:	53                   	push   %ebx
  801dfc:	51                   	push   %ecx
  801dfd:	52                   	push   %edx
  801dfe:	50                   	push   %eax
  801dff:	6a 09                	push   $0x9
  801e01:	e8 20 ff ff ff       	call   801d26 <syscall>
  801e06:	83 c4 18             	add    $0x18,%esp
}
  801e09:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e0c:	5b                   	pop    %ebx
  801e0d:	5e                   	pop    %esi
  801e0e:	5d                   	pop    %ebp
  801e0f:	c3                   	ret    

00801e10 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e10:	55                   	push   %ebp
  801e11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	6a 00                	push   $0x0
  801e19:	6a 00                	push   $0x0
  801e1b:	ff 75 08             	pushl  0x8(%ebp)
  801e1e:	6a 0a                	push   $0xa
  801e20:	e8 01 ff ff ff       	call   801d26 <syscall>
  801e25:	83 c4 18             	add    $0x18,%esp
}
  801e28:	c9                   	leave  
  801e29:	c3                   	ret    

00801e2a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e2a:	55                   	push   %ebp
  801e2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e2d:	6a 00                	push   $0x0
  801e2f:	6a 00                	push   $0x0
  801e31:	6a 00                	push   $0x0
  801e33:	ff 75 0c             	pushl  0xc(%ebp)
  801e36:	ff 75 08             	pushl  0x8(%ebp)
  801e39:	6a 0b                	push   $0xb
  801e3b:	e8 e6 fe ff ff       	call   801d26 <syscall>
  801e40:	83 c4 18             	add    $0x18,%esp
}
  801e43:	c9                   	leave  
  801e44:	c3                   	ret    

00801e45 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e45:	55                   	push   %ebp
  801e46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	6a 0c                	push   $0xc
  801e54:	e8 cd fe ff ff       	call   801d26 <syscall>
  801e59:	83 c4 18             	add    $0x18,%esp
}
  801e5c:	c9                   	leave  
  801e5d:	c3                   	ret    

00801e5e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e5e:	55                   	push   %ebp
  801e5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e61:	6a 00                	push   $0x0
  801e63:	6a 00                	push   $0x0
  801e65:	6a 00                	push   $0x0
  801e67:	6a 00                	push   $0x0
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 0d                	push   $0xd
  801e6d:	e8 b4 fe ff ff       	call   801d26 <syscall>
  801e72:	83 c4 18             	add    $0x18,%esp
}
  801e75:	c9                   	leave  
  801e76:	c3                   	ret    

00801e77 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801e77:	55                   	push   %ebp
  801e78:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801e7a:	6a 00                	push   $0x0
  801e7c:	6a 00                	push   $0x0
  801e7e:	6a 00                	push   $0x0
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	6a 0e                	push   $0xe
  801e86:	e8 9b fe ff ff       	call   801d26 <syscall>
  801e8b:	83 c4 18             	add    $0x18,%esp
}
  801e8e:	c9                   	leave  
  801e8f:	c3                   	ret    

00801e90 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e90:	55                   	push   %ebp
  801e91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e93:	6a 00                	push   $0x0
  801e95:	6a 00                	push   $0x0
  801e97:	6a 00                	push   $0x0
  801e99:	6a 00                	push   $0x0
  801e9b:	6a 00                	push   $0x0
  801e9d:	6a 0f                	push   $0xf
  801e9f:	e8 82 fe ff ff       	call   801d26 <syscall>
  801ea4:	83 c4 18             	add    $0x18,%esp
}
  801ea7:	c9                   	leave  
  801ea8:	c3                   	ret    

00801ea9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ea9:	55                   	push   %ebp
  801eaa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	6a 00                	push   $0x0
  801eb2:	6a 00                	push   $0x0
  801eb4:	ff 75 08             	pushl  0x8(%ebp)
  801eb7:	6a 10                	push   $0x10
  801eb9:	e8 68 fe ff ff       	call   801d26 <syscall>
  801ebe:	83 c4 18             	add    $0x18,%esp
}
  801ec1:	c9                   	leave  
  801ec2:	c3                   	ret    

00801ec3 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801ec3:	55                   	push   %ebp
  801ec4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801ec6:	6a 00                	push   $0x0
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 00                	push   $0x0
  801ece:	6a 00                	push   $0x0
  801ed0:	6a 11                	push   $0x11
  801ed2:	e8 4f fe ff ff       	call   801d26 <syscall>
  801ed7:	83 c4 18             	add    $0x18,%esp
}
  801eda:	90                   	nop
  801edb:	c9                   	leave  
  801edc:	c3                   	ret    

00801edd <sys_cputc>:

void
sys_cputc(const char c)
{
  801edd:	55                   	push   %ebp
  801ede:	89 e5                	mov    %esp,%ebp
  801ee0:	83 ec 04             	sub    $0x4,%esp
  801ee3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ee9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 00                	push   $0x0
  801ef3:	6a 00                	push   $0x0
  801ef5:	50                   	push   %eax
  801ef6:	6a 01                	push   $0x1
  801ef8:	e8 29 fe ff ff       	call   801d26 <syscall>
  801efd:	83 c4 18             	add    $0x18,%esp
}
  801f00:	90                   	nop
  801f01:	c9                   	leave  
  801f02:	c3                   	ret    

00801f03 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f03:	55                   	push   %ebp
  801f04:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	6a 00                	push   $0x0
  801f0e:	6a 00                	push   $0x0
  801f10:	6a 14                	push   $0x14
  801f12:	e8 0f fe ff ff       	call   801d26 <syscall>
  801f17:	83 c4 18             	add    $0x18,%esp
}
  801f1a:	90                   	nop
  801f1b:	c9                   	leave  
  801f1c:	c3                   	ret    

00801f1d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f1d:	55                   	push   %ebp
  801f1e:	89 e5                	mov    %esp,%ebp
  801f20:	83 ec 04             	sub    $0x4,%esp
  801f23:	8b 45 10             	mov    0x10(%ebp),%eax
  801f26:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f29:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f2c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f30:	8b 45 08             	mov    0x8(%ebp),%eax
  801f33:	6a 00                	push   $0x0
  801f35:	51                   	push   %ecx
  801f36:	52                   	push   %edx
  801f37:	ff 75 0c             	pushl  0xc(%ebp)
  801f3a:	50                   	push   %eax
  801f3b:	6a 15                	push   $0x15
  801f3d:	e8 e4 fd ff ff       	call   801d26 <syscall>
  801f42:	83 c4 18             	add    $0x18,%esp
}
  801f45:	c9                   	leave  
  801f46:	c3                   	ret    

00801f47 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f47:	55                   	push   %ebp
  801f48:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f4a:	8b 55 10             	mov    0x10(%ebp),%edx
  801f4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f50:	6a 00                	push   $0x0
  801f52:	6a 00                	push   $0x0
  801f54:	52                   	push   %edx
  801f55:	50                   	push   %eax
  801f56:	ff 75 08             	pushl  0x8(%ebp)
  801f59:	6a 16                	push   $0x16
  801f5b:	e8 c6 fd ff ff       	call   801d26 <syscall>
  801f60:	83 c4 18             	add    $0x18,%esp
}
  801f63:	c9                   	leave  
  801f64:	c3                   	ret    

00801f65 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f65:	55                   	push   %ebp
  801f66:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f68:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f6e:	6a 00                	push   $0x0
  801f70:	6a 00                	push   $0x0
  801f72:	6a 00                	push   $0x0
  801f74:	52                   	push   %edx
  801f75:	50                   	push   %eax
  801f76:	6a 17                	push   $0x17
  801f78:	e8 a9 fd ff ff       	call   801d26 <syscall>
  801f7d:	83 c4 18             	add    $0x18,%esp
}
  801f80:	c9                   	leave  
  801f81:	c3                   	ret    

00801f82 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801f82:	55                   	push   %ebp
  801f83:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f85:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f88:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8b:	6a 00                	push   $0x0
  801f8d:	6a 00                	push   $0x0
  801f8f:	6a 00                	push   $0x0
  801f91:	52                   	push   %edx
  801f92:	50                   	push   %eax
  801f93:	6a 18                	push   $0x18
  801f95:	e8 8c fd ff ff       	call   801d26 <syscall>
  801f9a:	83 c4 18             	add    $0x18,%esp
}
  801f9d:	c9                   	leave  
  801f9e:	c3                   	ret    

00801f9f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f9f:	55                   	push   %ebp
  801fa0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801fa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa5:	6a 00                	push   $0x0
  801fa7:	ff 75 14             	pushl  0x14(%ebp)
  801faa:	ff 75 10             	pushl  0x10(%ebp)
  801fad:	ff 75 0c             	pushl  0xc(%ebp)
  801fb0:	50                   	push   %eax
  801fb1:	6a 19                	push   $0x19
  801fb3:	e8 6e fd ff ff       	call   801d26 <syscall>
  801fb8:	83 c4 18             	add    $0x18,%esp
}
  801fbb:	c9                   	leave  
  801fbc:	c3                   	ret    

00801fbd <sys_run_env>:

void sys_run_env(int32 envId)
{
  801fbd:	55                   	push   %ebp
  801fbe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc3:	6a 00                	push   $0x0
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	6a 00                	push   $0x0
  801fcb:	50                   	push   %eax
  801fcc:	6a 1a                	push   $0x1a
  801fce:	e8 53 fd ff ff       	call   801d26 <syscall>
  801fd3:	83 c4 18             	add    $0x18,%esp
}
  801fd6:	90                   	nop
  801fd7:	c9                   	leave  
  801fd8:	c3                   	ret    

00801fd9 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801fd9:	55                   	push   %ebp
  801fda:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	6a 00                	push   $0x0
  801fe5:	6a 00                	push   $0x0
  801fe7:	50                   	push   %eax
  801fe8:	6a 1b                	push   $0x1b
  801fea:	e8 37 fd ff ff       	call   801d26 <syscall>
  801fef:	83 c4 18             	add    $0x18,%esp
}
  801ff2:	c9                   	leave  
  801ff3:	c3                   	ret    

00801ff4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801ff4:	55                   	push   %ebp
  801ff5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 05                	push   $0x5
  802003:	e8 1e fd ff ff       	call   801d26 <syscall>
  802008:	83 c4 18             	add    $0x18,%esp
}
  80200b:	c9                   	leave  
  80200c:	c3                   	ret    

0080200d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80200d:	55                   	push   %ebp
  80200e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802010:	6a 00                	push   $0x0
  802012:	6a 00                	push   $0x0
  802014:	6a 00                	push   $0x0
  802016:	6a 00                	push   $0x0
  802018:	6a 00                	push   $0x0
  80201a:	6a 06                	push   $0x6
  80201c:	e8 05 fd ff ff       	call   801d26 <syscall>
  802021:	83 c4 18             	add    $0x18,%esp
}
  802024:	c9                   	leave  
  802025:	c3                   	ret    

00802026 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802026:	55                   	push   %ebp
  802027:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802029:	6a 00                	push   $0x0
  80202b:	6a 00                	push   $0x0
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 07                	push   $0x7
  802035:	e8 ec fc ff ff       	call   801d26 <syscall>
  80203a:	83 c4 18             	add    $0x18,%esp
}
  80203d:	c9                   	leave  
  80203e:	c3                   	ret    

0080203f <sys_exit_env>:


void sys_exit_env(void)
{
  80203f:	55                   	push   %ebp
  802040:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802042:	6a 00                	push   $0x0
  802044:	6a 00                	push   $0x0
  802046:	6a 00                	push   $0x0
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	6a 1c                	push   $0x1c
  80204e:	e8 d3 fc ff ff       	call   801d26 <syscall>
  802053:	83 c4 18             	add    $0x18,%esp
}
  802056:	90                   	nop
  802057:	c9                   	leave  
  802058:	c3                   	ret    

00802059 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802059:	55                   	push   %ebp
  80205a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80205c:	6a 00                	push   $0x0
  80205e:	6a 00                	push   $0x0
  802060:	ff 75 10             	pushl  0x10(%ebp)
  802063:	ff 75 0c             	pushl  0xc(%ebp)
  802066:	ff 75 08             	pushl  0x8(%ebp)
  802069:	6a 13                	push   $0x13
  80206b:	e8 b6 fc ff ff       	call   801d26 <syscall>
  802070:	83 c4 18             	add    $0x18,%esp
	return ;
  802073:	90                   	nop
}
  802074:	c9                   	leave  
  802075:	c3                   	ret    

00802076 <sys_rcr2>:
uint32 sys_rcr2()
{
  802076:	55                   	push   %ebp
  802077:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 1e                	push   $0x1e
  802085:	e8 9c fc ff ff       	call   801d26 <syscall>
  80208a:	83 c4 18             	add    $0x18,%esp
}
  80208d:	c9                   	leave  
  80208e:	c3                   	ret    

0080208f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80208f:	55                   	push   %ebp
  802090:	89 e5                	mov    %esp,%ebp
  802092:	83 ec 04             	sub    $0x4,%esp
  802095:	8b 45 08             	mov    0x8(%ebp),%eax
  802098:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80209b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80209f:	6a 00                	push   $0x0
  8020a1:	6a 00                	push   $0x0
  8020a3:	6a 00                	push   $0x0
  8020a5:	6a 00                	push   $0x0
  8020a7:	50                   	push   %eax
  8020a8:	6a 1f                	push   $0x1f
  8020aa:	e8 77 fc ff ff       	call   801d26 <syscall>
  8020af:	83 c4 18             	add    $0x18,%esp
	return ;
  8020b2:	90                   	nop
}
  8020b3:	c9                   	leave  
  8020b4:	c3                   	ret    

008020b5 <rsttst>:
void rsttst()
{
  8020b5:	55                   	push   %ebp
  8020b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020b8:	6a 00                	push   $0x0
  8020ba:	6a 00                	push   $0x0
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 00                	push   $0x0
  8020c0:	6a 00                	push   $0x0
  8020c2:	6a 21                	push   $0x21
  8020c4:	e8 5d fc ff ff       	call   801d26 <syscall>
  8020c9:	83 c4 18             	add    $0x18,%esp
	return ;
  8020cc:	90                   	nop
}
  8020cd:	c9                   	leave  
  8020ce:	c3                   	ret    

008020cf <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8020cf:	55                   	push   %ebp
  8020d0:	89 e5                	mov    %esp,%ebp
  8020d2:	83 ec 04             	sub    $0x4,%esp
  8020d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8020d8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8020db:	8b 55 18             	mov    0x18(%ebp),%edx
  8020de:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8020e2:	52                   	push   %edx
  8020e3:	50                   	push   %eax
  8020e4:	ff 75 10             	pushl  0x10(%ebp)
  8020e7:	ff 75 0c             	pushl  0xc(%ebp)
  8020ea:	ff 75 08             	pushl  0x8(%ebp)
  8020ed:	6a 20                	push   $0x20
  8020ef:	e8 32 fc ff ff       	call   801d26 <syscall>
  8020f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8020f7:	90                   	nop
}
  8020f8:	c9                   	leave  
  8020f9:	c3                   	ret    

008020fa <chktst>:
void chktst(uint32 n)
{
  8020fa:	55                   	push   %ebp
  8020fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8020fd:	6a 00                	push   $0x0
  8020ff:	6a 00                	push   $0x0
  802101:	6a 00                	push   $0x0
  802103:	6a 00                	push   $0x0
  802105:	ff 75 08             	pushl  0x8(%ebp)
  802108:	6a 22                	push   $0x22
  80210a:	e8 17 fc ff ff       	call   801d26 <syscall>
  80210f:	83 c4 18             	add    $0x18,%esp
	return ;
  802112:	90                   	nop
}
  802113:	c9                   	leave  
  802114:	c3                   	ret    

00802115 <inctst>:

void inctst()
{
  802115:	55                   	push   %ebp
  802116:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802118:	6a 00                	push   $0x0
  80211a:	6a 00                	push   $0x0
  80211c:	6a 00                	push   $0x0
  80211e:	6a 00                	push   $0x0
  802120:	6a 00                	push   $0x0
  802122:	6a 23                	push   $0x23
  802124:	e8 fd fb ff ff       	call   801d26 <syscall>
  802129:	83 c4 18             	add    $0x18,%esp
	return ;
  80212c:	90                   	nop
}
  80212d:	c9                   	leave  
  80212e:	c3                   	ret    

0080212f <gettst>:
uint32 gettst()
{
  80212f:	55                   	push   %ebp
  802130:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	6a 00                	push   $0x0
  802138:	6a 00                	push   $0x0
  80213a:	6a 00                	push   $0x0
  80213c:	6a 24                	push   $0x24
  80213e:	e8 e3 fb ff ff       	call   801d26 <syscall>
  802143:	83 c4 18             	add    $0x18,%esp
}
  802146:	c9                   	leave  
  802147:	c3                   	ret    

00802148 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802148:	55                   	push   %ebp
  802149:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80214b:	6a 00                	push   $0x0
  80214d:	6a 00                	push   $0x0
  80214f:	6a 00                	push   $0x0
  802151:	6a 00                	push   $0x0
  802153:	6a 00                	push   $0x0
  802155:	6a 25                	push   $0x25
  802157:	e8 ca fb ff ff       	call   801d26 <syscall>
  80215c:	83 c4 18             	add    $0x18,%esp
  80215f:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802164:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802169:	c9                   	leave  
  80216a:	c3                   	ret    

0080216b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80216b:	55                   	push   %ebp
  80216c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80216e:	8b 45 08             	mov    0x8(%ebp),%eax
  802171:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802176:	6a 00                	push   $0x0
  802178:	6a 00                	push   $0x0
  80217a:	6a 00                	push   $0x0
  80217c:	6a 00                	push   $0x0
  80217e:	ff 75 08             	pushl  0x8(%ebp)
  802181:	6a 26                	push   $0x26
  802183:	e8 9e fb ff ff       	call   801d26 <syscall>
  802188:	83 c4 18             	add    $0x18,%esp
	return ;
  80218b:	90                   	nop
}
  80218c:	c9                   	leave  
  80218d:	c3                   	ret    

0080218e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80218e:	55                   	push   %ebp
  80218f:	89 e5                	mov    %esp,%ebp
  802191:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802192:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802195:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802198:	8b 55 0c             	mov    0xc(%ebp),%edx
  80219b:	8b 45 08             	mov    0x8(%ebp),%eax
  80219e:	6a 00                	push   $0x0
  8021a0:	53                   	push   %ebx
  8021a1:	51                   	push   %ecx
  8021a2:	52                   	push   %edx
  8021a3:	50                   	push   %eax
  8021a4:	6a 27                	push   $0x27
  8021a6:	e8 7b fb ff ff       	call   801d26 <syscall>
  8021ab:	83 c4 18             	add    $0x18,%esp
}
  8021ae:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021b1:	c9                   	leave  
  8021b2:	c3                   	ret    

008021b3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021b3:	55                   	push   %ebp
  8021b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021bc:	6a 00                	push   $0x0
  8021be:	6a 00                	push   $0x0
  8021c0:	6a 00                	push   $0x0
  8021c2:	52                   	push   %edx
  8021c3:	50                   	push   %eax
  8021c4:	6a 28                	push   $0x28
  8021c6:	e8 5b fb ff ff       	call   801d26 <syscall>
  8021cb:	83 c4 18             	add    $0x18,%esp
}
  8021ce:	c9                   	leave  
  8021cf:	c3                   	ret    

008021d0 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8021d0:	55                   	push   %ebp
  8021d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8021d3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8021d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021dc:	6a 00                	push   $0x0
  8021de:	51                   	push   %ecx
  8021df:	ff 75 10             	pushl  0x10(%ebp)
  8021e2:	52                   	push   %edx
  8021e3:	50                   	push   %eax
  8021e4:	6a 29                	push   $0x29
  8021e6:	e8 3b fb ff ff       	call   801d26 <syscall>
  8021eb:	83 c4 18             	add    $0x18,%esp
}
  8021ee:	c9                   	leave  
  8021ef:	c3                   	ret    

008021f0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8021f0:	55                   	push   %ebp
  8021f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8021f3:	6a 00                	push   $0x0
  8021f5:	6a 00                	push   $0x0
  8021f7:	ff 75 10             	pushl  0x10(%ebp)
  8021fa:	ff 75 0c             	pushl  0xc(%ebp)
  8021fd:	ff 75 08             	pushl  0x8(%ebp)
  802200:	6a 12                	push   $0x12
  802202:	e8 1f fb ff ff       	call   801d26 <syscall>
  802207:	83 c4 18             	add    $0x18,%esp
	return ;
  80220a:	90                   	nop
}
  80220b:	c9                   	leave  
  80220c:	c3                   	ret    

0080220d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80220d:	55                   	push   %ebp
  80220e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802210:	8b 55 0c             	mov    0xc(%ebp),%edx
  802213:	8b 45 08             	mov    0x8(%ebp),%eax
  802216:	6a 00                	push   $0x0
  802218:	6a 00                	push   $0x0
  80221a:	6a 00                	push   $0x0
  80221c:	52                   	push   %edx
  80221d:	50                   	push   %eax
  80221e:	6a 2a                	push   $0x2a
  802220:	e8 01 fb ff ff       	call   801d26 <syscall>
  802225:	83 c4 18             	add    $0x18,%esp
	return;
  802228:	90                   	nop
}
  802229:	c9                   	leave  
  80222a:	c3                   	ret    

0080222b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80222b:	55                   	push   %ebp
  80222c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80222e:	6a 00                	push   $0x0
  802230:	6a 00                	push   $0x0
  802232:	6a 00                	push   $0x0
  802234:	6a 00                	push   $0x0
  802236:	6a 00                	push   $0x0
  802238:	6a 2b                	push   $0x2b
  80223a:	e8 e7 fa ff ff       	call   801d26 <syscall>
  80223f:	83 c4 18             	add    $0x18,%esp
}
  802242:	c9                   	leave  
  802243:	c3                   	ret    

00802244 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802244:	55                   	push   %ebp
  802245:	89 e5                	mov    %esp,%ebp
  802247:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80224a:	83 ec 04             	sub    $0x4,%esp
  80224d:	68 cc 34 80 00       	push   $0x8034cc
  802252:	68 0a 01 00 00       	push   $0x10a
  802257:	68 dc 34 80 00       	push   $0x8034dc
  80225c:	e8 89 e1 ff ff       	call   8003ea <_panic>

00802261 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802261:	55                   	push   %ebp
  802262:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802264:	6a 00                	push   $0x0
  802266:	6a 00                	push   $0x0
  802268:	6a 00                	push   $0x0
  80226a:	ff 75 0c             	pushl  0xc(%ebp)
  80226d:	ff 75 08             	pushl  0x8(%ebp)
  802270:	6a 33                	push   $0x33
  802272:	e8 af fa ff ff       	call   801d26 <syscall>
  802277:	83 c4 18             	add    $0x18,%esp
	return;
  80227a:	90                   	nop
}
  80227b:	c9                   	leave  
  80227c:	c3                   	ret    

0080227d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80227d:	55                   	push   %ebp
  80227e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802280:	6a 00                	push   $0x0
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	ff 75 0c             	pushl  0xc(%ebp)
  802289:	ff 75 08             	pushl  0x8(%ebp)
  80228c:	6a 34                	push   $0x34
  80228e:	e8 93 fa ff ff       	call   801d26 <syscall>
  802293:	83 c4 18             	add    $0x18,%esp
	return ;
  802296:	90                   	nop
}
  802297:	c9                   	leave  
  802298:	c3                   	ret    

00802299 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802299:	55                   	push   %ebp
  80229a:	89 e5                	mov    %esp,%ebp
  80229c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80229f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022a6:	eb 36                	jmp    8022de <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022ab:	c1 e0 04             	shl    $0x4,%eax
  8022ae:	05 60 40 80 00       	add    $0x804060,%eax
  8022b3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022bc:	c1 e0 04             	shl    $0x4,%eax
  8022bf:	05 64 40 80 00       	add    $0x804064,%eax
  8022c4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022cd:	c1 e0 04             	shl    $0x4,%eax
  8022d0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022d5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022db:	ff 45 fc             	incl   -0x4(%ebp)
  8022de:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8022e2:	7e c4                	jle    8022a8 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8022e4:	90                   	nop
  8022e5:	c9                   	leave  
  8022e6:	c3                   	ret    

008022e7 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8022e7:	55                   	push   %ebp
  8022e8:	89 e5                	mov    %esp,%ebp
  8022ea:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022ed:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8022f4:	eb 24                	jmp    80231a <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8022f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022f9:	c1 e0 04             	shl    $0x4,%eax
  8022fc:	05 6c 40 80 00       	add    $0x80406c,%eax
  802301:	8b 00                	mov    (%eax),%eax
  802303:	83 ec 04             	sub    $0x4,%esp
  802306:	50                   	push   %eax
  802307:	ff 75 f4             	pushl  -0xc(%ebp)
  80230a:	68 ec 34 80 00       	push   $0x8034ec
  80230f:	e8 a4 e3 ff ff       	call   8006b8 <cprintf>
  802314:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802317:	ff 45 f4             	incl   -0xc(%ebp)
  80231a:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80231e:	7e d6                	jle    8022f6 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802320:	90                   	nop
  802321:	c9                   	leave  
  802322:	c3                   	ret    

00802323 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802323:	55                   	push   %ebp
  802324:	89 e5                	mov    %esp,%ebp
  802326:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802329:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80232d:	75 07                	jne    802336 <get_block_size+0x13>
			return 0;
  80232f:	b8 00 00 00 00       	mov    $0x0,%eax
  802334:	eb 1c                	jmp    802352 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802336:	8b 45 08             	mov    0x8(%ebp),%eax
  802339:	83 e8 0a             	sub    $0xa,%eax
  80233c:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80233f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802342:	8a 00                	mov    (%eax),%al
  802344:	0f b6 c0             	movzbl %al,%eax
  802347:	ba 01 00 00 00       	mov    $0x1,%edx
  80234c:	88 c1                	mov    %al,%cl
  80234e:	d3 e2                	shl    %cl,%edx
  802350:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802352:	c9                   	leave  
  802353:	c3                   	ret    

00802354 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802354:	55                   	push   %ebp
  802355:	89 e5                	mov    %esp,%ebp
  802357:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  80235a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80235e:	75 0a                	jne    80236a <alloc_block+0x16>
			return NULL;
  802360:	b8 00 00 00 00       	mov    $0x0,%eax
  802365:	e9 b7 02 00 00       	jmp    802621 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  80236a:	8b 45 08             	mov    0x8(%ebp),%eax
  80236d:	83 c0 0a             	add    $0xa,%eax
  802370:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802373:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  80237a:	eb 03                	jmp    80237f <alloc_block+0x2b>
		{
			target_level++;
  80237c:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  80237f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802382:	ba 01 00 00 00       	mov    $0x1,%edx
  802387:	88 c1                	mov    %al,%cl
  802389:	d3 e2                	shl    %cl,%edx
  80238b:	89 d0                	mov    %edx,%eax
  80238d:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802390:	72 ea                	jb     80237c <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  802392:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802396:	7e 0a                	jle    8023a2 <alloc_block+0x4e>
			return NULL;
  802398:	b8 00 00 00 00       	mov    $0x0,%eax
  80239d:	e9 7f 02 00 00       	jmp    802621 <alloc_block+0x2cd>

		int current_level = target_level;
  8023a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023a5:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023a8:	eb 03                	jmp    8023ad <alloc_block+0x59>
		{
			current_level++;
  8023aa:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023ad:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023b1:	7f 11                	jg     8023c4 <alloc_block+0x70>
  8023b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023b6:	c1 e0 04             	shl    $0x4,%eax
  8023b9:	05 60 40 80 00       	add    $0x804060,%eax
  8023be:	8b 00                	mov    (%eax),%eax
  8023c0:	85 c0                	test   %eax,%eax
  8023c2:	74 e6                	je     8023aa <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8023c4:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023c8:	0f 8e 94 00 00 00    	jle    802462 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8023ce:	e8 09 f2 ff ff       	call   8015dc <create_buddy_space>
  8023d3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8023d6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023da:	75 0a                	jne    8023e6 <alloc_block+0x92>
				return NULL;
  8023dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8023e1:	e9 3b 02 00 00       	jmp    802621 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8023e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8023ec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023ef:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8023f2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023f5:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8023f9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023fd:	75 14                	jne    802413 <alloc_block+0xbf>
  8023ff:	83 ec 04             	sub    $0x4,%esp
  802402:	68 fc 34 80 00       	push   $0x8034fc
  802407:	6a 5b                	push   $0x5b
  802409:	68 1f 35 80 00       	push   $0x80351f
  80240e:	e8 d7 df ff ff       	call   8003ea <_panic>
  802413:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802419:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80241c:	89 50 02             	mov    %edx,0x2(%eax)
  80241f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802422:	8b 40 02             	mov    0x2(%eax),%eax
  802425:	85 c0                	test   %eax,%eax
  802427:	74 0d                	je     802436 <alloc_block+0xe2>
  802429:	a1 10 41 80 00       	mov    0x804110,%eax
  80242e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802431:	89 50 06             	mov    %edx,0x6(%eax)
  802434:	eb 08                	jmp    80243e <alloc_block+0xea>
  802436:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802439:	a3 14 41 80 00       	mov    %eax,0x804114
  80243e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802441:	a3 10 41 80 00       	mov    %eax,0x804110
  802446:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802449:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802450:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802455:	40                   	inc    %eax
  802456:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  80245b:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802462:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802465:	c1 e0 04             	shl    $0x4,%eax
  802468:	05 60 40 80 00       	add    $0x804060,%eax
  80246d:	8b 00                	mov    (%eax),%eax
  80246f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802472:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802476:	75 14                	jne    80248c <alloc_block+0x138>
  802478:	83 ec 04             	sub    $0x4,%esp
  80247b:	68 37 35 80 00       	push   $0x803537
  802480:	6a 60                	push   $0x60
  802482:	68 1f 35 80 00       	push   $0x80351f
  802487:	e8 5e df ff ff       	call   8003ea <_panic>
  80248c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80248f:	8b 40 02             	mov    0x2(%eax),%eax
  802492:	85 c0                	test   %eax,%eax
  802494:	74 11                	je     8024a7 <alloc_block+0x153>
  802496:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802499:	8b 40 02             	mov    0x2(%eax),%eax
  80249c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80249f:	8b 52 06             	mov    0x6(%edx),%edx
  8024a2:	89 50 06             	mov    %edx,0x6(%eax)
  8024a5:	eb 14                	jmp    8024bb <alloc_block+0x167>
  8024a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024aa:	8b 40 06             	mov    0x6(%eax),%eax
  8024ad:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8024b0:	c1 e2 04             	shl    $0x4,%edx
  8024b3:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8024b9:	89 02                	mov    %eax,(%edx)
  8024bb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024be:	8b 40 06             	mov    0x6(%eax),%eax
  8024c1:	85 c0                	test   %eax,%eax
  8024c3:	74 11                	je     8024d6 <alloc_block+0x182>
  8024c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024c8:	8b 40 06             	mov    0x6(%eax),%eax
  8024cb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8024ce:	8b 52 02             	mov    0x2(%edx),%edx
  8024d1:	89 50 02             	mov    %edx,0x2(%eax)
  8024d4:	eb 14                	jmp    8024ea <alloc_block+0x196>
  8024d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024d9:	8b 40 02             	mov    0x2(%eax),%eax
  8024dc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8024df:	c1 e2 04             	shl    $0x4,%edx
  8024e2:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8024e8:	89 02                	mov    %eax,(%edx)
  8024ea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024ed:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8024f4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024f7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802501:	c1 e0 04             	shl    $0x4,%eax
  802504:	05 6c 40 80 00       	add    $0x80406c,%eax
  802509:	8b 00                	mov    (%eax),%eax
  80250b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80250e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802511:	c1 e0 04             	shl    $0x4,%eax
  802514:	05 6c 40 80 00       	add    $0x80406c,%eax
  802519:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  80251b:	e9 de 00 00 00       	jmp    8025fe <alloc_block+0x2aa>
		{
			current_level--;
  802520:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802523:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802526:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802529:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80252c:	ba 01 00 00 00       	mov    $0x1,%edx
  802531:	88 c1                	mov    %al,%cl
  802533:	d3 e2                	shl    %cl,%edx
  802535:	89 d0                	mov    %edx,%eax
  802537:	89 c2                	mov    %eax,%edx
  802539:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80253c:	01 d0                	add    %edx,%eax
  80253e:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802541:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802544:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802547:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80254a:	88 c2                	mov    %al,%dl
  80254c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80254f:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802551:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802554:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802558:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80255b:	88 c2                	mov    %al,%dl
  80255d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802560:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802562:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802565:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802569:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80256d:	75 14                	jne    802583 <alloc_block+0x22f>
  80256f:	83 ec 04             	sub    $0x4,%esp
  802572:	68 fc 34 80 00       	push   $0x8034fc
  802577:	6a 70                	push   $0x70
  802579:	68 1f 35 80 00       	push   $0x80351f
  80257e:	e8 67 de ff ff       	call   8003ea <_panic>
  802583:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802586:	c1 e0 04             	shl    $0x4,%eax
  802589:	05 60 40 80 00       	add    $0x804060,%eax
  80258e:	8b 10                	mov    (%eax),%edx
  802590:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802593:	89 50 02             	mov    %edx,0x2(%eax)
  802596:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802599:	8b 40 02             	mov    0x2(%eax),%eax
  80259c:	85 c0                	test   %eax,%eax
  80259e:	74 15                	je     8025b5 <alloc_block+0x261>
  8025a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025a3:	c1 e0 04             	shl    $0x4,%eax
  8025a6:	05 60 40 80 00       	add    $0x804060,%eax
  8025ab:	8b 00                	mov    (%eax),%eax
  8025ad:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025b0:	89 50 06             	mov    %edx,0x6(%eax)
  8025b3:	eb 11                	jmp    8025c6 <alloc_block+0x272>
  8025b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025b8:	c1 e0 04             	shl    $0x4,%eax
  8025bb:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c4:	89 02                	mov    %eax,(%edx)
  8025c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025c9:	c1 e0 04             	shl    $0x4,%eax
  8025cc:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8025d2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d5:	89 02                	mov    %eax,(%edx)
  8025d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025da:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025e4:	c1 e0 04             	shl    $0x4,%eax
  8025e7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025ec:	8b 00                	mov    (%eax),%eax
  8025ee:	8d 50 01             	lea    0x1(%eax),%edx
  8025f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025f4:	c1 e0 04             	shl    $0x4,%eax
  8025f7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025fc:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8025fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802601:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802604:	0f 8f 16 ff ff ff    	jg     802520 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  80260a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80260d:	88 c2                	mov    %al,%dl
  80260f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802612:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802614:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802617:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  80261b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80261e:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802621:	c9                   	leave  
  802622:	c3                   	ret    

00802623 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802623:	55                   	push   %ebp
  802624:	89 e5                	mov    %esp,%ebp
  802626:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802629:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80262d:	0f 84 6e 03 00 00    	je     8029a1 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802633:	8b 45 08             	mov    0x8(%ebp),%eax
  802636:	83 e8 0a             	sub    $0xa,%eax
  802639:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  80263c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80263f:	8a 40 01             	mov    0x1(%eax),%al
  802642:	84 c0                	test   %al,%al
  802644:	0f 85 5a 03 00 00    	jne    8029a4 <free_block+0x381>
			return;

		int current_level = block->level;
  80264a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80264d:	8a 00                	mov    (%eax),%al
  80264f:	0f b6 c0             	movzbl %al,%eax
  802652:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802655:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802658:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  80265c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80265f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802662:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802665:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802668:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80266b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802670:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802673:	e9 34 01 00 00       	jmp    8027ac <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802678:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80267b:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80267e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802681:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802684:	ba 01 00 00 00       	mov    $0x1,%edx
  802689:	88 c1                	mov    %al,%cl
  80268b:	d3 e2                	shl    %cl,%edx
  80268d:	89 d0                	mov    %edx,%eax
  80268f:	33 45 e0             	xor    -0x20(%ebp),%eax
  802692:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802695:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802698:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80269b:	01 d0                	add    %edx,%eax
  80269d:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8026a0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026a3:	05 00 10 00 00       	add    $0x1000,%eax
  8026a8:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8026ab:	0f 86 07 01 00 00    	jbe    8027b8 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8026b1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8026b4:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8026b7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026ba:	8a 40 01             	mov    0x1(%eax),%al
  8026bd:	84 c0                	test   %al,%al
  8026bf:	0f 84 f4 00 00 00    	je     8027b9 <free_block+0x196>
  8026c5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026c8:	8a 00                	mov    (%eax),%al
  8026ca:	0f b6 c0             	movzbl %al,%eax
  8026cd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8026d0:	0f 85 e3 00 00 00    	jne    8027b9 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8026d6:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8026da:	75 17                	jne    8026f3 <free_block+0xd0>
  8026dc:	83 ec 04             	sub    $0x4,%esp
  8026df:	68 37 35 80 00       	push   $0x803537
  8026e4:	68 9f 00 00 00       	push   $0x9f
  8026e9:	68 1f 35 80 00       	push   $0x80351f
  8026ee:	e8 f7 dc ff ff       	call   8003ea <_panic>
  8026f3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026f6:	8b 40 02             	mov    0x2(%eax),%eax
  8026f9:	85 c0                	test   %eax,%eax
  8026fb:	74 11                	je     80270e <free_block+0xeb>
  8026fd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802700:	8b 40 02             	mov    0x2(%eax),%eax
  802703:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802706:	8b 52 06             	mov    0x6(%edx),%edx
  802709:	89 50 06             	mov    %edx,0x6(%eax)
  80270c:	eb 14                	jmp    802722 <free_block+0xff>
  80270e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802711:	8b 40 06             	mov    0x6(%eax),%eax
  802714:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802717:	c1 e2 04             	shl    $0x4,%edx
  80271a:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802720:	89 02                	mov    %eax,(%edx)
  802722:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802725:	8b 40 06             	mov    0x6(%eax),%eax
  802728:	85 c0                	test   %eax,%eax
  80272a:	74 11                	je     80273d <free_block+0x11a>
  80272c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80272f:	8b 40 06             	mov    0x6(%eax),%eax
  802732:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802735:	8b 52 02             	mov    0x2(%edx),%edx
  802738:	89 50 02             	mov    %edx,0x2(%eax)
  80273b:	eb 14                	jmp    802751 <free_block+0x12e>
  80273d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802740:	8b 40 02             	mov    0x2(%eax),%eax
  802743:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802746:	c1 e2 04             	shl    $0x4,%edx
  802749:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80274f:	89 02                	mov    %eax,(%edx)
  802751:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802754:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80275b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80275e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802765:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802768:	c1 e0 04             	shl    $0x4,%eax
  80276b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802770:	8b 00                	mov    (%eax),%eax
  802772:	8d 50 ff             	lea    -0x1(%eax),%edx
  802775:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802778:	c1 e0 04             	shl    $0x4,%eax
  80277b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802780:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802782:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802785:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802788:	39 c2                	cmp    %eax,%edx
  80278a:	73 06                	jae    802792 <free_block+0x16f>
				{
					block = buddy;
  80278c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80278f:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802792:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802795:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802798:	88 c2                	mov    %al,%dl
  80279a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80279d:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80279f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8027a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8027ac:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8027b0:	0f 8e c2 fe ff ff    	jle    802678 <free_block+0x55>
  8027b6:	eb 01                	jmp    8027b9 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8027b8:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8027b9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8027bd:	0f 85 44 01 00 00    	jne    802907 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8027c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c6:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8027c9:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8027cc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8027cf:	80 f4 08             	xor    $0x8,%ah
  8027d2:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8027d5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8027d8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8027db:	01 d0                	add    %edx,%eax
  8027dd:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8027e0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027e3:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8027e6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027e9:	8a 40 01             	mov    0x1(%eax),%al
  8027ec:	84 c0                	test   %al,%al
  8027ee:	0f 84 a9 00 00 00    	je     80289d <free_block+0x27a>
  8027f4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027f7:	8a 00                	mov    (%eax),%al
  8027f9:	3c 0b                	cmp    $0xb,%al
  8027fb:	0f 85 9c 00 00 00    	jne    80289d <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802801:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802805:	75 17                	jne    80281e <free_block+0x1fb>
  802807:	83 ec 04             	sub    $0x4,%esp
  80280a:	68 37 35 80 00       	push   $0x803537
  80280f:	68 bb 00 00 00       	push   $0xbb
  802814:	68 1f 35 80 00       	push   $0x80351f
  802819:	e8 cc db ff ff       	call   8003ea <_panic>
  80281e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802821:	8b 40 02             	mov    0x2(%eax),%eax
  802824:	85 c0                	test   %eax,%eax
  802826:	74 11                	je     802839 <free_block+0x216>
  802828:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80282b:	8b 40 02             	mov    0x2(%eax),%eax
  80282e:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802831:	8b 52 06             	mov    0x6(%edx),%edx
  802834:	89 50 06             	mov    %edx,0x6(%eax)
  802837:	eb 0b                	jmp    802844 <free_block+0x221>
  802839:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80283c:	8b 40 06             	mov    0x6(%eax),%eax
  80283f:	a3 14 41 80 00       	mov    %eax,0x804114
  802844:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802847:	8b 40 06             	mov    0x6(%eax),%eax
  80284a:	85 c0                	test   %eax,%eax
  80284c:	74 11                	je     80285f <free_block+0x23c>
  80284e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802851:	8b 40 06             	mov    0x6(%eax),%eax
  802854:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802857:	8b 52 02             	mov    0x2(%edx),%edx
  80285a:	89 50 02             	mov    %edx,0x2(%eax)
  80285d:	eb 0b                	jmp    80286a <free_block+0x247>
  80285f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802862:	8b 40 02             	mov    0x2(%eax),%eax
  802865:	a3 10 41 80 00       	mov    %eax,0x804110
  80286a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80286d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802874:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802877:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80287e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802883:	48                   	dec    %eax
  802884:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802889:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80288c:	83 ec 0c             	sub    $0xc,%esp
  80288f:	50                   	push   %eax
  802890:	e8 11 ee ff ff       	call   8016a6 <delete_buddy_space>
  802895:	83 c4 10             	add    $0x10,%esp
  802898:	e9 08 01 00 00       	jmp    8029a5 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  80289d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8028a1:	75 17                	jne    8028ba <free_block+0x297>
  8028a3:	83 ec 04             	sub    $0x4,%esp
  8028a6:	68 58 35 80 00       	push   $0x803558
  8028ab:	68 c0 00 00 00       	push   $0xc0
  8028b0:	68 1f 35 80 00       	push   $0x80351f
  8028b5:	e8 30 db ff ff       	call   8003ea <_panic>
  8028ba:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8028c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c3:	89 50 06             	mov    %edx,0x6(%eax)
  8028c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c9:	8b 40 06             	mov    0x6(%eax),%eax
  8028cc:	85 c0                	test   %eax,%eax
  8028ce:	74 0d                	je     8028dd <free_block+0x2ba>
  8028d0:	a1 14 41 80 00       	mov    0x804114,%eax
  8028d5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028d8:	89 50 02             	mov    %edx,0x2(%eax)
  8028db:	eb 08                	jmp    8028e5 <free_block+0x2c2>
  8028dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e0:	a3 10 41 80 00       	mov    %eax,0x804110
  8028e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e8:	a3 14 41 80 00       	mov    %eax,0x804114
  8028ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028f7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028fc:	40                   	inc    %eax
  8028fd:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802902:	e9 9e 00 00 00       	jmp    8029a5 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802907:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80290b:	75 17                	jne    802924 <free_block+0x301>
  80290d:	83 ec 04             	sub    $0x4,%esp
  802910:	68 58 35 80 00       	push   $0x803558
  802915:	68 c5 00 00 00       	push   $0xc5
  80291a:	68 1f 35 80 00       	push   $0x80351f
  80291f:	e8 c6 da ff ff       	call   8003ea <_panic>
  802924:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802927:	c1 e0 04             	shl    $0x4,%eax
  80292a:	05 64 40 80 00       	add    $0x804064,%eax
  80292f:	8b 10                	mov    (%eax),%edx
  802931:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802934:	89 50 06             	mov    %edx,0x6(%eax)
  802937:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80293a:	8b 40 06             	mov    0x6(%eax),%eax
  80293d:	85 c0                	test   %eax,%eax
  80293f:	74 15                	je     802956 <free_block+0x333>
  802941:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802944:	c1 e0 04             	shl    $0x4,%eax
  802947:	05 64 40 80 00       	add    $0x804064,%eax
  80294c:	8b 00                	mov    (%eax),%eax
  80294e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802951:	89 50 02             	mov    %edx,0x2(%eax)
  802954:	eb 11                	jmp    802967 <free_block+0x344>
  802956:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802959:	c1 e0 04             	shl    $0x4,%eax
  80295c:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802962:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802965:	89 02                	mov    %eax,(%edx)
  802967:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296a:	c1 e0 04             	shl    $0x4,%eax
  80296d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802973:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802976:	89 02                	mov    %eax,(%edx)
  802978:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80297b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802982:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802985:	c1 e0 04             	shl    $0x4,%eax
  802988:	05 6c 40 80 00       	add    $0x80406c,%eax
  80298d:	8b 00                	mov    (%eax),%eax
  80298f:	8d 50 01             	lea    0x1(%eax),%edx
  802992:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802995:	c1 e0 04             	shl    $0x4,%eax
  802998:	05 6c 40 80 00       	add    $0x80406c,%eax
  80299d:	89 10                	mov    %edx,(%eax)
  80299f:	eb 04                	jmp    8029a5 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8029a1:	90                   	nop
  8029a2:	eb 01                	jmp    8029a5 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8029a4:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8029a5:	c9                   	leave  
  8029a6:	c3                   	ret    

008029a7 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029a7:	55                   	push   %ebp
  8029a8:	89 e5                	mov    %esp,%ebp
  8029aa:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029ad:	83 ec 04             	sub    $0x4,%esp
  8029b0:	68 7c 35 80 00       	push   $0x80357c
  8029b5:	68 d6 00 00 00       	push   $0xd6
  8029ba:	68 1f 35 80 00       	push   $0x80351f
  8029bf:	e8 26 da ff ff       	call   8003ea <_panic>

008029c4 <__udivdi3>:
  8029c4:	55                   	push   %ebp
  8029c5:	57                   	push   %edi
  8029c6:	56                   	push   %esi
  8029c7:	53                   	push   %ebx
  8029c8:	83 ec 1c             	sub    $0x1c,%esp
  8029cb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8029cf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8029d3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8029d7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8029db:	89 ca                	mov    %ecx,%edx
  8029dd:	89 f8                	mov    %edi,%eax
  8029df:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8029e3:	85 f6                	test   %esi,%esi
  8029e5:	75 2d                	jne    802a14 <__udivdi3+0x50>
  8029e7:	39 cf                	cmp    %ecx,%edi
  8029e9:	77 65                	ja     802a50 <__udivdi3+0x8c>
  8029eb:	89 fd                	mov    %edi,%ebp
  8029ed:	85 ff                	test   %edi,%edi
  8029ef:	75 0b                	jne    8029fc <__udivdi3+0x38>
  8029f1:	b8 01 00 00 00       	mov    $0x1,%eax
  8029f6:	31 d2                	xor    %edx,%edx
  8029f8:	f7 f7                	div    %edi
  8029fa:	89 c5                	mov    %eax,%ebp
  8029fc:	31 d2                	xor    %edx,%edx
  8029fe:	89 c8                	mov    %ecx,%eax
  802a00:	f7 f5                	div    %ebp
  802a02:	89 c1                	mov    %eax,%ecx
  802a04:	89 d8                	mov    %ebx,%eax
  802a06:	f7 f5                	div    %ebp
  802a08:	89 cf                	mov    %ecx,%edi
  802a0a:	89 fa                	mov    %edi,%edx
  802a0c:	83 c4 1c             	add    $0x1c,%esp
  802a0f:	5b                   	pop    %ebx
  802a10:	5e                   	pop    %esi
  802a11:	5f                   	pop    %edi
  802a12:	5d                   	pop    %ebp
  802a13:	c3                   	ret    
  802a14:	39 ce                	cmp    %ecx,%esi
  802a16:	77 28                	ja     802a40 <__udivdi3+0x7c>
  802a18:	0f bd fe             	bsr    %esi,%edi
  802a1b:	83 f7 1f             	xor    $0x1f,%edi
  802a1e:	75 40                	jne    802a60 <__udivdi3+0x9c>
  802a20:	39 ce                	cmp    %ecx,%esi
  802a22:	72 0a                	jb     802a2e <__udivdi3+0x6a>
  802a24:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802a28:	0f 87 9e 00 00 00    	ja     802acc <__udivdi3+0x108>
  802a2e:	b8 01 00 00 00       	mov    $0x1,%eax
  802a33:	89 fa                	mov    %edi,%edx
  802a35:	83 c4 1c             	add    $0x1c,%esp
  802a38:	5b                   	pop    %ebx
  802a39:	5e                   	pop    %esi
  802a3a:	5f                   	pop    %edi
  802a3b:	5d                   	pop    %ebp
  802a3c:	c3                   	ret    
  802a3d:	8d 76 00             	lea    0x0(%esi),%esi
  802a40:	31 ff                	xor    %edi,%edi
  802a42:	31 c0                	xor    %eax,%eax
  802a44:	89 fa                	mov    %edi,%edx
  802a46:	83 c4 1c             	add    $0x1c,%esp
  802a49:	5b                   	pop    %ebx
  802a4a:	5e                   	pop    %esi
  802a4b:	5f                   	pop    %edi
  802a4c:	5d                   	pop    %ebp
  802a4d:	c3                   	ret    
  802a4e:	66 90                	xchg   %ax,%ax
  802a50:	89 d8                	mov    %ebx,%eax
  802a52:	f7 f7                	div    %edi
  802a54:	31 ff                	xor    %edi,%edi
  802a56:	89 fa                	mov    %edi,%edx
  802a58:	83 c4 1c             	add    $0x1c,%esp
  802a5b:	5b                   	pop    %ebx
  802a5c:	5e                   	pop    %esi
  802a5d:	5f                   	pop    %edi
  802a5e:	5d                   	pop    %ebp
  802a5f:	c3                   	ret    
  802a60:	bd 20 00 00 00       	mov    $0x20,%ebp
  802a65:	89 eb                	mov    %ebp,%ebx
  802a67:	29 fb                	sub    %edi,%ebx
  802a69:	89 f9                	mov    %edi,%ecx
  802a6b:	d3 e6                	shl    %cl,%esi
  802a6d:	89 c5                	mov    %eax,%ebp
  802a6f:	88 d9                	mov    %bl,%cl
  802a71:	d3 ed                	shr    %cl,%ebp
  802a73:	89 e9                	mov    %ebp,%ecx
  802a75:	09 f1                	or     %esi,%ecx
  802a77:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802a7b:	89 f9                	mov    %edi,%ecx
  802a7d:	d3 e0                	shl    %cl,%eax
  802a7f:	89 c5                	mov    %eax,%ebp
  802a81:	89 d6                	mov    %edx,%esi
  802a83:	88 d9                	mov    %bl,%cl
  802a85:	d3 ee                	shr    %cl,%esi
  802a87:	89 f9                	mov    %edi,%ecx
  802a89:	d3 e2                	shl    %cl,%edx
  802a8b:	8b 44 24 08          	mov    0x8(%esp),%eax
  802a8f:	88 d9                	mov    %bl,%cl
  802a91:	d3 e8                	shr    %cl,%eax
  802a93:	09 c2                	or     %eax,%edx
  802a95:	89 d0                	mov    %edx,%eax
  802a97:	89 f2                	mov    %esi,%edx
  802a99:	f7 74 24 0c          	divl   0xc(%esp)
  802a9d:	89 d6                	mov    %edx,%esi
  802a9f:	89 c3                	mov    %eax,%ebx
  802aa1:	f7 e5                	mul    %ebp
  802aa3:	39 d6                	cmp    %edx,%esi
  802aa5:	72 19                	jb     802ac0 <__udivdi3+0xfc>
  802aa7:	74 0b                	je     802ab4 <__udivdi3+0xf0>
  802aa9:	89 d8                	mov    %ebx,%eax
  802aab:	31 ff                	xor    %edi,%edi
  802aad:	e9 58 ff ff ff       	jmp    802a0a <__udivdi3+0x46>
  802ab2:	66 90                	xchg   %ax,%ax
  802ab4:	8b 54 24 08          	mov    0x8(%esp),%edx
  802ab8:	89 f9                	mov    %edi,%ecx
  802aba:	d3 e2                	shl    %cl,%edx
  802abc:	39 c2                	cmp    %eax,%edx
  802abe:	73 e9                	jae    802aa9 <__udivdi3+0xe5>
  802ac0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802ac3:	31 ff                	xor    %edi,%edi
  802ac5:	e9 40 ff ff ff       	jmp    802a0a <__udivdi3+0x46>
  802aca:	66 90                	xchg   %ax,%ax
  802acc:	31 c0                	xor    %eax,%eax
  802ace:	e9 37 ff ff ff       	jmp    802a0a <__udivdi3+0x46>
  802ad3:	90                   	nop

00802ad4 <__umoddi3>:
  802ad4:	55                   	push   %ebp
  802ad5:	57                   	push   %edi
  802ad6:	56                   	push   %esi
  802ad7:	53                   	push   %ebx
  802ad8:	83 ec 1c             	sub    $0x1c,%esp
  802adb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802adf:	8b 74 24 34          	mov    0x34(%esp),%esi
  802ae3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ae7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802aeb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802aef:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802af3:	89 f3                	mov    %esi,%ebx
  802af5:	89 fa                	mov    %edi,%edx
  802af7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802afb:	89 34 24             	mov    %esi,(%esp)
  802afe:	85 c0                	test   %eax,%eax
  802b00:	75 1a                	jne    802b1c <__umoddi3+0x48>
  802b02:	39 f7                	cmp    %esi,%edi
  802b04:	0f 86 a2 00 00 00    	jbe    802bac <__umoddi3+0xd8>
  802b0a:	89 c8                	mov    %ecx,%eax
  802b0c:	89 f2                	mov    %esi,%edx
  802b0e:	f7 f7                	div    %edi
  802b10:	89 d0                	mov    %edx,%eax
  802b12:	31 d2                	xor    %edx,%edx
  802b14:	83 c4 1c             	add    $0x1c,%esp
  802b17:	5b                   	pop    %ebx
  802b18:	5e                   	pop    %esi
  802b19:	5f                   	pop    %edi
  802b1a:	5d                   	pop    %ebp
  802b1b:	c3                   	ret    
  802b1c:	39 f0                	cmp    %esi,%eax
  802b1e:	0f 87 ac 00 00 00    	ja     802bd0 <__umoddi3+0xfc>
  802b24:	0f bd e8             	bsr    %eax,%ebp
  802b27:	83 f5 1f             	xor    $0x1f,%ebp
  802b2a:	0f 84 ac 00 00 00    	je     802bdc <__umoddi3+0x108>
  802b30:	bf 20 00 00 00       	mov    $0x20,%edi
  802b35:	29 ef                	sub    %ebp,%edi
  802b37:	89 fe                	mov    %edi,%esi
  802b39:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802b3d:	89 e9                	mov    %ebp,%ecx
  802b3f:	d3 e0                	shl    %cl,%eax
  802b41:	89 d7                	mov    %edx,%edi
  802b43:	89 f1                	mov    %esi,%ecx
  802b45:	d3 ef                	shr    %cl,%edi
  802b47:	09 c7                	or     %eax,%edi
  802b49:	89 e9                	mov    %ebp,%ecx
  802b4b:	d3 e2                	shl    %cl,%edx
  802b4d:	89 14 24             	mov    %edx,(%esp)
  802b50:	89 d8                	mov    %ebx,%eax
  802b52:	d3 e0                	shl    %cl,%eax
  802b54:	89 c2                	mov    %eax,%edx
  802b56:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b5a:	d3 e0                	shl    %cl,%eax
  802b5c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802b60:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b64:	89 f1                	mov    %esi,%ecx
  802b66:	d3 e8                	shr    %cl,%eax
  802b68:	09 d0                	or     %edx,%eax
  802b6a:	d3 eb                	shr    %cl,%ebx
  802b6c:	89 da                	mov    %ebx,%edx
  802b6e:	f7 f7                	div    %edi
  802b70:	89 d3                	mov    %edx,%ebx
  802b72:	f7 24 24             	mull   (%esp)
  802b75:	89 c6                	mov    %eax,%esi
  802b77:	89 d1                	mov    %edx,%ecx
  802b79:	39 d3                	cmp    %edx,%ebx
  802b7b:	0f 82 87 00 00 00    	jb     802c08 <__umoddi3+0x134>
  802b81:	0f 84 91 00 00 00    	je     802c18 <__umoddi3+0x144>
  802b87:	8b 54 24 04          	mov    0x4(%esp),%edx
  802b8b:	29 f2                	sub    %esi,%edx
  802b8d:	19 cb                	sbb    %ecx,%ebx
  802b8f:	89 d8                	mov    %ebx,%eax
  802b91:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802b95:	d3 e0                	shl    %cl,%eax
  802b97:	89 e9                	mov    %ebp,%ecx
  802b99:	d3 ea                	shr    %cl,%edx
  802b9b:	09 d0                	or     %edx,%eax
  802b9d:	89 e9                	mov    %ebp,%ecx
  802b9f:	d3 eb                	shr    %cl,%ebx
  802ba1:	89 da                	mov    %ebx,%edx
  802ba3:	83 c4 1c             	add    $0x1c,%esp
  802ba6:	5b                   	pop    %ebx
  802ba7:	5e                   	pop    %esi
  802ba8:	5f                   	pop    %edi
  802ba9:	5d                   	pop    %ebp
  802baa:	c3                   	ret    
  802bab:	90                   	nop
  802bac:	89 fd                	mov    %edi,%ebp
  802bae:	85 ff                	test   %edi,%edi
  802bb0:	75 0b                	jne    802bbd <__umoddi3+0xe9>
  802bb2:	b8 01 00 00 00       	mov    $0x1,%eax
  802bb7:	31 d2                	xor    %edx,%edx
  802bb9:	f7 f7                	div    %edi
  802bbb:	89 c5                	mov    %eax,%ebp
  802bbd:	89 f0                	mov    %esi,%eax
  802bbf:	31 d2                	xor    %edx,%edx
  802bc1:	f7 f5                	div    %ebp
  802bc3:	89 c8                	mov    %ecx,%eax
  802bc5:	f7 f5                	div    %ebp
  802bc7:	89 d0                	mov    %edx,%eax
  802bc9:	e9 44 ff ff ff       	jmp    802b12 <__umoddi3+0x3e>
  802bce:	66 90                	xchg   %ax,%ax
  802bd0:	89 c8                	mov    %ecx,%eax
  802bd2:	89 f2                	mov    %esi,%edx
  802bd4:	83 c4 1c             	add    $0x1c,%esp
  802bd7:	5b                   	pop    %ebx
  802bd8:	5e                   	pop    %esi
  802bd9:	5f                   	pop    %edi
  802bda:	5d                   	pop    %ebp
  802bdb:	c3                   	ret    
  802bdc:	3b 04 24             	cmp    (%esp),%eax
  802bdf:	72 06                	jb     802be7 <__umoddi3+0x113>
  802be1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802be5:	77 0f                	ja     802bf6 <__umoddi3+0x122>
  802be7:	89 f2                	mov    %esi,%edx
  802be9:	29 f9                	sub    %edi,%ecx
  802beb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802bef:	89 14 24             	mov    %edx,(%esp)
  802bf2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802bf6:	8b 44 24 04          	mov    0x4(%esp),%eax
  802bfa:	8b 14 24             	mov    (%esp),%edx
  802bfd:	83 c4 1c             	add    $0x1c,%esp
  802c00:	5b                   	pop    %ebx
  802c01:	5e                   	pop    %esi
  802c02:	5f                   	pop    %edi
  802c03:	5d                   	pop    %ebp
  802c04:	c3                   	ret    
  802c05:	8d 76 00             	lea    0x0(%esi),%esi
  802c08:	2b 04 24             	sub    (%esp),%eax
  802c0b:	19 fa                	sbb    %edi,%edx
  802c0d:	89 d1                	mov    %edx,%ecx
  802c0f:	89 c6                	mov    %eax,%esi
  802c11:	e9 71 ff ff ff       	jmp    802b87 <__umoddi3+0xb3>
  802c16:	66 90                	xchg   %ax,%ax
  802c18:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802c1c:	72 ea                	jb     802c08 <__umoddi3+0x134>
  802c1e:	89 d9                	mov    %ebx,%ecx
  802c20:	e9 62 ff ff ff       	jmp    802b87 <__umoddi3+0xb3>
