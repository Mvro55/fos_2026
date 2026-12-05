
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
  800052:	68 60 28 80 00       	push   $0x802860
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
  800083:	e8 e9 15 00 00       	call   801671 <malloc>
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
  8000db:	e8 bf 15 00 00       	call   80169f <free>
  8000e0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000e6:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ec:	68 7e 28 80 00       	push   $0x80287e
  8000f1:	e8 8d 04 00 00       	call   800583 <atomic_cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000f9:	e8 17 1a 00 00       	call   801b15 <inctst>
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
  8001c1:	e8 47 18 00 00       	call   801a0d <sys_getenvindex>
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
  800232:	bb 0f 2a 80 00       	mov    $0x802a0f,%ebx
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
  80026a:	e8 9e 19 00 00       	call   801c0d <sys_utilities>
  80026f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800272:	e8 1e 15 00 00       	call   801795 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	68 ac 28 80 00       	push   $0x8028ac
  80027f:	e8 8d 02 00 00       	call   800511 <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800287:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80028a:	85 c0                	test   %eax,%eax
  80028c:	74 58                	je     8002e6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80028e:	e8 98 19 00 00       	call   801c2b <sys_get_optimal_num_faults>
  800293:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800296:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80029c:	bb 73 2a 80 00       	mov    $0x802a73,%ebx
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
  8002c9:	e8 3f 19 00 00       	call   801c0d <sys_utilities>
  8002ce:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d7:	68 d4 28 80 00       	push   $0x8028d4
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
  800301:	68 f8 28 80 00       	push   $0x8028f8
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
  800332:	68 24 29 80 00       	push   $0x802924
  800337:	e8 d5 01 00 00       	call   800511 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80033f:	a1 20 40 80 00       	mov    0x804020,%eax
  800344:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80034a:	83 ec 08             	sub    $0x8,%esp
  80034d:	50                   	push   %eax
  80034e:	68 81 29 80 00       	push   $0x802981
  800353:	e8 b9 01 00 00       	call   800511 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 9a 29 80 00       	push   $0x80299a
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
  80038c:	68 b6 29 80 00       	push   $0x8029b6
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
  8003a5:	68 c5 29 80 00       	push   $0x8029c5
  8003aa:	e8 62 01 00 00       	call   800511 <cprintf>
  8003af:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003b2:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b7:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003bd:	83 ec 08             	sub    $0x8,%esp
  8003c0:	50                   	push   %eax
  8003c1:	68 cc 29 80 00       	push   $0x8029cc
  8003c6:	e8 46 01 00 00       	call   800511 <cprintf>
  8003cb:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003ce:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d3:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	50                   	push   %eax
  8003dd:	68 ec 29 80 00       	push   $0x8029ec
  8003e2:	e8 2a 01 00 00       	call   800511 <cprintf>
  8003e7:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ea:	83 ec 0c             	sub    $0xc,%esp
  8003ed:	68 ac 28 80 00       	push   $0x8028ac
  8003f2:	e8 1a 01 00 00       	call   800511 <cprintf>
  8003f7:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003fa:	e8 b0 13 00 00       	call   8017af <sys_unlock_cons>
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
  800418:	e8 bc 15 00 00       	call   8019d9 <sys_destroy_env>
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
  800429:	e8 11 16 00 00       	call   801a3f <sys_exit_env>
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
  80047c:	e8 d0 12 00 00       	call   801751 <sys_cputs>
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
  8004fa:	e8 52 12 00 00       	call   801751 <sys_cputs>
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
  800589:	e8 07 12 00 00       	call   801795 <sys_lock_cons>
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
  8005a9:	e8 01 12 00 00       	call   8017af <sys_unlock_cons>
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
  8005f3:	e8 fc 1f 00 00       	call   8025f4 <__udivdi3>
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
  800643:	e8 bc 20 00 00       	call   802704 <__umoddi3>
  800648:	83 c4 10             	add    $0x10,%esp
  80064b:	05 f4 2c 80 00       	add    $0x802cf4,%eax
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
  80079e:	8b 04 85 18 2d 80 00 	mov    0x802d18(,%eax,4),%eax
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
  80087f:	8b 34 9d 60 2b 80 00 	mov    0x802b60(,%ebx,4),%esi
  800886:	85 f6                	test   %esi,%esi
  800888:	75 19                	jne    8008a3 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80088a:	53                   	push   %ebx
  80088b:	68 05 2d 80 00       	push   $0x802d05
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
  8008a4:	68 0e 2d 80 00       	push   $0x802d0e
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
  8008d1:	be 11 2d 80 00       	mov    $0x802d11,%esi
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
  800bfc:	68 88 2e 80 00       	push   $0x802e88
  800c01:	e8 0b f9 ff ff       	call   800511 <cprintf>
  800c06:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800c09:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800c10:	83 ec 0c             	sub    $0xc,%esp
  800c13:	6a 00                	push   $0x0
  800c15:	e8 e2 17 00 00       	call   8023fc <iscons>
  800c1a:	83 c4 10             	add    $0x10,%esp
  800c1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800c20:	e8 be 17 00 00       	call   8023e3 <getchar>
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
  800c3e:	68 8b 2e 80 00       	push   $0x802e8b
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
  800c6b:	e8 54 17 00 00       	call   8023c4 <cputchar>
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
  800ca2:	e8 1d 17 00 00       	call   8023c4 <cputchar>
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
  800ccb:	e8 f4 16 00 00       	call   8023c4 <cputchar>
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
  800cef:	e8 a1 0a 00 00       	call   801795 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cf4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cf8:	74 13                	je     800d0d <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cfa:	83 ec 08             	sub    $0x8,%esp
  800cfd:	ff 75 08             	pushl  0x8(%ebp)
  800d00:	68 88 2e 80 00       	push   $0x802e88
  800d05:	e8 07 f8 ff ff       	call   800511 <cprintf>
  800d0a:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800d0d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800d14:	83 ec 0c             	sub    $0xc,%esp
  800d17:	6a 00                	push   $0x0
  800d19:	e8 de 16 00 00       	call   8023fc <iscons>
  800d1e:	83 c4 10             	add    $0x10,%esp
  800d21:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800d24:	e8 ba 16 00 00       	call   8023e3 <getchar>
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
  800d42:	68 8b 2e 80 00       	push   $0x802e8b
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
  800d6f:	e8 50 16 00 00       	call   8023c4 <cputchar>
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
  800da6:	e8 19 16 00 00       	call   8023c4 <cputchar>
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
  800dcf:	e8 f0 15 00 00       	call   8023c4 <cputchar>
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
  800dea:	e8 c0 09 00 00       	call   8017af <sys_unlock_cons>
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
  80160d:	e8 87 06 00 00       	call   801c99 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801612:	e8 31 05 00 00       	call   801b48 <sys_get_uheap_strategy>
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
  801640:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801643:	83 ec 04             	sub    $0x4,%esp
  801646:	68 9c 2e 80 00       	push   $0x802e9c
  80164b:	6a 25                	push   $0x25
  80164d:	68 cd 2e 80 00       	push   $0x802ecd
  801652:	e8 af 0d 00 00       	call   802406 <_panic>

00801657 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801657:	55                   	push   %ebp
  801658:	89 e5                	mov    %esp,%ebp
  80165a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  80165d:	83 ec 04             	sub    $0x4,%esp
  801660:	68 dc 2e 80 00       	push   $0x802edc
  801665:	6a 2f                	push   $0x2f
  801667:	68 cd 2e 80 00       	push   $0x802ecd
  80166c:	e8 95 0d 00 00       	call   802406 <_panic>

00801671 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801671:	55                   	push   %ebp
  801672:	89 e5                	mov    %esp,%ebp
  801674:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801677:	e8 82 ff ff ff       	call   8015fe <uheap_init>
	if (size == 0) return NULL ;
  80167c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801680:	75 07                	jne    801689 <malloc+0x18>
  801682:	b8 00 00 00 00       	mov    $0x0,%eax
  801687:	eb 14                	jmp    80169d <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801689:	83 ec 04             	sub    $0x4,%esp
  80168c:	68 10 2f 80 00       	push   $0x802f10
  801691:	6a 43                	push   $0x43
  801693:	68 cd 2e 80 00       	push   $0x802ecd
  801698:	e8 69 0d 00 00       	call   802406 <_panic>
}
  80169d:	c9                   	leave  
  80169e:	c3                   	ret    

0080169f <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80169f:	55                   	push   %ebp
  8016a0:	89 e5                	mov    %esp,%ebp
  8016a2:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  8016a5:	83 ec 04             	sub    $0x4,%esp
  8016a8:	68 38 2f 80 00       	push   $0x802f38
  8016ad:	6a 4e                	push   $0x4e
  8016af:	68 cd 2e 80 00       	push   $0x802ecd
  8016b4:	e8 4d 0d 00 00       	call   802406 <_panic>

008016b9 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8016b9:	55                   	push   %ebp
  8016ba:	89 e5                	mov    %esp,%ebp
  8016bc:	83 ec 18             	sub    $0x18,%esp
  8016bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c2:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016c5:	e8 34 ff ff ff       	call   8015fe <uheap_init>
	if (size == 0) return NULL ;
  8016ca:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8016ce:	75 07                	jne    8016d7 <smalloc+0x1e>
  8016d0:	b8 00 00 00 00       	mov    $0x0,%eax
  8016d5:	eb 14                	jmp    8016eb <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8016d7:	83 ec 04             	sub    $0x4,%esp
  8016da:	68 5c 2f 80 00       	push   $0x802f5c
  8016df:	6a 5f                	push   $0x5f
  8016e1:	68 cd 2e 80 00       	push   $0x802ecd
  8016e6:	e8 1b 0d 00 00       	call   802406 <_panic>
}
  8016eb:	c9                   	leave  
  8016ec:	c3                   	ret    

008016ed <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8016ed:	55                   	push   %ebp
  8016ee:	89 e5                	mov    %esp,%ebp
  8016f0:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016f3:	e8 06 ff ff ff       	call   8015fe <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8016f8:	83 ec 04             	sub    $0x4,%esp
  8016fb:	68 84 2f 80 00       	push   $0x802f84
  801700:	6a 6f                	push   $0x6f
  801702:	68 cd 2e 80 00       	push   $0x802ecd
  801707:	e8 fa 0c 00 00       	call   802406 <_panic>

0080170c <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80170c:	55                   	push   %ebp
  80170d:	89 e5                	mov    %esp,%ebp
  80170f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801712:	83 ec 04             	sub    $0x4,%esp
  801715:	68 a8 2f 80 00       	push   $0x802fa8
  80171a:	6a 7e                	push   $0x7e
  80171c:	68 cd 2e 80 00       	push   $0x802ecd
  801721:	e8 e0 0c 00 00       	call   802406 <_panic>

00801726 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801726:	55                   	push   %ebp
  801727:	89 e5                	mov    %esp,%ebp
  801729:	57                   	push   %edi
  80172a:	56                   	push   %esi
  80172b:	53                   	push   %ebx
  80172c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80172f:	8b 45 08             	mov    0x8(%ebp),%eax
  801732:	8b 55 0c             	mov    0xc(%ebp),%edx
  801735:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801738:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80173b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80173e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801741:	cd 30                	int    $0x30
  801743:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801746:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801749:	83 c4 10             	add    $0x10,%esp
  80174c:	5b                   	pop    %ebx
  80174d:	5e                   	pop    %esi
  80174e:	5f                   	pop    %edi
  80174f:	5d                   	pop    %ebp
  801750:	c3                   	ret    

00801751 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801751:	55                   	push   %ebp
  801752:	89 e5                	mov    %esp,%ebp
  801754:	83 ec 04             	sub    $0x4,%esp
  801757:	8b 45 10             	mov    0x10(%ebp),%eax
  80175a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80175d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801760:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801764:	8b 45 08             	mov    0x8(%ebp),%eax
  801767:	6a 00                	push   $0x0
  801769:	51                   	push   %ecx
  80176a:	52                   	push   %edx
  80176b:	ff 75 0c             	pushl  0xc(%ebp)
  80176e:	50                   	push   %eax
  80176f:	6a 00                	push   $0x0
  801771:	e8 b0 ff ff ff       	call   801726 <syscall>
  801776:	83 c4 18             	add    $0x18,%esp
}
  801779:	90                   	nop
  80177a:	c9                   	leave  
  80177b:	c3                   	ret    

0080177c <sys_cgetc>:

int
sys_cgetc(void)
{
  80177c:	55                   	push   %ebp
  80177d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80177f:	6a 00                	push   $0x0
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	6a 02                	push   $0x2
  80178b:	e8 96 ff ff ff       	call   801726 <syscall>
  801790:	83 c4 18             	add    $0x18,%esp
}
  801793:	c9                   	leave  
  801794:	c3                   	ret    

00801795 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801795:	55                   	push   %ebp
  801796:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801798:	6a 00                	push   $0x0
  80179a:	6a 00                	push   $0x0
  80179c:	6a 00                	push   $0x0
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 03                	push   $0x3
  8017a4:	e8 7d ff ff ff       	call   801726 <syscall>
  8017a9:	83 c4 18             	add    $0x18,%esp
}
  8017ac:	90                   	nop
  8017ad:	c9                   	leave  
  8017ae:	c3                   	ret    

008017af <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8017af:	55                   	push   %ebp
  8017b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8017b2:	6a 00                	push   $0x0
  8017b4:	6a 00                	push   $0x0
  8017b6:	6a 00                	push   $0x0
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 00                	push   $0x0
  8017bc:	6a 04                	push   $0x4
  8017be:	e8 63 ff ff ff       	call   801726 <syscall>
  8017c3:	83 c4 18             	add    $0x18,%esp
}
  8017c6:	90                   	nop
  8017c7:	c9                   	leave  
  8017c8:	c3                   	ret    

008017c9 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8017c9:	55                   	push   %ebp
  8017ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8017cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d2:	6a 00                	push   $0x0
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	52                   	push   %edx
  8017d9:	50                   	push   %eax
  8017da:	6a 08                	push   $0x8
  8017dc:	e8 45 ff ff ff       	call   801726 <syscall>
  8017e1:	83 c4 18             	add    $0x18,%esp
}
  8017e4:	c9                   	leave  
  8017e5:	c3                   	ret    

008017e6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017e6:	55                   	push   %ebp
  8017e7:	89 e5                	mov    %esp,%ebp
  8017e9:	56                   	push   %esi
  8017ea:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017eb:	8b 75 18             	mov    0x18(%ebp),%esi
  8017ee:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017f1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fa:	56                   	push   %esi
  8017fb:	53                   	push   %ebx
  8017fc:	51                   	push   %ecx
  8017fd:	52                   	push   %edx
  8017fe:	50                   	push   %eax
  8017ff:	6a 09                	push   $0x9
  801801:	e8 20 ff ff ff       	call   801726 <syscall>
  801806:	83 c4 18             	add    $0x18,%esp
}
  801809:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80180c:	5b                   	pop    %ebx
  80180d:	5e                   	pop    %esi
  80180e:	5d                   	pop    %ebp
  80180f:	c3                   	ret    

00801810 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801810:	55                   	push   %ebp
  801811:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	ff 75 08             	pushl  0x8(%ebp)
  80181e:	6a 0a                	push   $0xa
  801820:	e8 01 ff ff ff       	call   801726 <syscall>
  801825:	83 c4 18             	add    $0x18,%esp
}
  801828:	c9                   	leave  
  801829:	c3                   	ret    

0080182a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80182a:	55                   	push   %ebp
  80182b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	ff 75 0c             	pushl  0xc(%ebp)
  801836:	ff 75 08             	pushl  0x8(%ebp)
  801839:	6a 0b                	push   $0xb
  80183b:	e8 e6 fe ff ff       	call   801726 <syscall>
  801840:	83 c4 18             	add    $0x18,%esp
}
  801843:	c9                   	leave  
  801844:	c3                   	ret    

00801845 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801845:	55                   	push   %ebp
  801846:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 0c                	push   $0xc
  801854:	e8 cd fe ff ff       	call   801726 <syscall>
  801859:	83 c4 18             	add    $0x18,%esp
}
  80185c:	c9                   	leave  
  80185d:	c3                   	ret    

0080185e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80185e:	55                   	push   %ebp
  80185f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 0d                	push   $0xd
  80186d:	e8 b4 fe ff ff       	call   801726 <syscall>
  801872:	83 c4 18             	add    $0x18,%esp
}
  801875:	c9                   	leave  
  801876:	c3                   	ret    

00801877 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801877:	55                   	push   %ebp
  801878:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	6a 0e                	push   $0xe
  801886:	e8 9b fe ff ff       	call   801726 <syscall>
  80188b:	83 c4 18             	add    $0x18,%esp
}
  80188e:	c9                   	leave  
  80188f:	c3                   	ret    

00801890 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801890:	55                   	push   %ebp
  801891:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801893:	6a 00                	push   $0x0
  801895:	6a 00                	push   $0x0
  801897:	6a 00                	push   $0x0
  801899:	6a 00                	push   $0x0
  80189b:	6a 00                	push   $0x0
  80189d:	6a 0f                	push   $0xf
  80189f:	e8 82 fe ff ff       	call   801726 <syscall>
  8018a4:	83 c4 18             	add    $0x18,%esp
}
  8018a7:	c9                   	leave  
  8018a8:	c3                   	ret    

008018a9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8018a9:	55                   	push   %ebp
  8018aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8018ac:	6a 00                	push   $0x0
  8018ae:	6a 00                	push   $0x0
  8018b0:	6a 00                	push   $0x0
  8018b2:	6a 00                	push   $0x0
  8018b4:	ff 75 08             	pushl  0x8(%ebp)
  8018b7:	6a 10                	push   $0x10
  8018b9:	e8 68 fe ff ff       	call   801726 <syscall>
  8018be:	83 c4 18             	add    $0x18,%esp
}
  8018c1:	c9                   	leave  
  8018c2:	c3                   	ret    

008018c3 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8018c3:	55                   	push   %ebp
  8018c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8018c6:	6a 00                	push   $0x0
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 11                	push   $0x11
  8018d2:	e8 4f fe ff ff       	call   801726 <syscall>
  8018d7:	83 c4 18             	add    $0x18,%esp
}
  8018da:	90                   	nop
  8018db:	c9                   	leave  
  8018dc:	c3                   	ret    

008018dd <sys_cputc>:

void
sys_cputc(const char c)
{
  8018dd:	55                   	push   %ebp
  8018de:	89 e5                	mov    %esp,%ebp
  8018e0:	83 ec 04             	sub    $0x4,%esp
  8018e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018e9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 00                	push   $0x0
  8018f3:	6a 00                	push   $0x0
  8018f5:	50                   	push   %eax
  8018f6:	6a 01                	push   $0x1
  8018f8:	e8 29 fe ff ff       	call   801726 <syscall>
  8018fd:	83 c4 18             	add    $0x18,%esp
}
  801900:	90                   	nop
  801901:	c9                   	leave  
  801902:	c3                   	ret    

00801903 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801903:	55                   	push   %ebp
  801904:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	6a 00                	push   $0x0
  80190e:	6a 00                	push   $0x0
  801910:	6a 14                	push   $0x14
  801912:	e8 0f fe ff ff       	call   801726 <syscall>
  801917:	83 c4 18             	add    $0x18,%esp
}
  80191a:	90                   	nop
  80191b:	c9                   	leave  
  80191c:	c3                   	ret    

0080191d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80191d:	55                   	push   %ebp
  80191e:	89 e5                	mov    %esp,%ebp
  801920:	83 ec 04             	sub    $0x4,%esp
  801923:	8b 45 10             	mov    0x10(%ebp),%eax
  801926:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801929:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80192c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801930:	8b 45 08             	mov    0x8(%ebp),%eax
  801933:	6a 00                	push   $0x0
  801935:	51                   	push   %ecx
  801936:	52                   	push   %edx
  801937:	ff 75 0c             	pushl  0xc(%ebp)
  80193a:	50                   	push   %eax
  80193b:	6a 15                	push   $0x15
  80193d:	e8 e4 fd ff ff       	call   801726 <syscall>
  801942:	83 c4 18             	add    $0x18,%esp
}
  801945:	c9                   	leave  
  801946:	c3                   	ret    

00801947 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801947:	55                   	push   %ebp
  801948:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80194a:	8b 55 10             	mov    0x10(%ebp),%edx
  80194d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801950:	6a 00                	push   $0x0
  801952:	6a 00                	push   $0x0
  801954:	52                   	push   %edx
  801955:	50                   	push   %eax
  801956:	ff 75 08             	pushl  0x8(%ebp)
  801959:	6a 16                	push   $0x16
  80195b:	e8 c6 fd ff ff       	call   801726 <syscall>
  801960:	83 c4 18             	add    $0x18,%esp
}
  801963:	c9                   	leave  
  801964:	c3                   	ret    

00801965 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801965:	55                   	push   %ebp
  801966:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801968:	8b 55 0c             	mov    0xc(%ebp),%edx
  80196b:	8b 45 08             	mov    0x8(%ebp),%eax
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	52                   	push   %edx
  801975:	50                   	push   %eax
  801976:	6a 17                	push   $0x17
  801978:	e8 a9 fd ff ff       	call   801726 <syscall>
  80197d:	83 c4 18             	add    $0x18,%esp
}
  801980:	c9                   	leave  
  801981:	c3                   	ret    

00801982 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801982:	55                   	push   %ebp
  801983:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801985:	8b 55 0c             	mov    0xc(%ebp),%edx
  801988:	8b 45 08             	mov    0x8(%ebp),%eax
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	52                   	push   %edx
  801992:	50                   	push   %eax
  801993:	6a 18                	push   $0x18
  801995:	e8 8c fd ff ff       	call   801726 <syscall>
  80199a:	83 c4 18             	add    $0x18,%esp
}
  80199d:	c9                   	leave  
  80199e:	c3                   	ret    

0080199f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80199f:	55                   	push   %ebp
  8019a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8019a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a5:	6a 00                	push   $0x0
  8019a7:	ff 75 14             	pushl  0x14(%ebp)
  8019aa:	ff 75 10             	pushl  0x10(%ebp)
  8019ad:	ff 75 0c             	pushl  0xc(%ebp)
  8019b0:	50                   	push   %eax
  8019b1:	6a 19                	push   $0x19
  8019b3:	e8 6e fd ff ff       	call   801726 <syscall>
  8019b8:	83 c4 18             	add    $0x18,%esp
}
  8019bb:	c9                   	leave  
  8019bc:	c3                   	ret    

008019bd <sys_run_env>:

void sys_run_env(int32 envId)
{
  8019bd:	55                   	push   %ebp
  8019be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8019c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 00                	push   $0x0
  8019c9:	6a 00                	push   $0x0
  8019cb:	50                   	push   %eax
  8019cc:	6a 1a                	push   $0x1a
  8019ce:	e8 53 fd ff ff       	call   801726 <syscall>
  8019d3:	83 c4 18             	add    $0x18,%esp
}
  8019d6:	90                   	nop
  8019d7:	c9                   	leave  
  8019d8:	c3                   	ret    

008019d9 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019d9:	55                   	push   %ebp
  8019da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 00                	push   $0x0
  8019e7:	50                   	push   %eax
  8019e8:	6a 1b                	push   $0x1b
  8019ea:	e8 37 fd ff ff       	call   801726 <syscall>
  8019ef:	83 c4 18             	add    $0x18,%esp
}
  8019f2:	c9                   	leave  
  8019f3:	c3                   	ret    

008019f4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019f4:	55                   	push   %ebp
  8019f5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	6a 00                	push   $0x0
  801a01:	6a 05                	push   $0x5
  801a03:	e8 1e fd ff ff       	call   801726 <syscall>
  801a08:	83 c4 18             	add    $0x18,%esp
}
  801a0b:	c9                   	leave  
  801a0c:	c3                   	ret    

00801a0d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801a0d:	55                   	push   %ebp
  801a0e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 06                	push   $0x6
  801a1c:	e8 05 fd ff ff       	call   801726 <syscall>
  801a21:	83 c4 18             	add    $0x18,%esp
}
  801a24:	c9                   	leave  
  801a25:	c3                   	ret    

00801a26 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 07                	push   $0x7
  801a35:	e8 ec fc ff ff       	call   801726 <syscall>
  801a3a:	83 c4 18             	add    $0x18,%esp
}
  801a3d:	c9                   	leave  
  801a3e:	c3                   	ret    

00801a3f <sys_exit_env>:


void sys_exit_env(void)
{
  801a3f:	55                   	push   %ebp
  801a40:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a42:	6a 00                	push   $0x0
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 1c                	push   $0x1c
  801a4e:	e8 d3 fc ff ff       	call   801726 <syscall>
  801a53:	83 c4 18             	add    $0x18,%esp
}
  801a56:	90                   	nop
  801a57:	c9                   	leave  
  801a58:	c3                   	ret    

00801a59 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a59:	55                   	push   %ebp
  801a5a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a5c:	6a 00                	push   $0x0
  801a5e:	6a 00                	push   $0x0
  801a60:	ff 75 10             	pushl  0x10(%ebp)
  801a63:	ff 75 0c             	pushl  0xc(%ebp)
  801a66:	ff 75 08             	pushl  0x8(%ebp)
  801a69:	6a 13                	push   $0x13
  801a6b:	e8 b6 fc ff ff       	call   801726 <syscall>
  801a70:	83 c4 18             	add    $0x18,%esp
	return ;
  801a73:	90                   	nop
}
  801a74:	c9                   	leave  
  801a75:	c3                   	ret    

00801a76 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a76:	55                   	push   %ebp
  801a77:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a79:	6a 00                	push   $0x0
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	6a 00                	push   $0x0
  801a81:	6a 00                	push   $0x0
  801a83:	6a 1e                	push   $0x1e
  801a85:	e8 9c fc ff ff       	call   801726 <syscall>
  801a8a:	83 c4 18             	add    $0x18,%esp
}
  801a8d:	c9                   	leave  
  801a8e:	c3                   	ret    

00801a8f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a8f:	55                   	push   %ebp
  801a90:	89 e5                	mov    %esp,%ebp
  801a92:	83 ec 04             	sub    $0x4,%esp
  801a95:	8b 45 08             	mov    0x8(%ebp),%eax
  801a98:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a9b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a9f:	6a 00                	push   $0x0
  801aa1:	6a 00                	push   $0x0
  801aa3:	6a 00                	push   $0x0
  801aa5:	6a 00                	push   $0x0
  801aa7:	50                   	push   %eax
  801aa8:	6a 1f                	push   $0x1f
  801aaa:	e8 77 fc ff ff       	call   801726 <syscall>
  801aaf:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab2:	90                   	nop
}
  801ab3:	c9                   	leave  
  801ab4:	c3                   	ret    

00801ab5 <rsttst>:
void rsttst()
{
  801ab5:	55                   	push   %ebp
  801ab6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ab8:	6a 00                	push   $0x0
  801aba:	6a 00                	push   $0x0
  801abc:	6a 00                	push   $0x0
  801abe:	6a 00                	push   $0x0
  801ac0:	6a 00                	push   $0x0
  801ac2:	6a 21                	push   $0x21
  801ac4:	e8 5d fc ff ff       	call   801726 <syscall>
  801ac9:	83 c4 18             	add    $0x18,%esp
	return ;
  801acc:	90                   	nop
}
  801acd:	c9                   	leave  
  801ace:	c3                   	ret    

00801acf <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801acf:	55                   	push   %ebp
  801ad0:	89 e5                	mov    %esp,%ebp
  801ad2:	83 ec 04             	sub    $0x4,%esp
  801ad5:	8b 45 14             	mov    0x14(%ebp),%eax
  801ad8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801adb:	8b 55 18             	mov    0x18(%ebp),%edx
  801ade:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ae2:	52                   	push   %edx
  801ae3:	50                   	push   %eax
  801ae4:	ff 75 10             	pushl  0x10(%ebp)
  801ae7:	ff 75 0c             	pushl  0xc(%ebp)
  801aea:	ff 75 08             	pushl  0x8(%ebp)
  801aed:	6a 20                	push   $0x20
  801aef:	e8 32 fc ff ff       	call   801726 <syscall>
  801af4:	83 c4 18             	add    $0x18,%esp
	return ;
  801af7:	90                   	nop
}
  801af8:	c9                   	leave  
  801af9:	c3                   	ret    

00801afa <chktst>:
void chktst(uint32 n)
{
  801afa:	55                   	push   %ebp
  801afb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801afd:	6a 00                	push   $0x0
  801aff:	6a 00                	push   $0x0
  801b01:	6a 00                	push   $0x0
  801b03:	6a 00                	push   $0x0
  801b05:	ff 75 08             	pushl  0x8(%ebp)
  801b08:	6a 22                	push   $0x22
  801b0a:	e8 17 fc ff ff       	call   801726 <syscall>
  801b0f:	83 c4 18             	add    $0x18,%esp
	return ;
  801b12:	90                   	nop
}
  801b13:	c9                   	leave  
  801b14:	c3                   	ret    

00801b15 <inctst>:

void inctst()
{
  801b15:	55                   	push   %ebp
  801b16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 00                	push   $0x0
  801b20:	6a 00                	push   $0x0
  801b22:	6a 23                	push   $0x23
  801b24:	e8 fd fb ff ff       	call   801726 <syscall>
  801b29:	83 c4 18             	add    $0x18,%esp
	return ;
  801b2c:	90                   	nop
}
  801b2d:	c9                   	leave  
  801b2e:	c3                   	ret    

00801b2f <gettst>:
uint32 gettst()
{
  801b2f:	55                   	push   %ebp
  801b30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b32:	6a 00                	push   $0x0
  801b34:	6a 00                	push   $0x0
  801b36:	6a 00                	push   $0x0
  801b38:	6a 00                	push   $0x0
  801b3a:	6a 00                	push   $0x0
  801b3c:	6a 24                	push   $0x24
  801b3e:	e8 e3 fb ff ff       	call   801726 <syscall>
  801b43:	83 c4 18             	add    $0x18,%esp
}
  801b46:	c9                   	leave  
  801b47:	c3                   	ret    

00801b48 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b48:	55                   	push   %ebp
  801b49:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b4b:	6a 00                	push   $0x0
  801b4d:	6a 00                	push   $0x0
  801b4f:	6a 00                	push   $0x0
  801b51:	6a 00                	push   $0x0
  801b53:	6a 00                	push   $0x0
  801b55:	6a 25                	push   $0x25
  801b57:	e8 ca fb ff ff       	call   801726 <syscall>
  801b5c:	83 c4 18             	add    $0x18,%esp
  801b5f:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801b64:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801b69:	c9                   	leave  
  801b6a:	c3                   	ret    

00801b6b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b6b:	55                   	push   %ebp
  801b6c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b71:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b76:	6a 00                	push   $0x0
  801b78:	6a 00                	push   $0x0
  801b7a:	6a 00                	push   $0x0
  801b7c:	6a 00                	push   $0x0
  801b7e:	ff 75 08             	pushl  0x8(%ebp)
  801b81:	6a 26                	push   $0x26
  801b83:	e8 9e fb ff ff       	call   801726 <syscall>
  801b88:	83 c4 18             	add    $0x18,%esp
	return ;
  801b8b:	90                   	nop
}
  801b8c:	c9                   	leave  
  801b8d:	c3                   	ret    

00801b8e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b8e:	55                   	push   %ebp
  801b8f:	89 e5                	mov    %esp,%ebp
  801b91:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b92:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b95:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b98:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9e:	6a 00                	push   $0x0
  801ba0:	53                   	push   %ebx
  801ba1:	51                   	push   %ecx
  801ba2:	52                   	push   %edx
  801ba3:	50                   	push   %eax
  801ba4:	6a 27                	push   $0x27
  801ba6:	e8 7b fb ff ff       	call   801726 <syscall>
  801bab:	83 c4 18             	add    $0x18,%esp
}
  801bae:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801bb1:	c9                   	leave  
  801bb2:	c3                   	ret    

00801bb3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801bb3:	55                   	push   %ebp
  801bb4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801bb6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bb9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bbc:	6a 00                	push   $0x0
  801bbe:	6a 00                	push   $0x0
  801bc0:	6a 00                	push   $0x0
  801bc2:	52                   	push   %edx
  801bc3:	50                   	push   %eax
  801bc4:	6a 28                	push   $0x28
  801bc6:	e8 5b fb ff ff       	call   801726 <syscall>
  801bcb:	83 c4 18             	add    $0x18,%esp
}
  801bce:	c9                   	leave  
  801bcf:	c3                   	ret    

00801bd0 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801bd0:	55                   	push   %ebp
  801bd1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801bd3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bd6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdc:	6a 00                	push   $0x0
  801bde:	51                   	push   %ecx
  801bdf:	ff 75 10             	pushl  0x10(%ebp)
  801be2:	52                   	push   %edx
  801be3:	50                   	push   %eax
  801be4:	6a 29                	push   $0x29
  801be6:	e8 3b fb ff ff       	call   801726 <syscall>
  801beb:	83 c4 18             	add    $0x18,%esp
}
  801bee:	c9                   	leave  
  801bef:	c3                   	ret    

00801bf0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bf0:	55                   	push   %ebp
  801bf1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bf3:	6a 00                	push   $0x0
  801bf5:	6a 00                	push   $0x0
  801bf7:	ff 75 10             	pushl  0x10(%ebp)
  801bfa:	ff 75 0c             	pushl  0xc(%ebp)
  801bfd:	ff 75 08             	pushl  0x8(%ebp)
  801c00:	6a 12                	push   $0x12
  801c02:	e8 1f fb ff ff       	call   801726 <syscall>
  801c07:	83 c4 18             	add    $0x18,%esp
	return ;
  801c0a:	90                   	nop
}
  801c0b:	c9                   	leave  
  801c0c:	c3                   	ret    

00801c0d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801c0d:	55                   	push   %ebp
  801c0e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801c10:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c13:	8b 45 08             	mov    0x8(%ebp),%eax
  801c16:	6a 00                	push   $0x0
  801c18:	6a 00                	push   $0x0
  801c1a:	6a 00                	push   $0x0
  801c1c:	52                   	push   %edx
  801c1d:	50                   	push   %eax
  801c1e:	6a 2a                	push   $0x2a
  801c20:	e8 01 fb ff ff       	call   801726 <syscall>
  801c25:	83 c4 18             	add    $0x18,%esp
	return;
  801c28:	90                   	nop
}
  801c29:	c9                   	leave  
  801c2a:	c3                   	ret    

00801c2b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c2b:	55                   	push   %ebp
  801c2c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c2e:	6a 00                	push   $0x0
  801c30:	6a 00                	push   $0x0
  801c32:	6a 00                	push   $0x0
  801c34:	6a 00                	push   $0x0
  801c36:	6a 00                	push   $0x0
  801c38:	6a 2b                	push   $0x2b
  801c3a:	e8 e7 fa ff ff       	call   801726 <syscall>
  801c3f:	83 c4 18             	add    $0x18,%esp
}
  801c42:	c9                   	leave  
  801c43:	c3                   	ret    

00801c44 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c44:	55                   	push   %ebp
  801c45:	89 e5                	mov    %esp,%ebp
  801c47:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c4a:	83 ec 04             	sub    $0x4,%esp
  801c4d:	68 cc 2f 80 00       	push   $0x802fcc
  801c52:	68 0a 01 00 00       	push   $0x10a
  801c57:	68 dc 2f 80 00       	push   $0x802fdc
  801c5c:	e8 a5 07 00 00       	call   802406 <_panic>

00801c61 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c61:	55                   	push   %ebp
  801c62:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c64:	6a 00                	push   $0x0
  801c66:	6a 00                	push   $0x0
  801c68:	6a 00                	push   $0x0
  801c6a:	ff 75 0c             	pushl  0xc(%ebp)
  801c6d:	ff 75 08             	pushl  0x8(%ebp)
  801c70:	6a 33                	push   $0x33
  801c72:	e8 af fa ff ff       	call   801726 <syscall>
  801c77:	83 c4 18             	add    $0x18,%esp
	return;
  801c7a:	90                   	nop
}
  801c7b:	c9                   	leave  
  801c7c:	c3                   	ret    

00801c7d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c7d:	55                   	push   %ebp
  801c7e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c80:	6a 00                	push   $0x0
  801c82:	6a 00                	push   $0x0
  801c84:	6a 00                	push   $0x0
  801c86:	ff 75 0c             	pushl  0xc(%ebp)
  801c89:	ff 75 08             	pushl  0x8(%ebp)
  801c8c:	6a 34                	push   $0x34
  801c8e:	e8 93 fa ff ff       	call   801726 <syscall>
  801c93:	83 c4 18             	add    $0x18,%esp
	return ;
  801c96:	90                   	nop
}
  801c97:	c9                   	leave  
  801c98:	c3                   	ret    

00801c99 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801c99:	55                   	push   %ebp
  801c9a:	89 e5                	mov    %esp,%ebp
  801c9c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801c9f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801ca6:	eb 36                	jmp    801cde <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801ca8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cab:	c1 e0 04             	shl    $0x4,%eax
  801cae:	05 60 40 80 00       	add    $0x804060,%eax
  801cb3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801cb9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cbc:	c1 e0 04             	shl    $0x4,%eax
  801cbf:	05 64 40 80 00       	add    $0x804064,%eax
  801cc4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801cca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ccd:	c1 e0 04             	shl    $0x4,%eax
  801cd0:	05 6c 40 80 00       	add    $0x80406c,%eax
  801cd5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801cdb:	ff 45 fc             	incl   -0x4(%ebp)
  801cde:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801ce2:	7e c4                	jle    801ca8 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801ce4:	90                   	nop
  801ce5:	c9                   	leave  
  801ce6:	c3                   	ret    

00801ce7 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801ce7:	55                   	push   %ebp
  801ce8:	89 e5                	mov    %esp,%ebp
  801cea:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801ced:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801cf4:	eb 24                	jmp    801d1a <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801cf6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cf9:	c1 e0 04             	shl    $0x4,%eax
  801cfc:	05 6c 40 80 00       	add    $0x80406c,%eax
  801d01:	8b 00                	mov    (%eax),%eax
  801d03:	83 ec 04             	sub    $0x4,%esp
  801d06:	50                   	push   %eax
  801d07:	ff 75 f4             	pushl  -0xc(%ebp)
  801d0a:	68 ec 2f 80 00       	push   $0x802fec
  801d0f:	e8 fd e7 ff ff       	call   800511 <cprintf>
  801d14:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801d17:	ff 45 f4             	incl   -0xc(%ebp)
  801d1a:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801d1e:	7e d6                	jle    801cf6 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801d20:	90                   	nop
  801d21:	c9                   	leave  
  801d22:	c3                   	ret    

00801d23 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801d23:	55                   	push   %ebp
  801d24:	89 e5                	mov    %esp,%ebp
  801d26:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801d29:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d2d:	75 07                	jne    801d36 <get_block_size+0x13>
			return 0;
  801d2f:	b8 00 00 00 00       	mov    $0x0,%eax
  801d34:	eb 1c                	jmp    801d52 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801d36:	8b 45 08             	mov    0x8(%ebp),%eax
  801d39:	83 e8 0a             	sub    $0xa,%eax
  801d3c:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801d3f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d42:	8a 00                	mov    (%eax),%al
  801d44:	0f b6 c0             	movzbl %al,%eax
  801d47:	ba 01 00 00 00       	mov    $0x1,%edx
  801d4c:	88 c1                	mov    %al,%cl
  801d4e:	d3 e2                	shl    %cl,%edx
  801d50:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801d52:	c9                   	leave  
  801d53:	c3                   	ret    

00801d54 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801d54:	55                   	push   %ebp
  801d55:	89 e5                	mov    %esp,%ebp
  801d57:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801d5a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d5e:	75 0a                	jne    801d6a <alloc_block+0x16>
			return NULL;
  801d60:	b8 00 00 00 00       	mov    $0x0,%eax
  801d65:	e9 b7 02 00 00       	jmp    802021 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6d:	83 c0 0a             	add    $0xa,%eax
  801d70:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801d73:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801d7a:	eb 03                	jmp    801d7f <alloc_block+0x2b>
		{
			target_level++;
  801d7c:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801d7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d82:	ba 01 00 00 00       	mov    $0x1,%edx
  801d87:	88 c1                	mov    %al,%cl
  801d89:	d3 e2                	shl    %cl,%edx
  801d8b:	89 d0                	mov    %edx,%eax
  801d8d:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d90:	72 ea                	jb     801d7c <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801d92:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801d96:	7e 0a                	jle    801da2 <alloc_block+0x4e>
			return NULL;
  801d98:	b8 00 00 00 00       	mov    $0x0,%eax
  801d9d:	e9 7f 02 00 00       	jmp    802021 <alloc_block+0x2cd>

		int current_level = target_level;
  801da2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801da5:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801da8:	eb 03                	jmp    801dad <alloc_block+0x59>
		{
			current_level++;
  801daa:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801dad:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801db1:	7f 11                	jg     801dc4 <alloc_block+0x70>
  801db3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801db6:	c1 e0 04             	shl    $0x4,%eax
  801db9:	05 60 40 80 00       	add    $0x804060,%eax
  801dbe:	8b 00                	mov    (%eax),%eax
  801dc0:	85 c0                	test   %eax,%eax
  801dc2:	74 e6                	je     801daa <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801dc4:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801dc8:	0f 8e 94 00 00 00    	jle    801e62 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801dce:	e8 6a f8 ff ff       	call   80163d <create_buddy_space>
  801dd3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801dd6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801dda:	75 0a                	jne    801de6 <alloc_block+0x92>
				return NULL;
  801ddc:	b8 00 00 00 00       	mov    $0x0,%eax
  801de1:	e9 3b 02 00 00       	jmp    802021 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801de6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801dec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801def:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801df2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801df5:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801df9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801dfd:	75 14                	jne    801e13 <alloc_block+0xbf>
  801dff:	83 ec 04             	sub    $0x4,%esp
  801e02:	68 fc 2f 80 00       	push   $0x802ffc
  801e07:	6a 5b                	push   $0x5b
  801e09:	68 1f 30 80 00       	push   $0x80301f
  801e0e:	e8 f3 05 00 00       	call   802406 <_panic>
  801e13:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801e19:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e1c:	89 50 02             	mov    %edx,0x2(%eax)
  801e1f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e22:	8b 40 02             	mov    0x2(%eax),%eax
  801e25:	85 c0                	test   %eax,%eax
  801e27:	74 0d                	je     801e36 <alloc_block+0xe2>
  801e29:	a1 10 41 80 00       	mov    0x804110,%eax
  801e2e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801e31:	89 50 06             	mov    %edx,0x6(%eax)
  801e34:	eb 08                	jmp    801e3e <alloc_block+0xea>
  801e36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e39:	a3 14 41 80 00       	mov    %eax,0x804114
  801e3e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e41:	a3 10 41 80 00       	mov    %eax,0x804110
  801e46:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e49:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801e50:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801e55:	40                   	inc    %eax
  801e56:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  801e5b:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801e62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e65:	c1 e0 04             	shl    $0x4,%eax
  801e68:	05 60 40 80 00       	add    $0x804060,%eax
  801e6d:	8b 00                	mov    (%eax),%eax
  801e6f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801e72:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801e76:	75 14                	jne    801e8c <alloc_block+0x138>
  801e78:	83 ec 04             	sub    $0x4,%esp
  801e7b:	68 37 30 80 00       	push   $0x803037
  801e80:	6a 60                	push   $0x60
  801e82:	68 1f 30 80 00       	push   $0x80301f
  801e87:	e8 7a 05 00 00       	call   802406 <_panic>
  801e8c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e8f:	8b 40 02             	mov    0x2(%eax),%eax
  801e92:	85 c0                	test   %eax,%eax
  801e94:	74 11                	je     801ea7 <alloc_block+0x153>
  801e96:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e99:	8b 40 02             	mov    0x2(%eax),%eax
  801e9c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e9f:	8b 52 06             	mov    0x6(%edx),%edx
  801ea2:	89 50 06             	mov    %edx,0x6(%eax)
  801ea5:	eb 14                	jmp    801ebb <alloc_block+0x167>
  801ea7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eaa:	8b 40 06             	mov    0x6(%eax),%eax
  801ead:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801eb0:	c1 e2 04             	shl    $0x4,%edx
  801eb3:	81 c2 64 40 80 00    	add    $0x804064,%edx
  801eb9:	89 02                	mov    %eax,(%edx)
  801ebb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ebe:	8b 40 06             	mov    0x6(%eax),%eax
  801ec1:	85 c0                	test   %eax,%eax
  801ec3:	74 11                	je     801ed6 <alloc_block+0x182>
  801ec5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ec8:	8b 40 06             	mov    0x6(%eax),%eax
  801ecb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ece:	8b 52 02             	mov    0x2(%edx),%edx
  801ed1:	89 50 02             	mov    %edx,0x2(%eax)
  801ed4:	eb 14                	jmp    801eea <alloc_block+0x196>
  801ed6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ed9:	8b 40 02             	mov    0x2(%eax),%eax
  801edc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801edf:	c1 e2 04             	shl    $0x4,%edx
  801ee2:	81 c2 60 40 80 00    	add    $0x804060,%edx
  801ee8:	89 02                	mov    %eax,(%edx)
  801eea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eed:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801ef4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801efe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f01:	c1 e0 04             	shl    $0x4,%eax
  801f04:	05 6c 40 80 00       	add    $0x80406c,%eax
  801f09:	8b 00                	mov    (%eax),%eax
  801f0b:	8d 50 ff             	lea    -0x1(%eax),%edx
  801f0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f11:	c1 e0 04             	shl    $0x4,%eax
  801f14:	05 6c 40 80 00       	add    $0x80406c,%eax
  801f19:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  801f1b:	e9 de 00 00 00       	jmp    801ffe <alloc_block+0x2aa>
		{
			current_level--;
  801f20:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  801f23:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f26:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  801f29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f2c:	ba 01 00 00 00       	mov    $0x1,%edx
  801f31:	88 c1                	mov    %al,%cl
  801f33:	d3 e2                	shl    %cl,%edx
  801f35:	89 d0                	mov    %edx,%eax
  801f37:	89 c2                	mov    %eax,%edx
  801f39:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f3c:	01 d0                	add    %edx,%eax
  801f3e:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801f41:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f44:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  801f47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f4a:	88 c2                	mov    %al,%dl
  801f4c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f4f:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  801f51:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f54:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  801f58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f5b:	88 c2                	mov    %al,%dl
  801f5d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f60:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  801f62:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f65:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  801f69:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801f6d:	75 14                	jne    801f83 <alloc_block+0x22f>
  801f6f:	83 ec 04             	sub    $0x4,%esp
  801f72:	68 fc 2f 80 00       	push   $0x802ffc
  801f77:	6a 70                	push   $0x70
  801f79:	68 1f 30 80 00       	push   $0x80301f
  801f7e:	e8 83 04 00 00       	call   802406 <_panic>
  801f83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f86:	c1 e0 04             	shl    $0x4,%eax
  801f89:	05 60 40 80 00       	add    $0x804060,%eax
  801f8e:	8b 10                	mov    (%eax),%edx
  801f90:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f93:	89 50 02             	mov    %edx,0x2(%eax)
  801f96:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f99:	8b 40 02             	mov    0x2(%eax),%eax
  801f9c:	85 c0                	test   %eax,%eax
  801f9e:	74 15                	je     801fb5 <alloc_block+0x261>
  801fa0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa3:	c1 e0 04             	shl    $0x4,%eax
  801fa6:	05 60 40 80 00       	add    $0x804060,%eax
  801fab:	8b 00                	mov    (%eax),%eax
  801fad:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801fb0:	89 50 06             	mov    %edx,0x6(%eax)
  801fb3:	eb 11                	jmp    801fc6 <alloc_block+0x272>
  801fb5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fb8:	c1 e0 04             	shl    $0x4,%eax
  801fbb:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  801fc1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fc4:	89 02                	mov    %eax,(%edx)
  801fc6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc9:	c1 e0 04             	shl    $0x4,%eax
  801fcc:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  801fd2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fd5:	89 02                	mov    %eax,(%edx)
  801fd7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fda:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801fe1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fe4:	c1 e0 04             	shl    $0x4,%eax
  801fe7:	05 6c 40 80 00       	add    $0x80406c,%eax
  801fec:	8b 00                	mov    (%eax),%eax
  801fee:	8d 50 01             	lea    0x1(%eax),%edx
  801ff1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ff4:	c1 e0 04             	shl    $0x4,%eax
  801ff7:	05 6c 40 80 00       	add    $0x80406c,%eax
  801ffc:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  801ffe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802001:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802004:	0f 8f 16 ff ff ff    	jg     801f20 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  80200a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80200d:	88 c2                	mov    %al,%dl
  80200f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802012:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802014:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802017:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  80201b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80201e:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802021:	c9                   	leave  
  802022:	c3                   	ret    

00802023 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802023:	55                   	push   %ebp
  802024:	89 e5                	mov    %esp,%ebp
  802026:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802029:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80202d:	0f 84 6e 03 00 00    	je     8023a1 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802033:	8b 45 08             	mov    0x8(%ebp),%eax
  802036:	83 e8 0a             	sub    $0xa,%eax
  802039:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  80203c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80203f:	8a 40 01             	mov    0x1(%eax),%al
  802042:	84 c0                	test   %al,%al
  802044:	0f 85 5a 03 00 00    	jne    8023a4 <free_block+0x381>
			return;

		int current_level = block->level;
  80204a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80204d:	8a 00                	mov    (%eax),%al
  80204f:	0f b6 c0             	movzbl %al,%eax
  802052:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802055:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802058:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  80205c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80205f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802062:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802065:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802068:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80206b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802070:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802073:	e9 34 01 00 00       	jmp    8021ac <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802078:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80207b:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80207e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802081:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802084:	ba 01 00 00 00       	mov    $0x1,%edx
  802089:	88 c1                	mov    %al,%cl
  80208b:	d3 e2                	shl    %cl,%edx
  80208d:	89 d0                	mov    %edx,%eax
  80208f:	33 45 e0             	xor    -0x20(%ebp),%eax
  802092:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802095:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802098:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80209b:	01 d0                	add    %edx,%eax
  80209d:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8020a0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8020a3:	05 00 10 00 00       	add    $0x1000,%eax
  8020a8:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8020ab:	0f 86 07 01 00 00    	jbe    8021b8 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8020b1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020b4:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8020b7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020ba:	8a 40 01             	mov    0x1(%eax),%al
  8020bd:	84 c0                	test   %al,%al
  8020bf:	0f 84 f4 00 00 00    	je     8021b9 <free_block+0x196>
  8020c5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020c8:	8a 00                	mov    (%eax),%al
  8020ca:	0f b6 c0             	movzbl %al,%eax
  8020cd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8020d0:	0f 85 e3 00 00 00    	jne    8021b9 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8020d6:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8020da:	75 17                	jne    8020f3 <free_block+0xd0>
  8020dc:	83 ec 04             	sub    $0x4,%esp
  8020df:	68 37 30 80 00       	push   $0x803037
  8020e4:	68 9f 00 00 00       	push   $0x9f
  8020e9:	68 1f 30 80 00       	push   $0x80301f
  8020ee:	e8 13 03 00 00       	call   802406 <_panic>
  8020f3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020f6:	8b 40 02             	mov    0x2(%eax),%eax
  8020f9:	85 c0                	test   %eax,%eax
  8020fb:	74 11                	je     80210e <free_block+0xeb>
  8020fd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802100:	8b 40 02             	mov    0x2(%eax),%eax
  802103:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802106:	8b 52 06             	mov    0x6(%edx),%edx
  802109:	89 50 06             	mov    %edx,0x6(%eax)
  80210c:	eb 14                	jmp    802122 <free_block+0xff>
  80210e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802111:	8b 40 06             	mov    0x6(%eax),%eax
  802114:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802117:	c1 e2 04             	shl    $0x4,%edx
  80211a:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802120:	89 02                	mov    %eax,(%edx)
  802122:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802125:	8b 40 06             	mov    0x6(%eax),%eax
  802128:	85 c0                	test   %eax,%eax
  80212a:	74 11                	je     80213d <free_block+0x11a>
  80212c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80212f:	8b 40 06             	mov    0x6(%eax),%eax
  802132:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802135:	8b 52 02             	mov    0x2(%edx),%edx
  802138:	89 50 02             	mov    %edx,0x2(%eax)
  80213b:	eb 14                	jmp    802151 <free_block+0x12e>
  80213d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802140:	8b 40 02             	mov    0x2(%eax),%eax
  802143:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802146:	c1 e2 04             	shl    $0x4,%edx
  802149:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80214f:	89 02                	mov    %eax,(%edx)
  802151:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802154:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80215b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80215e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802165:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802168:	c1 e0 04             	shl    $0x4,%eax
  80216b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802170:	8b 00                	mov    (%eax),%eax
  802172:	8d 50 ff             	lea    -0x1(%eax),%edx
  802175:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802178:	c1 e0 04             	shl    $0x4,%eax
  80217b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802180:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802182:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802185:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802188:	39 c2                	cmp    %eax,%edx
  80218a:	73 06                	jae    802192 <free_block+0x16f>
				{
					block = buddy;
  80218c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80218f:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802192:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802195:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802198:	88 c2                	mov    %al,%dl
  80219a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80219d:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80219f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8021a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8021ac:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8021b0:	0f 8e c2 fe ff ff    	jle    802078 <free_block+0x55>
  8021b6:	eb 01                	jmp    8021b9 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8021b8:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8021b9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8021bd:	0f 85 44 01 00 00    	jne    802307 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8021c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021c6:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8021c9:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8021cc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021cf:	80 f4 08             	xor    $0x8,%ah
  8021d2:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8021d5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8021d8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8021db:	01 d0                	add    %edx,%eax
  8021dd:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8021e0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8021e3:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8021e6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021e9:	8a 40 01             	mov    0x1(%eax),%al
  8021ec:	84 c0                	test   %al,%al
  8021ee:	0f 84 a9 00 00 00    	je     80229d <free_block+0x27a>
  8021f4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021f7:	8a 00                	mov    (%eax),%al
  8021f9:	3c 0b                	cmp    $0xb,%al
  8021fb:	0f 85 9c 00 00 00    	jne    80229d <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802201:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802205:	75 17                	jne    80221e <free_block+0x1fb>
  802207:	83 ec 04             	sub    $0x4,%esp
  80220a:	68 37 30 80 00       	push   $0x803037
  80220f:	68 bb 00 00 00       	push   $0xbb
  802214:	68 1f 30 80 00       	push   $0x80301f
  802219:	e8 e8 01 00 00       	call   802406 <_panic>
  80221e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802221:	8b 40 02             	mov    0x2(%eax),%eax
  802224:	85 c0                	test   %eax,%eax
  802226:	74 11                	je     802239 <free_block+0x216>
  802228:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80222b:	8b 40 02             	mov    0x2(%eax),%eax
  80222e:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802231:	8b 52 06             	mov    0x6(%edx),%edx
  802234:	89 50 06             	mov    %edx,0x6(%eax)
  802237:	eb 0b                	jmp    802244 <free_block+0x221>
  802239:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80223c:	8b 40 06             	mov    0x6(%eax),%eax
  80223f:	a3 14 41 80 00       	mov    %eax,0x804114
  802244:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802247:	8b 40 06             	mov    0x6(%eax),%eax
  80224a:	85 c0                	test   %eax,%eax
  80224c:	74 11                	je     80225f <free_block+0x23c>
  80224e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802251:	8b 40 06             	mov    0x6(%eax),%eax
  802254:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802257:	8b 52 02             	mov    0x2(%edx),%edx
  80225a:	89 50 02             	mov    %edx,0x2(%eax)
  80225d:	eb 0b                	jmp    80226a <free_block+0x247>
  80225f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802262:	8b 40 02             	mov    0x2(%eax),%eax
  802265:	a3 10 41 80 00       	mov    %eax,0x804110
  80226a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80226d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802274:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802277:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80227e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802283:	48                   	dec    %eax
  802284:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802289:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80228c:	83 ec 0c             	sub    $0xc,%esp
  80228f:	50                   	push   %eax
  802290:	e8 c2 f3 ff ff       	call   801657 <delete_buddy_space>
  802295:	83 c4 10             	add    $0x10,%esp
  802298:	e9 08 01 00 00       	jmp    8023a5 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  80229d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022a1:	75 17                	jne    8022ba <free_block+0x297>
  8022a3:	83 ec 04             	sub    $0x4,%esp
  8022a6:	68 58 30 80 00       	push   $0x803058
  8022ab:	68 c0 00 00 00       	push   $0xc0
  8022b0:	68 1f 30 80 00       	push   $0x80301f
  8022b5:	e8 4c 01 00 00       	call   802406 <_panic>
  8022ba:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8022c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c3:	89 50 06             	mov    %edx,0x6(%eax)
  8022c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c9:	8b 40 06             	mov    0x6(%eax),%eax
  8022cc:	85 c0                	test   %eax,%eax
  8022ce:	74 0d                	je     8022dd <free_block+0x2ba>
  8022d0:	a1 14 41 80 00       	mov    0x804114,%eax
  8022d5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022d8:	89 50 02             	mov    %edx,0x2(%eax)
  8022db:	eb 08                	jmp    8022e5 <free_block+0x2c2>
  8022dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e0:	a3 10 41 80 00       	mov    %eax,0x804110
  8022e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e8:	a3 14 41 80 00       	mov    %eax,0x804114
  8022ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022f0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8022f7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8022fc:	40                   	inc    %eax
  8022fd:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802302:	e9 9e 00 00 00       	jmp    8023a5 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802307:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80230b:	75 17                	jne    802324 <free_block+0x301>
  80230d:	83 ec 04             	sub    $0x4,%esp
  802310:	68 58 30 80 00       	push   $0x803058
  802315:	68 c5 00 00 00       	push   $0xc5
  80231a:	68 1f 30 80 00       	push   $0x80301f
  80231f:	e8 e2 00 00 00       	call   802406 <_panic>
  802324:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802327:	c1 e0 04             	shl    $0x4,%eax
  80232a:	05 64 40 80 00       	add    $0x804064,%eax
  80232f:	8b 10                	mov    (%eax),%edx
  802331:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802334:	89 50 06             	mov    %edx,0x6(%eax)
  802337:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80233a:	8b 40 06             	mov    0x6(%eax),%eax
  80233d:	85 c0                	test   %eax,%eax
  80233f:	74 15                	je     802356 <free_block+0x333>
  802341:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802344:	c1 e0 04             	shl    $0x4,%eax
  802347:	05 64 40 80 00       	add    $0x804064,%eax
  80234c:	8b 00                	mov    (%eax),%eax
  80234e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802351:	89 50 02             	mov    %edx,0x2(%eax)
  802354:	eb 11                	jmp    802367 <free_block+0x344>
  802356:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802359:	c1 e0 04             	shl    $0x4,%eax
  80235c:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802362:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802365:	89 02                	mov    %eax,(%edx)
  802367:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80236a:	c1 e0 04             	shl    $0x4,%eax
  80236d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802373:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802376:	89 02                	mov    %eax,(%edx)
  802378:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80237b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802382:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802385:	c1 e0 04             	shl    $0x4,%eax
  802388:	05 6c 40 80 00       	add    $0x80406c,%eax
  80238d:	8b 00                	mov    (%eax),%eax
  80238f:	8d 50 01             	lea    0x1(%eax),%edx
  802392:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802395:	c1 e0 04             	shl    $0x4,%eax
  802398:	05 6c 40 80 00       	add    $0x80406c,%eax
  80239d:	89 10                	mov    %edx,(%eax)
  80239f:	eb 04                	jmp    8023a5 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8023a1:	90                   	nop
  8023a2:	eb 01                	jmp    8023a5 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8023a4:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8023a5:	c9                   	leave  
  8023a6:	c3                   	ret    

008023a7 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8023a7:	55                   	push   %ebp
  8023a8:	89 e5                	mov    %esp,%ebp
  8023aa:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8023ad:	83 ec 04             	sub    $0x4,%esp
  8023b0:	68 7c 30 80 00       	push   $0x80307c
  8023b5:	68 d6 00 00 00       	push   $0xd6
  8023ba:	68 1f 30 80 00       	push   $0x80301f
  8023bf:	e8 42 00 00 00       	call   802406 <_panic>

008023c4 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8023c4:	55                   	push   %ebp
  8023c5:	89 e5                	mov    %esp,%ebp
  8023c7:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8023ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8023cd:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8023d0:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8023d4:	83 ec 0c             	sub    $0xc,%esp
  8023d7:	50                   	push   %eax
  8023d8:	e8 00 f5 ff ff       	call   8018dd <sys_cputc>
  8023dd:	83 c4 10             	add    $0x10,%esp
}
  8023e0:	90                   	nop
  8023e1:	c9                   	leave  
  8023e2:	c3                   	ret    

008023e3 <getchar>:


int
getchar(void)
{
  8023e3:	55                   	push   %ebp
  8023e4:	89 e5                	mov    %esp,%ebp
  8023e6:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8023e9:	e8 8e f3 ff ff       	call   80177c <sys_cgetc>
  8023ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8023f1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8023f5:	74 f2                	je     8023e9 <getchar+0x6>
	return c;
  8023f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8023fa:	c9                   	leave  
  8023fb:	c3                   	ret    

008023fc <iscons>:

int iscons(int fdnum)
{
  8023fc:	55                   	push   %ebp
  8023fd:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8023ff:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802404:	5d                   	pop    %ebp
  802405:	c3                   	ret    

00802406 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802406:	55                   	push   %ebp
  802407:	89 e5                	mov    %esp,%ebp
  802409:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80240c:	8d 45 10             	lea    0x10(%ebp),%eax
  80240f:	83 c0 04             	add    $0x4,%eax
  802412:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802415:	a1 2c 41 80 00       	mov    0x80412c,%eax
  80241a:	85 c0                	test   %eax,%eax
  80241c:	74 16                	je     802434 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80241e:	a1 2c 41 80 00       	mov    0x80412c,%eax
  802423:	83 ec 08             	sub    $0x8,%esp
  802426:	50                   	push   %eax
  802427:	68 a0 30 80 00       	push   $0x8030a0
  80242c:	e8 e0 e0 ff ff       	call   800511 <cprintf>
  802431:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802434:	a1 04 40 80 00       	mov    0x804004,%eax
  802439:	83 ec 0c             	sub    $0xc,%esp
  80243c:	ff 75 0c             	pushl  0xc(%ebp)
  80243f:	ff 75 08             	pushl  0x8(%ebp)
  802442:	50                   	push   %eax
  802443:	68 a8 30 80 00       	push   $0x8030a8
  802448:	6a 74                	push   $0x74
  80244a:	e8 ef e0 ff ff       	call   80053e <cprintf_colored>
  80244f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802452:	8b 45 10             	mov    0x10(%ebp),%eax
  802455:	83 ec 08             	sub    $0x8,%esp
  802458:	ff 75 f4             	pushl  -0xc(%ebp)
  80245b:	50                   	push   %eax
  80245c:	e8 41 e0 ff ff       	call   8004a2 <vcprintf>
  802461:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802464:	83 ec 08             	sub    $0x8,%esp
  802467:	6a 00                	push   $0x0
  802469:	68 d0 30 80 00       	push   $0x8030d0
  80246e:	e8 2f e0 ff ff       	call   8004a2 <vcprintf>
  802473:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802476:	e8 a8 df ff ff       	call   800423 <exit>

	// should not return here
	while (1) ;
  80247b:	eb fe                	jmp    80247b <_panic+0x75>

0080247d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80247d:	55                   	push   %ebp
  80247e:	89 e5                	mov    %esp,%ebp
  802480:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802483:	a1 20 40 80 00       	mov    0x804020,%eax
  802488:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80248e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802491:	39 c2                	cmp    %eax,%edx
  802493:	74 14                	je     8024a9 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802495:	83 ec 04             	sub    $0x4,%esp
  802498:	68 d4 30 80 00       	push   $0x8030d4
  80249d:	6a 26                	push   $0x26
  80249f:	68 20 31 80 00       	push   $0x803120
  8024a4:	e8 5d ff ff ff       	call   802406 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8024a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8024b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8024b7:	e9 c5 00 00 00       	jmp    802581 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8024bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024bf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8024c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c9:	01 d0                	add    %edx,%eax
  8024cb:	8b 00                	mov    (%eax),%eax
  8024cd:	85 c0                	test   %eax,%eax
  8024cf:	75 08                	jne    8024d9 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8024d1:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8024d4:	e9 a5 00 00 00       	jmp    80257e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8024d9:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8024e0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8024e7:	eb 69                	jmp    802552 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8024e9:	a1 20 40 80 00       	mov    0x804020,%eax
  8024ee:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8024f4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8024f7:	89 d0                	mov    %edx,%eax
  8024f9:	01 c0                	add    %eax,%eax
  8024fb:	01 d0                	add    %edx,%eax
  8024fd:	c1 e0 03             	shl    $0x3,%eax
  802500:	01 c8                	add    %ecx,%eax
  802502:	8a 40 04             	mov    0x4(%eax),%al
  802505:	84 c0                	test   %al,%al
  802507:	75 46                	jne    80254f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802509:	a1 20 40 80 00       	mov    0x804020,%eax
  80250e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802514:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802517:	89 d0                	mov    %edx,%eax
  802519:	01 c0                	add    %eax,%eax
  80251b:	01 d0                	add    %edx,%eax
  80251d:	c1 e0 03             	shl    $0x3,%eax
  802520:	01 c8                	add    %ecx,%eax
  802522:	8b 00                	mov    (%eax),%eax
  802524:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802527:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80252a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80252f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802531:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802534:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80253b:	8b 45 08             	mov    0x8(%ebp),%eax
  80253e:	01 c8                	add    %ecx,%eax
  802540:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802542:	39 c2                	cmp    %eax,%edx
  802544:	75 09                	jne    80254f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802546:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80254d:	eb 15                	jmp    802564 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80254f:	ff 45 e8             	incl   -0x18(%ebp)
  802552:	a1 20 40 80 00       	mov    0x804020,%eax
  802557:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80255d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802560:	39 c2                	cmp    %eax,%edx
  802562:	77 85                	ja     8024e9 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802564:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802568:	75 14                	jne    80257e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80256a:	83 ec 04             	sub    $0x4,%esp
  80256d:	68 2c 31 80 00       	push   $0x80312c
  802572:	6a 3a                	push   $0x3a
  802574:	68 20 31 80 00       	push   $0x803120
  802579:	e8 88 fe ff ff       	call   802406 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80257e:	ff 45 f0             	incl   -0x10(%ebp)
  802581:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802584:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802587:	0f 8c 2f ff ff ff    	jl     8024bc <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80258d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802594:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80259b:	eb 26                	jmp    8025c3 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80259d:	a1 20 40 80 00       	mov    0x804020,%eax
  8025a2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8025a8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8025ab:	89 d0                	mov    %edx,%eax
  8025ad:	01 c0                	add    %eax,%eax
  8025af:	01 d0                	add    %edx,%eax
  8025b1:	c1 e0 03             	shl    $0x3,%eax
  8025b4:	01 c8                	add    %ecx,%eax
  8025b6:	8a 40 04             	mov    0x4(%eax),%al
  8025b9:	3c 01                	cmp    $0x1,%al
  8025bb:	75 03                	jne    8025c0 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8025bd:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8025c0:	ff 45 e0             	incl   -0x20(%ebp)
  8025c3:	a1 20 40 80 00       	mov    0x804020,%eax
  8025c8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8025ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025d1:	39 c2                	cmp    %eax,%edx
  8025d3:	77 c8                	ja     80259d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8025d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025d8:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8025db:	74 14                	je     8025f1 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8025dd:	83 ec 04             	sub    $0x4,%esp
  8025e0:	68 80 31 80 00       	push   $0x803180
  8025e5:	6a 44                	push   $0x44
  8025e7:	68 20 31 80 00       	push   $0x803120
  8025ec:	e8 15 fe ff ff       	call   802406 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8025f1:	90                   	nop
  8025f2:	c9                   	leave  
  8025f3:	c3                   	ret    

008025f4 <__udivdi3>:
  8025f4:	55                   	push   %ebp
  8025f5:	57                   	push   %edi
  8025f6:	56                   	push   %esi
  8025f7:	53                   	push   %ebx
  8025f8:	83 ec 1c             	sub    $0x1c,%esp
  8025fb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8025ff:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802603:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802607:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80260b:	89 ca                	mov    %ecx,%edx
  80260d:	89 f8                	mov    %edi,%eax
  80260f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802613:	85 f6                	test   %esi,%esi
  802615:	75 2d                	jne    802644 <__udivdi3+0x50>
  802617:	39 cf                	cmp    %ecx,%edi
  802619:	77 65                	ja     802680 <__udivdi3+0x8c>
  80261b:	89 fd                	mov    %edi,%ebp
  80261d:	85 ff                	test   %edi,%edi
  80261f:	75 0b                	jne    80262c <__udivdi3+0x38>
  802621:	b8 01 00 00 00       	mov    $0x1,%eax
  802626:	31 d2                	xor    %edx,%edx
  802628:	f7 f7                	div    %edi
  80262a:	89 c5                	mov    %eax,%ebp
  80262c:	31 d2                	xor    %edx,%edx
  80262e:	89 c8                	mov    %ecx,%eax
  802630:	f7 f5                	div    %ebp
  802632:	89 c1                	mov    %eax,%ecx
  802634:	89 d8                	mov    %ebx,%eax
  802636:	f7 f5                	div    %ebp
  802638:	89 cf                	mov    %ecx,%edi
  80263a:	89 fa                	mov    %edi,%edx
  80263c:	83 c4 1c             	add    $0x1c,%esp
  80263f:	5b                   	pop    %ebx
  802640:	5e                   	pop    %esi
  802641:	5f                   	pop    %edi
  802642:	5d                   	pop    %ebp
  802643:	c3                   	ret    
  802644:	39 ce                	cmp    %ecx,%esi
  802646:	77 28                	ja     802670 <__udivdi3+0x7c>
  802648:	0f bd fe             	bsr    %esi,%edi
  80264b:	83 f7 1f             	xor    $0x1f,%edi
  80264e:	75 40                	jne    802690 <__udivdi3+0x9c>
  802650:	39 ce                	cmp    %ecx,%esi
  802652:	72 0a                	jb     80265e <__udivdi3+0x6a>
  802654:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802658:	0f 87 9e 00 00 00    	ja     8026fc <__udivdi3+0x108>
  80265e:	b8 01 00 00 00       	mov    $0x1,%eax
  802663:	89 fa                	mov    %edi,%edx
  802665:	83 c4 1c             	add    $0x1c,%esp
  802668:	5b                   	pop    %ebx
  802669:	5e                   	pop    %esi
  80266a:	5f                   	pop    %edi
  80266b:	5d                   	pop    %ebp
  80266c:	c3                   	ret    
  80266d:	8d 76 00             	lea    0x0(%esi),%esi
  802670:	31 ff                	xor    %edi,%edi
  802672:	31 c0                	xor    %eax,%eax
  802674:	89 fa                	mov    %edi,%edx
  802676:	83 c4 1c             	add    $0x1c,%esp
  802679:	5b                   	pop    %ebx
  80267a:	5e                   	pop    %esi
  80267b:	5f                   	pop    %edi
  80267c:	5d                   	pop    %ebp
  80267d:	c3                   	ret    
  80267e:	66 90                	xchg   %ax,%ax
  802680:	89 d8                	mov    %ebx,%eax
  802682:	f7 f7                	div    %edi
  802684:	31 ff                	xor    %edi,%edi
  802686:	89 fa                	mov    %edi,%edx
  802688:	83 c4 1c             	add    $0x1c,%esp
  80268b:	5b                   	pop    %ebx
  80268c:	5e                   	pop    %esi
  80268d:	5f                   	pop    %edi
  80268e:	5d                   	pop    %ebp
  80268f:	c3                   	ret    
  802690:	bd 20 00 00 00       	mov    $0x20,%ebp
  802695:	89 eb                	mov    %ebp,%ebx
  802697:	29 fb                	sub    %edi,%ebx
  802699:	89 f9                	mov    %edi,%ecx
  80269b:	d3 e6                	shl    %cl,%esi
  80269d:	89 c5                	mov    %eax,%ebp
  80269f:	88 d9                	mov    %bl,%cl
  8026a1:	d3 ed                	shr    %cl,%ebp
  8026a3:	89 e9                	mov    %ebp,%ecx
  8026a5:	09 f1                	or     %esi,%ecx
  8026a7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8026ab:	89 f9                	mov    %edi,%ecx
  8026ad:	d3 e0                	shl    %cl,%eax
  8026af:	89 c5                	mov    %eax,%ebp
  8026b1:	89 d6                	mov    %edx,%esi
  8026b3:	88 d9                	mov    %bl,%cl
  8026b5:	d3 ee                	shr    %cl,%esi
  8026b7:	89 f9                	mov    %edi,%ecx
  8026b9:	d3 e2                	shl    %cl,%edx
  8026bb:	8b 44 24 08          	mov    0x8(%esp),%eax
  8026bf:	88 d9                	mov    %bl,%cl
  8026c1:	d3 e8                	shr    %cl,%eax
  8026c3:	09 c2                	or     %eax,%edx
  8026c5:	89 d0                	mov    %edx,%eax
  8026c7:	89 f2                	mov    %esi,%edx
  8026c9:	f7 74 24 0c          	divl   0xc(%esp)
  8026cd:	89 d6                	mov    %edx,%esi
  8026cf:	89 c3                	mov    %eax,%ebx
  8026d1:	f7 e5                	mul    %ebp
  8026d3:	39 d6                	cmp    %edx,%esi
  8026d5:	72 19                	jb     8026f0 <__udivdi3+0xfc>
  8026d7:	74 0b                	je     8026e4 <__udivdi3+0xf0>
  8026d9:	89 d8                	mov    %ebx,%eax
  8026db:	31 ff                	xor    %edi,%edi
  8026dd:	e9 58 ff ff ff       	jmp    80263a <__udivdi3+0x46>
  8026e2:	66 90                	xchg   %ax,%ax
  8026e4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8026e8:	89 f9                	mov    %edi,%ecx
  8026ea:	d3 e2                	shl    %cl,%edx
  8026ec:	39 c2                	cmp    %eax,%edx
  8026ee:	73 e9                	jae    8026d9 <__udivdi3+0xe5>
  8026f0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8026f3:	31 ff                	xor    %edi,%edi
  8026f5:	e9 40 ff ff ff       	jmp    80263a <__udivdi3+0x46>
  8026fa:	66 90                	xchg   %ax,%ax
  8026fc:	31 c0                	xor    %eax,%eax
  8026fe:	e9 37 ff ff ff       	jmp    80263a <__udivdi3+0x46>
  802703:	90                   	nop

00802704 <__umoddi3>:
  802704:	55                   	push   %ebp
  802705:	57                   	push   %edi
  802706:	56                   	push   %esi
  802707:	53                   	push   %ebx
  802708:	83 ec 1c             	sub    $0x1c,%esp
  80270b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80270f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802713:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802717:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80271b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80271f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802723:	89 f3                	mov    %esi,%ebx
  802725:	89 fa                	mov    %edi,%edx
  802727:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80272b:	89 34 24             	mov    %esi,(%esp)
  80272e:	85 c0                	test   %eax,%eax
  802730:	75 1a                	jne    80274c <__umoddi3+0x48>
  802732:	39 f7                	cmp    %esi,%edi
  802734:	0f 86 a2 00 00 00    	jbe    8027dc <__umoddi3+0xd8>
  80273a:	89 c8                	mov    %ecx,%eax
  80273c:	89 f2                	mov    %esi,%edx
  80273e:	f7 f7                	div    %edi
  802740:	89 d0                	mov    %edx,%eax
  802742:	31 d2                	xor    %edx,%edx
  802744:	83 c4 1c             	add    $0x1c,%esp
  802747:	5b                   	pop    %ebx
  802748:	5e                   	pop    %esi
  802749:	5f                   	pop    %edi
  80274a:	5d                   	pop    %ebp
  80274b:	c3                   	ret    
  80274c:	39 f0                	cmp    %esi,%eax
  80274e:	0f 87 ac 00 00 00    	ja     802800 <__umoddi3+0xfc>
  802754:	0f bd e8             	bsr    %eax,%ebp
  802757:	83 f5 1f             	xor    $0x1f,%ebp
  80275a:	0f 84 ac 00 00 00    	je     80280c <__umoddi3+0x108>
  802760:	bf 20 00 00 00       	mov    $0x20,%edi
  802765:	29 ef                	sub    %ebp,%edi
  802767:	89 fe                	mov    %edi,%esi
  802769:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80276d:	89 e9                	mov    %ebp,%ecx
  80276f:	d3 e0                	shl    %cl,%eax
  802771:	89 d7                	mov    %edx,%edi
  802773:	89 f1                	mov    %esi,%ecx
  802775:	d3 ef                	shr    %cl,%edi
  802777:	09 c7                	or     %eax,%edi
  802779:	89 e9                	mov    %ebp,%ecx
  80277b:	d3 e2                	shl    %cl,%edx
  80277d:	89 14 24             	mov    %edx,(%esp)
  802780:	89 d8                	mov    %ebx,%eax
  802782:	d3 e0                	shl    %cl,%eax
  802784:	89 c2                	mov    %eax,%edx
  802786:	8b 44 24 08          	mov    0x8(%esp),%eax
  80278a:	d3 e0                	shl    %cl,%eax
  80278c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802790:	8b 44 24 08          	mov    0x8(%esp),%eax
  802794:	89 f1                	mov    %esi,%ecx
  802796:	d3 e8                	shr    %cl,%eax
  802798:	09 d0                	or     %edx,%eax
  80279a:	d3 eb                	shr    %cl,%ebx
  80279c:	89 da                	mov    %ebx,%edx
  80279e:	f7 f7                	div    %edi
  8027a0:	89 d3                	mov    %edx,%ebx
  8027a2:	f7 24 24             	mull   (%esp)
  8027a5:	89 c6                	mov    %eax,%esi
  8027a7:	89 d1                	mov    %edx,%ecx
  8027a9:	39 d3                	cmp    %edx,%ebx
  8027ab:	0f 82 87 00 00 00    	jb     802838 <__umoddi3+0x134>
  8027b1:	0f 84 91 00 00 00    	je     802848 <__umoddi3+0x144>
  8027b7:	8b 54 24 04          	mov    0x4(%esp),%edx
  8027bb:	29 f2                	sub    %esi,%edx
  8027bd:	19 cb                	sbb    %ecx,%ebx
  8027bf:	89 d8                	mov    %ebx,%eax
  8027c1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8027c5:	d3 e0                	shl    %cl,%eax
  8027c7:	89 e9                	mov    %ebp,%ecx
  8027c9:	d3 ea                	shr    %cl,%edx
  8027cb:	09 d0                	or     %edx,%eax
  8027cd:	89 e9                	mov    %ebp,%ecx
  8027cf:	d3 eb                	shr    %cl,%ebx
  8027d1:	89 da                	mov    %ebx,%edx
  8027d3:	83 c4 1c             	add    $0x1c,%esp
  8027d6:	5b                   	pop    %ebx
  8027d7:	5e                   	pop    %esi
  8027d8:	5f                   	pop    %edi
  8027d9:	5d                   	pop    %ebp
  8027da:	c3                   	ret    
  8027db:	90                   	nop
  8027dc:	89 fd                	mov    %edi,%ebp
  8027de:	85 ff                	test   %edi,%edi
  8027e0:	75 0b                	jne    8027ed <__umoddi3+0xe9>
  8027e2:	b8 01 00 00 00       	mov    $0x1,%eax
  8027e7:	31 d2                	xor    %edx,%edx
  8027e9:	f7 f7                	div    %edi
  8027eb:	89 c5                	mov    %eax,%ebp
  8027ed:	89 f0                	mov    %esi,%eax
  8027ef:	31 d2                	xor    %edx,%edx
  8027f1:	f7 f5                	div    %ebp
  8027f3:	89 c8                	mov    %ecx,%eax
  8027f5:	f7 f5                	div    %ebp
  8027f7:	89 d0                	mov    %edx,%eax
  8027f9:	e9 44 ff ff ff       	jmp    802742 <__umoddi3+0x3e>
  8027fe:	66 90                	xchg   %ax,%ax
  802800:	89 c8                	mov    %ecx,%eax
  802802:	89 f2                	mov    %esi,%edx
  802804:	83 c4 1c             	add    $0x1c,%esp
  802807:	5b                   	pop    %ebx
  802808:	5e                   	pop    %esi
  802809:	5f                   	pop    %edi
  80280a:	5d                   	pop    %ebp
  80280b:	c3                   	ret    
  80280c:	3b 04 24             	cmp    (%esp),%eax
  80280f:	72 06                	jb     802817 <__umoddi3+0x113>
  802811:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802815:	77 0f                	ja     802826 <__umoddi3+0x122>
  802817:	89 f2                	mov    %esi,%edx
  802819:	29 f9                	sub    %edi,%ecx
  80281b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80281f:	89 14 24             	mov    %edx,(%esp)
  802822:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802826:	8b 44 24 04          	mov    0x4(%esp),%eax
  80282a:	8b 14 24             	mov    (%esp),%edx
  80282d:	83 c4 1c             	add    $0x1c,%esp
  802830:	5b                   	pop    %ebx
  802831:	5e                   	pop    %esi
  802832:	5f                   	pop    %edi
  802833:	5d                   	pop    %ebp
  802834:	c3                   	ret    
  802835:	8d 76 00             	lea    0x0(%esi),%esi
  802838:	2b 04 24             	sub    (%esp),%eax
  80283b:	19 fa                	sbb    %edi,%edx
  80283d:	89 d1                	mov    %edx,%ecx
  80283f:	89 c6                	mov    %eax,%esi
  802841:	e9 71 ff ff ff       	jmp    8027b7 <__umoddi3+0xb3>
  802846:	66 90                	xchg   %ax,%ax
  802848:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80284c:	72 ea                	jb     802838 <__umoddi3+0x134>
  80284e:	89 d9                	mov    %ebx,%ecx
  802850:	e9 62 ff ff ff       	jmp    8027b7 <__umoddi3+0xb3>
