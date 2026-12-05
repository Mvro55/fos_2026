
obj/user/tst_protection_slave1:     file format elf32-i386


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
  800031:	e8 34 01 00 00       	call   80016a <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 58 4e 00 00    	sub    $0x4e58,%esp

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  800041:	a1 20 30 80 00       	mov    0x803020,%eax
  800046:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80004c:	a1 20 30 80 00       	mov    0x803020,%eax
  800051:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800057:	39 c2                	cmp    %eax,%edx
  800059:	72 14                	jb     80006f <_main+0x37>
			panic("Please increase the WS size");
  80005b:	83 ec 04             	sub    $0x4,%esp
  80005e:	68 e0 25 80 00       	push   $0x8025e0
  800063:	6a 0c                	push   $0xc
  800065:	68 fc 25 80 00       	push   $0x8025fc
  80006a:	e8 77 03 00 00       	call   8003e6 <_panic>
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	{
		char initname[10] = "x";
  80006f:	c7 45 e6 78 00 00 00 	movl   $0x78,-0x1a(%ebp)
  800076:	c7 45 ea 00 00 00 00 	movl   $0x0,-0x16(%ebp)
  80007d:	66 c7 45 ee 00 00    	movw   $0x0,-0x12(%ebp)
		char name[10] ;
#define NUM_OF_OBJS 5000
		uint32* vars[NUM_OF_OBJS];
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800083:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80008a:	e9 88 00 00 00       	jmp    800117 <_main+0xdf>
		{
			char index[10];
			ltostr(s, index);
  80008f:	83 ec 08             	sub    $0x8,%esp
  800092:	8d 45 d2             	lea    -0x2e(%ebp),%eax
  800095:	50                   	push   %eax
  800096:	ff 75 f4             	pushl  -0xc(%ebp)
  800099:	e8 44 12 00 00       	call   8012e2 <ltostr>
  80009e:	83 c4 10             	add    $0x10,%esp
			strcconcat(initname, index, name);
  8000a1:	83 ec 04             	sub    $0x4,%esp
  8000a4:	8d 45 dc             	lea    -0x24(%ebp),%eax
  8000a7:	50                   	push   %eax
  8000a8:	8d 45 d2             	lea    -0x2e(%ebp),%eax
  8000ab:	50                   	push   %eax
  8000ac:	8d 45 e6             	lea    -0x1a(%ebp),%eax
  8000af:	50                   	push   %eax
  8000b0:	e8 06 13 00 00       	call   8013bb <strcconcat>
  8000b5:	83 c4 10             	add    $0x10,%esp
			vars[s] = smalloc(name, PAGE_SIZE, 1);
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	6a 01                	push   $0x1
  8000bd:	68 00 10 00 00       	push   $0x1000
  8000c2:	8d 45 dc             	lea    -0x24(%ebp),%eax
  8000c5:	50                   	push   %eax
  8000c6:	e8 89 15 00 00       	call   801654 <smalloc>
  8000cb:	83 c4 10             	add    $0x10,%esp
  8000ce:	89 c2                	mov    %eax,%edx
  8000d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000d3:	89 94 85 b0 b1 ff ff 	mov    %edx,-0x4e50(%ebp,%eax,4)
			*vars[s] = s;
  8000da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000dd:	8b 84 85 b0 b1 ff ff 	mov    -0x4e50(%ebp,%eax,4),%eax
  8000e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000e7:	89 10                	mov    %edx,(%eax)
			if (s % 1000 == 0)
  8000e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000ec:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
  8000f1:	99                   	cltd   
  8000f2:	f7 f9                	idiv   %ecx
  8000f4:	89 d0                	mov    %edx,%eax
  8000f6:	85 c0                	test   %eax,%eax
  8000f8:	75 1a                	jne    800114 <_main+0xdc>
				cprintf_colored(TEXT_light_cyan, "%d creates %d shared objects\n", myEnv->env_id, s);
  8000fa:	a1 20 30 80 00       	mov    0x803020,%eax
  8000ff:	8b 00                	mov    (%eax),%eax
  800101:	ff 75 f4             	pushl  -0xc(%ebp)
  800104:	50                   	push   %eax
  800105:	68 19 26 80 00       	push   $0x802619
  80010a:	6a 0b                	push   $0xb
  80010c:	e8 d0 05 00 00       	call   8006e1 <cprintf_colored>
  800111:	83 c4 10             	add    $0x10,%esp
	{
		char initname[10] = "x";
		char name[10] ;
#define NUM_OF_OBJS 5000
		uint32* vars[NUM_OF_OBJS];
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800114:	ff 45 f4             	incl   -0xc(%ebp)
  800117:	81 7d f4 87 13 00 00 	cmpl   $0x1387,-0xc(%ebp)
  80011e:	0f 8e 6b ff ff ff    	jle    80008f <_main+0x57>
			vars[s] = smalloc(name, PAGE_SIZE, 1);
			*vars[s] = s;
			if (s % 1000 == 0)
				cprintf_colored(TEXT_light_cyan, "%d creates %d shared objects\n", myEnv->env_id, s);
		}
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800124:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80012b:	eb 2c                	jmp    800159 <_main+0x121>
		{
			assert(*vars[s] == s);
  80012d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800130:	8b 84 85 b0 b1 ff ff 	mov    -0x4e50(%ebp,%eax,4),%eax
  800137:	8b 10                	mov    (%eax),%edx
  800139:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80013c:	39 c2                	cmp    %eax,%edx
  80013e:	74 16                	je     800156 <_main+0x11e>
  800140:	68 37 26 80 00       	push   $0x802637
  800145:	68 45 26 80 00       	push   $0x802645
  80014a:	6a 24                	push   $0x24
  80014c:	68 fc 25 80 00       	push   $0x8025fc
  800151:	e8 90 02 00 00       	call   8003e6 <_panic>
			vars[s] = smalloc(name, PAGE_SIZE, 1);
			*vars[s] = s;
			if (s % 1000 == 0)
				cprintf_colored(TEXT_light_cyan, "%d creates %d shared objects\n", myEnv->env_id, s);
		}
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800156:	ff 45 f0             	incl   -0x10(%ebp)
  800159:	81 7d f0 87 13 00 00 	cmpl   $0x1387,-0x10(%ebp)
  800160:	7e cb                	jle    80012d <_main+0xf5>
		{
			assert(*vars[s] == s);
		}
	}

	inctst();
  800162:	e8 49 19 00 00       	call   801ab0 <inctst>
}
  800167:	90                   	nop
  800168:	c9                   	leave  
  800169:	c3                   	ret    

0080016a <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80016a:	55                   	push   %ebp
  80016b:	89 e5                	mov    %esp,%ebp
  80016d:	57                   	push   %edi
  80016e:	56                   	push   %esi
  80016f:	53                   	push   %ebx
  800170:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800176:	e8 2d 18 00 00       	call   8019a8 <sys_getenvindex>
  80017b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80017e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800181:	89 d0                	mov    %edx,%eax
  800183:	c1 e0 03             	shl    $0x3,%eax
  800186:	01 d0                	add    %edx,%eax
  800188:	c1 e0 06             	shl    $0x6,%eax
  80018b:	01 d0                	add    %edx,%eax
  80018d:	c1 e0 03             	shl    $0x3,%eax
  800190:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800195:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80019a:	a1 20 30 80 00       	mov    0x803020,%eax
  80019f:	8a 40 10             	mov    0x10(%eax),%al
  8001a2:	84 c0                	test   %al,%al
  8001a4:	74 0d                	je     8001b3 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001a6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ab:	83 c0 10             	add    $0x10,%eax
  8001ae:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001b3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001b7:	7e 0a                	jle    8001c3 <libmain+0x59>
		binaryname = argv[0];
  8001b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001bc:	8b 00                	mov    (%eax),%eax
  8001be:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8001c3:	83 ec 08             	sub    $0x8,%esp
  8001c6:	ff 75 0c             	pushl  0xc(%ebp)
  8001c9:	ff 75 08             	pushl  0x8(%ebp)
  8001cc:	e8 67 fe ff ff       	call   800038 <_main>
  8001d1:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001d4:	a1 00 30 80 00       	mov    0x803000,%eax
  8001d9:	85 c0                	test   %eax,%eax
  8001db:	0f 84 d3 01 00 00    	je     8003b4 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e1:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001e7:	bb d7 27 80 00       	mov    $0x8027d7,%ebx
  8001ec:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001f1:	89 c7                	mov    %eax,%edi
  8001f3:	89 de                	mov    %ebx,%esi
  8001f5:	89 d1                	mov    %edx,%ecx
  8001f7:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001f9:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001ff:	b9 56 00 00 00       	mov    $0x56,%ecx
  800204:	b0 00                	mov    $0x0,%al
  800206:	89 d7                	mov    %edx,%edi
  800208:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80020a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800211:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800214:	83 ec 08             	sub    $0x8,%esp
  800217:	50                   	push   %eax
  800218:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80021e:	50                   	push   %eax
  80021f:	e8 84 19 00 00       	call   801ba8 <sys_utilities>
  800224:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800227:	e8 04 15 00 00       	call   801730 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80022c:	83 ec 0c             	sub    $0xc,%esp
  80022f:	68 74 26 80 00       	push   $0x802674
  800234:	e8 7b 04 00 00       	call   8006b4 <cprintf>
  800239:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80023c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80023f:	85 c0                	test   %eax,%eax
  800241:	74 58                	je     80029b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800243:	e8 7e 19 00 00       	call   801bc6 <sys_get_optimal_num_faults>
  800248:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800251:	bb 3b 28 80 00       	mov    $0x80283b,%ebx
  800256:	ba 11 00 00 00       	mov    $0x11,%edx
  80025b:	89 c7                	mov    %eax,%edi
  80025d:	89 de                	mov    %ebx,%esi
  80025f:	89 d1                	mov    %edx,%ecx
  800261:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800263:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800266:	b9 53 00 00 00       	mov    $0x53,%ecx
  80026b:	b0 00                	mov    $0x0,%al
  80026d:	89 d7                	mov    %edx,%edi
  80026f:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800271:	83 ec 08             	sub    $0x8,%esp
  800274:	ff 75 dc             	pushl  -0x24(%ebp)
  800277:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80027d:	50                   	push   %eax
  80027e:	e8 25 19 00 00       	call   801ba8 <sys_utilities>
  800283:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800286:	83 ec 08             	sub    $0x8,%esp
  800289:	ff 75 dc             	pushl  -0x24(%ebp)
  80028c:	68 9c 26 80 00       	push   $0x80269c
  800291:	e8 1e 04 00 00       	call   8006b4 <cprintf>
  800296:	83 c4 10             	add    $0x10,%esp
  800299:	eb 59                	jmp    8002f4 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029b:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a0:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002a6:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ab:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002b1:	83 ec 04             	sub    $0x4,%esp
  8002b4:	52                   	push   %edx
  8002b5:	50                   	push   %eax
  8002b6:	68 c0 26 80 00       	push   $0x8026c0
  8002bb:	e8 f4 03 00 00       	call   8006b4 <cprintf>
  8002c0:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c8:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002ce:	a1 20 30 80 00       	mov    0x803020,%eax
  8002d3:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002d9:	a1 20 30 80 00       	mov    0x803020,%eax
  8002de:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002e4:	51                   	push   %ecx
  8002e5:	52                   	push   %edx
  8002e6:	50                   	push   %eax
  8002e7:	68 ec 26 80 00       	push   $0x8026ec
  8002ec:	e8 c3 03 00 00       	call   8006b4 <cprintf>
  8002f1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f4:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f9:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002ff:	83 ec 08             	sub    $0x8,%esp
  800302:	50                   	push   %eax
  800303:	68 49 27 80 00       	push   $0x802749
  800308:	e8 a7 03 00 00       	call   8006b4 <cprintf>
  80030d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800310:	83 ec 0c             	sub    $0xc,%esp
  800313:	68 62 27 80 00       	push   $0x802762
  800318:	e8 97 03 00 00       	call   8006b4 <cprintf>
  80031d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800320:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800327:	eb 28                	jmp    800351 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800329:	a1 20 30 80 00       	mov    0x803020,%eax
  80032e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800331:	81 c2 74 04 00 00    	add    $0x474,%edx
  800337:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80033a:	83 ec 04             	sub    $0x4,%esp
  80033d:	50                   	push   %eax
  80033e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800341:	68 7e 27 80 00       	push   $0x80277e
  800346:	e8 69 03 00 00       	call   8006b4 <cprintf>
  80034b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80034e:	ff 45 e4             	incl   -0x1c(%ebp)
  800351:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800355:	7e d2                	jle    800329 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800357:	83 ec 0c             	sub    $0xc,%esp
  80035a:	68 8d 27 80 00       	push   $0x80278d
  80035f:	e8 50 03 00 00       	call   8006b4 <cprintf>
  800364:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800367:	a1 20 30 80 00       	mov    0x803020,%eax
  80036c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800372:	83 ec 08             	sub    $0x8,%esp
  800375:	50                   	push   %eax
  800376:	68 94 27 80 00       	push   $0x802794
  80037b:	e8 34 03 00 00       	call   8006b4 <cprintf>
  800380:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800383:	a1 20 30 80 00       	mov    0x803020,%eax
  800388:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80038e:	83 ec 08             	sub    $0x8,%esp
  800391:	50                   	push   %eax
  800392:	68 b4 27 80 00       	push   $0x8027b4
  800397:	e8 18 03 00 00       	call   8006b4 <cprintf>
  80039c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80039f:	83 ec 0c             	sub    $0xc,%esp
  8003a2:	68 74 26 80 00       	push   $0x802674
  8003a7:	e8 08 03 00 00       	call   8006b4 <cprintf>
  8003ac:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003af:	e8 96 13 00 00       	call   80174a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003b4:	e8 1f 00 00 00       	call   8003d8 <exit>
}
  8003b9:	90                   	nop
  8003ba:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003bd:	5b                   	pop    %ebx
  8003be:	5e                   	pop    %esi
  8003bf:	5f                   	pop    %edi
  8003c0:	5d                   	pop    %ebp
  8003c1:	c3                   	ret    

008003c2 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003c2:	55                   	push   %ebp
  8003c3:	89 e5                	mov    %esp,%ebp
  8003c5:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003c8:	83 ec 0c             	sub    $0xc,%esp
  8003cb:	6a 00                	push   $0x0
  8003cd:	e8 a2 15 00 00       	call   801974 <sys_destroy_env>
  8003d2:	83 c4 10             	add    $0x10,%esp
}
  8003d5:	90                   	nop
  8003d6:	c9                   	leave  
  8003d7:	c3                   	ret    

008003d8 <exit>:

void
exit(void)
{
  8003d8:	55                   	push   %ebp
  8003d9:	89 e5                	mov    %esp,%ebp
  8003db:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003de:	e8 f7 15 00 00       	call   8019da <sys_exit_env>
}
  8003e3:	90                   	nop
  8003e4:	c9                   	leave  
  8003e5:	c3                   	ret    

008003e6 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003e6:	55                   	push   %ebp
  8003e7:	89 e5                	mov    %esp,%ebp
  8003e9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003ec:	8d 45 10             	lea    0x10(%ebp),%eax
  8003ef:	83 c0 04             	add    $0x4,%eax
  8003f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003f5:	a1 28 31 80 00       	mov    0x803128,%eax
  8003fa:	85 c0                	test   %eax,%eax
  8003fc:	74 16                	je     800414 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003fe:	a1 28 31 80 00       	mov    0x803128,%eax
  800403:	83 ec 08             	sub    $0x8,%esp
  800406:	50                   	push   %eax
  800407:	68 a0 28 80 00       	push   $0x8028a0
  80040c:	e8 a3 02 00 00       	call   8006b4 <cprintf>
  800411:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800414:	a1 04 30 80 00       	mov    0x803004,%eax
  800419:	83 ec 0c             	sub    $0xc,%esp
  80041c:	ff 75 0c             	pushl  0xc(%ebp)
  80041f:	ff 75 08             	pushl  0x8(%ebp)
  800422:	50                   	push   %eax
  800423:	68 a8 28 80 00       	push   $0x8028a8
  800428:	6a 74                	push   $0x74
  80042a:	e8 b2 02 00 00       	call   8006e1 <cprintf_colored>
  80042f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800432:	8b 45 10             	mov    0x10(%ebp),%eax
  800435:	83 ec 08             	sub    $0x8,%esp
  800438:	ff 75 f4             	pushl  -0xc(%ebp)
  80043b:	50                   	push   %eax
  80043c:	e8 04 02 00 00       	call   800645 <vcprintf>
  800441:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800444:	83 ec 08             	sub    $0x8,%esp
  800447:	6a 00                	push   $0x0
  800449:	68 d0 28 80 00       	push   $0x8028d0
  80044e:	e8 f2 01 00 00       	call   800645 <vcprintf>
  800453:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800456:	e8 7d ff ff ff       	call   8003d8 <exit>

	// should not return here
	while (1) ;
  80045b:	eb fe                	jmp    80045b <_panic+0x75>

0080045d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80045d:	55                   	push   %ebp
  80045e:	89 e5                	mov    %esp,%ebp
  800460:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800463:	a1 20 30 80 00       	mov    0x803020,%eax
  800468:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80046e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800471:	39 c2                	cmp    %eax,%edx
  800473:	74 14                	je     800489 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800475:	83 ec 04             	sub    $0x4,%esp
  800478:	68 d4 28 80 00       	push   $0x8028d4
  80047d:	6a 26                	push   $0x26
  80047f:	68 20 29 80 00       	push   $0x802920
  800484:	e8 5d ff ff ff       	call   8003e6 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800489:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800490:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800497:	e9 c5 00 00 00       	jmp    800561 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80049c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80049f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a9:	01 d0                	add    %edx,%eax
  8004ab:	8b 00                	mov    (%eax),%eax
  8004ad:	85 c0                	test   %eax,%eax
  8004af:	75 08                	jne    8004b9 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004b1:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004b4:	e9 a5 00 00 00       	jmp    80055e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004b9:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004c0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004c7:	eb 69                	jmp    800532 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ce:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004d4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004d7:	89 d0                	mov    %edx,%eax
  8004d9:	01 c0                	add    %eax,%eax
  8004db:	01 d0                	add    %edx,%eax
  8004dd:	c1 e0 03             	shl    $0x3,%eax
  8004e0:	01 c8                	add    %ecx,%eax
  8004e2:	8a 40 04             	mov    0x4(%eax),%al
  8004e5:	84 c0                	test   %al,%al
  8004e7:	75 46                	jne    80052f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004e9:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ee:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004f4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004f7:	89 d0                	mov    %edx,%eax
  8004f9:	01 c0                	add    %eax,%eax
  8004fb:	01 d0                	add    %edx,%eax
  8004fd:	c1 e0 03             	shl    $0x3,%eax
  800500:	01 c8                	add    %ecx,%eax
  800502:	8b 00                	mov    (%eax),%eax
  800504:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800507:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80050a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80050f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800511:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800514:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80051b:	8b 45 08             	mov    0x8(%ebp),%eax
  80051e:	01 c8                	add    %ecx,%eax
  800520:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800522:	39 c2                	cmp    %eax,%edx
  800524:	75 09                	jne    80052f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800526:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80052d:	eb 15                	jmp    800544 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80052f:	ff 45 e8             	incl   -0x18(%ebp)
  800532:	a1 20 30 80 00       	mov    0x803020,%eax
  800537:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80053d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800540:	39 c2                	cmp    %eax,%edx
  800542:	77 85                	ja     8004c9 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800544:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800548:	75 14                	jne    80055e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80054a:	83 ec 04             	sub    $0x4,%esp
  80054d:	68 2c 29 80 00       	push   $0x80292c
  800552:	6a 3a                	push   $0x3a
  800554:	68 20 29 80 00       	push   $0x802920
  800559:	e8 88 fe ff ff       	call   8003e6 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80055e:	ff 45 f0             	incl   -0x10(%ebp)
  800561:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800564:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800567:	0f 8c 2f ff ff ff    	jl     80049c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80056d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800574:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80057b:	eb 26                	jmp    8005a3 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80057d:	a1 20 30 80 00       	mov    0x803020,%eax
  800582:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800588:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80058b:	89 d0                	mov    %edx,%eax
  80058d:	01 c0                	add    %eax,%eax
  80058f:	01 d0                	add    %edx,%eax
  800591:	c1 e0 03             	shl    $0x3,%eax
  800594:	01 c8                	add    %ecx,%eax
  800596:	8a 40 04             	mov    0x4(%eax),%al
  800599:	3c 01                	cmp    $0x1,%al
  80059b:	75 03                	jne    8005a0 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80059d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005a0:	ff 45 e0             	incl   -0x20(%ebp)
  8005a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8005a8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b1:	39 c2                	cmp    %eax,%edx
  8005b3:	77 c8                	ja     80057d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005b8:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005bb:	74 14                	je     8005d1 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005bd:	83 ec 04             	sub    $0x4,%esp
  8005c0:	68 80 29 80 00       	push   $0x802980
  8005c5:	6a 44                	push   $0x44
  8005c7:	68 20 29 80 00       	push   $0x802920
  8005cc:	e8 15 fe ff ff       	call   8003e6 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005d1:	90                   	nop
  8005d2:	c9                   	leave  
  8005d3:	c3                   	ret    

008005d4 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005d4:	55                   	push   %ebp
  8005d5:	89 e5                	mov    %esp,%ebp
  8005d7:	53                   	push   %ebx
  8005d8:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005de:	8b 00                	mov    (%eax),%eax
  8005e0:	8d 48 01             	lea    0x1(%eax),%ecx
  8005e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005e6:	89 0a                	mov    %ecx,(%edx)
  8005e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8005eb:	88 d1                	mov    %dl,%cl
  8005ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005f0:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f7:	8b 00                	mov    (%eax),%eax
  8005f9:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005fe:	75 30                	jne    800630 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800600:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800606:	a0 40 30 80 00       	mov    0x803040,%al
  80060b:	0f b6 c0             	movzbl %al,%eax
  80060e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800611:	8b 09                	mov    (%ecx),%ecx
  800613:	89 cb                	mov    %ecx,%ebx
  800615:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800618:	83 c1 08             	add    $0x8,%ecx
  80061b:	52                   	push   %edx
  80061c:	50                   	push   %eax
  80061d:	53                   	push   %ebx
  80061e:	51                   	push   %ecx
  80061f:	e8 c8 10 00 00       	call   8016ec <sys_cputs>
  800624:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800627:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800630:	8b 45 0c             	mov    0xc(%ebp),%eax
  800633:	8b 40 04             	mov    0x4(%eax),%eax
  800636:	8d 50 01             	lea    0x1(%eax),%edx
  800639:	8b 45 0c             	mov    0xc(%ebp),%eax
  80063c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80063f:	90                   	nop
  800640:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800643:	c9                   	leave  
  800644:	c3                   	ret    

00800645 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800645:	55                   	push   %ebp
  800646:	89 e5                	mov    %esp,%ebp
  800648:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80064e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800655:	00 00 00 
	b.cnt = 0;
  800658:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80065f:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800662:	ff 75 0c             	pushl  0xc(%ebp)
  800665:	ff 75 08             	pushl  0x8(%ebp)
  800668:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80066e:	50                   	push   %eax
  80066f:	68 d4 05 80 00       	push   $0x8005d4
  800674:	e8 5a 02 00 00       	call   8008d3 <vprintfmt>
  800679:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80067c:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800682:	a0 40 30 80 00       	mov    0x803040,%al
  800687:	0f b6 c0             	movzbl %al,%eax
  80068a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800690:	52                   	push   %edx
  800691:	50                   	push   %eax
  800692:	51                   	push   %ecx
  800693:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800699:	83 c0 08             	add    $0x8,%eax
  80069c:	50                   	push   %eax
  80069d:	e8 4a 10 00 00       	call   8016ec <sys_cputs>
  8006a2:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006a5:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8006ac:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006b2:	c9                   	leave  
  8006b3:	c3                   	ret    

008006b4 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006b4:	55                   	push   %ebp
  8006b5:	89 e5                	mov    %esp,%ebp
  8006b7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006ba:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8006c1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ca:	83 ec 08             	sub    $0x8,%esp
  8006cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d0:	50                   	push   %eax
  8006d1:	e8 6f ff ff ff       	call   800645 <vcprintf>
  8006d6:	83 c4 10             	add    $0x10,%esp
  8006d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006df:	c9                   	leave  
  8006e0:	c3                   	ret    

008006e1 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006e1:	55                   	push   %ebp
  8006e2:	89 e5                	mov    %esp,%ebp
  8006e4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006e7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f1:	c1 e0 08             	shl    $0x8,%eax
  8006f4:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006f9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006fc:	83 c0 04             	add    $0x4,%eax
  8006ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800702:	8b 45 0c             	mov    0xc(%ebp),%eax
  800705:	83 ec 08             	sub    $0x8,%esp
  800708:	ff 75 f4             	pushl  -0xc(%ebp)
  80070b:	50                   	push   %eax
  80070c:	e8 34 ff ff ff       	call   800645 <vcprintf>
  800711:	83 c4 10             	add    $0x10,%esp
  800714:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800717:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80071e:	07 00 00 

	return cnt;
  800721:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800724:	c9                   	leave  
  800725:	c3                   	ret    

00800726 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800726:	55                   	push   %ebp
  800727:	89 e5                	mov    %esp,%ebp
  800729:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80072c:	e8 ff 0f 00 00       	call   801730 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800731:	8d 45 0c             	lea    0xc(%ebp),%eax
  800734:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800737:	8b 45 08             	mov    0x8(%ebp),%eax
  80073a:	83 ec 08             	sub    $0x8,%esp
  80073d:	ff 75 f4             	pushl  -0xc(%ebp)
  800740:	50                   	push   %eax
  800741:	e8 ff fe ff ff       	call   800645 <vcprintf>
  800746:	83 c4 10             	add    $0x10,%esp
  800749:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80074c:	e8 f9 0f 00 00       	call   80174a <sys_unlock_cons>
	return cnt;
  800751:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800754:	c9                   	leave  
  800755:	c3                   	ret    

00800756 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800756:	55                   	push   %ebp
  800757:	89 e5                	mov    %esp,%ebp
  800759:	53                   	push   %ebx
  80075a:	83 ec 14             	sub    $0x14,%esp
  80075d:	8b 45 10             	mov    0x10(%ebp),%eax
  800760:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800763:	8b 45 14             	mov    0x14(%ebp),%eax
  800766:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800769:	8b 45 18             	mov    0x18(%ebp),%eax
  80076c:	ba 00 00 00 00       	mov    $0x0,%edx
  800771:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800774:	77 55                	ja     8007cb <printnum+0x75>
  800776:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800779:	72 05                	jb     800780 <printnum+0x2a>
  80077b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80077e:	77 4b                	ja     8007cb <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800780:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800783:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800786:	8b 45 18             	mov    0x18(%ebp),%eax
  800789:	ba 00 00 00 00       	mov    $0x0,%edx
  80078e:	52                   	push   %edx
  80078f:	50                   	push   %eax
  800790:	ff 75 f4             	pushl  -0xc(%ebp)
  800793:	ff 75 f0             	pushl  -0x10(%ebp)
  800796:	e8 c5 1b 00 00       	call   802360 <__udivdi3>
  80079b:	83 c4 10             	add    $0x10,%esp
  80079e:	83 ec 04             	sub    $0x4,%esp
  8007a1:	ff 75 20             	pushl  0x20(%ebp)
  8007a4:	53                   	push   %ebx
  8007a5:	ff 75 18             	pushl  0x18(%ebp)
  8007a8:	52                   	push   %edx
  8007a9:	50                   	push   %eax
  8007aa:	ff 75 0c             	pushl  0xc(%ebp)
  8007ad:	ff 75 08             	pushl  0x8(%ebp)
  8007b0:	e8 a1 ff ff ff       	call   800756 <printnum>
  8007b5:	83 c4 20             	add    $0x20,%esp
  8007b8:	eb 1a                	jmp    8007d4 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007ba:	83 ec 08             	sub    $0x8,%esp
  8007bd:	ff 75 0c             	pushl  0xc(%ebp)
  8007c0:	ff 75 20             	pushl  0x20(%ebp)
  8007c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c6:	ff d0                	call   *%eax
  8007c8:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007cb:	ff 4d 1c             	decl   0x1c(%ebp)
  8007ce:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007d2:	7f e6                	jg     8007ba <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007d4:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007d7:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007e2:	53                   	push   %ebx
  8007e3:	51                   	push   %ecx
  8007e4:	52                   	push   %edx
  8007e5:	50                   	push   %eax
  8007e6:	e8 85 1c 00 00       	call   802470 <__umoddi3>
  8007eb:	83 c4 10             	add    $0x10,%esp
  8007ee:	05 f4 2b 80 00       	add    $0x802bf4,%eax
  8007f3:	8a 00                	mov    (%eax),%al
  8007f5:	0f be c0             	movsbl %al,%eax
  8007f8:	83 ec 08             	sub    $0x8,%esp
  8007fb:	ff 75 0c             	pushl  0xc(%ebp)
  8007fe:	50                   	push   %eax
  8007ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800802:	ff d0                	call   *%eax
  800804:	83 c4 10             	add    $0x10,%esp
}
  800807:	90                   	nop
  800808:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80080b:	c9                   	leave  
  80080c:	c3                   	ret    

0080080d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80080d:	55                   	push   %ebp
  80080e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800810:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800814:	7e 1c                	jle    800832 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800816:	8b 45 08             	mov    0x8(%ebp),%eax
  800819:	8b 00                	mov    (%eax),%eax
  80081b:	8d 50 08             	lea    0x8(%eax),%edx
  80081e:	8b 45 08             	mov    0x8(%ebp),%eax
  800821:	89 10                	mov    %edx,(%eax)
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	8b 00                	mov    (%eax),%eax
  800828:	83 e8 08             	sub    $0x8,%eax
  80082b:	8b 50 04             	mov    0x4(%eax),%edx
  80082e:	8b 00                	mov    (%eax),%eax
  800830:	eb 40                	jmp    800872 <getuint+0x65>
	else if (lflag)
  800832:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800836:	74 1e                	je     800856 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800838:	8b 45 08             	mov    0x8(%ebp),%eax
  80083b:	8b 00                	mov    (%eax),%eax
  80083d:	8d 50 04             	lea    0x4(%eax),%edx
  800840:	8b 45 08             	mov    0x8(%ebp),%eax
  800843:	89 10                	mov    %edx,(%eax)
  800845:	8b 45 08             	mov    0x8(%ebp),%eax
  800848:	8b 00                	mov    (%eax),%eax
  80084a:	83 e8 04             	sub    $0x4,%eax
  80084d:	8b 00                	mov    (%eax),%eax
  80084f:	ba 00 00 00 00       	mov    $0x0,%edx
  800854:	eb 1c                	jmp    800872 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800856:	8b 45 08             	mov    0x8(%ebp),%eax
  800859:	8b 00                	mov    (%eax),%eax
  80085b:	8d 50 04             	lea    0x4(%eax),%edx
  80085e:	8b 45 08             	mov    0x8(%ebp),%eax
  800861:	89 10                	mov    %edx,(%eax)
  800863:	8b 45 08             	mov    0x8(%ebp),%eax
  800866:	8b 00                	mov    (%eax),%eax
  800868:	83 e8 04             	sub    $0x4,%eax
  80086b:	8b 00                	mov    (%eax),%eax
  80086d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800872:	5d                   	pop    %ebp
  800873:	c3                   	ret    

00800874 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800874:	55                   	push   %ebp
  800875:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800877:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80087b:	7e 1c                	jle    800899 <getint+0x25>
		return va_arg(*ap, long long);
  80087d:	8b 45 08             	mov    0x8(%ebp),%eax
  800880:	8b 00                	mov    (%eax),%eax
  800882:	8d 50 08             	lea    0x8(%eax),%edx
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	89 10                	mov    %edx,(%eax)
  80088a:	8b 45 08             	mov    0x8(%ebp),%eax
  80088d:	8b 00                	mov    (%eax),%eax
  80088f:	83 e8 08             	sub    $0x8,%eax
  800892:	8b 50 04             	mov    0x4(%eax),%edx
  800895:	8b 00                	mov    (%eax),%eax
  800897:	eb 38                	jmp    8008d1 <getint+0x5d>
	else if (lflag)
  800899:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80089d:	74 1a                	je     8008b9 <getint+0x45>
		return va_arg(*ap, long);
  80089f:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a2:	8b 00                	mov    (%eax),%eax
  8008a4:	8d 50 04             	lea    0x4(%eax),%edx
  8008a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008aa:	89 10                	mov    %edx,(%eax)
  8008ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8008af:	8b 00                	mov    (%eax),%eax
  8008b1:	83 e8 04             	sub    $0x4,%eax
  8008b4:	8b 00                	mov    (%eax),%eax
  8008b6:	99                   	cltd   
  8008b7:	eb 18                	jmp    8008d1 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bc:	8b 00                	mov    (%eax),%eax
  8008be:	8d 50 04             	lea    0x4(%eax),%edx
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	89 10                	mov    %edx,(%eax)
  8008c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c9:	8b 00                	mov    (%eax),%eax
  8008cb:	83 e8 04             	sub    $0x4,%eax
  8008ce:	8b 00                	mov    (%eax),%eax
  8008d0:	99                   	cltd   
}
  8008d1:	5d                   	pop    %ebp
  8008d2:	c3                   	ret    

008008d3 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008d3:	55                   	push   %ebp
  8008d4:	89 e5                	mov    %esp,%ebp
  8008d6:	56                   	push   %esi
  8008d7:	53                   	push   %ebx
  8008d8:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008db:	eb 17                	jmp    8008f4 <vprintfmt+0x21>
			if (ch == '\0')
  8008dd:	85 db                	test   %ebx,%ebx
  8008df:	0f 84 c1 03 00 00    	je     800ca6 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008e5:	83 ec 08             	sub    $0x8,%esp
  8008e8:	ff 75 0c             	pushl  0xc(%ebp)
  8008eb:	53                   	push   %ebx
  8008ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ef:	ff d0                	call   *%eax
  8008f1:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8008f7:	8d 50 01             	lea    0x1(%eax),%edx
  8008fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8008fd:	8a 00                	mov    (%eax),%al
  8008ff:	0f b6 d8             	movzbl %al,%ebx
  800902:	83 fb 25             	cmp    $0x25,%ebx
  800905:	75 d6                	jne    8008dd <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800907:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80090b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800912:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800919:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800920:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800927:	8b 45 10             	mov    0x10(%ebp),%eax
  80092a:	8d 50 01             	lea    0x1(%eax),%edx
  80092d:	89 55 10             	mov    %edx,0x10(%ebp)
  800930:	8a 00                	mov    (%eax),%al
  800932:	0f b6 d8             	movzbl %al,%ebx
  800935:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800938:	83 f8 5b             	cmp    $0x5b,%eax
  80093b:	0f 87 3d 03 00 00    	ja     800c7e <vprintfmt+0x3ab>
  800941:	8b 04 85 18 2c 80 00 	mov    0x802c18(,%eax,4),%eax
  800948:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80094a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80094e:	eb d7                	jmp    800927 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800950:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800954:	eb d1                	jmp    800927 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800956:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80095d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800960:	89 d0                	mov    %edx,%eax
  800962:	c1 e0 02             	shl    $0x2,%eax
  800965:	01 d0                	add    %edx,%eax
  800967:	01 c0                	add    %eax,%eax
  800969:	01 d8                	add    %ebx,%eax
  80096b:	83 e8 30             	sub    $0x30,%eax
  80096e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800971:	8b 45 10             	mov    0x10(%ebp),%eax
  800974:	8a 00                	mov    (%eax),%al
  800976:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800979:	83 fb 2f             	cmp    $0x2f,%ebx
  80097c:	7e 3e                	jle    8009bc <vprintfmt+0xe9>
  80097e:	83 fb 39             	cmp    $0x39,%ebx
  800981:	7f 39                	jg     8009bc <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800983:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800986:	eb d5                	jmp    80095d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800988:	8b 45 14             	mov    0x14(%ebp),%eax
  80098b:	83 c0 04             	add    $0x4,%eax
  80098e:	89 45 14             	mov    %eax,0x14(%ebp)
  800991:	8b 45 14             	mov    0x14(%ebp),%eax
  800994:	83 e8 04             	sub    $0x4,%eax
  800997:	8b 00                	mov    (%eax),%eax
  800999:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80099c:	eb 1f                	jmp    8009bd <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80099e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009a2:	79 83                	jns    800927 <vprintfmt+0x54>
				width = 0;
  8009a4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009ab:	e9 77 ff ff ff       	jmp    800927 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009b0:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009b7:	e9 6b ff ff ff       	jmp    800927 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009bc:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009bd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c1:	0f 89 60 ff ff ff    	jns    800927 <vprintfmt+0x54>
				width = precision, precision = -1;
  8009c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009ca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009cd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009d4:	e9 4e ff ff ff       	jmp    800927 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009d9:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009dc:	e9 46 ff ff ff       	jmp    800927 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009e1:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e4:	83 c0 04             	add    $0x4,%eax
  8009e7:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ea:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ed:	83 e8 04             	sub    $0x4,%eax
  8009f0:	8b 00                	mov    (%eax),%eax
  8009f2:	83 ec 08             	sub    $0x8,%esp
  8009f5:	ff 75 0c             	pushl  0xc(%ebp)
  8009f8:	50                   	push   %eax
  8009f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fc:	ff d0                	call   *%eax
  8009fe:	83 c4 10             	add    $0x10,%esp
			break;
  800a01:	e9 9b 02 00 00       	jmp    800ca1 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a06:	8b 45 14             	mov    0x14(%ebp),%eax
  800a09:	83 c0 04             	add    $0x4,%eax
  800a0c:	89 45 14             	mov    %eax,0x14(%ebp)
  800a0f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a12:	83 e8 04             	sub    $0x4,%eax
  800a15:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a17:	85 db                	test   %ebx,%ebx
  800a19:	79 02                	jns    800a1d <vprintfmt+0x14a>
				err = -err;
  800a1b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a1d:	83 fb 64             	cmp    $0x64,%ebx
  800a20:	7f 0b                	jg     800a2d <vprintfmt+0x15a>
  800a22:	8b 34 9d 60 2a 80 00 	mov    0x802a60(,%ebx,4),%esi
  800a29:	85 f6                	test   %esi,%esi
  800a2b:	75 19                	jne    800a46 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a2d:	53                   	push   %ebx
  800a2e:	68 05 2c 80 00       	push   $0x802c05
  800a33:	ff 75 0c             	pushl  0xc(%ebp)
  800a36:	ff 75 08             	pushl  0x8(%ebp)
  800a39:	e8 70 02 00 00       	call   800cae <printfmt>
  800a3e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a41:	e9 5b 02 00 00       	jmp    800ca1 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a46:	56                   	push   %esi
  800a47:	68 0e 2c 80 00       	push   $0x802c0e
  800a4c:	ff 75 0c             	pushl  0xc(%ebp)
  800a4f:	ff 75 08             	pushl  0x8(%ebp)
  800a52:	e8 57 02 00 00       	call   800cae <printfmt>
  800a57:	83 c4 10             	add    $0x10,%esp
			break;
  800a5a:	e9 42 02 00 00       	jmp    800ca1 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a5f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a62:	83 c0 04             	add    $0x4,%eax
  800a65:	89 45 14             	mov    %eax,0x14(%ebp)
  800a68:	8b 45 14             	mov    0x14(%ebp),%eax
  800a6b:	83 e8 04             	sub    $0x4,%eax
  800a6e:	8b 30                	mov    (%eax),%esi
  800a70:	85 f6                	test   %esi,%esi
  800a72:	75 05                	jne    800a79 <vprintfmt+0x1a6>
				p = "(null)";
  800a74:	be 11 2c 80 00       	mov    $0x802c11,%esi
			if (width > 0 && padc != '-')
  800a79:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a7d:	7e 6d                	jle    800aec <vprintfmt+0x219>
  800a7f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a83:	74 67                	je     800aec <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a85:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a88:	83 ec 08             	sub    $0x8,%esp
  800a8b:	50                   	push   %eax
  800a8c:	56                   	push   %esi
  800a8d:	e8 1e 03 00 00       	call   800db0 <strnlen>
  800a92:	83 c4 10             	add    $0x10,%esp
  800a95:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a98:	eb 16                	jmp    800ab0 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a9a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a9e:	83 ec 08             	sub    $0x8,%esp
  800aa1:	ff 75 0c             	pushl  0xc(%ebp)
  800aa4:	50                   	push   %eax
  800aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa8:	ff d0                	call   *%eax
  800aaa:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800aad:	ff 4d e4             	decl   -0x1c(%ebp)
  800ab0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ab4:	7f e4                	jg     800a9a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ab6:	eb 34                	jmp    800aec <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800ab8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800abc:	74 1c                	je     800ada <vprintfmt+0x207>
  800abe:	83 fb 1f             	cmp    $0x1f,%ebx
  800ac1:	7e 05                	jle    800ac8 <vprintfmt+0x1f5>
  800ac3:	83 fb 7e             	cmp    $0x7e,%ebx
  800ac6:	7e 12                	jle    800ada <vprintfmt+0x207>
					putch('?', putdat);
  800ac8:	83 ec 08             	sub    $0x8,%esp
  800acb:	ff 75 0c             	pushl  0xc(%ebp)
  800ace:	6a 3f                	push   $0x3f
  800ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad3:	ff d0                	call   *%eax
  800ad5:	83 c4 10             	add    $0x10,%esp
  800ad8:	eb 0f                	jmp    800ae9 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ada:	83 ec 08             	sub    $0x8,%esp
  800add:	ff 75 0c             	pushl  0xc(%ebp)
  800ae0:	53                   	push   %ebx
  800ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae4:	ff d0                	call   *%eax
  800ae6:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ae9:	ff 4d e4             	decl   -0x1c(%ebp)
  800aec:	89 f0                	mov    %esi,%eax
  800aee:	8d 70 01             	lea    0x1(%eax),%esi
  800af1:	8a 00                	mov    (%eax),%al
  800af3:	0f be d8             	movsbl %al,%ebx
  800af6:	85 db                	test   %ebx,%ebx
  800af8:	74 24                	je     800b1e <vprintfmt+0x24b>
  800afa:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800afe:	78 b8                	js     800ab8 <vprintfmt+0x1e5>
  800b00:	ff 4d e0             	decl   -0x20(%ebp)
  800b03:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b07:	79 af                	jns    800ab8 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b09:	eb 13                	jmp    800b1e <vprintfmt+0x24b>
				putch(' ', putdat);
  800b0b:	83 ec 08             	sub    $0x8,%esp
  800b0e:	ff 75 0c             	pushl  0xc(%ebp)
  800b11:	6a 20                	push   $0x20
  800b13:	8b 45 08             	mov    0x8(%ebp),%eax
  800b16:	ff d0                	call   *%eax
  800b18:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b1b:	ff 4d e4             	decl   -0x1c(%ebp)
  800b1e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b22:	7f e7                	jg     800b0b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b24:	e9 78 01 00 00       	jmp    800ca1 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b29:	83 ec 08             	sub    $0x8,%esp
  800b2c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b2f:	8d 45 14             	lea    0x14(%ebp),%eax
  800b32:	50                   	push   %eax
  800b33:	e8 3c fd ff ff       	call   800874 <getint>
  800b38:	83 c4 10             	add    $0x10,%esp
  800b3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b3e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b44:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b47:	85 d2                	test   %edx,%edx
  800b49:	79 23                	jns    800b6e <vprintfmt+0x29b>
				putch('-', putdat);
  800b4b:	83 ec 08             	sub    $0x8,%esp
  800b4e:	ff 75 0c             	pushl  0xc(%ebp)
  800b51:	6a 2d                	push   $0x2d
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	ff d0                	call   *%eax
  800b58:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b5e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b61:	f7 d8                	neg    %eax
  800b63:	83 d2 00             	adc    $0x0,%edx
  800b66:	f7 da                	neg    %edx
  800b68:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b6b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b6e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b75:	e9 bc 00 00 00       	jmp    800c36 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b7a:	83 ec 08             	sub    $0x8,%esp
  800b7d:	ff 75 e8             	pushl  -0x18(%ebp)
  800b80:	8d 45 14             	lea    0x14(%ebp),%eax
  800b83:	50                   	push   %eax
  800b84:	e8 84 fc ff ff       	call   80080d <getuint>
  800b89:	83 c4 10             	add    $0x10,%esp
  800b8c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b8f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b92:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b99:	e9 98 00 00 00       	jmp    800c36 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b9e:	83 ec 08             	sub    $0x8,%esp
  800ba1:	ff 75 0c             	pushl  0xc(%ebp)
  800ba4:	6a 58                	push   $0x58
  800ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba9:	ff d0                	call   *%eax
  800bab:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bae:	83 ec 08             	sub    $0x8,%esp
  800bb1:	ff 75 0c             	pushl  0xc(%ebp)
  800bb4:	6a 58                	push   $0x58
  800bb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb9:	ff d0                	call   *%eax
  800bbb:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bbe:	83 ec 08             	sub    $0x8,%esp
  800bc1:	ff 75 0c             	pushl  0xc(%ebp)
  800bc4:	6a 58                	push   $0x58
  800bc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc9:	ff d0                	call   *%eax
  800bcb:	83 c4 10             	add    $0x10,%esp
			break;
  800bce:	e9 ce 00 00 00       	jmp    800ca1 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bd3:	83 ec 08             	sub    $0x8,%esp
  800bd6:	ff 75 0c             	pushl  0xc(%ebp)
  800bd9:	6a 30                	push   $0x30
  800bdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bde:	ff d0                	call   *%eax
  800be0:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800be3:	83 ec 08             	sub    $0x8,%esp
  800be6:	ff 75 0c             	pushl  0xc(%ebp)
  800be9:	6a 78                	push   $0x78
  800beb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bee:	ff d0                	call   *%eax
  800bf0:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bf3:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf6:	83 c0 04             	add    $0x4,%eax
  800bf9:	89 45 14             	mov    %eax,0x14(%ebp)
  800bfc:	8b 45 14             	mov    0x14(%ebp),%eax
  800bff:	83 e8 04             	sub    $0x4,%eax
  800c02:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c04:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c07:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c0e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c15:	eb 1f                	jmp    800c36 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c17:	83 ec 08             	sub    $0x8,%esp
  800c1a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c1d:	8d 45 14             	lea    0x14(%ebp),%eax
  800c20:	50                   	push   %eax
  800c21:	e8 e7 fb ff ff       	call   80080d <getuint>
  800c26:	83 c4 10             	add    $0x10,%esp
  800c29:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c2f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c36:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c3d:	83 ec 04             	sub    $0x4,%esp
  800c40:	52                   	push   %edx
  800c41:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c44:	50                   	push   %eax
  800c45:	ff 75 f4             	pushl  -0xc(%ebp)
  800c48:	ff 75 f0             	pushl  -0x10(%ebp)
  800c4b:	ff 75 0c             	pushl  0xc(%ebp)
  800c4e:	ff 75 08             	pushl  0x8(%ebp)
  800c51:	e8 00 fb ff ff       	call   800756 <printnum>
  800c56:	83 c4 20             	add    $0x20,%esp
			break;
  800c59:	eb 46                	jmp    800ca1 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c5b:	83 ec 08             	sub    $0x8,%esp
  800c5e:	ff 75 0c             	pushl  0xc(%ebp)
  800c61:	53                   	push   %ebx
  800c62:	8b 45 08             	mov    0x8(%ebp),%eax
  800c65:	ff d0                	call   *%eax
  800c67:	83 c4 10             	add    $0x10,%esp
			break;
  800c6a:	eb 35                	jmp    800ca1 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c6c:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c73:	eb 2c                	jmp    800ca1 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c75:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c7c:	eb 23                	jmp    800ca1 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c7e:	83 ec 08             	sub    $0x8,%esp
  800c81:	ff 75 0c             	pushl  0xc(%ebp)
  800c84:	6a 25                	push   $0x25
  800c86:	8b 45 08             	mov    0x8(%ebp),%eax
  800c89:	ff d0                	call   *%eax
  800c8b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c8e:	ff 4d 10             	decl   0x10(%ebp)
  800c91:	eb 03                	jmp    800c96 <vprintfmt+0x3c3>
  800c93:	ff 4d 10             	decl   0x10(%ebp)
  800c96:	8b 45 10             	mov    0x10(%ebp),%eax
  800c99:	48                   	dec    %eax
  800c9a:	8a 00                	mov    (%eax),%al
  800c9c:	3c 25                	cmp    $0x25,%al
  800c9e:	75 f3                	jne    800c93 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ca0:	90                   	nop
		}
	}
  800ca1:	e9 35 fc ff ff       	jmp    8008db <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ca6:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ca7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800caa:	5b                   	pop    %ebx
  800cab:	5e                   	pop    %esi
  800cac:	5d                   	pop    %ebp
  800cad:	c3                   	ret    

00800cae <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cae:	55                   	push   %ebp
  800caf:	89 e5                	mov    %esp,%ebp
  800cb1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cb4:	8d 45 10             	lea    0x10(%ebp),%eax
  800cb7:	83 c0 04             	add    $0x4,%eax
  800cba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cbd:	8b 45 10             	mov    0x10(%ebp),%eax
  800cc0:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc3:	50                   	push   %eax
  800cc4:	ff 75 0c             	pushl  0xc(%ebp)
  800cc7:	ff 75 08             	pushl  0x8(%ebp)
  800cca:	e8 04 fc ff ff       	call   8008d3 <vprintfmt>
  800ccf:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cd2:	90                   	nop
  800cd3:	c9                   	leave  
  800cd4:	c3                   	ret    

00800cd5 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cd5:	55                   	push   %ebp
  800cd6:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdb:	8b 40 08             	mov    0x8(%eax),%eax
  800cde:	8d 50 01             	lea    0x1(%eax),%edx
  800ce1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce4:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ce7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cea:	8b 10                	mov    (%eax),%edx
  800cec:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cef:	8b 40 04             	mov    0x4(%eax),%eax
  800cf2:	39 c2                	cmp    %eax,%edx
  800cf4:	73 12                	jae    800d08 <sprintputch+0x33>
		*b->buf++ = ch;
  800cf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf9:	8b 00                	mov    (%eax),%eax
  800cfb:	8d 48 01             	lea    0x1(%eax),%ecx
  800cfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d01:	89 0a                	mov    %ecx,(%edx)
  800d03:	8b 55 08             	mov    0x8(%ebp),%edx
  800d06:	88 10                	mov    %dl,(%eax)
}
  800d08:	90                   	nop
  800d09:	5d                   	pop    %ebp
  800d0a:	c3                   	ret    

00800d0b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d0b:	55                   	push   %ebp
  800d0c:	89 e5                	mov    %esp,%ebp
  800d0e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d11:	8b 45 08             	mov    0x8(%ebp),%eax
  800d14:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d20:	01 d0                	add    %edx,%eax
  800d22:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d25:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d2c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d30:	74 06                	je     800d38 <vsnprintf+0x2d>
  800d32:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d36:	7f 07                	jg     800d3f <vsnprintf+0x34>
		return -E_INVAL;
  800d38:	b8 03 00 00 00       	mov    $0x3,%eax
  800d3d:	eb 20                	jmp    800d5f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d3f:	ff 75 14             	pushl  0x14(%ebp)
  800d42:	ff 75 10             	pushl  0x10(%ebp)
  800d45:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d48:	50                   	push   %eax
  800d49:	68 d5 0c 80 00       	push   $0x800cd5
  800d4e:	e8 80 fb ff ff       	call   8008d3 <vprintfmt>
  800d53:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d56:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d59:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d5f:	c9                   	leave  
  800d60:	c3                   	ret    

00800d61 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d61:	55                   	push   %ebp
  800d62:	89 e5                	mov    %esp,%ebp
  800d64:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d67:	8d 45 10             	lea    0x10(%ebp),%eax
  800d6a:	83 c0 04             	add    $0x4,%eax
  800d6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d70:	8b 45 10             	mov    0x10(%ebp),%eax
  800d73:	ff 75 f4             	pushl  -0xc(%ebp)
  800d76:	50                   	push   %eax
  800d77:	ff 75 0c             	pushl  0xc(%ebp)
  800d7a:	ff 75 08             	pushl  0x8(%ebp)
  800d7d:	e8 89 ff ff ff       	call   800d0b <vsnprintf>
  800d82:	83 c4 10             	add    $0x10,%esp
  800d85:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d88:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d8b:	c9                   	leave  
  800d8c:	c3                   	ret    

00800d8d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d8d:	55                   	push   %ebp
  800d8e:	89 e5                	mov    %esp,%ebp
  800d90:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d93:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d9a:	eb 06                	jmp    800da2 <strlen+0x15>
		n++;
  800d9c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d9f:	ff 45 08             	incl   0x8(%ebp)
  800da2:	8b 45 08             	mov    0x8(%ebp),%eax
  800da5:	8a 00                	mov    (%eax),%al
  800da7:	84 c0                	test   %al,%al
  800da9:	75 f1                	jne    800d9c <strlen+0xf>
		n++;
	return n;
  800dab:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dae:	c9                   	leave  
  800daf:	c3                   	ret    

00800db0 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800db0:	55                   	push   %ebp
  800db1:	89 e5                	mov    %esp,%ebp
  800db3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800db6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dbd:	eb 09                	jmp    800dc8 <strnlen+0x18>
		n++;
  800dbf:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dc2:	ff 45 08             	incl   0x8(%ebp)
  800dc5:	ff 4d 0c             	decl   0xc(%ebp)
  800dc8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dcc:	74 09                	je     800dd7 <strnlen+0x27>
  800dce:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd1:	8a 00                	mov    (%eax),%al
  800dd3:	84 c0                	test   %al,%al
  800dd5:	75 e8                	jne    800dbf <strnlen+0xf>
		n++;
	return n;
  800dd7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dda:	c9                   	leave  
  800ddb:	c3                   	ret    

00800ddc <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ddc:	55                   	push   %ebp
  800ddd:	89 e5                	mov    %esp,%ebp
  800ddf:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800de2:	8b 45 08             	mov    0x8(%ebp),%eax
  800de5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800de8:	90                   	nop
  800de9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dec:	8d 50 01             	lea    0x1(%eax),%edx
  800def:	89 55 08             	mov    %edx,0x8(%ebp)
  800df2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dfb:	8a 12                	mov    (%edx),%dl
  800dfd:	88 10                	mov    %dl,(%eax)
  800dff:	8a 00                	mov    (%eax),%al
  800e01:	84 c0                	test   %al,%al
  800e03:	75 e4                	jne    800de9 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e05:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e08:	c9                   	leave  
  800e09:	c3                   	ret    

00800e0a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e0a:	55                   	push   %ebp
  800e0b:	89 e5                	mov    %esp,%ebp
  800e0d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e16:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e1d:	eb 1f                	jmp    800e3e <strncpy+0x34>
		*dst++ = *src;
  800e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e22:	8d 50 01             	lea    0x1(%eax),%edx
  800e25:	89 55 08             	mov    %edx,0x8(%ebp)
  800e28:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e2b:	8a 12                	mov    (%edx),%dl
  800e2d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e32:	8a 00                	mov    (%eax),%al
  800e34:	84 c0                	test   %al,%al
  800e36:	74 03                	je     800e3b <strncpy+0x31>
			src++;
  800e38:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e3b:	ff 45 fc             	incl   -0x4(%ebp)
  800e3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e41:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e44:	72 d9                	jb     800e1f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e46:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e49:	c9                   	leave  
  800e4a:	c3                   	ret    

00800e4b <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e4b:	55                   	push   %ebp
  800e4c:	89 e5                	mov    %esp,%ebp
  800e4e:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e5b:	74 30                	je     800e8d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e5d:	eb 16                	jmp    800e75 <strlcpy+0x2a>
			*dst++ = *src++;
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	8d 50 01             	lea    0x1(%eax),%edx
  800e65:	89 55 08             	mov    %edx,0x8(%ebp)
  800e68:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e6b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e6e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e71:	8a 12                	mov    (%edx),%dl
  800e73:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e75:	ff 4d 10             	decl   0x10(%ebp)
  800e78:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e7c:	74 09                	je     800e87 <strlcpy+0x3c>
  800e7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e81:	8a 00                	mov    (%eax),%al
  800e83:	84 c0                	test   %al,%al
  800e85:	75 d8                	jne    800e5f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e87:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e8d:	8b 55 08             	mov    0x8(%ebp),%edx
  800e90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e93:	29 c2                	sub    %eax,%edx
  800e95:	89 d0                	mov    %edx,%eax
}
  800e97:	c9                   	leave  
  800e98:	c3                   	ret    

00800e99 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e99:	55                   	push   %ebp
  800e9a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e9c:	eb 06                	jmp    800ea4 <strcmp+0xb>
		p++, q++;
  800e9e:	ff 45 08             	incl   0x8(%ebp)
  800ea1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	8a 00                	mov    (%eax),%al
  800ea9:	84 c0                	test   %al,%al
  800eab:	74 0e                	je     800ebb <strcmp+0x22>
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	8a 10                	mov    (%eax),%dl
  800eb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	38 c2                	cmp    %al,%dl
  800eb9:	74 e3                	je     800e9e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 00                	mov    (%eax),%al
  800ec0:	0f b6 d0             	movzbl %al,%edx
  800ec3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec6:	8a 00                	mov    (%eax),%al
  800ec8:	0f b6 c0             	movzbl %al,%eax
  800ecb:	29 c2                	sub    %eax,%edx
  800ecd:	89 d0                	mov    %edx,%eax
}
  800ecf:	5d                   	pop    %ebp
  800ed0:	c3                   	ret    

00800ed1 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ed1:	55                   	push   %ebp
  800ed2:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ed4:	eb 09                	jmp    800edf <strncmp+0xe>
		n--, p++, q++;
  800ed6:	ff 4d 10             	decl   0x10(%ebp)
  800ed9:	ff 45 08             	incl   0x8(%ebp)
  800edc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800edf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee3:	74 17                	je     800efc <strncmp+0x2b>
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	8a 00                	mov    (%eax),%al
  800eea:	84 c0                	test   %al,%al
  800eec:	74 0e                	je     800efc <strncmp+0x2b>
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	8a 10                	mov    (%eax),%dl
  800ef3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef6:	8a 00                	mov    (%eax),%al
  800ef8:	38 c2                	cmp    %al,%dl
  800efa:	74 da                	je     800ed6 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800efc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f00:	75 07                	jne    800f09 <strncmp+0x38>
		return 0;
  800f02:	b8 00 00 00 00       	mov    $0x0,%eax
  800f07:	eb 14                	jmp    800f1d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	8a 00                	mov    (%eax),%al
  800f0e:	0f b6 d0             	movzbl %al,%edx
  800f11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f14:	8a 00                	mov    (%eax),%al
  800f16:	0f b6 c0             	movzbl %al,%eax
  800f19:	29 c2                	sub    %eax,%edx
  800f1b:	89 d0                	mov    %edx,%eax
}
  800f1d:	5d                   	pop    %ebp
  800f1e:	c3                   	ret    

00800f1f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f1f:	55                   	push   %ebp
  800f20:	89 e5                	mov    %esp,%ebp
  800f22:	83 ec 04             	sub    $0x4,%esp
  800f25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f28:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f2b:	eb 12                	jmp    800f3f <strchr+0x20>
		if (*s == c)
  800f2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f30:	8a 00                	mov    (%eax),%al
  800f32:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f35:	75 05                	jne    800f3c <strchr+0x1d>
			return (char *) s;
  800f37:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3a:	eb 11                	jmp    800f4d <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f3c:	ff 45 08             	incl   0x8(%ebp)
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	8a 00                	mov    (%eax),%al
  800f44:	84 c0                	test   %al,%al
  800f46:	75 e5                	jne    800f2d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f48:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f4d:	c9                   	leave  
  800f4e:	c3                   	ret    

00800f4f <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f4f:	55                   	push   %ebp
  800f50:	89 e5                	mov    %esp,%ebp
  800f52:	83 ec 04             	sub    $0x4,%esp
  800f55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f58:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f5b:	eb 0d                	jmp    800f6a <strfind+0x1b>
		if (*s == c)
  800f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f60:	8a 00                	mov    (%eax),%al
  800f62:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f65:	74 0e                	je     800f75 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f67:	ff 45 08             	incl   0x8(%ebp)
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	8a 00                	mov    (%eax),%al
  800f6f:	84 c0                	test   %al,%al
  800f71:	75 ea                	jne    800f5d <strfind+0xe>
  800f73:	eb 01                	jmp    800f76 <strfind+0x27>
		if (*s == c)
			break;
  800f75:	90                   	nop
	return (char *) s;
  800f76:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f79:	c9                   	leave  
  800f7a:	c3                   	ret    

00800f7b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f7b:	55                   	push   %ebp
  800f7c:	89 e5                	mov    %esp,%ebp
  800f7e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f81:	8b 45 08             	mov    0x8(%ebp),%eax
  800f84:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f87:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8b:	76 63                	jbe    800ff0 <memset+0x75>
		uint64 data_block = c;
  800f8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f90:	99                   	cltd   
  800f91:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f94:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f9d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fa1:	c1 e0 08             	shl    $0x8,%eax
  800fa4:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fa7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800faa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb0:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fb4:	c1 e0 10             	shl    $0x10,%eax
  800fb7:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fba:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc3:	89 c2                	mov    %eax,%edx
  800fc5:	b8 00 00 00 00       	mov    $0x0,%eax
  800fca:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fcd:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fd0:	eb 18                	jmp    800fea <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fd2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fd5:	8d 41 08             	lea    0x8(%ecx),%eax
  800fd8:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe1:	89 01                	mov    %eax,(%ecx)
  800fe3:	89 51 04             	mov    %edx,0x4(%ecx)
  800fe6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fea:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fee:	77 e2                	ja     800fd2 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ff0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff4:	74 23                	je     801019 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ff6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ffc:	eb 0e                	jmp    80100c <memset+0x91>
			*p8++ = (uint8)c;
  800ffe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801001:	8d 50 01             	lea    0x1(%eax),%edx
  801004:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801007:	8b 55 0c             	mov    0xc(%ebp),%edx
  80100a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80100c:	8b 45 10             	mov    0x10(%ebp),%eax
  80100f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801012:	89 55 10             	mov    %edx,0x10(%ebp)
  801015:	85 c0                	test   %eax,%eax
  801017:	75 e5                	jne    800ffe <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801019:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80101c:	c9                   	leave  
  80101d:	c3                   	ret    

0080101e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80101e:	55                   	push   %ebp
  80101f:	89 e5                	mov    %esp,%ebp
  801021:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801024:	8b 45 0c             	mov    0xc(%ebp),%eax
  801027:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80102a:	8b 45 08             	mov    0x8(%ebp),%eax
  80102d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801030:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801034:	76 24                	jbe    80105a <memcpy+0x3c>
		while(n >= 8){
  801036:	eb 1c                	jmp    801054 <memcpy+0x36>
			*d64 = *s64;
  801038:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80103b:	8b 50 04             	mov    0x4(%eax),%edx
  80103e:	8b 00                	mov    (%eax),%eax
  801040:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801043:	89 01                	mov    %eax,(%ecx)
  801045:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801048:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80104c:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801050:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801054:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801058:	77 de                	ja     801038 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80105a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80105e:	74 31                	je     801091 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801060:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801063:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801066:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801069:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80106c:	eb 16                	jmp    801084 <memcpy+0x66>
			*d8++ = *s8++;
  80106e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801071:	8d 50 01             	lea    0x1(%eax),%edx
  801074:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801077:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80107d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801080:	8a 12                	mov    (%edx),%dl
  801082:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801084:	8b 45 10             	mov    0x10(%ebp),%eax
  801087:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108a:	89 55 10             	mov    %edx,0x10(%ebp)
  80108d:	85 c0                	test   %eax,%eax
  80108f:	75 dd                	jne    80106e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801091:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801094:	c9                   	leave  
  801095:	c3                   	ret    

00801096 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801096:	55                   	push   %ebp
  801097:	89 e5                	mov    %esp,%ebp
  801099:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80109c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ab:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010ae:	73 50                	jae    801100 <memmove+0x6a>
  8010b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b6:	01 d0                	add    %edx,%eax
  8010b8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010bb:	76 43                	jbe    801100 <memmove+0x6a>
		s += n;
  8010bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c0:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c6:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010c9:	eb 10                	jmp    8010db <memmove+0x45>
			*--d = *--s;
  8010cb:	ff 4d f8             	decl   -0x8(%ebp)
  8010ce:	ff 4d fc             	decl   -0x4(%ebp)
  8010d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d4:	8a 10                	mov    (%eax),%dl
  8010d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d9:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010db:	8b 45 10             	mov    0x10(%ebp),%eax
  8010de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010e1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e4:	85 c0                	test   %eax,%eax
  8010e6:	75 e3                	jne    8010cb <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010e8:	eb 23                	jmp    80110d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ed:	8d 50 01             	lea    0x1(%eax),%edx
  8010f0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010f3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010f6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010f9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010fc:	8a 12                	mov    (%edx),%dl
  8010fe:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801100:	8b 45 10             	mov    0x10(%ebp),%eax
  801103:	8d 50 ff             	lea    -0x1(%eax),%edx
  801106:	89 55 10             	mov    %edx,0x10(%ebp)
  801109:	85 c0                	test   %eax,%eax
  80110b:	75 dd                	jne    8010ea <memmove+0x54>
			*d++ = *s++;

	return dst;
  80110d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801110:	c9                   	leave  
  801111:	c3                   	ret    

00801112 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801112:	55                   	push   %ebp
  801113:	89 e5                	mov    %esp,%ebp
  801115:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801118:	8b 45 08             	mov    0x8(%ebp),%eax
  80111b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80111e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801121:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801124:	eb 2a                	jmp    801150 <memcmp+0x3e>
		if (*s1 != *s2)
  801126:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801129:	8a 10                	mov    (%eax),%dl
  80112b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80112e:	8a 00                	mov    (%eax),%al
  801130:	38 c2                	cmp    %al,%dl
  801132:	74 16                	je     80114a <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801134:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801137:	8a 00                	mov    (%eax),%al
  801139:	0f b6 d0             	movzbl %al,%edx
  80113c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113f:	8a 00                	mov    (%eax),%al
  801141:	0f b6 c0             	movzbl %al,%eax
  801144:	29 c2                	sub    %eax,%edx
  801146:	89 d0                	mov    %edx,%eax
  801148:	eb 18                	jmp    801162 <memcmp+0x50>
		s1++, s2++;
  80114a:	ff 45 fc             	incl   -0x4(%ebp)
  80114d:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801150:	8b 45 10             	mov    0x10(%ebp),%eax
  801153:	8d 50 ff             	lea    -0x1(%eax),%edx
  801156:	89 55 10             	mov    %edx,0x10(%ebp)
  801159:	85 c0                	test   %eax,%eax
  80115b:	75 c9                	jne    801126 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80115d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801162:	c9                   	leave  
  801163:	c3                   	ret    

00801164 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801164:	55                   	push   %ebp
  801165:	89 e5                	mov    %esp,%ebp
  801167:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80116a:	8b 55 08             	mov    0x8(%ebp),%edx
  80116d:	8b 45 10             	mov    0x10(%ebp),%eax
  801170:	01 d0                	add    %edx,%eax
  801172:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801175:	eb 15                	jmp    80118c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801177:	8b 45 08             	mov    0x8(%ebp),%eax
  80117a:	8a 00                	mov    (%eax),%al
  80117c:	0f b6 d0             	movzbl %al,%edx
  80117f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801182:	0f b6 c0             	movzbl %al,%eax
  801185:	39 c2                	cmp    %eax,%edx
  801187:	74 0d                	je     801196 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801189:	ff 45 08             	incl   0x8(%ebp)
  80118c:	8b 45 08             	mov    0x8(%ebp),%eax
  80118f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801192:	72 e3                	jb     801177 <memfind+0x13>
  801194:	eb 01                	jmp    801197 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801196:	90                   	nop
	return (void *) s;
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119a:	c9                   	leave  
  80119b:	c3                   	ret    

0080119c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80119c:	55                   	push   %ebp
  80119d:	89 e5                	mov    %esp,%ebp
  80119f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011a2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011a9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b0:	eb 03                	jmp    8011b5 <strtol+0x19>
		s++;
  8011b2:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b8:	8a 00                	mov    (%eax),%al
  8011ba:	3c 20                	cmp    $0x20,%al
  8011bc:	74 f4                	je     8011b2 <strtol+0x16>
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	3c 09                	cmp    $0x9,%al
  8011c5:	74 eb                	je     8011b2 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ca:	8a 00                	mov    (%eax),%al
  8011cc:	3c 2b                	cmp    $0x2b,%al
  8011ce:	75 05                	jne    8011d5 <strtol+0x39>
		s++;
  8011d0:	ff 45 08             	incl   0x8(%ebp)
  8011d3:	eb 13                	jmp    8011e8 <strtol+0x4c>
	else if (*s == '-')
  8011d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d8:	8a 00                	mov    (%eax),%al
  8011da:	3c 2d                	cmp    $0x2d,%al
  8011dc:	75 0a                	jne    8011e8 <strtol+0x4c>
		s++, neg = 1;
  8011de:	ff 45 08             	incl   0x8(%ebp)
  8011e1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011e8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ec:	74 06                	je     8011f4 <strtol+0x58>
  8011ee:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011f2:	75 20                	jne    801214 <strtol+0x78>
  8011f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f7:	8a 00                	mov    (%eax),%al
  8011f9:	3c 30                	cmp    $0x30,%al
  8011fb:	75 17                	jne    801214 <strtol+0x78>
  8011fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801200:	40                   	inc    %eax
  801201:	8a 00                	mov    (%eax),%al
  801203:	3c 78                	cmp    $0x78,%al
  801205:	75 0d                	jne    801214 <strtol+0x78>
		s += 2, base = 16;
  801207:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80120b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801212:	eb 28                	jmp    80123c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801214:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801218:	75 15                	jne    80122f <strtol+0x93>
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	3c 30                	cmp    $0x30,%al
  801221:	75 0c                	jne    80122f <strtol+0x93>
		s++, base = 8;
  801223:	ff 45 08             	incl   0x8(%ebp)
  801226:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80122d:	eb 0d                	jmp    80123c <strtol+0xa0>
	else if (base == 0)
  80122f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801233:	75 07                	jne    80123c <strtol+0xa0>
		base = 10;
  801235:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	3c 2f                	cmp    $0x2f,%al
  801243:	7e 19                	jle    80125e <strtol+0xc2>
  801245:	8b 45 08             	mov    0x8(%ebp),%eax
  801248:	8a 00                	mov    (%eax),%al
  80124a:	3c 39                	cmp    $0x39,%al
  80124c:	7f 10                	jg     80125e <strtol+0xc2>
			dig = *s - '0';
  80124e:	8b 45 08             	mov    0x8(%ebp),%eax
  801251:	8a 00                	mov    (%eax),%al
  801253:	0f be c0             	movsbl %al,%eax
  801256:	83 e8 30             	sub    $0x30,%eax
  801259:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80125c:	eb 42                	jmp    8012a0 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80125e:	8b 45 08             	mov    0x8(%ebp),%eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	3c 60                	cmp    $0x60,%al
  801265:	7e 19                	jle    801280 <strtol+0xe4>
  801267:	8b 45 08             	mov    0x8(%ebp),%eax
  80126a:	8a 00                	mov    (%eax),%al
  80126c:	3c 7a                	cmp    $0x7a,%al
  80126e:	7f 10                	jg     801280 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801270:	8b 45 08             	mov    0x8(%ebp),%eax
  801273:	8a 00                	mov    (%eax),%al
  801275:	0f be c0             	movsbl %al,%eax
  801278:	83 e8 57             	sub    $0x57,%eax
  80127b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80127e:	eb 20                	jmp    8012a0 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	8a 00                	mov    (%eax),%al
  801285:	3c 40                	cmp    $0x40,%al
  801287:	7e 39                	jle    8012c2 <strtol+0x126>
  801289:	8b 45 08             	mov    0x8(%ebp),%eax
  80128c:	8a 00                	mov    (%eax),%al
  80128e:	3c 5a                	cmp    $0x5a,%al
  801290:	7f 30                	jg     8012c2 <strtol+0x126>
			dig = *s - 'A' + 10;
  801292:	8b 45 08             	mov    0x8(%ebp),%eax
  801295:	8a 00                	mov    (%eax),%al
  801297:	0f be c0             	movsbl %al,%eax
  80129a:	83 e8 37             	sub    $0x37,%eax
  80129d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012a6:	7d 19                	jge    8012c1 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012a8:	ff 45 08             	incl   0x8(%ebp)
  8012ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ae:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012b2:	89 c2                	mov    %eax,%edx
  8012b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012b7:	01 d0                	add    %edx,%eax
  8012b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012bc:	e9 7b ff ff ff       	jmp    80123c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012c1:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012c2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012c6:	74 08                	je     8012d0 <strtol+0x134>
		*endptr = (char *) s;
  8012c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ce:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012d0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d4:	74 07                	je     8012dd <strtol+0x141>
  8012d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d9:	f7 d8                	neg    %eax
  8012db:	eb 03                	jmp    8012e0 <strtol+0x144>
  8012dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012e0:	c9                   	leave  
  8012e1:	c3                   	ret    

008012e2 <ltostr>:

void
ltostr(long value, char *str)
{
  8012e2:	55                   	push   %ebp
  8012e3:	89 e5                	mov    %esp,%ebp
  8012e5:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012ef:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012f6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012fa:	79 13                	jns    80130f <ltostr+0x2d>
	{
		neg = 1;
  8012fc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801303:	8b 45 0c             	mov    0xc(%ebp),%eax
  801306:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801309:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80130c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80130f:	8b 45 08             	mov    0x8(%ebp),%eax
  801312:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801317:	99                   	cltd   
  801318:	f7 f9                	idiv   %ecx
  80131a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80131d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801320:	8d 50 01             	lea    0x1(%eax),%edx
  801323:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801326:	89 c2                	mov    %eax,%edx
  801328:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132b:	01 d0                	add    %edx,%eax
  80132d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801330:	83 c2 30             	add    $0x30,%edx
  801333:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801335:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801338:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80133d:	f7 e9                	imul   %ecx
  80133f:	c1 fa 02             	sar    $0x2,%edx
  801342:	89 c8                	mov    %ecx,%eax
  801344:	c1 f8 1f             	sar    $0x1f,%eax
  801347:	29 c2                	sub    %eax,%edx
  801349:	89 d0                	mov    %edx,%eax
  80134b:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80134e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801352:	75 bb                	jne    80130f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801354:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80135b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80135e:	48                   	dec    %eax
  80135f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801362:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801366:	74 3d                	je     8013a5 <ltostr+0xc3>
		start = 1 ;
  801368:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80136f:	eb 34                	jmp    8013a5 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801371:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801374:	8b 45 0c             	mov    0xc(%ebp),%eax
  801377:	01 d0                	add    %edx,%eax
  801379:	8a 00                	mov    (%eax),%al
  80137b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80137e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801381:	8b 45 0c             	mov    0xc(%ebp),%eax
  801384:	01 c2                	add    %eax,%edx
  801386:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801389:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138c:	01 c8                	add    %ecx,%eax
  80138e:	8a 00                	mov    (%eax),%al
  801390:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801392:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801395:	8b 45 0c             	mov    0xc(%ebp),%eax
  801398:	01 c2                	add    %eax,%edx
  80139a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80139d:	88 02                	mov    %al,(%edx)
		start++ ;
  80139f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013a2:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013a8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013ab:	7c c4                	jl     801371 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013ad:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b3:	01 d0                	add    %edx,%eax
  8013b5:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013b8:	90                   	nop
  8013b9:	c9                   	leave  
  8013ba:	c3                   	ret    

008013bb <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013bb:	55                   	push   %ebp
  8013bc:	89 e5                	mov    %esp,%ebp
  8013be:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013c1:	ff 75 08             	pushl  0x8(%ebp)
  8013c4:	e8 c4 f9 ff ff       	call   800d8d <strlen>
  8013c9:	83 c4 04             	add    $0x4,%esp
  8013cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013cf:	ff 75 0c             	pushl  0xc(%ebp)
  8013d2:	e8 b6 f9 ff ff       	call   800d8d <strlen>
  8013d7:	83 c4 04             	add    $0x4,%esp
  8013da:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013eb:	eb 17                	jmp    801404 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013ed:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f3:	01 c2                	add    %eax,%edx
  8013f5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fb:	01 c8                	add    %ecx,%eax
  8013fd:	8a 00                	mov    (%eax),%al
  8013ff:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801401:	ff 45 fc             	incl   -0x4(%ebp)
  801404:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801407:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80140a:	7c e1                	jl     8013ed <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80140c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801413:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80141a:	eb 1f                	jmp    80143b <strcconcat+0x80>
		final[s++] = str2[i] ;
  80141c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80141f:	8d 50 01             	lea    0x1(%eax),%edx
  801422:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801425:	89 c2                	mov    %eax,%edx
  801427:	8b 45 10             	mov    0x10(%ebp),%eax
  80142a:	01 c2                	add    %eax,%edx
  80142c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80142f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801432:	01 c8                	add    %ecx,%eax
  801434:	8a 00                	mov    (%eax),%al
  801436:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801438:	ff 45 f8             	incl   -0x8(%ebp)
  80143b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80143e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801441:	7c d9                	jl     80141c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801443:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801446:	8b 45 10             	mov    0x10(%ebp),%eax
  801449:	01 d0                	add    %edx,%eax
  80144b:	c6 00 00             	movb   $0x0,(%eax)
}
  80144e:	90                   	nop
  80144f:	c9                   	leave  
  801450:	c3                   	ret    

00801451 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801451:	55                   	push   %ebp
  801452:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801454:	8b 45 14             	mov    0x14(%ebp),%eax
  801457:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80145d:	8b 45 14             	mov    0x14(%ebp),%eax
  801460:	8b 00                	mov    (%eax),%eax
  801462:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801469:	8b 45 10             	mov    0x10(%ebp),%eax
  80146c:	01 d0                	add    %edx,%eax
  80146e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801474:	eb 0c                	jmp    801482 <strsplit+0x31>
			*string++ = 0;
  801476:	8b 45 08             	mov    0x8(%ebp),%eax
  801479:	8d 50 01             	lea    0x1(%eax),%edx
  80147c:	89 55 08             	mov    %edx,0x8(%ebp)
  80147f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801482:	8b 45 08             	mov    0x8(%ebp),%eax
  801485:	8a 00                	mov    (%eax),%al
  801487:	84 c0                	test   %al,%al
  801489:	74 18                	je     8014a3 <strsplit+0x52>
  80148b:	8b 45 08             	mov    0x8(%ebp),%eax
  80148e:	8a 00                	mov    (%eax),%al
  801490:	0f be c0             	movsbl %al,%eax
  801493:	50                   	push   %eax
  801494:	ff 75 0c             	pushl  0xc(%ebp)
  801497:	e8 83 fa ff ff       	call   800f1f <strchr>
  80149c:	83 c4 08             	add    $0x8,%esp
  80149f:	85 c0                	test   %eax,%eax
  8014a1:	75 d3                	jne    801476 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a6:	8a 00                	mov    (%eax),%al
  8014a8:	84 c0                	test   %al,%al
  8014aa:	74 5a                	je     801506 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8014af:	8b 00                	mov    (%eax),%eax
  8014b1:	83 f8 0f             	cmp    $0xf,%eax
  8014b4:	75 07                	jne    8014bd <strsplit+0x6c>
		{
			return 0;
  8014b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8014bb:	eb 66                	jmp    801523 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c0:	8b 00                	mov    (%eax),%eax
  8014c2:	8d 48 01             	lea    0x1(%eax),%ecx
  8014c5:	8b 55 14             	mov    0x14(%ebp),%edx
  8014c8:	89 0a                	mov    %ecx,(%edx)
  8014ca:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d4:	01 c2                	add    %eax,%edx
  8014d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d9:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014db:	eb 03                	jmp    8014e0 <strsplit+0x8f>
			string++;
  8014dd:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e3:	8a 00                	mov    (%eax),%al
  8014e5:	84 c0                	test   %al,%al
  8014e7:	74 8b                	je     801474 <strsplit+0x23>
  8014e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ec:	8a 00                	mov    (%eax),%al
  8014ee:	0f be c0             	movsbl %al,%eax
  8014f1:	50                   	push   %eax
  8014f2:	ff 75 0c             	pushl  0xc(%ebp)
  8014f5:	e8 25 fa ff ff       	call   800f1f <strchr>
  8014fa:	83 c4 08             	add    $0x8,%esp
  8014fd:	85 c0                	test   %eax,%eax
  8014ff:	74 dc                	je     8014dd <strsplit+0x8c>
			string++;
	}
  801501:	e9 6e ff ff ff       	jmp    801474 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801506:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801507:	8b 45 14             	mov    0x14(%ebp),%eax
  80150a:	8b 00                	mov    (%eax),%eax
  80150c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801513:	8b 45 10             	mov    0x10(%ebp),%eax
  801516:	01 d0                	add    %edx,%eax
  801518:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80151e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801523:	c9                   	leave  
  801524:	c3                   	ret    

00801525 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801525:	55                   	push   %ebp
  801526:	89 e5                	mov    %esp,%ebp
  801528:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801531:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801538:	eb 4a                	jmp    801584 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80153a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80153d:	8b 45 08             	mov    0x8(%ebp),%eax
  801540:	01 c2                	add    %eax,%edx
  801542:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801545:	8b 45 0c             	mov    0xc(%ebp),%eax
  801548:	01 c8                	add    %ecx,%eax
  80154a:	8a 00                	mov    (%eax),%al
  80154c:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80154e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801551:	8b 45 0c             	mov    0xc(%ebp),%eax
  801554:	01 d0                	add    %edx,%eax
  801556:	8a 00                	mov    (%eax),%al
  801558:	3c 40                	cmp    $0x40,%al
  80155a:	7e 25                	jle    801581 <str2lower+0x5c>
  80155c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801562:	01 d0                	add    %edx,%eax
  801564:	8a 00                	mov    (%eax),%al
  801566:	3c 5a                	cmp    $0x5a,%al
  801568:	7f 17                	jg     801581 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80156a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80156d:	8b 45 08             	mov    0x8(%ebp),%eax
  801570:	01 d0                	add    %edx,%eax
  801572:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801575:	8b 55 08             	mov    0x8(%ebp),%edx
  801578:	01 ca                	add    %ecx,%edx
  80157a:	8a 12                	mov    (%edx),%dl
  80157c:	83 c2 20             	add    $0x20,%edx
  80157f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801581:	ff 45 fc             	incl   -0x4(%ebp)
  801584:	ff 75 0c             	pushl  0xc(%ebp)
  801587:	e8 01 f8 ff ff       	call   800d8d <strlen>
  80158c:	83 c4 04             	add    $0x4,%esp
  80158f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801592:	7f a6                	jg     80153a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801594:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801597:	c9                   	leave  
  801598:	c3                   	ret    

00801599 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801599:	55                   	push   %ebp
  80159a:	89 e5                	mov    %esp,%ebp
  80159c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80159f:	a1 08 30 80 00       	mov    0x803008,%eax
  8015a4:	85 c0                	test   %eax,%eax
  8015a6:	74 2d                	je     8015d5 <uheap_init+0x3c>
	{
		buddy_init();
  8015a8:	e8 87 06 00 00       	call   801c34 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015ad:	e8 31 05 00 00       	call   801ae3 <sys_get_uheap_strategy>
  8015b2:	a3 48 30 80 00       	mov    %eax,0x803048
		uheapPageAllocStart = USER_HEAP_START;
  8015b7:	c7 05 20 31 80 00 00 	movl   $0x80000000,0x803120
  8015be:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015c1:	c7 05 4c 30 80 00 00 	movl   $0x80000000,0x80304c
  8015c8:	00 00 80 
		__firstTimeFlag = 0;
  8015cb:	c7 05 08 30 80 00 00 	movl   $0x0,0x803008
  8015d2:	00 00 00 
	}
}
  8015d5:	90                   	nop
  8015d6:	c9                   	leave  
  8015d7:	c3                   	ret    

008015d8 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8015d8:	55                   	push   %ebp
  8015d9:	89 e5                	mov    %esp,%ebp
  8015db:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  8015de:	83 ec 04             	sub    $0x4,%esp
  8015e1:	68 88 2d 80 00       	push   $0x802d88
  8015e6:	6a 25                	push   $0x25
  8015e8:	68 b9 2d 80 00       	push   $0x802db9
  8015ed:	e8 f4 ed ff ff       	call   8003e6 <_panic>

008015f2 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8015f2:	55                   	push   %ebp
  8015f3:	89 e5                	mov    %esp,%ebp
  8015f5:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  8015f8:	83 ec 04             	sub    $0x4,%esp
  8015fb:	68 c8 2d 80 00       	push   $0x802dc8
  801600:	6a 2f                	push   $0x2f
  801602:	68 b9 2d 80 00       	push   $0x802db9
  801607:	e8 da ed ff ff       	call   8003e6 <_panic>

0080160c <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80160c:	55                   	push   %ebp
  80160d:	89 e5                	mov    %esp,%ebp
  80160f:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801612:	e8 82 ff ff ff       	call   801599 <uheap_init>
	if (size == 0) return NULL ;
  801617:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80161b:	75 07                	jne    801624 <malloc+0x18>
  80161d:	b8 00 00 00 00       	mov    $0x0,%eax
  801622:	eb 14                	jmp    801638 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801624:	83 ec 04             	sub    $0x4,%esp
  801627:	68 fc 2d 80 00       	push   $0x802dfc
  80162c:	6a 43                	push   $0x43
  80162e:	68 b9 2d 80 00       	push   $0x802db9
  801633:	e8 ae ed ff ff       	call   8003e6 <_panic>
}
  801638:	c9                   	leave  
  801639:	c3                   	ret    

0080163a <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80163a:	55                   	push   %ebp
  80163b:	89 e5                	mov    %esp,%ebp
  80163d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801640:	83 ec 04             	sub    $0x4,%esp
  801643:	68 24 2e 80 00       	push   $0x802e24
  801648:	6a 4e                	push   $0x4e
  80164a:	68 b9 2d 80 00       	push   $0x802db9
  80164f:	e8 92 ed ff ff       	call   8003e6 <_panic>

00801654 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801654:	55                   	push   %ebp
  801655:	89 e5                	mov    %esp,%ebp
  801657:	83 ec 18             	sub    $0x18,%esp
  80165a:	8b 45 10             	mov    0x10(%ebp),%eax
  80165d:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801660:	e8 34 ff ff ff       	call   801599 <uheap_init>
	if (size == 0) return NULL ;
  801665:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801669:	75 07                	jne    801672 <smalloc+0x1e>
  80166b:	b8 00 00 00 00       	mov    $0x0,%eax
  801670:	eb 14                	jmp    801686 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801672:	83 ec 04             	sub    $0x4,%esp
  801675:	68 48 2e 80 00       	push   $0x802e48
  80167a:	6a 5f                	push   $0x5f
  80167c:	68 b9 2d 80 00       	push   $0x802db9
  801681:	e8 60 ed ff ff       	call   8003e6 <_panic>
}
  801686:	c9                   	leave  
  801687:	c3                   	ret    

00801688 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801688:	55                   	push   %ebp
  801689:	89 e5                	mov    %esp,%ebp
  80168b:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80168e:	e8 06 ff ff ff       	call   801599 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801693:	83 ec 04             	sub    $0x4,%esp
  801696:	68 70 2e 80 00       	push   $0x802e70
  80169b:	6a 6f                	push   $0x6f
  80169d:	68 b9 2d 80 00       	push   $0x802db9
  8016a2:	e8 3f ed ff ff       	call   8003e6 <_panic>

008016a7 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8016a7:	55                   	push   %ebp
  8016a8:	89 e5                	mov    %esp,%ebp
  8016aa:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8016ad:	83 ec 04             	sub    $0x4,%esp
  8016b0:	68 94 2e 80 00       	push   $0x802e94
  8016b5:	6a 7e                	push   $0x7e
  8016b7:	68 b9 2d 80 00       	push   $0x802db9
  8016bc:	e8 25 ed ff ff       	call   8003e6 <_panic>

008016c1 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016c1:	55                   	push   %ebp
  8016c2:	89 e5                	mov    %esp,%ebp
  8016c4:	57                   	push   %edi
  8016c5:	56                   	push   %esi
  8016c6:	53                   	push   %ebx
  8016c7:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016d3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016d6:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016d9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016dc:	cd 30                	int    $0x30
  8016de:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016e4:	83 c4 10             	add    $0x10,%esp
  8016e7:	5b                   	pop    %ebx
  8016e8:	5e                   	pop    %esi
  8016e9:	5f                   	pop    %edi
  8016ea:	5d                   	pop    %ebp
  8016eb:	c3                   	ret    

008016ec <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016ec:	55                   	push   %ebp
  8016ed:	89 e5                	mov    %esp,%ebp
  8016ef:	83 ec 04             	sub    $0x4,%esp
  8016f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016f8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016fb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801702:	6a 00                	push   $0x0
  801704:	51                   	push   %ecx
  801705:	52                   	push   %edx
  801706:	ff 75 0c             	pushl  0xc(%ebp)
  801709:	50                   	push   %eax
  80170a:	6a 00                	push   $0x0
  80170c:	e8 b0 ff ff ff       	call   8016c1 <syscall>
  801711:	83 c4 18             	add    $0x18,%esp
}
  801714:	90                   	nop
  801715:	c9                   	leave  
  801716:	c3                   	ret    

00801717 <sys_cgetc>:

int
sys_cgetc(void)
{
  801717:	55                   	push   %ebp
  801718:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	6a 00                	push   $0x0
  801722:	6a 00                	push   $0x0
  801724:	6a 02                	push   $0x2
  801726:	e8 96 ff ff ff       	call   8016c1 <syscall>
  80172b:	83 c4 18             	add    $0x18,%esp
}
  80172e:	c9                   	leave  
  80172f:	c3                   	ret    

00801730 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801730:	55                   	push   %ebp
  801731:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	6a 00                	push   $0x0
  80173d:	6a 03                	push   $0x3
  80173f:	e8 7d ff ff ff       	call   8016c1 <syscall>
  801744:	83 c4 18             	add    $0x18,%esp
}
  801747:	90                   	nop
  801748:	c9                   	leave  
  801749:	c3                   	ret    

0080174a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80174a:	55                   	push   %ebp
  80174b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80174d:	6a 00                	push   $0x0
  80174f:	6a 00                	push   $0x0
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	6a 00                	push   $0x0
  801757:	6a 04                	push   $0x4
  801759:	e8 63 ff ff ff       	call   8016c1 <syscall>
  80175e:	83 c4 18             	add    $0x18,%esp
}
  801761:	90                   	nop
  801762:	c9                   	leave  
  801763:	c3                   	ret    

00801764 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801764:	55                   	push   %ebp
  801765:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801767:	8b 55 0c             	mov    0xc(%ebp),%edx
  80176a:	8b 45 08             	mov    0x8(%ebp),%eax
  80176d:	6a 00                	push   $0x0
  80176f:	6a 00                	push   $0x0
  801771:	6a 00                	push   $0x0
  801773:	52                   	push   %edx
  801774:	50                   	push   %eax
  801775:	6a 08                	push   $0x8
  801777:	e8 45 ff ff ff       	call   8016c1 <syscall>
  80177c:	83 c4 18             	add    $0x18,%esp
}
  80177f:	c9                   	leave  
  801780:	c3                   	ret    

00801781 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801781:	55                   	push   %ebp
  801782:	89 e5                	mov    %esp,%ebp
  801784:	56                   	push   %esi
  801785:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801786:	8b 75 18             	mov    0x18(%ebp),%esi
  801789:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80178c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80178f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801792:	8b 45 08             	mov    0x8(%ebp),%eax
  801795:	56                   	push   %esi
  801796:	53                   	push   %ebx
  801797:	51                   	push   %ecx
  801798:	52                   	push   %edx
  801799:	50                   	push   %eax
  80179a:	6a 09                	push   $0x9
  80179c:	e8 20 ff ff ff       	call   8016c1 <syscall>
  8017a1:	83 c4 18             	add    $0x18,%esp
}
  8017a4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017a7:	5b                   	pop    %ebx
  8017a8:	5e                   	pop    %esi
  8017a9:	5d                   	pop    %ebp
  8017aa:	c3                   	ret    

008017ab <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017ab:	55                   	push   %ebp
  8017ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017ae:	6a 00                	push   $0x0
  8017b0:	6a 00                	push   $0x0
  8017b2:	6a 00                	push   $0x0
  8017b4:	6a 00                	push   $0x0
  8017b6:	ff 75 08             	pushl  0x8(%ebp)
  8017b9:	6a 0a                	push   $0xa
  8017bb:	e8 01 ff ff ff       	call   8016c1 <syscall>
  8017c0:	83 c4 18             	add    $0x18,%esp
}
  8017c3:	c9                   	leave  
  8017c4:	c3                   	ret    

008017c5 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017c5:	55                   	push   %ebp
  8017c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017c8:	6a 00                	push   $0x0
  8017ca:	6a 00                	push   $0x0
  8017cc:	6a 00                	push   $0x0
  8017ce:	ff 75 0c             	pushl  0xc(%ebp)
  8017d1:	ff 75 08             	pushl  0x8(%ebp)
  8017d4:	6a 0b                	push   $0xb
  8017d6:	e8 e6 fe ff ff       	call   8016c1 <syscall>
  8017db:	83 c4 18             	add    $0x18,%esp
}
  8017de:	c9                   	leave  
  8017df:	c3                   	ret    

008017e0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017e0:	55                   	push   %ebp
  8017e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	6a 00                	push   $0x0
  8017e9:	6a 00                	push   $0x0
  8017eb:	6a 00                	push   $0x0
  8017ed:	6a 0c                	push   $0xc
  8017ef:	e8 cd fe ff ff       	call   8016c1 <syscall>
  8017f4:	83 c4 18             	add    $0x18,%esp
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	6a 00                	push   $0x0
  801806:	6a 0d                	push   $0xd
  801808:	e8 b4 fe ff ff       	call   8016c1 <syscall>
  80180d:	83 c4 18             	add    $0x18,%esp
}
  801810:	c9                   	leave  
  801811:	c3                   	ret    

00801812 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801812:	55                   	push   %ebp
  801813:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 00                	push   $0x0
  80181d:	6a 00                	push   $0x0
  80181f:	6a 0e                	push   $0xe
  801821:	e8 9b fe ff ff       	call   8016c1 <syscall>
  801826:	83 c4 18             	add    $0x18,%esp
}
  801829:	c9                   	leave  
  80182a:	c3                   	ret    

0080182b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80182b:	55                   	push   %ebp
  80182c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 00                	push   $0x0
  801834:	6a 00                	push   $0x0
  801836:	6a 00                	push   $0x0
  801838:	6a 0f                	push   $0xf
  80183a:	e8 82 fe ff ff       	call   8016c1 <syscall>
  80183f:	83 c4 18             	add    $0x18,%esp
}
  801842:	c9                   	leave  
  801843:	c3                   	ret    

00801844 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801844:	55                   	push   %ebp
  801845:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	ff 75 08             	pushl  0x8(%ebp)
  801852:	6a 10                	push   $0x10
  801854:	e8 68 fe ff ff       	call   8016c1 <syscall>
  801859:	83 c4 18             	add    $0x18,%esp
}
  80185c:	c9                   	leave  
  80185d:	c3                   	ret    

0080185e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80185e:	55                   	push   %ebp
  80185f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 11                	push   $0x11
  80186d:	e8 4f fe ff ff       	call   8016c1 <syscall>
  801872:	83 c4 18             	add    $0x18,%esp
}
  801875:	90                   	nop
  801876:	c9                   	leave  
  801877:	c3                   	ret    

00801878 <sys_cputc>:

void
sys_cputc(const char c)
{
  801878:	55                   	push   %ebp
  801879:	89 e5                	mov    %esp,%ebp
  80187b:	83 ec 04             	sub    $0x4,%esp
  80187e:	8b 45 08             	mov    0x8(%ebp),%eax
  801881:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801884:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	50                   	push   %eax
  801891:	6a 01                	push   $0x1
  801893:	e8 29 fe ff ff       	call   8016c1 <syscall>
  801898:	83 c4 18             	add    $0x18,%esp
}
  80189b:	90                   	nop
  80189c:	c9                   	leave  
  80189d:	c3                   	ret    

0080189e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80189e:	55                   	push   %ebp
  80189f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 00                	push   $0x0
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 14                	push   $0x14
  8018ad:	e8 0f fe ff ff       	call   8016c1 <syscall>
  8018b2:	83 c4 18             	add    $0x18,%esp
}
  8018b5:	90                   	nop
  8018b6:	c9                   	leave  
  8018b7:	c3                   	ret    

008018b8 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018b8:	55                   	push   %ebp
  8018b9:	89 e5                	mov    %esp,%ebp
  8018bb:	83 ec 04             	sub    $0x4,%esp
  8018be:	8b 45 10             	mov    0x10(%ebp),%eax
  8018c1:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018c4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018c7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ce:	6a 00                	push   $0x0
  8018d0:	51                   	push   %ecx
  8018d1:	52                   	push   %edx
  8018d2:	ff 75 0c             	pushl  0xc(%ebp)
  8018d5:	50                   	push   %eax
  8018d6:	6a 15                	push   $0x15
  8018d8:	e8 e4 fd ff ff       	call   8016c1 <syscall>
  8018dd:	83 c4 18             	add    $0x18,%esp
}
  8018e0:	c9                   	leave  
  8018e1:	c3                   	ret    

008018e2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018e2:	55                   	push   %ebp
  8018e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018e5:	8b 55 10             	mov    0x10(%ebp),%edx
  8018e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	52                   	push   %edx
  8018f0:	50                   	push   %eax
  8018f1:	ff 75 08             	pushl  0x8(%ebp)
  8018f4:	6a 16                	push   $0x16
  8018f6:	e8 c6 fd ff ff       	call   8016c1 <syscall>
  8018fb:	83 c4 18             	add    $0x18,%esp
}
  8018fe:	c9                   	leave  
  8018ff:	c3                   	ret    

00801900 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801900:	55                   	push   %ebp
  801901:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801903:	8b 55 0c             	mov    0xc(%ebp),%edx
  801906:	8b 45 08             	mov    0x8(%ebp),%eax
  801909:	6a 00                	push   $0x0
  80190b:	6a 00                	push   $0x0
  80190d:	6a 00                	push   $0x0
  80190f:	52                   	push   %edx
  801910:	50                   	push   %eax
  801911:	6a 17                	push   $0x17
  801913:	e8 a9 fd ff ff       	call   8016c1 <syscall>
  801918:	83 c4 18             	add    $0x18,%esp
}
  80191b:	c9                   	leave  
  80191c:	c3                   	ret    

0080191d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80191d:	55                   	push   %ebp
  80191e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801920:	8b 55 0c             	mov    0xc(%ebp),%edx
  801923:	8b 45 08             	mov    0x8(%ebp),%eax
  801926:	6a 00                	push   $0x0
  801928:	6a 00                	push   $0x0
  80192a:	6a 00                	push   $0x0
  80192c:	52                   	push   %edx
  80192d:	50                   	push   %eax
  80192e:	6a 18                	push   $0x18
  801930:	e8 8c fd ff ff       	call   8016c1 <syscall>
  801935:	83 c4 18             	add    $0x18,%esp
}
  801938:	c9                   	leave  
  801939:	c3                   	ret    

0080193a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80193a:	55                   	push   %ebp
  80193b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80193d:	8b 45 08             	mov    0x8(%ebp),%eax
  801940:	6a 00                	push   $0x0
  801942:	ff 75 14             	pushl  0x14(%ebp)
  801945:	ff 75 10             	pushl  0x10(%ebp)
  801948:	ff 75 0c             	pushl  0xc(%ebp)
  80194b:	50                   	push   %eax
  80194c:	6a 19                	push   $0x19
  80194e:	e8 6e fd ff ff       	call   8016c1 <syscall>
  801953:	83 c4 18             	add    $0x18,%esp
}
  801956:	c9                   	leave  
  801957:	c3                   	ret    

00801958 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801958:	55                   	push   %ebp
  801959:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80195b:	8b 45 08             	mov    0x8(%ebp),%eax
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	6a 00                	push   $0x0
  801964:	6a 00                	push   $0x0
  801966:	50                   	push   %eax
  801967:	6a 1a                	push   $0x1a
  801969:	e8 53 fd ff ff       	call   8016c1 <syscall>
  80196e:	83 c4 18             	add    $0x18,%esp
}
  801971:	90                   	nop
  801972:	c9                   	leave  
  801973:	c3                   	ret    

00801974 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801974:	55                   	push   %ebp
  801975:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801977:	8b 45 08             	mov    0x8(%ebp),%eax
  80197a:	6a 00                	push   $0x0
  80197c:	6a 00                	push   $0x0
  80197e:	6a 00                	push   $0x0
  801980:	6a 00                	push   $0x0
  801982:	50                   	push   %eax
  801983:	6a 1b                	push   $0x1b
  801985:	e8 37 fd ff ff       	call   8016c1 <syscall>
  80198a:	83 c4 18             	add    $0x18,%esp
}
  80198d:	c9                   	leave  
  80198e:	c3                   	ret    

0080198f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80198f:	55                   	push   %ebp
  801990:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801992:	6a 00                	push   $0x0
  801994:	6a 00                	push   $0x0
  801996:	6a 00                	push   $0x0
  801998:	6a 00                	push   $0x0
  80199a:	6a 00                	push   $0x0
  80199c:	6a 05                	push   $0x5
  80199e:	e8 1e fd ff ff       	call   8016c1 <syscall>
  8019a3:	83 c4 18             	add    $0x18,%esp
}
  8019a6:	c9                   	leave  
  8019a7:	c3                   	ret    

008019a8 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019a8:	55                   	push   %ebp
  8019a9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 00                	push   $0x0
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 06                	push   $0x6
  8019b7:	e8 05 fd ff ff       	call   8016c1 <syscall>
  8019bc:	83 c4 18             	add    $0x18,%esp
}
  8019bf:	c9                   	leave  
  8019c0:	c3                   	ret    

008019c1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019c1:	55                   	push   %ebp
  8019c2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 00                	push   $0x0
  8019c8:	6a 00                	push   $0x0
  8019ca:	6a 00                	push   $0x0
  8019cc:	6a 00                	push   $0x0
  8019ce:	6a 07                	push   $0x7
  8019d0:	e8 ec fc ff ff       	call   8016c1 <syscall>
  8019d5:	83 c4 18             	add    $0x18,%esp
}
  8019d8:	c9                   	leave  
  8019d9:	c3                   	ret    

008019da <sys_exit_env>:


void sys_exit_env(void)
{
  8019da:	55                   	push   %ebp
  8019db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 00                	push   $0x0
  8019e7:	6a 1c                	push   $0x1c
  8019e9:	e8 d3 fc ff ff       	call   8016c1 <syscall>
  8019ee:	83 c4 18             	add    $0x18,%esp
}
  8019f1:	90                   	nop
  8019f2:	c9                   	leave  
  8019f3:	c3                   	ret    

008019f4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019f4:	55                   	push   %ebp
  8019f5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	ff 75 10             	pushl  0x10(%ebp)
  8019fe:	ff 75 0c             	pushl  0xc(%ebp)
  801a01:	ff 75 08             	pushl  0x8(%ebp)
  801a04:	6a 13                	push   $0x13
  801a06:	e8 b6 fc ff ff       	call   8016c1 <syscall>
  801a0b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a0e:	90                   	nop
}
  801a0f:	c9                   	leave  
  801a10:	c3                   	ret    

00801a11 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a11:	55                   	push   %ebp
  801a12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 00                	push   $0x0
  801a1e:	6a 1e                	push   $0x1e
  801a20:	e8 9c fc ff ff       	call   8016c1 <syscall>
  801a25:	83 c4 18             	add    $0x18,%esp
}
  801a28:	c9                   	leave  
  801a29:	c3                   	ret    

00801a2a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a2a:	55                   	push   %ebp
  801a2b:	89 e5                	mov    %esp,%ebp
  801a2d:	83 ec 04             	sub    $0x4,%esp
  801a30:	8b 45 08             	mov    0x8(%ebp),%eax
  801a33:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a36:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a3a:	6a 00                	push   $0x0
  801a3c:	6a 00                	push   $0x0
  801a3e:	6a 00                	push   $0x0
  801a40:	6a 00                	push   $0x0
  801a42:	50                   	push   %eax
  801a43:	6a 1f                	push   $0x1f
  801a45:	e8 77 fc ff ff       	call   8016c1 <syscall>
  801a4a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a4d:	90                   	nop
}
  801a4e:	c9                   	leave  
  801a4f:	c3                   	ret    

00801a50 <rsttst>:
void rsttst()
{
  801a50:	55                   	push   %ebp
  801a51:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a53:	6a 00                	push   $0x0
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	6a 00                	push   $0x0
  801a5b:	6a 00                	push   $0x0
  801a5d:	6a 21                	push   $0x21
  801a5f:	e8 5d fc ff ff       	call   8016c1 <syscall>
  801a64:	83 c4 18             	add    $0x18,%esp
	return ;
  801a67:	90                   	nop
}
  801a68:	c9                   	leave  
  801a69:	c3                   	ret    

00801a6a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a6a:	55                   	push   %ebp
  801a6b:	89 e5                	mov    %esp,%ebp
  801a6d:	83 ec 04             	sub    $0x4,%esp
  801a70:	8b 45 14             	mov    0x14(%ebp),%eax
  801a73:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a76:	8b 55 18             	mov    0x18(%ebp),%edx
  801a79:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a7d:	52                   	push   %edx
  801a7e:	50                   	push   %eax
  801a7f:	ff 75 10             	pushl  0x10(%ebp)
  801a82:	ff 75 0c             	pushl  0xc(%ebp)
  801a85:	ff 75 08             	pushl  0x8(%ebp)
  801a88:	6a 20                	push   $0x20
  801a8a:	e8 32 fc ff ff       	call   8016c1 <syscall>
  801a8f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a92:	90                   	nop
}
  801a93:	c9                   	leave  
  801a94:	c3                   	ret    

00801a95 <chktst>:
void chktst(uint32 n)
{
  801a95:	55                   	push   %ebp
  801a96:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 00                	push   $0x0
  801aa0:	ff 75 08             	pushl  0x8(%ebp)
  801aa3:	6a 22                	push   $0x22
  801aa5:	e8 17 fc ff ff       	call   8016c1 <syscall>
  801aaa:	83 c4 18             	add    $0x18,%esp
	return ;
  801aad:	90                   	nop
}
  801aae:	c9                   	leave  
  801aaf:	c3                   	ret    

00801ab0 <inctst>:

void inctst()
{
  801ab0:	55                   	push   %ebp
  801ab1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 00                	push   $0x0
  801abb:	6a 00                	push   $0x0
  801abd:	6a 23                	push   $0x23
  801abf:	e8 fd fb ff ff       	call   8016c1 <syscall>
  801ac4:	83 c4 18             	add    $0x18,%esp
	return ;
  801ac7:	90                   	nop
}
  801ac8:	c9                   	leave  
  801ac9:	c3                   	ret    

00801aca <gettst>:
uint32 gettst()
{
  801aca:	55                   	push   %ebp
  801acb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	6a 00                	push   $0x0
  801ad7:	6a 24                	push   $0x24
  801ad9:	e8 e3 fb ff ff       	call   8016c1 <syscall>
  801ade:	83 c4 18             	add    $0x18,%esp
}
  801ae1:	c9                   	leave  
  801ae2:	c3                   	ret    

00801ae3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801ae3:	55                   	push   %ebp
  801ae4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 00                	push   $0x0
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 00                	push   $0x0
  801af0:	6a 25                	push   $0x25
  801af2:	e8 ca fb ff ff       	call   8016c1 <syscall>
  801af7:	83 c4 18             	add    $0x18,%esp
  801afa:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801aff:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b04:	c9                   	leave  
  801b05:	c3                   	ret    

00801b06 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b06:	55                   	push   %ebp
  801b07:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b09:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0c:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b11:	6a 00                	push   $0x0
  801b13:	6a 00                	push   $0x0
  801b15:	6a 00                	push   $0x0
  801b17:	6a 00                	push   $0x0
  801b19:	ff 75 08             	pushl  0x8(%ebp)
  801b1c:	6a 26                	push   $0x26
  801b1e:	e8 9e fb ff ff       	call   8016c1 <syscall>
  801b23:	83 c4 18             	add    $0x18,%esp
	return ;
  801b26:	90                   	nop
}
  801b27:	c9                   	leave  
  801b28:	c3                   	ret    

00801b29 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b29:	55                   	push   %ebp
  801b2a:	89 e5                	mov    %esp,%ebp
  801b2c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b2d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b30:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b33:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b36:	8b 45 08             	mov    0x8(%ebp),%eax
  801b39:	6a 00                	push   $0x0
  801b3b:	53                   	push   %ebx
  801b3c:	51                   	push   %ecx
  801b3d:	52                   	push   %edx
  801b3e:	50                   	push   %eax
  801b3f:	6a 27                	push   $0x27
  801b41:	e8 7b fb ff ff       	call   8016c1 <syscall>
  801b46:	83 c4 18             	add    $0x18,%esp
}
  801b49:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b4c:	c9                   	leave  
  801b4d:	c3                   	ret    

00801b4e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b4e:	55                   	push   %ebp
  801b4f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b51:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b54:	8b 45 08             	mov    0x8(%ebp),%eax
  801b57:	6a 00                	push   $0x0
  801b59:	6a 00                	push   $0x0
  801b5b:	6a 00                	push   $0x0
  801b5d:	52                   	push   %edx
  801b5e:	50                   	push   %eax
  801b5f:	6a 28                	push   $0x28
  801b61:	e8 5b fb ff ff       	call   8016c1 <syscall>
  801b66:	83 c4 18             	add    $0x18,%esp
}
  801b69:	c9                   	leave  
  801b6a:	c3                   	ret    

00801b6b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b6b:	55                   	push   %ebp
  801b6c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b6e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b71:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b74:	8b 45 08             	mov    0x8(%ebp),%eax
  801b77:	6a 00                	push   $0x0
  801b79:	51                   	push   %ecx
  801b7a:	ff 75 10             	pushl  0x10(%ebp)
  801b7d:	52                   	push   %edx
  801b7e:	50                   	push   %eax
  801b7f:	6a 29                	push   $0x29
  801b81:	e8 3b fb ff ff       	call   8016c1 <syscall>
  801b86:	83 c4 18             	add    $0x18,%esp
}
  801b89:	c9                   	leave  
  801b8a:	c3                   	ret    

00801b8b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b8b:	55                   	push   %ebp
  801b8c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b8e:	6a 00                	push   $0x0
  801b90:	6a 00                	push   $0x0
  801b92:	ff 75 10             	pushl  0x10(%ebp)
  801b95:	ff 75 0c             	pushl  0xc(%ebp)
  801b98:	ff 75 08             	pushl  0x8(%ebp)
  801b9b:	6a 12                	push   $0x12
  801b9d:	e8 1f fb ff ff       	call   8016c1 <syscall>
  801ba2:	83 c4 18             	add    $0x18,%esp
	return ;
  801ba5:	90                   	nop
}
  801ba6:	c9                   	leave  
  801ba7:	c3                   	ret    

00801ba8 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801ba8:	55                   	push   %ebp
  801ba9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bab:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bae:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb1:	6a 00                	push   $0x0
  801bb3:	6a 00                	push   $0x0
  801bb5:	6a 00                	push   $0x0
  801bb7:	52                   	push   %edx
  801bb8:	50                   	push   %eax
  801bb9:	6a 2a                	push   $0x2a
  801bbb:	e8 01 fb ff ff       	call   8016c1 <syscall>
  801bc0:	83 c4 18             	add    $0x18,%esp
	return;
  801bc3:	90                   	nop
}
  801bc4:	c9                   	leave  
  801bc5:	c3                   	ret    

00801bc6 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bc6:	55                   	push   %ebp
  801bc7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bc9:	6a 00                	push   $0x0
  801bcb:	6a 00                	push   $0x0
  801bcd:	6a 00                	push   $0x0
  801bcf:	6a 00                	push   $0x0
  801bd1:	6a 00                	push   $0x0
  801bd3:	6a 2b                	push   $0x2b
  801bd5:	e8 e7 fa ff ff       	call   8016c1 <syscall>
  801bda:	83 c4 18             	add    $0x18,%esp
}
  801bdd:	c9                   	leave  
  801bde:	c3                   	ret    

00801bdf <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bdf:	55                   	push   %ebp
  801be0:	89 e5                	mov    %esp,%ebp
  801be2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801be5:	83 ec 04             	sub    $0x4,%esp
  801be8:	68 b8 2e 80 00       	push   $0x802eb8
  801bed:	68 0a 01 00 00       	push   $0x10a
  801bf2:	68 c8 2e 80 00       	push   $0x802ec8
  801bf7:	e8 ea e7 ff ff       	call   8003e6 <_panic>

00801bfc <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bfc:	55                   	push   %ebp
  801bfd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bff:	6a 00                	push   $0x0
  801c01:	6a 00                	push   $0x0
  801c03:	6a 00                	push   $0x0
  801c05:	ff 75 0c             	pushl  0xc(%ebp)
  801c08:	ff 75 08             	pushl  0x8(%ebp)
  801c0b:	6a 33                	push   $0x33
  801c0d:	e8 af fa ff ff       	call   8016c1 <syscall>
  801c12:	83 c4 18             	add    $0x18,%esp
	return;
  801c15:	90                   	nop
}
  801c16:	c9                   	leave  
  801c17:	c3                   	ret    

00801c18 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c18:	55                   	push   %ebp
  801c19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c1b:	6a 00                	push   $0x0
  801c1d:	6a 00                	push   $0x0
  801c1f:	6a 00                	push   $0x0
  801c21:	ff 75 0c             	pushl  0xc(%ebp)
  801c24:	ff 75 08             	pushl  0x8(%ebp)
  801c27:	6a 34                	push   $0x34
  801c29:	e8 93 fa ff ff       	call   8016c1 <syscall>
  801c2e:	83 c4 18             	add    $0x18,%esp
	return ;
  801c31:	90                   	nop
}
  801c32:	c9                   	leave  
  801c33:	c3                   	ret    

00801c34 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801c34:	55                   	push   %ebp
  801c35:	89 e5                	mov    %esp,%ebp
  801c37:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801c3a:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801c41:	eb 36                	jmp    801c79 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801c43:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c46:	c1 e0 04             	shl    $0x4,%eax
  801c49:	05 60 30 80 00       	add    $0x803060,%eax
  801c4e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801c54:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c57:	c1 e0 04             	shl    $0x4,%eax
  801c5a:	05 64 30 80 00       	add    $0x803064,%eax
  801c5f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801c65:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c68:	c1 e0 04             	shl    $0x4,%eax
  801c6b:	05 6c 30 80 00       	add    $0x80306c,%eax
  801c70:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801c76:	ff 45 fc             	incl   -0x4(%ebp)
  801c79:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801c7d:	7e c4                	jle    801c43 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801c7f:	90                   	nop
  801c80:	c9                   	leave  
  801c81:	c3                   	ret    

00801c82 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801c82:	55                   	push   %ebp
  801c83:	89 e5                	mov    %esp,%ebp
  801c85:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801c88:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801c8f:	eb 24                	jmp    801cb5 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801c91:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c94:	c1 e0 04             	shl    $0x4,%eax
  801c97:	05 6c 30 80 00       	add    $0x80306c,%eax
  801c9c:	8b 00                	mov    (%eax),%eax
  801c9e:	83 ec 04             	sub    $0x4,%esp
  801ca1:	50                   	push   %eax
  801ca2:	ff 75 f4             	pushl  -0xc(%ebp)
  801ca5:	68 d8 2e 80 00       	push   $0x802ed8
  801caa:	e8 05 ea ff ff       	call   8006b4 <cprintf>
  801caf:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801cb2:	ff 45 f4             	incl   -0xc(%ebp)
  801cb5:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801cb9:	7e d6                	jle    801c91 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801cbb:	90                   	nop
  801cbc:	c9                   	leave  
  801cbd:	c3                   	ret    

00801cbe <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801cbe:	55                   	push   %ebp
  801cbf:	89 e5                	mov    %esp,%ebp
  801cc1:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801cc4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cc8:	75 07                	jne    801cd1 <get_block_size+0x13>
			return 0;
  801cca:	b8 00 00 00 00       	mov    $0x0,%eax
  801ccf:	eb 1c                	jmp    801ced <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801cd1:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd4:	83 e8 0a             	sub    $0xa,%eax
  801cd7:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801cda:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cdd:	8a 00                	mov    (%eax),%al
  801cdf:	0f b6 c0             	movzbl %al,%eax
  801ce2:	ba 01 00 00 00       	mov    $0x1,%edx
  801ce7:	88 c1                	mov    %al,%cl
  801ce9:	d3 e2                	shl    %cl,%edx
  801ceb:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801ced:	c9                   	leave  
  801cee:	c3                   	ret    

00801cef <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801cef:	55                   	push   %ebp
  801cf0:	89 e5                	mov    %esp,%ebp
  801cf2:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801cf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cf9:	75 0a                	jne    801d05 <alloc_block+0x16>
			return NULL;
  801cfb:	b8 00 00 00 00       	mov    $0x0,%eax
  801d00:	e9 b7 02 00 00       	jmp    801fbc <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801d05:	8b 45 08             	mov    0x8(%ebp),%eax
  801d08:	83 c0 0a             	add    $0xa,%eax
  801d0b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801d0e:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801d15:	eb 03                	jmp    801d1a <alloc_block+0x2b>
		{
			target_level++;
  801d17:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801d1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d1d:	ba 01 00 00 00       	mov    $0x1,%edx
  801d22:	88 c1                	mov    %al,%cl
  801d24:	d3 e2                	shl    %cl,%edx
  801d26:	89 d0                	mov    %edx,%eax
  801d28:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d2b:	72 ea                	jb     801d17 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801d2d:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801d31:	7e 0a                	jle    801d3d <alloc_block+0x4e>
			return NULL;
  801d33:	b8 00 00 00 00       	mov    $0x0,%eax
  801d38:	e9 7f 02 00 00       	jmp    801fbc <alloc_block+0x2cd>

		int current_level = target_level;
  801d3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d40:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801d43:	eb 03                	jmp    801d48 <alloc_block+0x59>
		{
			current_level++;
  801d45:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801d48:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801d4c:	7f 11                	jg     801d5f <alloc_block+0x70>
  801d4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d51:	c1 e0 04             	shl    $0x4,%eax
  801d54:	05 60 30 80 00       	add    $0x803060,%eax
  801d59:	8b 00                	mov    (%eax),%eax
  801d5b:	85 c0                	test   %eax,%eax
  801d5d:	74 e6                	je     801d45 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801d5f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801d63:	0f 8e 94 00 00 00    	jle    801dfd <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801d69:	e8 6a f8 ff ff       	call   8015d8 <create_buddy_space>
  801d6e:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801d71:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d75:	75 0a                	jne    801d81 <alloc_block+0x92>
				return NULL;
  801d77:	b8 00 00 00 00       	mov    $0x0,%eax
  801d7c:	e9 3b 02 00 00       	jmp    801fbc <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801d81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d84:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801d87:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d8a:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801d8d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d90:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801d94:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d98:	75 14                	jne    801dae <alloc_block+0xbf>
  801d9a:	83 ec 04             	sub    $0x4,%esp
  801d9d:	68 e8 2e 80 00       	push   $0x802ee8
  801da2:	6a 5b                	push   $0x5b
  801da4:	68 0b 2f 80 00       	push   $0x802f0b
  801da9:	e8 38 e6 ff ff       	call   8003e6 <_panic>
  801dae:	8b 15 10 31 80 00    	mov    0x803110,%edx
  801db4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801db7:	89 50 02             	mov    %edx,0x2(%eax)
  801dba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dbd:	8b 40 02             	mov    0x2(%eax),%eax
  801dc0:	85 c0                	test   %eax,%eax
  801dc2:	74 0d                	je     801dd1 <alloc_block+0xe2>
  801dc4:	a1 10 31 80 00       	mov    0x803110,%eax
  801dc9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801dcc:	89 50 06             	mov    %edx,0x6(%eax)
  801dcf:	eb 08                	jmp    801dd9 <alloc_block+0xea>
  801dd1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dd4:	a3 14 31 80 00       	mov    %eax,0x803114
  801dd9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ddc:	a3 10 31 80 00       	mov    %eax,0x803110
  801de1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801de4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801deb:	a1 1c 31 80 00       	mov    0x80311c,%eax
  801df0:	40                   	inc    %eax
  801df1:	a3 1c 31 80 00       	mov    %eax,0x80311c
			current_level = BUDDY_UPPER_LEVEL;
  801df6:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801dfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e00:	c1 e0 04             	shl    $0x4,%eax
  801e03:	05 60 30 80 00       	add    $0x803060,%eax
  801e08:	8b 00                	mov    (%eax),%eax
  801e0a:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801e0d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801e11:	75 14                	jne    801e27 <alloc_block+0x138>
  801e13:	83 ec 04             	sub    $0x4,%esp
  801e16:	68 23 2f 80 00       	push   $0x802f23
  801e1b:	6a 60                	push   $0x60
  801e1d:	68 0b 2f 80 00       	push   $0x802f0b
  801e22:	e8 bf e5 ff ff       	call   8003e6 <_panic>
  801e27:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e2a:	8b 40 02             	mov    0x2(%eax),%eax
  801e2d:	85 c0                	test   %eax,%eax
  801e2f:	74 11                	je     801e42 <alloc_block+0x153>
  801e31:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e34:	8b 40 02             	mov    0x2(%eax),%eax
  801e37:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e3a:	8b 52 06             	mov    0x6(%edx),%edx
  801e3d:	89 50 06             	mov    %edx,0x6(%eax)
  801e40:	eb 14                	jmp    801e56 <alloc_block+0x167>
  801e42:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e45:	8b 40 06             	mov    0x6(%eax),%eax
  801e48:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e4b:	c1 e2 04             	shl    $0x4,%edx
  801e4e:	81 c2 64 30 80 00    	add    $0x803064,%edx
  801e54:	89 02                	mov    %eax,(%edx)
  801e56:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e59:	8b 40 06             	mov    0x6(%eax),%eax
  801e5c:	85 c0                	test   %eax,%eax
  801e5e:	74 11                	je     801e71 <alloc_block+0x182>
  801e60:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e63:	8b 40 06             	mov    0x6(%eax),%eax
  801e66:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e69:	8b 52 02             	mov    0x2(%edx),%edx
  801e6c:	89 50 02             	mov    %edx,0x2(%eax)
  801e6f:	eb 14                	jmp    801e85 <alloc_block+0x196>
  801e71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e74:	8b 40 02             	mov    0x2(%eax),%eax
  801e77:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e7a:	c1 e2 04             	shl    $0x4,%edx
  801e7d:	81 c2 60 30 80 00    	add    $0x803060,%edx
  801e83:	89 02                	mov    %eax,(%edx)
  801e85:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e88:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801e8f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e92:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801e99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e9c:	c1 e0 04             	shl    $0x4,%eax
  801e9f:	05 6c 30 80 00       	add    $0x80306c,%eax
  801ea4:	8b 00                	mov    (%eax),%eax
  801ea6:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ea9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eac:	c1 e0 04             	shl    $0x4,%eax
  801eaf:	05 6c 30 80 00       	add    $0x80306c,%eax
  801eb4:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  801eb6:	e9 de 00 00 00       	jmp    801f99 <alloc_block+0x2aa>
		{
			current_level--;
  801ebb:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  801ebe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ec1:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  801ec4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec7:	ba 01 00 00 00       	mov    $0x1,%edx
  801ecc:	88 c1                	mov    %al,%cl
  801ece:	d3 e2                	shl    %cl,%edx
  801ed0:	89 d0                	mov    %edx,%eax
  801ed2:	89 c2                	mov    %eax,%edx
  801ed4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ed7:	01 d0                	add    %edx,%eax
  801ed9:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801edc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801edf:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  801ee2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee5:	88 c2                	mov    %al,%dl
  801ee7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eea:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  801eec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801eef:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  801ef3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ef6:	88 c2                	mov    %al,%dl
  801ef8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801efb:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  801efd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f00:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  801f04:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801f08:	75 14                	jne    801f1e <alloc_block+0x22f>
  801f0a:	83 ec 04             	sub    $0x4,%esp
  801f0d:	68 e8 2e 80 00       	push   $0x802ee8
  801f12:	6a 70                	push   $0x70
  801f14:	68 0b 2f 80 00       	push   $0x802f0b
  801f19:	e8 c8 e4 ff ff       	call   8003e6 <_panic>
  801f1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f21:	c1 e0 04             	shl    $0x4,%eax
  801f24:	05 60 30 80 00       	add    $0x803060,%eax
  801f29:	8b 10                	mov    (%eax),%edx
  801f2b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f2e:	89 50 02             	mov    %edx,0x2(%eax)
  801f31:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f34:	8b 40 02             	mov    0x2(%eax),%eax
  801f37:	85 c0                	test   %eax,%eax
  801f39:	74 15                	je     801f50 <alloc_block+0x261>
  801f3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f3e:	c1 e0 04             	shl    $0x4,%eax
  801f41:	05 60 30 80 00       	add    $0x803060,%eax
  801f46:	8b 00                	mov    (%eax),%eax
  801f48:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801f4b:	89 50 06             	mov    %edx,0x6(%eax)
  801f4e:	eb 11                	jmp    801f61 <alloc_block+0x272>
  801f50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f53:	c1 e0 04             	shl    $0x4,%eax
  801f56:	8d 90 64 30 80 00    	lea    0x803064(%eax),%edx
  801f5c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f5f:	89 02                	mov    %eax,(%edx)
  801f61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f64:	c1 e0 04             	shl    $0x4,%eax
  801f67:	8d 90 60 30 80 00    	lea    0x803060(%eax),%edx
  801f6d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f70:	89 02                	mov    %eax,(%edx)
  801f72:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f75:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801f7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f7f:	c1 e0 04             	shl    $0x4,%eax
  801f82:	05 6c 30 80 00       	add    $0x80306c,%eax
  801f87:	8b 00                	mov    (%eax),%eax
  801f89:	8d 50 01             	lea    0x1(%eax),%edx
  801f8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f8f:	c1 e0 04             	shl    $0x4,%eax
  801f92:	05 6c 30 80 00       	add    $0x80306c,%eax
  801f97:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  801f99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f9c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f9f:	0f 8f 16 ff ff ff    	jg     801ebb <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  801fa5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa8:	88 c2                	mov    %al,%dl
  801faa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fad:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  801faf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fb2:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  801fb6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fb9:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  801fbc:	c9                   	leave  
  801fbd:	c3                   	ret    

00801fbe <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  801fbe:	55                   	push   %ebp
  801fbf:	89 e5                	mov    %esp,%ebp
  801fc1:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801fc4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801fc8:	0f 84 6e 03 00 00    	je     80233c <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801fce:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd1:	83 e8 0a             	sub    $0xa,%eax
  801fd4:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  801fd7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fda:	8a 40 01             	mov    0x1(%eax),%al
  801fdd:	84 c0                	test   %al,%al
  801fdf:	0f 85 5a 03 00 00    	jne    80233f <free_block+0x381>
			return;

		int current_level = block->level;
  801fe5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fe8:	8a 00                	mov    (%eax),%al
  801fea:	0f b6 c0             	movzbl %al,%eax
  801fed:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  801ff0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  801ff7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ffa:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  801ffd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802000:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802003:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802006:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80200b:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  80200e:	e9 34 01 00 00       	jmp    802147 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802013:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802016:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802019:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  80201c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80201f:	ba 01 00 00 00       	mov    $0x1,%edx
  802024:	88 c1                	mov    %al,%cl
  802026:	d3 e2                	shl    %cl,%edx
  802028:	89 d0                	mov    %edx,%eax
  80202a:	33 45 e0             	xor    -0x20(%ebp),%eax
  80202d:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802030:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802033:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802036:	01 d0                	add    %edx,%eax
  802038:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  80203b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80203e:	05 00 10 00 00       	add    $0x1000,%eax
  802043:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802046:	0f 86 07 01 00 00    	jbe    802153 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80204c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80204f:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802052:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802055:	8a 40 01             	mov    0x1(%eax),%al
  802058:	84 c0                	test   %al,%al
  80205a:	0f 84 f4 00 00 00    	je     802154 <free_block+0x196>
  802060:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802063:	8a 00                	mov    (%eax),%al
  802065:	0f b6 c0             	movzbl %al,%eax
  802068:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80206b:	0f 85 e3 00 00 00    	jne    802154 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802071:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802075:	75 17                	jne    80208e <free_block+0xd0>
  802077:	83 ec 04             	sub    $0x4,%esp
  80207a:	68 23 2f 80 00       	push   $0x802f23
  80207f:	68 9f 00 00 00       	push   $0x9f
  802084:	68 0b 2f 80 00       	push   $0x802f0b
  802089:	e8 58 e3 ff ff       	call   8003e6 <_panic>
  80208e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802091:	8b 40 02             	mov    0x2(%eax),%eax
  802094:	85 c0                	test   %eax,%eax
  802096:	74 11                	je     8020a9 <free_block+0xeb>
  802098:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80209b:	8b 40 02             	mov    0x2(%eax),%eax
  80209e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8020a1:	8b 52 06             	mov    0x6(%edx),%edx
  8020a4:	89 50 06             	mov    %edx,0x6(%eax)
  8020a7:	eb 14                	jmp    8020bd <free_block+0xff>
  8020a9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020ac:	8b 40 06             	mov    0x6(%eax),%eax
  8020af:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8020b2:	c1 e2 04             	shl    $0x4,%edx
  8020b5:	81 c2 64 30 80 00    	add    $0x803064,%edx
  8020bb:	89 02                	mov    %eax,(%edx)
  8020bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020c0:	8b 40 06             	mov    0x6(%eax),%eax
  8020c3:	85 c0                	test   %eax,%eax
  8020c5:	74 11                	je     8020d8 <free_block+0x11a>
  8020c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020ca:	8b 40 06             	mov    0x6(%eax),%eax
  8020cd:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8020d0:	8b 52 02             	mov    0x2(%edx),%edx
  8020d3:	89 50 02             	mov    %edx,0x2(%eax)
  8020d6:	eb 14                	jmp    8020ec <free_block+0x12e>
  8020d8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020db:	8b 40 02             	mov    0x2(%eax),%eax
  8020de:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8020e1:	c1 e2 04             	shl    $0x4,%edx
  8020e4:	81 c2 60 30 80 00    	add    $0x803060,%edx
  8020ea:	89 02                	mov    %eax,(%edx)
  8020ec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020ef:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8020f6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020f9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802100:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802103:	c1 e0 04             	shl    $0x4,%eax
  802106:	05 6c 30 80 00       	add    $0x80306c,%eax
  80210b:	8b 00                	mov    (%eax),%eax
  80210d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802113:	c1 e0 04             	shl    $0x4,%eax
  802116:	05 6c 30 80 00       	add    $0x80306c,%eax
  80211b:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80211d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802120:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802123:	39 c2                	cmp    %eax,%edx
  802125:	73 06                	jae    80212d <free_block+0x16f>
				{
					block = buddy;
  802127:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80212a:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80212d:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802130:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802133:	88 c2                	mov    %al,%dl
  802135:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802138:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80213a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80213d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802141:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802144:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802147:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80214b:	0f 8e c2 fe ff ff    	jle    802013 <free_block+0x55>
  802151:	eb 01                	jmp    802154 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802153:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802154:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802158:	0f 85 44 01 00 00    	jne    8022a2 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  80215e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802161:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802164:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802167:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80216a:	80 f4 08             	xor    $0x8,%ah
  80216d:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802170:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802173:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802176:	01 d0                	add    %edx,%eax
  802178:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80217b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80217e:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802181:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802184:	8a 40 01             	mov    0x1(%eax),%al
  802187:	84 c0                	test   %al,%al
  802189:	0f 84 a9 00 00 00    	je     802238 <free_block+0x27a>
  80218f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802192:	8a 00                	mov    (%eax),%al
  802194:	3c 0b                	cmp    $0xb,%al
  802196:	0f 85 9c 00 00 00    	jne    802238 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  80219c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8021a0:	75 17                	jne    8021b9 <free_block+0x1fb>
  8021a2:	83 ec 04             	sub    $0x4,%esp
  8021a5:	68 23 2f 80 00       	push   $0x802f23
  8021aa:	68 bb 00 00 00       	push   $0xbb
  8021af:	68 0b 2f 80 00       	push   $0x802f0b
  8021b4:	e8 2d e2 ff ff       	call   8003e6 <_panic>
  8021b9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021bc:	8b 40 02             	mov    0x2(%eax),%eax
  8021bf:	85 c0                	test   %eax,%eax
  8021c1:	74 11                	je     8021d4 <free_block+0x216>
  8021c3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021c6:	8b 40 02             	mov    0x2(%eax),%eax
  8021c9:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8021cc:	8b 52 06             	mov    0x6(%edx),%edx
  8021cf:	89 50 06             	mov    %edx,0x6(%eax)
  8021d2:	eb 0b                	jmp    8021df <free_block+0x221>
  8021d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021d7:	8b 40 06             	mov    0x6(%eax),%eax
  8021da:	a3 14 31 80 00       	mov    %eax,0x803114
  8021df:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021e2:	8b 40 06             	mov    0x6(%eax),%eax
  8021e5:	85 c0                	test   %eax,%eax
  8021e7:	74 11                	je     8021fa <free_block+0x23c>
  8021e9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021ec:	8b 40 06             	mov    0x6(%eax),%eax
  8021ef:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8021f2:	8b 52 02             	mov    0x2(%edx),%edx
  8021f5:	89 50 02             	mov    %edx,0x2(%eax)
  8021f8:	eb 0b                	jmp    802205 <free_block+0x247>
  8021fa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021fd:	8b 40 02             	mov    0x2(%eax),%eax
  802200:	a3 10 31 80 00       	mov    %eax,0x803110
  802205:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802208:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80220f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802212:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802219:	a1 1c 31 80 00       	mov    0x80311c,%eax
  80221e:	48                   	dec    %eax
  80221f:	a3 1c 31 80 00       	mov    %eax,0x80311c
				delete_buddy_space((void *)page_start_va);
  802224:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802227:	83 ec 0c             	sub    $0xc,%esp
  80222a:	50                   	push   %eax
  80222b:	e8 c2 f3 ff ff       	call   8015f2 <delete_buddy_space>
  802230:	83 c4 10             	add    $0x10,%esp
  802233:	e9 08 01 00 00       	jmp    802340 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802238:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80223c:	75 17                	jne    802255 <free_block+0x297>
  80223e:	83 ec 04             	sub    $0x4,%esp
  802241:	68 44 2f 80 00       	push   $0x802f44
  802246:	68 c0 00 00 00       	push   $0xc0
  80224b:	68 0b 2f 80 00       	push   $0x802f0b
  802250:	e8 91 e1 ff ff       	call   8003e6 <_panic>
  802255:	8b 15 14 31 80 00    	mov    0x803114,%edx
  80225b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80225e:	89 50 06             	mov    %edx,0x6(%eax)
  802261:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802264:	8b 40 06             	mov    0x6(%eax),%eax
  802267:	85 c0                	test   %eax,%eax
  802269:	74 0d                	je     802278 <free_block+0x2ba>
  80226b:	a1 14 31 80 00       	mov    0x803114,%eax
  802270:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802273:	89 50 02             	mov    %edx,0x2(%eax)
  802276:	eb 08                	jmp    802280 <free_block+0x2c2>
  802278:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80227b:	a3 10 31 80 00       	mov    %eax,0x803110
  802280:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802283:	a3 14 31 80 00       	mov    %eax,0x803114
  802288:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80228b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802292:	a1 1c 31 80 00       	mov    0x80311c,%eax
  802297:	40                   	inc    %eax
  802298:	a3 1c 31 80 00       	mov    %eax,0x80311c
  80229d:	e9 9e 00 00 00       	jmp    802340 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8022a2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022a6:	75 17                	jne    8022bf <free_block+0x301>
  8022a8:	83 ec 04             	sub    $0x4,%esp
  8022ab:	68 44 2f 80 00       	push   $0x802f44
  8022b0:	68 c5 00 00 00       	push   $0xc5
  8022b5:	68 0b 2f 80 00       	push   $0x802f0b
  8022ba:	e8 27 e1 ff ff       	call   8003e6 <_panic>
  8022bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022c2:	c1 e0 04             	shl    $0x4,%eax
  8022c5:	05 64 30 80 00       	add    $0x803064,%eax
  8022ca:	8b 10                	mov    (%eax),%edx
  8022cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022cf:	89 50 06             	mov    %edx,0x6(%eax)
  8022d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022d5:	8b 40 06             	mov    0x6(%eax),%eax
  8022d8:	85 c0                	test   %eax,%eax
  8022da:	74 15                	je     8022f1 <free_block+0x333>
  8022dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022df:	c1 e0 04             	shl    $0x4,%eax
  8022e2:	05 64 30 80 00       	add    $0x803064,%eax
  8022e7:	8b 00                	mov    (%eax),%eax
  8022e9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022ec:	89 50 02             	mov    %edx,0x2(%eax)
  8022ef:	eb 11                	jmp    802302 <free_block+0x344>
  8022f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f4:	c1 e0 04             	shl    $0x4,%eax
  8022f7:	8d 90 60 30 80 00    	lea    0x803060(%eax),%edx
  8022fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802300:	89 02                	mov    %eax,(%edx)
  802302:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802305:	c1 e0 04             	shl    $0x4,%eax
  802308:	8d 90 64 30 80 00    	lea    0x803064(%eax),%edx
  80230e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802311:	89 02                	mov    %eax,(%edx)
  802313:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802316:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80231d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802320:	c1 e0 04             	shl    $0x4,%eax
  802323:	05 6c 30 80 00       	add    $0x80306c,%eax
  802328:	8b 00                	mov    (%eax),%eax
  80232a:	8d 50 01             	lea    0x1(%eax),%edx
  80232d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802330:	c1 e0 04             	shl    $0x4,%eax
  802333:	05 6c 30 80 00       	add    $0x80306c,%eax
  802338:	89 10                	mov    %edx,(%eax)
  80233a:	eb 04                	jmp    802340 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80233c:	90                   	nop
  80233d:	eb 01                	jmp    802340 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  80233f:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802340:	c9                   	leave  
  802341:	c3                   	ret    

00802342 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802342:	55                   	push   %ebp
  802343:	89 e5                	mov    %esp,%ebp
  802345:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802348:	83 ec 04             	sub    $0x4,%esp
  80234b:	68 68 2f 80 00       	push   $0x802f68
  802350:	68 d6 00 00 00       	push   $0xd6
  802355:	68 0b 2f 80 00       	push   $0x802f0b
  80235a:	e8 87 e0 ff ff       	call   8003e6 <_panic>
  80235f:	90                   	nop

00802360 <__udivdi3>:
  802360:	55                   	push   %ebp
  802361:	57                   	push   %edi
  802362:	56                   	push   %esi
  802363:	53                   	push   %ebx
  802364:	83 ec 1c             	sub    $0x1c,%esp
  802367:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80236b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80236f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802373:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802377:	89 ca                	mov    %ecx,%edx
  802379:	89 f8                	mov    %edi,%eax
  80237b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80237f:	85 f6                	test   %esi,%esi
  802381:	75 2d                	jne    8023b0 <__udivdi3+0x50>
  802383:	39 cf                	cmp    %ecx,%edi
  802385:	77 65                	ja     8023ec <__udivdi3+0x8c>
  802387:	89 fd                	mov    %edi,%ebp
  802389:	85 ff                	test   %edi,%edi
  80238b:	75 0b                	jne    802398 <__udivdi3+0x38>
  80238d:	b8 01 00 00 00       	mov    $0x1,%eax
  802392:	31 d2                	xor    %edx,%edx
  802394:	f7 f7                	div    %edi
  802396:	89 c5                	mov    %eax,%ebp
  802398:	31 d2                	xor    %edx,%edx
  80239a:	89 c8                	mov    %ecx,%eax
  80239c:	f7 f5                	div    %ebp
  80239e:	89 c1                	mov    %eax,%ecx
  8023a0:	89 d8                	mov    %ebx,%eax
  8023a2:	f7 f5                	div    %ebp
  8023a4:	89 cf                	mov    %ecx,%edi
  8023a6:	89 fa                	mov    %edi,%edx
  8023a8:	83 c4 1c             	add    $0x1c,%esp
  8023ab:	5b                   	pop    %ebx
  8023ac:	5e                   	pop    %esi
  8023ad:	5f                   	pop    %edi
  8023ae:	5d                   	pop    %ebp
  8023af:	c3                   	ret    
  8023b0:	39 ce                	cmp    %ecx,%esi
  8023b2:	77 28                	ja     8023dc <__udivdi3+0x7c>
  8023b4:	0f bd fe             	bsr    %esi,%edi
  8023b7:	83 f7 1f             	xor    $0x1f,%edi
  8023ba:	75 40                	jne    8023fc <__udivdi3+0x9c>
  8023bc:	39 ce                	cmp    %ecx,%esi
  8023be:	72 0a                	jb     8023ca <__udivdi3+0x6a>
  8023c0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8023c4:	0f 87 9e 00 00 00    	ja     802468 <__udivdi3+0x108>
  8023ca:	b8 01 00 00 00       	mov    $0x1,%eax
  8023cf:	89 fa                	mov    %edi,%edx
  8023d1:	83 c4 1c             	add    $0x1c,%esp
  8023d4:	5b                   	pop    %ebx
  8023d5:	5e                   	pop    %esi
  8023d6:	5f                   	pop    %edi
  8023d7:	5d                   	pop    %ebp
  8023d8:	c3                   	ret    
  8023d9:	8d 76 00             	lea    0x0(%esi),%esi
  8023dc:	31 ff                	xor    %edi,%edi
  8023de:	31 c0                	xor    %eax,%eax
  8023e0:	89 fa                	mov    %edi,%edx
  8023e2:	83 c4 1c             	add    $0x1c,%esp
  8023e5:	5b                   	pop    %ebx
  8023e6:	5e                   	pop    %esi
  8023e7:	5f                   	pop    %edi
  8023e8:	5d                   	pop    %ebp
  8023e9:	c3                   	ret    
  8023ea:	66 90                	xchg   %ax,%ax
  8023ec:	89 d8                	mov    %ebx,%eax
  8023ee:	f7 f7                	div    %edi
  8023f0:	31 ff                	xor    %edi,%edi
  8023f2:	89 fa                	mov    %edi,%edx
  8023f4:	83 c4 1c             	add    $0x1c,%esp
  8023f7:	5b                   	pop    %ebx
  8023f8:	5e                   	pop    %esi
  8023f9:	5f                   	pop    %edi
  8023fa:	5d                   	pop    %ebp
  8023fb:	c3                   	ret    
  8023fc:	bd 20 00 00 00       	mov    $0x20,%ebp
  802401:	89 eb                	mov    %ebp,%ebx
  802403:	29 fb                	sub    %edi,%ebx
  802405:	89 f9                	mov    %edi,%ecx
  802407:	d3 e6                	shl    %cl,%esi
  802409:	89 c5                	mov    %eax,%ebp
  80240b:	88 d9                	mov    %bl,%cl
  80240d:	d3 ed                	shr    %cl,%ebp
  80240f:	89 e9                	mov    %ebp,%ecx
  802411:	09 f1                	or     %esi,%ecx
  802413:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802417:	89 f9                	mov    %edi,%ecx
  802419:	d3 e0                	shl    %cl,%eax
  80241b:	89 c5                	mov    %eax,%ebp
  80241d:	89 d6                	mov    %edx,%esi
  80241f:	88 d9                	mov    %bl,%cl
  802421:	d3 ee                	shr    %cl,%esi
  802423:	89 f9                	mov    %edi,%ecx
  802425:	d3 e2                	shl    %cl,%edx
  802427:	8b 44 24 08          	mov    0x8(%esp),%eax
  80242b:	88 d9                	mov    %bl,%cl
  80242d:	d3 e8                	shr    %cl,%eax
  80242f:	09 c2                	or     %eax,%edx
  802431:	89 d0                	mov    %edx,%eax
  802433:	89 f2                	mov    %esi,%edx
  802435:	f7 74 24 0c          	divl   0xc(%esp)
  802439:	89 d6                	mov    %edx,%esi
  80243b:	89 c3                	mov    %eax,%ebx
  80243d:	f7 e5                	mul    %ebp
  80243f:	39 d6                	cmp    %edx,%esi
  802441:	72 19                	jb     80245c <__udivdi3+0xfc>
  802443:	74 0b                	je     802450 <__udivdi3+0xf0>
  802445:	89 d8                	mov    %ebx,%eax
  802447:	31 ff                	xor    %edi,%edi
  802449:	e9 58 ff ff ff       	jmp    8023a6 <__udivdi3+0x46>
  80244e:	66 90                	xchg   %ax,%ax
  802450:	8b 54 24 08          	mov    0x8(%esp),%edx
  802454:	89 f9                	mov    %edi,%ecx
  802456:	d3 e2                	shl    %cl,%edx
  802458:	39 c2                	cmp    %eax,%edx
  80245a:	73 e9                	jae    802445 <__udivdi3+0xe5>
  80245c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80245f:	31 ff                	xor    %edi,%edi
  802461:	e9 40 ff ff ff       	jmp    8023a6 <__udivdi3+0x46>
  802466:	66 90                	xchg   %ax,%ax
  802468:	31 c0                	xor    %eax,%eax
  80246a:	e9 37 ff ff ff       	jmp    8023a6 <__udivdi3+0x46>
  80246f:	90                   	nop

00802470 <__umoddi3>:
  802470:	55                   	push   %ebp
  802471:	57                   	push   %edi
  802472:	56                   	push   %esi
  802473:	53                   	push   %ebx
  802474:	83 ec 1c             	sub    $0x1c,%esp
  802477:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80247b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80247f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802483:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802487:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80248b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80248f:	89 f3                	mov    %esi,%ebx
  802491:	89 fa                	mov    %edi,%edx
  802493:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802497:	89 34 24             	mov    %esi,(%esp)
  80249a:	85 c0                	test   %eax,%eax
  80249c:	75 1a                	jne    8024b8 <__umoddi3+0x48>
  80249e:	39 f7                	cmp    %esi,%edi
  8024a0:	0f 86 a2 00 00 00    	jbe    802548 <__umoddi3+0xd8>
  8024a6:	89 c8                	mov    %ecx,%eax
  8024a8:	89 f2                	mov    %esi,%edx
  8024aa:	f7 f7                	div    %edi
  8024ac:	89 d0                	mov    %edx,%eax
  8024ae:	31 d2                	xor    %edx,%edx
  8024b0:	83 c4 1c             	add    $0x1c,%esp
  8024b3:	5b                   	pop    %ebx
  8024b4:	5e                   	pop    %esi
  8024b5:	5f                   	pop    %edi
  8024b6:	5d                   	pop    %ebp
  8024b7:	c3                   	ret    
  8024b8:	39 f0                	cmp    %esi,%eax
  8024ba:	0f 87 ac 00 00 00    	ja     80256c <__umoddi3+0xfc>
  8024c0:	0f bd e8             	bsr    %eax,%ebp
  8024c3:	83 f5 1f             	xor    $0x1f,%ebp
  8024c6:	0f 84 ac 00 00 00    	je     802578 <__umoddi3+0x108>
  8024cc:	bf 20 00 00 00       	mov    $0x20,%edi
  8024d1:	29 ef                	sub    %ebp,%edi
  8024d3:	89 fe                	mov    %edi,%esi
  8024d5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8024d9:	89 e9                	mov    %ebp,%ecx
  8024db:	d3 e0                	shl    %cl,%eax
  8024dd:	89 d7                	mov    %edx,%edi
  8024df:	89 f1                	mov    %esi,%ecx
  8024e1:	d3 ef                	shr    %cl,%edi
  8024e3:	09 c7                	or     %eax,%edi
  8024e5:	89 e9                	mov    %ebp,%ecx
  8024e7:	d3 e2                	shl    %cl,%edx
  8024e9:	89 14 24             	mov    %edx,(%esp)
  8024ec:	89 d8                	mov    %ebx,%eax
  8024ee:	d3 e0                	shl    %cl,%eax
  8024f0:	89 c2                	mov    %eax,%edx
  8024f2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8024f6:	d3 e0                	shl    %cl,%eax
  8024f8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8024fc:	8b 44 24 08          	mov    0x8(%esp),%eax
  802500:	89 f1                	mov    %esi,%ecx
  802502:	d3 e8                	shr    %cl,%eax
  802504:	09 d0                	or     %edx,%eax
  802506:	d3 eb                	shr    %cl,%ebx
  802508:	89 da                	mov    %ebx,%edx
  80250a:	f7 f7                	div    %edi
  80250c:	89 d3                	mov    %edx,%ebx
  80250e:	f7 24 24             	mull   (%esp)
  802511:	89 c6                	mov    %eax,%esi
  802513:	89 d1                	mov    %edx,%ecx
  802515:	39 d3                	cmp    %edx,%ebx
  802517:	0f 82 87 00 00 00    	jb     8025a4 <__umoddi3+0x134>
  80251d:	0f 84 91 00 00 00    	je     8025b4 <__umoddi3+0x144>
  802523:	8b 54 24 04          	mov    0x4(%esp),%edx
  802527:	29 f2                	sub    %esi,%edx
  802529:	19 cb                	sbb    %ecx,%ebx
  80252b:	89 d8                	mov    %ebx,%eax
  80252d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802531:	d3 e0                	shl    %cl,%eax
  802533:	89 e9                	mov    %ebp,%ecx
  802535:	d3 ea                	shr    %cl,%edx
  802537:	09 d0                	or     %edx,%eax
  802539:	89 e9                	mov    %ebp,%ecx
  80253b:	d3 eb                	shr    %cl,%ebx
  80253d:	89 da                	mov    %ebx,%edx
  80253f:	83 c4 1c             	add    $0x1c,%esp
  802542:	5b                   	pop    %ebx
  802543:	5e                   	pop    %esi
  802544:	5f                   	pop    %edi
  802545:	5d                   	pop    %ebp
  802546:	c3                   	ret    
  802547:	90                   	nop
  802548:	89 fd                	mov    %edi,%ebp
  80254a:	85 ff                	test   %edi,%edi
  80254c:	75 0b                	jne    802559 <__umoddi3+0xe9>
  80254e:	b8 01 00 00 00       	mov    $0x1,%eax
  802553:	31 d2                	xor    %edx,%edx
  802555:	f7 f7                	div    %edi
  802557:	89 c5                	mov    %eax,%ebp
  802559:	89 f0                	mov    %esi,%eax
  80255b:	31 d2                	xor    %edx,%edx
  80255d:	f7 f5                	div    %ebp
  80255f:	89 c8                	mov    %ecx,%eax
  802561:	f7 f5                	div    %ebp
  802563:	89 d0                	mov    %edx,%eax
  802565:	e9 44 ff ff ff       	jmp    8024ae <__umoddi3+0x3e>
  80256a:	66 90                	xchg   %ax,%ax
  80256c:	89 c8                	mov    %ecx,%eax
  80256e:	89 f2                	mov    %esi,%edx
  802570:	83 c4 1c             	add    $0x1c,%esp
  802573:	5b                   	pop    %ebx
  802574:	5e                   	pop    %esi
  802575:	5f                   	pop    %edi
  802576:	5d                   	pop    %ebp
  802577:	c3                   	ret    
  802578:	3b 04 24             	cmp    (%esp),%eax
  80257b:	72 06                	jb     802583 <__umoddi3+0x113>
  80257d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802581:	77 0f                	ja     802592 <__umoddi3+0x122>
  802583:	89 f2                	mov    %esi,%edx
  802585:	29 f9                	sub    %edi,%ecx
  802587:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80258b:	89 14 24             	mov    %edx,(%esp)
  80258e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802592:	8b 44 24 04          	mov    0x4(%esp),%eax
  802596:	8b 14 24             	mov    (%esp),%edx
  802599:	83 c4 1c             	add    $0x1c,%esp
  80259c:	5b                   	pop    %ebx
  80259d:	5e                   	pop    %esi
  80259e:	5f                   	pop    %edi
  80259f:	5d                   	pop    %ebp
  8025a0:	c3                   	ret    
  8025a1:	8d 76 00             	lea    0x0(%esi),%esi
  8025a4:	2b 04 24             	sub    (%esp),%eax
  8025a7:	19 fa                	sbb    %edi,%edx
  8025a9:	89 d1                	mov    %edx,%ecx
  8025ab:	89 c6                	mov    %eax,%esi
  8025ad:	e9 71 ff ff ff       	jmp    802523 <__umoddi3+0xb3>
  8025b2:	66 90                	xchg   %ax,%ax
  8025b4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8025b8:	72 ea                	jb     8025a4 <__umoddi3+0x134>
  8025ba:	89 d9                	mov    %ebx,%ecx
  8025bc:	e9 62 ff ff ff       	jmp    802523 <__umoddi3+0xb3>
