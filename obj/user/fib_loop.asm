
obj/user/fib_loop:     file format elf32-i386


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
  800031:	e8 41 01 00 00       	call   800177 <libmain>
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
	atomic_readline("Please enter Fibonacci index:", buff1);
  800048:	83 ec 08             	sub    $0x8,%esp
  80004b:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  800051:	50                   	push   %eax
  800052:	68 20 28 80 00       	push   $0x802820
  800057:	e8 4f 0c 00 00       	call   800cab <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 51 11 00 00       	call   8011c3 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f4             	mov    %eax,-0xc(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 ab 15 00 00       	call   801633 <malloc>
  800088:	83 c4 10             	add    $0x10,%esp
  80008b:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 res = fibonacci(index, memo) ;
  80008e:	83 ec 08             	sub    $0x8,%esp
  800091:	ff 75 f0             	pushl  -0x10(%ebp)
  800094:	ff 75 f4             	pushl  -0xc(%ebp)
  800097:	e8 35 00 00 00       	call   8000d1 <fibonacci>
  80009c:	83 c4 10             	add    $0x10,%esp
  80009f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8000a2:	89 55 ec             	mov    %edx,-0x14(%ebp)

	free(memo);
  8000a5:	83 ec 0c             	sub    $0xc,%esp
  8000a8:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ab:	e8 b1 15 00 00       	call   801661 <free>
  8000b0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8000b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000bc:	68 3e 28 80 00       	push   $0x80283e
  8000c1:	e8 7f 04 00 00       	call   800545 <atomic_cprintf>
  8000c6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000c9:	e8 09 1a 00 00       	call   801ad7 <inctst>
	return;
  8000ce:	90                   	nop
}
  8000cf:	c9                   	leave  
  8000d0:	c3                   	ret    

008000d1 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  8000d1:	55                   	push   %ebp
  8000d2:	89 e5                	mov    %esp,%ebp
  8000d4:	56                   	push   %esi
  8000d5:	53                   	push   %ebx
  8000d6:	83 ec 10             	sub    $0x10,%esp
	for (int i = 0; i <= n; ++i)
  8000d9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8000e0:	eb 72                	jmp    800154 <fibonacci+0x83>
	{
		if (i <= 1)
  8000e2:	83 7d f4 01          	cmpl   $0x1,-0xc(%ebp)
  8000e6:	7f 1e                	jg     800106 <fibonacci+0x35>
			memo[i] = 1;
  8000e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000eb:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  8000f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000f5:	01 d0                	add    %edx,%eax
  8000f7:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  8000fd:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  800104:	eb 4b                	jmp    800151 <fibonacci+0x80>
		else
			memo[i] = memo[i-1] + memo[i-2] ;
  800106:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800109:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800110:	8b 45 0c             	mov    0xc(%ebp),%eax
  800113:	8d 34 02             	lea    (%edx,%eax,1),%esi
  800116:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800119:	05 ff ff ff 1f       	add    $0x1fffffff,%eax
  80011e:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800125:	8b 45 0c             	mov    0xc(%ebp),%eax
  800128:	01 d0                	add    %edx,%eax
  80012a:	8b 08                	mov    (%eax),%ecx
  80012c:	8b 58 04             	mov    0x4(%eax),%ebx
  80012f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800132:	05 fe ff ff 1f       	add    $0x1ffffffe,%eax
  800137:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80013e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800141:	01 d0                	add    %edx,%eax
  800143:	8b 50 04             	mov    0x4(%eax),%edx
  800146:	8b 00                	mov    (%eax),%eax
  800148:	01 c8                	add    %ecx,%eax
  80014a:	11 da                	adc    %ebx,%edx
  80014c:	89 06                	mov    %eax,(%esi)
  80014e:	89 56 04             	mov    %edx,0x4(%esi)
}


int64 fibonacci(int n, int64 *memo)
{
	for (int i = 0; i <= n; ++i)
  800151:	ff 45 f4             	incl   -0xc(%ebp)
  800154:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800157:	3b 45 08             	cmp    0x8(%ebp),%eax
  80015a:	7e 86                	jle    8000e2 <fibonacci+0x11>
		if (i <= 1)
			memo[i] = 1;
		else
			memo[i] = memo[i-1] + memo[i-2] ;
	}
	return memo[n];
  80015c:	8b 45 08             	mov    0x8(%ebp),%eax
  80015f:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800166:	8b 45 0c             	mov    0xc(%ebp),%eax
  800169:	01 d0                	add    %edx,%eax
  80016b:	8b 50 04             	mov    0x4(%eax),%edx
  80016e:	8b 00                	mov    (%eax),%eax
}
  800170:	83 c4 10             	add    $0x10,%esp
  800173:	5b                   	pop    %ebx
  800174:	5e                   	pop    %esi
  800175:	5d                   	pop    %ebp
  800176:	c3                   	ret    

00800177 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800177:	55                   	push   %ebp
  800178:	89 e5                	mov    %esp,%ebp
  80017a:	57                   	push   %edi
  80017b:	56                   	push   %esi
  80017c:	53                   	push   %ebx
  80017d:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800183:	e8 47 18 00 00       	call   8019cf <sys_getenvindex>
  800188:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80018b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80018e:	89 d0                	mov    %edx,%eax
  800190:	c1 e0 03             	shl    $0x3,%eax
  800193:	01 d0                	add    %edx,%eax
  800195:	c1 e0 06             	shl    $0x6,%eax
  800198:	01 d0                	add    %edx,%eax
  80019a:	c1 e0 03             	shl    $0x3,%eax
  80019d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001a2:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ac:	8a 40 10             	mov    0x10(%eax),%al
  8001af:	84 c0                	test   %al,%al
  8001b1:	74 0d                	je     8001c0 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8001b8:	83 c0 10             	add    $0x10,%eax
  8001bb:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001c0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001c4:	7e 0a                	jle    8001d0 <libmain+0x59>
		binaryname = argv[0];
  8001c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001c9:	8b 00                	mov    (%eax),%eax
  8001cb:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8001d0:	83 ec 08             	sub    $0x8,%esp
  8001d3:	ff 75 0c             	pushl  0xc(%ebp)
  8001d6:	ff 75 08             	pushl  0x8(%ebp)
  8001d9:	e8 5a fe ff ff       	call   800038 <_main>
  8001de:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001e1:	a1 00 40 80 00       	mov    0x804000,%eax
  8001e6:	85 c0                	test   %eax,%eax
  8001e8:	0f 84 d3 01 00 00    	je     8003c1 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001ee:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001f4:	bb cf 29 80 00       	mov    $0x8029cf,%ebx
  8001f9:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001fe:	89 c7                	mov    %eax,%edi
  800200:	89 de                	mov    %ebx,%esi
  800202:	89 d1                	mov    %edx,%ecx
  800204:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800206:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80020c:	b9 56 00 00 00       	mov    $0x56,%ecx
  800211:	b0 00                	mov    $0x0,%al
  800213:	89 d7                	mov    %edx,%edi
  800215:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800217:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80021e:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800221:	83 ec 08             	sub    $0x8,%esp
  800224:	50                   	push   %eax
  800225:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80022b:	50                   	push   %eax
  80022c:	e8 9e 19 00 00       	call   801bcf <sys_utilities>
  800231:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800234:	e8 1e 15 00 00       	call   801757 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800239:	83 ec 0c             	sub    $0xc,%esp
  80023c:	68 6c 28 80 00       	push   $0x80286c
  800241:	e8 8d 02 00 00       	call   8004d3 <cprintf>
  800246:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800249:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80024c:	85 c0                	test   %eax,%eax
  80024e:	74 58                	je     8002a8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800250:	e8 98 19 00 00       	call   801bed <sys_get_optimal_num_faults>
  800255:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800258:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80025e:	bb 33 2a 80 00       	mov    $0x802a33,%ebx
  800263:	ba 11 00 00 00       	mov    $0x11,%edx
  800268:	89 c7                	mov    %eax,%edi
  80026a:	89 de                	mov    %ebx,%esi
  80026c:	89 d1                	mov    %edx,%ecx
  80026e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800270:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800273:	b9 53 00 00 00       	mov    $0x53,%ecx
  800278:	b0 00                	mov    $0x0,%al
  80027a:	89 d7                	mov    %edx,%edi
  80027c:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80027e:	83 ec 08             	sub    $0x8,%esp
  800281:	ff 75 dc             	pushl  -0x24(%ebp)
  800284:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80028a:	50                   	push   %eax
  80028b:	e8 3f 19 00 00       	call   801bcf <sys_utilities>
  800290:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800293:	83 ec 08             	sub    $0x8,%esp
  800296:	ff 75 dc             	pushl  -0x24(%ebp)
  800299:	68 94 28 80 00       	push   $0x802894
  80029e:	e8 30 02 00 00       	call   8004d3 <cprintf>
  8002a3:	83 c4 10             	add    $0x10,%esp
  8002a6:	eb 59                	jmp    800301 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002a8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ad:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002b8:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002be:	83 ec 04             	sub    $0x4,%esp
  8002c1:	52                   	push   %edx
  8002c2:	50                   	push   %eax
  8002c3:	68 b8 28 80 00       	push   $0x8028b8
  8002c8:	e8 06 02 00 00       	call   8004d3 <cprintf>
  8002cd:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002d0:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d5:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002db:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e0:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002f1:	51                   	push   %ecx
  8002f2:	52                   	push   %edx
  8002f3:	50                   	push   %eax
  8002f4:	68 e4 28 80 00       	push   $0x8028e4
  8002f9:	e8 d5 01 00 00       	call   8004d3 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800301:	a1 20 40 80 00       	mov    0x804020,%eax
  800306:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80030c:	83 ec 08             	sub    $0x8,%esp
  80030f:	50                   	push   %eax
  800310:	68 41 29 80 00       	push   $0x802941
  800315:	e8 b9 01 00 00       	call   8004d3 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80031d:	83 ec 0c             	sub    $0xc,%esp
  800320:	68 5a 29 80 00       	push   $0x80295a
  800325:	e8 a9 01 00 00       	call   8004d3 <cprintf>
  80032a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80032d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800334:	eb 28                	jmp    80035e <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80033e:	81 c2 74 04 00 00    	add    $0x474,%edx
  800344:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800347:	83 ec 04             	sub    $0x4,%esp
  80034a:	50                   	push   %eax
  80034b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80034e:	68 76 29 80 00       	push   $0x802976
  800353:	e8 7b 01 00 00       	call   8004d3 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80035b:	ff 45 e4             	incl   -0x1c(%ebp)
  80035e:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800362:	7e d2                	jle    800336 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 85 29 80 00       	push   $0x802985
  80036c:	e8 62 01 00 00       	call   8004d3 <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800374:	a1 20 40 80 00       	mov    0x804020,%eax
  800379:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80037f:	83 ec 08             	sub    $0x8,%esp
  800382:	50                   	push   %eax
  800383:	68 8c 29 80 00       	push   $0x80298c
  800388:	e8 46 01 00 00       	call   8004d3 <cprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800390:	a1 20 40 80 00       	mov    0x804020,%eax
  800395:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80039b:	83 ec 08             	sub    $0x8,%esp
  80039e:	50                   	push   %eax
  80039f:	68 ac 29 80 00       	push   $0x8029ac
  8003a4:	e8 2a 01 00 00       	call   8004d3 <cprintf>
  8003a9:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ac:	83 ec 0c             	sub    $0xc,%esp
  8003af:	68 6c 28 80 00       	push   $0x80286c
  8003b4:	e8 1a 01 00 00       	call   8004d3 <cprintf>
  8003b9:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003bc:	e8 b0 13 00 00       	call   801771 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003c1:	e8 1f 00 00 00       	call   8003e5 <exit>
}
  8003c6:	90                   	nop
  8003c7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ca:	5b                   	pop    %ebx
  8003cb:	5e                   	pop    %esi
  8003cc:	5f                   	pop    %edi
  8003cd:	5d                   	pop    %ebp
  8003ce:	c3                   	ret    

008003cf <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003cf:	55                   	push   %ebp
  8003d0:	89 e5                	mov    %esp,%ebp
  8003d2:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003d5:	83 ec 0c             	sub    $0xc,%esp
  8003d8:	6a 00                	push   $0x0
  8003da:	e8 bc 15 00 00       	call   80199b <sys_destroy_env>
  8003df:	83 c4 10             	add    $0x10,%esp
}
  8003e2:	90                   	nop
  8003e3:	c9                   	leave  
  8003e4:	c3                   	ret    

008003e5 <exit>:

void
exit(void)
{
  8003e5:	55                   	push   %ebp
  8003e6:	89 e5                	mov    %esp,%ebp
  8003e8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003eb:	e8 11 16 00 00       	call   801a01 <sys_exit_env>
}
  8003f0:	90                   	nop
  8003f1:	c9                   	leave  
  8003f2:	c3                   	ret    

008003f3 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8003f3:	55                   	push   %ebp
  8003f4:	89 e5                	mov    %esp,%ebp
  8003f6:	53                   	push   %ebx
  8003f7:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8003fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fd:	8b 00                	mov    (%eax),%eax
  8003ff:	8d 48 01             	lea    0x1(%eax),%ecx
  800402:	8b 55 0c             	mov    0xc(%ebp),%edx
  800405:	89 0a                	mov    %ecx,(%edx)
  800407:	8b 55 08             	mov    0x8(%ebp),%edx
  80040a:	88 d1                	mov    %dl,%cl
  80040c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80040f:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800413:	8b 45 0c             	mov    0xc(%ebp),%eax
  800416:	8b 00                	mov    (%eax),%eax
  800418:	3d ff 00 00 00       	cmp    $0xff,%eax
  80041d:	75 30                	jne    80044f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80041f:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800425:	a0 40 40 80 00       	mov    0x804040,%al
  80042a:	0f b6 c0             	movzbl %al,%eax
  80042d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800430:	8b 09                	mov    (%ecx),%ecx
  800432:	89 cb                	mov    %ecx,%ebx
  800434:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800437:	83 c1 08             	add    $0x8,%ecx
  80043a:	52                   	push   %edx
  80043b:	50                   	push   %eax
  80043c:	53                   	push   %ebx
  80043d:	51                   	push   %ecx
  80043e:	e8 d0 12 00 00       	call   801713 <sys_cputs>
  800443:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800446:	8b 45 0c             	mov    0xc(%ebp),%eax
  800449:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80044f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800452:	8b 40 04             	mov    0x4(%eax),%eax
  800455:	8d 50 01             	lea    0x1(%eax),%edx
  800458:	8b 45 0c             	mov    0xc(%ebp),%eax
  80045b:	89 50 04             	mov    %edx,0x4(%eax)
}
  80045e:	90                   	nop
  80045f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800462:	c9                   	leave  
  800463:	c3                   	ret    

00800464 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800464:	55                   	push   %ebp
  800465:	89 e5                	mov    %esp,%ebp
  800467:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80046d:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800474:	00 00 00 
	b.cnt = 0;
  800477:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80047e:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800481:	ff 75 0c             	pushl  0xc(%ebp)
  800484:	ff 75 08             	pushl  0x8(%ebp)
  800487:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80048d:	50                   	push   %eax
  80048e:	68 f3 03 80 00       	push   $0x8003f3
  800493:	e8 5a 02 00 00       	call   8006f2 <vprintfmt>
  800498:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80049b:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8004a1:	a0 40 40 80 00       	mov    0x804040,%al
  8004a6:	0f b6 c0             	movzbl %al,%eax
  8004a9:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8004af:	52                   	push   %edx
  8004b0:	50                   	push   %eax
  8004b1:	51                   	push   %ecx
  8004b2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004b8:	83 c0 08             	add    $0x8,%eax
  8004bb:	50                   	push   %eax
  8004bc:	e8 52 12 00 00       	call   801713 <sys_cputs>
  8004c1:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8004c4:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8004cb:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8004d1:	c9                   	leave  
  8004d2:	c3                   	ret    

008004d3 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8004d3:	55                   	push   %ebp
  8004d4:	89 e5                	mov    %esp,%ebp
  8004d6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004d9:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8004e0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e9:	83 ec 08             	sub    $0x8,%esp
  8004ec:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ef:	50                   	push   %eax
  8004f0:	e8 6f ff ff ff       	call   800464 <vcprintf>
  8004f5:	83 c4 10             	add    $0x10,%esp
  8004f8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004fe:	c9                   	leave  
  8004ff:	c3                   	ret    

00800500 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800500:	55                   	push   %ebp
  800501:	89 e5                	mov    %esp,%ebp
  800503:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800506:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80050d:	8b 45 08             	mov    0x8(%ebp),%eax
  800510:	c1 e0 08             	shl    $0x8,%eax
  800513:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800518:	8d 45 0c             	lea    0xc(%ebp),%eax
  80051b:	83 c0 04             	add    $0x4,%eax
  80051e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800521:	8b 45 0c             	mov    0xc(%ebp),%eax
  800524:	83 ec 08             	sub    $0x8,%esp
  800527:	ff 75 f4             	pushl  -0xc(%ebp)
  80052a:	50                   	push   %eax
  80052b:	e8 34 ff ff ff       	call   800464 <vcprintf>
  800530:	83 c4 10             	add    $0x10,%esp
  800533:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800536:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  80053d:	07 00 00 

	return cnt;
  800540:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800543:	c9                   	leave  
  800544:	c3                   	ret    

00800545 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800545:	55                   	push   %ebp
  800546:	89 e5                	mov    %esp,%ebp
  800548:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80054b:	e8 07 12 00 00       	call   801757 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800550:	8d 45 0c             	lea    0xc(%ebp),%eax
  800553:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800556:	8b 45 08             	mov    0x8(%ebp),%eax
  800559:	83 ec 08             	sub    $0x8,%esp
  80055c:	ff 75 f4             	pushl  -0xc(%ebp)
  80055f:	50                   	push   %eax
  800560:	e8 ff fe ff ff       	call   800464 <vcprintf>
  800565:	83 c4 10             	add    $0x10,%esp
  800568:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80056b:	e8 01 12 00 00       	call   801771 <sys_unlock_cons>
	return cnt;
  800570:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800573:	c9                   	leave  
  800574:	c3                   	ret    

00800575 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800575:	55                   	push   %ebp
  800576:	89 e5                	mov    %esp,%ebp
  800578:	53                   	push   %ebx
  800579:	83 ec 14             	sub    $0x14,%esp
  80057c:	8b 45 10             	mov    0x10(%ebp),%eax
  80057f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800582:	8b 45 14             	mov    0x14(%ebp),%eax
  800585:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800588:	8b 45 18             	mov    0x18(%ebp),%eax
  80058b:	ba 00 00 00 00       	mov    $0x0,%edx
  800590:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800593:	77 55                	ja     8005ea <printnum+0x75>
  800595:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800598:	72 05                	jb     80059f <printnum+0x2a>
  80059a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80059d:	77 4b                	ja     8005ea <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80059f:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8005a2:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8005a5:	8b 45 18             	mov    0x18(%ebp),%eax
  8005a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8005ad:	52                   	push   %edx
  8005ae:	50                   	push   %eax
  8005af:	ff 75 f4             	pushl  -0xc(%ebp)
  8005b2:	ff 75 f0             	pushl  -0x10(%ebp)
  8005b5:	e8 fe 1f 00 00       	call   8025b8 <__udivdi3>
  8005ba:	83 c4 10             	add    $0x10,%esp
  8005bd:	83 ec 04             	sub    $0x4,%esp
  8005c0:	ff 75 20             	pushl  0x20(%ebp)
  8005c3:	53                   	push   %ebx
  8005c4:	ff 75 18             	pushl  0x18(%ebp)
  8005c7:	52                   	push   %edx
  8005c8:	50                   	push   %eax
  8005c9:	ff 75 0c             	pushl  0xc(%ebp)
  8005cc:	ff 75 08             	pushl  0x8(%ebp)
  8005cf:	e8 a1 ff ff ff       	call   800575 <printnum>
  8005d4:	83 c4 20             	add    $0x20,%esp
  8005d7:	eb 1a                	jmp    8005f3 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8005d9:	83 ec 08             	sub    $0x8,%esp
  8005dc:	ff 75 0c             	pushl  0xc(%ebp)
  8005df:	ff 75 20             	pushl  0x20(%ebp)
  8005e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e5:	ff d0                	call   *%eax
  8005e7:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8005ea:	ff 4d 1c             	decl   0x1c(%ebp)
  8005ed:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8005f1:	7f e6                	jg     8005d9 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8005f3:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8005f6:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005fe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800601:	53                   	push   %ebx
  800602:	51                   	push   %ecx
  800603:	52                   	push   %edx
  800604:	50                   	push   %eax
  800605:	e8 be 20 00 00       	call   8026c8 <__umoddi3>
  80060a:	83 c4 10             	add    $0x10,%esp
  80060d:	05 b4 2c 80 00       	add    $0x802cb4,%eax
  800612:	8a 00                	mov    (%eax),%al
  800614:	0f be c0             	movsbl %al,%eax
  800617:	83 ec 08             	sub    $0x8,%esp
  80061a:	ff 75 0c             	pushl  0xc(%ebp)
  80061d:	50                   	push   %eax
  80061e:	8b 45 08             	mov    0x8(%ebp),%eax
  800621:	ff d0                	call   *%eax
  800623:	83 c4 10             	add    $0x10,%esp
}
  800626:	90                   	nop
  800627:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80062a:	c9                   	leave  
  80062b:	c3                   	ret    

0080062c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80062c:	55                   	push   %ebp
  80062d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80062f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800633:	7e 1c                	jle    800651 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800635:	8b 45 08             	mov    0x8(%ebp),%eax
  800638:	8b 00                	mov    (%eax),%eax
  80063a:	8d 50 08             	lea    0x8(%eax),%edx
  80063d:	8b 45 08             	mov    0x8(%ebp),%eax
  800640:	89 10                	mov    %edx,(%eax)
  800642:	8b 45 08             	mov    0x8(%ebp),%eax
  800645:	8b 00                	mov    (%eax),%eax
  800647:	83 e8 08             	sub    $0x8,%eax
  80064a:	8b 50 04             	mov    0x4(%eax),%edx
  80064d:	8b 00                	mov    (%eax),%eax
  80064f:	eb 40                	jmp    800691 <getuint+0x65>
	else if (lflag)
  800651:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800655:	74 1e                	je     800675 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800657:	8b 45 08             	mov    0x8(%ebp),%eax
  80065a:	8b 00                	mov    (%eax),%eax
  80065c:	8d 50 04             	lea    0x4(%eax),%edx
  80065f:	8b 45 08             	mov    0x8(%ebp),%eax
  800662:	89 10                	mov    %edx,(%eax)
  800664:	8b 45 08             	mov    0x8(%ebp),%eax
  800667:	8b 00                	mov    (%eax),%eax
  800669:	83 e8 04             	sub    $0x4,%eax
  80066c:	8b 00                	mov    (%eax),%eax
  80066e:	ba 00 00 00 00       	mov    $0x0,%edx
  800673:	eb 1c                	jmp    800691 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800675:	8b 45 08             	mov    0x8(%ebp),%eax
  800678:	8b 00                	mov    (%eax),%eax
  80067a:	8d 50 04             	lea    0x4(%eax),%edx
  80067d:	8b 45 08             	mov    0x8(%ebp),%eax
  800680:	89 10                	mov    %edx,(%eax)
  800682:	8b 45 08             	mov    0x8(%ebp),%eax
  800685:	8b 00                	mov    (%eax),%eax
  800687:	83 e8 04             	sub    $0x4,%eax
  80068a:	8b 00                	mov    (%eax),%eax
  80068c:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800691:	5d                   	pop    %ebp
  800692:	c3                   	ret    

00800693 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800693:	55                   	push   %ebp
  800694:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800696:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80069a:	7e 1c                	jle    8006b8 <getint+0x25>
		return va_arg(*ap, long long);
  80069c:	8b 45 08             	mov    0x8(%ebp),%eax
  80069f:	8b 00                	mov    (%eax),%eax
  8006a1:	8d 50 08             	lea    0x8(%eax),%edx
  8006a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a7:	89 10                	mov    %edx,(%eax)
  8006a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ac:	8b 00                	mov    (%eax),%eax
  8006ae:	83 e8 08             	sub    $0x8,%eax
  8006b1:	8b 50 04             	mov    0x4(%eax),%edx
  8006b4:	8b 00                	mov    (%eax),%eax
  8006b6:	eb 38                	jmp    8006f0 <getint+0x5d>
	else if (lflag)
  8006b8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006bc:	74 1a                	je     8006d8 <getint+0x45>
		return va_arg(*ap, long);
  8006be:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c1:	8b 00                	mov    (%eax),%eax
  8006c3:	8d 50 04             	lea    0x4(%eax),%edx
  8006c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c9:	89 10                	mov    %edx,(%eax)
  8006cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ce:	8b 00                	mov    (%eax),%eax
  8006d0:	83 e8 04             	sub    $0x4,%eax
  8006d3:	8b 00                	mov    (%eax),%eax
  8006d5:	99                   	cltd   
  8006d6:	eb 18                	jmp    8006f0 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8006d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006db:	8b 00                	mov    (%eax),%eax
  8006dd:	8d 50 04             	lea    0x4(%eax),%edx
  8006e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e3:	89 10                	mov    %edx,(%eax)
  8006e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e8:	8b 00                	mov    (%eax),%eax
  8006ea:	83 e8 04             	sub    $0x4,%eax
  8006ed:	8b 00                	mov    (%eax),%eax
  8006ef:	99                   	cltd   
}
  8006f0:	5d                   	pop    %ebp
  8006f1:	c3                   	ret    

008006f2 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8006f2:	55                   	push   %ebp
  8006f3:	89 e5                	mov    %esp,%ebp
  8006f5:	56                   	push   %esi
  8006f6:	53                   	push   %ebx
  8006f7:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006fa:	eb 17                	jmp    800713 <vprintfmt+0x21>
			if (ch == '\0')
  8006fc:	85 db                	test   %ebx,%ebx
  8006fe:	0f 84 c1 03 00 00    	je     800ac5 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800704:	83 ec 08             	sub    $0x8,%esp
  800707:	ff 75 0c             	pushl  0xc(%ebp)
  80070a:	53                   	push   %ebx
  80070b:	8b 45 08             	mov    0x8(%ebp),%eax
  80070e:	ff d0                	call   *%eax
  800710:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800713:	8b 45 10             	mov    0x10(%ebp),%eax
  800716:	8d 50 01             	lea    0x1(%eax),%edx
  800719:	89 55 10             	mov    %edx,0x10(%ebp)
  80071c:	8a 00                	mov    (%eax),%al
  80071e:	0f b6 d8             	movzbl %al,%ebx
  800721:	83 fb 25             	cmp    $0x25,%ebx
  800724:	75 d6                	jne    8006fc <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800726:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80072a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800731:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800738:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80073f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800746:	8b 45 10             	mov    0x10(%ebp),%eax
  800749:	8d 50 01             	lea    0x1(%eax),%edx
  80074c:	89 55 10             	mov    %edx,0x10(%ebp)
  80074f:	8a 00                	mov    (%eax),%al
  800751:	0f b6 d8             	movzbl %al,%ebx
  800754:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800757:	83 f8 5b             	cmp    $0x5b,%eax
  80075a:	0f 87 3d 03 00 00    	ja     800a9d <vprintfmt+0x3ab>
  800760:	8b 04 85 d8 2c 80 00 	mov    0x802cd8(,%eax,4),%eax
  800767:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800769:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80076d:	eb d7                	jmp    800746 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80076f:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800773:	eb d1                	jmp    800746 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800775:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80077c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80077f:	89 d0                	mov    %edx,%eax
  800781:	c1 e0 02             	shl    $0x2,%eax
  800784:	01 d0                	add    %edx,%eax
  800786:	01 c0                	add    %eax,%eax
  800788:	01 d8                	add    %ebx,%eax
  80078a:	83 e8 30             	sub    $0x30,%eax
  80078d:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800790:	8b 45 10             	mov    0x10(%ebp),%eax
  800793:	8a 00                	mov    (%eax),%al
  800795:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800798:	83 fb 2f             	cmp    $0x2f,%ebx
  80079b:	7e 3e                	jle    8007db <vprintfmt+0xe9>
  80079d:	83 fb 39             	cmp    $0x39,%ebx
  8007a0:	7f 39                	jg     8007db <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007a2:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8007a5:	eb d5                	jmp    80077c <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8007a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8007aa:	83 c0 04             	add    $0x4,%eax
  8007ad:	89 45 14             	mov    %eax,0x14(%ebp)
  8007b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8007b3:	83 e8 04             	sub    $0x4,%eax
  8007b6:	8b 00                	mov    (%eax),%eax
  8007b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8007bb:	eb 1f                	jmp    8007dc <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007bd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c1:	79 83                	jns    800746 <vprintfmt+0x54>
				width = 0;
  8007c3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8007ca:	e9 77 ff ff ff       	jmp    800746 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8007cf:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8007d6:	e9 6b ff ff ff       	jmp    800746 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8007db:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8007dc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007e0:	0f 89 60 ff ff ff    	jns    800746 <vprintfmt+0x54>
				width = precision, precision = -1;
  8007e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007e9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8007ec:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8007f3:	e9 4e ff ff ff       	jmp    800746 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8007f8:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007fb:	e9 46 ff ff ff       	jmp    800746 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800800:	8b 45 14             	mov    0x14(%ebp),%eax
  800803:	83 c0 04             	add    $0x4,%eax
  800806:	89 45 14             	mov    %eax,0x14(%ebp)
  800809:	8b 45 14             	mov    0x14(%ebp),%eax
  80080c:	83 e8 04             	sub    $0x4,%eax
  80080f:	8b 00                	mov    (%eax),%eax
  800811:	83 ec 08             	sub    $0x8,%esp
  800814:	ff 75 0c             	pushl  0xc(%ebp)
  800817:	50                   	push   %eax
  800818:	8b 45 08             	mov    0x8(%ebp),%eax
  80081b:	ff d0                	call   *%eax
  80081d:	83 c4 10             	add    $0x10,%esp
			break;
  800820:	e9 9b 02 00 00       	jmp    800ac0 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800825:	8b 45 14             	mov    0x14(%ebp),%eax
  800828:	83 c0 04             	add    $0x4,%eax
  80082b:	89 45 14             	mov    %eax,0x14(%ebp)
  80082e:	8b 45 14             	mov    0x14(%ebp),%eax
  800831:	83 e8 04             	sub    $0x4,%eax
  800834:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800836:	85 db                	test   %ebx,%ebx
  800838:	79 02                	jns    80083c <vprintfmt+0x14a>
				err = -err;
  80083a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80083c:	83 fb 64             	cmp    $0x64,%ebx
  80083f:	7f 0b                	jg     80084c <vprintfmt+0x15a>
  800841:	8b 34 9d 20 2b 80 00 	mov    0x802b20(,%ebx,4),%esi
  800848:	85 f6                	test   %esi,%esi
  80084a:	75 19                	jne    800865 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80084c:	53                   	push   %ebx
  80084d:	68 c5 2c 80 00       	push   $0x802cc5
  800852:	ff 75 0c             	pushl  0xc(%ebp)
  800855:	ff 75 08             	pushl  0x8(%ebp)
  800858:	e8 70 02 00 00       	call   800acd <printfmt>
  80085d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800860:	e9 5b 02 00 00       	jmp    800ac0 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800865:	56                   	push   %esi
  800866:	68 ce 2c 80 00       	push   $0x802cce
  80086b:	ff 75 0c             	pushl  0xc(%ebp)
  80086e:	ff 75 08             	pushl  0x8(%ebp)
  800871:	e8 57 02 00 00       	call   800acd <printfmt>
  800876:	83 c4 10             	add    $0x10,%esp
			break;
  800879:	e9 42 02 00 00       	jmp    800ac0 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80087e:	8b 45 14             	mov    0x14(%ebp),%eax
  800881:	83 c0 04             	add    $0x4,%eax
  800884:	89 45 14             	mov    %eax,0x14(%ebp)
  800887:	8b 45 14             	mov    0x14(%ebp),%eax
  80088a:	83 e8 04             	sub    $0x4,%eax
  80088d:	8b 30                	mov    (%eax),%esi
  80088f:	85 f6                	test   %esi,%esi
  800891:	75 05                	jne    800898 <vprintfmt+0x1a6>
				p = "(null)";
  800893:	be d1 2c 80 00       	mov    $0x802cd1,%esi
			if (width > 0 && padc != '-')
  800898:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80089c:	7e 6d                	jle    80090b <vprintfmt+0x219>
  80089e:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8008a2:	74 67                	je     80090b <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8008a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008a7:	83 ec 08             	sub    $0x8,%esp
  8008aa:	50                   	push   %eax
  8008ab:	56                   	push   %esi
  8008ac:	e8 26 05 00 00       	call   800dd7 <strnlen>
  8008b1:	83 c4 10             	add    $0x10,%esp
  8008b4:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8008b7:	eb 16                	jmp    8008cf <vprintfmt+0x1dd>
					putch(padc, putdat);
  8008b9:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008bd:	83 ec 08             	sub    $0x8,%esp
  8008c0:	ff 75 0c             	pushl  0xc(%ebp)
  8008c3:	50                   	push   %eax
  8008c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c7:	ff d0                	call   *%eax
  8008c9:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8008cc:	ff 4d e4             	decl   -0x1c(%ebp)
  8008cf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008d3:	7f e4                	jg     8008b9 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008d5:	eb 34                	jmp    80090b <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8008d7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8008db:	74 1c                	je     8008f9 <vprintfmt+0x207>
  8008dd:	83 fb 1f             	cmp    $0x1f,%ebx
  8008e0:	7e 05                	jle    8008e7 <vprintfmt+0x1f5>
  8008e2:	83 fb 7e             	cmp    $0x7e,%ebx
  8008e5:	7e 12                	jle    8008f9 <vprintfmt+0x207>
					putch('?', putdat);
  8008e7:	83 ec 08             	sub    $0x8,%esp
  8008ea:	ff 75 0c             	pushl  0xc(%ebp)
  8008ed:	6a 3f                	push   $0x3f
  8008ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f2:	ff d0                	call   *%eax
  8008f4:	83 c4 10             	add    $0x10,%esp
  8008f7:	eb 0f                	jmp    800908 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8008f9:	83 ec 08             	sub    $0x8,%esp
  8008fc:	ff 75 0c             	pushl  0xc(%ebp)
  8008ff:	53                   	push   %ebx
  800900:	8b 45 08             	mov    0x8(%ebp),%eax
  800903:	ff d0                	call   *%eax
  800905:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800908:	ff 4d e4             	decl   -0x1c(%ebp)
  80090b:	89 f0                	mov    %esi,%eax
  80090d:	8d 70 01             	lea    0x1(%eax),%esi
  800910:	8a 00                	mov    (%eax),%al
  800912:	0f be d8             	movsbl %al,%ebx
  800915:	85 db                	test   %ebx,%ebx
  800917:	74 24                	je     80093d <vprintfmt+0x24b>
  800919:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80091d:	78 b8                	js     8008d7 <vprintfmt+0x1e5>
  80091f:	ff 4d e0             	decl   -0x20(%ebp)
  800922:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800926:	79 af                	jns    8008d7 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800928:	eb 13                	jmp    80093d <vprintfmt+0x24b>
				putch(' ', putdat);
  80092a:	83 ec 08             	sub    $0x8,%esp
  80092d:	ff 75 0c             	pushl  0xc(%ebp)
  800930:	6a 20                	push   $0x20
  800932:	8b 45 08             	mov    0x8(%ebp),%eax
  800935:	ff d0                	call   *%eax
  800937:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80093a:	ff 4d e4             	decl   -0x1c(%ebp)
  80093d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800941:	7f e7                	jg     80092a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800943:	e9 78 01 00 00       	jmp    800ac0 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800948:	83 ec 08             	sub    $0x8,%esp
  80094b:	ff 75 e8             	pushl  -0x18(%ebp)
  80094e:	8d 45 14             	lea    0x14(%ebp),%eax
  800951:	50                   	push   %eax
  800952:	e8 3c fd ff ff       	call   800693 <getint>
  800957:	83 c4 10             	add    $0x10,%esp
  80095a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80095d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800960:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800963:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800966:	85 d2                	test   %edx,%edx
  800968:	79 23                	jns    80098d <vprintfmt+0x29b>
				putch('-', putdat);
  80096a:	83 ec 08             	sub    $0x8,%esp
  80096d:	ff 75 0c             	pushl  0xc(%ebp)
  800970:	6a 2d                	push   $0x2d
  800972:	8b 45 08             	mov    0x8(%ebp),%eax
  800975:	ff d0                	call   *%eax
  800977:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80097a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80097d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800980:	f7 d8                	neg    %eax
  800982:	83 d2 00             	adc    $0x0,%edx
  800985:	f7 da                	neg    %edx
  800987:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80098a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80098d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800994:	e9 bc 00 00 00       	jmp    800a55 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800999:	83 ec 08             	sub    $0x8,%esp
  80099c:	ff 75 e8             	pushl  -0x18(%ebp)
  80099f:	8d 45 14             	lea    0x14(%ebp),%eax
  8009a2:	50                   	push   %eax
  8009a3:	e8 84 fc ff ff       	call   80062c <getuint>
  8009a8:	83 c4 10             	add    $0x10,%esp
  8009ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009ae:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8009b1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009b8:	e9 98 00 00 00       	jmp    800a55 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009bd:	83 ec 08             	sub    $0x8,%esp
  8009c0:	ff 75 0c             	pushl  0xc(%ebp)
  8009c3:	6a 58                	push   $0x58
  8009c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c8:	ff d0                	call   *%eax
  8009ca:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009cd:	83 ec 08             	sub    $0x8,%esp
  8009d0:	ff 75 0c             	pushl  0xc(%ebp)
  8009d3:	6a 58                	push   $0x58
  8009d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d8:	ff d0                	call   *%eax
  8009da:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009dd:	83 ec 08             	sub    $0x8,%esp
  8009e0:	ff 75 0c             	pushl  0xc(%ebp)
  8009e3:	6a 58                	push   $0x58
  8009e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e8:	ff d0                	call   *%eax
  8009ea:	83 c4 10             	add    $0x10,%esp
			break;
  8009ed:	e9 ce 00 00 00       	jmp    800ac0 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8009f2:	83 ec 08             	sub    $0x8,%esp
  8009f5:	ff 75 0c             	pushl  0xc(%ebp)
  8009f8:	6a 30                	push   $0x30
  8009fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fd:	ff d0                	call   *%eax
  8009ff:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800a02:	83 ec 08             	sub    $0x8,%esp
  800a05:	ff 75 0c             	pushl  0xc(%ebp)
  800a08:	6a 78                	push   $0x78
  800a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0d:	ff d0                	call   *%eax
  800a0f:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800a12:	8b 45 14             	mov    0x14(%ebp),%eax
  800a15:	83 c0 04             	add    $0x4,%eax
  800a18:	89 45 14             	mov    %eax,0x14(%ebp)
  800a1b:	8b 45 14             	mov    0x14(%ebp),%eax
  800a1e:	83 e8 04             	sub    $0x4,%eax
  800a21:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a23:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a26:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a2d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a34:	eb 1f                	jmp    800a55 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a36:	83 ec 08             	sub    $0x8,%esp
  800a39:	ff 75 e8             	pushl  -0x18(%ebp)
  800a3c:	8d 45 14             	lea    0x14(%ebp),%eax
  800a3f:	50                   	push   %eax
  800a40:	e8 e7 fb ff ff       	call   80062c <getuint>
  800a45:	83 c4 10             	add    $0x10,%esp
  800a48:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a4b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a4e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a55:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a5c:	83 ec 04             	sub    $0x4,%esp
  800a5f:	52                   	push   %edx
  800a60:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a63:	50                   	push   %eax
  800a64:	ff 75 f4             	pushl  -0xc(%ebp)
  800a67:	ff 75 f0             	pushl  -0x10(%ebp)
  800a6a:	ff 75 0c             	pushl  0xc(%ebp)
  800a6d:	ff 75 08             	pushl  0x8(%ebp)
  800a70:	e8 00 fb ff ff       	call   800575 <printnum>
  800a75:	83 c4 20             	add    $0x20,%esp
			break;
  800a78:	eb 46                	jmp    800ac0 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a7a:	83 ec 08             	sub    $0x8,%esp
  800a7d:	ff 75 0c             	pushl  0xc(%ebp)
  800a80:	53                   	push   %ebx
  800a81:	8b 45 08             	mov    0x8(%ebp),%eax
  800a84:	ff d0                	call   *%eax
  800a86:	83 c4 10             	add    $0x10,%esp
			break;
  800a89:	eb 35                	jmp    800ac0 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a8b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800a92:	eb 2c                	jmp    800ac0 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a94:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800a9b:	eb 23                	jmp    800ac0 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a9d:	83 ec 08             	sub    $0x8,%esp
  800aa0:	ff 75 0c             	pushl  0xc(%ebp)
  800aa3:	6a 25                	push   $0x25
  800aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa8:	ff d0                	call   *%eax
  800aaa:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800aad:	ff 4d 10             	decl   0x10(%ebp)
  800ab0:	eb 03                	jmp    800ab5 <vprintfmt+0x3c3>
  800ab2:	ff 4d 10             	decl   0x10(%ebp)
  800ab5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ab8:	48                   	dec    %eax
  800ab9:	8a 00                	mov    (%eax),%al
  800abb:	3c 25                	cmp    $0x25,%al
  800abd:	75 f3                	jne    800ab2 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800abf:	90                   	nop
		}
	}
  800ac0:	e9 35 fc ff ff       	jmp    8006fa <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ac5:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ac6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800ac9:	5b                   	pop    %ebx
  800aca:	5e                   	pop    %esi
  800acb:	5d                   	pop    %ebp
  800acc:	c3                   	ret    

00800acd <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800acd:	55                   	push   %ebp
  800ace:	89 e5                	mov    %esp,%ebp
  800ad0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ad3:	8d 45 10             	lea    0x10(%ebp),%eax
  800ad6:	83 c0 04             	add    $0x4,%eax
  800ad9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800adc:	8b 45 10             	mov    0x10(%ebp),%eax
  800adf:	ff 75 f4             	pushl  -0xc(%ebp)
  800ae2:	50                   	push   %eax
  800ae3:	ff 75 0c             	pushl  0xc(%ebp)
  800ae6:	ff 75 08             	pushl  0x8(%ebp)
  800ae9:	e8 04 fc ff ff       	call   8006f2 <vprintfmt>
  800aee:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800af1:	90                   	nop
  800af2:	c9                   	leave  
  800af3:	c3                   	ret    

00800af4 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800af4:	55                   	push   %ebp
  800af5:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800af7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800afa:	8b 40 08             	mov    0x8(%eax),%eax
  800afd:	8d 50 01             	lea    0x1(%eax),%edx
  800b00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b03:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800b06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b09:	8b 10                	mov    (%eax),%edx
  800b0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b0e:	8b 40 04             	mov    0x4(%eax),%eax
  800b11:	39 c2                	cmp    %eax,%edx
  800b13:	73 12                	jae    800b27 <sprintputch+0x33>
		*b->buf++ = ch;
  800b15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b18:	8b 00                	mov    (%eax),%eax
  800b1a:	8d 48 01             	lea    0x1(%eax),%ecx
  800b1d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b20:	89 0a                	mov    %ecx,(%edx)
  800b22:	8b 55 08             	mov    0x8(%ebp),%edx
  800b25:	88 10                	mov    %dl,(%eax)
}
  800b27:	90                   	nop
  800b28:	5d                   	pop    %ebp
  800b29:	c3                   	ret    

00800b2a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b2a:	55                   	push   %ebp
  800b2b:	89 e5                	mov    %esp,%ebp
  800b2d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b30:	8b 45 08             	mov    0x8(%ebp),%eax
  800b33:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b39:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3f:	01 d0                	add    %edx,%eax
  800b41:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b44:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b4b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b4f:	74 06                	je     800b57 <vsnprintf+0x2d>
  800b51:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b55:	7f 07                	jg     800b5e <vsnprintf+0x34>
		return -E_INVAL;
  800b57:	b8 03 00 00 00       	mov    $0x3,%eax
  800b5c:	eb 20                	jmp    800b7e <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b5e:	ff 75 14             	pushl  0x14(%ebp)
  800b61:	ff 75 10             	pushl  0x10(%ebp)
  800b64:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b67:	50                   	push   %eax
  800b68:	68 f4 0a 80 00       	push   $0x800af4
  800b6d:	e8 80 fb ff ff       	call   8006f2 <vprintfmt>
  800b72:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b78:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b7e:	c9                   	leave  
  800b7f:	c3                   	ret    

00800b80 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b80:	55                   	push   %ebp
  800b81:	89 e5                	mov    %esp,%ebp
  800b83:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b86:	8d 45 10             	lea    0x10(%ebp),%eax
  800b89:	83 c0 04             	add    $0x4,%eax
  800b8c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b8f:	8b 45 10             	mov    0x10(%ebp),%eax
  800b92:	ff 75 f4             	pushl  -0xc(%ebp)
  800b95:	50                   	push   %eax
  800b96:	ff 75 0c             	pushl  0xc(%ebp)
  800b99:	ff 75 08             	pushl  0x8(%ebp)
  800b9c:	e8 89 ff ff ff       	call   800b2a <vsnprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
  800ba4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ba7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800baa:	c9                   	leave  
  800bab:	c3                   	ret    

00800bac <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800bac:	55                   	push   %ebp
  800bad:	89 e5                	mov    %esp,%ebp
  800baf:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800bb2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800bb6:	74 13                	je     800bcb <readline+0x1f>
		cprintf("%s", prompt);
  800bb8:	83 ec 08             	sub    $0x8,%esp
  800bbb:	ff 75 08             	pushl  0x8(%ebp)
  800bbe:	68 48 2e 80 00       	push   $0x802e48
  800bc3:	e8 0b f9 ff ff       	call   8004d3 <cprintf>
  800bc8:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800bcb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bd2:	83 ec 0c             	sub    $0xc,%esp
  800bd5:	6a 00                	push   $0x0
  800bd7:	e8 e2 17 00 00       	call   8023be <iscons>
  800bdc:	83 c4 10             	add    $0x10,%esp
  800bdf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800be2:	e8 be 17 00 00       	call   8023a5 <getchar>
  800be7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800bea:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800bee:	79 22                	jns    800c12 <readline+0x66>
			if (c != -E_EOF)
  800bf0:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800bf4:	0f 84 ad 00 00 00    	je     800ca7 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800bfa:	83 ec 08             	sub    $0x8,%esp
  800bfd:	ff 75 ec             	pushl  -0x14(%ebp)
  800c00:	68 4b 2e 80 00       	push   $0x802e4b
  800c05:	e8 c9 f8 ff ff       	call   8004d3 <cprintf>
  800c0a:	83 c4 10             	add    $0x10,%esp
			break;
  800c0d:	e9 95 00 00 00       	jmp    800ca7 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800c12:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c16:	7e 34                	jle    800c4c <readline+0xa0>
  800c18:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c1f:	7f 2b                	jg     800c4c <readline+0xa0>
			if (echoing)
  800c21:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c25:	74 0e                	je     800c35 <readline+0x89>
				cputchar(c);
  800c27:	83 ec 0c             	sub    $0xc,%esp
  800c2a:	ff 75 ec             	pushl  -0x14(%ebp)
  800c2d:	e8 54 17 00 00       	call   802386 <cputchar>
  800c32:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c38:	8d 50 01             	lea    0x1(%eax),%edx
  800c3b:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c3e:	89 c2                	mov    %eax,%edx
  800c40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c43:	01 d0                	add    %edx,%eax
  800c45:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c48:	88 10                	mov    %dl,(%eax)
  800c4a:	eb 56                	jmp    800ca2 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c4c:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c50:	75 1f                	jne    800c71 <readline+0xc5>
  800c52:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c56:	7e 19                	jle    800c71 <readline+0xc5>
			if (echoing)
  800c58:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c5c:	74 0e                	je     800c6c <readline+0xc0>
				cputchar(c);
  800c5e:	83 ec 0c             	sub    $0xc,%esp
  800c61:	ff 75 ec             	pushl  -0x14(%ebp)
  800c64:	e8 1d 17 00 00       	call   802386 <cputchar>
  800c69:	83 c4 10             	add    $0x10,%esp

			i--;
  800c6c:	ff 4d f4             	decl   -0xc(%ebp)
  800c6f:	eb 31                	jmp    800ca2 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800c71:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800c75:	74 0a                	je     800c81 <readline+0xd5>
  800c77:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800c7b:	0f 85 61 ff ff ff    	jne    800be2 <readline+0x36>
			if (echoing)
  800c81:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c85:	74 0e                	je     800c95 <readline+0xe9>
				cputchar(c);
  800c87:	83 ec 0c             	sub    $0xc,%esp
  800c8a:	ff 75 ec             	pushl  -0x14(%ebp)
  800c8d:	e8 f4 16 00 00       	call   802386 <cputchar>
  800c92:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800c95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9b:	01 d0                	add    %edx,%eax
  800c9d:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800ca0:	eb 06                	jmp    800ca8 <readline+0xfc>
		}
	}
  800ca2:	e9 3b ff ff ff       	jmp    800be2 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800ca7:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800ca8:	90                   	nop
  800ca9:	c9                   	leave  
  800caa:	c3                   	ret    

00800cab <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800cab:	55                   	push   %ebp
  800cac:	89 e5                	mov    %esp,%ebp
  800cae:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800cb1:	e8 a1 0a 00 00       	call   801757 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cb6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cba:	74 13                	je     800ccf <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cbc:	83 ec 08             	sub    $0x8,%esp
  800cbf:	ff 75 08             	pushl  0x8(%ebp)
  800cc2:	68 48 2e 80 00       	push   $0x802e48
  800cc7:	e8 07 f8 ff ff       	call   8004d3 <cprintf>
  800ccc:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800ccf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cd6:	83 ec 0c             	sub    $0xc,%esp
  800cd9:	6a 00                	push   $0x0
  800cdb:	e8 de 16 00 00       	call   8023be <iscons>
  800ce0:	83 c4 10             	add    $0x10,%esp
  800ce3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800ce6:	e8 ba 16 00 00       	call   8023a5 <getchar>
  800ceb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800cee:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800cf2:	79 22                	jns    800d16 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800cf4:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800cf8:	0f 84 ad 00 00 00    	je     800dab <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800cfe:	83 ec 08             	sub    $0x8,%esp
  800d01:	ff 75 ec             	pushl  -0x14(%ebp)
  800d04:	68 4b 2e 80 00       	push   $0x802e4b
  800d09:	e8 c5 f7 ff ff       	call   8004d3 <cprintf>
  800d0e:	83 c4 10             	add    $0x10,%esp
				break;
  800d11:	e9 95 00 00 00       	jmp    800dab <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800d16:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800d1a:	7e 34                	jle    800d50 <atomic_readline+0xa5>
  800d1c:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d23:	7f 2b                	jg     800d50 <atomic_readline+0xa5>
				if (echoing)
  800d25:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d29:	74 0e                	je     800d39 <atomic_readline+0x8e>
					cputchar(c);
  800d2b:	83 ec 0c             	sub    $0xc,%esp
  800d2e:	ff 75 ec             	pushl  -0x14(%ebp)
  800d31:	e8 50 16 00 00       	call   802386 <cputchar>
  800d36:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d3c:	8d 50 01             	lea    0x1(%eax),%edx
  800d3f:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d42:	89 c2                	mov    %eax,%edx
  800d44:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d47:	01 d0                	add    %edx,%eax
  800d49:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d4c:	88 10                	mov    %dl,(%eax)
  800d4e:	eb 56                	jmp    800da6 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d50:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d54:	75 1f                	jne    800d75 <atomic_readline+0xca>
  800d56:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d5a:	7e 19                	jle    800d75 <atomic_readline+0xca>
				if (echoing)
  800d5c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d60:	74 0e                	je     800d70 <atomic_readline+0xc5>
					cputchar(c);
  800d62:	83 ec 0c             	sub    $0xc,%esp
  800d65:	ff 75 ec             	pushl  -0x14(%ebp)
  800d68:	e8 19 16 00 00       	call   802386 <cputchar>
  800d6d:	83 c4 10             	add    $0x10,%esp
				i--;
  800d70:	ff 4d f4             	decl   -0xc(%ebp)
  800d73:	eb 31                	jmp    800da6 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800d75:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800d79:	74 0a                	je     800d85 <atomic_readline+0xda>
  800d7b:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800d7f:	0f 85 61 ff ff ff    	jne    800ce6 <atomic_readline+0x3b>
				if (echoing)
  800d85:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d89:	74 0e                	je     800d99 <atomic_readline+0xee>
					cputchar(c);
  800d8b:	83 ec 0c             	sub    $0xc,%esp
  800d8e:	ff 75 ec             	pushl  -0x14(%ebp)
  800d91:	e8 f0 15 00 00       	call   802386 <cputchar>
  800d96:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800d99:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9f:	01 d0                	add    %edx,%eax
  800da1:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800da4:	eb 06                	jmp    800dac <atomic_readline+0x101>
			}
		}
  800da6:	e9 3b ff ff ff       	jmp    800ce6 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800dab:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800dac:	e8 c0 09 00 00       	call   801771 <sys_unlock_cons>
}
  800db1:	90                   	nop
  800db2:	c9                   	leave  
  800db3:	c3                   	ret    

00800db4 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800db4:	55                   	push   %ebp
  800db5:	89 e5                	mov    %esp,%ebp
  800db7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800dba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc1:	eb 06                	jmp    800dc9 <strlen+0x15>
		n++;
  800dc3:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800dc6:	ff 45 08             	incl   0x8(%ebp)
  800dc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcc:	8a 00                	mov    (%eax),%al
  800dce:	84 c0                	test   %al,%al
  800dd0:	75 f1                	jne    800dc3 <strlen+0xf>
		n++;
	return n;
  800dd2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dd5:	c9                   	leave  
  800dd6:	c3                   	ret    

00800dd7 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800dd7:	55                   	push   %ebp
  800dd8:	89 e5                	mov    %esp,%ebp
  800dda:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ddd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800de4:	eb 09                	jmp    800def <strnlen+0x18>
		n++;
  800de6:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800de9:	ff 45 08             	incl   0x8(%ebp)
  800dec:	ff 4d 0c             	decl   0xc(%ebp)
  800def:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800df3:	74 09                	je     800dfe <strnlen+0x27>
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	8a 00                	mov    (%eax),%al
  800dfa:	84 c0                	test   %al,%al
  800dfc:	75 e8                	jne    800de6 <strnlen+0xf>
		n++;
	return n;
  800dfe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e01:	c9                   	leave  
  800e02:	c3                   	ret    

00800e03 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e03:	55                   	push   %ebp
  800e04:	89 e5                	mov    %esp,%ebp
  800e06:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e0f:	90                   	nop
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	8d 50 01             	lea    0x1(%eax),%edx
  800e16:	89 55 08             	mov    %edx,0x8(%ebp)
  800e19:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e1f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e22:	8a 12                	mov    (%edx),%dl
  800e24:	88 10                	mov    %dl,(%eax)
  800e26:	8a 00                	mov    (%eax),%al
  800e28:	84 c0                	test   %al,%al
  800e2a:	75 e4                	jne    800e10 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e2c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e2f:	c9                   	leave  
  800e30:	c3                   	ret    

00800e31 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e31:	55                   	push   %ebp
  800e32:	89 e5                	mov    %esp,%ebp
  800e34:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e3d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e44:	eb 1f                	jmp    800e65 <strncpy+0x34>
		*dst++ = *src;
  800e46:	8b 45 08             	mov    0x8(%ebp),%eax
  800e49:	8d 50 01             	lea    0x1(%eax),%edx
  800e4c:	89 55 08             	mov    %edx,0x8(%ebp)
  800e4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e52:	8a 12                	mov    (%edx),%dl
  800e54:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e59:	8a 00                	mov    (%eax),%al
  800e5b:	84 c0                	test   %al,%al
  800e5d:	74 03                	je     800e62 <strncpy+0x31>
			src++;
  800e5f:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e62:	ff 45 fc             	incl   -0x4(%ebp)
  800e65:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e68:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e6b:	72 d9                	jb     800e46 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e6d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e70:	c9                   	leave  
  800e71:	c3                   	ret    

00800e72 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e72:	55                   	push   %ebp
  800e73:	89 e5                	mov    %esp,%ebp
  800e75:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e7e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e82:	74 30                	je     800eb4 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e84:	eb 16                	jmp    800e9c <strlcpy+0x2a>
			*dst++ = *src++;
  800e86:	8b 45 08             	mov    0x8(%ebp),%eax
  800e89:	8d 50 01             	lea    0x1(%eax),%edx
  800e8c:	89 55 08             	mov    %edx,0x8(%ebp)
  800e8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e92:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e95:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e98:	8a 12                	mov    (%edx),%dl
  800e9a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e9c:	ff 4d 10             	decl   0x10(%ebp)
  800e9f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea3:	74 09                	je     800eae <strlcpy+0x3c>
  800ea5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea8:	8a 00                	mov    (%eax),%al
  800eaa:	84 c0                	test   %al,%al
  800eac:	75 d8                	jne    800e86 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800eb4:	8b 55 08             	mov    0x8(%ebp),%edx
  800eb7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eba:	29 c2                	sub    %eax,%edx
  800ebc:	89 d0                	mov    %edx,%eax
}
  800ebe:	c9                   	leave  
  800ebf:	c3                   	ret    

00800ec0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ec0:	55                   	push   %ebp
  800ec1:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ec3:	eb 06                	jmp    800ecb <strcmp+0xb>
		p++, q++;
  800ec5:	ff 45 08             	incl   0x8(%ebp)
  800ec8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	84 c0                	test   %al,%al
  800ed2:	74 0e                	je     800ee2 <strcmp+0x22>
  800ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed7:	8a 10                	mov    (%eax),%dl
  800ed9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edc:	8a 00                	mov    (%eax),%al
  800ede:	38 c2                	cmp    %al,%dl
  800ee0:	74 e3                	je     800ec5 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee5:	8a 00                	mov    (%eax),%al
  800ee7:	0f b6 d0             	movzbl %al,%edx
  800eea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eed:	8a 00                	mov    (%eax),%al
  800eef:	0f b6 c0             	movzbl %al,%eax
  800ef2:	29 c2                	sub    %eax,%edx
  800ef4:	89 d0                	mov    %edx,%eax
}
  800ef6:	5d                   	pop    %ebp
  800ef7:	c3                   	ret    

00800ef8 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ef8:	55                   	push   %ebp
  800ef9:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800efb:	eb 09                	jmp    800f06 <strncmp+0xe>
		n--, p++, q++;
  800efd:	ff 4d 10             	decl   0x10(%ebp)
  800f00:	ff 45 08             	incl   0x8(%ebp)
  800f03:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f06:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f0a:	74 17                	je     800f23 <strncmp+0x2b>
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8a 00                	mov    (%eax),%al
  800f11:	84 c0                	test   %al,%al
  800f13:	74 0e                	je     800f23 <strncmp+0x2b>
  800f15:	8b 45 08             	mov    0x8(%ebp),%eax
  800f18:	8a 10                	mov    (%eax),%dl
  800f1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1d:	8a 00                	mov    (%eax),%al
  800f1f:	38 c2                	cmp    %al,%dl
  800f21:	74 da                	je     800efd <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f23:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f27:	75 07                	jne    800f30 <strncmp+0x38>
		return 0;
  800f29:	b8 00 00 00 00       	mov    $0x0,%eax
  800f2e:	eb 14                	jmp    800f44 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8a 00                	mov    (%eax),%al
  800f35:	0f b6 d0             	movzbl %al,%edx
  800f38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	0f b6 c0             	movzbl %al,%eax
  800f40:	29 c2                	sub    %eax,%edx
  800f42:	89 d0                	mov    %edx,%eax
}
  800f44:	5d                   	pop    %ebp
  800f45:	c3                   	ret    

00800f46 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f46:	55                   	push   %ebp
  800f47:	89 e5                	mov    %esp,%ebp
  800f49:	83 ec 04             	sub    $0x4,%esp
  800f4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f52:	eb 12                	jmp    800f66 <strchr+0x20>
		if (*s == c)
  800f54:	8b 45 08             	mov    0x8(%ebp),%eax
  800f57:	8a 00                	mov    (%eax),%al
  800f59:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f5c:	75 05                	jne    800f63 <strchr+0x1d>
			return (char *) s;
  800f5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f61:	eb 11                	jmp    800f74 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f63:	ff 45 08             	incl   0x8(%ebp)
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	84 c0                	test   %al,%al
  800f6d:	75 e5                	jne    800f54 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f6f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f74:	c9                   	leave  
  800f75:	c3                   	ret    

00800f76 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f76:	55                   	push   %ebp
  800f77:	89 e5                	mov    %esp,%ebp
  800f79:	83 ec 04             	sub    $0x4,%esp
  800f7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f82:	eb 0d                	jmp    800f91 <strfind+0x1b>
		if (*s == c)
  800f84:	8b 45 08             	mov    0x8(%ebp),%eax
  800f87:	8a 00                	mov    (%eax),%al
  800f89:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f8c:	74 0e                	je     800f9c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f8e:	ff 45 08             	incl   0x8(%ebp)
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	8a 00                	mov    (%eax),%al
  800f96:	84 c0                	test   %al,%al
  800f98:	75 ea                	jne    800f84 <strfind+0xe>
  800f9a:	eb 01                	jmp    800f9d <strfind+0x27>
		if (*s == c)
			break;
  800f9c:	90                   	nop
	return (char *) s;
  800f9d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fa0:	c9                   	leave  
  800fa1:	c3                   	ret    

00800fa2 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fa2:	55                   	push   %ebp
  800fa3:	89 e5                	mov    %esp,%ebp
  800fa5:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fae:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb2:	76 63                	jbe    801017 <memset+0x75>
		uint64 data_block = c;
  800fb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb7:	99                   	cltd   
  800fb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fbb:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc4:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fc8:	c1 e0 08             	shl    $0x8,%eax
  800fcb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fce:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd7:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fdb:	c1 e0 10             	shl    $0x10,%eax
  800fde:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fe1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fe4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fea:	89 c2                	mov    %eax,%edx
  800fec:	b8 00 00 00 00       	mov    $0x0,%eax
  800ff1:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ff4:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ff7:	eb 18                	jmp    801011 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ff9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ffc:	8d 41 08             	lea    0x8(%ecx),%eax
  800fff:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801002:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801005:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801008:	89 01                	mov    %eax,(%ecx)
  80100a:	89 51 04             	mov    %edx,0x4(%ecx)
  80100d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801011:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801015:	77 e2                	ja     800ff9 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801017:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101b:	74 23                	je     801040 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80101d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801020:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801023:	eb 0e                	jmp    801033 <memset+0x91>
			*p8++ = (uint8)c;
  801025:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801028:	8d 50 01             	lea    0x1(%eax),%edx
  80102b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80102e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801031:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801033:	8b 45 10             	mov    0x10(%ebp),%eax
  801036:	8d 50 ff             	lea    -0x1(%eax),%edx
  801039:	89 55 10             	mov    %edx,0x10(%ebp)
  80103c:	85 c0                	test   %eax,%eax
  80103e:	75 e5                	jne    801025 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801040:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801043:	c9                   	leave  
  801044:	c3                   	ret    

00801045 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801045:	55                   	push   %ebp
  801046:	89 e5                	mov    %esp,%ebp
  801048:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80104b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801051:	8b 45 08             	mov    0x8(%ebp),%eax
  801054:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801057:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80105b:	76 24                	jbe    801081 <memcpy+0x3c>
		while(n >= 8){
  80105d:	eb 1c                	jmp    80107b <memcpy+0x36>
			*d64 = *s64;
  80105f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801062:	8b 50 04             	mov    0x4(%eax),%edx
  801065:	8b 00                	mov    (%eax),%eax
  801067:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80106a:	89 01                	mov    %eax,(%ecx)
  80106c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80106f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801073:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801077:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80107b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80107f:	77 de                	ja     80105f <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801081:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801085:	74 31                	je     8010b8 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801087:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80108a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80108d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801090:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801093:	eb 16                	jmp    8010ab <memcpy+0x66>
			*d8++ = *s8++;
  801095:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801098:	8d 50 01             	lea    0x1(%eax),%edx
  80109b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80109e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010a4:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010a7:	8a 12                	mov    (%edx),%dl
  8010a9:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ae:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010b1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010b4:	85 c0                	test   %eax,%eax
  8010b6:	75 dd                	jne    801095 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010b8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010bb:	c9                   	leave  
  8010bc:	c3                   	ret    

008010bd <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010bd:	55                   	push   %ebp
  8010be:	89 e5                	mov    %esp,%ebp
  8010c0:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010d5:	73 50                	jae    801127 <memmove+0x6a>
  8010d7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010da:	8b 45 10             	mov    0x10(%ebp),%eax
  8010dd:	01 d0                	add    %edx,%eax
  8010df:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010e2:	76 43                	jbe    801127 <memmove+0x6a>
		s += n;
  8010e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e7:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ed:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010f0:	eb 10                	jmp    801102 <memmove+0x45>
			*--d = *--s;
  8010f2:	ff 4d f8             	decl   -0x8(%ebp)
  8010f5:	ff 4d fc             	decl   -0x4(%ebp)
  8010f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010fb:	8a 10                	mov    (%eax),%dl
  8010fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801100:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801102:	8b 45 10             	mov    0x10(%ebp),%eax
  801105:	8d 50 ff             	lea    -0x1(%eax),%edx
  801108:	89 55 10             	mov    %edx,0x10(%ebp)
  80110b:	85 c0                	test   %eax,%eax
  80110d:	75 e3                	jne    8010f2 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80110f:	eb 23                	jmp    801134 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801111:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801114:	8d 50 01             	lea    0x1(%eax),%edx
  801117:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80111a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80111d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801120:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801123:	8a 12                	mov    (%edx),%dl
  801125:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801127:	8b 45 10             	mov    0x10(%ebp),%eax
  80112a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112d:	89 55 10             	mov    %edx,0x10(%ebp)
  801130:	85 c0                	test   %eax,%eax
  801132:	75 dd                	jne    801111 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801137:	c9                   	leave  
  801138:	c3                   	ret    

00801139 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801139:	55                   	push   %ebp
  80113a:	89 e5                	mov    %esp,%ebp
  80113c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80113f:	8b 45 08             	mov    0x8(%ebp),%eax
  801142:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801145:	8b 45 0c             	mov    0xc(%ebp),%eax
  801148:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80114b:	eb 2a                	jmp    801177 <memcmp+0x3e>
		if (*s1 != *s2)
  80114d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801150:	8a 10                	mov    (%eax),%dl
  801152:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801155:	8a 00                	mov    (%eax),%al
  801157:	38 c2                	cmp    %al,%dl
  801159:	74 16                	je     801171 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80115b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80115e:	8a 00                	mov    (%eax),%al
  801160:	0f b6 d0             	movzbl %al,%edx
  801163:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801166:	8a 00                	mov    (%eax),%al
  801168:	0f b6 c0             	movzbl %al,%eax
  80116b:	29 c2                	sub    %eax,%edx
  80116d:	89 d0                	mov    %edx,%eax
  80116f:	eb 18                	jmp    801189 <memcmp+0x50>
		s1++, s2++;
  801171:	ff 45 fc             	incl   -0x4(%ebp)
  801174:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801177:	8b 45 10             	mov    0x10(%ebp),%eax
  80117a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80117d:	89 55 10             	mov    %edx,0x10(%ebp)
  801180:	85 c0                	test   %eax,%eax
  801182:	75 c9                	jne    80114d <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801184:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801189:	c9                   	leave  
  80118a:	c3                   	ret    

0080118b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80118b:	55                   	push   %ebp
  80118c:	89 e5                	mov    %esp,%ebp
  80118e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801191:	8b 55 08             	mov    0x8(%ebp),%edx
  801194:	8b 45 10             	mov    0x10(%ebp),%eax
  801197:	01 d0                	add    %edx,%eax
  801199:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80119c:	eb 15                	jmp    8011b3 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	8a 00                	mov    (%eax),%al
  8011a3:	0f b6 d0             	movzbl %al,%edx
  8011a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a9:	0f b6 c0             	movzbl %al,%eax
  8011ac:	39 c2                	cmp    %eax,%edx
  8011ae:	74 0d                	je     8011bd <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011b0:	ff 45 08             	incl   0x8(%ebp)
  8011b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011b9:	72 e3                	jb     80119e <memfind+0x13>
  8011bb:	eb 01                	jmp    8011be <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011bd:	90                   	nop
	return (void *) s;
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011c1:	c9                   	leave  
  8011c2:	c3                   	ret    

008011c3 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011c3:	55                   	push   %ebp
  8011c4:	89 e5                	mov    %esp,%ebp
  8011c6:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011c9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011d0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011d7:	eb 03                	jmp    8011dc <strtol+0x19>
		s++;
  8011d9:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	3c 20                	cmp    $0x20,%al
  8011e3:	74 f4                	je     8011d9 <strtol+0x16>
  8011e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e8:	8a 00                	mov    (%eax),%al
  8011ea:	3c 09                	cmp    $0x9,%al
  8011ec:	74 eb                	je     8011d9 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f1:	8a 00                	mov    (%eax),%al
  8011f3:	3c 2b                	cmp    $0x2b,%al
  8011f5:	75 05                	jne    8011fc <strtol+0x39>
		s++;
  8011f7:	ff 45 08             	incl   0x8(%ebp)
  8011fa:	eb 13                	jmp    80120f <strtol+0x4c>
	else if (*s == '-')
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ff:	8a 00                	mov    (%eax),%al
  801201:	3c 2d                	cmp    $0x2d,%al
  801203:	75 0a                	jne    80120f <strtol+0x4c>
		s++, neg = 1;
  801205:	ff 45 08             	incl   0x8(%ebp)
  801208:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80120f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801213:	74 06                	je     80121b <strtol+0x58>
  801215:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801219:	75 20                	jne    80123b <strtol+0x78>
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	3c 30                	cmp    $0x30,%al
  801222:	75 17                	jne    80123b <strtol+0x78>
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	40                   	inc    %eax
  801228:	8a 00                	mov    (%eax),%al
  80122a:	3c 78                	cmp    $0x78,%al
  80122c:	75 0d                	jne    80123b <strtol+0x78>
		s += 2, base = 16;
  80122e:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801232:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801239:	eb 28                	jmp    801263 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80123b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80123f:	75 15                	jne    801256 <strtol+0x93>
  801241:	8b 45 08             	mov    0x8(%ebp),%eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	3c 30                	cmp    $0x30,%al
  801248:	75 0c                	jne    801256 <strtol+0x93>
		s++, base = 8;
  80124a:	ff 45 08             	incl   0x8(%ebp)
  80124d:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801254:	eb 0d                	jmp    801263 <strtol+0xa0>
	else if (base == 0)
  801256:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80125a:	75 07                	jne    801263 <strtol+0xa0>
		base = 10;
  80125c:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	3c 2f                	cmp    $0x2f,%al
  80126a:	7e 19                	jle    801285 <strtol+0xc2>
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	3c 39                	cmp    $0x39,%al
  801273:	7f 10                	jg     801285 <strtol+0xc2>
			dig = *s - '0';
  801275:	8b 45 08             	mov    0x8(%ebp),%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	0f be c0             	movsbl %al,%eax
  80127d:	83 e8 30             	sub    $0x30,%eax
  801280:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801283:	eb 42                	jmp    8012c7 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
  801288:	8a 00                	mov    (%eax),%al
  80128a:	3c 60                	cmp    $0x60,%al
  80128c:	7e 19                	jle    8012a7 <strtol+0xe4>
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	8a 00                	mov    (%eax),%al
  801293:	3c 7a                	cmp    $0x7a,%al
  801295:	7f 10                	jg     8012a7 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	8a 00                	mov    (%eax),%al
  80129c:	0f be c0             	movsbl %al,%eax
  80129f:	83 e8 57             	sub    $0x57,%eax
  8012a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012a5:	eb 20                	jmp    8012c7 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012aa:	8a 00                	mov    (%eax),%al
  8012ac:	3c 40                	cmp    $0x40,%al
  8012ae:	7e 39                	jle    8012e9 <strtol+0x126>
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b3:	8a 00                	mov    (%eax),%al
  8012b5:	3c 5a                	cmp    $0x5a,%al
  8012b7:	7f 30                	jg     8012e9 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bc:	8a 00                	mov    (%eax),%al
  8012be:	0f be c0             	movsbl %al,%eax
  8012c1:	83 e8 37             	sub    $0x37,%eax
  8012c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ca:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012cd:	7d 19                	jge    8012e8 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012cf:	ff 45 08             	incl   0x8(%ebp)
  8012d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d5:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012d9:	89 c2                	mov    %eax,%edx
  8012db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012de:	01 d0                	add    %edx,%eax
  8012e0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012e3:	e9 7b ff ff ff       	jmp    801263 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012e8:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012e9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ed:	74 08                	je     8012f7 <strtol+0x134>
		*endptr = (char *) s;
  8012ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f5:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012f7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012fb:	74 07                	je     801304 <strtol+0x141>
  8012fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801300:	f7 d8                	neg    %eax
  801302:	eb 03                	jmp    801307 <strtol+0x144>
  801304:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801307:	c9                   	leave  
  801308:	c3                   	ret    

00801309 <ltostr>:

void
ltostr(long value, char *str)
{
  801309:	55                   	push   %ebp
  80130a:	89 e5                	mov    %esp,%ebp
  80130c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80130f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801316:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80131d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801321:	79 13                	jns    801336 <ltostr+0x2d>
	{
		neg = 1;
  801323:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80132a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132d:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801330:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801333:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801336:	8b 45 08             	mov    0x8(%ebp),%eax
  801339:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80133e:	99                   	cltd   
  80133f:	f7 f9                	idiv   %ecx
  801341:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801344:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801347:	8d 50 01             	lea    0x1(%eax),%edx
  80134a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80134d:	89 c2                	mov    %eax,%edx
  80134f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801352:	01 d0                	add    %edx,%eax
  801354:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801357:	83 c2 30             	add    $0x30,%edx
  80135a:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80135c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80135f:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801364:	f7 e9                	imul   %ecx
  801366:	c1 fa 02             	sar    $0x2,%edx
  801369:	89 c8                	mov    %ecx,%eax
  80136b:	c1 f8 1f             	sar    $0x1f,%eax
  80136e:	29 c2                	sub    %eax,%edx
  801370:	89 d0                	mov    %edx,%eax
  801372:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801375:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801379:	75 bb                	jne    801336 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80137b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801382:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801385:	48                   	dec    %eax
  801386:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801389:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80138d:	74 3d                	je     8013cc <ltostr+0xc3>
		start = 1 ;
  80138f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801396:	eb 34                	jmp    8013cc <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801398:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80139b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139e:	01 d0                	add    %edx,%eax
  8013a0:	8a 00                	mov    (%eax),%al
  8013a2:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ab:	01 c2                	add    %eax,%edx
  8013ad:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b3:	01 c8                	add    %ecx,%eax
  8013b5:	8a 00                	mov    (%eax),%al
  8013b7:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013b9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bf:	01 c2                	add    %eax,%edx
  8013c1:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013c4:	88 02                	mov    %al,(%edx)
		start++ ;
  8013c6:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013c9:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013cf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013d2:	7c c4                	jl     801398 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013d4:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013da:	01 d0                	add    %edx,%eax
  8013dc:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013df:	90                   	nop
  8013e0:	c9                   	leave  
  8013e1:	c3                   	ret    

008013e2 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013e2:	55                   	push   %ebp
  8013e3:	89 e5                	mov    %esp,%ebp
  8013e5:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013e8:	ff 75 08             	pushl  0x8(%ebp)
  8013eb:	e8 c4 f9 ff ff       	call   800db4 <strlen>
  8013f0:	83 c4 04             	add    $0x4,%esp
  8013f3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013f6:	ff 75 0c             	pushl  0xc(%ebp)
  8013f9:	e8 b6 f9 ff ff       	call   800db4 <strlen>
  8013fe:	83 c4 04             	add    $0x4,%esp
  801401:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801404:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80140b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801412:	eb 17                	jmp    80142b <strcconcat+0x49>
		final[s] = str1[s] ;
  801414:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801417:	8b 45 10             	mov    0x10(%ebp),%eax
  80141a:	01 c2                	add    %eax,%edx
  80141c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80141f:	8b 45 08             	mov    0x8(%ebp),%eax
  801422:	01 c8                	add    %ecx,%eax
  801424:	8a 00                	mov    (%eax),%al
  801426:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801428:	ff 45 fc             	incl   -0x4(%ebp)
  80142b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80142e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801431:	7c e1                	jl     801414 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801433:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80143a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801441:	eb 1f                	jmp    801462 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801443:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801446:	8d 50 01             	lea    0x1(%eax),%edx
  801449:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80144c:	89 c2                	mov    %eax,%edx
  80144e:	8b 45 10             	mov    0x10(%ebp),%eax
  801451:	01 c2                	add    %eax,%edx
  801453:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801456:	8b 45 0c             	mov    0xc(%ebp),%eax
  801459:	01 c8                	add    %ecx,%eax
  80145b:	8a 00                	mov    (%eax),%al
  80145d:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80145f:	ff 45 f8             	incl   -0x8(%ebp)
  801462:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801465:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801468:	7c d9                	jl     801443 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80146a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80146d:	8b 45 10             	mov    0x10(%ebp),%eax
  801470:	01 d0                	add    %edx,%eax
  801472:	c6 00 00             	movb   $0x0,(%eax)
}
  801475:	90                   	nop
  801476:	c9                   	leave  
  801477:	c3                   	ret    

00801478 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801478:	55                   	push   %ebp
  801479:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80147b:	8b 45 14             	mov    0x14(%ebp),%eax
  80147e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801484:	8b 45 14             	mov    0x14(%ebp),%eax
  801487:	8b 00                	mov    (%eax),%eax
  801489:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801490:	8b 45 10             	mov    0x10(%ebp),%eax
  801493:	01 d0                	add    %edx,%eax
  801495:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80149b:	eb 0c                	jmp    8014a9 <strsplit+0x31>
			*string++ = 0;
  80149d:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a0:	8d 50 01             	lea    0x1(%eax),%edx
  8014a3:	89 55 08             	mov    %edx,0x8(%ebp)
  8014a6:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ac:	8a 00                	mov    (%eax),%al
  8014ae:	84 c0                	test   %al,%al
  8014b0:	74 18                	je     8014ca <strsplit+0x52>
  8014b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b5:	8a 00                	mov    (%eax),%al
  8014b7:	0f be c0             	movsbl %al,%eax
  8014ba:	50                   	push   %eax
  8014bb:	ff 75 0c             	pushl  0xc(%ebp)
  8014be:	e8 83 fa ff ff       	call   800f46 <strchr>
  8014c3:	83 c4 08             	add    $0x8,%esp
  8014c6:	85 c0                	test   %eax,%eax
  8014c8:	75 d3                	jne    80149d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cd:	8a 00                	mov    (%eax),%al
  8014cf:	84 c0                	test   %al,%al
  8014d1:	74 5a                	je     80152d <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d6:	8b 00                	mov    (%eax),%eax
  8014d8:	83 f8 0f             	cmp    $0xf,%eax
  8014db:	75 07                	jne    8014e4 <strsplit+0x6c>
		{
			return 0;
  8014dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8014e2:	eb 66                	jmp    80154a <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8014e7:	8b 00                	mov    (%eax),%eax
  8014e9:	8d 48 01             	lea    0x1(%eax),%ecx
  8014ec:	8b 55 14             	mov    0x14(%ebp),%edx
  8014ef:	89 0a                	mov    %ecx,(%edx)
  8014f1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fb:	01 c2                	add    %eax,%edx
  8014fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801500:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801502:	eb 03                	jmp    801507 <strsplit+0x8f>
			string++;
  801504:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801507:	8b 45 08             	mov    0x8(%ebp),%eax
  80150a:	8a 00                	mov    (%eax),%al
  80150c:	84 c0                	test   %al,%al
  80150e:	74 8b                	je     80149b <strsplit+0x23>
  801510:	8b 45 08             	mov    0x8(%ebp),%eax
  801513:	8a 00                	mov    (%eax),%al
  801515:	0f be c0             	movsbl %al,%eax
  801518:	50                   	push   %eax
  801519:	ff 75 0c             	pushl  0xc(%ebp)
  80151c:	e8 25 fa ff ff       	call   800f46 <strchr>
  801521:	83 c4 08             	add    $0x8,%esp
  801524:	85 c0                	test   %eax,%eax
  801526:	74 dc                	je     801504 <strsplit+0x8c>
			string++;
	}
  801528:	e9 6e ff ff ff       	jmp    80149b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80152d:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80152e:	8b 45 14             	mov    0x14(%ebp),%eax
  801531:	8b 00                	mov    (%eax),%eax
  801533:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80153a:	8b 45 10             	mov    0x10(%ebp),%eax
  80153d:	01 d0                	add    %edx,%eax
  80153f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801545:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80154a:	c9                   	leave  
  80154b:	c3                   	ret    

0080154c <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80154c:	55                   	push   %ebp
  80154d:	89 e5                	mov    %esp,%ebp
  80154f:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801552:	8b 45 08             	mov    0x8(%ebp),%eax
  801555:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801558:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80155f:	eb 4a                	jmp    8015ab <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801561:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801564:	8b 45 08             	mov    0x8(%ebp),%eax
  801567:	01 c2                	add    %eax,%edx
  801569:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80156c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156f:	01 c8                	add    %ecx,%eax
  801571:	8a 00                	mov    (%eax),%al
  801573:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801575:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801578:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157b:	01 d0                	add    %edx,%eax
  80157d:	8a 00                	mov    (%eax),%al
  80157f:	3c 40                	cmp    $0x40,%al
  801581:	7e 25                	jle    8015a8 <str2lower+0x5c>
  801583:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801586:	8b 45 0c             	mov    0xc(%ebp),%eax
  801589:	01 d0                	add    %edx,%eax
  80158b:	8a 00                	mov    (%eax),%al
  80158d:	3c 5a                	cmp    $0x5a,%al
  80158f:	7f 17                	jg     8015a8 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801591:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801594:	8b 45 08             	mov    0x8(%ebp),%eax
  801597:	01 d0                	add    %edx,%eax
  801599:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80159c:	8b 55 08             	mov    0x8(%ebp),%edx
  80159f:	01 ca                	add    %ecx,%edx
  8015a1:	8a 12                	mov    (%edx),%dl
  8015a3:	83 c2 20             	add    $0x20,%edx
  8015a6:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015a8:	ff 45 fc             	incl   -0x4(%ebp)
  8015ab:	ff 75 0c             	pushl  0xc(%ebp)
  8015ae:	e8 01 f8 ff ff       	call   800db4 <strlen>
  8015b3:	83 c4 04             	add    $0x4,%esp
  8015b6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015b9:	7f a6                	jg     801561 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015be:	c9                   	leave  
  8015bf:	c3                   	ret    

008015c0 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015c0:	55                   	push   %ebp
  8015c1:	89 e5                	mov    %esp,%ebp
  8015c3:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015c6:	a1 08 40 80 00       	mov    0x804008,%eax
  8015cb:	85 c0                	test   %eax,%eax
  8015cd:	74 2d                	je     8015fc <uheap_init+0x3c>
	{
		buddy_init();
  8015cf:	e8 87 06 00 00       	call   801c5b <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015d4:	e8 31 05 00 00       	call   801b0a <sys_get_uheap_strategy>
  8015d9:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8015de:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  8015e5:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015e8:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8015ef:	00 00 80 
		__firstTimeFlag = 0;
  8015f2:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  8015f9:	00 00 00 
	}
}
  8015fc:	90                   	nop
  8015fd:	c9                   	leave  
  8015fe:	c3                   	ret    

008015ff <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
  801602:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801605:	83 ec 04             	sub    $0x4,%esp
  801608:	68 5c 2e 80 00       	push   $0x802e5c
  80160d:	6a 25                	push   $0x25
  80160f:	68 8d 2e 80 00       	push   $0x802e8d
  801614:	e8 af 0d 00 00       	call   8023c8 <_panic>

00801619 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801619:	55                   	push   %ebp
  80161a:	89 e5                	mov    %esp,%ebp
  80161c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  80161f:	83 ec 04             	sub    $0x4,%esp
  801622:	68 9c 2e 80 00       	push   $0x802e9c
  801627:	6a 2f                	push   $0x2f
  801629:	68 8d 2e 80 00       	push   $0x802e8d
  80162e:	e8 95 0d 00 00       	call   8023c8 <_panic>

00801633 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801633:	55                   	push   %ebp
  801634:	89 e5                	mov    %esp,%ebp
  801636:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801639:	e8 82 ff ff ff       	call   8015c0 <uheap_init>
	if (size == 0) return NULL ;
  80163e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801642:	75 07                	jne    80164b <malloc+0x18>
  801644:	b8 00 00 00 00       	mov    $0x0,%eax
  801649:	eb 14                	jmp    80165f <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  80164b:	83 ec 04             	sub    $0x4,%esp
  80164e:	68 d0 2e 80 00       	push   $0x802ed0
  801653:	6a 43                	push   $0x43
  801655:	68 8d 2e 80 00       	push   $0x802e8d
  80165a:	e8 69 0d 00 00       	call   8023c8 <_panic>
}
  80165f:	c9                   	leave  
  801660:	c3                   	ret    

00801661 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801661:	55                   	push   %ebp
  801662:	89 e5                	mov    %esp,%ebp
  801664:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801667:	83 ec 04             	sub    $0x4,%esp
  80166a:	68 f8 2e 80 00       	push   $0x802ef8
  80166f:	6a 4e                	push   $0x4e
  801671:	68 8d 2e 80 00       	push   $0x802e8d
  801676:	e8 4d 0d 00 00       	call   8023c8 <_panic>

0080167b <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80167b:	55                   	push   %ebp
  80167c:	89 e5                	mov    %esp,%ebp
  80167e:	83 ec 18             	sub    $0x18,%esp
  801681:	8b 45 10             	mov    0x10(%ebp),%eax
  801684:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801687:	e8 34 ff ff ff       	call   8015c0 <uheap_init>
	if (size == 0) return NULL ;
  80168c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801690:	75 07                	jne    801699 <smalloc+0x1e>
  801692:	b8 00 00 00 00       	mov    $0x0,%eax
  801697:	eb 14                	jmp    8016ad <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801699:	83 ec 04             	sub    $0x4,%esp
  80169c:	68 1c 2f 80 00       	push   $0x802f1c
  8016a1:	6a 5f                	push   $0x5f
  8016a3:	68 8d 2e 80 00       	push   $0x802e8d
  8016a8:	e8 1b 0d 00 00       	call   8023c8 <_panic>
}
  8016ad:	c9                   	leave  
  8016ae:	c3                   	ret    

008016af <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8016af:	55                   	push   %ebp
  8016b0:	89 e5                	mov    %esp,%ebp
  8016b2:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016b5:	e8 06 ff ff ff       	call   8015c0 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8016ba:	83 ec 04             	sub    $0x4,%esp
  8016bd:	68 44 2f 80 00       	push   $0x802f44
  8016c2:	6a 6f                	push   $0x6f
  8016c4:	68 8d 2e 80 00       	push   $0x802e8d
  8016c9:	e8 fa 0c 00 00       	call   8023c8 <_panic>

008016ce <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8016ce:	55                   	push   %ebp
  8016cf:	89 e5                	mov    %esp,%ebp
  8016d1:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8016d4:	83 ec 04             	sub    $0x4,%esp
  8016d7:	68 68 2f 80 00       	push   $0x802f68
  8016dc:	6a 7e                	push   $0x7e
  8016de:	68 8d 2e 80 00       	push   $0x802e8d
  8016e3:	e8 e0 0c 00 00       	call   8023c8 <_panic>

008016e8 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016e8:	55                   	push   %ebp
  8016e9:	89 e5                	mov    %esp,%ebp
  8016eb:	57                   	push   %edi
  8016ec:	56                   	push   %esi
  8016ed:	53                   	push   %ebx
  8016ee:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016fa:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016fd:	8b 7d 18             	mov    0x18(%ebp),%edi
  801700:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801703:	cd 30                	int    $0x30
  801705:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801708:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80170b:	83 c4 10             	add    $0x10,%esp
  80170e:	5b                   	pop    %ebx
  80170f:	5e                   	pop    %esi
  801710:	5f                   	pop    %edi
  801711:	5d                   	pop    %ebp
  801712:	c3                   	ret    

00801713 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801713:	55                   	push   %ebp
  801714:	89 e5                	mov    %esp,%ebp
  801716:	83 ec 04             	sub    $0x4,%esp
  801719:	8b 45 10             	mov    0x10(%ebp),%eax
  80171c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80171f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801722:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801726:	8b 45 08             	mov    0x8(%ebp),%eax
  801729:	6a 00                	push   $0x0
  80172b:	51                   	push   %ecx
  80172c:	52                   	push   %edx
  80172d:	ff 75 0c             	pushl  0xc(%ebp)
  801730:	50                   	push   %eax
  801731:	6a 00                	push   $0x0
  801733:	e8 b0 ff ff ff       	call   8016e8 <syscall>
  801738:	83 c4 18             	add    $0x18,%esp
}
  80173b:	90                   	nop
  80173c:	c9                   	leave  
  80173d:	c3                   	ret    

0080173e <sys_cgetc>:

int
sys_cgetc(void)
{
  80173e:	55                   	push   %ebp
  80173f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801741:	6a 00                	push   $0x0
  801743:	6a 00                	push   $0x0
  801745:	6a 00                	push   $0x0
  801747:	6a 00                	push   $0x0
  801749:	6a 00                	push   $0x0
  80174b:	6a 02                	push   $0x2
  80174d:	e8 96 ff ff ff       	call   8016e8 <syscall>
  801752:	83 c4 18             	add    $0x18,%esp
}
  801755:	c9                   	leave  
  801756:	c3                   	ret    

00801757 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801757:	55                   	push   %ebp
  801758:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80175a:	6a 00                	push   $0x0
  80175c:	6a 00                	push   $0x0
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	6a 03                	push   $0x3
  801766:	e8 7d ff ff ff       	call   8016e8 <syscall>
  80176b:	83 c4 18             	add    $0x18,%esp
}
  80176e:	90                   	nop
  80176f:	c9                   	leave  
  801770:	c3                   	ret    

00801771 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801771:	55                   	push   %ebp
  801772:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 00                	push   $0x0
  80177a:	6a 00                	push   $0x0
  80177c:	6a 00                	push   $0x0
  80177e:	6a 04                	push   $0x4
  801780:	e8 63 ff ff ff       	call   8016e8 <syscall>
  801785:	83 c4 18             	add    $0x18,%esp
}
  801788:	90                   	nop
  801789:	c9                   	leave  
  80178a:	c3                   	ret    

0080178b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80178b:	55                   	push   %ebp
  80178c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80178e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801791:	8b 45 08             	mov    0x8(%ebp),%eax
  801794:	6a 00                	push   $0x0
  801796:	6a 00                	push   $0x0
  801798:	6a 00                	push   $0x0
  80179a:	52                   	push   %edx
  80179b:	50                   	push   %eax
  80179c:	6a 08                	push   $0x8
  80179e:	e8 45 ff ff ff       	call   8016e8 <syscall>
  8017a3:	83 c4 18             	add    $0x18,%esp
}
  8017a6:	c9                   	leave  
  8017a7:	c3                   	ret    

008017a8 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017a8:	55                   	push   %ebp
  8017a9:	89 e5                	mov    %esp,%ebp
  8017ab:	56                   	push   %esi
  8017ac:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017ad:	8b 75 18             	mov    0x18(%ebp),%esi
  8017b0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017b3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bc:	56                   	push   %esi
  8017bd:	53                   	push   %ebx
  8017be:	51                   	push   %ecx
  8017bf:	52                   	push   %edx
  8017c0:	50                   	push   %eax
  8017c1:	6a 09                	push   $0x9
  8017c3:	e8 20 ff ff ff       	call   8016e8 <syscall>
  8017c8:	83 c4 18             	add    $0x18,%esp
}
  8017cb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017ce:	5b                   	pop    %ebx
  8017cf:	5e                   	pop    %esi
  8017d0:	5d                   	pop    %ebp
  8017d1:	c3                   	ret    

008017d2 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017d2:	55                   	push   %ebp
  8017d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	ff 75 08             	pushl  0x8(%ebp)
  8017e0:	6a 0a                	push   $0xa
  8017e2:	e8 01 ff ff ff       	call   8016e8 <syscall>
  8017e7:	83 c4 18             	add    $0x18,%esp
}
  8017ea:	c9                   	leave  
  8017eb:	c3                   	ret    

008017ec <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017ec:	55                   	push   %ebp
  8017ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	ff 75 0c             	pushl  0xc(%ebp)
  8017f8:	ff 75 08             	pushl  0x8(%ebp)
  8017fb:	6a 0b                	push   $0xb
  8017fd:	e8 e6 fe ff ff       	call   8016e8 <syscall>
  801802:	83 c4 18             	add    $0x18,%esp
}
  801805:	c9                   	leave  
  801806:	c3                   	ret    

00801807 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801807:	55                   	push   %ebp
  801808:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 0c                	push   $0xc
  801816:	e8 cd fe ff ff       	call   8016e8 <syscall>
  80181b:	83 c4 18             	add    $0x18,%esp
}
  80181e:	c9                   	leave  
  80181f:	c3                   	ret    

00801820 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801820:	55                   	push   %ebp
  801821:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 0d                	push   $0xd
  80182f:	e8 b4 fe ff ff       	call   8016e8 <syscall>
  801834:	83 c4 18             	add    $0x18,%esp
}
  801837:	c9                   	leave  
  801838:	c3                   	ret    

00801839 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801839:	55                   	push   %ebp
  80183a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 0e                	push   $0xe
  801848:	e8 9b fe ff ff       	call   8016e8 <syscall>
  80184d:	83 c4 18             	add    $0x18,%esp
}
  801850:	c9                   	leave  
  801851:	c3                   	ret    

00801852 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801852:	55                   	push   %ebp
  801853:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801855:	6a 00                	push   $0x0
  801857:	6a 00                	push   $0x0
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 00                	push   $0x0
  80185f:	6a 0f                	push   $0xf
  801861:	e8 82 fe ff ff       	call   8016e8 <syscall>
  801866:	83 c4 18             	add    $0x18,%esp
}
  801869:	c9                   	leave  
  80186a:	c3                   	ret    

0080186b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80186b:	55                   	push   %ebp
  80186c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80186e:	6a 00                	push   $0x0
  801870:	6a 00                	push   $0x0
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	ff 75 08             	pushl  0x8(%ebp)
  801879:	6a 10                	push   $0x10
  80187b:	e8 68 fe ff ff       	call   8016e8 <syscall>
  801880:	83 c4 18             	add    $0x18,%esp
}
  801883:	c9                   	leave  
  801884:	c3                   	ret    

00801885 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801885:	55                   	push   %ebp
  801886:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	6a 00                	push   $0x0
  801892:	6a 11                	push   $0x11
  801894:	e8 4f fe ff ff       	call   8016e8 <syscall>
  801899:	83 c4 18             	add    $0x18,%esp
}
  80189c:	90                   	nop
  80189d:	c9                   	leave  
  80189e:	c3                   	ret    

0080189f <sys_cputc>:

void
sys_cputc(const char c)
{
  80189f:	55                   	push   %ebp
  8018a0:	89 e5                	mov    %esp,%ebp
  8018a2:	83 ec 04             	sub    $0x4,%esp
  8018a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018ab:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	50                   	push   %eax
  8018b8:	6a 01                	push   $0x1
  8018ba:	e8 29 fe ff ff       	call   8016e8 <syscall>
  8018bf:	83 c4 18             	add    $0x18,%esp
}
  8018c2:	90                   	nop
  8018c3:	c9                   	leave  
  8018c4:	c3                   	ret    

008018c5 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018c5:	55                   	push   %ebp
  8018c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 00                	push   $0x0
  8018d2:	6a 14                	push   $0x14
  8018d4:	e8 0f fe ff ff       	call   8016e8 <syscall>
  8018d9:	83 c4 18             	add    $0x18,%esp
}
  8018dc:	90                   	nop
  8018dd:	c9                   	leave  
  8018de:	c3                   	ret    

008018df <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018df:	55                   	push   %ebp
  8018e0:	89 e5                	mov    %esp,%ebp
  8018e2:	83 ec 04             	sub    $0x4,%esp
  8018e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e8:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018eb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018ee:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f5:	6a 00                	push   $0x0
  8018f7:	51                   	push   %ecx
  8018f8:	52                   	push   %edx
  8018f9:	ff 75 0c             	pushl  0xc(%ebp)
  8018fc:	50                   	push   %eax
  8018fd:	6a 15                	push   $0x15
  8018ff:	e8 e4 fd ff ff       	call   8016e8 <syscall>
  801904:	83 c4 18             	add    $0x18,%esp
}
  801907:	c9                   	leave  
  801908:	c3                   	ret    

00801909 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801909:	55                   	push   %ebp
  80190a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80190c:	8b 55 10             	mov    0x10(%ebp),%edx
  80190f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801912:	6a 00                	push   $0x0
  801914:	6a 00                	push   $0x0
  801916:	52                   	push   %edx
  801917:	50                   	push   %eax
  801918:	ff 75 08             	pushl  0x8(%ebp)
  80191b:	6a 16                	push   $0x16
  80191d:	e8 c6 fd ff ff       	call   8016e8 <syscall>
  801922:	83 c4 18             	add    $0x18,%esp
}
  801925:	c9                   	leave  
  801926:	c3                   	ret    

00801927 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801927:	55                   	push   %ebp
  801928:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80192a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80192d:	8b 45 08             	mov    0x8(%ebp),%eax
  801930:	6a 00                	push   $0x0
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	52                   	push   %edx
  801937:	50                   	push   %eax
  801938:	6a 17                	push   $0x17
  80193a:	e8 a9 fd ff ff       	call   8016e8 <syscall>
  80193f:	83 c4 18             	add    $0x18,%esp
}
  801942:	c9                   	leave  
  801943:	c3                   	ret    

00801944 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801944:	55                   	push   %ebp
  801945:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801947:	8b 55 0c             	mov    0xc(%ebp),%edx
  80194a:	8b 45 08             	mov    0x8(%ebp),%eax
  80194d:	6a 00                	push   $0x0
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	52                   	push   %edx
  801954:	50                   	push   %eax
  801955:	6a 18                	push   $0x18
  801957:	e8 8c fd ff ff       	call   8016e8 <syscall>
  80195c:	83 c4 18             	add    $0x18,%esp
}
  80195f:	c9                   	leave  
  801960:	c3                   	ret    

00801961 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801961:	55                   	push   %ebp
  801962:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801964:	8b 45 08             	mov    0x8(%ebp),%eax
  801967:	6a 00                	push   $0x0
  801969:	ff 75 14             	pushl  0x14(%ebp)
  80196c:	ff 75 10             	pushl  0x10(%ebp)
  80196f:	ff 75 0c             	pushl  0xc(%ebp)
  801972:	50                   	push   %eax
  801973:	6a 19                	push   $0x19
  801975:	e8 6e fd ff ff       	call   8016e8 <syscall>
  80197a:	83 c4 18             	add    $0x18,%esp
}
  80197d:	c9                   	leave  
  80197e:	c3                   	ret    

0080197f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80197f:	55                   	push   %ebp
  801980:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801982:	8b 45 08             	mov    0x8(%ebp),%eax
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	50                   	push   %eax
  80198e:	6a 1a                	push   $0x1a
  801990:	e8 53 fd ff ff       	call   8016e8 <syscall>
  801995:	83 c4 18             	add    $0x18,%esp
}
  801998:	90                   	nop
  801999:	c9                   	leave  
  80199a:	c3                   	ret    

0080199b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80199b:	55                   	push   %ebp
  80199c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80199e:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a1:	6a 00                	push   $0x0
  8019a3:	6a 00                	push   $0x0
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 00                	push   $0x0
  8019a9:	50                   	push   %eax
  8019aa:	6a 1b                	push   $0x1b
  8019ac:	e8 37 fd ff ff       	call   8016e8 <syscall>
  8019b1:	83 c4 18             	add    $0x18,%esp
}
  8019b4:	c9                   	leave  
  8019b5:	c3                   	ret    

008019b6 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019b6:	55                   	push   %ebp
  8019b7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 05                	push   $0x5
  8019c5:	e8 1e fd ff ff       	call   8016e8 <syscall>
  8019ca:	83 c4 18             	add    $0x18,%esp
}
  8019cd:	c9                   	leave  
  8019ce:	c3                   	ret    

008019cf <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019cf:	55                   	push   %ebp
  8019d0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019d2:	6a 00                	push   $0x0
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 06                	push   $0x6
  8019de:	e8 05 fd ff ff       	call   8016e8 <syscall>
  8019e3:	83 c4 18             	add    $0x18,%esp
}
  8019e6:	c9                   	leave  
  8019e7:	c3                   	ret    

008019e8 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019e8:	55                   	push   %ebp
  8019e9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019eb:	6a 00                	push   $0x0
  8019ed:	6a 00                	push   $0x0
  8019ef:	6a 00                	push   $0x0
  8019f1:	6a 00                	push   $0x0
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 07                	push   $0x7
  8019f7:	e8 ec fc ff ff       	call   8016e8 <syscall>
  8019fc:	83 c4 18             	add    $0x18,%esp
}
  8019ff:	c9                   	leave  
  801a00:	c3                   	ret    

00801a01 <sys_exit_env>:


void sys_exit_env(void)
{
  801a01:	55                   	push   %ebp
  801a02:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a04:	6a 00                	push   $0x0
  801a06:	6a 00                	push   $0x0
  801a08:	6a 00                	push   $0x0
  801a0a:	6a 00                	push   $0x0
  801a0c:	6a 00                	push   $0x0
  801a0e:	6a 1c                	push   $0x1c
  801a10:	e8 d3 fc ff ff       	call   8016e8 <syscall>
  801a15:	83 c4 18             	add    $0x18,%esp
}
  801a18:	90                   	nop
  801a19:	c9                   	leave  
  801a1a:	c3                   	ret    

00801a1b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a1b:	55                   	push   %ebp
  801a1c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a1e:	6a 00                	push   $0x0
  801a20:	6a 00                	push   $0x0
  801a22:	ff 75 10             	pushl  0x10(%ebp)
  801a25:	ff 75 0c             	pushl  0xc(%ebp)
  801a28:	ff 75 08             	pushl  0x8(%ebp)
  801a2b:	6a 13                	push   $0x13
  801a2d:	e8 b6 fc ff ff       	call   8016e8 <syscall>
  801a32:	83 c4 18             	add    $0x18,%esp
	return ;
  801a35:	90                   	nop
}
  801a36:	c9                   	leave  
  801a37:	c3                   	ret    

00801a38 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a38:	55                   	push   %ebp
  801a39:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a3b:	6a 00                	push   $0x0
  801a3d:	6a 00                	push   $0x0
  801a3f:	6a 00                	push   $0x0
  801a41:	6a 00                	push   $0x0
  801a43:	6a 00                	push   $0x0
  801a45:	6a 1e                	push   $0x1e
  801a47:	e8 9c fc ff ff       	call   8016e8 <syscall>
  801a4c:	83 c4 18             	add    $0x18,%esp
}
  801a4f:	c9                   	leave  
  801a50:	c3                   	ret    

00801a51 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a51:	55                   	push   %ebp
  801a52:	89 e5                	mov    %esp,%ebp
  801a54:	83 ec 04             	sub    $0x4,%esp
  801a57:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a5d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a61:	6a 00                	push   $0x0
  801a63:	6a 00                	push   $0x0
  801a65:	6a 00                	push   $0x0
  801a67:	6a 00                	push   $0x0
  801a69:	50                   	push   %eax
  801a6a:	6a 1f                	push   $0x1f
  801a6c:	e8 77 fc ff ff       	call   8016e8 <syscall>
  801a71:	83 c4 18             	add    $0x18,%esp
	return ;
  801a74:	90                   	nop
}
  801a75:	c9                   	leave  
  801a76:	c3                   	ret    

00801a77 <rsttst>:
void rsttst()
{
  801a77:	55                   	push   %ebp
  801a78:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a7a:	6a 00                	push   $0x0
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 00                	push   $0x0
  801a82:	6a 00                	push   $0x0
  801a84:	6a 21                	push   $0x21
  801a86:	e8 5d fc ff ff       	call   8016e8 <syscall>
  801a8b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8e:	90                   	nop
}
  801a8f:	c9                   	leave  
  801a90:	c3                   	ret    

00801a91 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a91:	55                   	push   %ebp
  801a92:	89 e5                	mov    %esp,%ebp
  801a94:	83 ec 04             	sub    $0x4,%esp
  801a97:	8b 45 14             	mov    0x14(%ebp),%eax
  801a9a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a9d:	8b 55 18             	mov    0x18(%ebp),%edx
  801aa0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801aa4:	52                   	push   %edx
  801aa5:	50                   	push   %eax
  801aa6:	ff 75 10             	pushl  0x10(%ebp)
  801aa9:	ff 75 0c             	pushl  0xc(%ebp)
  801aac:	ff 75 08             	pushl  0x8(%ebp)
  801aaf:	6a 20                	push   $0x20
  801ab1:	e8 32 fc ff ff       	call   8016e8 <syscall>
  801ab6:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab9:	90                   	nop
}
  801aba:	c9                   	leave  
  801abb:	c3                   	ret    

00801abc <chktst>:
void chktst(uint32 n)
{
  801abc:	55                   	push   %ebp
  801abd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801abf:	6a 00                	push   $0x0
  801ac1:	6a 00                	push   $0x0
  801ac3:	6a 00                	push   $0x0
  801ac5:	6a 00                	push   $0x0
  801ac7:	ff 75 08             	pushl  0x8(%ebp)
  801aca:	6a 22                	push   $0x22
  801acc:	e8 17 fc ff ff       	call   8016e8 <syscall>
  801ad1:	83 c4 18             	add    $0x18,%esp
	return ;
  801ad4:	90                   	nop
}
  801ad5:	c9                   	leave  
  801ad6:	c3                   	ret    

00801ad7 <inctst>:

void inctst()
{
  801ad7:	55                   	push   %ebp
  801ad8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ada:	6a 00                	push   $0x0
  801adc:	6a 00                	push   $0x0
  801ade:	6a 00                	push   $0x0
  801ae0:	6a 00                	push   $0x0
  801ae2:	6a 00                	push   $0x0
  801ae4:	6a 23                	push   $0x23
  801ae6:	e8 fd fb ff ff       	call   8016e8 <syscall>
  801aeb:	83 c4 18             	add    $0x18,%esp
	return ;
  801aee:	90                   	nop
}
  801aef:	c9                   	leave  
  801af0:	c3                   	ret    

00801af1 <gettst>:
uint32 gettst()
{
  801af1:	55                   	push   %ebp
  801af2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801af4:	6a 00                	push   $0x0
  801af6:	6a 00                	push   $0x0
  801af8:	6a 00                	push   $0x0
  801afa:	6a 00                	push   $0x0
  801afc:	6a 00                	push   $0x0
  801afe:	6a 24                	push   $0x24
  801b00:	e8 e3 fb ff ff       	call   8016e8 <syscall>
  801b05:	83 c4 18             	add    $0x18,%esp
}
  801b08:	c9                   	leave  
  801b09:	c3                   	ret    

00801b0a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b0a:	55                   	push   %ebp
  801b0b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b0d:	6a 00                	push   $0x0
  801b0f:	6a 00                	push   $0x0
  801b11:	6a 00                	push   $0x0
  801b13:	6a 00                	push   $0x0
  801b15:	6a 00                	push   $0x0
  801b17:	6a 25                	push   $0x25
  801b19:	e8 ca fb ff ff       	call   8016e8 <syscall>
  801b1e:	83 c4 18             	add    $0x18,%esp
  801b21:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801b26:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801b2b:	c9                   	leave  
  801b2c:	c3                   	ret    

00801b2d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b2d:	55                   	push   %ebp
  801b2e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b30:	8b 45 08             	mov    0x8(%ebp),%eax
  801b33:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b38:	6a 00                	push   $0x0
  801b3a:	6a 00                	push   $0x0
  801b3c:	6a 00                	push   $0x0
  801b3e:	6a 00                	push   $0x0
  801b40:	ff 75 08             	pushl  0x8(%ebp)
  801b43:	6a 26                	push   $0x26
  801b45:	e8 9e fb ff ff       	call   8016e8 <syscall>
  801b4a:	83 c4 18             	add    $0x18,%esp
	return ;
  801b4d:	90                   	nop
}
  801b4e:	c9                   	leave  
  801b4f:	c3                   	ret    

00801b50 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b50:	55                   	push   %ebp
  801b51:	89 e5                	mov    %esp,%ebp
  801b53:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b54:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b57:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b5a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b60:	6a 00                	push   $0x0
  801b62:	53                   	push   %ebx
  801b63:	51                   	push   %ecx
  801b64:	52                   	push   %edx
  801b65:	50                   	push   %eax
  801b66:	6a 27                	push   $0x27
  801b68:	e8 7b fb ff ff       	call   8016e8 <syscall>
  801b6d:	83 c4 18             	add    $0x18,%esp
}
  801b70:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b73:	c9                   	leave  
  801b74:	c3                   	ret    

00801b75 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b75:	55                   	push   %ebp
  801b76:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b78:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b7e:	6a 00                	push   $0x0
  801b80:	6a 00                	push   $0x0
  801b82:	6a 00                	push   $0x0
  801b84:	52                   	push   %edx
  801b85:	50                   	push   %eax
  801b86:	6a 28                	push   $0x28
  801b88:	e8 5b fb ff ff       	call   8016e8 <syscall>
  801b8d:	83 c4 18             	add    $0x18,%esp
}
  801b90:	c9                   	leave  
  801b91:	c3                   	ret    

00801b92 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b92:	55                   	push   %ebp
  801b93:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b95:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b98:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9e:	6a 00                	push   $0x0
  801ba0:	51                   	push   %ecx
  801ba1:	ff 75 10             	pushl  0x10(%ebp)
  801ba4:	52                   	push   %edx
  801ba5:	50                   	push   %eax
  801ba6:	6a 29                	push   $0x29
  801ba8:	e8 3b fb ff ff       	call   8016e8 <syscall>
  801bad:	83 c4 18             	add    $0x18,%esp
}
  801bb0:	c9                   	leave  
  801bb1:	c3                   	ret    

00801bb2 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bb2:	55                   	push   %ebp
  801bb3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bb5:	6a 00                	push   $0x0
  801bb7:	6a 00                	push   $0x0
  801bb9:	ff 75 10             	pushl  0x10(%ebp)
  801bbc:	ff 75 0c             	pushl  0xc(%ebp)
  801bbf:	ff 75 08             	pushl  0x8(%ebp)
  801bc2:	6a 12                	push   $0x12
  801bc4:	e8 1f fb ff ff       	call   8016e8 <syscall>
  801bc9:	83 c4 18             	add    $0x18,%esp
	return ;
  801bcc:	90                   	nop
}
  801bcd:	c9                   	leave  
  801bce:	c3                   	ret    

00801bcf <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bcf:	55                   	push   %ebp
  801bd0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bd2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bd5:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd8:	6a 00                	push   $0x0
  801bda:	6a 00                	push   $0x0
  801bdc:	6a 00                	push   $0x0
  801bde:	52                   	push   %edx
  801bdf:	50                   	push   %eax
  801be0:	6a 2a                	push   $0x2a
  801be2:	e8 01 fb ff ff       	call   8016e8 <syscall>
  801be7:	83 c4 18             	add    $0x18,%esp
	return;
  801bea:	90                   	nop
}
  801beb:	c9                   	leave  
  801bec:	c3                   	ret    

00801bed <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bed:	55                   	push   %ebp
  801bee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bf0:	6a 00                	push   $0x0
  801bf2:	6a 00                	push   $0x0
  801bf4:	6a 00                	push   $0x0
  801bf6:	6a 00                	push   $0x0
  801bf8:	6a 00                	push   $0x0
  801bfa:	6a 2b                	push   $0x2b
  801bfc:	e8 e7 fa ff ff       	call   8016e8 <syscall>
  801c01:	83 c4 18             	add    $0x18,%esp
}
  801c04:	c9                   	leave  
  801c05:	c3                   	ret    

00801c06 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c06:	55                   	push   %ebp
  801c07:	89 e5                	mov    %esp,%ebp
  801c09:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c0c:	83 ec 04             	sub    $0x4,%esp
  801c0f:	68 8c 2f 80 00       	push   $0x802f8c
  801c14:	68 0a 01 00 00       	push   $0x10a
  801c19:	68 9c 2f 80 00       	push   $0x802f9c
  801c1e:	e8 a5 07 00 00       	call   8023c8 <_panic>

00801c23 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c23:	55                   	push   %ebp
  801c24:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c26:	6a 00                	push   $0x0
  801c28:	6a 00                	push   $0x0
  801c2a:	6a 00                	push   $0x0
  801c2c:	ff 75 0c             	pushl  0xc(%ebp)
  801c2f:	ff 75 08             	pushl  0x8(%ebp)
  801c32:	6a 33                	push   $0x33
  801c34:	e8 af fa ff ff       	call   8016e8 <syscall>
  801c39:	83 c4 18             	add    $0x18,%esp
	return;
  801c3c:	90                   	nop
}
  801c3d:	c9                   	leave  
  801c3e:	c3                   	ret    

00801c3f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c3f:	55                   	push   %ebp
  801c40:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c42:	6a 00                	push   $0x0
  801c44:	6a 00                	push   $0x0
  801c46:	6a 00                	push   $0x0
  801c48:	ff 75 0c             	pushl  0xc(%ebp)
  801c4b:	ff 75 08             	pushl  0x8(%ebp)
  801c4e:	6a 34                	push   $0x34
  801c50:	e8 93 fa ff ff       	call   8016e8 <syscall>
  801c55:	83 c4 18             	add    $0x18,%esp
	return ;
  801c58:	90                   	nop
}
  801c59:	c9                   	leave  
  801c5a:	c3                   	ret    

00801c5b <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801c5b:	55                   	push   %ebp
  801c5c:	89 e5                	mov    %esp,%ebp
  801c5e:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801c61:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801c68:	eb 36                	jmp    801ca0 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801c6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c6d:	c1 e0 04             	shl    $0x4,%eax
  801c70:	05 60 40 80 00       	add    $0x804060,%eax
  801c75:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801c7b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c7e:	c1 e0 04             	shl    $0x4,%eax
  801c81:	05 64 40 80 00       	add    $0x804064,%eax
  801c86:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801c8c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c8f:	c1 e0 04             	shl    $0x4,%eax
  801c92:	05 6c 40 80 00       	add    $0x80406c,%eax
  801c97:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801c9d:	ff 45 fc             	incl   -0x4(%ebp)
  801ca0:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801ca4:	7e c4                	jle    801c6a <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801ca6:	90                   	nop
  801ca7:	c9                   	leave  
  801ca8:	c3                   	ret    

00801ca9 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801ca9:	55                   	push   %ebp
  801caa:	89 e5                	mov    %esp,%ebp
  801cac:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801caf:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801cb6:	eb 24                	jmp    801cdc <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801cb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cbb:	c1 e0 04             	shl    $0x4,%eax
  801cbe:	05 6c 40 80 00       	add    $0x80406c,%eax
  801cc3:	8b 00                	mov    (%eax),%eax
  801cc5:	83 ec 04             	sub    $0x4,%esp
  801cc8:	50                   	push   %eax
  801cc9:	ff 75 f4             	pushl  -0xc(%ebp)
  801ccc:	68 ac 2f 80 00       	push   $0x802fac
  801cd1:	e8 fd e7 ff ff       	call   8004d3 <cprintf>
  801cd6:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801cd9:	ff 45 f4             	incl   -0xc(%ebp)
  801cdc:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801ce0:	7e d6                	jle    801cb8 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801ce2:	90                   	nop
  801ce3:	c9                   	leave  
  801ce4:	c3                   	ret    

00801ce5 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801ce5:	55                   	push   %ebp
  801ce6:	89 e5                	mov    %esp,%ebp
  801ce8:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801ceb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cef:	75 07                	jne    801cf8 <get_block_size+0x13>
			return 0;
  801cf1:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf6:	eb 1c                	jmp    801d14 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfb:	83 e8 0a             	sub    $0xa,%eax
  801cfe:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801d01:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d04:	8a 00                	mov    (%eax),%al
  801d06:	0f b6 c0             	movzbl %al,%eax
  801d09:	ba 01 00 00 00       	mov    $0x1,%edx
  801d0e:	88 c1                	mov    %al,%cl
  801d10:	d3 e2                	shl    %cl,%edx
  801d12:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801d14:	c9                   	leave  
  801d15:	c3                   	ret    

00801d16 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801d16:	55                   	push   %ebp
  801d17:	89 e5                	mov    %esp,%ebp
  801d19:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801d1c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d20:	75 0a                	jne    801d2c <alloc_block+0x16>
			return NULL;
  801d22:	b8 00 00 00 00       	mov    $0x0,%eax
  801d27:	e9 b7 02 00 00       	jmp    801fe3 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2f:	83 c0 0a             	add    $0xa,%eax
  801d32:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801d35:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801d3c:	eb 03                	jmp    801d41 <alloc_block+0x2b>
		{
			target_level++;
  801d3e:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801d41:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d44:	ba 01 00 00 00       	mov    $0x1,%edx
  801d49:	88 c1                	mov    %al,%cl
  801d4b:	d3 e2                	shl    %cl,%edx
  801d4d:	89 d0                	mov    %edx,%eax
  801d4f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d52:	72 ea                	jb     801d3e <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801d54:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801d58:	7e 0a                	jle    801d64 <alloc_block+0x4e>
			return NULL;
  801d5a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d5f:	e9 7f 02 00 00       	jmp    801fe3 <alloc_block+0x2cd>

		int current_level = target_level;
  801d64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d67:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801d6a:	eb 03                	jmp    801d6f <alloc_block+0x59>
		{
			current_level++;
  801d6c:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801d6f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801d73:	7f 11                	jg     801d86 <alloc_block+0x70>
  801d75:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d78:	c1 e0 04             	shl    $0x4,%eax
  801d7b:	05 60 40 80 00       	add    $0x804060,%eax
  801d80:	8b 00                	mov    (%eax),%eax
  801d82:	85 c0                	test   %eax,%eax
  801d84:	74 e6                	je     801d6c <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801d86:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801d8a:	0f 8e 94 00 00 00    	jle    801e24 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801d90:	e8 6a f8 ff ff       	call   8015ff <create_buddy_space>
  801d95:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801d98:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d9c:	75 0a                	jne    801da8 <alloc_block+0x92>
				return NULL;
  801d9e:	b8 00 00 00 00       	mov    $0x0,%eax
  801da3:	e9 3b 02 00 00       	jmp    801fe3 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801da8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801dae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801db1:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801db4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801db7:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801dbb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801dbf:	75 14                	jne    801dd5 <alloc_block+0xbf>
  801dc1:	83 ec 04             	sub    $0x4,%esp
  801dc4:	68 bc 2f 80 00       	push   $0x802fbc
  801dc9:	6a 5b                	push   $0x5b
  801dcb:	68 df 2f 80 00       	push   $0x802fdf
  801dd0:	e8 f3 05 00 00       	call   8023c8 <_panic>
  801dd5:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801ddb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dde:	89 50 02             	mov    %edx,0x2(%eax)
  801de1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801de4:	8b 40 02             	mov    0x2(%eax),%eax
  801de7:	85 c0                	test   %eax,%eax
  801de9:	74 0d                	je     801df8 <alloc_block+0xe2>
  801deb:	a1 10 41 80 00       	mov    0x804110,%eax
  801df0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801df3:	89 50 06             	mov    %edx,0x6(%eax)
  801df6:	eb 08                	jmp    801e00 <alloc_block+0xea>
  801df8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dfb:	a3 14 41 80 00       	mov    %eax,0x804114
  801e00:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e03:	a3 10 41 80 00       	mov    %eax,0x804110
  801e08:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e0b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801e12:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801e17:	40                   	inc    %eax
  801e18:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  801e1d:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801e24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e27:	c1 e0 04             	shl    $0x4,%eax
  801e2a:	05 60 40 80 00       	add    $0x804060,%eax
  801e2f:	8b 00                	mov    (%eax),%eax
  801e31:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801e34:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801e38:	75 14                	jne    801e4e <alloc_block+0x138>
  801e3a:	83 ec 04             	sub    $0x4,%esp
  801e3d:	68 f7 2f 80 00       	push   $0x802ff7
  801e42:	6a 60                	push   $0x60
  801e44:	68 df 2f 80 00       	push   $0x802fdf
  801e49:	e8 7a 05 00 00       	call   8023c8 <_panic>
  801e4e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e51:	8b 40 02             	mov    0x2(%eax),%eax
  801e54:	85 c0                	test   %eax,%eax
  801e56:	74 11                	je     801e69 <alloc_block+0x153>
  801e58:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e5b:	8b 40 02             	mov    0x2(%eax),%eax
  801e5e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e61:	8b 52 06             	mov    0x6(%edx),%edx
  801e64:	89 50 06             	mov    %edx,0x6(%eax)
  801e67:	eb 14                	jmp    801e7d <alloc_block+0x167>
  801e69:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e6c:	8b 40 06             	mov    0x6(%eax),%eax
  801e6f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e72:	c1 e2 04             	shl    $0x4,%edx
  801e75:	81 c2 64 40 80 00    	add    $0x804064,%edx
  801e7b:	89 02                	mov    %eax,(%edx)
  801e7d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e80:	8b 40 06             	mov    0x6(%eax),%eax
  801e83:	85 c0                	test   %eax,%eax
  801e85:	74 11                	je     801e98 <alloc_block+0x182>
  801e87:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e8a:	8b 40 06             	mov    0x6(%eax),%eax
  801e8d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e90:	8b 52 02             	mov    0x2(%edx),%edx
  801e93:	89 50 02             	mov    %edx,0x2(%eax)
  801e96:	eb 14                	jmp    801eac <alloc_block+0x196>
  801e98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e9b:	8b 40 02             	mov    0x2(%eax),%eax
  801e9e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801ea1:	c1 e2 04             	shl    $0x4,%edx
  801ea4:	81 c2 60 40 80 00    	add    $0x804060,%edx
  801eaa:	89 02                	mov    %eax,(%edx)
  801eac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eaf:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801eb6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eb9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801ec0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec3:	c1 e0 04             	shl    $0x4,%eax
  801ec6:	05 6c 40 80 00       	add    $0x80406c,%eax
  801ecb:	8b 00                	mov    (%eax),%eax
  801ecd:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ed0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed3:	c1 e0 04             	shl    $0x4,%eax
  801ed6:	05 6c 40 80 00       	add    $0x80406c,%eax
  801edb:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  801edd:	e9 de 00 00 00       	jmp    801fc0 <alloc_block+0x2aa>
		{
			current_level--;
  801ee2:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  801ee5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ee8:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  801eeb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eee:	ba 01 00 00 00       	mov    $0x1,%edx
  801ef3:	88 c1                	mov    %al,%cl
  801ef5:	d3 e2                	shl    %cl,%edx
  801ef7:	89 d0                	mov    %edx,%eax
  801ef9:	89 c2                	mov    %eax,%edx
  801efb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801efe:	01 d0                	add    %edx,%eax
  801f00:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801f03:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f06:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  801f09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f0c:	88 c2                	mov    %al,%dl
  801f0e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f11:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  801f13:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f16:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  801f1a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f1d:	88 c2                	mov    %al,%dl
  801f1f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f22:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  801f24:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f27:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  801f2b:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801f2f:	75 14                	jne    801f45 <alloc_block+0x22f>
  801f31:	83 ec 04             	sub    $0x4,%esp
  801f34:	68 bc 2f 80 00       	push   $0x802fbc
  801f39:	6a 70                	push   $0x70
  801f3b:	68 df 2f 80 00       	push   $0x802fdf
  801f40:	e8 83 04 00 00       	call   8023c8 <_panic>
  801f45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f48:	c1 e0 04             	shl    $0x4,%eax
  801f4b:	05 60 40 80 00       	add    $0x804060,%eax
  801f50:	8b 10                	mov    (%eax),%edx
  801f52:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f55:	89 50 02             	mov    %edx,0x2(%eax)
  801f58:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f5b:	8b 40 02             	mov    0x2(%eax),%eax
  801f5e:	85 c0                	test   %eax,%eax
  801f60:	74 15                	je     801f77 <alloc_block+0x261>
  801f62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f65:	c1 e0 04             	shl    $0x4,%eax
  801f68:	05 60 40 80 00       	add    $0x804060,%eax
  801f6d:	8b 00                	mov    (%eax),%eax
  801f6f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801f72:	89 50 06             	mov    %edx,0x6(%eax)
  801f75:	eb 11                	jmp    801f88 <alloc_block+0x272>
  801f77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f7a:	c1 e0 04             	shl    $0x4,%eax
  801f7d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  801f83:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f86:	89 02                	mov    %eax,(%edx)
  801f88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f8b:	c1 e0 04             	shl    $0x4,%eax
  801f8e:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  801f94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f97:	89 02                	mov    %eax,(%edx)
  801f99:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f9c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801fa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa6:	c1 e0 04             	shl    $0x4,%eax
  801fa9:	05 6c 40 80 00       	add    $0x80406c,%eax
  801fae:	8b 00                	mov    (%eax),%eax
  801fb0:	8d 50 01             	lea    0x1(%eax),%edx
  801fb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fb6:	c1 e0 04             	shl    $0x4,%eax
  801fb9:	05 6c 40 80 00       	add    $0x80406c,%eax
  801fbe:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  801fc0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801fc6:	0f 8f 16 ff ff ff    	jg     801ee2 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  801fcc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fcf:	88 c2                	mov    %al,%dl
  801fd1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fd4:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  801fd6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fd9:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  801fdd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe0:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  801fe3:	c9                   	leave  
  801fe4:	c3                   	ret    

00801fe5 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  801fe5:	55                   	push   %ebp
  801fe6:	89 e5                	mov    %esp,%ebp
  801fe8:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801feb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801fef:	0f 84 6e 03 00 00    	je     802363 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801ff5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff8:	83 e8 0a             	sub    $0xa,%eax
  801ffb:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  801ffe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802001:	8a 40 01             	mov    0x1(%eax),%al
  802004:	84 c0                	test   %al,%al
  802006:	0f 85 5a 03 00 00    	jne    802366 <free_block+0x381>
			return;

		int current_level = block->level;
  80200c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80200f:	8a 00                	mov    (%eax),%al
  802011:	0f b6 c0             	movzbl %al,%eax
  802014:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802017:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80201a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  80201e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802021:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802024:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802027:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80202a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80202d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802032:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802035:	e9 34 01 00 00       	jmp    80216e <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  80203a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80203d:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802040:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802043:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802046:	ba 01 00 00 00       	mov    $0x1,%edx
  80204b:	88 c1                	mov    %al,%cl
  80204d:	d3 e2                	shl    %cl,%edx
  80204f:	89 d0                	mov    %edx,%eax
  802051:	33 45 e0             	xor    -0x20(%ebp),%eax
  802054:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802057:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80205a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80205d:	01 d0                	add    %edx,%eax
  80205f:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802062:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802065:	05 00 10 00 00       	add    $0x1000,%eax
  80206a:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80206d:	0f 86 07 01 00 00    	jbe    80217a <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802073:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802076:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802079:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80207c:	8a 40 01             	mov    0x1(%eax),%al
  80207f:	84 c0                	test   %al,%al
  802081:	0f 84 f4 00 00 00    	je     80217b <free_block+0x196>
  802087:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80208a:	8a 00                	mov    (%eax),%al
  80208c:	0f b6 c0             	movzbl %al,%eax
  80208f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802092:	0f 85 e3 00 00 00    	jne    80217b <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802098:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80209c:	75 17                	jne    8020b5 <free_block+0xd0>
  80209e:	83 ec 04             	sub    $0x4,%esp
  8020a1:	68 f7 2f 80 00       	push   $0x802ff7
  8020a6:	68 9f 00 00 00       	push   $0x9f
  8020ab:	68 df 2f 80 00       	push   $0x802fdf
  8020b0:	e8 13 03 00 00       	call   8023c8 <_panic>
  8020b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020b8:	8b 40 02             	mov    0x2(%eax),%eax
  8020bb:	85 c0                	test   %eax,%eax
  8020bd:	74 11                	je     8020d0 <free_block+0xeb>
  8020bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020c2:	8b 40 02             	mov    0x2(%eax),%eax
  8020c5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8020c8:	8b 52 06             	mov    0x6(%edx),%edx
  8020cb:	89 50 06             	mov    %edx,0x6(%eax)
  8020ce:	eb 14                	jmp    8020e4 <free_block+0xff>
  8020d0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020d3:	8b 40 06             	mov    0x6(%eax),%eax
  8020d6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8020d9:	c1 e2 04             	shl    $0x4,%edx
  8020dc:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8020e2:	89 02                	mov    %eax,(%edx)
  8020e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020e7:	8b 40 06             	mov    0x6(%eax),%eax
  8020ea:	85 c0                	test   %eax,%eax
  8020ec:	74 11                	je     8020ff <free_block+0x11a>
  8020ee:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020f1:	8b 40 06             	mov    0x6(%eax),%eax
  8020f4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8020f7:	8b 52 02             	mov    0x2(%edx),%edx
  8020fa:	89 50 02             	mov    %edx,0x2(%eax)
  8020fd:	eb 14                	jmp    802113 <free_block+0x12e>
  8020ff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802102:	8b 40 02             	mov    0x2(%eax),%eax
  802105:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802108:	c1 e2 04             	shl    $0x4,%edx
  80210b:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802111:	89 02                	mov    %eax,(%edx)
  802113:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802116:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80211d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802120:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802127:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80212a:	c1 e0 04             	shl    $0x4,%eax
  80212d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802132:	8b 00                	mov    (%eax),%eax
  802134:	8d 50 ff             	lea    -0x1(%eax),%edx
  802137:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80213a:	c1 e0 04             	shl    $0x4,%eax
  80213d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802142:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802144:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802147:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80214a:	39 c2                	cmp    %eax,%edx
  80214c:	73 06                	jae    802154 <free_block+0x16f>
				{
					block = buddy;
  80214e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802151:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802154:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802157:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80215a:	88 c2                	mov    %al,%dl
  80215c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80215f:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802161:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802164:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802168:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80216b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  80216e:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802172:	0f 8e c2 fe ff ff    	jle    80203a <free_block+0x55>
  802178:	eb 01                	jmp    80217b <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80217a:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  80217b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80217f:	0f 85 44 01 00 00    	jne    8022c9 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802185:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802188:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80218b:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80218e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802191:	80 f4 08             	xor    $0x8,%ah
  802194:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802197:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80219a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80219d:	01 d0                	add    %edx,%eax
  80219f:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8021a2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8021a5:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8021a8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021ab:	8a 40 01             	mov    0x1(%eax),%al
  8021ae:	84 c0                	test   %al,%al
  8021b0:	0f 84 a9 00 00 00    	je     80225f <free_block+0x27a>
  8021b6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021b9:	8a 00                	mov    (%eax),%al
  8021bb:	3c 0b                	cmp    $0xb,%al
  8021bd:	0f 85 9c 00 00 00    	jne    80225f <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8021c3:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8021c7:	75 17                	jne    8021e0 <free_block+0x1fb>
  8021c9:	83 ec 04             	sub    $0x4,%esp
  8021cc:	68 f7 2f 80 00       	push   $0x802ff7
  8021d1:	68 bb 00 00 00       	push   $0xbb
  8021d6:	68 df 2f 80 00       	push   $0x802fdf
  8021db:	e8 e8 01 00 00       	call   8023c8 <_panic>
  8021e0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021e3:	8b 40 02             	mov    0x2(%eax),%eax
  8021e6:	85 c0                	test   %eax,%eax
  8021e8:	74 11                	je     8021fb <free_block+0x216>
  8021ea:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021ed:	8b 40 02             	mov    0x2(%eax),%eax
  8021f0:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8021f3:	8b 52 06             	mov    0x6(%edx),%edx
  8021f6:	89 50 06             	mov    %edx,0x6(%eax)
  8021f9:	eb 0b                	jmp    802206 <free_block+0x221>
  8021fb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021fe:	8b 40 06             	mov    0x6(%eax),%eax
  802201:	a3 14 41 80 00       	mov    %eax,0x804114
  802206:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802209:	8b 40 06             	mov    0x6(%eax),%eax
  80220c:	85 c0                	test   %eax,%eax
  80220e:	74 11                	je     802221 <free_block+0x23c>
  802210:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802213:	8b 40 06             	mov    0x6(%eax),%eax
  802216:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802219:	8b 52 02             	mov    0x2(%edx),%edx
  80221c:	89 50 02             	mov    %edx,0x2(%eax)
  80221f:	eb 0b                	jmp    80222c <free_block+0x247>
  802221:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802224:	8b 40 02             	mov    0x2(%eax),%eax
  802227:	a3 10 41 80 00       	mov    %eax,0x804110
  80222c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80222f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802236:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802239:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802240:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802245:	48                   	dec    %eax
  802246:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  80224b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80224e:	83 ec 0c             	sub    $0xc,%esp
  802251:	50                   	push   %eax
  802252:	e8 c2 f3 ff ff       	call   801619 <delete_buddy_space>
  802257:	83 c4 10             	add    $0x10,%esp
  80225a:	e9 08 01 00 00       	jmp    802367 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  80225f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802263:	75 17                	jne    80227c <free_block+0x297>
  802265:	83 ec 04             	sub    $0x4,%esp
  802268:	68 18 30 80 00       	push   $0x803018
  80226d:	68 c0 00 00 00       	push   $0xc0
  802272:	68 df 2f 80 00       	push   $0x802fdf
  802277:	e8 4c 01 00 00       	call   8023c8 <_panic>
  80227c:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802282:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802285:	89 50 06             	mov    %edx,0x6(%eax)
  802288:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80228b:	8b 40 06             	mov    0x6(%eax),%eax
  80228e:	85 c0                	test   %eax,%eax
  802290:	74 0d                	je     80229f <free_block+0x2ba>
  802292:	a1 14 41 80 00       	mov    0x804114,%eax
  802297:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80229a:	89 50 02             	mov    %edx,0x2(%eax)
  80229d:	eb 08                	jmp    8022a7 <free_block+0x2c2>
  80229f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022a2:	a3 10 41 80 00       	mov    %eax,0x804110
  8022a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022aa:	a3 14 41 80 00       	mov    %eax,0x804114
  8022af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022b2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8022b9:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8022be:	40                   	inc    %eax
  8022bf:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8022c4:	e9 9e 00 00 00       	jmp    802367 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8022c9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022cd:	75 17                	jne    8022e6 <free_block+0x301>
  8022cf:	83 ec 04             	sub    $0x4,%esp
  8022d2:	68 18 30 80 00       	push   $0x803018
  8022d7:	68 c5 00 00 00       	push   $0xc5
  8022dc:	68 df 2f 80 00       	push   $0x802fdf
  8022e1:	e8 e2 00 00 00       	call   8023c8 <_panic>
  8022e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022e9:	c1 e0 04             	shl    $0x4,%eax
  8022ec:	05 64 40 80 00       	add    $0x804064,%eax
  8022f1:	8b 10                	mov    (%eax),%edx
  8022f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022f6:	89 50 06             	mov    %edx,0x6(%eax)
  8022f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022fc:	8b 40 06             	mov    0x6(%eax),%eax
  8022ff:	85 c0                	test   %eax,%eax
  802301:	74 15                	je     802318 <free_block+0x333>
  802303:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802306:	c1 e0 04             	shl    $0x4,%eax
  802309:	05 64 40 80 00       	add    $0x804064,%eax
  80230e:	8b 00                	mov    (%eax),%eax
  802310:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802313:	89 50 02             	mov    %edx,0x2(%eax)
  802316:	eb 11                	jmp    802329 <free_block+0x344>
  802318:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80231b:	c1 e0 04             	shl    $0x4,%eax
  80231e:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802324:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802327:	89 02                	mov    %eax,(%edx)
  802329:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80232c:	c1 e0 04             	shl    $0x4,%eax
  80232f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802335:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802338:	89 02                	mov    %eax,(%edx)
  80233a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80233d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802344:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802347:	c1 e0 04             	shl    $0x4,%eax
  80234a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80234f:	8b 00                	mov    (%eax),%eax
  802351:	8d 50 01             	lea    0x1(%eax),%edx
  802354:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802357:	c1 e0 04             	shl    $0x4,%eax
  80235a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80235f:	89 10                	mov    %edx,(%eax)
  802361:	eb 04                	jmp    802367 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802363:	90                   	nop
  802364:	eb 01                	jmp    802367 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802366:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802367:	c9                   	leave  
  802368:	c3                   	ret    

00802369 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802369:	55                   	push   %ebp
  80236a:	89 e5                	mov    %esp,%ebp
  80236c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80236f:	83 ec 04             	sub    $0x4,%esp
  802372:	68 3c 30 80 00       	push   $0x80303c
  802377:	68 d6 00 00 00       	push   $0xd6
  80237c:	68 df 2f 80 00       	push   $0x802fdf
  802381:	e8 42 00 00 00       	call   8023c8 <_panic>

00802386 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802386:	55                   	push   %ebp
  802387:	89 e5                	mov    %esp,%ebp
  802389:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80238c:	8b 45 08             	mov    0x8(%ebp),%eax
  80238f:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802392:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802396:	83 ec 0c             	sub    $0xc,%esp
  802399:	50                   	push   %eax
  80239a:	e8 00 f5 ff ff       	call   80189f <sys_cputc>
  80239f:	83 c4 10             	add    $0x10,%esp
}
  8023a2:	90                   	nop
  8023a3:	c9                   	leave  
  8023a4:	c3                   	ret    

008023a5 <getchar>:


int
getchar(void)
{
  8023a5:	55                   	push   %ebp
  8023a6:	89 e5                	mov    %esp,%ebp
  8023a8:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8023ab:	e8 8e f3 ff ff       	call   80173e <sys_cgetc>
  8023b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8023b3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8023b7:	74 f2                	je     8023ab <getchar+0x6>
	return c;
  8023b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8023bc:	c9                   	leave  
  8023bd:	c3                   	ret    

008023be <iscons>:

int iscons(int fdnum)
{
  8023be:	55                   	push   %ebp
  8023bf:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8023c1:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8023c6:	5d                   	pop    %ebp
  8023c7:	c3                   	ret    

008023c8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8023c8:	55                   	push   %ebp
  8023c9:	89 e5                	mov    %esp,%ebp
  8023cb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8023ce:	8d 45 10             	lea    0x10(%ebp),%eax
  8023d1:	83 c0 04             	add    $0x4,%eax
  8023d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8023d7:	a1 2c 41 80 00       	mov    0x80412c,%eax
  8023dc:	85 c0                	test   %eax,%eax
  8023de:	74 16                	je     8023f6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8023e0:	a1 2c 41 80 00       	mov    0x80412c,%eax
  8023e5:	83 ec 08             	sub    $0x8,%esp
  8023e8:	50                   	push   %eax
  8023e9:	68 60 30 80 00       	push   $0x803060
  8023ee:	e8 e0 e0 ff ff       	call   8004d3 <cprintf>
  8023f3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8023f6:	a1 04 40 80 00       	mov    0x804004,%eax
  8023fb:	83 ec 0c             	sub    $0xc,%esp
  8023fe:	ff 75 0c             	pushl  0xc(%ebp)
  802401:	ff 75 08             	pushl  0x8(%ebp)
  802404:	50                   	push   %eax
  802405:	68 68 30 80 00       	push   $0x803068
  80240a:	6a 74                	push   $0x74
  80240c:	e8 ef e0 ff ff       	call   800500 <cprintf_colored>
  802411:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802414:	8b 45 10             	mov    0x10(%ebp),%eax
  802417:	83 ec 08             	sub    $0x8,%esp
  80241a:	ff 75 f4             	pushl  -0xc(%ebp)
  80241d:	50                   	push   %eax
  80241e:	e8 41 e0 ff ff       	call   800464 <vcprintf>
  802423:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802426:	83 ec 08             	sub    $0x8,%esp
  802429:	6a 00                	push   $0x0
  80242b:	68 90 30 80 00       	push   $0x803090
  802430:	e8 2f e0 ff ff       	call   800464 <vcprintf>
  802435:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802438:	e8 a8 df ff ff       	call   8003e5 <exit>

	// should not return here
	while (1) ;
  80243d:	eb fe                	jmp    80243d <_panic+0x75>

0080243f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80243f:	55                   	push   %ebp
  802440:	89 e5                	mov    %esp,%ebp
  802442:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802445:	a1 20 40 80 00       	mov    0x804020,%eax
  80244a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802450:	8b 45 0c             	mov    0xc(%ebp),%eax
  802453:	39 c2                	cmp    %eax,%edx
  802455:	74 14                	je     80246b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802457:	83 ec 04             	sub    $0x4,%esp
  80245a:	68 94 30 80 00       	push   $0x803094
  80245f:	6a 26                	push   $0x26
  802461:	68 e0 30 80 00       	push   $0x8030e0
  802466:	e8 5d ff ff ff       	call   8023c8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80246b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802472:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802479:	e9 c5 00 00 00       	jmp    802543 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80247e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802481:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802488:	8b 45 08             	mov    0x8(%ebp),%eax
  80248b:	01 d0                	add    %edx,%eax
  80248d:	8b 00                	mov    (%eax),%eax
  80248f:	85 c0                	test   %eax,%eax
  802491:	75 08                	jne    80249b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802493:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802496:	e9 a5 00 00 00       	jmp    802540 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80249b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8024a2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8024a9:	eb 69                	jmp    802514 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8024ab:	a1 20 40 80 00       	mov    0x804020,%eax
  8024b0:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8024b6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8024b9:	89 d0                	mov    %edx,%eax
  8024bb:	01 c0                	add    %eax,%eax
  8024bd:	01 d0                	add    %edx,%eax
  8024bf:	c1 e0 03             	shl    $0x3,%eax
  8024c2:	01 c8                	add    %ecx,%eax
  8024c4:	8a 40 04             	mov    0x4(%eax),%al
  8024c7:	84 c0                	test   %al,%al
  8024c9:	75 46                	jne    802511 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8024cb:	a1 20 40 80 00       	mov    0x804020,%eax
  8024d0:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8024d6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8024d9:	89 d0                	mov    %edx,%eax
  8024db:	01 c0                	add    %eax,%eax
  8024dd:	01 d0                	add    %edx,%eax
  8024df:	c1 e0 03             	shl    $0x3,%eax
  8024e2:	01 c8                	add    %ecx,%eax
  8024e4:	8b 00                	mov    (%eax),%eax
  8024e6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8024e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024ec:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8024f1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8024f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024f6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8024fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802500:	01 c8                	add    %ecx,%eax
  802502:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802504:	39 c2                	cmp    %eax,%edx
  802506:	75 09                	jne    802511 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802508:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80250f:	eb 15                	jmp    802526 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802511:	ff 45 e8             	incl   -0x18(%ebp)
  802514:	a1 20 40 80 00       	mov    0x804020,%eax
  802519:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80251f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802522:	39 c2                	cmp    %eax,%edx
  802524:	77 85                	ja     8024ab <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802526:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80252a:	75 14                	jne    802540 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80252c:	83 ec 04             	sub    $0x4,%esp
  80252f:	68 ec 30 80 00       	push   $0x8030ec
  802534:	6a 3a                	push   $0x3a
  802536:	68 e0 30 80 00       	push   $0x8030e0
  80253b:	e8 88 fe ff ff       	call   8023c8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802540:	ff 45 f0             	incl   -0x10(%ebp)
  802543:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802546:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802549:	0f 8c 2f ff ff ff    	jl     80247e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80254f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802556:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80255d:	eb 26                	jmp    802585 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80255f:	a1 20 40 80 00       	mov    0x804020,%eax
  802564:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80256a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80256d:	89 d0                	mov    %edx,%eax
  80256f:	01 c0                	add    %eax,%eax
  802571:	01 d0                	add    %edx,%eax
  802573:	c1 e0 03             	shl    $0x3,%eax
  802576:	01 c8                	add    %ecx,%eax
  802578:	8a 40 04             	mov    0x4(%eax),%al
  80257b:	3c 01                	cmp    $0x1,%al
  80257d:	75 03                	jne    802582 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80257f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802582:	ff 45 e0             	incl   -0x20(%ebp)
  802585:	a1 20 40 80 00       	mov    0x804020,%eax
  80258a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802590:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802593:	39 c2                	cmp    %eax,%edx
  802595:	77 c8                	ja     80255f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802597:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80259a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80259d:	74 14                	je     8025b3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80259f:	83 ec 04             	sub    $0x4,%esp
  8025a2:	68 40 31 80 00       	push   $0x803140
  8025a7:	6a 44                	push   $0x44
  8025a9:	68 e0 30 80 00       	push   $0x8030e0
  8025ae:	e8 15 fe ff ff       	call   8023c8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8025b3:	90                   	nop
  8025b4:	c9                   	leave  
  8025b5:	c3                   	ret    
  8025b6:	66 90                	xchg   %ax,%ax

008025b8 <__udivdi3>:
  8025b8:	55                   	push   %ebp
  8025b9:	57                   	push   %edi
  8025ba:	56                   	push   %esi
  8025bb:	53                   	push   %ebx
  8025bc:	83 ec 1c             	sub    $0x1c,%esp
  8025bf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8025c3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8025c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8025cb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8025cf:	89 ca                	mov    %ecx,%edx
  8025d1:	89 f8                	mov    %edi,%eax
  8025d3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8025d7:	85 f6                	test   %esi,%esi
  8025d9:	75 2d                	jne    802608 <__udivdi3+0x50>
  8025db:	39 cf                	cmp    %ecx,%edi
  8025dd:	77 65                	ja     802644 <__udivdi3+0x8c>
  8025df:	89 fd                	mov    %edi,%ebp
  8025e1:	85 ff                	test   %edi,%edi
  8025e3:	75 0b                	jne    8025f0 <__udivdi3+0x38>
  8025e5:	b8 01 00 00 00       	mov    $0x1,%eax
  8025ea:	31 d2                	xor    %edx,%edx
  8025ec:	f7 f7                	div    %edi
  8025ee:	89 c5                	mov    %eax,%ebp
  8025f0:	31 d2                	xor    %edx,%edx
  8025f2:	89 c8                	mov    %ecx,%eax
  8025f4:	f7 f5                	div    %ebp
  8025f6:	89 c1                	mov    %eax,%ecx
  8025f8:	89 d8                	mov    %ebx,%eax
  8025fa:	f7 f5                	div    %ebp
  8025fc:	89 cf                	mov    %ecx,%edi
  8025fe:	89 fa                	mov    %edi,%edx
  802600:	83 c4 1c             	add    $0x1c,%esp
  802603:	5b                   	pop    %ebx
  802604:	5e                   	pop    %esi
  802605:	5f                   	pop    %edi
  802606:	5d                   	pop    %ebp
  802607:	c3                   	ret    
  802608:	39 ce                	cmp    %ecx,%esi
  80260a:	77 28                	ja     802634 <__udivdi3+0x7c>
  80260c:	0f bd fe             	bsr    %esi,%edi
  80260f:	83 f7 1f             	xor    $0x1f,%edi
  802612:	75 40                	jne    802654 <__udivdi3+0x9c>
  802614:	39 ce                	cmp    %ecx,%esi
  802616:	72 0a                	jb     802622 <__udivdi3+0x6a>
  802618:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80261c:	0f 87 9e 00 00 00    	ja     8026c0 <__udivdi3+0x108>
  802622:	b8 01 00 00 00       	mov    $0x1,%eax
  802627:	89 fa                	mov    %edi,%edx
  802629:	83 c4 1c             	add    $0x1c,%esp
  80262c:	5b                   	pop    %ebx
  80262d:	5e                   	pop    %esi
  80262e:	5f                   	pop    %edi
  80262f:	5d                   	pop    %ebp
  802630:	c3                   	ret    
  802631:	8d 76 00             	lea    0x0(%esi),%esi
  802634:	31 ff                	xor    %edi,%edi
  802636:	31 c0                	xor    %eax,%eax
  802638:	89 fa                	mov    %edi,%edx
  80263a:	83 c4 1c             	add    $0x1c,%esp
  80263d:	5b                   	pop    %ebx
  80263e:	5e                   	pop    %esi
  80263f:	5f                   	pop    %edi
  802640:	5d                   	pop    %ebp
  802641:	c3                   	ret    
  802642:	66 90                	xchg   %ax,%ax
  802644:	89 d8                	mov    %ebx,%eax
  802646:	f7 f7                	div    %edi
  802648:	31 ff                	xor    %edi,%edi
  80264a:	89 fa                	mov    %edi,%edx
  80264c:	83 c4 1c             	add    $0x1c,%esp
  80264f:	5b                   	pop    %ebx
  802650:	5e                   	pop    %esi
  802651:	5f                   	pop    %edi
  802652:	5d                   	pop    %ebp
  802653:	c3                   	ret    
  802654:	bd 20 00 00 00       	mov    $0x20,%ebp
  802659:	89 eb                	mov    %ebp,%ebx
  80265b:	29 fb                	sub    %edi,%ebx
  80265d:	89 f9                	mov    %edi,%ecx
  80265f:	d3 e6                	shl    %cl,%esi
  802661:	89 c5                	mov    %eax,%ebp
  802663:	88 d9                	mov    %bl,%cl
  802665:	d3 ed                	shr    %cl,%ebp
  802667:	89 e9                	mov    %ebp,%ecx
  802669:	09 f1                	or     %esi,%ecx
  80266b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80266f:	89 f9                	mov    %edi,%ecx
  802671:	d3 e0                	shl    %cl,%eax
  802673:	89 c5                	mov    %eax,%ebp
  802675:	89 d6                	mov    %edx,%esi
  802677:	88 d9                	mov    %bl,%cl
  802679:	d3 ee                	shr    %cl,%esi
  80267b:	89 f9                	mov    %edi,%ecx
  80267d:	d3 e2                	shl    %cl,%edx
  80267f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802683:	88 d9                	mov    %bl,%cl
  802685:	d3 e8                	shr    %cl,%eax
  802687:	09 c2                	or     %eax,%edx
  802689:	89 d0                	mov    %edx,%eax
  80268b:	89 f2                	mov    %esi,%edx
  80268d:	f7 74 24 0c          	divl   0xc(%esp)
  802691:	89 d6                	mov    %edx,%esi
  802693:	89 c3                	mov    %eax,%ebx
  802695:	f7 e5                	mul    %ebp
  802697:	39 d6                	cmp    %edx,%esi
  802699:	72 19                	jb     8026b4 <__udivdi3+0xfc>
  80269b:	74 0b                	je     8026a8 <__udivdi3+0xf0>
  80269d:	89 d8                	mov    %ebx,%eax
  80269f:	31 ff                	xor    %edi,%edi
  8026a1:	e9 58 ff ff ff       	jmp    8025fe <__udivdi3+0x46>
  8026a6:	66 90                	xchg   %ax,%ax
  8026a8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8026ac:	89 f9                	mov    %edi,%ecx
  8026ae:	d3 e2                	shl    %cl,%edx
  8026b0:	39 c2                	cmp    %eax,%edx
  8026b2:	73 e9                	jae    80269d <__udivdi3+0xe5>
  8026b4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8026b7:	31 ff                	xor    %edi,%edi
  8026b9:	e9 40 ff ff ff       	jmp    8025fe <__udivdi3+0x46>
  8026be:	66 90                	xchg   %ax,%ax
  8026c0:	31 c0                	xor    %eax,%eax
  8026c2:	e9 37 ff ff ff       	jmp    8025fe <__udivdi3+0x46>
  8026c7:	90                   	nop

008026c8 <__umoddi3>:
  8026c8:	55                   	push   %ebp
  8026c9:	57                   	push   %edi
  8026ca:	56                   	push   %esi
  8026cb:	53                   	push   %ebx
  8026cc:	83 ec 1c             	sub    $0x1c,%esp
  8026cf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8026d3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8026d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8026db:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8026df:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8026e3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8026e7:	89 f3                	mov    %esi,%ebx
  8026e9:	89 fa                	mov    %edi,%edx
  8026eb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8026ef:	89 34 24             	mov    %esi,(%esp)
  8026f2:	85 c0                	test   %eax,%eax
  8026f4:	75 1a                	jne    802710 <__umoddi3+0x48>
  8026f6:	39 f7                	cmp    %esi,%edi
  8026f8:	0f 86 a2 00 00 00    	jbe    8027a0 <__umoddi3+0xd8>
  8026fe:	89 c8                	mov    %ecx,%eax
  802700:	89 f2                	mov    %esi,%edx
  802702:	f7 f7                	div    %edi
  802704:	89 d0                	mov    %edx,%eax
  802706:	31 d2                	xor    %edx,%edx
  802708:	83 c4 1c             	add    $0x1c,%esp
  80270b:	5b                   	pop    %ebx
  80270c:	5e                   	pop    %esi
  80270d:	5f                   	pop    %edi
  80270e:	5d                   	pop    %ebp
  80270f:	c3                   	ret    
  802710:	39 f0                	cmp    %esi,%eax
  802712:	0f 87 ac 00 00 00    	ja     8027c4 <__umoddi3+0xfc>
  802718:	0f bd e8             	bsr    %eax,%ebp
  80271b:	83 f5 1f             	xor    $0x1f,%ebp
  80271e:	0f 84 ac 00 00 00    	je     8027d0 <__umoddi3+0x108>
  802724:	bf 20 00 00 00       	mov    $0x20,%edi
  802729:	29 ef                	sub    %ebp,%edi
  80272b:	89 fe                	mov    %edi,%esi
  80272d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802731:	89 e9                	mov    %ebp,%ecx
  802733:	d3 e0                	shl    %cl,%eax
  802735:	89 d7                	mov    %edx,%edi
  802737:	89 f1                	mov    %esi,%ecx
  802739:	d3 ef                	shr    %cl,%edi
  80273b:	09 c7                	or     %eax,%edi
  80273d:	89 e9                	mov    %ebp,%ecx
  80273f:	d3 e2                	shl    %cl,%edx
  802741:	89 14 24             	mov    %edx,(%esp)
  802744:	89 d8                	mov    %ebx,%eax
  802746:	d3 e0                	shl    %cl,%eax
  802748:	89 c2                	mov    %eax,%edx
  80274a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80274e:	d3 e0                	shl    %cl,%eax
  802750:	89 44 24 04          	mov    %eax,0x4(%esp)
  802754:	8b 44 24 08          	mov    0x8(%esp),%eax
  802758:	89 f1                	mov    %esi,%ecx
  80275a:	d3 e8                	shr    %cl,%eax
  80275c:	09 d0                	or     %edx,%eax
  80275e:	d3 eb                	shr    %cl,%ebx
  802760:	89 da                	mov    %ebx,%edx
  802762:	f7 f7                	div    %edi
  802764:	89 d3                	mov    %edx,%ebx
  802766:	f7 24 24             	mull   (%esp)
  802769:	89 c6                	mov    %eax,%esi
  80276b:	89 d1                	mov    %edx,%ecx
  80276d:	39 d3                	cmp    %edx,%ebx
  80276f:	0f 82 87 00 00 00    	jb     8027fc <__umoddi3+0x134>
  802775:	0f 84 91 00 00 00    	je     80280c <__umoddi3+0x144>
  80277b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80277f:	29 f2                	sub    %esi,%edx
  802781:	19 cb                	sbb    %ecx,%ebx
  802783:	89 d8                	mov    %ebx,%eax
  802785:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802789:	d3 e0                	shl    %cl,%eax
  80278b:	89 e9                	mov    %ebp,%ecx
  80278d:	d3 ea                	shr    %cl,%edx
  80278f:	09 d0                	or     %edx,%eax
  802791:	89 e9                	mov    %ebp,%ecx
  802793:	d3 eb                	shr    %cl,%ebx
  802795:	89 da                	mov    %ebx,%edx
  802797:	83 c4 1c             	add    $0x1c,%esp
  80279a:	5b                   	pop    %ebx
  80279b:	5e                   	pop    %esi
  80279c:	5f                   	pop    %edi
  80279d:	5d                   	pop    %ebp
  80279e:	c3                   	ret    
  80279f:	90                   	nop
  8027a0:	89 fd                	mov    %edi,%ebp
  8027a2:	85 ff                	test   %edi,%edi
  8027a4:	75 0b                	jne    8027b1 <__umoddi3+0xe9>
  8027a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8027ab:	31 d2                	xor    %edx,%edx
  8027ad:	f7 f7                	div    %edi
  8027af:	89 c5                	mov    %eax,%ebp
  8027b1:	89 f0                	mov    %esi,%eax
  8027b3:	31 d2                	xor    %edx,%edx
  8027b5:	f7 f5                	div    %ebp
  8027b7:	89 c8                	mov    %ecx,%eax
  8027b9:	f7 f5                	div    %ebp
  8027bb:	89 d0                	mov    %edx,%eax
  8027bd:	e9 44 ff ff ff       	jmp    802706 <__umoddi3+0x3e>
  8027c2:	66 90                	xchg   %ax,%ax
  8027c4:	89 c8                	mov    %ecx,%eax
  8027c6:	89 f2                	mov    %esi,%edx
  8027c8:	83 c4 1c             	add    $0x1c,%esp
  8027cb:	5b                   	pop    %ebx
  8027cc:	5e                   	pop    %esi
  8027cd:	5f                   	pop    %edi
  8027ce:	5d                   	pop    %ebp
  8027cf:	c3                   	ret    
  8027d0:	3b 04 24             	cmp    (%esp),%eax
  8027d3:	72 06                	jb     8027db <__umoddi3+0x113>
  8027d5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8027d9:	77 0f                	ja     8027ea <__umoddi3+0x122>
  8027db:	89 f2                	mov    %esi,%edx
  8027dd:	29 f9                	sub    %edi,%ecx
  8027df:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8027e3:	89 14 24             	mov    %edx,(%esp)
  8027e6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8027ea:	8b 44 24 04          	mov    0x4(%esp),%eax
  8027ee:	8b 14 24             	mov    (%esp),%edx
  8027f1:	83 c4 1c             	add    $0x1c,%esp
  8027f4:	5b                   	pop    %ebx
  8027f5:	5e                   	pop    %esi
  8027f6:	5f                   	pop    %edi
  8027f7:	5d                   	pop    %ebp
  8027f8:	c3                   	ret    
  8027f9:	8d 76 00             	lea    0x0(%esi),%esi
  8027fc:	2b 04 24             	sub    (%esp),%eax
  8027ff:	19 fa                	sbb    %edi,%edx
  802801:	89 d1                	mov    %edx,%ecx
  802803:	89 c6                	mov    %eax,%esi
  802805:	e9 71 ff ff ff       	jmp    80277b <__umoddi3+0xb3>
  80280a:	66 90                	xchg   %ax,%ax
  80280c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802810:	72 ea                	jb     8027fc <__umoddi3+0x134>
  802812:	89 d9                	mov    %ebx,%ecx
  802814:	e9 62 ff ff ff       	jmp    80277b <__umoddi3+0xb3>
