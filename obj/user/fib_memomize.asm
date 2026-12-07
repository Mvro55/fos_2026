
obj/user/fib_memomize:     file format elf32-i386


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
  800031:	e8 7f 01 00 00       	call   8001b5 <libmain>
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
	atomic_readline("Please enter Fibonacci index:", buff1);
  800048:	83 ec 08             	sub    $0x8,%esp
  80004b:	8d 85 e0 fe ff ff    	lea    -0x120(%ebp),%eax
  800051:	50                   	push   %eax
  800052:	68 c0 2e 80 00       	push   $0x802ec0
  800057:	e8 8d 0c 00 00       	call   800ce9 <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e0 fe ff ff    	lea    -0x120(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 8f 11 00 00       	call   801201 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 1a 17 00 00       	call   8017a2 <malloc>
  800088:	83 c4 10             	add    $0x10,%esp
  80008b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	for (int i = 0; i <= index; ++i)
  80008e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800095:	eb 1f                	jmp    8000b6 <_main+0x7e>
	{
		memo[i] = 0;
  800097:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80009a:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  8000a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000a4:	01 d0                	add    %edx,%eax
  8000a6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8000ac:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
	char buff1[256];
	atomic_readline("Please enter Fibonacci index:", buff1);
	index = strtol(buff1, NULL, 10);

	int64 *memo = malloc((index+1) * sizeof(int64));
	for (int i = 0; i <= index; ++i)
  8000b3:	ff 45 f4             	incl   -0xc(%ebp)
  8000b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000b9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8000bc:	7e d9                	jle    800097 <_main+0x5f>
	{
		memo[i] = 0;
	}
	int64 res = fibonacci(index, memo) ;
  8000be:	83 ec 08             	sub    $0x8,%esp
  8000c1:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c4:	ff 75 f0             	pushl  -0x10(%ebp)
  8000c7:	e8 35 00 00 00       	call   800101 <fibonacci>
  8000cc:	83 c4 10             	add    $0x10,%esp
  8000cf:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000d2:	89 55 e4             	mov    %edx,-0x1c(%ebp)

	free(memo);
  8000d5:	83 ec 0c             	sub    $0xc,%esp
  8000d8:	ff 75 ec             	pushl  -0x14(%ebp)
  8000db:	e8 4a 19 00 00       	call   801a2a <free>
  8000e0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000e6:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ec:	68 de 2e 80 00       	push   $0x802ede
  8000f1:	e8 8d 04 00 00       	call   800583 <atomic_cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000f9:	e8 78 20 00 00       	call   802176 <inctst>
	return;
  8000fe:	90                   	nop
}
  8000ff:	c9                   	leave  
  800100:	c3                   	ret    

00800101 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  800101:	55                   	push   %ebp
  800102:	89 e5                	mov    %esp,%ebp
  800104:	57                   	push   %edi
  800105:	56                   	push   %esi
  800106:	53                   	push   %ebx
  800107:	83 ec 0c             	sub    $0xc,%esp
	if (memo[n]!=0)	return memo[n];
  80010a:	8b 45 08             	mov    0x8(%ebp),%eax
  80010d:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800114:	8b 45 0c             	mov    0xc(%ebp),%eax
  800117:	01 d0                	add    %edx,%eax
  800119:	8b 50 04             	mov    0x4(%eax),%edx
  80011c:	8b 00                	mov    (%eax),%eax
  80011e:	09 d0                	or     %edx,%eax
  800120:	85 c0                	test   %eax,%eax
  800122:	74 16                	je     80013a <fibonacci+0x39>
  800124:	8b 45 08             	mov    0x8(%ebp),%eax
  800127:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80012e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800131:	01 d0                	add    %edx,%eax
  800133:	8b 50 04             	mov    0x4(%eax),%edx
  800136:	8b 00                	mov    (%eax),%eax
  800138:	eb 73                	jmp    8001ad <fibonacci+0xac>
	if (n <= 1)
  80013a:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  80013e:	7f 23                	jg     800163 <fibonacci+0x62>
		return memo[n] = 1 ;
  800140:	8b 45 08             	mov    0x8(%ebp),%eax
  800143:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80014a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80014d:	01 d0                	add    %edx,%eax
  80014f:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  800155:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  80015c:	8b 50 04             	mov    0x4(%eax),%edx
  80015f:	8b 00                	mov    (%eax),%eax
  800161:	eb 4a                	jmp    8001ad <fibonacci+0xac>
	return (memo[n] = fibonacci(n-1, memo) + fibonacci(n-2, memo)) ;
  800163:	8b 45 08             	mov    0x8(%ebp),%eax
  800166:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80016d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800170:	8d 3c 02             	lea    (%edx,%eax,1),%edi
  800173:	8b 45 08             	mov    0x8(%ebp),%eax
  800176:	48                   	dec    %eax
  800177:	83 ec 08             	sub    $0x8,%esp
  80017a:	ff 75 0c             	pushl  0xc(%ebp)
  80017d:	50                   	push   %eax
  80017e:	e8 7e ff ff ff       	call   800101 <fibonacci>
  800183:	83 c4 10             	add    $0x10,%esp
  800186:	89 c3                	mov    %eax,%ebx
  800188:	89 d6                	mov    %edx,%esi
  80018a:	8b 45 08             	mov    0x8(%ebp),%eax
  80018d:	83 e8 02             	sub    $0x2,%eax
  800190:	83 ec 08             	sub    $0x8,%esp
  800193:	ff 75 0c             	pushl  0xc(%ebp)
  800196:	50                   	push   %eax
  800197:	e8 65 ff ff ff       	call   800101 <fibonacci>
  80019c:	83 c4 10             	add    $0x10,%esp
  80019f:	01 d8                	add    %ebx,%eax
  8001a1:	11 f2                	adc    %esi,%edx
  8001a3:	89 07                	mov    %eax,(%edi)
  8001a5:	89 57 04             	mov    %edx,0x4(%edi)
  8001a8:	8b 07                	mov    (%edi),%eax
  8001aa:	8b 57 04             	mov    0x4(%edi),%edx
}
  8001ad:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001b0:	5b                   	pop    %ebx
  8001b1:	5e                   	pop    %esi
  8001b2:	5f                   	pop    %edi
  8001b3:	5d                   	pop    %ebp
  8001b4:	c3                   	ret    

008001b5 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001b5:	55                   	push   %ebp
  8001b6:	89 e5                	mov    %esp,%ebp
  8001b8:	57                   	push   %edi
  8001b9:	56                   	push   %esi
  8001ba:	53                   	push   %ebx
  8001bb:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8001c1:	e8 a8 1e 00 00       	call   80206e <sys_getenvindex>
  8001c6:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8001c9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8001cc:	89 d0                	mov    %edx,%eax
  8001ce:	c1 e0 03             	shl    $0x3,%eax
  8001d1:	01 d0                	add    %edx,%eax
  8001d3:	c1 e0 06             	shl    $0x6,%eax
  8001d6:	01 d0                	add    %edx,%eax
  8001d8:	c1 e0 03             	shl    $0x3,%eax
  8001db:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001e0:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001e5:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ea:	8a 40 10             	mov    0x10(%eax),%al
  8001ed:	84 c0                	test   %al,%al
  8001ef:	74 0d                	je     8001fe <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001f1:	a1 20 40 80 00       	mov    0x804020,%eax
  8001f6:	83 c0 10             	add    $0x10,%eax
  8001f9:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001fe:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800202:	7e 0a                	jle    80020e <libmain+0x59>
		binaryname = argv[0];
  800204:	8b 45 0c             	mov    0xc(%ebp),%eax
  800207:	8b 00                	mov    (%eax),%eax
  800209:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80020e:	83 ec 08             	sub    $0x8,%esp
  800211:	ff 75 0c             	pushl  0xc(%ebp)
  800214:	ff 75 08             	pushl  0x8(%ebp)
  800217:	e8 1c fe ff ff       	call   800038 <_main>
  80021c:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80021f:	a1 00 40 80 00       	mov    0x804000,%eax
  800224:	85 c0                	test   %eax,%eax
  800226:	0f 84 d3 01 00 00    	je     8003ff <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80022c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800232:	bb 6f 30 80 00       	mov    $0x80306f,%ebx
  800237:	ba 0e 00 00 00       	mov    $0xe,%edx
  80023c:	89 c7                	mov    %eax,%edi
  80023e:	89 de                	mov    %ebx,%esi
  800240:	89 d1                	mov    %edx,%ecx
  800242:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800244:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80024a:	b9 56 00 00 00       	mov    $0x56,%ecx
  80024f:	b0 00                	mov    $0x0,%al
  800251:	89 d7                	mov    %edx,%edi
  800253:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800255:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80025c:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80025f:	83 ec 08             	sub    $0x8,%esp
  800262:	50                   	push   %eax
  800263:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800269:	50                   	push   %eax
  80026a:	e8 ff 1f 00 00       	call   80226e <sys_utilities>
  80026f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800272:	e8 7f 1b 00 00       	call   801df6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	68 0c 2f 80 00       	push   $0x802f0c
  80027f:	e8 8d 02 00 00       	call   800511 <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800287:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80028a:	85 c0                	test   %eax,%eax
  80028c:	74 58                	je     8002e6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80028e:	e8 f9 1f 00 00       	call   80228c <sys_get_optimal_num_faults>
  800293:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800296:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80029c:	bb d3 30 80 00       	mov    $0x8030d3,%ebx
  8002a1:	ba 11 00 00 00       	mov    $0x11,%edx
  8002a6:	89 c7                	mov    %eax,%edi
  8002a8:	89 de                	mov    %ebx,%esi
  8002aa:	89 d1                	mov    %edx,%ecx
  8002ac:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002ae:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8002b1:	b9 53 00 00 00       	mov    $0x53,%ecx
  8002b6:	b0 00                	mov    $0x0,%al
  8002b8:	89 d7                	mov    %edx,%edi
  8002ba:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8002bc:	83 ec 08             	sub    $0x8,%esp
  8002bf:	ff 75 dc             	pushl  -0x24(%ebp)
  8002c2:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002c8:	50                   	push   %eax
  8002c9:	e8 a0 1f 00 00       	call   80226e <sys_utilities>
  8002ce:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d7:	68 34 2f 80 00       	push   $0x802f34
  8002dc:	e8 30 02 00 00       	call   800511 <cprintf>
  8002e1:	83 c4 10             	add    $0x10,%esp
  8002e4:	eb 59                	jmp    80033f <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002f1:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002fc:	83 ec 04             	sub    $0x4,%esp
  8002ff:	52                   	push   %edx
  800300:	50                   	push   %eax
  800301:	68 58 2f 80 00       	push   $0x802f58
  800306:	e8 06 02 00 00       	call   800511 <cprintf>
  80030b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80030e:	a1 20 40 80 00       	mov    0x804020,%eax
  800313:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800319:	a1 20 40 80 00       	mov    0x804020,%eax
  80031e:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800324:	a1 20 40 80 00       	mov    0x804020,%eax
  800329:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80032f:	51                   	push   %ecx
  800330:	52                   	push   %edx
  800331:	50                   	push   %eax
  800332:	68 84 2f 80 00       	push   $0x802f84
  800337:	e8 d5 01 00 00       	call   800511 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80033f:	a1 20 40 80 00       	mov    0x804020,%eax
  800344:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80034a:	83 ec 08             	sub    $0x8,%esp
  80034d:	50                   	push   %eax
  80034e:	68 e1 2f 80 00       	push   $0x802fe1
  800353:	e8 b9 01 00 00       	call   800511 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 fa 2f 80 00       	push   $0x802ffa
  800363:	e8 a9 01 00 00       	call   800511 <cprintf>
  800368:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80036b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800372:	eb 28                	jmp    80039c <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800374:	a1 20 40 80 00       	mov    0x804020,%eax
  800379:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80037c:	81 c2 74 04 00 00    	add    $0x474,%edx
  800382:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800385:	83 ec 04             	sub    $0x4,%esp
  800388:	50                   	push   %eax
  800389:	ff 75 e4             	pushl  -0x1c(%ebp)
  80038c:	68 16 30 80 00       	push   $0x803016
  800391:	e8 7b 01 00 00       	call   800511 <cprintf>
  800396:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800399:	ff 45 e4             	incl   -0x1c(%ebp)
  80039c:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8003a0:	7e d2                	jle    800374 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003a2:	83 ec 0c             	sub    $0xc,%esp
  8003a5:	68 25 30 80 00       	push   $0x803025
  8003aa:	e8 62 01 00 00       	call   800511 <cprintf>
  8003af:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003b2:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b7:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003bd:	83 ec 08             	sub    $0x8,%esp
  8003c0:	50                   	push   %eax
  8003c1:	68 2c 30 80 00       	push   $0x80302c
  8003c6:	e8 46 01 00 00       	call   800511 <cprintf>
  8003cb:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003ce:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d3:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	50                   	push   %eax
  8003dd:	68 4c 30 80 00       	push   $0x80304c
  8003e2:	e8 2a 01 00 00       	call   800511 <cprintf>
  8003e7:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ea:	83 ec 0c             	sub    $0xc,%esp
  8003ed:	68 0c 2f 80 00       	push   $0x802f0c
  8003f2:	e8 1a 01 00 00       	call   800511 <cprintf>
  8003f7:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003fa:	e8 11 1a 00 00       	call   801e10 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003ff:	e8 1f 00 00 00       	call   800423 <exit>
}
  800404:	90                   	nop
  800405:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800408:	5b                   	pop    %ebx
  800409:	5e                   	pop    %esi
  80040a:	5f                   	pop    %edi
  80040b:	5d                   	pop    %ebp
  80040c:	c3                   	ret    

0080040d <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80040d:	55                   	push   %ebp
  80040e:	89 e5                	mov    %esp,%ebp
  800410:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800413:	83 ec 0c             	sub    $0xc,%esp
  800416:	6a 00                	push   $0x0
  800418:	e8 1d 1c 00 00       	call   80203a <sys_destroy_env>
  80041d:	83 c4 10             	add    $0x10,%esp
}
  800420:	90                   	nop
  800421:	c9                   	leave  
  800422:	c3                   	ret    

00800423 <exit>:

void
exit(void)
{
  800423:	55                   	push   %ebp
  800424:	89 e5                	mov    %esp,%ebp
  800426:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800429:	e8 72 1c 00 00       	call   8020a0 <sys_exit_env>
}
  80042e:	90                   	nop
  80042f:	c9                   	leave  
  800430:	c3                   	ret    

00800431 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800431:	55                   	push   %ebp
  800432:	89 e5                	mov    %esp,%ebp
  800434:	53                   	push   %ebx
  800435:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800438:	8b 45 0c             	mov    0xc(%ebp),%eax
  80043b:	8b 00                	mov    (%eax),%eax
  80043d:	8d 48 01             	lea    0x1(%eax),%ecx
  800440:	8b 55 0c             	mov    0xc(%ebp),%edx
  800443:	89 0a                	mov    %ecx,(%edx)
  800445:	8b 55 08             	mov    0x8(%ebp),%edx
  800448:	88 d1                	mov    %dl,%cl
  80044a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80044d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800451:	8b 45 0c             	mov    0xc(%ebp),%eax
  800454:	8b 00                	mov    (%eax),%eax
  800456:	3d ff 00 00 00       	cmp    $0xff,%eax
  80045b:	75 30                	jne    80048d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80045d:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800463:	a0 40 40 80 00       	mov    0x804040,%al
  800468:	0f b6 c0             	movzbl %al,%eax
  80046b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80046e:	8b 09                	mov    (%ecx),%ecx
  800470:	89 cb                	mov    %ecx,%ebx
  800472:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800475:	83 c1 08             	add    $0x8,%ecx
  800478:	52                   	push   %edx
  800479:	50                   	push   %eax
  80047a:	53                   	push   %ebx
  80047b:	51                   	push   %ecx
  80047c:	e8 31 19 00 00       	call   801db2 <sys_cputs>
  800481:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800484:	8b 45 0c             	mov    0xc(%ebp),%eax
  800487:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80048d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800490:	8b 40 04             	mov    0x4(%eax),%eax
  800493:	8d 50 01             	lea    0x1(%eax),%edx
  800496:	8b 45 0c             	mov    0xc(%ebp),%eax
  800499:	89 50 04             	mov    %edx,0x4(%eax)
}
  80049c:	90                   	nop
  80049d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004a0:	c9                   	leave  
  8004a1:	c3                   	ret    

008004a2 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8004a2:	55                   	push   %ebp
  8004a3:	89 e5                	mov    %esp,%ebp
  8004a5:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8004ab:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8004b2:	00 00 00 
	b.cnt = 0;
  8004b5:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8004bc:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8004bf:	ff 75 0c             	pushl  0xc(%ebp)
  8004c2:	ff 75 08             	pushl  0x8(%ebp)
  8004c5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004cb:	50                   	push   %eax
  8004cc:	68 31 04 80 00       	push   $0x800431
  8004d1:	e8 5a 02 00 00       	call   800730 <vprintfmt>
  8004d6:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8004d9:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8004df:	a0 40 40 80 00       	mov    0x804040,%al
  8004e4:	0f b6 c0             	movzbl %al,%eax
  8004e7:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8004ed:	52                   	push   %edx
  8004ee:	50                   	push   %eax
  8004ef:	51                   	push   %ecx
  8004f0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004f6:	83 c0 08             	add    $0x8,%eax
  8004f9:	50                   	push   %eax
  8004fa:	e8 b3 18 00 00       	call   801db2 <sys_cputs>
  8004ff:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800502:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800509:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80050f:	c9                   	leave  
  800510:	c3                   	ret    

00800511 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800511:	55                   	push   %ebp
  800512:	89 e5                	mov    %esp,%ebp
  800514:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800517:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  80051e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800521:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800524:	8b 45 08             	mov    0x8(%ebp),%eax
  800527:	83 ec 08             	sub    $0x8,%esp
  80052a:	ff 75 f4             	pushl  -0xc(%ebp)
  80052d:	50                   	push   %eax
  80052e:	e8 6f ff ff ff       	call   8004a2 <vcprintf>
  800533:	83 c4 10             	add    $0x10,%esp
  800536:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800539:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80053c:	c9                   	leave  
  80053d:	c3                   	ret    

0080053e <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80053e:	55                   	push   %ebp
  80053f:	89 e5                	mov    %esp,%ebp
  800541:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800544:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80054b:	8b 45 08             	mov    0x8(%ebp),%eax
  80054e:	c1 e0 08             	shl    $0x8,%eax
  800551:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800556:	8d 45 0c             	lea    0xc(%ebp),%eax
  800559:	83 c0 04             	add    $0x4,%eax
  80055c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80055f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800562:	83 ec 08             	sub    $0x8,%esp
  800565:	ff 75 f4             	pushl  -0xc(%ebp)
  800568:	50                   	push   %eax
  800569:	e8 34 ff ff ff       	call   8004a2 <vcprintf>
  80056e:	83 c4 10             	add    $0x10,%esp
  800571:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800574:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  80057b:	07 00 00 

	return cnt;
  80057e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800581:	c9                   	leave  
  800582:	c3                   	ret    

00800583 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800583:	55                   	push   %ebp
  800584:	89 e5                	mov    %esp,%ebp
  800586:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800589:	e8 68 18 00 00       	call   801df6 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80058e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800591:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800594:	8b 45 08             	mov    0x8(%ebp),%eax
  800597:	83 ec 08             	sub    $0x8,%esp
  80059a:	ff 75 f4             	pushl  -0xc(%ebp)
  80059d:	50                   	push   %eax
  80059e:	e8 ff fe ff ff       	call   8004a2 <vcprintf>
  8005a3:	83 c4 10             	add    $0x10,%esp
  8005a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8005a9:	e8 62 18 00 00       	call   801e10 <sys_unlock_cons>
	return cnt;
  8005ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8005b1:	c9                   	leave  
  8005b2:	c3                   	ret    

008005b3 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8005b3:	55                   	push   %ebp
  8005b4:	89 e5                	mov    %esp,%ebp
  8005b6:	53                   	push   %ebx
  8005b7:	83 ec 14             	sub    $0x14,%esp
  8005ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8005bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8005c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8005c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8005c6:	8b 45 18             	mov    0x18(%ebp),%eax
  8005c9:	ba 00 00 00 00       	mov    $0x0,%edx
  8005ce:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005d1:	77 55                	ja     800628 <printnum+0x75>
  8005d3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005d6:	72 05                	jb     8005dd <printnum+0x2a>
  8005d8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8005db:	77 4b                	ja     800628 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8005dd:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8005e0:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8005e3:	8b 45 18             	mov    0x18(%ebp),%eax
  8005e6:	ba 00 00 00 00       	mov    $0x0,%edx
  8005eb:	52                   	push   %edx
  8005ec:	50                   	push   %eax
  8005ed:	ff 75 f4             	pushl  -0xc(%ebp)
  8005f0:	ff 75 f0             	pushl  -0x10(%ebp)
  8005f3:	e8 60 26 00 00       	call   802c58 <__udivdi3>
  8005f8:	83 c4 10             	add    $0x10,%esp
  8005fb:	83 ec 04             	sub    $0x4,%esp
  8005fe:	ff 75 20             	pushl  0x20(%ebp)
  800601:	53                   	push   %ebx
  800602:	ff 75 18             	pushl  0x18(%ebp)
  800605:	52                   	push   %edx
  800606:	50                   	push   %eax
  800607:	ff 75 0c             	pushl  0xc(%ebp)
  80060a:	ff 75 08             	pushl  0x8(%ebp)
  80060d:	e8 a1 ff ff ff       	call   8005b3 <printnum>
  800612:	83 c4 20             	add    $0x20,%esp
  800615:	eb 1a                	jmp    800631 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800617:	83 ec 08             	sub    $0x8,%esp
  80061a:	ff 75 0c             	pushl  0xc(%ebp)
  80061d:	ff 75 20             	pushl  0x20(%ebp)
  800620:	8b 45 08             	mov    0x8(%ebp),%eax
  800623:	ff d0                	call   *%eax
  800625:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800628:	ff 4d 1c             	decl   0x1c(%ebp)
  80062b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80062f:	7f e6                	jg     800617 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800631:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800634:	bb 00 00 00 00       	mov    $0x0,%ebx
  800639:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80063c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80063f:	53                   	push   %ebx
  800640:	51                   	push   %ecx
  800641:	52                   	push   %edx
  800642:	50                   	push   %eax
  800643:	e8 20 27 00 00       	call   802d68 <__umoddi3>
  800648:	83 c4 10             	add    $0x10,%esp
  80064b:	05 54 33 80 00       	add    $0x803354,%eax
  800650:	8a 00                	mov    (%eax),%al
  800652:	0f be c0             	movsbl %al,%eax
  800655:	83 ec 08             	sub    $0x8,%esp
  800658:	ff 75 0c             	pushl  0xc(%ebp)
  80065b:	50                   	push   %eax
  80065c:	8b 45 08             	mov    0x8(%ebp),%eax
  80065f:	ff d0                	call   *%eax
  800661:	83 c4 10             	add    $0x10,%esp
}
  800664:	90                   	nop
  800665:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800668:	c9                   	leave  
  800669:	c3                   	ret    

0080066a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80066a:	55                   	push   %ebp
  80066b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80066d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800671:	7e 1c                	jle    80068f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800673:	8b 45 08             	mov    0x8(%ebp),%eax
  800676:	8b 00                	mov    (%eax),%eax
  800678:	8d 50 08             	lea    0x8(%eax),%edx
  80067b:	8b 45 08             	mov    0x8(%ebp),%eax
  80067e:	89 10                	mov    %edx,(%eax)
  800680:	8b 45 08             	mov    0x8(%ebp),%eax
  800683:	8b 00                	mov    (%eax),%eax
  800685:	83 e8 08             	sub    $0x8,%eax
  800688:	8b 50 04             	mov    0x4(%eax),%edx
  80068b:	8b 00                	mov    (%eax),%eax
  80068d:	eb 40                	jmp    8006cf <getuint+0x65>
	else if (lflag)
  80068f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800693:	74 1e                	je     8006b3 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800695:	8b 45 08             	mov    0x8(%ebp),%eax
  800698:	8b 00                	mov    (%eax),%eax
  80069a:	8d 50 04             	lea    0x4(%eax),%edx
  80069d:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a0:	89 10                	mov    %edx,(%eax)
  8006a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a5:	8b 00                	mov    (%eax),%eax
  8006a7:	83 e8 04             	sub    $0x4,%eax
  8006aa:	8b 00                	mov    (%eax),%eax
  8006ac:	ba 00 00 00 00       	mov    $0x0,%edx
  8006b1:	eb 1c                	jmp    8006cf <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8006b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b6:	8b 00                	mov    (%eax),%eax
  8006b8:	8d 50 04             	lea    0x4(%eax),%edx
  8006bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006be:	89 10                	mov    %edx,(%eax)
  8006c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c3:	8b 00                	mov    (%eax),%eax
  8006c5:	83 e8 04             	sub    $0x4,%eax
  8006c8:	8b 00                	mov    (%eax),%eax
  8006ca:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8006cf:	5d                   	pop    %ebp
  8006d0:	c3                   	ret    

008006d1 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8006d1:	55                   	push   %ebp
  8006d2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006d4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006d8:	7e 1c                	jle    8006f6 <getint+0x25>
		return va_arg(*ap, long long);
  8006da:	8b 45 08             	mov    0x8(%ebp),%eax
  8006dd:	8b 00                	mov    (%eax),%eax
  8006df:	8d 50 08             	lea    0x8(%eax),%edx
  8006e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e5:	89 10                	mov    %edx,(%eax)
  8006e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ea:	8b 00                	mov    (%eax),%eax
  8006ec:	83 e8 08             	sub    $0x8,%eax
  8006ef:	8b 50 04             	mov    0x4(%eax),%edx
  8006f2:	8b 00                	mov    (%eax),%eax
  8006f4:	eb 38                	jmp    80072e <getint+0x5d>
	else if (lflag)
  8006f6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006fa:	74 1a                	je     800716 <getint+0x45>
		return va_arg(*ap, long);
  8006fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ff:	8b 00                	mov    (%eax),%eax
  800701:	8d 50 04             	lea    0x4(%eax),%edx
  800704:	8b 45 08             	mov    0x8(%ebp),%eax
  800707:	89 10                	mov    %edx,(%eax)
  800709:	8b 45 08             	mov    0x8(%ebp),%eax
  80070c:	8b 00                	mov    (%eax),%eax
  80070e:	83 e8 04             	sub    $0x4,%eax
  800711:	8b 00                	mov    (%eax),%eax
  800713:	99                   	cltd   
  800714:	eb 18                	jmp    80072e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800716:	8b 45 08             	mov    0x8(%ebp),%eax
  800719:	8b 00                	mov    (%eax),%eax
  80071b:	8d 50 04             	lea    0x4(%eax),%edx
  80071e:	8b 45 08             	mov    0x8(%ebp),%eax
  800721:	89 10                	mov    %edx,(%eax)
  800723:	8b 45 08             	mov    0x8(%ebp),%eax
  800726:	8b 00                	mov    (%eax),%eax
  800728:	83 e8 04             	sub    $0x4,%eax
  80072b:	8b 00                	mov    (%eax),%eax
  80072d:	99                   	cltd   
}
  80072e:	5d                   	pop    %ebp
  80072f:	c3                   	ret    

00800730 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800730:	55                   	push   %ebp
  800731:	89 e5                	mov    %esp,%ebp
  800733:	56                   	push   %esi
  800734:	53                   	push   %ebx
  800735:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800738:	eb 17                	jmp    800751 <vprintfmt+0x21>
			if (ch == '\0')
  80073a:	85 db                	test   %ebx,%ebx
  80073c:	0f 84 c1 03 00 00    	je     800b03 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800742:	83 ec 08             	sub    $0x8,%esp
  800745:	ff 75 0c             	pushl  0xc(%ebp)
  800748:	53                   	push   %ebx
  800749:	8b 45 08             	mov    0x8(%ebp),%eax
  80074c:	ff d0                	call   *%eax
  80074e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800751:	8b 45 10             	mov    0x10(%ebp),%eax
  800754:	8d 50 01             	lea    0x1(%eax),%edx
  800757:	89 55 10             	mov    %edx,0x10(%ebp)
  80075a:	8a 00                	mov    (%eax),%al
  80075c:	0f b6 d8             	movzbl %al,%ebx
  80075f:	83 fb 25             	cmp    $0x25,%ebx
  800762:	75 d6                	jne    80073a <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800764:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800768:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80076f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800776:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80077d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800784:	8b 45 10             	mov    0x10(%ebp),%eax
  800787:	8d 50 01             	lea    0x1(%eax),%edx
  80078a:	89 55 10             	mov    %edx,0x10(%ebp)
  80078d:	8a 00                	mov    (%eax),%al
  80078f:	0f b6 d8             	movzbl %al,%ebx
  800792:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800795:	83 f8 5b             	cmp    $0x5b,%eax
  800798:	0f 87 3d 03 00 00    	ja     800adb <vprintfmt+0x3ab>
  80079e:	8b 04 85 78 33 80 00 	mov    0x803378(,%eax,4),%eax
  8007a5:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8007a7:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8007ab:	eb d7                	jmp    800784 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8007ad:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8007b1:	eb d1                	jmp    800784 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007b3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8007ba:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007bd:	89 d0                	mov    %edx,%eax
  8007bf:	c1 e0 02             	shl    $0x2,%eax
  8007c2:	01 d0                	add    %edx,%eax
  8007c4:	01 c0                	add    %eax,%eax
  8007c6:	01 d8                	add    %ebx,%eax
  8007c8:	83 e8 30             	sub    $0x30,%eax
  8007cb:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8007ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8007d1:	8a 00                	mov    (%eax),%al
  8007d3:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8007d6:	83 fb 2f             	cmp    $0x2f,%ebx
  8007d9:	7e 3e                	jle    800819 <vprintfmt+0xe9>
  8007db:	83 fb 39             	cmp    $0x39,%ebx
  8007de:	7f 39                	jg     800819 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007e0:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8007e3:	eb d5                	jmp    8007ba <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8007e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e8:	83 c0 04             	add    $0x4,%eax
  8007eb:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f1:	83 e8 04             	sub    $0x4,%eax
  8007f4:	8b 00                	mov    (%eax),%eax
  8007f6:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8007f9:	eb 1f                	jmp    80081a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007fb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007ff:	79 83                	jns    800784 <vprintfmt+0x54>
				width = 0;
  800801:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800808:	e9 77 ff ff ff       	jmp    800784 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80080d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800814:	e9 6b ff ff ff       	jmp    800784 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800819:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80081a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80081e:	0f 89 60 ff ff ff    	jns    800784 <vprintfmt+0x54>
				width = precision, precision = -1;
  800824:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800827:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80082a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800831:	e9 4e ff ff ff       	jmp    800784 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800836:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800839:	e9 46 ff ff ff       	jmp    800784 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80083e:	8b 45 14             	mov    0x14(%ebp),%eax
  800841:	83 c0 04             	add    $0x4,%eax
  800844:	89 45 14             	mov    %eax,0x14(%ebp)
  800847:	8b 45 14             	mov    0x14(%ebp),%eax
  80084a:	83 e8 04             	sub    $0x4,%eax
  80084d:	8b 00                	mov    (%eax),%eax
  80084f:	83 ec 08             	sub    $0x8,%esp
  800852:	ff 75 0c             	pushl  0xc(%ebp)
  800855:	50                   	push   %eax
  800856:	8b 45 08             	mov    0x8(%ebp),%eax
  800859:	ff d0                	call   *%eax
  80085b:	83 c4 10             	add    $0x10,%esp
			break;
  80085e:	e9 9b 02 00 00       	jmp    800afe <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800863:	8b 45 14             	mov    0x14(%ebp),%eax
  800866:	83 c0 04             	add    $0x4,%eax
  800869:	89 45 14             	mov    %eax,0x14(%ebp)
  80086c:	8b 45 14             	mov    0x14(%ebp),%eax
  80086f:	83 e8 04             	sub    $0x4,%eax
  800872:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800874:	85 db                	test   %ebx,%ebx
  800876:	79 02                	jns    80087a <vprintfmt+0x14a>
				err = -err;
  800878:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80087a:	83 fb 64             	cmp    $0x64,%ebx
  80087d:	7f 0b                	jg     80088a <vprintfmt+0x15a>
  80087f:	8b 34 9d c0 31 80 00 	mov    0x8031c0(,%ebx,4),%esi
  800886:	85 f6                	test   %esi,%esi
  800888:	75 19                	jne    8008a3 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80088a:	53                   	push   %ebx
  80088b:	68 65 33 80 00       	push   $0x803365
  800890:	ff 75 0c             	pushl  0xc(%ebp)
  800893:	ff 75 08             	pushl  0x8(%ebp)
  800896:	e8 70 02 00 00       	call   800b0b <printfmt>
  80089b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80089e:	e9 5b 02 00 00       	jmp    800afe <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8008a3:	56                   	push   %esi
  8008a4:	68 6e 33 80 00       	push   $0x80336e
  8008a9:	ff 75 0c             	pushl  0xc(%ebp)
  8008ac:	ff 75 08             	pushl  0x8(%ebp)
  8008af:	e8 57 02 00 00       	call   800b0b <printfmt>
  8008b4:	83 c4 10             	add    $0x10,%esp
			break;
  8008b7:	e9 42 02 00 00       	jmp    800afe <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8008bc:	8b 45 14             	mov    0x14(%ebp),%eax
  8008bf:	83 c0 04             	add    $0x4,%eax
  8008c2:	89 45 14             	mov    %eax,0x14(%ebp)
  8008c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c8:	83 e8 04             	sub    $0x4,%eax
  8008cb:	8b 30                	mov    (%eax),%esi
  8008cd:	85 f6                	test   %esi,%esi
  8008cf:	75 05                	jne    8008d6 <vprintfmt+0x1a6>
				p = "(null)";
  8008d1:	be 71 33 80 00       	mov    $0x803371,%esi
			if (width > 0 && padc != '-')
  8008d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008da:	7e 6d                	jle    800949 <vprintfmt+0x219>
  8008dc:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8008e0:	74 67                	je     800949 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8008e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008e5:	83 ec 08             	sub    $0x8,%esp
  8008e8:	50                   	push   %eax
  8008e9:	56                   	push   %esi
  8008ea:	e8 26 05 00 00       	call   800e15 <strnlen>
  8008ef:	83 c4 10             	add    $0x10,%esp
  8008f2:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8008f5:	eb 16                	jmp    80090d <vprintfmt+0x1dd>
					putch(padc, putdat);
  8008f7:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008fb:	83 ec 08             	sub    $0x8,%esp
  8008fe:	ff 75 0c             	pushl  0xc(%ebp)
  800901:	50                   	push   %eax
  800902:	8b 45 08             	mov    0x8(%ebp),%eax
  800905:	ff d0                	call   *%eax
  800907:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80090a:	ff 4d e4             	decl   -0x1c(%ebp)
  80090d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800911:	7f e4                	jg     8008f7 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800913:	eb 34                	jmp    800949 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800915:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800919:	74 1c                	je     800937 <vprintfmt+0x207>
  80091b:	83 fb 1f             	cmp    $0x1f,%ebx
  80091e:	7e 05                	jle    800925 <vprintfmt+0x1f5>
  800920:	83 fb 7e             	cmp    $0x7e,%ebx
  800923:	7e 12                	jle    800937 <vprintfmt+0x207>
					putch('?', putdat);
  800925:	83 ec 08             	sub    $0x8,%esp
  800928:	ff 75 0c             	pushl  0xc(%ebp)
  80092b:	6a 3f                	push   $0x3f
  80092d:	8b 45 08             	mov    0x8(%ebp),%eax
  800930:	ff d0                	call   *%eax
  800932:	83 c4 10             	add    $0x10,%esp
  800935:	eb 0f                	jmp    800946 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800937:	83 ec 08             	sub    $0x8,%esp
  80093a:	ff 75 0c             	pushl  0xc(%ebp)
  80093d:	53                   	push   %ebx
  80093e:	8b 45 08             	mov    0x8(%ebp),%eax
  800941:	ff d0                	call   *%eax
  800943:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800946:	ff 4d e4             	decl   -0x1c(%ebp)
  800949:	89 f0                	mov    %esi,%eax
  80094b:	8d 70 01             	lea    0x1(%eax),%esi
  80094e:	8a 00                	mov    (%eax),%al
  800950:	0f be d8             	movsbl %al,%ebx
  800953:	85 db                	test   %ebx,%ebx
  800955:	74 24                	je     80097b <vprintfmt+0x24b>
  800957:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80095b:	78 b8                	js     800915 <vprintfmt+0x1e5>
  80095d:	ff 4d e0             	decl   -0x20(%ebp)
  800960:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800964:	79 af                	jns    800915 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800966:	eb 13                	jmp    80097b <vprintfmt+0x24b>
				putch(' ', putdat);
  800968:	83 ec 08             	sub    $0x8,%esp
  80096b:	ff 75 0c             	pushl  0xc(%ebp)
  80096e:	6a 20                	push   $0x20
  800970:	8b 45 08             	mov    0x8(%ebp),%eax
  800973:	ff d0                	call   *%eax
  800975:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800978:	ff 4d e4             	decl   -0x1c(%ebp)
  80097b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80097f:	7f e7                	jg     800968 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800981:	e9 78 01 00 00       	jmp    800afe <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800986:	83 ec 08             	sub    $0x8,%esp
  800989:	ff 75 e8             	pushl  -0x18(%ebp)
  80098c:	8d 45 14             	lea    0x14(%ebp),%eax
  80098f:	50                   	push   %eax
  800990:	e8 3c fd ff ff       	call   8006d1 <getint>
  800995:	83 c4 10             	add    $0x10,%esp
  800998:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80099b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80099e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009a4:	85 d2                	test   %edx,%edx
  8009a6:	79 23                	jns    8009cb <vprintfmt+0x29b>
				putch('-', putdat);
  8009a8:	83 ec 08             	sub    $0x8,%esp
  8009ab:	ff 75 0c             	pushl  0xc(%ebp)
  8009ae:	6a 2d                	push   $0x2d
  8009b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b3:	ff d0                	call   *%eax
  8009b5:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8009b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009be:	f7 d8                	neg    %eax
  8009c0:	83 d2 00             	adc    $0x0,%edx
  8009c3:	f7 da                	neg    %edx
  8009c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009c8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8009cb:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009d2:	e9 bc 00 00 00       	jmp    800a93 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8009d7:	83 ec 08             	sub    $0x8,%esp
  8009da:	ff 75 e8             	pushl  -0x18(%ebp)
  8009dd:	8d 45 14             	lea    0x14(%ebp),%eax
  8009e0:	50                   	push   %eax
  8009e1:	e8 84 fc ff ff       	call   80066a <getuint>
  8009e6:	83 c4 10             	add    $0x10,%esp
  8009e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009ec:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8009ef:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009f6:	e9 98 00 00 00       	jmp    800a93 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009fb:	83 ec 08             	sub    $0x8,%esp
  8009fe:	ff 75 0c             	pushl  0xc(%ebp)
  800a01:	6a 58                	push   $0x58
  800a03:	8b 45 08             	mov    0x8(%ebp),%eax
  800a06:	ff d0                	call   *%eax
  800a08:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a0b:	83 ec 08             	sub    $0x8,%esp
  800a0e:	ff 75 0c             	pushl  0xc(%ebp)
  800a11:	6a 58                	push   $0x58
  800a13:	8b 45 08             	mov    0x8(%ebp),%eax
  800a16:	ff d0                	call   *%eax
  800a18:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a1b:	83 ec 08             	sub    $0x8,%esp
  800a1e:	ff 75 0c             	pushl  0xc(%ebp)
  800a21:	6a 58                	push   $0x58
  800a23:	8b 45 08             	mov    0x8(%ebp),%eax
  800a26:	ff d0                	call   *%eax
  800a28:	83 c4 10             	add    $0x10,%esp
			break;
  800a2b:	e9 ce 00 00 00       	jmp    800afe <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800a30:	83 ec 08             	sub    $0x8,%esp
  800a33:	ff 75 0c             	pushl  0xc(%ebp)
  800a36:	6a 30                	push   $0x30
  800a38:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3b:	ff d0                	call   *%eax
  800a3d:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800a40:	83 ec 08             	sub    $0x8,%esp
  800a43:	ff 75 0c             	pushl  0xc(%ebp)
  800a46:	6a 78                	push   $0x78
  800a48:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4b:	ff d0                	call   *%eax
  800a4d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800a50:	8b 45 14             	mov    0x14(%ebp),%eax
  800a53:	83 c0 04             	add    $0x4,%eax
  800a56:	89 45 14             	mov    %eax,0x14(%ebp)
  800a59:	8b 45 14             	mov    0x14(%ebp),%eax
  800a5c:	83 e8 04             	sub    $0x4,%eax
  800a5f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a64:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a6b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a72:	eb 1f                	jmp    800a93 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a74:	83 ec 08             	sub    $0x8,%esp
  800a77:	ff 75 e8             	pushl  -0x18(%ebp)
  800a7a:	8d 45 14             	lea    0x14(%ebp),%eax
  800a7d:	50                   	push   %eax
  800a7e:	e8 e7 fb ff ff       	call   80066a <getuint>
  800a83:	83 c4 10             	add    $0x10,%esp
  800a86:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a89:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a8c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a93:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a97:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a9a:	83 ec 04             	sub    $0x4,%esp
  800a9d:	52                   	push   %edx
  800a9e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800aa1:	50                   	push   %eax
  800aa2:	ff 75 f4             	pushl  -0xc(%ebp)
  800aa5:	ff 75 f0             	pushl  -0x10(%ebp)
  800aa8:	ff 75 0c             	pushl  0xc(%ebp)
  800aab:	ff 75 08             	pushl  0x8(%ebp)
  800aae:	e8 00 fb ff ff       	call   8005b3 <printnum>
  800ab3:	83 c4 20             	add    $0x20,%esp
			break;
  800ab6:	eb 46                	jmp    800afe <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ab8:	83 ec 08             	sub    $0x8,%esp
  800abb:	ff 75 0c             	pushl  0xc(%ebp)
  800abe:	53                   	push   %ebx
  800abf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac2:	ff d0                	call   *%eax
  800ac4:	83 c4 10             	add    $0x10,%esp
			break;
  800ac7:	eb 35                	jmp    800afe <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800ac9:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800ad0:	eb 2c                	jmp    800afe <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ad2:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800ad9:	eb 23                	jmp    800afe <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800adb:	83 ec 08             	sub    $0x8,%esp
  800ade:	ff 75 0c             	pushl  0xc(%ebp)
  800ae1:	6a 25                	push   $0x25
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	ff d0                	call   *%eax
  800ae8:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800aeb:	ff 4d 10             	decl   0x10(%ebp)
  800aee:	eb 03                	jmp    800af3 <vprintfmt+0x3c3>
  800af0:	ff 4d 10             	decl   0x10(%ebp)
  800af3:	8b 45 10             	mov    0x10(%ebp),%eax
  800af6:	48                   	dec    %eax
  800af7:	8a 00                	mov    (%eax),%al
  800af9:	3c 25                	cmp    $0x25,%al
  800afb:	75 f3                	jne    800af0 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800afd:	90                   	nop
		}
	}
  800afe:	e9 35 fc ff ff       	jmp    800738 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800b03:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800b04:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800b07:	5b                   	pop    %ebx
  800b08:	5e                   	pop    %esi
  800b09:	5d                   	pop    %ebp
  800b0a:	c3                   	ret    

00800b0b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800b0b:	55                   	push   %ebp
  800b0c:	89 e5                	mov    %esp,%ebp
  800b0e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800b11:	8d 45 10             	lea    0x10(%ebp),%eax
  800b14:	83 c0 04             	add    $0x4,%eax
  800b17:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800b1a:	8b 45 10             	mov    0x10(%ebp),%eax
  800b1d:	ff 75 f4             	pushl  -0xc(%ebp)
  800b20:	50                   	push   %eax
  800b21:	ff 75 0c             	pushl  0xc(%ebp)
  800b24:	ff 75 08             	pushl  0x8(%ebp)
  800b27:	e8 04 fc ff ff       	call   800730 <vprintfmt>
  800b2c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800b2f:	90                   	nop
  800b30:	c9                   	leave  
  800b31:	c3                   	ret    

00800b32 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800b32:	55                   	push   %ebp
  800b33:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800b35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b38:	8b 40 08             	mov    0x8(%eax),%eax
  800b3b:	8d 50 01             	lea    0x1(%eax),%edx
  800b3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b41:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800b44:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b47:	8b 10                	mov    (%eax),%edx
  800b49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b4c:	8b 40 04             	mov    0x4(%eax),%eax
  800b4f:	39 c2                	cmp    %eax,%edx
  800b51:	73 12                	jae    800b65 <sprintputch+0x33>
		*b->buf++ = ch;
  800b53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b56:	8b 00                	mov    (%eax),%eax
  800b58:	8d 48 01             	lea    0x1(%eax),%ecx
  800b5b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b5e:	89 0a                	mov    %ecx,(%edx)
  800b60:	8b 55 08             	mov    0x8(%ebp),%edx
  800b63:	88 10                	mov    %dl,(%eax)
}
  800b65:	90                   	nop
  800b66:	5d                   	pop    %ebp
  800b67:	c3                   	ret    

00800b68 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b68:	55                   	push   %ebp
  800b69:	89 e5                	mov    %esp,%ebp
  800b6b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b71:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b74:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b77:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7d:	01 d0                	add    %edx,%eax
  800b7f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b82:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b89:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b8d:	74 06                	je     800b95 <vsnprintf+0x2d>
  800b8f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b93:	7f 07                	jg     800b9c <vsnprintf+0x34>
		return -E_INVAL;
  800b95:	b8 03 00 00 00       	mov    $0x3,%eax
  800b9a:	eb 20                	jmp    800bbc <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b9c:	ff 75 14             	pushl  0x14(%ebp)
  800b9f:	ff 75 10             	pushl  0x10(%ebp)
  800ba2:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ba5:	50                   	push   %eax
  800ba6:	68 32 0b 80 00       	push   $0x800b32
  800bab:	e8 80 fb ff ff       	call   800730 <vprintfmt>
  800bb0:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800bb3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bb6:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800bb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800bbc:	c9                   	leave  
  800bbd:	c3                   	ret    

00800bbe <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800bbe:	55                   	push   %ebp
  800bbf:	89 e5                	mov    %esp,%ebp
  800bc1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800bc4:	8d 45 10             	lea    0x10(%ebp),%eax
  800bc7:	83 c0 04             	add    $0x4,%eax
  800bca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800bcd:	8b 45 10             	mov    0x10(%ebp),%eax
  800bd0:	ff 75 f4             	pushl  -0xc(%ebp)
  800bd3:	50                   	push   %eax
  800bd4:	ff 75 0c             	pushl  0xc(%ebp)
  800bd7:	ff 75 08             	pushl  0x8(%ebp)
  800bda:	e8 89 ff ff ff       	call   800b68 <vsnprintf>
  800bdf:	83 c4 10             	add    $0x10,%esp
  800be2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800be5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800be8:	c9                   	leave  
  800be9:	c3                   	ret    

00800bea <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800bea:	55                   	push   %ebp
  800beb:	89 e5                	mov    %esp,%ebp
  800bed:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800bf0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800bf4:	74 13                	je     800c09 <readline+0x1f>
		cprintf("%s", prompt);
  800bf6:	83 ec 08             	sub    $0x8,%esp
  800bf9:	ff 75 08             	pushl  0x8(%ebp)
  800bfc:	68 e8 34 80 00       	push   $0x8034e8
  800c01:	e8 0b f9 ff ff       	call   800511 <cprintf>
  800c06:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800c09:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800c10:	83 ec 0c             	sub    $0xc,%esp
  800c13:	6a 00                	push   $0x0
  800c15:	e8 43 1e 00 00       	call   802a5d <iscons>
  800c1a:	83 c4 10             	add    $0x10,%esp
  800c1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800c20:	e8 1f 1e 00 00       	call   802a44 <getchar>
  800c25:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800c28:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c2c:	79 22                	jns    800c50 <readline+0x66>
			if (c != -E_EOF)
  800c2e:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c32:	0f 84 ad 00 00 00    	je     800ce5 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800c38:	83 ec 08             	sub    $0x8,%esp
  800c3b:	ff 75 ec             	pushl  -0x14(%ebp)
  800c3e:	68 eb 34 80 00       	push   $0x8034eb
  800c43:	e8 c9 f8 ff ff       	call   800511 <cprintf>
  800c48:	83 c4 10             	add    $0x10,%esp
			break;
  800c4b:	e9 95 00 00 00       	jmp    800ce5 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800c50:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c54:	7e 34                	jle    800c8a <readline+0xa0>
  800c56:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c5d:	7f 2b                	jg     800c8a <readline+0xa0>
			if (echoing)
  800c5f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c63:	74 0e                	je     800c73 <readline+0x89>
				cputchar(c);
  800c65:	83 ec 0c             	sub    $0xc,%esp
  800c68:	ff 75 ec             	pushl  -0x14(%ebp)
  800c6b:	e8 b5 1d 00 00       	call   802a25 <cputchar>
  800c70:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c73:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c76:	8d 50 01             	lea    0x1(%eax),%edx
  800c79:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c7c:	89 c2                	mov    %eax,%edx
  800c7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c81:	01 d0                	add    %edx,%eax
  800c83:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c86:	88 10                	mov    %dl,(%eax)
  800c88:	eb 56                	jmp    800ce0 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c8a:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c8e:	75 1f                	jne    800caf <readline+0xc5>
  800c90:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c94:	7e 19                	jle    800caf <readline+0xc5>
			if (echoing)
  800c96:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c9a:	74 0e                	je     800caa <readline+0xc0>
				cputchar(c);
  800c9c:	83 ec 0c             	sub    $0xc,%esp
  800c9f:	ff 75 ec             	pushl  -0x14(%ebp)
  800ca2:	e8 7e 1d 00 00       	call   802a25 <cputchar>
  800ca7:	83 c4 10             	add    $0x10,%esp

			i--;
  800caa:	ff 4d f4             	decl   -0xc(%ebp)
  800cad:	eb 31                	jmp    800ce0 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800caf:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cb3:	74 0a                	je     800cbf <readline+0xd5>
  800cb5:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800cb9:	0f 85 61 ff ff ff    	jne    800c20 <readline+0x36>
			if (echoing)
  800cbf:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cc3:	74 0e                	je     800cd3 <readline+0xe9>
				cputchar(c);
  800cc5:	83 ec 0c             	sub    $0xc,%esp
  800cc8:	ff 75 ec             	pushl  -0x14(%ebp)
  800ccb:	e8 55 1d 00 00       	call   802a25 <cputchar>
  800cd0:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800cd3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd9:	01 d0                	add    %edx,%eax
  800cdb:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800cde:	eb 06                	jmp    800ce6 <readline+0xfc>
		}
	}
  800ce0:	e9 3b ff ff ff       	jmp    800c20 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800ce5:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800ce6:	90                   	nop
  800ce7:	c9                   	leave  
  800ce8:	c3                   	ret    

00800ce9 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800ce9:	55                   	push   %ebp
  800cea:	89 e5                	mov    %esp,%ebp
  800cec:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800cef:	e8 02 11 00 00       	call   801df6 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cf4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cf8:	74 13                	je     800d0d <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cfa:	83 ec 08             	sub    $0x8,%esp
  800cfd:	ff 75 08             	pushl  0x8(%ebp)
  800d00:	68 e8 34 80 00       	push   $0x8034e8
  800d05:	e8 07 f8 ff ff       	call   800511 <cprintf>
  800d0a:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800d0d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800d14:	83 ec 0c             	sub    $0xc,%esp
  800d17:	6a 00                	push   $0x0
  800d19:	e8 3f 1d 00 00       	call   802a5d <iscons>
  800d1e:	83 c4 10             	add    $0x10,%esp
  800d21:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800d24:	e8 1b 1d 00 00       	call   802a44 <getchar>
  800d29:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800d2c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800d30:	79 22                	jns    800d54 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800d32:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800d36:	0f 84 ad 00 00 00    	je     800de9 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800d3c:	83 ec 08             	sub    $0x8,%esp
  800d3f:	ff 75 ec             	pushl  -0x14(%ebp)
  800d42:	68 eb 34 80 00       	push   $0x8034eb
  800d47:	e8 c5 f7 ff ff       	call   800511 <cprintf>
  800d4c:	83 c4 10             	add    $0x10,%esp
				break;
  800d4f:	e9 95 00 00 00       	jmp    800de9 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800d54:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800d58:	7e 34                	jle    800d8e <atomic_readline+0xa5>
  800d5a:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d61:	7f 2b                	jg     800d8e <atomic_readline+0xa5>
				if (echoing)
  800d63:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d67:	74 0e                	je     800d77 <atomic_readline+0x8e>
					cputchar(c);
  800d69:	83 ec 0c             	sub    $0xc,%esp
  800d6c:	ff 75 ec             	pushl  -0x14(%ebp)
  800d6f:	e8 b1 1c 00 00       	call   802a25 <cputchar>
  800d74:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d77:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d7a:	8d 50 01             	lea    0x1(%eax),%edx
  800d7d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d80:	89 c2                	mov    %eax,%edx
  800d82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d85:	01 d0                	add    %edx,%eax
  800d87:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d8a:	88 10                	mov    %dl,(%eax)
  800d8c:	eb 56                	jmp    800de4 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d8e:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d92:	75 1f                	jne    800db3 <atomic_readline+0xca>
  800d94:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d98:	7e 19                	jle    800db3 <atomic_readline+0xca>
				if (echoing)
  800d9a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d9e:	74 0e                	je     800dae <atomic_readline+0xc5>
					cputchar(c);
  800da0:	83 ec 0c             	sub    $0xc,%esp
  800da3:	ff 75 ec             	pushl  -0x14(%ebp)
  800da6:	e8 7a 1c 00 00       	call   802a25 <cputchar>
  800dab:	83 c4 10             	add    $0x10,%esp
				i--;
  800dae:	ff 4d f4             	decl   -0xc(%ebp)
  800db1:	eb 31                	jmp    800de4 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800db3:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800db7:	74 0a                	je     800dc3 <atomic_readline+0xda>
  800db9:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800dbd:	0f 85 61 ff ff ff    	jne    800d24 <atomic_readline+0x3b>
				if (echoing)
  800dc3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800dc7:	74 0e                	je     800dd7 <atomic_readline+0xee>
					cputchar(c);
  800dc9:	83 ec 0c             	sub    $0xc,%esp
  800dcc:	ff 75 ec             	pushl  -0x14(%ebp)
  800dcf:	e8 51 1c 00 00       	call   802a25 <cputchar>
  800dd4:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800dd7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddd:	01 d0                	add    %edx,%eax
  800ddf:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800de2:	eb 06                	jmp    800dea <atomic_readline+0x101>
			}
		}
  800de4:	e9 3b ff ff ff       	jmp    800d24 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800de9:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800dea:	e8 21 10 00 00       	call   801e10 <sys_unlock_cons>
}
  800def:	90                   	nop
  800df0:	c9                   	leave  
  800df1:	c3                   	ret    

00800df2 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800df2:	55                   	push   %ebp
  800df3:	89 e5                	mov    %esp,%ebp
  800df5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800df8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dff:	eb 06                	jmp    800e07 <strlen+0x15>
		n++;
  800e01:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e04:	ff 45 08             	incl   0x8(%ebp)
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	8a 00                	mov    (%eax),%al
  800e0c:	84 c0                	test   %al,%al
  800e0e:	75 f1                	jne    800e01 <strlen+0xf>
		n++;
	return n;
  800e10:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e13:	c9                   	leave  
  800e14:	c3                   	ret    

00800e15 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e15:	55                   	push   %ebp
  800e16:	89 e5                	mov    %esp,%ebp
  800e18:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e1b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e22:	eb 09                	jmp    800e2d <strnlen+0x18>
		n++;
  800e24:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e27:	ff 45 08             	incl   0x8(%ebp)
  800e2a:	ff 4d 0c             	decl   0xc(%ebp)
  800e2d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e31:	74 09                	je     800e3c <strnlen+0x27>
  800e33:	8b 45 08             	mov    0x8(%ebp),%eax
  800e36:	8a 00                	mov    (%eax),%al
  800e38:	84 c0                	test   %al,%al
  800e3a:	75 e8                	jne    800e24 <strnlen+0xf>
		n++;
	return n;
  800e3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e3f:	c9                   	leave  
  800e40:	c3                   	ret    

00800e41 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e41:	55                   	push   %ebp
  800e42:	89 e5                	mov    %esp,%ebp
  800e44:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e47:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e4d:	90                   	nop
  800e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e51:	8d 50 01             	lea    0x1(%eax),%edx
  800e54:	89 55 08             	mov    %edx,0x8(%ebp)
  800e57:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e5a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e5d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e60:	8a 12                	mov    (%edx),%dl
  800e62:	88 10                	mov    %dl,(%eax)
  800e64:	8a 00                	mov    (%eax),%al
  800e66:	84 c0                	test   %al,%al
  800e68:	75 e4                	jne    800e4e <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e6d:	c9                   	leave  
  800e6e:	c3                   	ret    

00800e6f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e6f:	55                   	push   %ebp
  800e70:	89 e5                	mov    %esp,%ebp
  800e72:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e75:	8b 45 08             	mov    0x8(%ebp),%eax
  800e78:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e7b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e82:	eb 1f                	jmp    800ea3 <strncpy+0x34>
		*dst++ = *src;
  800e84:	8b 45 08             	mov    0x8(%ebp),%eax
  800e87:	8d 50 01             	lea    0x1(%eax),%edx
  800e8a:	89 55 08             	mov    %edx,0x8(%ebp)
  800e8d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e90:	8a 12                	mov    (%edx),%dl
  800e92:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e97:	8a 00                	mov    (%eax),%al
  800e99:	84 c0                	test   %al,%al
  800e9b:	74 03                	je     800ea0 <strncpy+0x31>
			src++;
  800e9d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ea0:	ff 45 fc             	incl   -0x4(%ebp)
  800ea3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ea6:	3b 45 10             	cmp    0x10(%ebp),%eax
  800ea9:	72 d9                	jb     800e84 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800eab:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800eae:	c9                   	leave  
  800eaf:	c3                   	ret    

00800eb0 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800eb0:	55                   	push   %ebp
  800eb1:	89 e5                	mov    %esp,%ebp
  800eb3:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ebc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec0:	74 30                	je     800ef2 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ec2:	eb 16                	jmp    800eda <strlcpy+0x2a>
			*dst++ = *src++;
  800ec4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec7:	8d 50 01             	lea    0x1(%eax),%edx
  800eca:	89 55 08             	mov    %edx,0x8(%ebp)
  800ecd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ed0:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ed6:	8a 12                	mov    (%edx),%dl
  800ed8:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800eda:	ff 4d 10             	decl   0x10(%ebp)
  800edd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee1:	74 09                	je     800eec <strlcpy+0x3c>
  800ee3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee6:	8a 00                	mov    (%eax),%al
  800ee8:	84 c0                	test   %al,%al
  800eea:	75 d8                	jne    800ec4 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ef2:	8b 55 08             	mov    0x8(%ebp),%edx
  800ef5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ef8:	29 c2                	sub    %eax,%edx
  800efa:	89 d0                	mov    %edx,%eax
}
  800efc:	c9                   	leave  
  800efd:	c3                   	ret    

00800efe <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800efe:	55                   	push   %ebp
  800eff:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f01:	eb 06                	jmp    800f09 <strcmp+0xb>
		p++, q++;
  800f03:	ff 45 08             	incl   0x8(%ebp)
  800f06:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	8a 00                	mov    (%eax),%al
  800f0e:	84 c0                	test   %al,%al
  800f10:	74 0e                	je     800f20 <strcmp+0x22>
  800f12:	8b 45 08             	mov    0x8(%ebp),%eax
  800f15:	8a 10                	mov    (%eax),%dl
  800f17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1a:	8a 00                	mov    (%eax),%al
  800f1c:	38 c2                	cmp    %al,%dl
  800f1e:	74 e3                	je     800f03 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f20:	8b 45 08             	mov    0x8(%ebp),%eax
  800f23:	8a 00                	mov    (%eax),%al
  800f25:	0f b6 d0             	movzbl %al,%edx
  800f28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2b:	8a 00                	mov    (%eax),%al
  800f2d:	0f b6 c0             	movzbl %al,%eax
  800f30:	29 c2                	sub    %eax,%edx
  800f32:	89 d0                	mov    %edx,%eax
}
  800f34:	5d                   	pop    %ebp
  800f35:	c3                   	ret    

00800f36 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f36:	55                   	push   %ebp
  800f37:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f39:	eb 09                	jmp    800f44 <strncmp+0xe>
		n--, p++, q++;
  800f3b:	ff 4d 10             	decl   0x10(%ebp)
  800f3e:	ff 45 08             	incl   0x8(%ebp)
  800f41:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f44:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f48:	74 17                	je     800f61 <strncmp+0x2b>
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	84 c0                	test   %al,%al
  800f51:	74 0e                	je     800f61 <strncmp+0x2b>
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	8a 10                	mov    (%eax),%dl
  800f58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5b:	8a 00                	mov    (%eax),%al
  800f5d:	38 c2                	cmp    %al,%dl
  800f5f:	74 da                	je     800f3b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f61:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f65:	75 07                	jne    800f6e <strncmp+0x38>
		return 0;
  800f67:	b8 00 00 00 00       	mov    $0x0,%eax
  800f6c:	eb 14                	jmp    800f82 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	8a 00                	mov    (%eax),%al
  800f73:	0f b6 d0             	movzbl %al,%edx
  800f76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f79:	8a 00                	mov    (%eax),%al
  800f7b:	0f b6 c0             	movzbl %al,%eax
  800f7e:	29 c2                	sub    %eax,%edx
  800f80:	89 d0                	mov    %edx,%eax
}
  800f82:	5d                   	pop    %ebp
  800f83:	c3                   	ret    

00800f84 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f84:	55                   	push   %ebp
  800f85:	89 e5                	mov    %esp,%ebp
  800f87:	83 ec 04             	sub    $0x4,%esp
  800f8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f8d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f90:	eb 12                	jmp    800fa4 <strchr+0x20>
		if (*s == c)
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	8a 00                	mov    (%eax),%al
  800f97:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f9a:	75 05                	jne    800fa1 <strchr+0x1d>
			return (char *) s;
  800f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9f:	eb 11                	jmp    800fb2 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800fa1:	ff 45 08             	incl   0x8(%ebp)
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa7:	8a 00                	mov    (%eax),%al
  800fa9:	84 c0                	test   %al,%al
  800fab:	75 e5                	jne    800f92 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800fad:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800fb2:	c9                   	leave  
  800fb3:	c3                   	ret    

00800fb4 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800fb4:	55                   	push   %ebp
  800fb5:	89 e5                	mov    %esp,%ebp
  800fb7:	83 ec 04             	sub    $0x4,%esp
  800fba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fbd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fc0:	eb 0d                	jmp    800fcf <strfind+0x1b>
		if (*s == c)
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	8a 00                	mov    (%eax),%al
  800fc7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fca:	74 0e                	je     800fda <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fcc:	ff 45 08             	incl   0x8(%ebp)
  800fcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd2:	8a 00                	mov    (%eax),%al
  800fd4:	84 c0                	test   %al,%al
  800fd6:	75 ea                	jne    800fc2 <strfind+0xe>
  800fd8:	eb 01                	jmp    800fdb <strfind+0x27>
		if (*s == c)
			break;
  800fda:	90                   	nop
	return (char *) s;
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fde:	c9                   	leave  
  800fdf:	c3                   	ret    

00800fe0 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fe0:	55                   	push   %ebp
  800fe1:	89 e5                	mov    %esp,%ebp
  800fe3:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fec:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff0:	76 63                	jbe    801055 <memset+0x75>
		uint64 data_block = c;
  800ff2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff5:	99                   	cltd   
  800ff6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ff9:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ffc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801002:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801006:	c1 e0 08             	shl    $0x8,%eax
  801009:	09 45 f0             	or     %eax,-0x10(%ebp)
  80100c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80100f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801012:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801015:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801019:	c1 e0 10             	shl    $0x10,%eax
  80101c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80101f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801022:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801025:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801028:	89 c2                	mov    %eax,%edx
  80102a:	b8 00 00 00 00       	mov    $0x0,%eax
  80102f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801032:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801035:	eb 18                	jmp    80104f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801037:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80103a:	8d 41 08             	lea    0x8(%ecx),%eax
  80103d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801040:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801043:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801046:	89 01                	mov    %eax,(%ecx)
  801048:	89 51 04             	mov    %edx,0x4(%ecx)
  80104b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80104f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801053:	77 e2                	ja     801037 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801055:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801059:	74 23                	je     80107e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80105b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80105e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801061:	eb 0e                	jmp    801071 <memset+0x91>
			*p8++ = (uint8)c;
  801063:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801066:	8d 50 01             	lea    0x1(%eax),%edx
  801069:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80106c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80106f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801071:	8b 45 10             	mov    0x10(%ebp),%eax
  801074:	8d 50 ff             	lea    -0x1(%eax),%edx
  801077:	89 55 10             	mov    %edx,0x10(%ebp)
  80107a:	85 c0                	test   %eax,%eax
  80107c:	75 e5                	jne    801063 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80107e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801081:	c9                   	leave  
  801082:	c3                   	ret    

00801083 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801083:	55                   	push   %ebp
  801084:	89 e5                	mov    %esp,%ebp
  801086:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801089:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80108f:	8b 45 08             	mov    0x8(%ebp),%eax
  801092:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801095:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801099:	76 24                	jbe    8010bf <memcpy+0x3c>
		while(n >= 8){
  80109b:	eb 1c                	jmp    8010b9 <memcpy+0x36>
			*d64 = *s64;
  80109d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a0:	8b 50 04             	mov    0x4(%eax),%edx
  8010a3:	8b 00                	mov    (%eax),%eax
  8010a5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8010a8:	89 01                	mov    %eax,(%ecx)
  8010aa:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8010ad:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8010b1:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8010b5:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8010b9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010bd:	77 de                	ja     80109d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010bf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010c3:	74 31                	je     8010f6 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010d1:	eb 16                	jmp    8010e9 <memcpy+0x66>
			*d8++ = *s8++;
  8010d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d6:	8d 50 01             	lea    0x1(%eax),%edx
  8010d9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010dc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010df:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010e2:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010e5:	8a 12                	mov    (%edx),%dl
  8010e7:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ec:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ef:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f2:	85 c0                	test   %eax,%eax
  8010f4:	75 dd                	jne    8010d3 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010f9:	c9                   	leave  
  8010fa:	c3                   	ret    

008010fb <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010fb:	55                   	push   %ebp
  8010fc:	89 e5                	mov    %esp,%ebp
  8010fe:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801101:	8b 45 0c             	mov    0xc(%ebp),%eax
  801104:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801107:	8b 45 08             	mov    0x8(%ebp),%eax
  80110a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80110d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801110:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801113:	73 50                	jae    801165 <memmove+0x6a>
  801115:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801118:	8b 45 10             	mov    0x10(%ebp),%eax
  80111b:	01 d0                	add    %edx,%eax
  80111d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801120:	76 43                	jbe    801165 <memmove+0x6a>
		s += n;
  801122:	8b 45 10             	mov    0x10(%ebp),%eax
  801125:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801128:	8b 45 10             	mov    0x10(%ebp),%eax
  80112b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80112e:	eb 10                	jmp    801140 <memmove+0x45>
			*--d = *--s;
  801130:	ff 4d f8             	decl   -0x8(%ebp)
  801133:	ff 4d fc             	decl   -0x4(%ebp)
  801136:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801139:	8a 10                	mov    (%eax),%dl
  80113b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801140:	8b 45 10             	mov    0x10(%ebp),%eax
  801143:	8d 50 ff             	lea    -0x1(%eax),%edx
  801146:	89 55 10             	mov    %edx,0x10(%ebp)
  801149:	85 c0                	test   %eax,%eax
  80114b:	75 e3                	jne    801130 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80114d:	eb 23                	jmp    801172 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80114f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801152:	8d 50 01             	lea    0x1(%eax),%edx
  801155:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801158:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80115b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80115e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801161:	8a 12                	mov    (%edx),%dl
  801163:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801165:	8b 45 10             	mov    0x10(%ebp),%eax
  801168:	8d 50 ff             	lea    -0x1(%eax),%edx
  80116b:	89 55 10             	mov    %edx,0x10(%ebp)
  80116e:	85 c0                	test   %eax,%eax
  801170:	75 dd                	jne    80114f <memmove+0x54>
			*d++ = *s++;

	return dst;
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801175:	c9                   	leave  
  801176:	c3                   	ret    

00801177 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801177:	55                   	push   %ebp
  801178:	89 e5                	mov    %esp,%ebp
  80117a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801183:	8b 45 0c             	mov    0xc(%ebp),%eax
  801186:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801189:	eb 2a                	jmp    8011b5 <memcmp+0x3e>
		if (*s1 != *s2)
  80118b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80118e:	8a 10                	mov    (%eax),%dl
  801190:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801193:	8a 00                	mov    (%eax),%al
  801195:	38 c2                	cmp    %al,%dl
  801197:	74 16                	je     8011af <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801199:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119c:	8a 00                	mov    (%eax),%al
  80119e:	0f b6 d0             	movzbl %al,%edx
  8011a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a4:	8a 00                	mov    (%eax),%al
  8011a6:	0f b6 c0             	movzbl %al,%eax
  8011a9:	29 c2                	sub    %eax,%edx
  8011ab:	89 d0                	mov    %edx,%eax
  8011ad:	eb 18                	jmp    8011c7 <memcmp+0x50>
		s1++, s2++;
  8011af:	ff 45 fc             	incl   -0x4(%ebp)
  8011b2:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8011b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011bb:	89 55 10             	mov    %edx,0x10(%ebp)
  8011be:	85 c0                	test   %eax,%eax
  8011c0:	75 c9                	jne    80118b <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011c2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011c7:	c9                   	leave  
  8011c8:	c3                   	ret    

008011c9 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011c9:	55                   	push   %ebp
  8011ca:	89 e5                	mov    %esp,%ebp
  8011cc:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8011d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d5:	01 d0                	add    %edx,%eax
  8011d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011da:	eb 15                	jmp    8011f1 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	0f b6 d0             	movzbl %al,%edx
  8011e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011e7:	0f b6 c0             	movzbl %al,%eax
  8011ea:	39 c2                	cmp    %eax,%edx
  8011ec:	74 0d                	je     8011fb <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011ee:	ff 45 08             	incl   0x8(%ebp)
  8011f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011f7:	72 e3                	jb     8011dc <memfind+0x13>
  8011f9:	eb 01                	jmp    8011fc <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011fb:	90                   	nop
	return (void *) s;
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011ff:	c9                   	leave  
  801200:	c3                   	ret    

00801201 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801201:	55                   	push   %ebp
  801202:	89 e5                	mov    %esp,%ebp
  801204:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801207:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80120e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801215:	eb 03                	jmp    80121a <strtol+0x19>
		s++;
  801217:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	3c 20                	cmp    $0x20,%al
  801221:	74 f4                	je     801217 <strtol+0x16>
  801223:	8b 45 08             	mov    0x8(%ebp),%eax
  801226:	8a 00                	mov    (%eax),%al
  801228:	3c 09                	cmp    $0x9,%al
  80122a:	74 eb                	je     801217 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80122c:	8b 45 08             	mov    0x8(%ebp),%eax
  80122f:	8a 00                	mov    (%eax),%al
  801231:	3c 2b                	cmp    $0x2b,%al
  801233:	75 05                	jne    80123a <strtol+0x39>
		s++;
  801235:	ff 45 08             	incl   0x8(%ebp)
  801238:	eb 13                	jmp    80124d <strtol+0x4c>
	else if (*s == '-')
  80123a:	8b 45 08             	mov    0x8(%ebp),%eax
  80123d:	8a 00                	mov    (%eax),%al
  80123f:	3c 2d                	cmp    $0x2d,%al
  801241:	75 0a                	jne    80124d <strtol+0x4c>
		s++, neg = 1;
  801243:	ff 45 08             	incl   0x8(%ebp)
  801246:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80124d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801251:	74 06                	je     801259 <strtol+0x58>
  801253:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801257:	75 20                	jne    801279 <strtol+0x78>
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	8a 00                	mov    (%eax),%al
  80125e:	3c 30                	cmp    $0x30,%al
  801260:	75 17                	jne    801279 <strtol+0x78>
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	40                   	inc    %eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	3c 78                	cmp    $0x78,%al
  80126a:	75 0d                	jne    801279 <strtol+0x78>
		s += 2, base = 16;
  80126c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801270:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801277:	eb 28                	jmp    8012a1 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801279:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80127d:	75 15                	jne    801294 <strtol+0x93>
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
  801282:	8a 00                	mov    (%eax),%al
  801284:	3c 30                	cmp    $0x30,%al
  801286:	75 0c                	jne    801294 <strtol+0x93>
		s++, base = 8;
  801288:	ff 45 08             	incl   0x8(%ebp)
  80128b:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801292:	eb 0d                	jmp    8012a1 <strtol+0xa0>
	else if (base == 0)
  801294:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801298:	75 07                	jne    8012a1 <strtol+0xa0>
		base = 10;
  80129a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a4:	8a 00                	mov    (%eax),%al
  8012a6:	3c 2f                	cmp    $0x2f,%al
  8012a8:	7e 19                	jle    8012c3 <strtol+0xc2>
  8012aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ad:	8a 00                	mov    (%eax),%al
  8012af:	3c 39                	cmp    $0x39,%al
  8012b1:	7f 10                	jg     8012c3 <strtol+0xc2>
			dig = *s - '0';
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	8a 00                	mov    (%eax),%al
  8012b8:	0f be c0             	movsbl %al,%eax
  8012bb:	83 e8 30             	sub    $0x30,%eax
  8012be:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c1:	eb 42                	jmp    801305 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c6:	8a 00                	mov    (%eax),%al
  8012c8:	3c 60                	cmp    $0x60,%al
  8012ca:	7e 19                	jle    8012e5 <strtol+0xe4>
  8012cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cf:	8a 00                	mov    (%eax),%al
  8012d1:	3c 7a                	cmp    $0x7a,%al
  8012d3:	7f 10                	jg     8012e5 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d8:	8a 00                	mov    (%eax),%al
  8012da:	0f be c0             	movsbl %al,%eax
  8012dd:	83 e8 57             	sub    $0x57,%eax
  8012e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012e3:	eb 20                	jmp    801305 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e8:	8a 00                	mov    (%eax),%al
  8012ea:	3c 40                	cmp    $0x40,%al
  8012ec:	7e 39                	jle    801327 <strtol+0x126>
  8012ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f1:	8a 00                	mov    (%eax),%al
  8012f3:	3c 5a                	cmp    $0x5a,%al
  8012f5:	7f 30                	jg     801327 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fa:	8a 00                	mov    (%eax),%al
  8012fc:	0f be c0             	movsbl %al,%eax
  8012ff:	83 e8 37             	sub    $0x37,%eax
  801302:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801305:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801308:	3b 45 10             	cmp    0x10(%ebp),%eax
  80130b:	7d 19                	jge    801326 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80130d:	ff 45 08             	incl   0x8(%ebp)
  801310:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801313:	0f af 45 10          	imul   0x10(%ebp),%eax
  801317:	89 c2                	mov    %eax,%edx
  801319:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80131c:	01 d0                	add    %edx,%eax
  80131e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801321:	e9 7b ff ff ff       	jmp    8012a1 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801326:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801327:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80132b:	74 08                	je     801335 <strtol+0x134>
		*endptr = (char *) s;
  80132d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801330:	8b 55 08             	mov    0x8(%ebp),%edx
  801333:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801335:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801339:	74 07                	je     801342 <strtol+0x141>
  80133b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80133e:	f7 d8                	neg    %eax
  801340:	eb 03                	jmp    801345 <strtol+0x144>
  801342:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801345:	c9                   	leave  
  801346:	c3                   	ret    

00801347 <ltostr>:

void
ltostr(long value, char *str)
{
  801347:	55                   	push   %ebp
  801348:	89 e5                	mov    %esp,%ebp
  80134a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80134d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801354:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80135b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80135f:	79 13                	jns    801374 <ltostr+0x2d>
	{
		neg = 1;
  801361:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801368:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80136e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801371:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80137c:	99                   	cltd   
  80137d:	f7 f9                	idiv   %ecx
  80137f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801382:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801385:	8d 50 01             	lea    0x1(%eax),%edx
  801388:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80138b:	89 c2                	mov    %eax,%edx
  80138d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801390:	01 d0                	add    %edx,%eax
  801392:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801395:	83 c2 30             	add    $0x30,%edx
  801398:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80139a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80139d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8013a2:	f7 e9                	imul   %ecx
  8013a4:	c1 fa 02             	sar    $0x2,%edx
  8013a7:	89 c8                	mov    %ecx,%eax
  8013a9:	c1 f8 1f             	sar    $0x1f,%eax
  8013ac:	29 c2                	sub    %eax,%edx
  8013ae:	89 d0                	mov    %edx,%eax
  8013b0:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8013b3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013b7:	75 bb                	jne    801374 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8013b9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c3:	48                   	dec    %eax
  8013c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013c7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013cb:	74 3d                	je     80140a <ltostr+0xc3>
		start = 1 ;
  8013cd:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013d4:	eb 34                	jmp    80140a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013d6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013dc:	01 d0                	add    %edx,%eax
  8013de:	8a 00                	mov    (%eax),%al
  8013e0:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e9:	01 c2                	add    %eax,%edx
  8013eb:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f1:	01 c8                	add    %ecx,%eax
  8013f3:	8a 00                	mov    (%eax),%al
  8013f5:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013f7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fd:	01 c2                	add    %eax,%edx
  8013ff:	8a 45 eb             	mov    -0x15(%ebp),%al
  801402:	88 02                	mov    %al,(%edx)
		start++ ;
  801404:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801407:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80140a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80140d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801410:	7c c4                	jl     8013d6 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801412:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801415:	8b 45 0c             	mov    0xc(%ebp),%eax
  801418:	01 d0                	add    %edx,%eax
  80141a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80141d:	90                   	nop
  80141e:	c9                   	leave  
  80141f:	c3                   	ret    

00801420 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801420:	55                   	push   %ebp
  801421:	89 e5                	mov    %esp,%ebp
  801423:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801426:	ff 75 08             	pushl  0x8(%ebp)
  801429:	e8 c4 f9 ff ff       	call   800df2 <strlen>
  80142e:	83 c4 04             	add    $0x4,%esp
  801431:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801434:	ff 75 0c             	pushl  0xc(%ebp)
  801437:	e8 b6 f9 ff ff       	call   800df2 <strlen>
  80143c:	83 c4 04             	add    $0x4,%esp
  80143f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801442:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801449:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801450:	eb 17                	jmp    801469 <strcconcat+0x49>
		final[s] = str1[s] ;
  801452:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801455:	8b 45 10             	mov    0x10(%ebp),%eax
  801458:	01 c2                	add    %eax,%edx
  80145a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80145d:	8b 45 08             	mov    0x8(%ebp),%eax
  801460:	01 c8                	add    %ecx,%eax
  801462:	8a 00                	mov    (%eax),%al
  801464:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801466:	ff 45 fc             	incl   -0x4(%ebp)
  801469:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80146c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80146f:	7c e1                	jl     801452 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801471:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801478:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80147f:	eb 1f                	jmp    8014a0 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801481:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801484:	8d 50 01             	lea    0x1(%eax),%edx
  801487:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80148a:	89 c2                	mov    %eax,%edx
  80148c:	8b 45 10             	mov    0x10(%ebp),%eax
  80148f:	01 c2                	add    %eax,%edx
  801491:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801494:	8b 45 0c             	mov    0xc(%ebp),%eax
  801497:	01 c8                	add    %ecx,%eax
  801499:	8a 00                	mov    (%eax),%al
  80149b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80149d:	ff 45 f8             	incl   -0x8(%ebp)
  8014a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014a3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014a6:	7c d9                	jl     801481 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8014a8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ae:	01 d0                	add    %edx,%eax
  8014b0:	c6 00 00             	movb   $0x0,(%eax)
}
  8014b3:	90                   	nop
  8014b4:	c9                   	leave  
  8014b5:	c3                   	ret    

008014b6 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8014b6:	55                   	push   %ebp
  8014b7:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8014b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8014bc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c5:	8b 00                	mov    (%eax),%eax
  8014c7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d1:	01 d0                	add    %edx,%eax
  8014d3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014d9:	eb 0c                	jmp    8014e7 <strsplit+0x31>
			*string++ = 0;
  8014db:	8b 45 08             	mov    0x8(%ebp),%eax
  8014de:	8d 50 01             	lea    0x1(%eax),%edx
  8014e1:	89 55 08             	mov    %edx,0x8(%ebp)
  8014e4:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ea:	8a 00                	mov    (%eax),%al
  8014ec:	84 c0                	test   %al,%al
  8014ee:	74 18                	je     801508 <strsplit+0x52>
  8014f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f3:	8a 00                	mov    (%eax),%al
  8014f5:	0f be c0             	movsbl %al,%eax
  8014f8:	50                   	push   %eax
  8014f9:	ff 75 0c             	pushl  0xc(%ebp)
  8014fc:	e8 83 fa ff ff       	call   800f84 <strchr>
  801501:	83 c4 08             	add    $0x8,%esp
  801504:	85 c0                	test   %eax,%eax
  801506:	75 d3                	jne    8014db <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	8a 00                	mov    (%eax),%al
  80150d:	84 c0                	test   %al,%al
  80150f:	74 5a                	je     80156b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801511:	8b 45 14             	mov    0x14(%ebp),%eax
  801514:	8b 00                	mov    (%eax),%eax
  801516:	83 f8 0f             	cmp    $0xf,%eax
  801519:	75 07                	jne    801522 <strsplit+0x6c>
		{
			return 0;
  80151b:	b8 00 00 00 00       	mov    $0x0,%eax
  801520:	eb 66                	jmp    801588 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801522:	8b 45 14             	mov    0x14(%ebp),%eax
  801525:	8b 00                	mov    (%eax),%eax
  801527:	8d 48 01             	lea    0x1(%eax),%ecx
  80152a:	8b 55 14             	mov    0x14(%ebp),%edx
  80152d:	89 0a                	mov    %ecx,(%edx)
  80152f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801536:	8b 45 10             	mov    0x10(%ebp),%eax
  801539:	01 c2                	add    %eax,%edx
  80153b:	8b 45 08             	mov    0x8(%ebp),%eax
  80153e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801540:	eb 03                	jmp    801545 <strsplit+0x8f>
			string++;
  801542:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801545:	8b 45 08             	mov    0x8(%ebp),%eax
  801548:	8a 00                	mov    (%eax),%al
  80154a:	84 c0                	test   %al,%al
  80154c:	74 8b                	je     8014d9 <strsplit+0x23>
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	8a 00                	mov    (%eax),%al
  801553:	0f be c0             	movsbl %al,%eax
  801556:	50                   	push   %eax
  801557:	ff 75 0c             	pushl  0xc(%ebp)
  80155a:	e8 25 fa ff ff       	call   800f84 <strchr>
  80155f:	83 c4 08             	add    $0x8,%esp
  801562:	85 c0                	test   %eax,%eax
  801564:	74 dc                	je     801542 <strsplit+0x8c>
			string++;
	}
  801566:	e9 6e ff ff ff       	jmp    8014d9 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80156b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80156c:	8b 45 14             	mov    0x14(%ebp),%eax
  80156f:	8b 00                	mov    (%eax),%eax
  801571:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801578:	8b 45 10             	mov    0x10(%ebp),%eax
  80157b:	01 d0                	add    %edx,%eax
  80157d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801583:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801588:	c9                   	leave  
  801589:	c3                   	ret    

0080158a <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80158a:	55                   	push   %ebp
  80158b:	89 e5                	mov    %esp,%ebp
  80158d:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
  801593:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801596:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80159d:	eb 4a                	jmp    8015e9 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80159f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a5:	01 c2                	add    %eax,%edx
  8015a7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ad:	01 c8                	add    %ecx,%eax
  8015af:	8a 00                	mov    (%eax),%al
  8015b1:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8015b3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b9:	01 d0                	add    %edx,%eax
  8015bb:	8a 00                	mov    (%eax),%al
  8015bd:	3c 40                	cmp    $0x40,%al
  8015bf:	7e 25                	jle    8015e6 <str2lower+0x5c>
  8015c1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c7:	01 d0                	add    %edx,%eax
  8015c9:	8a 00                	mov    (%eax),%al
  8015cb:	3c 5a                	cmp    $0x5a,%al
  8015cd:	7f 17                	jg     8015e6 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015cf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d5:	01 d0                	add    %edx,%eax
  8015d7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015da:	8b 55 08             	mov    0x8(%ebp),%edx
  8015dd:	01 ca                	add    %ecx,%edx
  8015df:	8a 12                	mov    (%edx),%dl
  8015e1:	83 c2 20             	add    $0x20,%edx
  8015e4:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015e6:	ff 45 fc             	incl   -0x4(%ebp)
  8015e9:	ff 75 0c             	pushl  0xc(%ebp)
  8015ec:	e8 01 f8 ff ff       	call   800df2 <strlen>
  8015f1:	83 c4 04             	add    $0x4,%esp
  8015f4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015f7:	7f a6                	jg     80159f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015f9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
  801601:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801604:	a1 08 40 80 00       	mov    0x804008,%eax
  801609:	85 c0                	test   %eax,%eax
  80160b:	74 2d                	je     80163a <uheap_init+0x3c>
	{
		buddy_init();
  80160d:	e8 e8 0c 00 00       	call   8022fa <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801612:	e8 92 0b 00 00       	call   8021a9 <sys_get_uheap_strategy>
  801617:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  80161c:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801623:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801626:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  80162d:	00 00 80 
		__firstTimeFlag = 0;
  801630:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801637:	00 00 00 
	}
}
  80163a:	90                   	nop
  80163b:	c9                   	leave  
  80163c:	c3                   	ret    

0080163d <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80163d:	55                   	push   %ebp
  80163e:	89 e5                	mov    %esp,%ebp
  801640:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801643:	83 ec 0c             	sub    $0xc,%esp
  801646:	68 00 10 00 00       	push   $0x1000
  80164b:	e8 52 01 00 00       	call   8017a2 <malloc>
  801650:	83 c4 10             	add    $0x10,%esp
  801653:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801656:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80165a:	75 0a                	jne    801666 <create_buddy_space+0x29>
			return NULL;
  80165c:	b8 00 00 00 00       	mov    $0x0,%eax
  801661:	e9 9f 00 00 00       	jmp    801705 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801666:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801669:	a1 20 41 80 00       	mov    0x804120,%eax
  80166e:	29 c2                	sub    %eax,%edx
  801670:	89 d0                	mov    %edx,%eax
  801672:	c1 e8 0c             	shr    $0xc,%eax
  801675:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801678:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80167b:	01 c0                	add    %eax,%eax
  80167d:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801684:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801688:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80168b:	05 00 08 00 00       	add    $0x800,%eax
  801690:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801693:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801696:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801699:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80169c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  8016a0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8016a4:	75 14                	jne    8016ba <create_buddy_space+0x7d>
  8016a6:	83 ec 04             	sub    $0x4,%esp
  8016a9:	68 fc 34 80 00       	push   $0x8034fc
  8016ae:	6a 2f                	push   $0x2f
  8016b0:	68 1f 35 80 00       	push   $0x80351f
  8016b5:	e8 ad 13 00 00       	call   802a67 <_panic>
  8016ba:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8016c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016c3:	89 50 02             	mov    %edx,0x2(%eax)
  8016c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016c9:	8b 40 02             	mov    0x2(%eax),%eax
  8016cc:	85 c0                	test   %eax,%eax
  8016ce:	74 0d                	je     8016dd <create_buddy_space+0xa0>
  8016d0:	a1 10 41 80 00       	mov    0x804110,%eax
  8016d5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8016d8:	89 50 06             	mov    %edx,0x6(%eax)
  8016db:	eb 08                	jmp    8016e5 <create_buddy_space+0xa8>
  8016dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016e0:	a3 14 41 80 00       	mov    %eax,0x804114
  8016e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016e8:	a3 10 41 80 00       	mov    %eax,0x804110
  8016ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016f0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8016f7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8016fc:	40                   	inc    %eax
  8016fd:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801702:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801705:	c9                   	leave  
  801706:	c3                   	ret    

00801707 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801707:	55                   	push   %ebp
  801708:	89 e5                	mov    %esp,%ebp
  80170a:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  80170d:	8b 45 08             	mov    0x8(%ebp),%eax
  801710:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801713:	a1 20 41 80 00       	mov    0x804120,%eax
  801718:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80171b:	72 16                	jb     801733 <delete_buddy_space+0x2c>
  80171d:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801722:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801725:	73 0c                	jae    801733 <delete_buddy_space+0x2c>
  801727:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80172a:	25 ff 0f 00 00       	and    $0xfff,%eax
  80172f:	85 c0                	test   %eax,%eax
  801731:	74 14                	je     801747 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801733:	ff 75 f4             	pushl  -0xc(%ebp)
  801736:	68 2c 35 80 00       	push   $0x80352c
  80173b:	6a 3e                	push   $0x3e
  80173d:	68 1f 35 80 00       	push   $0x80351f
  801742:	e8 20 13 00 00       	call   802a67 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801747:	a1 20 41 80 00       	mov    0x804120,%eax
  80174c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80174f:	29 c2                	sub    %eax,%edx
  801751:	89 d0                	mov    %edx,%eax
  801753:	c1 e8 0c             	shr    $0xc,%eax
  801756:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801759:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80175c:	01 c0                	add    %eax,%eax
  80175e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801765:	c1 e8 1c             	shr    $0x1c,%eax
  801768:	83 f8 02             	cmp    $0x2,%eax
  80176b:	74 14                	je     801781 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  80176d:	ff 75 f4             	pushl  -0xc(%ebp)
  801770:	68 58 35 80 00       	push   $0x803558
  801775:	6a 41                	push   $0x41
  801777:	68 1f 35 80 00       	push   $0x80351f
  80177c:	e8 e6 12 00 00       	call   802a67 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801781:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801784:	01 c0                	add    %eax,%eax
  801786:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  80178d:	01 00 00 10 
		free(va);
  801791:	83 ec 0c             	sub    $0xc,%esp
  801794:	ff 75 08             	pushl  0x8(%ebp)
  801797:	e8 8e 02 00 00       	call   801a2a <free>
  80179c:	83 c4 10             	add    $0x10,%esp
}
  80179f:	90                   	nop
  8017a0:	c9                   	leave  
  8017a1:	c3                   	ret    

008017a2 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017a2:	55                   	push   %ebp
  8017a3:	89 e5                	mov    %esp,%ebp
  8017a5:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017a8:	e8 51 fe ff ff       	call   8015fe <uheap_init>
	if (size == 0) return NULL ;
  8017ad:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017b1:	75 0a                	jne    8017bd <malloc+0x1b>
  8017b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8017b8:	e9 6b 02 00 00       	jmp    801a28 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  8017bd:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  8017c4:	77 13                	ja     8017d9 <malloc+0x37>
			return alloc_block(size);
  8017c6:	83 ec 0c             	sub    $0xc,%esp
  8017c9:	ff 75 08             	pushl  0x8(%ebp)
  8017cc:	e8 e4 0b 00 00       	call   8023b5 <alloc_block>
  8017d1:	83 c4 10             	add    $0x10,%esp
  8017d4:	e9 4f 02 00 00       	jmp    801a28 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  8017d9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8017e0:	76 0a                	jbe    8017ec <malloc+0x4a>
			return NULL;
  8017e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8017e7:	e9 3c 02 00 00       	jmp    801a28 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8017ec:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8017f3:	8b 55 08             	mov    0x8(%ebp),%edx
  8017f6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017f9:	01 d0                	add    %edx,%eax
  8017fb:	48                   	dec    %eax
  8017fc:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8017ff:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801802:	ba 00 00 00 00       	mov    $0x0,%edx
  801807:	f7 75 d4             	divl   -0x2c(%ebp)
  80180a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80180d:	29 d0                	sub    %edx,%eax
  80180f:	c1 e8 0c             	shr    $0xc,%eax
  801812:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801815:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  80181c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80181f:	01 c0                	add    %eax,%eax
  801821:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801824:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801827:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80182e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801831:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801838:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80183f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801846:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80184d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801854:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  80185b:	eb 64                	jmp    8018c1 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80185d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801860:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801865:	01 c0                	add    %eax,%eax
  801867:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80186e:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801873:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801876:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801879:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80187c:	75 0e                	jne    80188c <malloc+0xea>
			{
				exLink = cur;
  80187e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801881:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801884:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801887:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  80188a:	eb 3b                	jmp    8018c7 <malloc+0x125>
			}
			if (len > wLen)
  80188c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80188f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801892:	76 12                	jbe    8018a6 <malloc+0x104>
			{
				wLen = len;
  801894:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801897:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  80189a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80189d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  8018a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  8018a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8018ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018af:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8018b4:	01 c0                	add    %eax,%eax
  8018b6:	40                   	inc    %eax
  8018b7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018be:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  8018c1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8018c5:	75 96                	jne    80185d <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  8018c7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8018cb:	74 4f                	je     80191c <malloc+0x17a>
		{
			idx = exLink - 1;
  8018cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018d0:	48                   	dec    %eax
  8018d1:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  8018d4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8018d8:	75 1c                	jne    8018f6 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  8018da:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018dd:	01 c0                	add    %eax,%eax
  8018df:	40                   	inc    %eax
  8018e0:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8018e7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8018ea:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8018f1:	e9 e2 00 00 00       	jmp    8019d8 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  8018f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018f9:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8018fe:	01 c0                	add    %eax,%eax
  801900:	8d 50 01             	lea    0x1(%eax),%edx
  801903:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801906:	01 c0                	add    %eax,%eax
  801908:	40                   	inc    %eax
  801909:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801910:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801917:	e9 bc 00 00 00       	jmp    8019d8 <malloc+0x236>
		}
		else if (wLen > need)
  80191c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80191f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801922:	76 77                	jbe    80199b <malloc+0x1f9>
		{
			idx = wLink - 1;
  801924:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801927:	48                   	dec    %eax
  801928:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  80192b:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80192e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801931:	01 d0                	add    %edx,%eax
  801933:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  801936:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801939:	01 c0                	add    %eax,%eax
  80193b:	89 c2                	mov    %eax,%edx
  80193d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801940:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801943:	0d 00 00 00 30       	or     $0x30000000,%eax
  801948:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  80194f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801952:	01 c0                	add    %eax,%eax
  801954:	8d 50 01             	lea    0x1(%eax),%edx
  801957:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80195a:	01 c0                	add    %eax,%eax
  80195c:	40                   	inc    %eax
  80195d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801964:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  80196b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80196f:	75 12                	jne    801983 <malloc+0x1e1>
				__uhm[head] = r + 1;
  801971:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801974:	8d 50 01             	lea    0x1(%eax),%edx
  801977:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80197a:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801981:	eb 55                	jmp    8019d8 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801983:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801986:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80198b:	01 c0                	add    %eax,%eax
  80198d:	40                   	inc    %eax
  80198e:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801991:	42                   	inc    %edx
  801992:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801999:	eb 3d                	jmp    8019d8 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  80199b:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019a1:	a1 20 41 80 00       	mov    0x804120,%eax
  8019a6:	29 c2                	sub    %eax,%edx
  8019a8:	89 d0                	mov    %edx,%eax
  8019aa:	c1 e8 0c             	shr    $0xc,%eax
  8019ad:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  8019b0:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8019b3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019b6:	01 d0                	add    %edx,%eax
  8019b8:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8019bb:	76 07                	jbe    8019c4 <malloc+0x222>
				return NULL;
  8019bd:	b8 00 00 00 00       	mov    $0x0,%eax
  8019c2:	eb 64                	jmp    801a28 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  8019c4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019c7:	c1 e0 0c             	shl    $0xc,%eax
  8019ca:	89 c2                	mov    %eax,%edx
  8019cc:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019d1:	01 d0                	add    %edx,%eax
  8019d3:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  8019d8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019db:	01 c0                	add    %eax,%eax
  8019dd:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8019e0:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  8019e6:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  8019ed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019f0:	01 c0                	add    %eax,%eax
  8019f2:	40                   	inc    %eax
  8019f3:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8019fa:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  8019fe:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a01:	c1 e0 0c             	shl    $0xc,%eax
  801a04:	89 c2                	mov    %eax,%edx
  801a06:	a1 20 41 80 00       	mov    0x804120,%eax
  801a0b:	01 d0                	add    %edx,%eax
  801a0d:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  801a10:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a13:	c1 e0 0c             	shl    $0xc,%eax
  801a16:	83 ec 08             	sub    $0x8,%esp
  801a19:	50                   	push   %eax
  801a1a:	ff 75 b8             	pushl  -0x48(%ebp)
  801a1d:	e8 bc 08 00 00       	call   8022de <sys_allocate_user_mem>
  801a22:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  801a25:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  801a28:	c9                   	leave  
  801a29:	c3                   	ret    

00801a2a <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a2a:	55                   	push   %ebp
  801a2b:	89 e5                	mov    %esp,%ebp
  801a2d:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801a30:	8b 45 08             	mov    0x8(%ebp),%eax
  801a33:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  801a36:	a1 20 41 80 00       	mov    0x804120,%eax
  801a3b:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801a3e:	72 0a                	jb     801a4a <free+0x20>
  801a40:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a45:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801a48:	72 17                	jb     801a61 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801a4a:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a4d:	68 8c 35 80 00       	push   $0x80358c
  801a52:	68 a8 00 00 00       	push   $0xa8
  801a57:	68 1f 35 80 00       	push   $0x80351f
  801a5c:	e8 06 10 00 00       	call   802a67 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801a61:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a64:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801a67:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a6a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801a6f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801a72:	a1 20 41 80 00       	mov    0x804120,%eax
  801a77:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801a7a:	29 c2                	sub    %eax,%edx
  801a7c:	89 d0                	mov    %edx,%eax
  801a7e:	c1 e8 0c             	shr    $0xc,%eax
  801a81:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801a84:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a87:	01 c0                	add    %eax,%eax
  801a89:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a90:	c1 e8 1c             	shr    $0x1c,%eax
  801a93:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  801a96:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801a9a:	75 1b                	jne    801ab7 <free+0x8d>
  801a9c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a9f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801aa2:	74 13                	je     801ab7 <free+0x8d>
		{
			free_block(virtual_address);
  801aa4:	83 ec 0c             	sub    $0xc,%esp
  801aa7:	ff 75 08             	pushl  0x8(%ebp)
  801aaa:	e8 d5 0b 00 00       	call   802684 <free_block>
  801aaf:	83 c4 10             	add    $0x10,%esp
			return;
  801ab2:	e9 58 02 00 00       	jmp    801d0f <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801ab7:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801abb:	75 08                	jne    801ac5 <free+0x9b>
  801abd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ac0:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ac3:	74 17                	je     801adc <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801ac5:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ac8:	68 8c 35 80 00       	push   $0x80358c
  801acd:	68 b4 00 00 00       	push   $0xb4
  801ad2:	68 1f 35 80 00       	push   $0x80351f
  801ad7:	e8 8b 0f 00 00       	call   802a67 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801adc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801adf:	01 c0                	add    %eax,%eax
  801ae1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ae8:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801aed:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  801af0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801af3:	c1 e0 0c             	shl    $0xc,%eax
  801af6:	83 ec 08             	sub    $0x8,%esp
  801af9:	50                   	push   %eax
  801afa:	ff 75 d4             	pushl  -0x2c(%ebp)
  801afd:	e8 c0 07 00 00       	call   8022c2 <sys_free_user_mem>
  801b02:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801b05:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801b0c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b0f:	01 c0                	add    %eax,%eax
  801b11:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801b14:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801b1a:	a1 20 41 80 00       	mov    0x804120,%eax
  801b1f:	29 c2                	sub    %eax,%edx
  801b21:	89 d0                	mov    %edx,%eax
  801b23:	c1 e8 0c             	shr    $0xc,%eax
  801b26:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801b29:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801b30:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b37:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801b3a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b41:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801b44:	eb 21                	jmp    801b67 <free+0x13d>
		{
			pp = prv;
  801b46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b49:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801b4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801b52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b55:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b5a:	01 c0                	add    %eax,%eax
  801b5c:	40                   	inc    %eax
  801b5d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b64:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801b67:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b6b:	74 09                	je     801b76 <free+0x14c>
  801b6d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b70:	48                   	dec    %eax
  801b71:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b74:	72 d0                	jb     801b46 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801b76:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b79:	01 c0                	add    %eax,%eax
  801b7b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b82:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801b86:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b89:	01 c0                	add    %eax,%eax
  801b8b:	40                   	inc    %eax
  801b8c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b93:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801b97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b9a:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801b9d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801ba0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801ba3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ba6:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801ba9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bac:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801baf:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801bb3:	74 6b                	je     801c20 <free+0x1f6>
  801bb5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bb8:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801bbb:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801bbe:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801bc1:	01 d0                	add    %edx,%eax
  801bc3:	39 c1                	cmp    %eax,%ecx
  801bc5:	75 59                	jne    801c20 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801bc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bca:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bcf:	01 c0                	add    %eax,%eax
  801bd1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bd8:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801bdd:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801be0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801be3:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801be8:	01 c0                	add    %eax,%eax
  801bea:	40                   	inc    %eax
  801beb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bf2:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801bf5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bf8:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bfd:	01 c0                	add    %eax,%eax
  801bff:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c06:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801c0a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c0d:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c12:	01 c0                	add    %eax,%eax
  801c14:	40                   	inc    %eax
  801c15:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c1c:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801c20:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c24:	74 44                	je     801c6a <free+0x240>
  801c26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c29:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c2e:	01 c0                	add    %eax,%eax
  801c30:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c37:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801c3c:	89 c2                	mov    %eax,%edx
  801c3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c41:	01 d0                	add    %edx,%eax
  801c43:	48                   	dec    %eax
  801c44:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801c47:	75 21                	jne    801c6a <free+0x240>
		{
			start = prv - 1;
  801c49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c4c:	48                   	dec    %eax
  801c4d:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801c50:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c53:	01 c0                	add    %eax,%eax
  801c55:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c5c:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801c61:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801c64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c67:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801c6a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c6d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c70:	01 d0                	add    %edx,%eax
  801c72:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801c75:	75 3e                	jne    801cb5 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801c77:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c7a:	01 c0                	add    %eax,%eax
  801c7c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c83:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801c87:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c8a:	01 c0                	add    %eax,%eax
  801c8c:	40                   	inc    %eax
  801c8d:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c94:	00 00 00 00 
			link = 0;
  801c98:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801c9f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ca2:	c1 e0 0c             	shl    $0xc,%eax
  801ca5:	89 c2                	mov    %eax,%edx
  801ca7:	a1 20 41 80 00       	mov    0x804120,%eax
  801cac:	01 d0                	add    %edx,%eax
  801cae:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801cb3:	eb 2e                	jmp    801ce3 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801cb5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cb8:	01 c0                	add    %eax,%eax
  801cba:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cbd:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801cc3:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801cca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ccd:	01 c0                	add    %eax,%eax
  801ccf:	8d 50 01             	lea    0x1(%eax),%edx
  801cd2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cd5:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801cdc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cdf:	40                   	inc    %eax
  801ce0:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801ce3:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801ce7:	75 0f                	jne    801cf8 <free+0x2ce>
			__uhm[head] = link;
  801ce9:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801cec:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801cef:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801cf6:	eb 17                	jmp    801d0f <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801cf8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cfb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801d00:	01 c0                	add    %eax,%eax
  801d02:	8d 50 01             	lea    0x1(%eax),%edx
  801d05:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d08:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801d0f:	c9                   	leave  
  801d10:	c3                   	ret    

00801d11 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801d11:	55                   	push   %ebp
  801d12:	89 e5                	mov    %esp,%ebp
  801d14:	83 ec 18             	sub    $0x18,%esp
  801d17:	8b 45 10             	mov    0x10(%ebp),%eax
  801d1a:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d1d:	e8 dc f8 ff ff       	call   8015fe <uheap_init>
	if (size == 0) return NULL ;
  801d22:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d26:	75 07                	jne    801d2f <smalloc+0x1e>
  801d28:	b8 00 00 00 00       	mov    $0x0,%eax
  801d2d:	eb 17                	jmp    801d46 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801d2f:	83 ec 04             	sub    $0x4,%esp
  801d32:	68 b0 35 80 00       	push   $0x8035b0
  801d37:	68 fa 00 00 00       	push   $0xfa
  801d3c:	68 1f 35 80 00       	push   $0x80351f
  801d41:	e8 21 0d 00 00       	call   802a67 <_panic>
}
  801d46:	c9                   	leave  
  801d47:	c3                   	ret    

00801d48 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d48:	55                   	push   %ebp
  801d49:	89 e5                	mov    %esp,%ebp
  801d4b:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d4e:	e8 ab f8 ff ff       	call   8015fe <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801d53:	83 ec 04             	sub    $0x4,%esp
  801d56:	68 d8 35 80 00       	push   $0x8035d8
  801d5b:	68 0a 01 00 00       	push   $0x10a
  801d60:	68 1f 35 80 00       	push   $0x80351f
  801d65:	e8 fd 0c 00 00       	call   802a67 <_panic>

00801d6a <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d6a:	55                   	push   %ebp
  801d6b:	89 e5                	mov    %esp,%ebp
  801d6d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d70:	83 ec 04             	sub    $0x4,%esp
  801d73:	68 fc 35 80 00       	push   $0x8035fc
  801d78:	68 19 01 00 00       	push   $0x119
  801d7d:	68 1f 35 80 00       	push   $0x80351f
  801d82:	e8 e0 0c 00 00       	call   802a67 <_panic>

00801d87 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d87:	55                   	push   %ebp
  801d88:	89 e5                	mov    %esp,%ebp
  801d8a:	57                   	push   %edi
  801d8b:	56                   	push   %esi
  801d8c:	53                   	push   %ebx
  801d8d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d90:	8b 45 08             	mov    0x8(%ebp),%eax
  801d93:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d96:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d99:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d9c:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d9f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801da2:	cd 30                	int    $0x30
  801da4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801da7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801daa:	83 c4 10             	add    $0x10,%esp
  801dad:	5b                   	pop    %ebx
  801dae:	5e                   	pop    %esi
  801daf:	5f                   	pop    %edi
  801db0:	5d                   	pop    %ebp
  801db1:	c3                   	ret    

00801db2 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801db2:	55                   	push   %ebp
  801db3:	89 e5                	mov    %esp,%ebp
  801db5:	83 ec 04             	sub    $0x4,%esp
  801db8:	8b 45 10             	mov    0x10(%ebp),%eax
  801dbb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801dbe:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801dc1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801dc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc8:	6a 00                	push   $0x0
  801dca:	51                   	push   %ecx
  801dcb:	52                   	push   %edx
  801dcc:	ff 75 0c             	pushl  0xc(%ebp)
  801dcf:	50                   	push   %eax
  801dd0:	6a 00                	push   $0x0
  801dd2:	e8 b0 ff ff ff       	call   801d87 <syscall>
  801dd7:	83 c4 18             	add    $0x18,%esp
}
  801dda:	90                   	nop
  801ddb:	c9                   	leave  
  801ddc:	c3                   	ret    

00801ddd <sys_cgetc>:

int
sys_cgetc(void)
{
  801ddd:	55                   	push   %ebp
  801dde:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801de0:	6a 00                	push   $0x0
  801de2:	6a 00                	push   $0x0
  801de4:	6a 00                	push   $0x0
  801de6:	6a 00                	push   $0x0
  801de8:	6a 00                	push   $0x0
  801dea:	6a 02                	push   $0x2
  801dec:	e8 96 ff ff ff       	call   801d87 <syscall>
  801df1:	83 c4 18             	add    $0x18,%esp
}
  801df4:	c9                   	leave  
  801df5:	c3                   	ret    

00801df6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801df6:	55                   	push   %ebp
  801df7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801df9:	6a 00                	push   $0x0
  801dfb:	6a 00                	push   $0x0
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 00                	push   $0x0
  801e01:	6a 00                	push   $0x0
  801e03:	6a 03                	push   $0x3
  801e05:	e8 7d ff ff ff       	call   801d87 <syscall>
  801e0a:	83 c4 18             	add    $0x18,%esp
}
  801e0d:	90                   	nop
  801e0e:	c9                   	leave  
  801e0f:	c3                   	ret    

00801e10 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e10:	55                   	push   %ebp
  801e11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	6a 00                	push   $0x0
  801e19:	6a 00                	push   $0x0
  801e1b:	6a 00                	push   $0x0
  801e1d:	6a 04                	push   $0x4
  801e1f:	e8 63 ff ff ff       	call   801d87 <syscall>
  801e24:	83 c4 18             	add    $0x18,%esp
}
  801e27:	90                   	nop
  801e28:	c9                   	leave  
  801e29:	c3                   	ret    

00801e2a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e2a:	55                   	push   %ebp
  801e2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e2d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e30:	8b 45 08             	mov    0x8(%ebp),%eax
  801e33:	6a 00                	push   $0x0
  801e35:	6a 00                	push   $0x0
  801e37:	6a 00                	push   $0x0
  801e39:	52                   	push   %edx
  801e3a:	50                   	push   %eax
  801e3b:	6a 08                	push   $0x8
  801e3d:	e8 45 ff ff ff       	call   801d87 <syscall>
  801e42:	83 c4 18             	add    $0x18,%esp
}
  801e45:	c9                   	leave  
  801e46:	c3                   	ret    

00801e47 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e47:	55                   	push   %ebp
  801e48:	89 e5                	mov    %esp,%ebp
  801e4a:	56                   	push   %esi
  801e4b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e4c:	8b 75 18             	mov    0x18(%ebp),%esi
  801e4f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e52:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e55:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e58:	8b 45 08             	mov    0x8(%ebp),%eax
  801e5b:	56                   	push   %esi
  801e5c:	53                   	push   %ebx
  801e5d:	51                   	push   %ecx
  801e5e:	52                   	push   %edx
  801e5f:	50                   	push   %eax
  801e60:	6a 09                	push   $0x9
  801e62:	e8 20 ff ff ff       	call   801d87 <syscall>
  801e67:	83 c4 18             	add    $0x18,%esp
}
  801e6a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e6d:	5b                   	pop    %ebx
  801e6e:	5e                   	pop    %esi
  801e6f:	5d                   	pop    %ebp
  801e70:	c3                   	ret    

00801e71 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e71:	55                   	push   %ebp
  801e72:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e74:	6a 00                	push   $0x0
  801e76:	6a 00                	push   $0x0
  801e78:	6a 00                	push   $0x0
  801e7a:	6a 00                	push   $0x0
  801e7c:	ff 75 08             	pushl  0x8(%ebp)
  801e7f:	6a 0a                	push   $0xa
  801e81:	e8 01 ff ff ff       	call   801d87 <syscall>
  801e86:	83 c4 18             	add    $0x18,%esp
}
  801e89:	c9                   	leave  
  801e8a:	c3                   	ret    

00801e8b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e8b:	55                   	push   %ebp
  801e8c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e8e:	6a 00                	push   $0x0
  801e90:	6a 00                	push   $0x0
  801e92:	6a 00                	push   $0x0
  801e94:	ff 75 0c             	pushl  0xc(%ebp)
  801e97:	ff 75 08             	pushl  0x8(%ebp)
  801e9a:	6a 0b                	push   $0xb
  801e9c:	e8 e6 fe ff ff       	call   801d87 <syscall>
  801ea1:	83 c4 18             	add    $0x18,%esp
}
  801ea4:	c9                   	leave  
  801ea5:	c3                   	ret    

00801ea6 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801ea6:	55                   	push   %ebp
  801ea7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ea9:	6a 00                	push   $0x0
  801eab:	6a 00                	push   $0x0
  801ead:	6a 00                	push   $0x0
  801eaf:	6a 00                	push   $0x0
  801eb1:	6a 00                	push   $0x0
  801eb3:	6a 0c                	push   $0xc
  801eb5:	e8 cd fe ff ff       	call   801d87 <syscall>
  801eba:	83 c4 18             	add    $0x18,%esp
}
  801ebd:	c9                   	leave  
  801ebe:	c3                   	ret    

00801ebf <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801ebf:	55                   	push   %ebp
  801ec0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ec2:	6a 00                	push   $0x0
  801ec4:	6a 00                	push   $0x0
  801ec6:	6a 00                	push   $0x0
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 0d                	push   $0xd
  801ece:	e8 b4 fe ff ff       	call   801d87 <syscall>
  801ed3:	83 c4 18             	add    $0x18,%esp
}
  801ed6:	c9                   	leave  
  801ed7:	c3                   	ret    

00801ed8 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ed8:	55                   	push   %ebp
  801ed9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801edb:	6a 00                	push   $0x0
  801edd:	6a 00                	push   $0x0
  801edf:	6a 00                	push   $0x0
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 0e                	push   $0xe
  801ee7:	e8 9b fe ff ff       	call   801d87 <syscall>
  801eec:	83 c4 18             	add    $0x18,%esp
}
  801eef:	c9                   	leave  
  801ef0:	c3                   	ret    

00801ef1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ef1:	55                   	push   %ebp
  801ef2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ef4:	6a 00                	push   $0x0
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 00                	push   $0x0
  801efa:	6a 00                	push   $0x0
  801efc:	6a 00                	push   $0x0
  801efe:	6a 0f                	push   $0xf
  801f00:	e8 82 fe ff ff       	call   801d87 <syscall>
  801f05:	83 c4 18             	add    $0x18,%esp
}
  801f08:	c9                   	leave  
  801f09:	c3                   	ret    

00801f0a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f0a:	55                   	push   %ebp
  801f0b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f0d:	6a 00                	push   $0x0
  801f0f:	6a 00                	push   $0x0
  801f11:	6a 00                	push   $0x0
  801f13:	6a 00                	push   $0x0
  801f15:	ff 75 08             	pushl  0x8(%ebp)
  801f18:	6a 10                	push   $0x10
  801f1a:	e8 68 fe ff ff       	call   801d87 <syscall>
  801f1f:	83 c4 18             	add    $0x18,%esp
}
  801f22:	c9                   	leave  
  801f23:	c3                   	ret    

00801f24 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f24:	55                   	push   %ebp
  801f25:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f27:	6a 00                	push   $0x0
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 00                	push   $0x0
  801f2f:	6a 00                	push   $0x0
  801f31:	6a 11                	push   $0x11
  801f33:	e8 4f fe ff ff       	call   801d87 <syscall>
  801f38:	83 c4 18             	add    $0x18,%esp
}
  801f3b:	90                   	nop
  801f3c:	c9                   	leave  
  801f3d:	c3                   	ret    

00801f3e <sys_cputc>:

void
sys_cputc(const char c)
{
  801f3e:	55                   	push   %ebp
  801f3f:	89 e5                	mov    %esp,%ebp
  801f41:	83 ec 04             	sub    $0x4,%esp
  801f44:	8b 45 08             	mov    0x8(%ebp),%eax
  801f47:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f4a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f4e:	6a 00                	push   $0x0
  801f50:	6a 00                	push   $0x0
  801f52:	6a 00                	push   $0x0
  801f54:	6a 00                	push   $0x0
  801f56:	50                   	push   %eax
  801f57:	6a 01                	push   $0x1
  801f59:	e8 29 fe ff ff       	call   801d87 <syscall>
  801f5e:	83 c4 18             	add    $0x18,%esp
}
  801f61:	90                   	nop
  801f62:	c9                   	leave  
  801f63:	c3                   	ret    

00801f64 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f64:	55                   	push   %ebp
  801f65:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f67:	6a 00                	push   $0x0
  801f69:	6a 00                	push   $0x0
  801f6b:	6a 00                	push   $0x0
  801f6d:	6a 00                	push   $0x0
  801f6f:	6a 00                	push   $0x0
  801f71:	6a 14                	push   $0x14
  801f73:	e8 0f fe ff ff       	call   801d87 <syscall>
  801f78:	83 c4 18             	add    $0x18,%esp
}
  801f7b:	90                   	nop
  801f7c:	c9                   	leave  
  801f7d:	c3                   	ret    

00801f7e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f7e:	55                   	push   %ebp
  801f7f:	89 e5                	mov    %esp,%ebp
  801f81:	83 ec 04             	sub    $0x4,%esp
  801f84:	8b 45 10             	mov    0x10(%ebp),%eax
  801f87:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f8a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f8d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f91:	8b 45 08             	mov    0x8(%ebp),%eax
  801f94:	6a 00                	push   $0x0
  801f96:	51                   	push   %ecx
  801f97:	52                   	push   %edx
  801f98:	ff 75 0c             	pushl  0xc(%ebp)
  801f9b:	50                   	push   %eax
  801f9c:	6a 15                	push   $0x15
  801f9e:	e8 e4 fd ff ff       	call   801d87 <syscall>
  801fa3:	83 c4 18             	add    $0x18,%esp
}
  801fa6:	c9                   	leave  
  801fa7:	c3                   	ret    

00801fa8 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801fa8:	55                   	push   %ebp
  801fa9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801fab:	8b 55 10             	mov    0x10(%ebp),%edx
  801fae:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fb1:	6a 00                	push   $0x0
  801fb3:	6a 00                	push   $0x0
  801fb5:	52                   	push   %edx
  801fb6:	50                   	push   %eax
  801fb7:	ff 75 08             	pushl  0x8(%ebp)
  801fba:	6a 16                	push   $0x16
  801fbc:	e8 c6 fd ff ff       	call   801d87 <syscall>
  801fc1:	83 c4 18             	add    $0x18,%esp
}
  801fc4:	c9                   	leave  
  801fc5:	c3                   	ret    

00801fc6 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fc6:	55                   	push   %ebp
  801fc7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fc9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcf:	6a 00                	push   $0x0
  801fd1:	6a 00                	push   $0x0
  801fd3:	6a 00                	push   $0x0
  801fd5:	52                   	push   %edx
  801fd6:	50                   	push   %eax
  801fd7:	6a 17                	push   $0x17
  801fd9:	e8 a9 fd ff ff       	call   801d87 <syscall>
  801fde:	83 c4 18             	add    $0x18,%esp
}
  801fe1:	c9                   	leave  
  801fe2:	c3                   	ret    

00801fe3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fe3:	55                   	push   %ebp
  801fe4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fe6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fe9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fec:	6a 00                	push   $0x0
  801fee:	6a 00                	push   $0x0
  801ff0:	6a 00                	push   $0x0
  801ff2:	52                   	push   %edx
  801ff3:	50                   	push   %eax
  801ff4:	6a 18                	push   $0x18
  801ff6:	e8 8c fd ff ff       	call   801d87 <syscall>
  801ffb:	83 c4 18             	add    $0x18,%esp
}
  801ffe:	c9                   	leave  
  801fff:	c3                   	ret    

00802000 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802000:	55                   	push   %ebp
  802001:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802003:	8b 45 08             	mov    0x8(%ebp),%eax
  802006:	6a 00                	push   $0x0
  802008:	ff 75 14             	pushl  0x14(%ebp)
  80200b:	ff 75 10             	pushl  0x10(%ebp)
  80200e:	ff 75 0c             	pushl  0xc(%ebp)
  802011:	50                   	push   %eax
  802012:	6a 19                	push   $0x19
  802014:	e8 6e fd ff ff       	call   801d87 <syscall>
  802019:	83 c4 18             	add    $0x18,%esp
}
  80201c:	c9                   	leave  
  80201d:	c3                   	ret    

0080201e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80201e:	55                   	push   %ebp
  80201f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802021:	8b 45 08             	mov    0x8(%ebp),%eax
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	6a 00                	push   $0x0
  80202a:	6a 00                	push   $0x0
  80202c:	50                   	push   %eax
  80202d:	6a 1a                	push   $0x1a
  80202f:	e8 53 fd ff ff       	call   801d87 <syscall>
  802034:	83 c4 18             	add    $0x18,%esp
}
  802037:	90                   	nop
  802038:	c9                   	leave  
  802039:	c3                   	ret    

0080203a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80203a:	55                   	push   %ebp
  80203b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80203d:	8b 45 08             	mov    0x8(%ebp),%eax
  802040:	6a 00                	push   $0x0
  802042:	6a 00                	push   $0x0
  802044:	6a 00                	push   $0x0
  802046:	6a 00                	push   $0x0
  802048:	50                   	push   %eax
  802049:	6a 1b                	push   $0x1b
  80204b:	e8 37 fd ff ff       	call   801d87 <syscall>
  802050:	83 c4 18             	add    $0x18,%esp
}
  802053:	c9                   	leave  
  802054:	c3                   	ret    

00802055 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802055:	55                   	push   %ebp
  802056:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802058:	6a 00                	push   $0x0
  80205a:	6a 00                	push   $0x0
  80205c:	6a 00                	push   $0x0
  80205e:	6a 00                	push   $0x0
  802060:	6a 00                	push   $0x0
  802062:	6a 05                	push   $0x5
  802064:	e8 1e fd ff ff       	call   801d87 <syscall>
  802069:	83 c4 18             	add    $0x18,%esp
}
  80206c:	c9                   	leave  
  80206d:	c3                   	ret    

0080206e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80206e:	55                   	push   %ebp
  80206f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802071:	6a 00                	push   $0x0
  802073:	6a 00                	push   $0x0
  802075:	6a 00                	push   $0x0
  802077:	6a 00                	push   $0x0
  802079:	6a 00                	push   $0x0
  80207b:	6a 06                	push   $0x6
  80207d:	e8 05 fd ff ff       	call   801d87 <syscall>
  802082:	83 c4 18             	add    $0x18,%esp
}
  802085:	c9                   	leave  
  802086:	c3                   	ret    

00802087 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802087:	55                   	push   %ebp
  802088:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	6a 00                	push   $0x0
  802092:	6a 00                	push   $0x0
  802094:	6a 07                	push   $0x7
  802096:	e8 ec fc ff ff       	call   801d87 <syscall>
  80209b:	83 c4 18             	add    $0x18,%esp
}
  80209e:	c9                   	leave  
  80209f:	c3                   	ret    

008020a0 <sys_exit_env>:


void sys_exit_env(void)
{
  8020a0:	55                   	push   %ebp
  8020a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020a3:	6a 00                	push   $0x0
  8020a5:	6a 00                	push   $0x0
  8020a7:	6a 00                	push   $0x0
  8020a9:	6a 00                	push   $0x0
  8020ab:	6a 00                	push   $0x0
  8020ad:	6a 1c                	push   $0x1c
  8020af:	e8 d3 fc ff ff       	call   801d87 <syscall>
  8020b4:	83 c4 18             	add    $0x18,%esp
}
  8020b7:	90                   	nop
  8020b8:	c9                   	leave  
  8020b9:	c3                   	ret    

008020ba <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020ba:	55                   	push   %ebp
  8020bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020bd:	6a 00                	push   $0x0
  8020bf:	6a 00                	push   $0x0
  8020c1:	ff 75 10             	pushl  0x10(%ebp)
  8020c4:	ff 75 0c             	pushl  0xc(%ebp)
  8020c7:	ff 75 08             	pushl  0x8(%ebp)
  8020ca:	6a 13                	push   $0x13
  8020cc:	e8 b6 fc ff ff       	call   801d87 <syscall>
  8020d1:	83 c4 18             	add    $0x18,%esp
	return ;
  8020d4:	90                   	nop
}
  8020d5:	c9                   	leave  
  8020d6:	c3                   	ret    

008020d7 <sys_rcr2>:
uint32 sys_rcr2()
{
  8020d7:	55                   	push   %ebp
  8020d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020da:	6a 00                	push   $0x0
  8020dc:	6a 00                	push   $0x0
  8020de:	6a 00                	push   $0x0
  8020e0:	6a 00                	push   $0x0
  8020e2:	6a 00                	push   $0x0
  8020e4:	6a 1e                	push   $0x1e
  8020e6:	e8 9c fc ff ff       	call   801d87 <syscall>
  8020eb:	83 c4 18             	add    $0x18,%esp
}
  8020ee:	c9                   	leave  
  8020ef:	c3                   	ret    

008020f0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020f0:	55                   	push   %ebp
  8020f1:	89 e5                	mov    %esp,%ebp
  8020f3:	83 ec 04             	sub    $0x4,%esp
  8020f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020fc:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802100:	6a 00                	push   $0x0
  802102:	6a 00                	push   $0x0
  802104:	6a 00                	push   $0x0
  802106:	6a 00                	push   $0x0
  802108:	50                   	push   %eax
  802109:	6a 1f                	push   $0x1f
  80210b:	e8 77 fc ff ff       	call   801d87 <syscall>
  802110:	83 c4 18             	add    $0x18,%esp
	return ;
  802113:	90                   	nop
}
  802114:	c9                   	leave  
  802115:	c3                   	ret    

00802116 <rsttst>:
void rsttst()
{
  802116:	55                   	push   %ebp
  802117:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802119:	6a 00                	push   $0x0
  80211b:	6a 00                	push   $0x0
  80211d:	6a 00                	push   $0x0
  80211f:	6a 00                	push   $0x0
  802121:	6a 00                	push   $0x0
  802123:	6a 21                	push   $0x21
  802125:	e8 5d fc ff ff       	call   801d87 <syscall>
  80212a:	83 c4 18             	add    $0x18,%esp
	return ;
  80212d:	90                   	nop
}
  80212e:	c9                   	leave  
  80212f:	c3                   	ret    

00802130 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802130:	55                   	push   %ebp
  802131:	89 e5                	mov    %esp,%ebp
  802133:	83 ec 04             	sub    $0x4,%esp
  802136:	8b 45 14             	mov    0x14(%ebp),%eax
  802139:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80213c:	8b 55 18             	mov    0x18(%ebp),%edx
  80213f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802143:	52                   	push   %edx
  802144:	50                   	push   %eax
  802145:	ff 75 10             	pushl  0x10(%ebp)
  802148:	ff 75 0c             	pushl  0xc(%ebp)
  80214b:	ff 75 08             	pushl  0x8(%ebp)
  80214e:	6a 20                	push   $0x20
  802150:	e8 32 fc ff ff       	call   801d87 <syscall>
  802155:	83 c4 18             	add    $0x18,%esp
	return ;
  802158:	90                   	nop
}
  802159:	c9                   	leave  
  80215a:	c3                   	ret    

0080215b <chktst>:
void chktst(uint32 n)
{
  80215b:	55                   	push   %ebp
  80215c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80215e:	6a 00                	push   $0x0
  802160:	6a 00                	push   $0x0
  802162:	6a 00                	push   $0x0
  802164:	6a 00                	push   $0x0
  802166:	ff 75 08             	pushl  0x8(%ebp)
  802169:	6a 22                	push   $0x22
  80216b:	e8 17 fc ff ff       	call   801d87 <syscall>
  802170:	83 c4 18             	add    $0x18,%esp
	return ;
  802173:	90                   	nop
}
  802174:	c9                   	leave  
  802175:	c3                   	ret    

00802176 <inctst>:

void inctst()
{
  802176:	55                   	push   %ebp
  802177:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802179:	6a 00                	push   $0x0
  80217b:	6a 00                	push   $0x0
  80217d:	6a 00                	push   $0x0
  80217f:	6a 00                	push   $0x0
  802181:	6a 00                	push   $0x0
  802183:	6a 23                	push   $0x23
  802185:	e8 fd fb ff ff       	call   801d87 <syscall>
  80218a:	83 c4 18             	add    $0x18,%esp
	return ;
  80218d:	90                   	nop
}
  80218e:	c9                   	leave  
  80218f:	c3                   	ret    

00802190 <gettst>:
uint32 gettst()
{
  802190:	55                   	push   %ebp
  802191:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802193:	6a 00                	push   $0x0
  802195:	6a 00                	push   $0x0
  802197:	6a 00                	push   $0x0
  802199:	6a 00                	push   $0x0
  80219b:	6a 00                	push   $0x0
  80219d:	6a 24                	push   $0x24
  80219f:	e8 e3 fb ff ff       	call   801d87 <syscall>
  8021a4:	83 c4 18             	add    $0x18,%esp
}
  8021a7:	c9                   	leave  
  8021a8:	c3                   	ret    

008021a9 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021a9:	55                   	push   %ebp
  8021aa:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 00                	push   $0x0
  8021b4:	6a 00                	push   $0x0
  8021b6:	6a 25                	push   $0x25
  8021b8:	e8 ca fb ff ff       	call   801d87 <syscall>
  8021bd:	83 c4 18             	add    $0x18,%esp
  8021c0:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021c5:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021ca:	c9                   	leave  
  8021cb:	c3                   	ret    

008021cc <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021cc:	55                   	push   %ebp
  8021cd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d2:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021d7:	6a 00                	push   $0x0
  8021d9:	6a 00                	push   $0x0
  8021db:	6a 00                	push   $0x0
  8021dd:	6a 00                	push   $0x0
  8021df:	ff 75 08             	pushl  0x8(%ebp)
  8021e2:	6a 26                	push   $0x26
  8021e4:	e8 9e fb ff ff       	call   801d87 <syscall>
  8021e9:	83 c4 18             	add    $0x18,%esp
	return ;
  8021ec:	90                   	nop
}
  8021ed:	c9                   	leave  
  8021ee:	c3                   	ret    

008021ef <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021ef:	55                   	push   %ebp
  8021f0:	89 e5                	mov    %esp,%ebp
  8021f2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021f3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021f6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ff:	6a 00                	push   $0x0
  802201:	53                   	push   %ebx
  802202:	51                   	push   %ecx
  802203:	52                   	push   %edx
  802204:	50                   	push   %eax
  802205:	6a 27                	push   $0x27
  802207:	e8 7b fb ff ff       	call   801d87 <syscall>
  80220c:	83 c4 18             	add    $0x18,%esp
}
  80220f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802212:	c9                   	leave  
  802213:	c3                   	ret    

00802214 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802214:	55                   	push   %ebp
  802215:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802217:	8b 55 0c             	mov    0xc(%ebp),%edx
  80221a:	8b 45 08             	mov    0x8(%ebp),%eax
  80221d:	6a 00                	push   $0x0
  80221f:	6a 00                	push   $0x0
  802221:	6a 00                	push   $0x0
  802223:	52                   	push   %edx
  802224:	50                   	push   %eax
  802225:	6a 28                	push   $0x28
  802227:	e8 5b fb ff ff       	call   801d87 <syscall>
  80222c:	83 c4 18             	add    $0x18,%esp
}
  80222f:	c9                   	leave  
  802230:	c3                   	ret    

00802231 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802231:	55                   	push   %ebp
  802232:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802234:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802237:	8b 55 0c             	mov    0xc(%ebp),%edx
  80223a:	8b 45 08             	mov    0x8(%ebp),%eax
  80223d:	6a 00                	push   $0x0
  80223f:	51                   	push   %ecx
  802240:	ff 75 10             	pushl  0x10(%ebp)
  802243:	52                   	push   %edx
  802244:	50                   	push   %eax
  802245:	6a 29                	push   $0x29
  802247:	e8 3b fb ff ff       	call   801d87 <syscall>
  80224c:	83 c4 18             	add    $0x18,%esp
}
  80224f:	c9                   	leave  
  802250:	c3                   	ret    

00802251 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802251:	55                   	push   %ebp
  802252:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802254:	6a 00                	push   $0x0
  802256:	6a 00                	push   $0x0
  802258:	ff 75 10             	pushl  0x10(%ebp)
  80225b:	ff 75 0c             	pushl  0xc(%ebp)
  80225e:	ff 75 08             	pushl  0x8(%ebp)
  802261:	6a 12                	push   $0x12
  802263:	e8 1f fb ff ff       	call   801d87 <syscall>
  802268:	83 c4 18             	add    $0x18,%esp
	return ;
  80226b:	90                   	nop
}
  80226c:	c9                   	leave  
  80226d:	c3                   	ret    

0080226e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80226e:	55                   	push   %ebp
  80226f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802271:	8b 55 0c             	mov    0xc(%ebp),%edx
  802274:	8b 45 08             	mov    0x8(%ebp),%eax
  802277:	6a 00                	push   $0x0
  802279:	6a 00                	push   $0x0
  80227b:	6a 00                	push   $0x0
  80227d:	52                   	push   %edx
  80227e:	50                   	push   %eax
  80227f:	6a 2a                	push   $0x2a
  802281:	e8 01 fb ff ff       	call   801d87 <syscall>
  802286:	83 c4 18             	add    $0x18,%esp
	return;
  802289:	90                   	nop
}
  80228a:	c9                   	leave  
  80228b:	c3                   	ret    

0080228c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80228c:	55                   	push   %ebp
  80228d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80228f:	6a 00                	push   $0x0
  802291:	6a 00                	push   $0x0
  802293:	6a 00                	push   $0x0
  802295:	6a 00                	push   $0x0
  802297:	6a 00                	push   $0x0
  802299:	6a 2b                	push   $0x2b
  80229b:	e8 e7 fa ff ff       	call   801d87 <syscall>
  8022a0:	83 c4 18             	add    $0x18,%esp
}
  8022a3:	c9                   	leave  
  8022a4:	c3                   	ret    

008022a5 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022a5:	55                   	push   %ebp
  8022a6:	89 e5                	mov    %esp,%ebp
  8022a8:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022ab:	83 ec 04             	sub    $0x4,%esp
  8022ae:	68 20 36 80 00       	push   $0x803620
  8022b3:	68 0a 01 00 00       	push   $0x10a
  8022b8:	68 30 36 80 00       	push   $0x803630
  8022bd:	e8 a5 07 00 00       	call   802a67 <_panic>

008022c2 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022c2:	55                   	push   %ebp
  8022c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022c5:	6a 00                	push   $0x0
  8022c7:	6a 00                	push   $0x0
  8022c9:	6a 00                	push   $0x0
  8022cb:	ff 75 0c             	pushl  0xc(%ebp)
  8022ce:	ff 75 08             	pushl  0x8(%ebp)
  8022d1:	6a 33                	push   $0x33
  8022d3:	e8 af fa ff ff       	call   801d87 <syscall>
  8022d8:	83 c4 18             	add    $0x18,%esp
	return;
  8022db:	90                   	nop
}
  8022dc:	c9                   	leave  
  8022dd:	c3                   	ret    

008022de <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022de:	55                   	push   %ebp
  8022df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022e1:	6a 00                	push   $0x0
  8022e3:	6a 00                	push   $0x0
  8022e5:	6a 00                	push   $0x0
  8022e7:	ff 75 0c             	pushl  0xc(%ebp)
  8022ea:	ff 75 08             	pushl  0x8(%ebp)
  8022ed:	6a 34                	push   $0x34
  8022ef:	e8 93 fa ff ff       	call   801d87 <syscall>
  8022f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8022f7:	90                   	nop
}
  8022f8:	c9                   	leave  
  8022f9:	c3                   	ret    

008022fa <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022fa:	55                   	push   %ebp
  8022fb:	89 e5                	mov    %esp,%ebp
  8022fd:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802300:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802307:	eb 36                	jmp    80233f <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802309:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80230c:	c1 e0 04             	shl    $0x4,%eax
  80230f:	05 60 40 80 00       	add    $0x804060,%eax
  802314:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80231a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80231d:	c1 e0 04             	shl    $0x4,%eax
  802320:	05 64 40 80 00       	add    $0x804064,%eax
  802325:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80232b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80232e:	c1 e0 04             	shl    $0x4,%eax
  802331:	05 6c 40 80 00       	add    $0x80406c,%eax
  802336:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80233c:	ff 45 fc             	incl   -0x4(%ebp)
  80233f:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802343:	7e c4                	jle    802309 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802345:	90                   	nop
  802346:	c9                   	leave  
  802347:	c3                   	ret    

00802348 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802348:	55                   	push   %ebp
  802349:	89 e5                	mov    %esp,%ebp
  80234b:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80234e:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802355:	eb 24                	jmp    80237b <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802357:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80235a:	c1 e0 04             	shl    $0x4,%eax
  80235d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802362:	8b 00                	mov    (%eax),%eax
  802364:	83 ec 04             	sub    $0x4,%esp
  802367:	50                   	push   %eax
  802368:	ff 75 f4             	pushl  -0xc(%ebp)
  80236b:	68 40 36 80 00       	push   $0x803640
  802370:	e8 9c e1 ff ff       	call   800511 <cprintf>
  802375:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802378:	ff 45 f4             	incl   -0xc(%ebp)
  80237b:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80237f:	7e d6                	jle    802357 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802381:	90                   	nop
  802382:	c9                   	leave  
  802383:	c3                   	ret    

00802384 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802384:	55                   	push   %ebp
  802385:	89 e5                	mov    %esp,%ebp
  802387:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80238a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80238e:	75 07                	jne    802397 <get_block_size+0x13>
			return 0;
  802390:	b8 00 00 00 00       	mov    $0x0,%eax
  802395:	eb 1c                	jmp    8023b3 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802397:	8b 45 08             	mov    0x8(%ebp),%eax
  80239a:	83 e8 0a             	sub    $0xa,%eax
  80239d:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8023a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023a3:	8a 00                	mov    (%eax),%al
  8023a5:	0f b6 c0             	movzbl %al,%eax
  8023a8:	ba 01 00 00 00       	mov    $0x1,%edx
  8023ad:	88 c1                	mov    %al,%cl
  8023af:	d3 e2                	shl    %cl,%edx
  8023b1:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  8023b3:	c9                   	leave  
  8023b4:	c3                   	ret    

008023b5 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023b5:	55                   	push   %ebp
  8023b6:	89 e5                	mov    %esp,%ebp
  8023b8:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8023bb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023bf:	75 0a                	jne    8023cb <alloc_block+0x16>
			return NULL;
  8023c1:	b8 00 00 00 00       	mov    $0x0,%eax
  8023c6:	e9 b7 02 00 00       	jmp    802682 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8023cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ce:	83 c0 0a             	add    $0xa,%eax
  8023d1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8023d4:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8023db:	eb 03                	jmp    8023e0 <alloc_block+0x2b>
		{
			target_level++;
  8023dd:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8023e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e3:	ba 01 00 00 00       	mov    $0x1,%edx
  8023e8:	88 c1                	mov    %al,%cl
  8023ea:	d3 e2                	shl    %cl,%edx
  8023ec:	89 d0                	mov    %edx,%eax
  8023ee:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8023f1:	72 ea                	jb     8023dd <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8023f3:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023f7:	7e 0a                	jle    802403 <alloc_block+0x4e>
			return NULL;
  8023f9:	b8 00 00 00 00       	mov    $0x0,%eax
  8023fe:	e9 7f 02 00 00       	jmp    802682 <alloc_block+0x2cd>

		int current_level = target_level;
  802403:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802406:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802409:	eb 03                	jmp    80240e <alloc_block+0x59>
		{
			current_level++;
  80240b:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80240e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802412:	7f 11                	jg     802425 <alloc_block+0x70>
  802414:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802417:	c1 e0 04             	shl    $0x4,%eax
  80241a:	05 60 40 80 00       	add    $0x804060,%eax
  80241f:	8b 00                	mov    (%eax),%eax
  802421:	85 c0                	test   %eax,%eax
  802423:	74 e6                	je     80240b <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802425:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802429:	0f 8e 94 00 00 00    	jle    8024c3 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  80242f:	e8 09 f2 ff ff       	call   80163d <create_buddy_space>
  802434:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802437:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80243b:	75 0a                	jne    802447 <alloc_block+0x92>
				return NULL;
  80243d:	b8 00 00 00 00       	mov    $0x0,%eax
  802442:	e9 3b 02 00 00       	jmp    802682 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802447:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80244a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  80244d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802450:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802453:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802456:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  80245a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80245e:	75 14                	jne    802474 <alloc_block+0xbf>
  802460:	83 ec 04             	sub    $0x4,%esp
  802463:	68 50 36 80 00       	push   $0x803650
  802468:	6a 5b                	push   $0x5b
  80246a:	68 73 36 80 00       	push   $0x803673
  80246f:	e8 f3 05 00 00       	call   802a67 <_panic>
  802474:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80247a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80247d:	89 50 02             	mov    %edx,0x2(%eax)
  802480:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802483:	8b 40 02             	mov    0x2(%eax),%eax
  802486:	85 c0                	test   %eax,%eax
  802488:	74 0d                	je     802497 <alloc_block+0xe2>
  80248a:	a1 10 41 80 00       	mov    0x804110,%eax
  80248f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802492:	89 50 06             	mov    %edx,0x6(%eax)
  802495:	eb 08                	jmp    80249f <alloc_block+0xea>
  802497:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80249a:	a3 14 41 80 00       	mov    %eax,0x804114
  80249f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024a2:	a3 10 41 80 00       	mov    %eax,0x804110
  8024a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024aa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024b1:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8024b6:	40                   	inc    %eax
  8024b7:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8024bc:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8024c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024c6:	c1 e0 04             	shl    $0x4,%eax
  8024c9:	05 60 40 80 00       	add    $0x804060,%eax
  8024ce:	8b 00                	mov    (%eax),%eax
  8024d0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8024d3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8024d7:	75 14                	jne    8024ed <alloc_block+0x138>
  8024d9:	83 ec 04             	sub    $0x4,%esp
  8024dc:	68 8b 36 80 00       	push   $0x80368b
  8024e1:	6a 60                	push   $0x60
  8024e3:	68 73 36 80 00       	push   $0x803673
  8024e8:	e8 7a 05 00 00       	call   802a67 <_panic>
  8024ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024f0:	8b 40 02             	mov    0x2(%eax),%eax
  8024f3:	85 c0                	test   %eax,%eax
  8024f5:	74 11                	je     802508 <alloc_block+0x153>
  8024f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024fa:	8b 40 02             	mov    0x2(%eax),%eax
  8024fd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802500:	8b 52 06             	mov    0x6(%edx),%edx
  802503:	89 50 06             	mov    %edx,0x6(%eax)
  802506:	eb 14                	jmp    80251c <alloc_block+0x167>
  802508:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80250b:	8b 40 06             	mov    0x6(%eax),%eax
  80250e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802511:	c1 e2 04             	shl    $0x4,%edx
  802514:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80251a:	89 02                	mov    %eax,(%edx)
  80251c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80251f:	8b 40 06             	mov    0x6(%eax),%eax
  802522:	85 c0                	test   %eax,%eax
  802524:	74 11                	je     802537 <alloc_block+0x182>
  802526:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802529:	8b 40 06             	mov    0x6(%eax),%eax
  80252c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80252f:	8b 52 02             	mov    0x2(%edx),%edx
  802532:	89 50 02             	mov    %edx,0x2(%eax)
  802535:	eb 14                	jmp    80254b <alloc_block+0x196>
  802537:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80253a:	8b 40 02             	mov    0x2(%eax),%eax
  80253d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802540:	c1 e2 04             	shl    $0x4,%edx
  802543:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802549:	89 02                	mov    %eax,(%edx)
  80254b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80254e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802555:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802558:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80255f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802562:	c1 e0 04             	shl    $0x4,%eax
  802565:	05 6c 40 80 00       	add    $0x80406c,%eax
  80256a:	8b 00                	mov    (%eax),%eax
  80256c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80256f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802572:	c1 e0 04             	shl    $0x4,%eax
  802575:	05 6c 40 80 00       	add    $0x80406c,%eax
  80257a:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  80257c:	e9 de 00 00 00       	jmp    80265f <alloc_block+0x2aa>
		{
			current_level--;
  802581:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802584:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802587:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  80258a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80258d:	ba 01 00 00 00       	mov    $0x1,%edx
  802592:	88 c1                	mov    %al,%cl
  802594:	d3 e2                	shl    %cl,%edx
  802596:	89 d0                	mov    %edx,%eax
  802598:	89 c2                	mov    %eax,%edx
  80259a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80259d:	01 d0                	add    %edx,%eax
  80259f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8025a2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8025a5:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8025a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025ab:	88 c2                	mov    %al,%dl
  8025ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025b0:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  8025b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025b5:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  8025b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025bc:	88 c2                	mov    %al,%dl
  8025be:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c1:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8025c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c6:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8025ca:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025ce:	75 14                	jne    8025e4 <alloc_block+0x22f>
  8025d0:	83 ec 04             	sub    $0x4,%esp
  8025d3:	68 50 36 80 00       	push   $0x803650
  8025d8:	6a 70                	push   $0x70
  8025da:	68 73 36 80 00       	push   $0x803673
  8025df:	e8 83 04 00 00       	call   802a67 <_panic>
  8025e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025e7:	c1 e0 04             	shl    $0x4,%eax
  8025ea:	05 60 40 80 00       	add    $0x804060,%eax
  8025ef:	8b 10                	mov    (%eax),%edx
  8025f1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025f4:	89 50 02             	mov    %edx,0x2(%eax)
  8025f7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025fa:	8b 40 02             	mov    0x2(%eax),%eax
  8025fd:	85 c0                	test   %eax,%eax
  8025ff:	74 15                	je     802616 <alloc_block+0x261>
  802601:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802604:	c1 e0 04             	shl    $0x4,%eax
  802607:	05 60 40 80 00       	add    $0x804060,%eax
  80260c:	8b 00                	mov    (%eax),%eax
  80260e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802611:	89 50 06             	mov    %edx,0x6(%eax)
  802614:	eb 11                	jmp    802627 <alloc_block+0x272>
  802616:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802619:	c1 e0 04             	shl    $0x4,%eax
  80261c:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802622:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802625:	89 02                	mov    %eax,(%edx)
  802627:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80262a:	c1 e0 04             	shl    $0x4,%eax
  80262d:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802633:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802636:	89 02                	mov    %eax,(%edx)
  802638:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80263b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802642:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802645:	c1 e0 04             	shl    $0x4,%eax
  802648:	05 6c 40 80 00       	add    $0x80406c,%eax
  80264d:	8b 00                	mov    (%eax),%eax
  80264f:	8d 50 01             	lea    0x1(%eax),%edx
  802652:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802655:	c1 e0 04             	shl    $0x4,%eax
  802658:	05 6c 40 80 00       	add    $0x80406c,%eax
  80265d:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  80265f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802662:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802665:	0f 8f 16 ff ff ff    	jg     802581 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  80266b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80266e:	88 c2                	mov    %al,%dl
  802670:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802673:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802675:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802678:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  80267c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80267f:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802682:	c9                   	leave  
  802683:	c3                   	ret    

00802684 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802684:	55                   	push   %ebp
  802685:	89 e5                	mov    %esp,%ebp
  802687:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80268a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80268e:	0f 84 6e 03 00 00    	je     802a02 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802694:	8b 45 08             	mov    0x8(%ebp),%eax
  802697:	83 e8 0a             	sub    $0xa,%eax
  80269a:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  80269d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026a0:	8a 40 01             	mov    0x1(%eax),%al
  8026a3:	84 c0                	test   %al,%al
  8026a5:	0f 85 5a 03 00 00    	jne    802a05 <free_block+0x381>
			return;

		int current_level = block->level;
  8026ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026ae:	8a 00                	mov    (%eax),%al
  8026b0:	0f b6 c0             	movzbl %al,%eax
  8026b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  8026b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026b9:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8026bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026c0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8026c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8026c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026cc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8026d1:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8026d4:	e9 34 01 00 00       	jmp    80280d <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8026d9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026dc:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8026df:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8026e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026e5:	ba 01 00 00 00       	mov    $0x1,%edx
  8026ea:	88 c1                	mov    %al,%cl
  8026ec:	d3 e2                	shl    %cl,%edx
  8026ee:	89 d0                	mov    %edx,%eax
  8026f0:	33 45 e0             	xor    -0x20(%ebp),%eax
  8026f3:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8026f6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026fc:	01 d0                	add    %edx,%eax
  8026fe:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802701:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802704:	05 00 10 00 00       	add    $0x1000,%eax
  802709:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80270c:	0f 86 07 01 00 00    	jbe    802819 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802712:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802715:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802718:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80271b:	8a 40 01             	mov    0x1(%eax),%al
  80271e:	84 c0                	test   %al,%al
  802720:	0f 84 f4 00 00 00    	je     80281a <free_block+0x196>
  802726:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802729:	8a 00                	mov    (%eax),%al
  80272b:	0f b6 c0             	movzbl %al,%eax
  80272e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802731:	0f 85 e3 00 00 00    	jne    80281a <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802737:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80273b:	75 17                	jne    802754 <free_block+0xd0>
  80273d:	83 ec 04             	sub    $0x4,%esp
  802740:	68 8b 36 80 00       	push   $0x80368b
  802745:	68 9f 00 00 00       	push   $0x9f
  80274a:	68 73 36 80 00       	push   $0x803673
  80274f:	e8 13 03 00 00       	call   802a67 <_panic>
  802754:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802757:	8b 40 02             	mov    0x2(%eax),%eax
  80275a:	85 c0                	test   %eax,%eax
  80275c:	74 11                	je     80276f <free_block+0xeb>
  80275e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802761:	8b 40 02             	mov    0x2(%eax),%eax
  802764:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802767:	8b 52 06             	mov    0x6(%edx),%edx
  80276a:	89 50 06             	mov    %edx,0x6(%eax)
  80276d:	eb 14                	jmp    802783 <free_block+0xff>
  80276f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802772:	8b 40 06             	mov    0x6(%eax),%eax
  802775:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802778:	c1 e2 04             	shl    $0x4,%edx
  80277b:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802781:	89 02                	mov    %eax,(%edx)
  802783:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802786:	8b 40 06             	mov    0x6(%eax),%eax
  802789:	85 c0                	test   %eax,%eax
  80278b:	74 11                	je     80279e <free_block+0x11a>
  80278d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802790:	8b 40 06             	mov    0x6(%eax),%eax
  802793:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802796:	8b 52 02             	mov    0x2(%edx),%edx
  802799:	89 50 02             	mov    %edx,0x2(%eax)
  80279c:	eb 14                	jmp    8027b2 <free_block+0x12e>
  80279e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027a1:	8b 40 02             	mov    0x2(%eax),%eax
  8027a4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027a7:	c1 e2 04             	shl    $0x4,%edx
  8027aa:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8027b0:	89 02                	mov    %eax,(%edx)
  8027b2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027b5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027bc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027bf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c9:	c1 e0 04             	shl    $0x4,%eax
  8027cc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027d1:	8b 00                	mov    (%eax),%eax
  8027d3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027d9:	c1 e0 04             	shl    $0x4,%eax
  8027dc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027e1:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8027e3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8027e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e9:	39 c2                	cmp    %eax,%edx
  8027eb:	73 06                	jae    8027f3 <free_block+0x16f>
				{
					block = buddy;
  8027ed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8027f3:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8027f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027f9:	88 c2                	mov    %al,%dl
  8027fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027fe:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802800:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802803:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802807:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80280a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  80280d:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802811:	0f 8e c2 fe ff ff    	jle    8026d9 <free_block+0x55>
  802817:	eb 01                	jmp    80281a <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802819:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  80281a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80281e:	0f 85 44 01 00 00    	jne    802968 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802824:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802827:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80282a:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80282d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802830:	80 f4 08             	xor    $0x8,%ah
  802833:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802836:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802839:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80283c:	01 d0                	add    %edx,%eax
  80283e:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802841:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802844:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802847:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80284a:	8a 40 01             	mov    0x1(%eax),%al
  80284d:	84 c0                	test   %al,%al
  80284f:	0f 84 a9 00 00 00    	je     8028fe <free_block+0x27a>
  802855:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802858:	8a 00                	mov    (%eax),%al
  80285a:	3c 0b                	cmp    $0xb,%al
  80285c:	0f 85 9c 00 00 00    	jne    8028fe <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802862:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802866:	75 17                	jne    80287f <free_block+0x1fb>
  802868:	83 ec 04             	sub    $0x4,%esp
  80286b:	68 8b 36 80 00       	push   $0x80368b
  802870:	68 bb 00 00 00       	push   $0xbb
  802875:	68 73 36 80 00       	push   $0x803673
  80287a:	e8 e8 01 00 00       	call   802a67 <_panic>
  80287f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802882:	8b 40 02             	mov    0x2(%eax),%eax
  802885:	85 c0                	test   %eax,%eax
  802887:	74 11                	je     80289a <free_block+0x216>
  802889:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80288c:	8b 40 02             	mov    0x2(%eax),%eax
  80288f:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802892:	8b 52 06             	mov    0x6(%edx),%edx
  802895:	89 50 06             	mov    %edx,0x6(%eax)
  802898:	eb 0b                	jmp    8028a5 <free_block+0x221>
  80289a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80289d:	8b 40 06             	mov    0x6(%eax),%eax
  8028a0:	a3 14 41 80 00       	mov    %eax,0x804114
  8028a5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028a8:	8b 40 06             	mov    0x6(%eax),%eax
  8028ab:	85 c0                	test   %eax,%eax
  8028ad:	74 11                	je     8028c0 <free_block+0x23c>
  8028af:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028b2:	8b 40 06             	mov    0x6(%eax),%eax
  8028b5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8028b8:	8b 52 02             	mov    0x2(%edx),%edx
  8028bb:	89 50 02             	mov    %edx,0x2(%eax)
  8028be:	eb 0b                	jmp    8028cb <free_block+0x247>
  8028c0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028c3:	8b 40 02             	mov    0x2(%eax),%eax
  8028c6:	a3 10 41 80 00       	mov    %eax,0x804110
  8028cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028ce:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028d8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028df:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028e4:	48                   	dec    %eax
  8028e5:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8028ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ed:	83 ec 0c             	sub    $0xc,%esp
  8028f0:	50                   	push   %eax
  8028f1:	e8 11 ee ff ff       	call   801707 <delete_buddy_space>
  8028f6:	83 c4 10             	add    $0x10,%esp
  8028f9:	e9 08 01 00 00       	jmp    802a06 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8028fe:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802902:	75 17                	jne    80291b <free_block+0x297>
  802904:	83 ec 04             	sub    $0x4,%esp
  802907:	68 ac 36 80 00       	push   $0x8036ac
  80290c:	68 c0 00 00 00       	push   $0xc0
  802911:	68 73 36 80 00       	push   $0x803673
  802916:	e8 4c 01 00 00       	call   802a67 <_panic>
  80291b:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802921:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802924:	89 50 06             	mov    %edx,0x6(%eax)
  802927:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292a:	8b 40 06             	mov    0x6(%eax),%eax
  80292d:	85 c0                	test   %eax,%eax
  80292f:	74 0d                	je     80293e <free_block+0x2ba>
  802931:	a1 14 41 80 00       	mov    0x804114,%eax
  802936:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802939:	89 50 02             	mov    %edx,0x2(%eax)
  80293c:	eb 08                	jmp    802946 <free_block+0x2c2>
  80293e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802941:	a3 10 41 80 00       	mov    %eax,0x804110
  802946:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802949:	a3 14 41 80 00       	mov    %eax,0x804114
  80294e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802951:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802958:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80295d:	40                   	inc    %eax
  80295e:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802963:	e9 9e 00 00 00       	jmp    802a06 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802968:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80296c:	75 17                	jne    802985 <free_block+0x301>
  80296e:	83 ec 04             	sub    $0x4,%esp
  802971:	68 ac 36 80 00       	push   $0x8036ac
  802976:	68 c5 00 00 00       	push   $0xc5
  80297b:	68 73 36 80 00       	push   $0x803673
  802980:	e8 e2 00 00 00       	call   802a67 <_panic>
  802985:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802988:	c1 e0 04             	shl    $0x4,%eax
  80298b:	05 64 40 80 00       	add    $0x804064,%eax
  802990:	8b 10                	mov    (%eax),%edx
  802992:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802995:	89 50 06             	mov    %edx,0x6(%eax)
  802998:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80299b:	8b 40 06             	mov    0x6(%eax),%eax
  80299e:	85 c0                	test   %eax,%eax
  8029a0:	74 15                	je     8029b7 <free_block+0x333>
  8029a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a5:	c1 e0 04             	shl    $0x4,%eax
  8029a8:	05 64 40 80 00       	add    $0x804064,%eax
  8029ad:	8b 00                	mov    (%eax),%eax
  8029af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029b2:	89 50 02             	mov    %edx,0x2(%eax)
  8029b5:	eb 11                	jmp    8029c8 <free_block+0x344>
  8029b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ba:	c1 e0 04             	shl    $0x4,%eax
  8029bd:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8029c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c6:	89 02                	mov    %eax,(%edx)
  8029c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029cb:	c1 e0 04             	shl    $0x4,%eax
  8029ce:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8029d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d7:	89 02                	mov    %eax,(%edx)
  8029d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029dc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e6:	c1 e0 04             	shl    $0x4,%eax
  8029e9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029ee:	8b 00                	mov    (%eax),%eax
  8029f0:	8d 50 01             	lea    0x1(%eax),%edx
  8029f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f6:	c1 e0 04             	shl    $0x4,%eax
  8029f9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029fe:	89 10                	mov    %edx,(%eax)
  802a00:	eb 04                	jmp    802a06 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802a02:	90                   	nop
  802a03:	eb 01                	jmp    802a06 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802a05:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802a06:	c9                   	leave  
  802a07:	c3                   	ret    

00802a08 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a08:	55                   	push   %ebp
  802a09:	89 e5                	mov    %esp,%ebp
  802a0b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802a0e:	83 ec 04             	sub    $0x4,%esp
  802a11:	68 d0 36 80 00       	push   $0x8036d0
  802a16:	68 d6 00 00 00       	push   $0xd6
  802a1b:	68 73 36 80 00       	push   $0x803673
  802a20:	e8 42 00 00 00       	call   802a67 <_panic>

00802a25 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802a25:	55                   	push   %ebp
  802a26:	89 e5                	mov    %esp,%ebp
  802a28:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2e:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802a31:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802a35:	83 ec 0c             	sub    $0xc,%esp
  802a38:	50                   	push   %eax
  802a39:	e8 00 f5 ff ff       	call   801f3e <sys_cputc>
  802a3e:	83 c4 10             	add    $0x10,%esp
}
  802a41:	90                   	nop
  802a42:	c9                   	leave  
  802a43:	c3                   	ret    

00802a44 <getchar>:


int
getchar(void)
{
  802a44:	55                   	push   %ebp
  802a45:	89 e5                	mov    %esp,%ebp
  802a47:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802a4a:	e8 8e f3 ff ff       	call   801ddd <sys_cgetc>
  802a4f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a52:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802a56:	74 f2                	je     802a4a <getchar+0x6>
	return c;
  802a58:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802a5b:	c9                   	leave  
  802a5c:	c3                   	ret    

00802a5d <iscons>:

int iscons(int fdnum)
{
  802a5d:	55                   	push   %ebp
  802a5e:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802a60:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802a65:	5d                   	pop    %ebp
  802a66:	c3                   	ret    

00802a67 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802a67:	55                   	push   %ebp
  802a68:	89 e5                	mov    %esp,%ebp
  802a6a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802a6d:	8d 45 10             	lea    0x10(%ebp),%eax
  802a70:	83 c0 04             	add    $0x4,%eax
  802a73:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802a76:	a1 48 41 90 00       	mov    0x904148,%eax
  802a7b:	85 c0                	test   %eax,%eax
  802a7d:	74 16                	je     802a95 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802a7f:	a1 48 41 90 00       	mov    0x904148,%eax
  802a84:	83 ec 08             	sub    $0x8,%esp
  802a87:	50                   	push   %eax
  802a88:	68 f4 36 80 00       	push   $0x8036f4
  802a8d:	e8 7f da ff ff       	call   800511 <cprintf>
  802a92:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802a95:	a1 04 40 80 00       	mov    0x804004,%eax
  802a9a:	83 ec 0c             	sub    $0xc,%esp
  802a9d:	ff 75 0c             	pushl  0xc(%ebp)
  802aa0:	ff 75 08             	pushl  0x8(%ebp)
  802aa3:	50                   	push   %eax
  802aa4:	68 fc 36 80 00       	push   $0x8036fc
  802aa9:	6a 74                	push   $0x74
  802aab:	e8 8e da ff ff       	call   80053e <cprintf_colored>
  802ab0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802ab3:	8b 45 10             	mov    0x10(%ebp),%eax
  802ab6:	83 ec 08             	sub    $0x8,%esp
  802ab9:	ff 75 f4             	pushl  -0xc(%ebp)
  802abc:	50                   	push   %eax
  802abd:	e8 e0 d9 ff ff       	call   8004a2 <vcprintf>
  802ac2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802ac5:	83 ec 08             	sub    $0x8,%esp
  802ac8:	6a 00                	push   $0x0
  802aca:	68 24 37 80 00       	push   $0x803724
  802acf:	e8 ce d9 ff ff       	call   8004a2 <vcprintf>
  802ad4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802ad7:	e8 47 d9 ff ff       	call   800423 <exit>

	// should not return here
	while (1) ;
  802adc:	eb fe                	jmp    802adc <_panic+0x75>

00802ade <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802ade:	55                   	push   %ebp
  802adf:	89 e5                	mov    %esp,%ebp
  802ae1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802ae4:	a1 20 40 80 00       	mov    0x804020,%eax
  802ae9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802aef:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af2:	39 c2                	cmp    %eax,%edx
  802af4:	74 14                	je     802b0a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802af6:	83 ec 04             	sub    $0x4,%esp
  802af9:	68 28 37 80 00       	push   $0x803728
  802afe:	6a 26                	push   $0x26
  802b00:	68 74 37 80 00       	push   $0x803774
  802b05:	e8 5d ff ff ff       	call   802a67 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802b0a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802b11:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802b18:	e9 c5 00 00 00       	jmp    802be2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802b1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b20:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b27:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2a:	01 d0                	add    %edx,%eax
  802b2c:	8b 00                	mov    (%eax),%eax
  802b2e:	85 c0                	test   %eax,%eax
  802b30:	75 08                	jne    802b3a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802b32:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802b35:	e9 a5 00 00 00       	jmp    802bdf <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802b3a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802b41:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802b48:	eb 69                	jmp    802bb3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802b4a:	a1 20 40 80 00       	mov    0x804020,%eax
  802b4f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802b55:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802b58:	89 d0                	mov    %edx,%eax
  802b5a:	01 c0                	add    %eax,%eax
  802b5c:	01 d0                	add    %edx,%eax
  802b5e:	c1 e0 03             	shl    $0x3,%eax
  802b61:	01 c8                	add    %ecx,%eax
  802b63:	8a 40 04             	mov    0x4(%eax),%al
  802b66:	84 c0                	test   %al,%al
  802b68:	75 46                	jne    802bb0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802b6a:	a1 20 40 80 00       	mov    0x804020,%eax
  802b6f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802b75:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802b78:	89 d0                	mov    %edx,%eax
  802b7a:	01 c0                	add    %eax,%eax
  802b7c:	01 d0                	add    %edx,%eax
  802b7e:	c1 e0 03             	shl    $0x3,%eax
  802b81:	01 c8                	add    %ecx,%eax
  802b83:	8b 00                	mov    (%eax),%eax
  802b85:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802b88:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b8b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802b90:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802b92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b95:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b9f:	01 c8                	add    %ecx,%eax
  802ba1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802ba3:	39 c2                	cmp    %eax,%edx
  802ba5:	75 09                	jne    802bb0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802ba7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802bae:	eb 15                	jmp    802bc5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bb0:	ff 45 e8             	incl   -0x18(%ebp)
  802bb3:	a1 20 40 80 00       	mov    0x804020,%eax
  802bb8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802bbe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802bc1:	39 c2                	cmp    %eax,%edx
  802bc3:	77 85                	ja     802b4a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802bc5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802bc9:	75 14                	jne    802bdf <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802bcb:	83 ec 04             	sub    $0x4,%esp
  802bce:	68 80 37 80 00       	push   $0x803780
  802bd3:	6a 3a                	push   $0x3a
  802bd5:	68 74 37 80 00       	push   $0x803774
  802bda:	e8 88 fe ff ff       	call   802a67 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802bdf:	ff 45 f0             	incl   -0x10(%ebp)
  802be2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802be8:	0f 8c 2f ff ff ff    	jl     802b1d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802bee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bf5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802bfc:	eb 26                	jmp    802c24 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802bfe:	a1 20 40 80 00       	mov    0x804020,%eax
  802c03:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c09:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802c0c:	89 d0                	mov    %edx,%eax
  802c0e:	01 c0                	add    %eax,%eax
  802c10:	01 d0                	add    %edx,%eax
  802c12:	c1 e0 03             	shl    $0x3,%eax
  802c15:	01 c8                	add    %ecx,%eax
  802c17:	8a 40 04             	mov    0x4(%eax),%al
  802c1a:	3c 01                	cmp    $0x1,%al
  802c1c:	75 03                	jne    802c21 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802c1e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c21:	ff 45 e0             	incl   -0x20(%ebp)
  802c24:	a1 20 40 80 00       	mov    0x804020,%eax
  802c29:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c2f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c32:	39 c2                	cmp    %eax,%edx
  802c34:	77 c8                	ja     802bfe <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802c36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c39:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802c3c:	74 14                	je     802c52 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802c3e:	83 ec 04             	sub    $0x4,%esp
  802c41:	68 d4 37 80 00       	push   $0x8037d4
  802c46:	6a 44                	push   $0x44
  802c48:	68 74 37 80 00       	push   $0x803774
  802c4d:	e8 15 fe ff ff       	call   802a67 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802c52:	90                   	nop
  802c53:	c9                   	leave  
  802c54:	c3                   	ret    
  802c55:	66 90                	xchg   %ax,%ax
  802c57:	90                   	nop

00802c58 <__udivdi3>:
  802c58:	55                   	push   %ebp
  802c59:	57                   	push   %edi
  802c5a:	56                   	push   %esi
  802c5b:	53                   	push   %ebx
  802c5c:	83 ec 1c             	sub    $0x1c,%esp
  802c5f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802c63:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802c67:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802c6b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802c6f:	89 ca                	mov    %ecx,%edx
  802c71:	89 f8                	mov    %edi,%eax
  802c73:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802c77:	85 f6                	test   %esi,%esi
  802c79:	75 2d                	jne    802ca8 <__udivdi3+0x50>
  802c7b:	39 cf                	cmp    %ecx,%edi
  802c7d:	77 65                	ja     802ce4 <__udivdi3+0x8c>
  802c7f:	89 fd                	mov    %edi,%ebp
  802c81:	85 ff                	test   %edi,%edi
  802c83:	75 0b                	jne    802c90 <__udivdi3+0x38>
  802c85:	b8 01 00 00 00       	mov    $0x1,%eax
  802c8a:	31 d2                	xor    %edx,%edx
  802c8c:	f7 f7                	div    %edi
  802c8e:	89 c5                	mov    %eax,%ebp
  802c90:	31 d2                	xor    %edx,%edx
  802c92:	89 c8                	mov    %ecx,%eax
  802c94:	f7 f5                	div    %ebp
  802c96:	89 c1                	mov    %eax,%ecx
  802c98:	89 d8                	mov    %ebx,%eax
  802c9a:	f7 f5                	div    %ebp
  802c9c:	89 cf                	mov    %ecx,%edi
  802c9e:	89 fa                	mov    %edi,%edx
  802ca0:	83 c4 1c             	add    $0x1c,%esp
  802ca3:	5b                   	pop    %ebx
  802ca4:	5e                   	pop    %esi
  802ca5:	5f                   	pop    %edi
  802ca6:	5d                   	pop    %ebp
  802ca7:	c3                   	ret    
  802ca8:	39 ce                	cmp    %ecx,%esi
  802caa:	77 28                	ja     802cd4 <__udivdi3+0x7c>
  802cac:	0f bd fe             	bsr    %esi,%edi
  802caf:	83 f7 1f             	xor    $0x1f,%edi
  802cb2:	75 40                	jne    802cf4 <__udivdi3+0x9c>
  802cb4:	39 ce                	cmp    %ecx,%esi
  802cb6:	72 0a                	jb     802cc2 <__udivdi3+0x6a>
  802cb8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802cbc:	0f 87 9e 00 00 00    	ja     802d60 <__udivdi3+0x108>
  802cc2:	b8 01 00 00 00       	mov    $0x1,%eax
  802cc7:	89 fa                	mov    %edi,%edx
  802cc9:	83 c4 1c             	add    $0x1c,%esp
  802ccc:	5b                   	pop    %ebx
  802ccd:	5e                   	pop    %esi
  802cce:	5f                   	pop    %edi
  802ccf:	5d                   	pop    %ebp
  802cd0:	c3                   	ret    
  802cd1:	8d 76 00             	lea    0x0(%esi),%esi
  802cd4:	31 ff                	xor    %edi,%edi
  802cd6:	31 c0                	xor    %eax,%eax
  802cd8:	89 fa                	mov    %edi,%edx
  802cda:	83 c4 1c             	add    $0x1c,%esp
  802cdd:	5b                   	pop    %ebx
  802cde:	5e                   	pop    %esi
  802cdf:	5f                   	pop    %edi
  802ce0:	5d                   	pop    %ebp
  802ce1:	c3                   	ret    
  802ce2:	66 90                	xchg   %ax,%ax
  802ce4:	89 d8                	mov    %ebx,%eax
  802ce6:	f7 f7                	div    %edi
  802ce8:	31 ff                	xor    %edi,%edi
  802cea:	89 fa                	mov    %edi,%edx
  802cec:	83 c4 1c             	add    $0x1c,%esp
  802cef:	5b                   	pop    %ebx
  802cf0:	5e                   	pop    %esi
  802cf1:	5f                   	pop    %edi
  802cf2:	5d                   	pop    %ebp
  802cf3:	c3                   	ret    
  802cf4:	bd 20 00 00 00       	mov    $0x20,%ebp
  802cf9:	89 eb                	mov    %ebp,%ebx
  802cfb:	29 fb                	sub    %edi,%ebx
  802cfd:	89 f9                	mov    %edi,%ecx
  802cff:	d3 e6                	shl    %cl,%esi
  802d01:	89 c5                	mov    %eax,%ebp
  802d03:	88 d9                	mov    %bl,%cl
  802d05:	d3 ed                	shr    %cl,%ebp
  802d07:	89 e9                	mov    %ebp,%ecx
  802d09:	09 f1                	or     %esi,%ecx
  802d0b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802d0f:	89 f9                	mov    %edi,%ecx
  802d11:	d3 e0                	shl    %cl,%eax
  802d13:	89 c5                	mov    %eax,%ebp
  802d15:	89 d6                	mov    %edx,%esi
  802d17:	88 d9                	mov    %bl,%cl
  802d19:	d3 ee                	shr    %cl,%esi
  802d1b:	89 f9                	mov    %edi,%ecx
  802d1d:	d3 e2                	shl    %cl,%edx
  802d1f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d23:	88 d9                	mov    %bl,%cl
  802d25:	d3 e8                	shr    %cl,%eax
  802d27:	09 c2                	or     %eax,%edx
  802d29:	89 d0                	mov    %edx,%eax
  802d2b:	89 f2                	mov    %esi,%edx
  802d2d:	f7 74 24 0c          	divl   0xc(%esp)
  802d31:	89 d6                	mov    %edx,%esi
  802d33:	89 c3                	mov    %eax,%ebx
  802d35:	f7 e5                	mul    %ebp
  802d37:	39 d6                	cmp    %edx,%esi
  802d39:	72 19                	jb     802d54 <__udivdi3+0xfc>
  802d3b:	74 0b                	je     802d48 <__udivdi3+0xf0>
  802d3d:	89 d8                	mov    %ebx,%eax
  802d3f:	31 ff                	xor    %edi,%edi
  802d41:	e9 58 ff ff ff       	jmp    802c9e <__udivdi3+0x46>
  802d46:	66 90                	xchg   %ax,%ax
  802d48:	8b 54 24 08          	mov    0x8(%esp),%edx
  802d4c:	89 f9                	mov    %edi,%ecx
  802d4e:	d3 e2                	shl    %cl,%edx
  802d50:	39 c2                	cmp    %eax,%edx
  802d52:	73 e9                	jae    802d3d <__udivdi3+0xe5>
  802d54:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802d57:	31 ff                	xor    %edi,%edi
  802d59:	e9 40 ff ff ff       	jmp    802c9e <__udivdi3+0x46>
  802d5e:	66 90                	xchg   %ax,%ax
  802d60:	31 c0                	xor    %eax,%eax
  802d62:	e9 37 ff ff ff       	jmp    802c9e <__udivdi3+0x46>
  802d67:	90                   	nop

00802d68 <__umoddi3>:
  802d68:	55                   	push   %ebp
  802d69:	57                   	push   %edi
  802d6a:	56                   	push   %esi
  802d6b:	53                   	push   %ebx
  802d6c:	83 ec 1c             	sub    $0x1c,%esp
  802d6f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802d73:	8b 74 24 34          	mov    0x34(%esp),%esi
  802d77:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802d7b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802d7f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802d83:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802d87:	89 f3                	mov    %esi,%ebx
  802d89:	89 fa                	mov    %edi,%edx
  802d8b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802d8f:	89 34 24             	mov    %esi,(%esp)
  802d92:	85 c0                	test   %eax,%eax
  802d94:	75 1a                	jne    802db0 <__umoddi3+0x48>
  802d96:	39 f7                	cmp    %esi,%edi
  802d98:	0f 86 a2 00 00 00    	jbe    802e40 <__umoddi3+0xd8>
  802d9e:	89 c8                	mov    %ecx,%eax
  802da0:	89 f2                	mov    %esi,%edx
  802da2:	f7 f7                	div    %edi
  802da4:	89 d0                	mov    %edx,%eax
  802da6:	31 d2                	xor    %edx,%edx
  802da8:	83 c4 1c             	add    $0x1c,%esp
  802dab:	5b                   	pop    %ebx
  802dac:	5e                   	pop    %esi
  802dad:	5f                   	pop    %edi
  802dae:	5d                   	pop    %ebp
  802daf:	c3                   	ret    
  802db0:	39 f0                	cmp    %esi,%eax
  802db2:	0f 87 ac 00 00 00    	ja     802e64 <__umoddi3+0xfc>
  802db8:	0f bd e8             	bsr    %eax,%ebp
  802dbb:	83 f5 1f             	xor    $0x1f,%ebp
  802dbe:	0f 84 ac 00 00 00    	je     802e70 <__umoddi3+0x108>
  802dc4:	bf 20 00 00 00       	mov    $0x20,%edi
  802dc9:	29 ef                	sub    %ebp,%edi
  802dcb:	89 fe                	mov    %edi,%esi
  802dcd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802dd1:	89 e9                	mov    %ebp,%ecx
  802dd3:	d3 e0                	shl    %cl,%eax
  802dd5:	89 d7                	mov    %edx,%edi
  802dd7:	89 f1                	mov    %esi,%ecx
  802dd9:	d3 ef                	shr    %cl,%edi
  802ddb:	09 c7                	or     %eax,%edi
  802ddd:	89 e9                	mov    %ebp,%ecx
  802ddf:	d3 e2                	shl    %cl,%edx
  802de1:	89 14 24             	mov    %edx,(%esp)
  802de4:	89 d8                	mov    %ebx,%eax
  802de6:	d3 e0                	shl    %cl,%eax
  802de8:	89 c2                	mov    %eax,%edx
  802dea:	8b 44 24 08          	mov    0x8(%esp),%eax
  802dee:	d3 e0                	shl    %cl,%eax
  802df0:	89 44 24 04          	mov    %eax,0x4(%esp)
  802df4:	8b 44 24 08          	mov    0x8(%esp),%eax
  802df8:	89 f1                	mov    %esi,%ecx
  802dfa:	d3 e8                	shr    %cl,%eax
  802dfc:	09 d0                	or     %edx,%eax
  802dfe:	d3 eb                	shr    %cl,%ebx
  802e00:	89 da                	mov    %ebx,%edx
  802e02:	f7 f7                	div    %edi
  802e04:	89 d3                	mov    %edx,%ebx
  802e06:	f7 24 24             	mull   (%esp)
  802e09:	89 c6                	mov    %eax,%esi
  802e0b:	89 d1                	mov    %edx,%ecx
  802e0d:	39 d3                	cmp    %edx,%ebx
  802e0f:	0f 82 87 00 00 00    	jb     802e9c <__umoddi3+0x134>
  802e15:	0f 84 91 00 00 00    	je     802eac <__umoddi3+0x144>
  802e1b:	8b 54 24 04          	mov    0x4(%esp),%edx
  802e1f:	29 f2                	sub    %esi,%edx
  802e21:	19 cb                	sbb    %ecx,%ebx
  802e23:	89 d8                	mov    %ebx,%eax
  802e25:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802e29:	d3 e0                	shl    %cl,%eax
  802e2b:	89 e9                	mov    %ebp,%ecx
  802e2d:	d3 ea                	shr    %cl,%edx
  802e2f:	09 d0                	or     %edx,%eax
  802e31:	89 e9                	mov    %ebp,%ecx
  802e33:	d3 eb                	shr    %cl,%ebx
  802e35:	89 da                	mov    %ebx,%edx
  802e37:	83 c4 1c             	add    $0x1c,%esp
  802e3a:	5b                   	pop    %ebx
  802e3b:	5e                   	pop    %esi
  802e3c:	5f                   	pop    %edi
  802e3d:	5d                   	pop    %ebp
  802e3e:	c3                   	ret    
  802e3f:	90                   	nop
  802e40:	89 fd                	mov    %edi,%ebp
  802e42:	85 ff                	test   %edi,%edi
  802e44:	75 0b                	jne    802e51 <__umoddi3+0xe9>
  802e46:	b8 01 00 00 00       	mov    $0x1,%eax
  802e4b:	31 d2                	xor    %edx,%edx
  802e4d:	f7 f7                	div    %edi
  802e4f:	89 c5                	mov    %eax,%ebp
  802e51:	89 f0                	mov    %esi,%eax
  802e53:	31 d2                	xor    %edx,%edx
  802e55:	f7 f5                	div    %ebp
  802e57:	89 c8                	mov    %ecx,%eax
  802e59:	f7 f5                	div    %ebp
  802e5b:	89 d0                	mov    %edx,%eax
  802e5d:	e9 44 ff ff ff       	jmp    802da6 <__umoddi3+0x3e>
  802e62:	66 90                	xchg   %ax,%ax
  802e64:	89 c8                	mov    %ecx,%eax
  802e66:	89 f2                	mov    %esi,%edx
  802e68:	83 c4 1c             	add    $0x1c,%esp
  802e6b:	5b                   	pop    %ebx
  802e6c:	5e                   	pop    %esi
  802e6d:	5f                   	pop    %edi
  802e6e:	5d                   	pop    %ebp
  802e6f:	c3                   	ret    
  802e70:	3b 04 24             	cmp    (%esp),%eax
  802e73:	72 06                	jb     802e7b <__umoddi3+0x113>
  802e75:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802e79:	77 0f                	ja     802e8a <__umoddi3+0x122>
  802e7b:	89 f2                	mov    %esi,%edx
  802e7d:	29 f9                	sub    %edi,%ecx
  802e7f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802e83:	89 14 24             	mov    %edx,(%esp)
  802e86:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e8a:	8b 44 24 04          	mov    0x4(%esp),%eax
  802e8e:	8b 14 24             	mov    (%esp),%edx
  802e91:	83 c4 1c             	add    $0x1c,%esp
  802e94:	5b                   	pop    %ebx
  802e95:	5e                   	pop    %esi
  802e96:	5f                   	pop    %edi
  802e97:	5d                   	pop    %ebp
  802e98:	c3                   	ret    
  802e99:	8d 76 00             	lea    0x0(%esi),%esi
  802e9c:	2b 04 24             	sub    (%esp),%eax
  802e9f:	19 fa                	sbb    %edi,%edx
  802ea1:	89 d1                	mov    %edx,%ecx
  802ea3:	89 c6                	mov    %eax,%esi
  802ea5:	e9 71 ff ff ff       	jmp    802e1b <__umoddi3+0xb3>
  802eaa:	66 90                	xchg   %ax,%ax
  802eac:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802eb0:	72 ea                	jb     802e9c <__umoddi3+0x134>
  802eb2:	89 d9                	mov    %ebx,%ecx
  802eb4:	e9 62 ff ff ff       	jmp    802e1b <__umoddi3+0xb3>
