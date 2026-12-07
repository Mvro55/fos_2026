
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
  800052:	68 80 2e 80 00       	push   $0x802e80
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
  800083:	e8 dc 16 00 00       	call   801764 <malloc>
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
  8000ab:	e8 3c 19 00 00       	call   8019ec <free>
  8000b0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8000b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000bc:	68 9e 2e 80 00       	push   $0x802e9e
  8000c1:	e8 7f 04 00 00       	call   800545 <atomic_cprintf>
  8000c6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000c9:	e8 6a 20 00 00       	call   802138 <inctst>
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
  800183:	e8 a8 1e 00 00       	call   802030 <sys_getenvindex>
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
  8001f4:	bb 2f 30 80 00       	mov    $0x80302f,%ebx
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
  80022c:	e8 ff 1f 00 00       	call   802230 <sys_utilities>
  800231:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800234:	e8 7f 1b 00 00       	call   801db8 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800239:	83 ec 0c             	sub    $0xc,%esp
  80023c:	68 cc 2e 80 00       	push   $0x802ecc
  800241:	e8 8d 02 00 00       	call   8004d3 <cprintf>
  800246:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800249:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80024c:	85 c0                	test   %eax,%eax
  80024e:	74 58                	je     8002a8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800250:	e8 f9 1f 00 00       	call   80224e <sys_get_optimal_num_faults>
  800255:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800258:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80025e:	bb 93 30 80 00       	mov    $0x803093,%ebx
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
  80028b:	e8 a0 1f 00 00       	call   802230 <sys_utilities>
  800290:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800293:	83 ec 08             	sub    $0x8,%esp
  800296:	ff 75 dc             	pushl  -0x24(%ebp)
  800299:	68 f4 2e 80 00       	push   $0x802ef4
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
  8002c3:	68 18 2f 80 00       	push   $0x802f18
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
  8002f4:	68 44 2f 80 00       	push   $0x802f44
  8002f9:	e8 d5 01 00 00       	call   8004d3 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800301:	a1 20 40 80 00       	mov    0x804020,%eax
  800306:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80030c:	83 ec 08             	sub    $0x8,%esp
  80030f:	50                   	push   %eax
  800310:	68 a1 2f 80 00       	push   $0x802fa1
  800315:	e8 b9 01 00 00       	call   8004d3 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80031d:	83 ec 0c             	sub    $0xc,%esp
  800320:	68 ba 2f 80 00       	push   $0x802fba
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
  80034e:	68 d6 2f 80 00       	push   $0x802fd6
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
  800367:	68 e5 2f 80 00       	push   $0x802fe5
  80036c:	e8 62 01 00 00       	call   8004d3 <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800374:	a1 20 40 80 00       	mov    0x804020,%eax
  800379:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80037f:	83 ec 08             	sub    $0x8,%esp
  800382:	50                   	push   %eax
  800383:	68 ec 2f 80 00       	push   $0x802fec
  800388:	e8 46 01 00 00       	call   8004d3 <cprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800390:	a1 20 40 80 00       	mov    0x804020,%eax
  800395:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80039b:	83 ec 08             	sub    $0x8,%esp
  80039e:	50                   	push   %eax
  80039f:	68 0c 30 80 00       	push   $0x80300c
  8003a4:	e8 2a 01 00 00       	call   8004d3 <cprintf>
  8003a9:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ac:	83 ec 0c             	sub    $0xc,%esp
  8003af:	68 cc 2e 80 00       	push   $0x802ecc
  8003b4:	e8 1a 01 00 00       	call   8004d3 <cprintf>
  8003b9:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003bc:	e8 11 1a 00 00       	call   801dd2 <sys_unlock_cons>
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
  8003da:	e8 1d 1c 00 00       	call   801ffc <sys_destroy_env>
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
  8003eb:	e8 72 1c 00 00       	call   802062 <sys_exit_env>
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
  80043e:	e8 31 19 00 00       	call   801d74 <sys_cputs>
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
  8004bc:	e8 b3 18 00 00       	call   801d74 <sys_cputs>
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
  80054b:	e8 68 18 00 00       	call   801db8 <sys_lock_cons>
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
  80056b:	e8 62 18 00 00       	call   801dd2 <sys_unlock_cons>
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
  8005b5:	e8 5e 26 00 00       	call   802c18 <__udivdi3>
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
  800605:	e8 1e 27 00 00       	call   802d28 <__umoddi3>
  80060a:	83 c4 10             	add    $0x10,%esp
  80060d:	05 14 33 80 00       	add    $0x803314,%eax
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
  800760:	8b 04 85 38 33 80 00 	mov    0x803338(,%eax,4),%eax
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
  800841:	8b 34 9d 80 31 80 00 	mov    0x803180(,%ebx,4),%esi
  800848:	85 f6                	test   %esi,%esi
  80084a:	75 19                	jne    800865 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80084c:	53                   	push   %ebx
  80084d:	68 25 33 80 00       	push   $0x803325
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
  800866:	68 2e 33 80 00       	push   $0x80332e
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
  800893:	be 31 33 80 00       	mov    $0x803331,%esi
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
  800bbe:	68 a8 34 80 00       	push   $0x8034a8
  800bc3:	e8 0b f9 ff ff       	call   8004d3 <cprintf>
  800bc8:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800bcb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bd2:	83 ec 0c             	sub    $0xc,%esp
  800bd5:	6a 00                	push   $0x0
  800bd7:	e8 43 1e 00 00       	call   802a1f <iscons>
  800bdc:	83 c4 10             	add    $0x10,%esp
  800bdf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800be2:	e8 1f 1e 00 00       	call   802a06 <getchar>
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
  800c00:	68 ab 34 80 00       	push   $0x8034ab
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
  800c2d:	e8 b5 1d 00 00       	call   8029e7 <cputchar>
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
  800c64:	e8 7e 1d 00 00       	call   8029e7 <cputchar>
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
  800c8d:	e8 55 1d 00 00       	call   8029e7 <cputchar>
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
  800cb1:	e8 02 11 00 00       	call   801db8 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cb6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cba:	74 13                	je     800ccf <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cbc:	83 ec 08             	sub    $0x8,%esp
  800cbf:	ff 75 08             	pushl  0x8(%ebp)
  800cc2:	68 a8 34 80 00       	push   $0x8034a8
  800cc7:	e8 07 f8 ff ff       	call   8004d3 <cprintf>
  800ccc:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800ccf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cd6:	83 ec 0c             	sub    $0xc,%esp
  800cd9:	6a 00                	push   $0x0
  800cdb:	e8 3f 1d 00 00       	call   802a1f <iscons>
  800ce0:	83 c4 10             	add    $0x10,%esp
  800ce3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800ce6:	e8 1b 1d 00 00       	call   802a06 <getchar>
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
  800d04:	68 ab 34 80 00       	push   $0x8034ab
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
  800d31:	e8 b1 1c 00 00       	call   8029e7 <cputchar>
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
  800d68:	e8 7a 1c 00 00       	call   8029e7 <cputchar>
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
  800d91:	e8 51 1c 00 00       	call   8029e7 <cputchar>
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
  800dac:	e8 21 10 00 00       	call   801dd2 <sys_unlock_cons>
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
  8015cf:	e8 e8 0c 00 00       	call   8022bc <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015d4:	e8 92 0b 00 00       	call   80216b <sys_get_uheap_strategy>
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
  801602:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801605:	83 ec 0c             	sub    $0xc,%esp
  801608:	68 00 10 00 00       	push   $0x1000
  80160d:	e8 52 01 00 00       	call   801764 <malloc>
  801612:	83 c4 10             	add    $0x10,%esp
  801615:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801618:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80161c:	75 0a                	jne    801628 <create_buddy_space+0x29>
			return NULL;
  80161e:	b8 00 00 00 00       	mov    $0x0,%eax
  801623:	e9 9f 00 00 00       	jmp    8016c7 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801628:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80162b:	a1 20 41 80 00       	mov    0x804120,%eax
  801630:	29 c2                	sub    %eax,%edx
  801632:	89 d0                	mov    %edx,%eax
  801634:	c1 e8 0c             	shr    $0xc,%eax
  801637:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  80163a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80163d:	01 c0                	add    %eax,%eax
  80163f:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801646:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  80164a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80164d:	05 00 08 00 00       	add    $0x800,%eax
  801652:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801655:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801658:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  80165b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80165e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801662:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801666:	75 14                	jne    80167c <create_buddy_space+0x7d>
  801668:	83 ec 04             	sub    $0x4,%esp
  80166b:	68 bc 34 80 00       	push   $0x8034bc
  801670:	6a 2f                	push   $0x2f
  801672:	68 df 34 80 00       	push   $0x8034df
  801677:	e8 ad 13 00 00       	call   802a29 <_panic>
  80167c:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801682:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801685:	89 50 02             	mov    %edx,0x2(%eax)
  801688:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80168b:	8b 40 02             	mov    0x2(%eax),%eax
  80168e:	85 c0                	test   %eax,%eax
  801690:	74 0d                	je     80169f <create_buddy_space+0xa0>
  801692:	a1 10 41 80 00       	mov    0x804110,%eax
  801697:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80169a:	89 50 06             	mov    %edx,0x6(%eax)
  80169d:	eb 08                	jmp    8016a7 <create_buddy_space+0xa8>
  80169f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016a2:	a3 14 41 80 00       	mov    %eax,0x804114
  8016a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016aa:	a3 10 41 80 00       	mov    %eax,0x804110
  8016af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016b2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8016b9:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8016be:	40                   	inc    %eax
  8016bf:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  8016c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016c7:	c9                   	leave  
  8016c8:	c3                   	ret    

008016c9 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8016c9:	55                   	push   %ebp
  8016ca:	89 e5                	mov    %esp,%ebp
  8016cc:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  8016cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  8016d5:	a1 20 41 80 00       	mov    0x804120,%eax
  8016da:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8016dd:	72 16                	jb     8016f5 <delete_buddy_space+0x2c>
  8016df:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8016e4:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8016e7:	73 0c                	jae    8016f5 <delete_buddy_space+0x2c>
  8016e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016ec:	25 ff 0f 00 00       	and    $0xfff,%eax
  8016f1:	85 c0                	test   %eax,%eax
  8016f3:	74 14                	je     801709 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  8016f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8016f8:	68 ec 34 80 00       	push   $0x8034ec
  8016fd:	6a 3e                	push   $0x3e
  8016ff:	68 df 34 80 00       	push   $0x8034df
  801704:	e8 20 13 00 00       	call   802a29 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801709:	a1 20 41 80 00       	mov    0x804120,%eax
  80170e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801711:	29 c2                	sub    %eax,%edx
  801713:	89 d0                	mov    %edx,%eax
  801715:	c1 e8 0c             	shr    $0xc,%eax
  801718:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  80171b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80171e:	01 c0                	add    %eax,%eax
  801720:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801727:	c1 e8 1c             	shr    $0x1c,%eax
  80172a:	83 f8 02             	cmp    $0x2,%eax
  80172d:	74 14                	je     801743 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  80172f:	ff 75 f4             	pushl  -0xc(%ebp)
  801732:	68 18 35 80 00       	push   $0x803518
  801737:	6a 41                	push   $0x41
  801739:	68 df 34 80 00       	push   $0x8034df
  80173e:	e8 e6 12 00 00       	call   802a29 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801743:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801746:	01 c0                	add    %eax,%eax
  801748:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  80174f:	01 00 00 10 
		free(va);
  801753:	83 ec 0c             	sub    $0xc,%esp
  801756:	ff 75 08             	pushl  0x8(%ebp)
  801759:	e8 8e 02 00 00       	call   8019ec <free>
  80175e:	83 c4 10             	add    $0x10,%esp
}
  801761:	90                   	nop
  801762:	c9                   	leave  
  801763:	c3                   	ret    

00801764 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801764:	55                   	push   %ebp
  801765:	89 e5                	mov    %esp,%ebp
  801767:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80176a:	e8 51 fe ff ff       	call   8015c0 <uheap_init>
	if (size == 0) return NULL ;
  80176f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801773:	75 0a                	jne    80177f <malloc+0x1b>
  801775:	b8 00 00 00 00       	mov    $0x0,%eax
  80177a:	e9 6b 02 00 00       	jmp    8019ea <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  80177f:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801786:	77 13                	ja     80179b <malloc+0x37>
			return alloc_block(size);
  801788:	83 ec 0c             	sub    $0xc,%esp
  80178b:	ff 75 08             	pushl  0x8(%ebp)
  80178e:	e8 e4 0b 00 00       	call   802377 <alloc_block>
  801793:	83 c4 10             	add    $0x10,%esp
  801796:	e9 4f 02 00 00       	jmp    8019ea <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  80179b:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8017a2:	76 0a                	jbe    8017ae <malloc+0x4a>
			return NULL;
  8017a4:	b8 00 00 00 00       	mov    $0x0,%eax
  8017a9:	e9 3c 02 00 00       	jmp    8019ea <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8017ae:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8017b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8017b8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017bb:	01 d0                	add    %edx,%eax
  8017bd:	48                   	dec    %eax
  8017be:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8017c1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8017c4:	ba 00 00 00 00       	mov    $0x0,%edx
  8017c9:	f7 75 d4             	divl   -0x2c(%ebp)
  8017cc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8017cf:	29 d0                	sub    %edx,%eax
  8017d1:	c1 e8 0c             	shr    $0xc,%eax
  8017d4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8017d7:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  8017de:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8017e1:	01 c0                	add    %eax,%eax
  8017e3:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  8017e6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8017e9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017f3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  8017fa:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801801:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801808:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80180f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801816:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  80181d:	eb 64                	jmp    801883 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80181f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801822:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801827:	01 c0                	add    %eax,%eax
  801829:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801830:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801835:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801838:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80183b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80183e:	75 0e                	jne    80184e <malloc+0xea>
			{
				exLink = cur;
  801840:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801843:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801846:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801849:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  80184c:	eb 3b                	jmp    801889 <malloc+0x125>
			}
			if (len > wLen)
  80184e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801851:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801854:	76 12                	jbe    801868 <malloc+0x104>
			{
				wLen = len;
  801856:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801859:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  80185c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801862:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801865:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801868:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  80186e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801871:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801876:	01 c0                	add    %eax,%eax
  801878:	40                   	inc    %eax
  801879:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801880:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  801883:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801887:	75 96                	jne    80181f <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801889:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80188d:	74 4f                	je     8018de <malloc+0x17a>
		{
			idx = exLink - 1;
  80188f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801892:	48                   	dec    %eax
  801893:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  801896:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80189a:	75 1c                	jne    8018b8 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  80189c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80189f:	01 c0                	add    %eax,%eax
  8018a1:	40                   	inc    %eax
  8018a2:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8018a9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8018ac:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8018b3:	e9 e2 00 00 00       	jmp    80199a <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  8018b8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018bb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8018c0:	01 c0                	add    %eax,%eax
  8018c2:	8d 50 01             	lea    0x1(%eax),%edx
  8018c5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018c8:	01 c0                	add    %eax,%eax
  8018ca:	40                   	inc    %eax
  8018cb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018d2:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  8018d9:	e9 bc 00 00 00       	jmp    80199a <malloc+0x236>
		}
		else if (wLen > need)
  8018de:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018e1:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8018e4:	76 77                	jbe    80195d <malloc+0x1f9>
		{
			idx = wLink - 1;
  8018e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018e9:	48                   	dec    %eax
  8018ea:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  8018ed:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8018f0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018f3:	01 d0                	add    %edx,%eax
  8018f5:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  8018f8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8018fb:	01 c0                	add    %eax,%eax
  8018fd:	89 c2                	mov    %eax,%edx
  8018ff:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801902:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801905:	0d 00 00 00 30       	or     $0x30000000,%eax
  80190a:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801911:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801914:	01 c0                	add    %eax,%eax
  801916:	8d 50 01             	lea    0x1(%eax),%edx
  801919:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80191c:	01 c0                	add    %eax,%eax
  80191e:	40                   	inc    %eax
  80191f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801926:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  80192d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801931:	75 12                	jne    801945 <malloc+0x1e1>
				__uhm[head] = r + 1;
  801933:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801936:	8d 50 01             	lea    0x1(%eax),%edx
  801939:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80193c:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801943:	eb 55                	jmp    80199a <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801945:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801948:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80194d:	01 c0                	add    %eax,%eax
  80194f:	40                   	inc    %eax
  801950:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801953:	42                   	inc    %edx
  801954:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80195b:	eb 3d                	jmp    80199a <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  80195d:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801963:	a1 20 41 80 00       	mov    0x804120,%eax
  801968:	29 c2                	sub    %eax,%edx
  80196a:	89 d0                	mov    %edx,%eax
  80196c:	c1 e8 0c             	shr    $0xc,%eax
  80196f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801972:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801975:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801978:	01 d0                	add    %edx,%eax
  80197a:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80197d:	76 07                	jbe    801986 <malloc+0x222>
				return NULL;
  80197f:	b8 00 00 00 00       	mov    $0x0,%eax
  801984:	eb 64                	jmp    8019ea <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  801986:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801989:	c1 e0 0c             	shl    $0xc,%eax
  80198c:	89 c2                	mov    %eax,%edx
  80198e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801993:	01 d0                	add    %edx,%eax
  801995:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  80199a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80199d:	01 c0                	add    %eax,%eax
  80199f:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8019a2:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  8019a8:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  8019af:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019b2:	01 c0                	add    %eax,%eax
  8019b4:	40                   	inc    %eax
  8019b5:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8019bc:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  8019c0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019c3:	c1 e0 0c             	shl    $0xc,%eax
  8019c6:	89 c2                	mov    %eax,%edx
  8019c8:	a1 20 41 80 00       	mov    0x804120,%eax
  8019cd:	01 d0                	add    %edx,%eax
  8019cf:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  8019d2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019d5:	c1 e0 0c             	shl    $0xc,%eax
  8019d8:	83 ec 08             	sub    $0x8,%esp
  8019db:	50                   	push   %eax
  8019dc:	ff 75 b8             	pushl  -0x48(%ebp)
  8019df:	e8 bc 08 00 00       	call   8022a0 <sys_allocate_user_mem>
  8019e4:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  8019e7:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8019ea:	c9                   	leave  
  8019eb:	c3                   	ret    

008019ec <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019ec:	55                   	push   %ebp
  8019ed:	89 e5                	mov    %esp,%ebp
  8019ef:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  8019f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  8019f8:	a1 20 41 80 00       	mov    0x804120,%eax
  8019fd:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801a00:	72 0a                	jb     801a0c <free+0x20>
  801a02:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a07:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801a0a:	72 17                	jb     801a23 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801a0c:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a0f:	68 4c 35 80 00       	push   $0x80354c
  801a14:	68 a8 00 00 00       	push   $0xa8
  801a19:	68 df 34 80 00       	push   $0x8034df
  801a1e:	e8 06 10 00 00       	call   802a29 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801a23:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a26:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801a29:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a2c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801a31:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801a34:	a1 20 41 80 00       	mov    0x804120,%eax
  801a39:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801a3c:	29 c2                	sub    %eax,%edx
  801a3e:	89 d0                	mov    %edx,%eax
  801a40:	c1 e8 0c             	shr    $0xc,%eax
  801a43:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801a46:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a49:	01 c0                	add    %eax,%eax
  801a4b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a52:	c1 e8 1c             	shr    $0x1c,%eax
  801a55:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  801a58:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801a5c:	75 1b                	jne    801a79 <free+0x8d>
  801a5e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a61:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a64:	74 13                	je     801a79 <free+0x8d>
		{
			free_block(virtual_address);
  801a66:	83 ec 0c             	sub    $0xc,%esp
  801a69:	ff 75 08             	pushl  0x8(%ebp)
  801a6c:	e8 d5 0b 00 00       	call   802646 <free_block>
  801a71:	83 c4 10             	add    $0x10,%esp
			return;
  801a74:	e9 58 02 00 00       	jmp    801cd1 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801a79:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801a7d:	75 08                	jne    801a87 <free+0x9b>
  801a7f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a82:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a85:	74 17                	je     801a9e <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801a87:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a8a:	68 4c 35 80 00       	push   $0x80354c
  801a8f:	68 b4 00 00 00       	push   $0xb4
  801a94:	68 df 34 80 00       	push   $0x8034df
  801a99:	e8 8b 0f 00 00       	call   802a29 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801a9e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801aa1:	01 c0                	add    %eax,%eax
  801aa3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801aaa:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801aaf:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  801ab2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801ab5:	c1 e0 0c             	shl    $0xc,%eax
  801ab8:	83 ec 08             	sub    $0x8,%esp
  801abb:	50                   	push   %eax
  801abc:	ff 75 d4             	pushl  -0x2c(%ebp)
  801abf:	e8 c0 07 00 00       	call   802284 <sys_free_user_mem>
  801ac4:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801ac7:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801ace:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801ad1:	01 c0                	add    %eax,%eax
  801ad3:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801ad6:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801adc:	a1 20 41 80 00       	mov    0x804120,%eax
  801ae1:	29 c2                	sub    %eax,%edx
  801ae3:	89 d0                	mov    %edx,%eax
  801ae5:	c1 e8 0c             	shr    $0xc,%eax
  801ae8:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801aeb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801af2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801af9:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801afc:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b03:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801b06:	eb 21                	jmp    801b29 <free+0x13d>
		{
			pp = prv;
  801b08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801b0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b11:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801b14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b17:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b1c:	01 c0                	add    %eax,%eax
  801b1e:	40                   	inc    %eax
  801b1f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b26:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801b29:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b2d:	74 09                	je     801b38 <free+0x14c>
  801b2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b32:	48                   	dec    %eax
  801b33:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b36:	72 d0                	jb     801b08 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801b38:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b3b:	01 c0                	add    %eax,%eax
  801b3d:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b44:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801b48:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b4b:	01 c0                	add    %eax,%eax
  801b4d:	40                   	inc    %eax
  801b4e:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b55:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801b59:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b5c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801b5f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b62:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801b65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b68:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801b6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b6e:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801b71:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b75:	74 6b                	je     801be2 <free+0x1f6>
  801b77:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b7a:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801b7d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801b80:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b83:	01 d0                	add    %edx,%eax
  801b85:	39 c1                	cmp    %eax,%ecx
  801b87:	75 59                	jne    801be2 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801b89:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b8c:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b91:	01 c0                	add    %eax,%eax
  801b93:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b9a:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b9f:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801ba2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ba5:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801baa:	01 c0                	add    %eax,%eax
  801bac:	40                   	inc    %eax
  801bad:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bb4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801bb7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bba:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bbf:	01 c0                	add    %eax,%eax
  801bc1:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bc8:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801bcc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bcf:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bd4:	01 c0                	add    %eax,%eax
  801bd6:	40                   	inc    %eax
  801bd7:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bde:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801be2:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801be6:	74 44                	je     801c2c <free+0x240>
  801be8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801beb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bf0:	01 c0                	add    %eax,%eax
  801bf2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bf9:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801bfe:	89 c2                	mov    %eax,%edx
  801c00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c03:	01 d0                	add    %edx,%eax
  801c05:	48                   	dec    %eax
  801c06:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801c09:	75 21                	jne    801c2c <free+0x240>
		{
			start = prv - 1;
  801c0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c0e:	48                   	dec    %eax
  801c0f:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801c12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c15:	01 c0                	add    %eax,%eax
  801c17:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c1e:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801c23:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801c26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c29:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801c2c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c2f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c32:	01 d0                	add    %edx,%eax
  801c34:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801c37:	75 3e                	jne    801c77 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801c39:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c3c:	01 c0                	add    %eax,%eax
  801c3e:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c45:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801c49:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c4c:	01 c0                	add    %eax,%eax
  801c4e:	40                   	inc    %eax
  801c4f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c56:	00 00 00 00 
			link = 0;
  801c5a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801c61:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c64:	c1 e0 0c             	shl    $0xc,%eax
  801c67:	89 c2                	mov    %eax,%edx
  801c69:	a1 20 41 80 00       	mov    0x804120,%eax
  801c6e:	01 d0                	add    %edx,%eax
  801c70:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801c75:	eb 2e                	jmp    801ca5 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801c77:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c7a:	01 c0                	add    %eax,%eax
  801c7c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c7f:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801c85:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801c8c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c8f:	01 c0                	add    %eax,%eax
  801c91:	8d 50 01             	lea    0x1(%eax),%edx
  801c94:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c97:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801c9e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ca1:	40                   	inc    %eax
  801ca2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801ca5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801ca9:	75 0f                	jne    801cba <free+0x2ce>
			__uhm[head] = link;
  801cab:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801cae:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801cb1:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801cb8:	eb 17                	jmp    801cd1 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801cba:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cbd:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801cc2:	01 c0                	add    %eax,%eax
  801cc4:	8d 50 01             	lea    0x1(%eax),%edx
  801cc7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cca:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801cd1:	c9                   	leave  
  801cd2:	c3                   	ret    

00801cd3 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801cd3:	55                   	push   %ebp
  801cd4:	89 e5                	mov    %esp,%ebp
  801cd6:	83 ec 18             	sub    $0x18,%esp
  801cd9:	8b 45 10             	mov    0x10(%ebp),%eax
  801cdc:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cdf:	e8 dc f8 ff ff       	call   8015c0 <uheap_init>
	if (size == 0) return NULL ;
  801ce4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801ce8:	75 07                	jne    801cf1 <smalloc+0x1e>
  801cea:	b8 00 00 00 00       	mov    $0x0,%eax
  801cef:	eb 17                	jmp    801d08 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801cf1:	83 ec 04             	sub    $0x4,%esp
  801cf4:	68 70 35 80 00       	push   $0x803570
  801cf9:	68 fa 00 00 00       	push   $0xfa
  801cfe:	68 df 34 80 00       	push   $0x8034df
  801d03:	e8 21 0d 00 00       	call   802a29 <_panic>
}
  801d08:	c9                   	leave  
  801d09:	c3                   	ret    

00801d0a <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d0a:	55                   	push   %ebp
  801d0b:	89 e5                	mov    %esp,%ebp
  801d0d:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d10:	e8 ab f8 ff ff       	call   8015c0 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801d15:	83 ec 04             	sub    $0x4,%esp
  801d18:	68 98 35 80 00       	push   $0x803598
  801d1d:	68 0a 01 00 00       	push   $0x10a
  801d22:	68 df 34 80 00       	push   $0x8034df
  801d27:	e8 fd 0c 00 00       	call   802a29 <_panic>

00801d2c <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d2c:	55                   	push   %ebp
  801d2d:	89 e5                	mov    %esp,%ebp
  801d2f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d32:	83 ec 04             	sub    $0x4,%esp
  801d35:	68 bc 35 80 00       	push   $0x8035bc
  801d3a:	68 19 01 00 00       	push   $0x119
  801d3f:	68 df 34 80 00       	push   $0x8034df
  801d44:	e8 e0 0c 00 00       	call   802a29 <_panic>

00801d49 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d49:	55                   	push   %ebp
  801d4a:	89 e5                	mov    %esp,%ebp
  801d4c:	57                   	push   %edi
  801d4d:	56                   	push   %esi
  801d4e:	53                   	push   %ebx
  801d4f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d52:	8b 45 08             	mov    0x8(%ebp),%eax
  801d55:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d58:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d5b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d5e:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d61:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d64:	cd 30                	int    $0x30
  801d66:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d69:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d6c:	83 c4 10             	add    $0x10,%esp
  801d6f:	5b                   	pop    %ebx
  801d70:	5e                   	pop    %esi
  801d71:	5f                   	pop    %edi
  801d72:	5d                   	pop    %ebp
  801d73:	c3                   	ret    

00801d74 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d74:	55                   	push   %ebp
  801d75:	89 e5                	mov    %esp,%ebp
  801d77:	83 ec 04             	sub    $0x4,%esp
  801d7a:	8b 45 10             	mov    0x10(%ebp),%eax
  801d7d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d80:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d83:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d87:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8a:	6a 00                	push   $0x0
  801d8c:	51                   	push   %ecx
  801d8d:	52                   	push   %edx
  801d8e:	ff 75 0c             	pushl  0xc(%ebp)
  801d91:	50                   	push   %eax
  801d92:	6a 00                	push   $0x0
  801d94:	e8 b0 ff ff ff       	call   801d49 <syscall>
  801d99:	83 c4 18             	add    $0x18,%esp
}
  801d9c:	90                   	nop
  801d9d:	c9                   	leave  
  801d9e:	c3                   	ret    

00801d9f <sys_cgetc>:

int
sys_cgetc(void)
{
  801d9f:	55                   	push   %ebp
  801da0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801da2:	6a 00                	push   $0x0
  801da4:	6a 00                	push   $0x0
  801da6:	6a 00                	push   $0x0
  801da8:	6a 00                	push   $0x0
  801daa:	6a 00                	push   $0x0
  801dac:	6a 02                	push   $0x2
  801dae:	e8 96 ff ff ff       	call   801d49 <syscall>
  801db3:	83 c4 18             	add    $0x18,%esp
}
  801db6:	c9                   	leave  
  801db7:	c3                   	ret    

00801db8 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801db8:	55                   	push   %ebp
  801db9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801dbb:	6a 00                	push   $0x0
  801dbd:	6a 00                	push   $0x0
  801dbf:	6a 00                	push   $0x0
  801dc1:	6a 00                	push   $0x0
  801dc3:	6a 00                	push   $0x0
  801dc5:	6a 03                	push   $0x3
  801dc7:	e8 7d ff ff ff       	call   801d49 <syscall>
  801dcc:	83 c4 18             	add    $0x18,%esp
}
  801dcf:	90                   	nop
  801dd0:	c9                   	leave  
  801dd1:	c3                   	ret    

00801dd2 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801dd2:	55                   	push   %ebp
  801dd3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 00                	push   $0x0
  801ddb:	6a 00                	push   $0x0
  801ddd:	6a 00                	push   $0x0
  801ddf:	6a 04                	push   $0x4
  801de1:	e8 63 ff ff ff       	call   801d49 <syscall>
  801de6:	83 c4 18             	add    $0x18,%esp
}
  801de9:	90                   	nop
  801dea:	c9                   	leave  
  801deb:	c3                   	ret    

00801dec <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801dec:	55                   	push   %ebp
  801ded:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801def:	8b 55 0c             	mov    0xc(%ebp),%edx
  801df2:	8b 45 08             	mov    0x8(%ebp),%eax
  801df5:	6a 00                	push   $0x0
  801df7:	6a 00                	push   $0x0
  801df9:	6a 00                	push   $0x0
  801dfb:	52                   	push   %edx
  801dfc:	50                   	push   %eax
  801dfd:	6a 08                	push   $0x8
  801dff:	e8 45 ff ff ff       	call   801d49 <syscall>
  801e04:	83 c4 18             	add    $0x18,%esp
}
  801e07:	c9                   	leave  
  801e08:	c3                   	ret    

00801e09 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e09:	55                   	push   %ebp
  801e0a:	89 e5                	mov    %esp,%ebp
  801e0c:	56                   	push   %esi
  801e0d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e0e:	8b 75 18             	mov    0x18(%ebp),%esi
  801e11:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e14:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e17:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1d:	56                   	push   %esi
  801e1e:	53                   	push   %ebx
  801e1f:	51                   	push   %ecx
  801e20:	52                   	push   %edx
  801e21:	50                   	push   %eax
  801e22:	6a 09                	push   $0x9
  801e24:	e8 20 ff ff ff       	call   801d49 <syscall>
  801e29:	83 c4 18             	add    $0x18,%esp
}
  801e2c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e2f:	5b                   	pop    %ebx
  801e30:	5e                   	pop    %esi
  801e31:	5d                   	pop    %ebp
  801e32:	c3                   	ret    

00801e33 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e33:	55                   	push   %ebp
  801e34:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e36:	6a 00                	push   $0x0
  801e38:	6a 00                	push   $0x0
  801e3a:	6a 00                	push   $0x0
  801e3c:	6a 00                	push   $0x0
  801e3e:	ff 75 08             	pushl  0x8(%ebp)
  801e41:	6a 0a                	push   $0xa
  801e43:	e8 01 ff ff ff       	call   801d49 <syscall>
  801e48:	83 c4 18             	add    $0x18,%esp
}
  801e4b:	c9                   	leave  
  801e4c:	c3                   	ret    

00801e4d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e4d:	55                   	push   %ebp
  801e4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	ff 75 0c             	pushl  0xc(%ebp)
  801e59:	ff 75 08             	pushl  0x8(%ebp)
  801e5c:	6a 0b                	push   $0xb
  801e5e:	e8 e6 fe ff ff       	call   801d49 <syscall>
  801e63:	83 c4 18             	add    $0x18,%esp
}
  801e66:	c9                   	leave  
  801e67:	c3                   	ret    

00801e68 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e68:	55                   	push   %ebp
  801e69:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	6a 00                	push   $0x0
  801e73:	6a 00                	push   $0x0
  801e75:	6a 0c                	push   $0xc
  801e77:	e8 cd fe ff ff       	call   801d49 <syscall>
  801e7c:	83 c4 18             	add    $0x18,%esp
}
  801e7f:	c9                   	leave  
  801e80:	c3                   	ret    

00801e81 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e81:	55                   	push   %ebp
  801e82:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 00                	push   $0x0
  801e8c:	6a 00                	push   $0x0
  801e8e:	6a 0d                	push   $0xd
  801e90:	e8 b4 fe ff ff       	call   801d49 <syscall>
  801e95:	83 c4 18             	add    $0x18,%esp
}
  801e98:	c9                   	leave  
  801e99:	c3                   	ret    

00801e9a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801e9a:	55                   	push   %ebp
  801e9b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801e9d:	6a 00                	push   $0x0
  801e9f:	6a 00                	push   $0x0
  801ea1:	6a 00                	push   $0x0
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 0e                	push   $0xe
  801ea9:	e8 9b fe ff ff       	call   801d49 <syscall>
  801eae:	83 c4 18             	add    $0x18,%esp
}
  801eb1:	c9                   	leave  
  801eb2:	c3                   	ret    

00801eb3 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801eb3:	55                   	push   %ebp
  801eb4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801eb6:	6a 00                	push   $0x0
  801eb8:	6a 00                	push   $0x0
  801eba:	6a 00                	push   $0x0
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 00                	push   $0x0
  801ec0:	6a 0f                	push   $0xf
  801ec2:	e8 82 fe ff ff       	call   801d49 <syscall>
  801ec7:	83 c4 18             	add    $0x18,%esp
}
  801eca:	c9                   	leave  
  801ecb:	c3                   	ret    

00801ecc <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ecc:	55                   	push   %ebp
  801ecd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801ecf:	6a 00                	push   $0x0
  801ed1:	6a 00                	push   $0x0
  801ed3:	6a 00                	push   $0x0
  801ed5:	6a 00                	push   $0x0
  801ed7:	ff 75 08             	pushl  0x8(%ebp)
  801eda:	6a 10                	push   $0x10
  801edc:	e8 68 fe ff ff       	call   801d49 <syscall>
  801ee1:	83 c4 18             	add    $0x18,%esp
}
  801ee4:	c9                   	leave  
  801ee5:	c3                   	ret    

00801ee6 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801ee6:	55                   	push   %ebp
  801ee7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 00                	push   $0x0
  801ef3:	6a 11                	push   $0x11
  801ef5:	e8 4f fe ff ff       	call   801d49 <syscall>
  801efa:	83 c4 18             	add    $0x18,%esp
}
  801efd:	90                   	nop
  801efe:	c9                   	leave  
  801eff:	c3                   	ret    

00801f00 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f00:	55                   	push   %ebp
  801f01:	89 e5                	mov    %esp,%ebp
  801f03:	83 ec 04             	sub    $0x4,%esp
  801f06:	8b 45 08             	mov    0x8(%ebp),%eax
  801f09:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f0c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f10:	6a 00                	push   $0x0
  801f12:	6a 00                	push   $0x0
  801f14:	6a 00                	push   $0x0
  801f16:	6a 00                	push   $0x0
  801f18:	50                   	push   %eax
  801f19:	6a 01                	push   $0x1
  801f1b:	e8 29 fe ff ff       	call   801d49 <syscall>
  801f20:	83 c4 18             	add    $0x18,%esp
}
  801f23:	90                   	nop
  801f24:	c9                   	leave  
  801f25:	c3                   	ret    

00801f26 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f26:	55                   	push   %ebp
  801f27:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 00                	push   $0x0
  801f2f:	6a 00                	push   $0x0
  801f31:	6a 00                	push   $0x0
  801f33:	6a 14                	push   $0x14
  801f35:	e8 0f fe ff ff       	call   801d49 <syscall>
  801f3a:	83 c4 18             	add    $0x18,%esp
}
  801f3d:	90                   	nop
  801f3e:	c9                   	leave  
  801f3f:	c3                   	ret    

00801f40 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f40:	55                   	push   %ebp
  801f41:	89 e5                	mov    %esp,%ebp
  801f43:	83 ec 04             	sub    $0x4,%esp
  801f46:	8b 45 10             	mov    0x10(%ebp),%eax
  801f49:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f4c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f4f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f53:	8b 45 08             	mov    0x8(%ebp),%eax
  801f56:	6a 00                	push   $0x0
  801f58:	51                   	push   %ecx
  801f59:	52                   	push   %edx
  801f5a:	ff 75 0c             	pushl  0xc(%ebp)
  801f5d:	50                   	push   %eax
  801f5e:	6a 15                	push   $0x15
  801f60:	e8 e4 fd ff ff       	call   801d49 <syscall>
  801f65:	83 c4 18             	add    $0x18,%esp
}
  801f68:	c9                   	leave  
  801f69:	c3                   	ret    

00801f6a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f6a:	55                   	push   %ebp
  801f6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f6d:	8b 55 10             	mov    0x10(%ebp),%edx
  801f70:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	52                   	push   %edx
  801f78:	50                   	push   %eax
  801f79:	ff 75 08             	pushl  0x8(%ebp)
  801f7c:	6a 16                	push   $0x16
  801f7e:	e8 c6 fd ff ff       	call   801d49 <syscall>
  801f83:	83 c4 18             	add    $0x18,%esp
}
  801f86:	c9                   	leave  
  801f87:	c3                   	ret    

00801f88 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f88:	55                   	push   %ebp
  801f89:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f91:	6a 00                	push   $0x0
  801f93:	6a 00                	push   $0x0
  801f95:	6a 00                	push   $0x0
  801f97:	52                   	push   %edx
  801f98:	50                   	push   %eax
  801f99:	6a 17                	push   $0x17
  801f9b:	e8 a9 fd ff ff       	call   801d49 <syscall>
  801fa0:	83 c4 18             	add    $0x18,%esp
}
  801fa3:	c9                   	leave  
  801fa4:	c3                   	ret    

00801fa5 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fa5:	55                   	push   %ebp
  801fa6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fa8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fab:	8b 45 08             	mov    0x8(%ebp),%eax
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	52                   	push   %edx
  801fb5:	50                   	push   %eax
  801fb6:	6a 18                	push   $0x18
  801fb8:	e8 8c fd ff ff       	call   801d49 <syscall>
  801fbd:	83 c4 18             	add    $0x18,%esp
}
  801fc0:	c9                   	leave  
  801fc1:	c3                   	ret    

00801fc2 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fc2:	55                   	push   %ebp
  801fc3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801fc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc8:	6a 00                	push   $0x0
  801fca:	ff 75 14             	pushl  0x14(%ebp)
  801fcd:	ff 75 10             	pushl  0x10(%ebp)
  801fd0:	ff 75 0c             	pushl  0xc(%ebp)
  801fd3:	50                   	push   %eax
  801fd4:	6a 19                	push   $0x19
  801fd6:	e8 6e fd ff ff       	call   801d49 <syscall>
  801fdb:	83 c4 18             	add    $0x18,%esp
}
  801fde:	c9                   	leave  
  801fdf:	c3                   	ret    

00801fe0 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801fe0:	55                   	push   %ebp
  801fe1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 00                	push   $0x0
  801fea:	6a 00                	push   $0x0
  801fec:	6a 00                	push   $0x0
  801fee:	50                   	push   %eax
  801fef:	6a 1a                	push   $0x1a
  801ff1:	e8 53 fd ff ff       	call   801d49 <syscall>
  801ff6:	83 c4 18             	add    $0x18,%esp
}
  801ff9:	90                   	nop
  801ffa:	c9                   	leave  
  801ffb:	c3                   	ret    

00801ffc <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801ffc:	55                   	push   %ebp
  801ffd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801fff:	8b 45 08             	mov    0x8(%ebp),%eax
  802002:	6a 00                	push   $0x0
  802004:	6a 00                	push   $0x0
  802006:	6a 00                	push   $0x0
  802008:	6a 00                	push   $0x0
  80200a:	50                   	push   %eax
  80200b:	6a 1b                	push   $0x1b
  80200d:	e8 37 fd ff ff       	call   801d49 <syscall>
  802012:	83 c4 18             	add    $0x18,%esp
}
  802015:	c9                   	leave  
  802016:	c3                   	ret    

00802017 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802017:	55                   	push   %ebp
  802018:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	6a 05                	push   $0x5
  802026:	e8 1e fd ff ff       	call   801d49 <syscall>
  80202b:	83 c4 18             	add    $0x18,%esp
}
  80202e:	c9                   	leave  
  80202f:	c3                   	ret    

00802030 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802030:	55                   	push   %ebp
  802031:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 00                	push   $0x0
  80203d:	6a 06                	push   $0x6
  80203f:	e8 05 fd ff ff       	call   801d49 <syscall>
  802044:	83 c4 18             	add    $0x18,%esp
}
  802047:	c9                   	leave  
  802048:	c3                   	ret    

00802049 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802049:	55                   	push   %ebp
  80204a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80204c:	6a 00                	push   $0x0
  80204e:	6a 00                	push   $0x0
  802050:	6a 00                	push   $0x0
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 07                	push   $0x7
  802058:	e8 ec fc ff ff       	call   801d49 <syscall>
  80205d:	83 c4 18             	add    $0x18,%esp
}
  802060:	c9                   	leave  
  802061:	c3                   	ret    

00802062 <sys_exit_env>:


void sys_exit_env(void)
{
  802062:	55                   	push   %ebp
  802063:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802065:	6a 00                	push   $0x0
  802067:	6a 00                	push   $0x0
  802069:	6a 00                	push   $0x0
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	6a 1c                	push   $0x1c
  802071:	e8 d3 fc ff ff       	call   801d49 <syscall>
  802076:	83 c4 18             	add    $0x18,%esp
}
  802079:	90                   	nop
  80207a:	c9                   	leave  
  80207b:	c3                   	ret    

0080207c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80207c:	55                   	push   %ebp
  80207d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	ff 75 10             	pushl  0x10(%ebp)
  802086:	ff 75 0c             	pushl  0xc(%ebp)
  802089:	ff 75 08             	pushl  0x8(%ebp)
  80208c:	6a 13                	push   $0x13
  80208e:	e8 b6 fc ff ff       	call   801d49 <syscall>
  802093:	83 c4 18             	add    $0x18,%esp
	return ;
  802096:	90                   	nop
}
  802097:	c9                   	leave  
  802098:	c3                   	ret    

00802099 <sys_rcr2>:
uint32 sys_rcr2()
{
  802099:	55                   	push   %ebp
  80209a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80209c:	6a 00                	push   $0x0
  80209e:	6a 00                	push   $0x0
  8020a0:	6a 00                	push   $0x0
  8020a2:	6a 00                	push   $0x0
  8020a4:	6a 00                	push   $0x0
  8020a6:	6a 1e                	push   $0x1e
  8020a8:	e8 9c fc ff ff       	call   801d49 <syscall>
  8020ad:	83 c4 18             	add    $0x18,%esp
}
  8020b0:	c9                   	leave  
  8020b1:	c3                   	ret    

008020b2 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020b2:	55                   	push   %ebp
  8020b3:	89 e5                	mov    %esp,%ebp
  8020b5:	83 ec 04             	sub    $0x4,%esp
  8020b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8020bb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020be:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020c2:	6a 00                	push   $0x0
  8020c4:	6a 00                	push   $0x0
  8020c6:	6a 00                	push   $0x0
  8020c8:	6a 00                	push   $0x0
  8020ca:	50                   	push   %eax
  8020cb:	6a 1f                	push   $0x1f
  8020cd:	e8 77 fc ff ff       	call   801d49 <syscall>
  8020d2:	83 c4 18             	add    $0x18,%esp
	return ;
  8020d5:	90                   	nop
}
  8020d6:	c9                   	leave  
  8020d7:	c3                   	ret    

008020d8 <rsttst>:
void rsttst()
{
  8020d8:	55                   	push   %ebp
  8020d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020db:	6a 00                	push   $0x0
  8020dd:	6a 00                	push   $0x0
  8020df:	6a 00                	push   $0x0
  8020e1:	6a 00                	push   $0x0
  8020e3:	6a 00                	push   $0x0
  8020e5:	6a 21                	push   $0x21
  8020e7:	e8 5d fc ff ff       	call   801d49 <syscall>
  8020ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ef:	90                   	nop
}
  8020f0:	c9                   	leave  
  8020f1:	c3                   	ret    

008020f2 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8020f2:	55                   	push   %ebp
  8020f3:	89 e5                	mov    %esp,%ebp
  8020f5:	83 ec 04             	sub    $0x4,%esp
  8020f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8020fb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8020fe:	8b 55 18             	mov    0x18(%ebp),%edx
  802101:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802105:	52                   	push   %edx
  802106:	50                   	push   %eax
  802107:	ff 75 10             	pushl  0x10(%ebp)
  80210a:	ff 75 0c             	pushl  0xc(%ebp)
  80210d:	ff 75 08             	pushl  0x8(%ebp)
  802110:	6a 20                	push   $0x20
  802112:	e8 32 fc ff ff       	call   801d49 <syscall>
  802117:	83 c4 18             	add    $0x18,%esp
	return ;
  80211a:	90                   	nop
}
  80211b:	c9                   	leave  
  80211c:	c3                   	ret    

0080211d <chktst>:
void chktst(uint32 n)
{
  80211d:	55                   	push   %ebp
  80211e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802120:	6a 00                	push   $0x0
  802122:	6a 00                	push   $0x0
  802124:	6a 00                	push   $0x0
  802126:	6a 00                	push   $0x0
  802128:	ff 75 08             	pushl  0x8(%ebp)
  80212b:	6a 22                	push   $0x22
  80212d:	e8 17 fc ff ff       	call   801d49 <syscall>
  802132:	83 c4 18             	add    $0x18,%esp
	return ;
  802135:	90                   	nop
}
  802136:	c9                   	leave  
  802137:	c3                   	ret    

00802138 <inctst>:

void inctst()
{
  802138:	55                   	push   %ebp
  802139:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80213b:	6a 00                	push   $0x0
  80213d:	6a 00                	push   $0x0
  80213f:	6a 00                	push   $0x0
  802141:	6a 00                	push   $0x0
  802143:	6a 00                	push   $0x0
  802145:	6a 23                	push   $0x23
  802147:	e8 fd fb ff ff       	call   801d49 <syscall>
  80214c:	83 c4 18             	add    $0x18,%esp
	return ;
  80214f:	90                   	nop
}
  802150:	c9                   	leave  
  802151:	c3                   	ret    

00802152 <gettst>:
uint32 gettst()
{
  802152:	55                   	push   %ebp
  802153:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	6a 00                	push   $0x0
  80215b:	6a 00                	push   $0x0
  80215d:	6a 00                	push   $0x0
  80215f:	6a 24                	push   $0x24
  802161:	e8 e3 fb ff ff       	call   801d49 <syscall>
  802166:	83 c4 18             	add    $0x18,%esp
}
  802169:	c9                   	leave  
  80216a:	c3                   	ret    

0080216b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80216b:	55                   	push   %ebp
  80216c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80216e:	6a 00                	push   $0x0
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	6a 25                	push   $0x25
  80217a:	e8 ca fb ff ff       	call   801d49 <syscall>
  80217f:	83 c4 18             	add    $0x18,%esp
  802182:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802187:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80218c:	c9                   	leave  
  80218d:	c3                   	ret    

0080218e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80218e:	55                   	push   %ebp
  80218f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802191:	8b 45 08             	mov    0x8(%ebp),%eax
  802194:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802199:	6a 00                	push   $0x0
  80219b:	6a 00                	push   $0x0
  80219d:	6a 00                	push   $0x0
  80219f:	6a 00                	push   $0x0
  8021a1:	ff 75 08             	pushl  0x8(%ebp)
  8021a4:	6a 26                	push   $0x26
  8021a6:	e8 9e fb ff ff       	call   801d49 <syscall>
  8021ab:	83 c4 18             	add    $0x18,%esp
	return ;
  8021ae:	90                   	nop
}
  8021af:	c9                   	leave  
  8021b0:	c3                   	ret    

008021b1 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021b1:	55                   	push   %ebp
  8021b2:	89 e5                	mov    %esp,%ebp
  8021b4:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021b5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021b8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021be:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c1:	6a 00                	push   $0x0
  8021c3:	53                   	push   %ebx
  8021c4:	51                   	push   %ecx
  8021c5:	52                   	push   %edx
  8021c6:	50                   	push   %eax
  8021c7:	6a 27                	push   $0x27
  8021c9:	e8 7b fb ff ff       	call   801d49 <syscall>
  8021ce:	83 c4 18             	add    $0x18,%esp
}
  8021d1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021d4:	c9                   	leave  
  8021d5:	c3                   	ret    

008021d6 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021d6:	55                   	push   %ebp
  8021d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8021df:	6a 00                	push   $0x0
  8021e1:	6a 00                	push   $0x0
  8021e3:	6a 00                	push   $0x0
  8021e5:	52                   	push   %edx
  8021e6:	50                   	push   %eax
  8021e7:	6a 28                	push   $0x28
  8021e9:	e8 5b fb ff ff       	call   801d49 <syscall>
  8021ee:	83 c4 18             	add    $0x18,%esp
}
  8021f1:	c9                   	leave  
  8021f2:	c3                   	ret    

008021f3 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8021f3:	55                   	push   %ebp
  8021f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8021f6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8021f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ff:	6a 00                	push   $0x0
  802201:	51                   	push   %ecx
  802202:	ff 75 10             	pushl  0x10(%ebp)
  802205:	52                   	push   %edx
  802206:	50                   	push   %eax
  802207:	6a 29                	push   $0x29
  802209:	e8 3b fb ff ff       	call   801d49 <syscall>
  80220e:	83 c4 18             	add    $0x18,%esp
}
  802211:	c9                   	leave  
  802212:	c3                   	ret    

00802213 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802213:	55                   	push   %ebp
  802214:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802216:	6a 00                	push   $0x0
  802218:	6a 00                	push   $0x0
  80221a:	ff 75 10             	pushl  0x10(%ebp)
  80221d:	ff 75 0c             	pushl  0xc(%ebp)
  802220:	ff 75 08             	pushl  0x8(%ebp)
  802223:	6a 12                	push   $0x12
  802225:	e8 1f fb ff ff       	call   801d49 <syscall>
  80222a:	83 c4 18             	add    $0x18,%esp
	return ;
  80222d:	90                   	nop
}
  80222e:	c9                   	leave  
  80222f:	c3                   	ret    

00802230 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802230:	55                   	push   %ebp
  802231:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802233:	8b 55 0c             	mov    0xc(%ebp),%edx
  802236:	8b 45 08             	mov    0x8(%ebp),%eax
  802239:	6a 00                	push   $0x0
  80223b:	6a 00                	push   $0x0
  80223d:	6a 00                	push   $0x0
  80223f:	52                   	push   %edx
  802240:	50                   	push   %eax
  802241:	6a 2a                	push   $0x2a
  802243:	e8 01 fb ff ff       	call   801d49 <syscall>
  802248:	83 c4 18             	add    $0x18,%esp
	return;
  80224b:	90                   	nop
}
  80224c:	c9                   	leave  
  80224d:	c3                   	ret    

0080224e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80224e:	55                   	push   %ebp
  80224f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802251:	6a 00                	push   $0x0
  802253:	6a 00                	push   $0x0
  802255:	6a 00                	push   $0x0
  802257:	6a 00                	push   $0x0
  802259:	6a 00                	push   $0x0
  80225b:	6a 2b                	push   $0x2b
  80225d:	e8 e7 fa ff ff       	call   801d49 <syscall>
  802262:	83 c4 18             	add    $0x18,%esp
}
  802265:	c9                   	leave  
  802266:	c3                   	ret    

00802267 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802267:	55                   	push   %ebp
  802268:	89 e5                	mov    %esp,%ebp
  80226a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80226d:	83 ec 04             	sub    $0x4,%esp
  802270:	68 e0 35 80 00       	push   $0x8035e0
  802275:	68 0a 01 00 00       	push   $0x10a
  80227a:	68 f0 35 80 00       	push   $0x8035f0
  80227f:	e8 a5 07 00 00       	call   802a29 <_panic>

00802284 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802284:	55                   	push   %ebp
  802285:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802287:	6a 00                	push   $0x0
  802289:	6a 00                	push   $0x0
  80228b:	6a 00                	push   $0x0
  80228d:	ff 75 0c             	pushl  0xc(%ebp)
  802290:	ff 75 08             	pushl  0x8(%ebp)
  802293:	6a 33                	push   $0x33
  802295:	e8 af fa ff ff       	call   801d49 <syscall>
  80229a:	83 c4 18             	add    $0x18,%esp
	return;
  80229d:	90                   	nop
}
  80229e:	c9                   	leave  
  80229f:	c3                   	ret    

008022a0 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022a0:	55                   	push   %ebp
  8022a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022a3:	6a 00                	push   $0x0
  8022a5:	6a 00                	push   $0x0
  8022a7:	6a 00                	push   $0x0
  8022a9:	ff 75 0c             	pushl  0xc(%ebp)
  8022ac:	ff 75 08             	pushl  0x8(%ebp)
  8022af:	6a 34                	push   $0x34
  8022b1:	e8 93 fa ff ff       	call   801d49 <syscall>
  8022b6:	83 c4 18             	add    $0x18,%esp
	return ;
  8022b9:	90                   	nop
}
  8022ba:	c9                   	leave  
  8022bb:	c3                   	ret    

008022bc <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022bc:	55                   	push   %ebp
  8022bd:	89 e5                	mov    %esp,%ebp
  8022bf:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022c2:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022c9:	eb 36                	jmp    802301 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022ce:	c1 e0 04             	shl    $0x4,%eax
  8022d1:	05 60 40 80 00       	add    $0x804060,%eax
  8022d6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022df:	c1 e0 04             	shl    $0x4,%eax
  8022e2:	05 64 40 80 00       	add    $0x804064,%eax
  8022e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022f0:	c1 e0 04             	shl    $0x4,%eax
  8022f3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022f8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022fe:	ff 45 fc             	incl   -0x4(%ebp)
  802301:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802305:	7e c4                	jle    8022cb <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802307:	90                   	nop
  802308:	c9                   	leave  
  802309:	c3                   	ret    

0080230a <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80230a:	55                   	push   %ebp
  80230b:	89 e5                	mov    %esp,%ebp
  80230d:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802310:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802317:	eb 24                	jmp    80233d <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802319:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80231c:	c1 e0 04             	shl    $0x4,%eax
  80231f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802324:	8b 00                	mov    (%eax),%eax
  802326:	83 ec 04             	sub    $0x4,%esp
  802329:	50                   	push   %eax
  80232a:	ff 75 f4             	pushl  -0xc(%ebp)
  80232d:	68 00 36 80 00       	push   $0x803600
  802332:	e8 9c e1 ff ff       	call   8004d3 <cprintf>
  802337:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80233a:	ff 45 f4             	incl   -0xc(%ebp)
  80233d:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802341:	7e d6                	jle    802319 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802343:	90                   	nop
  802344:	c9                   	leave  
  802345:	c3                   	ret    

00802346 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802346:	55                   	push   %ebp
  802347:	89 e5                	mov    %esp,%ebp
  802349:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80234c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802350:	75 07                	jne    802359 <get_block_size+0x13>
			return 0;
  802352:	b8 00 00 00 00       	mov    $0x0,%eax
  802357:	eb 1c                	jmp    802375 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802359:	8b 45 08             	mov    0x8(%ebp),%eax
  80235c:	83 e8 0a             	sub    $0xa,%eax
  80235f:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802362:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802365:	8a 00                	mov    (%eax),%al
  802367:	0f b6 c0             	movzbl %al,%eax
  80236a:	ba 01 00 00 00       	mov    $0x1,%edx
  80236f:	88 c1                	mov    %al,%cl
  802371:	d3 e2                	shl    %cl,%edx
  802373:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802375:	c9                   	leave  
  802376:	c3                   	ret    

00802377 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802377:	55                   	push   %ebp
  802378:	89 e5                	mov    %esp,%ebp
  80237a:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  80237d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802381:	75 0a                	jne    80238d <alloc_block+0x16>
			return NULL;
  802383:	b8 00 00 00 00       	mov    $0x0,%eax
  802388:	e9 b7 02 00 00       	jmp    802644 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  80238d:	8b 45 08             	mov    0x8(%ebp),%eax
  802390:	83 c0 0a             	add    $0xa,%eax
  802393:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802396:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  80239d:	eb 03                	jmp    8023a2 <alloc_block+0x2b>
		{
			target_level++;
  80239f:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8023a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023a5:	ba 01 00 00 00       	mov    $0x1,%edx
  8023aa:	88 c1                	mov    %al,%cl
  8023ac:	d3 e2                	shl    %cl,%edx
  8023ae:	89 d0                	mov    %edx,%eax
  8023b0:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8023b3:	72 ea                	jb     80239f <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8023b5:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023b9:	7e 0a                	jle    8023c5 <alloc_block+0x4e>
			return NULL;
  8023bb:	b8 00 00 00 00       	mov    $0x0,%eax
  8023c0:	e9 7f 02 00 00       	jmp    802644 <alloc_block+0x2cd>

		int current_level = target_level;
  8023c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023c8:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023cb:	eb 03                	jmp    8023d0 <alloc_block+0x59>
		{
			current_level++;
  8023cd:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023d0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023d4:	7f 11                	jg     8023e7 <alloc_block+0x70>
  8023d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d9:	c1 e0 04             	shl    $0x4,%eax
  8023dc:	05 60 40 80 00       	add    $0x804060,%eax
  8023e1:	8b 00                	mov    (%eax),%eax
  8023e3:	85 c0                	test   %eax,%eax
  8023e5:	74 e6                	je     8023cd <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8023e7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023eb:	0f 8e 94 00 00 00    	jle    802485 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8023f1:	e8 09 f2 ff ff       	call   8015ff <create_buddy_space>
  8023f6:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8023f9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023fd:	75 0a                	jne    802409 <alloc_block+0x92>
				return NULL;
  8023ff:	b8 00 00 00 00       	mov    $0x0,%eax
  802404:	e9 3b 02 00 00       	jmp    802644 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802409:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80240c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  80240f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802412:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802415:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802418:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  80241c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802420:	75 14                	jne    802436 <alloc_block+0xbf>
  802422:	83 ec 04             	sub    $0x4,%esp
  802425:	68 10 36 80 00       	push   $0x803610
  80242a:	6a 5b                	push   $0x5b
  80242c:	68 33 36 80 00       	push   $0x803633
  802431:	e8 f3 05 00 00       	call   802a29 <_panic>
  802436:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80243c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80243f:	89 50 02             	mov    %edx,0x2(%eax)
  802442:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802445:	8b 40 02             	mov    0x2(%eax),%eax
  802448:	85 c0                	test   %eax,%eax
  80244a:	74 0d                	je     802459 <alloc_block+0xe2>
  80244c:	a1 10 41 80 00       	mov    0x804110,%eax
  802451:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802454:	89 50 06             	mov    %edx,0x6(%eax)
  802457:	eb 08                	jmp    802461 <alloc_block+0xea>
  802459:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80245c:	a3 14 41 80 00       	mov    %eax,0x804114
  802461:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802464:	a3 10 41 80 00       	mov    %eax,0x804110
  802469:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80246c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802473:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802478:	40                   	inc    %eax
  802479:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  80247e:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802485:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802488:	c1 e0 04             	shl    $0x4,%eax
  80248b:	05 60 40 80 00       	add    $0x804060,%eax
  802490:	8b 00                	mov    (%eax),%eax
  802492:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802495:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802499:	75 14                	jne    8024af <alloc_block+0x138>
  80249b:	83 ec 04             	sub    $0x4,%esp
  80249e:	68 4b 36 80 00       	push   $0x80364b
  8024a3:	6a 60                	push   $0x60
  8024a5:	68 33 36 80 00       	push   $0x803633
  8024aa:	e8 7a 05 00 00       	call   802a29 <_panic>
  8024af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024b2:	8b 40 02             	mov    0x2(%eax),%eax
  8024b5:	85 c0                	test   %eax,%eax
  8024b7:	74 11                	je     8024ca <alloc_block+0x153>
  8024b9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024bc:	8b 40 02             	mov    0x2(%eax),%eax
  8024bf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8024c2:	8b 52 06             	mov    0x6(%edx),%edx
  8024c5:	89 50 06             	mov    %edx,0x6(%eax)
  8024c8:	eb 14                	jmp    8024de <alloc_block+0x167>
  8024ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024cd:	8b 40 06             	mov    0x6(%eax),%eax
  8024d0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8024d3:	c1 e2 04             	shl    $0x4,%edx
  8024d6:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8024dc:	89 02                	mov    %eax,(%edx)
  8024de:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024e1:	8b 40 06             	mov    0x6(%eax),%eax
  8024e4:	85 c0                	test   %eax,%eax
  8024e6:	74 11                	je     8024f9 <alloc_block+0x182>
  8024e8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024eb:	8b 40 06             	mov    0x6(%eax),%eax
  8024ee:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8024f1:	8b 52 02             	mov    0x2(%edx),%edx
  8024f4:	89 50 02             	mov    %edx,0x2(%eax)
  8024f7:	eb 14                	jmp    80250d <alloc_block+0x196>
  8024f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024fc:	8b 40 02             	mov    0x2(%eax),%eax
  8024ff:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802502:	c1 e2 04             	shl    $0x4,%edx
  802505:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80250b:	89 02                	mov    %eax,(%edx)
  80250d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802510:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802517:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80251a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802521:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802524:	c1 e0 04             	shl    $0x4,%eax
  802527:	05 6c 40 80 00       	add    $0x80406c,%eax
  80252c:	8b 00                	mov    (%eax),%eax
  80252e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802531:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802534:	c1 e0 04             	shl    $0x4,%eax
  802537:	05 6c 40 80 00       	add    $0x80406c,%eax
  80253c:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  80253e:	e9 de 00 00 00       	jmp    802621 <alloc_block+0x2aa>
		{
			current_level--;
  802543:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802546:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802549:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  80254c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80254f:	ba 01 00 00 00       	mov    $0x1,%edx
  802554:	88 c1                	mov    %al,%cl
  802556:	d3 e2                	shl    %cl,%edx
  802558:	89 d0                	mov    %edx,%eax
  80255a:	89 c2                	mov    %eax,%edx
  80255c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80255f:	01 d0                	add    %edx,%eax
  802561:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802564:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802567:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  80256a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80256d:	88 c2                	mov    %al,%dl
  80256f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802572:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802574:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802577:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  80257b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80257e:	88 c2                	mov    %al,%dl
  802580:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802583:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802585:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802588:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  80258c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802590:	75 14                	jne    8025a6 <alloc_block+0x22f>
  802592:	83 ec 04             	sub    $0x4,%esp
  802595:	68 10 36 80 00       	push   $0x803610
  80259a:	6a 70                	push   $0x70
  80259c:	68 33 36 80 00       	push   $0x803633
  8025a1:	e8 83 04 00 00       	call   802a29 <_panic>
  8025a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025a9:	c1 e0 04             	shl    $0x4,%eax
  8025ac:	05 60 40 80 00       	add    $0x804060,%eax
  8025b1:	8b 10                	mov    (%eax),%edx
  8025b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025b6:	89 50 02             	mov    %edx,0x2(%eax)
  8025b9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025bc:	8b 40 02             	mov    0x2(%eax),%eax
  8025bf:	85 c0                	test   %eax,%eax
  8025c1:	74 15                	je     8025d8 <alloc_block+0x261>
  8025c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025c6:	c1 e0 04             	shl    $0x4,%eax
  8025c9:	05 60 40 80 00       	add    $0x804060,%eax
  8025ce:	8b 00                	mov    (%eax),%eax
  8025d0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025d3:	89 50 06             	mov    %edx,0x6(%eax)
  8025d6:	eb 11                	jmp    8025e9 <alloc_block+0x272>
  8025d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025db:	c1 e0 04             	shl    $0x4,%eax
  8025de:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e7:	89 02                	mov    %eax,(%edx)
  8025e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025ec:	c1 e0 04             	shl    $0x4,%eax
  8025ef:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8025f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025f8:	89 02                	mov    %eax,(%edx)
  8025fa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025fd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802604:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802607:	c1 e0 04             	shl    $0x4,%eax
  80260a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80260f:	8b 00                	mov    (%eax),%eax
  802611:	8d 50 01             	lea    0x1(%eax),%edx
  802614:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802617:	c1 e0 04             	shl    $0x4,%eax
  80261a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80261f:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802621:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802624:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802627:	0f 8f 16 ff ff ff    	jg     802543 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  80262d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802630:	88 c2                	mov    %al,%dl
  802632:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802635:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802637:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80263a:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  80263e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802641:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802644:	c9                   	leave  
  802645:	c3                   	ret    

00802646 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802646:	55                   	push   %ebp
  802647:	89 e5                	mov    %esp,%ebp
  802649:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80264c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802650:	0f 84 6e 03 00 00    	je     8029c4 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802656:	8b 45 08             	mov    0x8(%ebp),%eax
  802659:	83 e8 0a             	sub    $0xa,%eax
  80265c:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  80265f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802662:	8a 40 01             	mov    0x1(%eax),%al
  802665:	84 c0                	test   %al,%al
  802667:	0f 85 5a 03 00 00    	jne    8029c7 <free_block+0x381>
			return;

		int current_level = block->level;
  80266d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802670:	8a 00                	mov    (%eax),%al
  802672:	0f b6 c0             	movzbl %al,%eax
  802675:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802678:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80267b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  80267f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802682:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802685:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802688:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80268b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80268e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802693:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802696:	e9 34 01 00 00       	jmp    8027cf <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  80269b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80269e:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8026a1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8026a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026a7:	ba 01 00 00 00       	mov    $0x1,%edx
  8026ac:	88 c1                	mov    %al,%cl
  8026ae:	d3 e2                	shl    %cl,%edx
  8026b0:	89 d0                	mov    %edx,%eax
  8026b2:	33 45 e0             	xor    -0x20(%ebp),%eax
  8026b5:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8026b8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026bb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026be:	01 d0                	add    %edx,%eax
  8026c0:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8026c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026c6:	05 00 10 00 00       	add    $0x1000,%eax
  8026cb:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8026ce:	0f 86 07 01 00 00    	jbe    8027db <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8026d4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8026d7:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8026da:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026dd:	8a 40 01             	mov    0x1(%eax),%al
  8026e0:	84 c0                	test   %al,%al
  8026e2:	0f 84 f4 00 00 00    	je     8027dc <free_block+0x196>
  8026e8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026eb:	8a 00                	mov    (%eax),%al
  8026ed:	0f b6 c0             	movzbl %al,%eax
  8026f0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8026f3:	0f 85 e3 00 00 00    	jne    8027dc <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8026f9:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8026fd:	75 17                	jne    802716 <free_block+0xd0>
  8026ff:	83 ec 04             	sub    $0x4,%esp
  802702:	68 4b 36 80 00       	push   $0x80364b
  802707:	68 9f 00 00 00       	push   $0x9f
  80270c:	68 33 36 80 00       	push   $0x803633
  802711:	e8 13 03 00 00       	call   802a29 <_panic>
  802716:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802719:	8b 40 02             	mov    0x2(%eax),%eax
  80271c:	85 c0                	test   %eax,%eax
  80271e:	74 11                	je     802731 <free_block+0xeb>
  802720:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802723:	8b 40 02             	mov    0x2(%eax),%eax
  802726:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802729:	8b 52 06             	mov    0x6(%edx),%edx
  80272c:	89 50 06             	mov    %edx,0x6(%eax)
  80272f:	eb 14                	jmp    802745 <free_block+0xff>
  802731:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802734:	8b 40 06             	mov    0x6(%eax),%eax
  802737:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80273a:	c1 e2 04             	shl    $0x4,%edx
  80273d:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802743:	89 02                	mov    %eax,(%edx)
  802745:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802748:	8b 40 06             	mov    0x6(%eax),%eax
  80274b:	85 c0                	test   %eax,%eax
  80274d:	74 11                	je     802760 <free_block+0x11a>
  80274f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802752:	8b 40 06             	mov    0x6(%eax),%eax
  802755:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802758:	8b 52 02             	mov    0x2(%edx),%edx
  80275b:	89 50 02             	mov    %edx,0x2(%eax)
  80275e:	eb 14                	jmp    802774 <free_block+0x12e>
  802760:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802763:	8b 40 02             	mov    0x2(%eax),%eax
  802766:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802769:	c1 e2 04             	shl    $0x4,%edx
  80276c:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802772:	89 02                	mov    %eax,(%edx)
  802774:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802777:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80277e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802781:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802788:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80278b:	c1 e0 04             	shl    $0x4,%eax
  80278e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802793:	8b 00                	mov    (%eax),%eax
  802795:	8d 50 ff             	lea    -0x1(%eax),%edx
  802798:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80279b:	c1 e0 04             	shl    $0x4,%eax
  80279e:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027a3:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8027a5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8027a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027ab:	39 c2                	cmp    %eax,%edx
  8027ad:	73 06                	jae    8027b5 <free_block+0x16f>
				{
					block = buddy;
  8027af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8027b5:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8027b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027bb:	88 c2                	mov    %al,%dl
  8027bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c0:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8027c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8027c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027cc:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8027cf:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8027d3:	0f 8e c2 fe ff ff    	jle    80269b <free_block+0x55>
  8027d9:	eb 01                	jmp    8027dc <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8027db:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8027dc:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8027e0:	0f 85 44 01 00 00    	jne    80292a <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8027e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027e9:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8027ec:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8027ef:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8027f2:	80 f4 08             	xor    $0x8,%ah
  8027f5:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8027f8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8027fb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8027fe:	01 d0                	add    %edx,%eax
  802800:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802803:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802806:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802809:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80280c:	8a 40 01             	mov    0x1(%eax),%al
  80280f:	84 c0                	test   %al,%al
  802811:	0f 84 a9 00 00 00    	je     8028c0 <free_block+0x27a>
  802817:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80281a:	8a 00                	mov    (%eax),%al
  80281c:	3c 0b                	cmp    $0xb,%al
  80281e:	0f 85 9c 00 00 00    	jne    8028c0 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802824:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802828:	75 17                	jne    802841 <free_block+0x1fb>
  80282a:	83 ec 04             	sub    $0x4,%esp
  80282d:	68 4b 36 80 00       	push   $0x80364b
  802832:	68 bb 00 00 00       	push   $0xbb
  802837:	68 33 36 80 00       	push   $0x803633
  80283c:	e8 e8 01 00 00       	call   802a29 <_panic>
  802841:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802844:	8b 40 02             	mov    0x2(%eax),%eax
  802847:	85 c0                	test   %eax,%eax
  802849:	74 11                	je     80285c <free_block+0x216>
  80284b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80284e:	8b 40 02             	mov    0x2(%eax),%eax
  802851:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802854:	8b 52 06             	mov    0x6(%edx),%edx
  802857:	89 50 06             	mov    %edx,0x6(%eax)
  80285a:	eb 0b                	jmp    802867 <free_block+0x221>
  80285c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80285f:	8b 40 06             	mov    0x6(%eax),%eax
  802862:	a3 14 41 80 00       	mov    %eax,0x804114
  802867:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80286a:	8b 40 06             	mov    0x6(%eax),%eax
  80286d:	85 c0                	test   %eax,%eax
  80286f:	74 11                	je     802882 <free_block+0x23c>
  802871:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802874:	8b 40 06             	mov    0x6(%eax),%eax
  802877:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80287a:	8b 52 02             	mov    0x2(%edx),%edx
  80287d:	89 50 02             	mov    %edx,0x2(%eax)
  802880:	eb 0b                	jmp    80288d <free_block+0x247>
  802882:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802885:	8b 40 02             	mov    0x2(%eax),%eax
  802888:	a3 10 41 80 00       	mov    %eax,0x804110
  80288d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802890:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802897:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80289a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028a1:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028a6:	48                   	dec    %eax
  8028a7:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8028ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028af:	83 ec 0c             	sub    $0xc,%esp
  8028b2:	50                   	push   %eax
  8028b3:	e8 11 ee ff ff       	call   8016c9 <delete_buddy_space>
  8028b8:	83 c4 10             	add    $0x10,%esp
  8028bb:	e9 08 01 00 00       	jmp    8029c8 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8028c0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8028c4:	75 17                	jne    8028dd <free_block+0x297>
  8028c6:	83 ec 04             	sub    $0x4,%esp
  8028c9:	68 6c 36 80 00       	push   $0x80366c
  8028ce:	68 c0 00 00 00       	push   $0xc0
  8028d3:	68 33 36 80 00       	push   $0x803633
  8028d8:	e8 4c 01 00 00       	call   802a29 <_panic>
  8028dd:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8028e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e6:	89 50 06             	mov    %edx,0x6(%eax)
  8028e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ec:	8b 40 06             	mov    0x6(%eax),%eax
  8028ef:	85 c0                	test   %eax,%eax
  8028f1:	74 0d                	je     802900 <free_block+0x2ba>
  8028f3:	a1 14 41 80 00       	mov    0x804114,%eax
  8028f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028fb:	89 50 02             	mov    %edx,0x2(%eax)
  8028fe:	eb 08                	jmp    802908 <free_block+0x2c2>
  802900:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802903:	a3 10 41 80 00       	mov    %eax,0x804110
  802908:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80290b:	a3 14 41 80 00       	mov    %eax,0x804114
  802910:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802913:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80291a:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80291f:	40                   	inc    %eax
  802920:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802925:	e9 9e 00 00 00       	jmp    8029c8 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  80292a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80292e:	75 17                	jne    802947 <free_block+0x301>
  802930:	83 ec 04             	sub    $0x4,%esp
  802933:	68 6c 36 80 00       	push   $0x80366c
  802938:	68 c5 00 00 00       	push   $0xc5
  80293d:	68 33 36 80 00       	push   $0x803633
  802942:	e8 e2 00 00 00       	call   802a29 <_panic>
  802947:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294a:	c1 e0 04             	shl    $0x4,%eax
  80294d:	05 64 40 80 00       	add    $0x804064,%eax
  802952:	8b 10                	mov    (%eax),%edx
  802954:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802957:	89 50 06             	mov    %edx,0x6(%eax)
  80295a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80295d:	8b 40 06             	mov    0x6(%eax),%eax
  802960:	85 c0                	test   %eax,%eax
  802962:	74 15                	je     802979 <free_block+0x333>
  802964:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802967:	c1 e0 04             	shl    $0x4,%eax
  80296a:	05 64 40 80 00       	add    $0x804064,%eax
  80296f:	8b 00                	mov    (%eax),%eax
  802971:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802974:	89 50 02             	mov    %edx,0x2(%eax)
  802977:	eb 11                	jmp    80298a <free_block+0x344>
  802979:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297c:	c1 e0 04             	shl    $0x4,%eax
  80297f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802985:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802988:	89 02                	mov    %eax,(%edx)
  80298a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80298d:	c1 e0 04             	shl    $0x4,%eax
  802990:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802996:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802999:	89 02                	mov    %eax,(%edx)
  80299b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80299e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a8:	c1 e0 04             	shl    $0x4,%eax
  8029ab:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029b0:	8b 00                	mov    (%eax),%eax
  8029b2:	8d 50 01             	lea    0x1(%eax),%edx
  8029b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b8:	c1 e0 04             	shl    $0x4,%eax
  8029bb:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029c0:	89 10                	mov    %edx,(%eax)
  8029c2:	eb 04                	jmp    8029c8 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8029c4:	90                   	nop
  8029c5:	eb 01                	jmp    8029c8 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8029c7:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8029c8:	c9                   	leave  
  8029c9:	c3                   	ret    

008029ca <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029ca:	55                   	push   %ebp
  8029cb:	89 e5                	mov    %esp,%ebp
  8029cd:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029d0:	83 ec 04             	sub    $0x4,%esp
  8029d3:	68 90 36 80 00       	push   $0x803690
  8029d8:	68 d6 00 00 00       	push   $0xd6
  8029dd:	68 33 36 80 00       	push   $0x803633
  8029e2:	e8 42 00 00 00       	call   802a29 <_panic>

008029e7 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8029e7:	55                   	push   %ebp
  8029e8:	89 e5                	mov    %esp,%ebp
  8029ea:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8029ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f0:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8029f3:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8029f7:	83 ec 0c             	sub    $0xc,%esp
  8029fa:	50                   	push   %eax
  8029fb:	e8 00 f5 ff ff       	call   801f00 <sys_cputc>
  802a00:	83 c4 10             	add    $0x10,%esp
}
  802a03:	90                   	nop
  802a04:	c9                   	leave  
  802a05:	c3                   	ret    

00802a06 <getchar>:


int
getchar(void)
{
  802a06:	55                   	push   %ebp
  802a07:	89 e5                	mov    %esp,%ebp
  802a09:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802a0c:	e8 8e f3 ff ff       	call   801d9f <sys_cgetc>
  802a11:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a14:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802a18:	74 f2                	je     802a0c <getchar+0x6>
	return c;
  802a1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802a1d:	c9                   	leave  
  802a1e:	c3                   	ret    

00802a1f <iscons>:

int iscons(int fdnum)
{
  802a1f:	55                   	push   %ebp
  802a20:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802a22:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802a27:	5d                   	pop    %ebp
  802a28:	c3                   	ret    

00802a29 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802a29:	55                   	push   %ebp
  802a2a:	89 e5                	mov    %esp,%ebp
  802a2c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802a2f:	8d 45 10             	lea    0x10(%ebp),%eax
  802a32:	83 c0 04             	add    $0x4,%eax
  802a35:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802a38:	a1 48 41 90 00       	mov    0x904148,%eax
  802a3d:	85 c0                	test   %eax,%eax
  802a3f:	74 16                	je     802a57 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802a41:	a1 48 41 90 00       	mov    0x904148,%eax
  802a46:	83 ec 08             	sub    $0x8,%esp
  802a49:	50                   	push   %eax
  802a4a:	68 b4 36 80 00       	push   $0x8036b4
  802a4f:	e8 7f da ff ff       	call   8004d3 <cprintf>
  802a54:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802a57:	a1 04 40 80 00       	mov    0x804004,%eax
  802a5c:	83 ec 0c             	sub    $0xc,%esp
  802a5f:	ff 75 0c             	pushl  0xc(%ebp)
  802a62:	ff 75 08             	pushl  0x8(%ebp)
  802a65:	50                   	push   %eax
  802a66:	68 bc 36 80 00       	push   $0x8036bc
  802a6b:	6a 74                	push   $0x74
  802a6d:	e8 8e da ff ff       	call   800500 <cprintf_colored>
  802a72:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802a75:	8b 45 10             	mov    0x10(%ebp),%eax
  802a78:	83 ec 08             	sub    $0x8,%esp
  802a7b:	ff 75 f4             	pushl  -0xc(%ebp)
  802a7e:	50                   	push   %eax
  802a7f:	e8 e0 d9 ff ff       	call   800464 <vcprintf>
  802a84:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802a87:	83 ec 08             	sub    $0x8,%esp
  802a8a:	6a 00                	push   $0x0
  802a8c:	68 e4 36 80 00       	push   $0x8036e4
  802a91:	e8 ce d9 ff ff       	call   800464 <vcprintf>
  802a96:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802a99:	e8 47 d9 ff ff       	call   8003e5 <exit>

	// should not return here
	while (1) ;
  802a9e:	eb fe                	jmp    802a9e <_panic+0x75>

00802aa0 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802aa0:	55                   	push   %ebp
  802aa1:	89 e5                	mov    %esp,%ebp
  802aa3:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802aa6:	a1 20 40 80 00       	mov    0x804020,%eax
  802aab:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802ab1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab4:	39 c2                	cmp    %eax,%edx
  802ab6:	74 14                	je     802acc <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802ab8:	83 ec 04             	sub    $0x4,%esp
  802abb:	68 e8 36 80 00       	push   $0x8036e8
  802ac0:	6a 26                	push   $0x26
  802ac2:	68 34 37 80 00       	push   $0x803734
  802ac7:	e8 5d ff ff ff       	call   802a29 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802acc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802ad3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802ada:	e9 c5 00 00 00       	jmp    802ba4 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802adf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ae9:	8b 45 08             	mov    0x8(%ebp),%eax
  802aec:	01 d0                	add    %edx,%eax
  802aee:	8b 00                	mov    (%eax),%eax
  802af0:	85 c0                	test   %eax,%eax
  802af2:	75 08                	jne    802afc <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802af4:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802af7:	e9 a5 00 00 00       	jmp    802ba1 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802afc:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802b03:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802b0a:	eb 69                	jmp    802b75 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802b0c:	a1 20 40 80 00       	mov    0x804020,%eax
  802b11:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802b17:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802b1a:	89 d0                	mov    %edx,%eax
  802b1c:	01 c0                	add    %eax,%eax
  802b1e:	01 d0                	add    %edx,%eax
  802b20:	c1 e0 03             	shl    $0x3,%eax
  802b23:	01 c8                	add    %ecx,%eax
  802b25:	8a 40 04             	mov    0x4(%eax),%al
  802b28:	84 c0                	test   %al,%al
  802b2a:	75 46                	jne    802b72 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802b2c:	a1 20 40 80 00       	mov    0x804020,%eax
  802b31:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802b37:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802b3a:	89 d0                	mov    %edx,%eax
  802b3c:	01 c0                	add    %eax,%eax
  802b3e:	01 d0                	add    %edx,%eax
  802b40:	c1 e0 03             	shl    $0x3,%eax
  802b43:	01 c8                	add    %ecx,%eax
  802b45:	8b 00                	mov    (%eax),%eax
  802b47:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802b4a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b4d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802b52:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802b54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b57:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b61:	01 c8                	add    %ecx,%eax
  802b63:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802b65:	39 c2                	cmp    %eax,%edx
  802b67:	75 09                	jne    802b72 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802b69:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802b70:	eb 15                	jmp    802b87 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802b72:	ff 45 e8             	incl   -0x18(%ebp)
  802b75:	a1 20 40 80 00       	mov    0x804020,%eax
  802b7a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802b80:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b83:	39 c2                	cmp    %eax,%edx
  802b85:	77 85                	ja     802b0c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802b87:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802b8b:	75 14                	jne    802ba1 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802b8d:	83 ec 04             	sub    $0x4,%esp
  802b90:	68 40 37 80 00       	push   $0x803740
  802b95:	6a 3a                	push   $0x3a
  802b97:	68 34 37 80 00       	push   $0x803734
  802b9c:	e8 88 fe ff ff       	call   802a29 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802ba1:	ff 45 f0             	incl   -0x10(%ebp)
  802ba4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba7:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802baa:	0f 8c 2f ff ff ff    	jl     802adf <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802bb0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bb7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802bbe:	eb 26                	jmp    802be6 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802bc0:	a1 20 40 80 00       	mov    0x804020,%eax
  802bc5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802bcb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802bce:	89 d0                	mov    %edx,%eax
  802bd0:	01 c0                	add    %eax,%eax
  802bd2:	01 d0                	add    %edx,%eax
  802bd4:	c1 e0 03             	shl    $0x3,%eax
  802bd7:	01 c8                	add    %ecx,%eax
  802bd9:	8a 40 04             	mov    0x4(%eax),%al
  802bdc:	3c 01                	cmp    $0x1,%al
  802bde:	75 03                	jne    802be3 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802be0:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802be3:	ff 45 e0             	incl   -0x20(%ebp)
  802be6:	a1 20 40 80 00       	mov    0x804020,%eax
  802beb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802bf1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bf4:	39 c2                	cmp    %eax,%edx
  802bf6:	77 c8                	ja     802bc0 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802bf8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bfb:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802bfe:	74 14                	je     802c14 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802c00:	83 ec 04             	sub    $0x4,%esp
  802c03:	68 94 37 80 00       	push   $0x803794
  802c08:	6a 44                	push   $0x44
  802c0a:	68 34 37 80 00       	push   $0x803734
  802c0f:	e8 15 fe ff ff       	call   802a29 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802c14:	90                   	nop
  802c15:	c9                   	leave  
  802c16:	c3                   	ret    
  802c17:	90                   	nop

00802c18 <__udivdi3>:
  802c18:	55                   	push   %ebp
  802c19:	57                   	push   %edi
  802c1a:	56                   	push   %esi
  802c1b:	53                   	push   %ebx
  802c1c:	83 ec 1c             	sub    $0x1c,%esp
  802c1f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802c23:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802c27:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802c2b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802c2f:	89 ca                	mov    %ecx,%edx
  802c31:	89 f8                	mov    %edi,%eax
  802c33:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802c37:	85 f6                	test   %esi,%esi
  802c39:	75 2d                	jne    802c68 <__udivdi3+0x50>
  802c3b:	39 cf                	cmp    %ecx,%edi
  802c3d:	77 65                	ja     802ca4 <__udivdi3+0x8c>
  802c3f:	89 fd                	mov    %edi,%ebp
  802c41:	85 ff                	test   %edi,%edi
  802c43:	75 0b                	jne    802c50 <__udivdi3+0x38>
  802c45:	b8 01 00 00 00       	mov    $0x1,%eax
  802c4a:	31 d2                	xor    %edx,%edx
  802c4c:	f7 f7                	div    %edi
  802c4e:	89 c5                	mov    %eax,%ebp
  802c50:	31 d2                	xor    %edx,%edx
  802c52:	89 c8                	mov    %ecx,%eax
  802c54:	f7 f5                	div    %ebp
  802c56:	89 c1                	mov    %eax,%ecx
  802c58:	89 d8                	mov    %ebx,%eax
  802c5a:	f7 f5                	div    %ebp
  802c5c:	89 cf                	mov    %ecx,%edi
  802c5e:	89 fa                	mov    %edi,%edx
  802c60:	83 c4 1c             	add    $0x1c,%esp
  802c63:	5b                   	pop    %ebx
  802c64:	5e                   	pop    %esi
  802c65:	5f                   	pop    %edi
  802c66:	5d                   	pop    %ebp
  802c67:	c3                   	ret    
  802c68:	39 ce                	cmp    %ecx,%esi
  802c6a:	77 28                	ja     802c94 <__udivdi3+0x7c>
  802c6c:	0f bd fe             	bsr    %esi,%edi
  802c6f:	83 f7 1f             	xor    $0x1f,%edi
  802c72:	75 40                	jne    802cb4 <__udivdi3+0x9c>
  802c74:	39 ce                	cmp    %ecx,%esi
  802c76:	72 0a                	jb     802c82 <__udivdi3+0x6a>
  802c78:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802c7c:	0f 87 9e 00 00 00    	ja     802d20 <__udivdi3+0x108>
  802c82:	b8 01 00 00 00       	mov    $0x1,%eax
  802c87:	89 fa                	mov    %edi,%edx
  802c89:	83 c4 1c             	add    $0x1c,%esp
  802c8c:	5b                   	pop    %ebx
  802c8d:	5e                   	pop    %esi
  802c8e:	5f                   	pop    %edi
  802c8f:	5d                   	pop    %ebp
  802c90:	c3                   	ret    
  802c91:	8d 76 00             	lea    0x0(%esi),%esi
  802c94:	31 ff                	xor    %edi,%edi
  802c96:	31 c0                	xor    %eax,%eax
  802c98:	89 fa                	mov    %edi,%edx
  802c9a:	83 c4 1c             	add    $0x1c,%esp
  802c9d:	5b                   	pop    %ebx
  802c9e:	5e                   	pop    %esi
  802c9f:	5f                   	pop    %edi
  802ca0:	5d                   	pop    %ebp
  802ca1:	c3                   	ret    
  802ca2:	66 90                	xchg   %ax,%ax
  802ca4:	89 d8                	mov    %ebx,%eax
  802ca6:	f7 f7                	div    %edi
  802ca8:	31 ff                	xor    %edi,%edi
  802caa:	89 fa                	mov    %edi,%edx
  802cac:	83 c4 1c             	add    $0x1c,%esp
  802caf:	5b                   	pop    %ebx
  802cb0:	5e                   	pop    %esi
  802cb1:	5f                   	pop    %edi
  802cb2:	5d                   	pop    %ebp
  802cb3:	c3                   	ret    
  802cb4:	bd 20 00 00 00       	mov    $0x20,%ebp
  802cb9:	89 eb                	mov    %ebp,%ebx
  802cbb:	29 fb                	sub    %edi,%ebx
  802cbd:	89 f9                	mov    %edi,%ecx
  802cbf:	d3 e6                	shl    %cl,%esi
  802cc1:	89 c5                	mov    %eax,%ebp
  802cc3:	88 d9                	mov    %bl,%cl
  802cc5:	d3 ed                	shr    %cl,%ebp
  802cc7:	89 e9                	mov    %ebp,%ecx
  802cc9:	09 f1                	or     %esi,%ecx
  802ccb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802ccf:	89 f9                	mov    %edi,%ecx
  802cd1:	d3 e0                	shl    %cl,%eax
  802cd3:	89 c5                	mov    %eax,%ebp
  802cd5:	89 d6                	mov    %edx,%esi
  802cd7:	88 d9                	mov    %bl,%cl
  802cd9:	d3 ee                	shr    %cl,%esi
  802cdb:	89 f9                	mov    %edi,%ecx
  802cdd:	d3 e2                	shl    %cl,%edx
  802cdf:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ce3:	88 d9                	mov    %bl,%cl
  802ce5:	d3 e8                	shr    %cl,%eax
  802ce7:	09 c2                	or     %eax,%edx
  802ce9:	89 d0                	mov    %edx,%eax
  802ceb:	89 f2                	mov    %esi,%edx
  802ced:	f7 74 24 0c          	divl   0xc(%esp)
  802cf1:	89 d6                	mov    %edx,%esi
  802cf3:	89 c3                	mov    %eax,%ebx
  802cf5:	f7 e5                	mul    %ebp
  802cf7:	39 d6                	cmp    %edx,%esi
  802cf9:	72 19                	jb     802d14 <__udivdi3+0xfc>
  802cfb:	74 0b                	je     802d08 <__udivdi3+0xf0>
  802cfd:	89 d8                	mov    %ebx,%eax
  802cff:	31 ff                	xor    %edi,%edi
  802d01:	e9 58 ff ff ff       	jmp    802c5e <__udivdi3+0x46>
  802d06:	66 90                	xchg   %ax,%ax
  802d08:	8b 54 24 08          	mov    0x8(%esp),%edx
  802d0c:	89 f9                	mov    %edi,%ecx
  802d0e:	d3 e2                	shl    %cl,%edx
  802d10:	39 c2                	cmp    %eax,%edx
  802d12:	73 e9                	jae    802cfd <__udivdi3+0xe5>
  802d14:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802d17:	31 ff                	xor    %edi,%edi
  802d19:	e9 40 ff ff ff       	jmp    802c5e <__udivdi3+0x46>
  802d1e:	66 90                	xchg   %ax,%ax
  802d20:	31 c0                	xor    %eax,%eax
  802d22:	e9 37 ff ff ff       	jmp    802c5e <__udivdi3+0x46>
  802d27:	90                   	nop

00802d28 <__umoddi3>:
  802d28:	55                   	push   %ebp
  802d29:	57                   	push   %edi
  802d2a:	56                   	push   %esi
  802d2b:	53                   	push   %ebx
  802d2c:	83 ec 1c             	sub    $0x1c,%esp
  802d2f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802d33:	8b 74 24 34          	mov    0x34(%esp),%esi
  802d37:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802d3b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802d3f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802d43:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802d47:	89 f3                	mov    %esi,%ebx
  802d49:	89 fa                	mov    %edi,%edx
  802d4b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802d4f:	89 34 24             	mov    %esi,(%esp)
  802d52:	85 c0                	test   %eax,%eax
  802d54:	75 1a                	jne    802d70 <__umoddi3+0x48>
  802d56:	39 f7                	cmp    %esi,%edi
  802d58:	0f 86 a2 00 00 00    	jbe    802e00 <__umoddi3+0xd8>
  802d5e:	89 c8                	mov    %ecx,%eax
  802d60:	89 f2                	mov    %esi,%edx
  802d62:	f7 f7                	div    %edi
  802d64:	89 d0                	mov    %edx,%eax
  802d66:	31 d2                	xor    %edx,%edx
  802d68:	83 c4 1c             	add    $0x1c,%esp
  802d6b:	5b                   	pop    %ebx
  802d6c:	5e                   	pop    %esi
  802d6d:	5f                   	pop    %edi
  802d6e:	5d                   	pop    %ebp
  802d6f:	c3                   	ret    
  802d70:	39 f0                	cmp    %esi,%eax
  802d72:	0f 87 ac 00 00 00    	ja     802e24 <__umoddi3+0xfc>
  802d78:	0f bd e8             	bsr    %eax,%ebp
  802d7b:	83 f5 1f             	xor    $0x1f,%ebp
  802d7e:	0f 84 ac 00 00 00    	je     802e30 <__umoddi3+0x108>
  802d84:	bf 20 00 00 00       	mov    $0x20,%edi
  802d89:	29 ef                	sub    %ebp,%edi
  802d8b:	89 fe                	mov    %edi,%esi
  802d8d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802d91:	89 e9                	mov    %ebp,%ecx
  802d93:	d3 e0                	shl    %cl,%eax
  802d95:	89 d7                	mov    %edx,%edi
  802d97:	89 f1                	mov    %esi,%ecx
  802d99:	d3 ef                	shr    %cl,%edi
  802d9b:	09 c7                	or     %eax,%edi
  802d9d:	89 e9                	mov    %ebp,%ecx
  802d9f:	d3 e2                	shl    %cl,%edx
  802da1:	89 14 24             	mov    %edx,(%esp)
  802da4:	89 d8                	mov    %ebx,%eax
  802da6:	d3 e0                	shl    %cl,%eax
  802da8:	89 c2                	mov    %eax,%edx
  802daa:	8b 44 24 08          	mov    0x8(%esp),%eax
  802dae:	d3 e0                	shl    %cl,%eax
  802db0:	89 44 24 04          	mov    %eax,0x4(%esp)
  802db4:	8b 44 24 08          	mov    0x8(%esp),%eax
  802db8:	89 f1                	mov    %esi,%ecx
  802dba:	d3 e8                	shr    %cl,%eax
  802dbc:	09 d0                	or     %edx,%eax
  802dbe:	d3 eb                	shr    %cl,%ebx
  802dc0:	89 da                	mov    %ebx,%edx
  802dc2:	f7 f7                	div    %edi
  802dc4:	89 d3                	mov    %edx,%ebx
  802dc6:	f7 24 24             	mull   (%esp)
  802dc9:	89 c6                	mov    %eax,%esi
  802dcb:	89 d1                	mov    %edx,%ecx
  802dcd:	39 d3                	cmp    %edx,%ebx
  802dcf:	0f 82 87 00 00 00    	jb     802e5c <__umoddi3+0x134>
  802dd5:	0f 84 91 00 00 00    	je     802e6c <__umoddi3+0x144>
  802ddb:	8b 54 24 04          	mov    0x4(%esp),%edx
  802ddf:	29 f2                	sub    %esi,%edx
  802de1:	19 cb                	sbb    %ecx,%ebx
  802de3:	89 d8                	mov    %ebx,%eax
  802de5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802de9:	d3 e0                	shl    %cl,%eax
  802deb:	89 e9                	mov    %ebp,%ecx
  802ded:	d3 ea                	shr    %cl,%edx
  802def:	09 d0                	or     %edx,%eax
  802df1:	89 e9                	mov    %ebp,%ecx
  802df3:	d3 eb                	shr    %cl,%ebx
  802df5:	89 da                	mov    %ebx,%edx
  802df7:	83 c4 1c             	add    $0x1c,%esp
  802dfa:	5b                   	pop    %ebx
  802dfb:	5e                   	pop    %esi
  802dfc:	5f                   	pop    %edi
  802dfd:	5d                   	pop    %ebp
  802dfe:	c3                   	ret    
  802dff:	90                   	nop
  802e00:	89 fd                	mov    %edi,%ebp
  802e02:	85 ff                	test   %edi,%edi
  802e04:	75 0b                	jne    802e11 <__umoddi3+0xe9>
  802e06:	b8 01 00 00 00       	mov    $0x1,%eax
  802e0b:	31 d2                	xor    %edx,%edx
  802e0d:	f7 f7                	div    %edi
  802e0f:	89 c5                	mov    %eax,%ebp
  802e11:	89 f0                	mov    %esi,%eax
  802e13:	31 d2                	xor    %edx,%edx
  802e15:	f7 f5                	div    %ebp
  802e17:	89 c8                	mov    %ecx,%eax
  802e19:	f7 f5                	div    %ebp
  802e1b:	89 d0                	mov    %edx,%eax
  802e1d:	e9 44 ff ff ff       	jmp    802d66 <__umoddi3+0x3e>
  802e22:	66 90                	xchg   %ax,%ax
  802e24:	89 c8                	mov    %ecx,%eax
  802e26:	89 f2                	mov    %esi,%edx
  802e28:	83 c4 1c             	add    $0x1c,%esp
  802e2b:	5b                   	pop    %ebx
  802e2c:	5e                   	pop    %esi
  802e2d:	5f                   	pop    %edi
  802e2e:	5d                   	pop    %ebp
  802e2f:	c3                   	ret    
  802e30:	3b 04 24             	cmp    (%esp),%eax
  802e33:	72 06                	jb     802e3b <__umoddi3+0x113>
  802e35:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802e39:	77 0f                	ja     802e4a <__umoddi3+0x122>
  802e3b:	89 f2                	mov    %esi,%edx
  802e3d:	29 f9                	sub    %edi,%ecx
  802e3f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802e43:	89 14 24             	mov    %edx,(%esp)
  802e46:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e4a:	8b 44 24 04          	mov    0x4(%esp),%eax
  802e4e:	8b 14 24             	mov    (%esp),%edx
  802e51:	83 c4 1c             	add    $0x1c,%esp
  802e54:	5b                   	pop    %ebx
  802e55:	5e                   	pop    %esi
  802e56:	5f                   	pop    %edi
  802e57:	5d                   	pop    %ebp
  802e58:	c3                   	ret    
  802e59:	8d 76 00             	lea    0x0(%esi),%esi
  802e5c:	2b 04 24             	sub    (%esp),%eax
  802e5f:	19 fa                	sbb    %edi,%edx
  802e61:	89 d1                	mov    %edx,%ecx
  802e63:	89 c6                	mov    %eax,%esi
  802e65:	e9 71 ff ff ff       	jmp    802ddb <__umoddi3+0xb3>
  802e6a:	66 90                	xchg   %ax,%ax
  802e6c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802e70:	72 ea                	jb     802e5c <__umoddi3+0x134>
  802e72:	89 d9                	mov    %ebx,%ecx
  802e74:	e9 62 ff ff ff       	jmp    802ddb <__umoddi3+0xb3>
