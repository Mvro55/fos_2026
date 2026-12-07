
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
  800041:	a1 20 40 80 00       	mov    0x804020,%eax
  800046:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80004c:	a1 20 40 80 00       	mov    0x804020,%eax
  800051:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800057:	39 c2                	cmp    %eax,%edx
  800059:	72 14                	jb     80006f <_main+0x37>
			panic("Please increase the WS size");
  80005b:	83 ec 04             	sub    $0x4,%esp
  80005e:	68 40 2c 80 00       	push   $0x802c40
  800063:	6a 0c                	push   $0xc
  800065:	68 5c 2c 80 00       	push   $0x802c5c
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
  8000c6:	e8 e1 1b 00 00       	call   801cac <smalloc>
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
  8000fa:	a1 20 40 80 00       	mov    0x804020,%eax
  8000ff:	8b 00                	mov    (%eax),%eax
  800101:	ff 75 f4             	pushl  -0xc(%ebp)
  800104:	50                   	push   %eax
  800105:	68 79 2c 80 00       	push   $0x802c79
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
  800140:	68 97 2c 80 00       	push   $0x802c97
  800145:	68 a5 2c 80 00       	push   $0x802ca5
  80014a:	6a 24                	push   $0x24
  80014c:	68 5c 2c 80 00       	push   $0x802c5c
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
  800162:	e8 aa 1f 00 00       	call   802111 <inctst>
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
  800176:	e8 8e 1e 00 00       	call   802009 <sys_getenvindex>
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
  800195:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80019a:	a1 20 40 80 00       	mov    0x804020,%eax
  80019f:	8a 40 10             	mov    0x10(%eax),%al
  8001a2:	84 c0                	test   %al,%al
  8001a4:	74 0d                	je     8001b3 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001a6:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ab:	83 c0 10             	add    $0x10,%eax
  8001ae:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001b3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001b7:	7e 0a                	jle    8001c3 <libmain+0x59>
		binaryname = argv[0];
  8001b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001bc:	8b 00                	mov    (%eax),%eax
  8001be:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8001c3:	83 ec 08             	sub    $0x8,%esp
  8001c6:	ff 75 0c             	pushl  0xc(%ebp)
  8001c9:	ff 75 08             	pushl  0x8(%ebp)
  8001cc:	e8 67 fe ff ff       	call   800038 <_main>
  8001d1:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001d4:	a1 00 40 80 00       	mov    0x804000,%eax
  8001d9:	85 c0                	test   %eax,%eax
  8001db:	0f 84 d3 01 00 00    	je     8003b4 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e1:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001e7:	bb 37 2e 80 00       	mov    $0x802e37,%ebx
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
  80021f:	e8 e5 1f 00 00       	call   802209 <sys_utilities>
  800224:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800227:	e8 65 1b 00 00       	call   801d91 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80022c:	83 ec 0c             	sub    $0xc,%esp
  80022f:	68 d4 2c 80 00       	push   $0x802cd4
  800234:	e8 7b 04 00 00       	call   8006b4 <cprintf>
  800239:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80023c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80023f:	85 c0                	test   %eax,%eax
  800241:	74 58                	je     80029b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800243:	e8 df 1f 00 00       	call   802227 <sys_get_optimal_num_faults>
  800248:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800251:	bb 9b 2e 80 00       	mov    $0x802e9b,%ebx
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
  80027e:	e8 86 1f 00 00       	call   802209 <sys_utilities>
  800283:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800286:	83 ec 08             	sub    $0x8,%esp
  800289:	ff 75 dc             	pushl  -0x24(%ebp)
  80028c:	68 fc 2c 80 00       	push   $0x802cfc
  800291:	e8 1e 04 00 00       	call   8006b4 <cprintf>
  800296:	83 c4 10             	add    $0x10,%esp
  800299:	eb 59                	jmp    8002f4 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029b:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a0:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002a6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ab:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002b1:	83 ec 04             	sub    $0x4,%esp
  8002b4:	52                   	push   %edx
  8002b5:	50                   	push   %eax
  8002b6:	68 20 2d 80 00       	push   $0x802d20
  8002bb:	e8 f4 03 00 00       	call   8006b4 <cprintf>
  8002c0:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c8:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002ce:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d3:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002d9:	a1 20 40 80 00       	mov    0x804020,%eax
  8002de:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002e4:	51                   	push   %ecx
  8002e5:	52                   	push   %edx
  8002e6:	50                   	push   %eax
  8002e7:	68 4c 2d 80 00       	push   $0x802d4c
  8002ec:	e8 c3 03 00 00       	call   8006b4 <cprintf>
  8002f1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f4:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f9:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002ff:	83 ec 08             	sub    $0x8,%esp
  800302:	50                   	push   %eax
  800303:	68 a9 2d 80 00       	push   $0x802da9
  800308:	e8 a7 03 00 00       	call   8006b4 <cprintf>
  80030d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800310:	83 ec 0c             	sub    $0xc,%esp
  800313:	68 c2 2d 80 00       	push   $0x802dc2
  800318:	e8 97 03 00 00       	call   8006b4 <cprintf>
  80031d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800320:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800327:	eb 28                	jmp    800351 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800329:	a1 20 40 80 00       	mov    0x804020,%eax
  80032e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800331:	81 c2 74 04 00 00    	add    $0x474,%edx
  800337:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80033a:	83 ec 04             	sub    $0x4,%esp
  80033d:	50                   	push   %eax
  80033e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800341:	68 de 2d 80 00       	push   $0x802dde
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
  80035a:	68 ed 2d 80 00       	push   $0x802ded
  80035f:	e8 50 03 00 00       	call   8006b4 <cprintf>
  800364:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800367:	a1 20 40 80 00       	mov    0x804020,%eax
  80036c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800372:	83 ec 08             	sub    $0x8,%esp
  800375:	50                   	push   %eax
  800376:	68 f4 2d 80 00       	push   $0x802df4
  80037b:	e8 34 03 00 00       	call   8006b4 <cprintf>
  800380:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800383:	a1 20 40 80 00       	mov    0x804020,%eax
  800388:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80038e:	83 ec 08             	sub    $0x8,%esp
  800391:	50                   	push   %eax
  800392:	68 14 2e 80 00       	push   $0x802e14
  800397:	e8 18 03 00 00       	call   8006b4 <cprintf>
  80039c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80039f:	83 ec 0c             	sub    $0xc,%esp
  8003a2:	68 d4 2c 80 00       	push   $0x802cd4
  8003a7:	e8 08 03 00 00       	call   8006b4 <cprintf>
  8003ac:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003af:	e8 f7 19 00 00       	call   801dab <sys_unlock_cons>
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
  8003cd:	e8 03 1c 00 00       	call   801fd5 <sys_destroy_env>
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
  8003de:	e8 58 1c 00 00       	call   80203b <sys_exit_env>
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
  8003f5:	a1 28 41 80 00       	mov    0x804128,%eax
  8003fa:	85 c0                	test   %eax,%eax
  8003fc:	74 16                	je     800414 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003fe:	a1 28 41 80 00       	mov    0x804128,%eax
  800403:	83 ec 08             	sub    $0x8,%esp
  800406:	50                   	push   %eax
  800407:	68 00 2f 80 00       	push   $0x802f00
  80040c:	e8 a3 02 00 00       	call   8006b4 <cprintf>
  800411:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800414:	a1 04 40 80 00       	mov    0x804004,%eax
  800419:	83 ec 0c             	sub    $0xc,%esp
  80041c:	ff 75 0c             	pushl  0xc(%ebp)
  80041f:	ff 75 08             	pushl  0x8(%ebp)
  800422:	50                   	push   %eax
  800423:	68 08 2f 80 00       	push   $0x802f08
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
  800449:	68 30 2f 80 00       	push   $0x802f30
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
  800463:	a1 20 40 80 00       	mov    0x804020,%eax
  800468:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80046e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800471:	39 c2                	cmp    %eax,%edx
  800473:	74 14                	je     800489 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800475:	83 ec 04             	sub    $0x4,%esp
  800478:	68 34 2f 80 00       	push   $0x802f34
  80047d:	6a 26                	push   $0x26
  80047f:	68 80 2f 80 00       	push   $0x802f80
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
  8004c9:	a1 20 40 80 00       	mov    0x804020,%eax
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
  8004e9:	a1 20 40 80 00       	mov    0x804020,%eax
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
  800532:	a1 20 40 80 00       	mov    0x804020,%eax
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
  80054d:	68 8c 2f 80 00       	push   $0x802f8c
  800552:	6a 3a                	push   $0x3a
  800554:	68 80 2f 80 00       	push   $0x802f80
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
  80057d:	a1 20 40 80 00       	mov    0x804020,%eax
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
  8005a3:	a1 20 40 80 00       	mov    0x804020,%eax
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
  8005c0:	68 e0 2f 80 00       	push   $0x802fe0
  8005c5:	6a 44                	push   $0x44
  8005c7:	68 80 2f 80 00       	push   $0x802f80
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
  800600:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800606:	a0 40 40 80 00       	mov    0x804040,%al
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
  80061f:	e8 29 17 00 00       	call   801d4d <sys_cputs>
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
  80067c:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800682:	a0 40 40 80 00       	mov    0x804040,%al
  800687:	0f b6 c0             	movzbl %al,%eax
  80068a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800690:	52                   	push   %edx
  800691:	50                   	push   %eax
  800692:	51                   	push   %ecx
  800693:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800699:	83 c0 08             	add    $0x8,%eax
  80069c:	50                   	push   %eax
  80069d:	e8 ab 16 00 00       	call   801d4d <sys_cputs>
  8006a2:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006a5:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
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
  8006ba:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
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
  8006e7:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f1:	c1 e0 08             	shl    $0x8,%eax
  8006f4:	a3 2c 41 80 00       	mov    %eax,0x80412c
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
  800717:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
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
  80072c:	e8 60 16 00 00       	call   801d91 <sys_lock_cons>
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
  80074c:	e8 5a 16 00 00       	call   801dab <sys_unlock_cons>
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
  800796:	e8 25 22 00 00       	call   8029c0 <__udivdi3>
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
  8007e6:	e8 e5 22 00 00       	call   802ad0 <__umoddi3>
  8007eb:	83 c4 10             	add    $0x10,%esp
  8007ee:	05 54 32 80 00       	add    $0x803254,%eax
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
  800941:	8b 04 85 78 32 80 00 	mov    0x803278(,%eax,4),%eax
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
  800a22:	8b 34 9d c0 30 80 00 	mov    0x8030c0(,%ebx,4),%esi
  800a29:	85 f6                	test   %esi,%esi
  800a2b:	75 19                	jne    800a46 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a2d:	53                   	push   %ebx
  800a2e:	68 65 32 80 00       	push   $0x803265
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
  800a47:	68 6e 32 80 00       	push   $0x80326e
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
  800a74:	be 71 32 80 00       	mov    $0x803271,%esi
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
  800c6c:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c73:	eb 2c                	jmp    800ca1 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c75:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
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
  80159f:	a1 08 40 80 00       	mov    0x804008,%eax
  8015a4:	85 c0                	test   %eax,%eax
  8015a6:	74 2d                	je     8015d5 <uheap_init+0x3c>
	{
		buddy_init();
  8015a8:	e8 e8 0c 00 00       	call   802295 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015ad:	e8 92 0b 00 00       	call   802144 <sys_get_uheap_strategy>
  8015b2:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8015b7:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  8015be:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015c1:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8015c8:	00 00 80 
		__firstTimeFlag = 0;
  8015cb:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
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
  8015db:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  8015de:	83 ec 0c             	sub    $0xc,%esp
  8015e1:	68 00 10 00 00       	push   $0x1000
  8015e6:	e8 52 01 00 00       	call   80173d <malloc>
  8015eb:	83 c4 10             	add    $0x10,%esp
  8015ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  8015f1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015f5:	75 0a                	jne    801601 <create_buddy_space+0x29>
			return NULL;
  8015f7:	b8 00 00 00 00       	mov    $0x0,%eax
  8015fc:	e9 9f 00 00 00       	jmp    8016a0 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801601:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801604:	a1 20 41 80 00       	mov    0x804120,%eax
  801609:	29 c2                	sub    %eax,%edx
  80160b:	89 d0                	mov    %edx,%eax
  80160d:	c1 e8 0c             	shr    $0xc,%eax
  801610:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801613:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801616:	01 c0                	add    %eax,%eax
  801618:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  80161f:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801623:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801626:	05 00 08 00 00       	add    $0x800,%eax
  80162b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  80162e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801631:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801634:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801637:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  80163b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80163f:	75 14                	jne    801655 <create_buddy_space+0x7d>
  801641:	83 ec 04             	sub    $0x4,%esp
  801644:	68 e8 33 80 00       	push   $0x8033e8
  801649:	6a 2f                	push   $0x2f
  80164b:	68 0b 34 80 00       	push   $0x80340b
  801650:	e8 91 ed ff ff       	call   8003e6 <_panic>
  801655:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80165b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80165e:	89 50 02             	mov    %edx,0x2(%eax)
  801661:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801664:	8b 40 02             	mov    0x2(%eax),%eax
  801667:	85 c0                	test   %eax,%eax
  801669:	74 0d                	je     801678 <create_buddy_space+0xa0>
  80166b:	a1 10 41 80 00       	mov    0x804110,%eax
  801670:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801673:	89 50 06             	mov    %edx,0x6(%eax)
  801676:	eb 08                	jmp    801680 <create_buddy_space+0xa8>
  801678:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80167b:	a3 14 41 80 00       	mov    %eax,0x804114
  801680:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801683:	a3 10 41 80 00       	mov    %eax,0x804110
  801688:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80168b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801692:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801697:	40                   	inc    %eax
  801698:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  80169d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016a0:	c9                   	leave  
  8016a1:	c3                   	ret    

008016a2 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8016a2:	55                   	push   %ebp
  8016a3:	89 e5                	mov    %esp,%ebp
  8016a5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  8016a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  8016ae:	a1 20 41 80 00       	mov    0x804120,%eax
  8016b3:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8016b6:	72 16                	jb     8016ce <delete_buddy_space+0x2c>
  8016b8:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8016bd:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8016c0:	73 0c                	jae    8016ce <delete_buddy_space+0x2c>
  8016c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016c5:	25 ff 0f 00 00       	and    $0xfff,%eax
  8016ca:	85 c0                	test   %eax,%eax
  8016cc:	74 14                	je     8016e2 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  8016ce:	ff 75 f4             	pushl  -0xc(%ebp)
  8016d1:	68 18 34 80 00       	push   $0x803418
  8016d6:	6a 3e                	push   $0x3e
  8016d8:	68 0b 34 80 00       	push   $0x80340b
  8016dd:	e8 04 ed ff ff       	call   8003e6 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  8016e2:	a1 20 41 80 00       	mov    0x804120,%eax
  8016e7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016ea:	29 c2                	sub    %eax,%edx
  8016ec:	89 d0                	mov    %edx,%eax
  8016ee:	c1 e8 0c             	shr    $0xc,%eax
  8016f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  8016f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016f7:	01 c0                	add    %eax,%eax
  8016f9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801700:	c1 e8 1c             	shr    $0x1c,%eax
  801703:	83 f8 02             	cmp    $0x2,%eax
  801706:	74 14                	je     80171c <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801708:	ff 75 f4             	pushl  -0xc(%ebp)
  80170b:	68 44 34 80 00       	push   $0x803444
  801710:	6a 41                	push   $0x41
  801712:	68 0b 34 80 00       	push   $0x80340b
  801717:	e8 ca ec ff ff       	call   8003e6 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  80171c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80171f:	01 c0                	add    %eax,%eax
  801721:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801728:	01 00 00 10 
		free(va);
  80172c:	83 ec 0c             	sub    $0xc,%esp
  80172f:	ff 75 08             	pushl  0x8(%ebp)
  801732:	e8 8e 02 00 00       	call   8019c5 <free>
  801737:	83 c4 10             	add    $0x10,%esp
}
  80173a:	90                   	nop
  80173b:	c9                   	leave  
  80173c:	c3                   	ret    

0080173d <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80173d:	55                   	push   %ebp
  80173e:	89 e5                	mov    %esp,%ebp
  801740:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801743:	e8 51 fe ff ff       	call   801599 <uheap_init>
	if (size == 0) return NULL ;
  801748:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80174c:	75 0a                	jne    801758 <malloc+0x1b>
  80174e:	b8 00 00 00 00       	mov    $0x0,%eax
  801753:	e9 6b 02 00 00       	jmp    8019c3 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801758:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80175f:	77 13                	ja     801774 <malloc+0x37>
			return alloc_block(size);
  801761:	83 ec 0c             	sub    $0xc,%esp
  801764:	ff 75 08             	pushl  0x8(%ebp)
  801767:	e8 e4 0b 00 00       	call   802350 <alloc_block>
  80176c:	83 c4 10             	add    $0x10,%esp
  80176f:	e9 4f 02 00 00       	jmp    8019c3 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801774:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80177b:	76 0a                	jbe    801787 <malloc+0x4a>
			return NULL;
  80177d:	b8 00 00 00 00       	mov    $0x0,%eax
  801782:	e9 3c 02 00 00       	jmp    8019c3 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801787:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80178e:	8b 55 08             	mov    0x8(%ebp),%edx
  801791:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801794:	01 d0                	add    %edx,%eax
  801796:	48                   	dec    %eax
  801797:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80179a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80179d:	ba 00 00 00 00       	mov    $0x0,%edx
  8017a2:	f7 75 d4             	divl   -0x2c(%ebp)
  8017a5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8017a8:	29 d0                	sub    %edx,%eax
  8017aa:	c1 e8 0c             	shr    $0xc,%eax
  8017ad:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8017b0:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  8017b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8017ba:	01 c0                	add    %eax,%eax
  8017bc:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  8017bf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8017c2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017cc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  8017d3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8017da:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017e1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8017e8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8017ef:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  8017f6:	eb 64                	jmp    80185c <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8017f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017fb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801800:	01 c0                	add    %eax,%eax
  801802:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801809:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  80180e:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801811:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801814:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801817:	75 0e                	jne    801827 <malloc+0xea>
			{
				exLink = cur;
  801819:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80181c:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  80181f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801822:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801825:	eb 3b                	jmp    801862 <malloc+0x125>
			}
			if (len > wLen)
  801827:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80182a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80182d:	76 12                	jbe    801841 <malloc+0x104>
			{
				wLen = len;
  80182f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801832:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801835:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801838:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  80183b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80183e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801841:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801844:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801847:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184a:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80184f:	01 c0                	add    %eax,%eax
  801851:	40                   	inc    %eax
  801852:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801859:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  80185c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801860:	75 96                	jne    8017f8 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801862:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801866:	74 4f                	je     8018b7 <malloc+0x17a>
		{
			idx = exLink - 1;
  801868:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80186b:	48                   	dec    %eax
  80186c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  80186f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801873:	75 1c                	jne    801891 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801875:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801878:	01 c0                	add    %eax,%eax
  80187a:	40                   	inc    %eax
  80187b:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801882:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801885:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80188c:	e9 e2 00 00 00       	jmp    801973 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  801891:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801894:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801899:	01 c0                	add    %eax,%eax
  80189b:	8d 50 01             	lea    0x1(%eax),%edx
  80189e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018a1:	01 c0                	add    %eax,%eax
  8018a3:	40                   	inc    %eax
  8018a4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018ab:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  8018b2:	e9 bc 00 00 00       	jmp    801973 <malloc+0x236>
		}
		else if (wLen > need)
  8018b7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018ba:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8018bd:	76 77                	jbe    801936 <malloc+0x1f9>
		{
			idx = wLink - 1;
  8018bf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018c2:	48                   	dec    %eax
  8018c3:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  8018c6:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8018c9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018cc:	01 d0                	add    %edx,%eax
  8018ce:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  8018d1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8018d4:	01 c0                	add    %eax,%eax
  8018d6:	89 c2                	mov    %eax,%edx
  8018d8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018db:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8018de:	0d 00 00 00 30       	or     $0x30000000,%eax
  8018e3:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8018ea:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8018ed:	01 c0                	add    %eax,%eax
  8018ef:	8d 50 01             	lea    0x1(%eax),%edx
  8018f2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018f5:	01 c0                	add    %eax,%eax
  8018f7:	40                   	inc    %eax
  8018f8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018ff:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801906:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80190a:	75 12                	jne    80191e <malloc+0x1e1>
				__uhm[head] = r + 1;
  80190c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80190f:	8d 50 01             	lea    0x1(%eax),%edx
  801912:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801915:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80191c:	eb 55                	jmp    801973 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  80191e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801921:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801926:	01 c0                	add    %eax,%eax
  801928:	40                   	inc    %eax
  801929:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80192c:	42                   	inc    %edx
  80192d:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801934:	eb 3d                	jmp    801973 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801936:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  80193c:	a1 20 41 80 00       	mov    0x804120,%eax
  801941:	29 c2                	sub    %eax,%edx
  801943:	89 d0                	mov    %edx,%eax
  801945:	c1 e8 0c             	shr    $0xc,%eax
  801948:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  80194b:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80194e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801951:	01 d0                	add    %edx,%eax
  801953:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801956:	76 07                	jbe    80195f <malloc+0x222>
				return NULL;
  801958:	b8 00 00 00 00       	mov    $0x0,%eax
  80195d:	eb 64                	jmp    8019c3 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  80195f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801962:	c1 e0 0c             	shl    $0xc,%eax
  801965:	89 c2                	mov    %eax,%edx
  801967:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80196c:	01 d0                	add    %edx,%eax
  80196e:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801973:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801976:	01 c0                	add    %eax,%eax
  801978:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80197b:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801981:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801988:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80198b:	01 c0                	add    %eax,%eax
  80198d:	40                   	inc    %eax
  80198e:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801995:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801999:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80199c:	c1 e0 0c             	shl    $0xc,%eax
  80199f:	89 c2                	mov    %eax,%edx
  8019a1:	a1 20 41 80 00       	mov    0x804120,%eax
  8019a6:	01 d0                	add    %edx,%eax
  8019a8:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  8019ab:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019ae:	c1 e0 0c             	shl    $0xc,%eax
  8019b1:	83 ec 08             	sub    $0x8,%esp
  8019b4:	50                   	push   %eax
  8019b5:	ff 75 b8             	pushl  -0x48(%ebp)
  8019b8:	e8 bc 08 00 00       	call   802279 <sys_allocate_user_mem>
  8019bd:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  8019c0:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8019c3:	c9                   	leave  
  8019c4:	c3                   	ret    

008019c5 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019c5:	55                   	push   %ebp
  8019c6:	89 e5                	mov    %esp,%ebp
  8019c8:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  8019cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ce:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  8019d1:	a1 20 41 80 00       	mov    0x804120,%eax
  8019d6:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8019d9:	72 0a                	jb     8019e5 <free+0x20>
  8019db:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019e0:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8019e3:	72 17                	jb     8019fc <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8019e5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019e8:	68 78 34 80 00       	push   $0x803478
  8019ed:	68 a8 00 00 00       	push   $0xa8
  8019f2:	68 0b 34 80 00       	push   $0x80340b
  8019f7:	e8 ea e9 ff ff       	call   8003e6 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8019fc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019ff:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801a02:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a05:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801a0a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801a0d:	a1 20 41 80 00       	mov    0x804120,%eax
  801a12:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801a15:	29 c2                	sub    %eax,%edx
  801a17:	89 d0                	mov    %edx,%eax
  801a19:	c1 e8 0c             	shr    $0xc,%eax
  801a1c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801a1f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a22:	01 c0                	add    %eax,%eax
  801a24:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a2b:	c1 e8 1c             	shr    $0x1c,%eax
  801a2e:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  801a31:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801a35:	75 1b                	jne    801a52 <free+0x8d>
  801a37:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a3a:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a3d:	74 13                	je     801a52 <free+0x8d>
		{
			free_block(virtual_address);
  801a3f:	83 ec 0c             	sub    $0xc,%esp
  801a42:	ff 75 08             	pushl  0x8(%ebp)
  801a45:	e8 d5 0b 00 00       	call   80261f <free_block>
  801a4a:	83 c4 10             	add    $0x10,%esp
			return;
  801a4d:	e9 58 02 00 00       	jmp    801caa <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801a52:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801a56:	75 08                	jne    801a60 <free+0x9b>
  801a58:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a5b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a5e:	74 17                	je     801a77 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801a60:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a63:	68 78 34 80 00       	push   $0x803478
  801a68:	68 b4 00 00 00       	push   $0xb4
  801a6d:	68 0b 34 80 00       	push   $0x80340b
  801a72:	e8 6f e9 ff ff       	call   8003e6 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801a77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a7a:	01 c0                	add    %eax,%eax
  801a7c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a83:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801a88:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  801a8b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801a8e:	c1 e0 0c             	shl    $0xc,%eax
  801a91:	83 ec 08             	sub    $0x8,%esp
  801a94:	50                   	push   %eax
  801a95:	ff 75 d4             	pushl  -0x2c(%ebp)
  801a98:	e8 c0 07 00 00       	call   80225d <sys_free_user_mem>
  801a9d:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801aa0:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801aa7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801aaa:	01 c0                	add    %eax,%eax
  801aac:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801aaf:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801ab5:	a1 20 41 80 00       	mov    0x804120,%eax
  801aba:	29 c2                	sub    %eax,%edx
  801abc:	89 d0                	mov    %edx,%eax
  801abe:	c1 e8 0c             	shr    $0xc,%eax
  801ac1:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801ac4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801acb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ad2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801ad5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801adc:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801adf:	eb 21                	jmp    801b02 <free+0x13d>
		{
			pp = prv;
  801ae1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ae4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801ae7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801aea:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801aed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801af0:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801af5:	01 c0                	add    %eax,%eax
  801af7:	40                   	inc    %eax
  801af8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801aff:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801b02:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b06:	74 09                	je     801b11 <free+0x14c>
  801b08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b0b:	48                   	dec    %eax
  801b0c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b0f:	72 d0                	jb     801ae1 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801b11:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b14:	01 c0                	add    %eax,%eax
  801b16:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b1d:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801b21:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b24:	01 c0                	add    %eax,%eax
  801b26:	40                   	inc    %eax
  801b27:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b2e:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801b32:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b35:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801b38:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b3b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801b3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b41:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801b44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b47:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801b4a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b4e:	74 6b                	je     801bbb <free+0x1f6>
  801b50:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b53:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801b56:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801b59:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b5c:	01 d0                	add    %edx,%eax
  801b5e:	39 c1                	cmp    %eax,%ecx
  801b60:	75 59                	jne    801bbb <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801b62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b65:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b6a:	01 c0                	add    %eax,%eax
  801b6c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b73:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b78:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801b7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b7e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b83:	01 c0                	add    %eax,%eax
  801b85:	40                   	inc    %eax
  801b86:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b8d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801b90:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b93:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801b98:	01 c0                	add    %eax,%eax
  801b9a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801ba1:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801ba5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ba8:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bad:	01 c0                	add    %eax,%eax
  801baf:	40                   	inc    %eax
  801bb0:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bb7:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801bbb:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bbf:	74 44                	je     801c05 <free+0x240>
  801bc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bc4:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bc9:	01 c0                	add    %eax,%eax
  801bcb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bd2:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801bd7:	89 c2                	mov    %eax,%edx
  801bd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bdc:	01 d0                	add    %edx,%eax
  801bde:	48                   	dec    %eax
  801bdf:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801be2:	75 21                	jne    801c05 <free+0x240>
		{
			start = prv - 1;
  801be4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801be7:	48                   	dec    %eax
  801be8:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801beb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bee:	01 c0                	add    %eax,%eax
  801bf0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bf7:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801bfc:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801bff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c02:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801c05:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c08:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c0b:	01 d0                	add    %edx,%eax
  801c0d:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801c10:	75 3e                	jne    801c50 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801c12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c15:	01 c0                	add    %eax,%eax
  801c17:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c1e:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801c22:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c25:	01 c0                	add    %eax,%eax
  801c27:	40                   	inc    %eax
  801c28:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c2f:	00 00 00 00 
			link = 0;
  801c33:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801c3a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c3d:	c1 e0 0c             	shl    $0xc,%eax
  801c40:	89 c2                	mov    %eax,%edx
  801c42:	a1 20 41 80 00       	mov    0x804120,%eax
  801c47:	01 d0                	add    %edx,%eax
  801c49:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801c4e:	eb 2e                	jmp    801c7e <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801c50:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c53:	01 c0                	add    %eax,%eax
  801c55:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c58:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801c5e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801c65:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c68:	01 c0                	add    %eax,%eax
  801c6a:	8d 50 01             	lea    0x1(%eax),%edx
  801c6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c70:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801c77:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c7a:	40                   	inc    %eax
  801c7b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801c7e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801c82:	75 0f                	jne    801c93 <free+0x2ce>
			__uhm[head] = link;
  801c84:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801c87:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c8a:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801c91:	eb 17                	jmp    801caa <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801c93:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c96:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c9b:	01 c0                	add    %eax,%eax
  801c9d:	8d 50 01             	lea    0x1(%eax),%edx
  801ca0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ca3:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801caa:	c9                   	leave  
  801cab:	c3                   	ret    

00801cac <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801cac:	55                   	push   %ebp
  801cad:	89 e5                	mov    %esp,%ebp
  801caf:	83 ec 18             	sub    $0x18,%esp
  801cb2:	8b 45 10             	mov    0x10(%ebp),%eax
  801cb5:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cb8:	e8 dc f8 ff ff       	call   801599 <uheap_init>
	if (size == 0) return NULL ;
  801cbd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801cc1:	75 07                	jne    801cca <smalloc+0x1e>
  801cc3:	b8 00 00 00 00       	mov    $0x0,%eax
  801cc8:	eb 17                	jmp    801ce1 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801cca:	83 ec 04             	sub    $0x4,%esp
  801ccd:	68 9c 34 80 00       	push   $0x80349c
  801cd2:	68 fa 00 00 00       	push   $0xfa
  801cd7:	68 0b 34 80 00       	push   $0x80340b
  801cdc:	e8 05 e7 ff ff       	call   8003e6 <_panic>
}
  801ce1:	c9                   	leave  
  801ce2:	c3                   	ret    

00801ce3 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801ce3:	55                   	push   %ebp
  801ce4:	89 e5                	mov    %esp,%ebp
  801ce6:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ce9:	e8 ab f8 ff ff       	call   801599 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801cee:	83 ec 04             	sub    $0x4,%esp
  801cf1:	68 c4 34 80 00       	push   $0x8034c4
  801cf6:	68 0a 01 00 00       	push   $0x10a
  801cfb:	68 0b 34 80 00       	push   $0x80340b
  801d00:	e8 e1 e6 ff ff       	call   8003e6 <_panic>

00801d05 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d05:	55                   	push   %ebp
  801d06:	89 e5                	mov    %esp,%ebp
  801d08:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d0b:	83 ec 04             	sub    $0x4,%esp
  801d0e:	68 e8 34 80 00       	push   $0x8034e8
  801d13:	68 19 01 00 00       	push   $0x119
  801d18:	68 0b 34 80 00       	push   $0x80340b
  801d1d:	e8 c4 e6 ff ff       	call   8003e6 <_panic>

00801d22 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d22:	55                   	push   %ebp
  801d23:	89 e5                	mov    %esp,%ebp
  801d25:	57                   	push   %edi
  801d26:	56                   	push   %esi
  801d27:	53                   	push   %ebx
  801d28:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d31:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d34:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d37:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d3a:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d3d:	cd 30                	int    $0x30
  801d3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d42:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d45:	83 c4 10             	add    $0x10,%esp
  801d48:	5b                   	pop    %ebx
  801d49:	5e                   	pop    %esi
  801d4a:	5f                   	pop    %edi
  801d4b:	5d                   	pop    %ebp
  801d4c:	c3                   	ret    

00801d4d <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d4d:	55                   	push   %ebp
  801d4e:	89 e5                	mov    %esp,%ebp
  801d50:	83 ec 04             	sub    $0x4,%esp
  801d53:	8b 45 10             	mov    0x10(%ebp),%eax
  801d56:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d59:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d5c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d60:	8b 45 08             	mov    0x8(%ebp),%eax
  801d63:	6a 00                	push   $0x0
  801d65:	51                   	push   %ecx
  801d66:	52                   	push   %edx
  801d67:	ff 75 0c             	pushl  0xc(%ebp)
  801d6a:	50                   	push   %eax
  801d6b:	6a 00                	push   $0x0
  801d6d:	e8 b0 ff ff ff       	call   801d22 <syscall>
  801d72:	83 c4 18             	add    $0x18,%esp
}
  801d75:	90                   	nop
  801d76:	c9                   	leave  
  801d77:	c3                   	ret    

00801d78 <sys_cgetc>:

int
sys_cgetc(void)
{
  801d78:	55                   	push   %ebp
  801d79:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801d7b:	6a 00                	push   $0x0
  801d7d:	6a 00                	push   $0x0
  801d7f:	6a 00                	push   $0x0
  801d81:	6a 00                	push   $0x0
  801d83:	6a 00                	push   $0x0
  801d85:	6a 02                	push   $0x2
  801d87:	e8 96 ff ff ff       	call   801d22 <syscall>
  801d8c:	83 c4 18             	add    $0x18,%esp
}
  801d8f:	c9                   	leave  
  801d90:	c3                   	ret    

00801d91 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d91:	55                   	push   %ebp
  801d92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d94:	6a 00                	push   $0x0
  801d96:	6a 00                	push   $0x0
  801d98:	6a 00                	push   $0x0
  801d9a:	6a 00                	push   $0x0
  801d9c:	6a 00                	push   $0x0
  801d9e:	6a 03                	push   $0x3
  801da0:	e8 7d ff ff ff       	call   801d22 <syscall>
  801da5:	83 c4 18             	add    $0x18,%esp
}
  801da8:	90                   	nop
  801da9:	c9                   	leave  
  801daa:	c3                   	ret    

00801dab <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801dab:	55                   	push   %ebp
  801dac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801dae:	6a 00                	push   $0x0
  801db0:	6a 00                	push   $0x0
  801db2:	6a 00                	push   $0x0
  801db4:	6a 00                	push   $0x0
  801db6:	6a 00                	push   $0x0
  801db8:	6a 04                	push   $0x4
  801dba:	e8 63 ff ff ff       	call   801d22 <syscall>
  801dbf:	83 c4 18             	add    $0x18,%esp
}
  801dc2:	90                   	nop
  801dc3:	c9                   	leave  
  801dc4:	c3                   	ret    

00801dc5 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801dc5:	55                   	push   %ebp
  801dc6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801dc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dcb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dce:	6a 00                	push   $0x0
  801dd0:	6a 00                	push   $0x0
  801dd2:	6a 00                	push   $0x0
  801dd4:	52                   	push   %edx
  801dd5:	50                   	push   %eax
  801dd6:	6a 08                	push   $0x8
  801dd8:	e8 45 ff ff ff       	call   801d22 <syscall>
  801ddd:	83 c4 18             	add    $0x18,%esp
}
  801de0:	c9                   	leave  
  801de1:	c3                   	ret    

00801de2 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801de2:	55                   	push   %ebp
  801de3:	89 e5                	mov    %esp,%ebp
  801de5:	56                   	push   %esi
  801de6:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801de7:	8b 75 18             	mov    0x18(%ebp),%esi
  801dea:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ded:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801df0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801df3:	8b 45 08             	mov    0x8(%ebp),%eax
  801df6:	56                   	push   %esi
  801df7:	53                   	push   %ebx
  801df8:	51                   	push   %ecx
  801df9:	52                   	push   %edx
  801dfa:	50                   	push   %eax
  801dfb:	6a 09                	push   $0x9
  801dfd:	e8 20 ff ff ff       	call   801d22 <syscall>
  801e02:	83 c4 18             	add    $0x18,%esp
}
  801e05:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e08:	5b                   	pop    %ebx
  801e09:	5e                   	pop    %esi
  801e0a:	5d                   	pop    %ebp
  801e0b:	c3                   	ret    

00801e0c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e0c:	55                   	push   %ebp
  801e0d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	ff 75 08             	pushl  0x8(%ebp)
  801e1a:	6a 0a                	push   $0xa
  801e1c:	e8 01 ff ff ff       	call   801d22 <syscall>
  801e21:	83 c4 18             	add    $0x18,%esp
}
  801e24:	c9                   	leave  
  801e25:	c3                   	ret    

00801e26 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e26:	55                   	push   %ebp
  801e27:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e29:	6a 00                	push   $0x0
  801e2b:	6a 00                	push   $0x0
  801e2d:	6a 00                	push   $0x0
  801e2f:	ff 75 0c             	pushl  0xc(%ebp)
  801e32:	ff 75 08             	pushl  0x8(%ebp)
  801e35:	6a 0b                	push   $0xb
  801e37:	e8 e6 fe ff ff       	call   801d22 <syscall>
  801e3c:	83 c4 18             	add    $0x18,%esp
}
  801e3f:	c9                   	leave  
  801e40:	c3                   	ret    

00801e41 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e41:	55                   	push   %ebp
  801e42:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e44:	6a 00                	push   $0x0
  801e46:	6a 00                	push   $0x0
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 0c                	push   $0xc
  801e50:	e8 cd fe ff ff       	call   801d22 <syscall>
  801e55:	83 c4 18             	add    $0x18,%esp
}
  801e58:	c9                   	leave  
  801e59:	c3                   	ret    

00801e5a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e5a:	55                   	push   %ebp
  801e5b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e5d:	6a 00                	push   $0x0
  801e5f:	6a 00                	push   $0x0
  801e61:	6a 00                	push   $0x0
  801e63:	6a 00                	push   $0x0
  801e65:	6a 00                	push   $0x0
  801e67:	6a 0d                	push   $0xd
  801e69:	e8 b4 fe ff ff       	call   801d22 <syscall>
  801e6e:	83 c4 18             	add    $0x18,%esp
}
  801e71:	c9                   	leave  
  801e72:	c3                   	ret    

00801e73 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801e73:	55                   	push   %ebp
  801e74:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801e76:	6a 00                	push   $0x0
  801e78:	6a 00                	push   $0x0
  801e7a:	6a 00                	push   $0x0
  801e7c:	6a 00                	push   $0x0
  801e7e:	6a 00                	push   $0x0
  801e80:	6a 0e                	push   $0xe
  801e82:	e8 9b fe ff ff       	call   801d22 <syscall>
  801e87:	83 c4 18             	add    $0x18,%esp
}
  801e8a:	c9                   	leave  
  801e8b:	c3                   	ret    

00801e8c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e8c:	55                   	push   %ebp
  801e8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e8f:	6a 00                	push   $0x0
  801e91:	6a 00                	push   $0x0
  801e93:	6a 00                	push   $0x0
  801e95:	6a 00                	push   $0x0
  801e97:	6a 00                	push   $0x0
  801e99:	6a 0f                	push   $0xf
  801e9b:	e8 82 fe ff ff       	call   801d22 <syscall>
  801ea0:	83 c4 18             	add    $0x18,%esp
}
  801ea3:	c9                   	leave  
  801ea4:	c3                   	ret    

00801ea5 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ea5:	55                   	push   %ebp
  801ea6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801ea8:	6a 00                	push   $0x0
  801eaa:	6a 00                	push   $0x0
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	ff 75 08             	pushl  0x8(%ebp)
  801eb3:	6a 10                	push   $0x10
  801eb5:	e8 68 fe ff ff       	call   801d22 <syscall>
  801eba:	83 c4 18             	add    $0x18,%esp
}
  801ebd:	c9                   	leave  
  801ebe:	c3                   	ret    

00801ebf <sys_scarce_memory>:

void sys_scarce_memory()
{
  801ebf:	55                   	push   %ebp
  801ec0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801ec2:	6a 00                	push   $0x0
  801ec4:	6a 00                	push   $0x0
  801ec6:	6a 00                	push   $0x0
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 11                	push   $0x11
  801ece:	e8 4f fe ff ff       	call   801d22 <syscall>
  801ed3:	83 c4 18             	add    $0x18,%esp
}
  801ed6:	90                   	nop
  801ed7:	c9                   	leave  
  801ed8:	c3                   	ret    

00801ed9 <sys_cputc>:

void
sys_cputc(const char c)
{
  801ed9:	55                   	push   %ebp
  801eda:	89 e5                	mov    %esp,%ebp
  801edc:	83 ec 04             	sub    $0x4,%esp
  801edf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ee5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	50                   	push   %eax
  801ef2:	6a 01                	push   $0x1
  801ef4:	e8 29 fe ff ff       	call   801d22 <syscall>
  801ef9:	83 c4 18             	add    $0x18,%esp
}
  801efc:	90                   	nop
  801efd:	c9                   	leave  
  801efe:	c3                   	ret    

00801eff <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801eff:	55                   	push   %ebp
  801f00:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f02:	6a 00                	push   $0x0
  801f04:	6a 00                	push   $0x0
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	6a 14                	push   $0x14
  801f0e:	e8 0f fe ff ff       	call   801d22 <syscall>
  801f13:	83 c4 18             	add    $0x18,%esp
}
  801f16:	90                   	nop
  801f17:	c9                   	leave  
  801f18:	c3                   	ret    

00801f19 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f19:	55                   	push   %ebp
  801f1a:	89 e5                	mov    %esp,%ebp
  801f1c:	83 ec 04             	sub    $0x4,%esp
  801f1f:	8b 45 10             	mov    0x10(%ebp),%eax
  801f22:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f25:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f28:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f2f:	6a 00                	push   $0x0
  801f31:	51                   	push   %ecx
  801f32:	52                   	push   %edx
  801f33:	ff 75 0c             	pushl  0xc(%ebp)
  801f36:	50                   	push   %eax
  801f37:	6a 15                	push   $0x15
  801f39:	e8 e4 fd ff ff       	call   801d22 <syscall>
  801f3e:	83 c4 18             	add    $0x18,%esp
}
  801f41:	c9                   	leave  
  801f42:	c3                   	ret    

00801f43 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f43:	55                   	push   %ebp
  801f44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f46:	8b 55 10             	mov    0x10(%ebp),%edx
  801f49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f4c:	6a 00                	push   $0x0
  801f4e:	6a 00                	push   $0x0
  801f50:	52                   	push   %edx
  801f51:	50                   	push   %eax
  801f52:	ff 75 08             	pushl  0x8(%ebp)
  801f55:	6a 16                	push   $0x16
  801f57:	e8 c6 fd ff ff       	call   801d22 <syscall>
  801f5c:	83 c4 18             	add    $0x18,%esp
}
  801f5f:	c9                   	leave  
  801f60:	c3                   	ret    

00801f61 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f61:	55                   	push   %ebp
  801f62:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f64:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f67:	8b 45 08             	mov    0x8(%ebp),%eax
  801f6a:	6a 00                	push   $0x0
  801f6c:	6a 00                	push   $0x0
  801f6e:	6a 00                	push   $0x0
  801f70:	52                   	push   %edx
  801f71:	50                   	push   %eax
  801f72:	6a 17                	push   $0x17
  801f74:	e8 a9 fd ff ff       	call   801d22 <syscall>
  801f79:	83 c4 18             	add    $0x18,%esp
}
  801f7c:	c9                   	leave  
  801f7d:	c3                   	ret    

00801f7e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801f7e:	55                   	push   %ebp
  801f7f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f81:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f84:	8b 45 08             	mov    0x8(%ebp),%eax
  801f87:	6a 00                	push   $0x0
  801f89:	6a 00                	push   $0x0
  801f8b:	6a 00                	push   $0x0
  801f8d:	52                   	push   %edx
  801f8e:	50                   	push   %eax
  801f8f:	6a 18                	push   $0x18
  801f91:	e8 8c fd ff ff       	call   801d22 <syscall>
  801f96:	83 c4 18             	add    $0x18,%esp
}
  801f99:	c9                   	leave  
  801f9a:	c3                   	ret    

00801f9b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f9b:	55                   	push   %ebp
  801f9c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa1:	6a 00                	push   $0x0
  801fa3:	ff 75 14             	pushl  0x14(%ebp)
  801fa6:	ff 75 10             	pushl  0x10(%ebp)
  801fa9:	ff 75 0c             	pushl  0xc(%ebp)
  801fac:	50                   	push   %eax
  801fad:	6a 19                	push   $0x19
  801faf:	e8 6e fd ff ff       	call   801d22 <syscall>
  801fb4:	83 c4 18             	add    $0x18,%esp
}
  801fb7:	c9                   	leave  
  801fb8:	c3                   	ret    

00801fb9 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801fb9:	55                   	push   %ebp
  801fba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801fbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbf:	6a 00                	push   $0x0
  801fc1:	6a 00                	push   $0x0
  801fc3:	6a 00                	push   $0x0
  801fc5:	6a 00                	push   $0x0
  801fc7:	50                   	push   %eax
  801fc8:	6a 1a                	push   $0x1a
  801fca:	e8 53 fd ff ff       	call   801d22 <syscall>
  801fcf:	83 c4 18             	add    $0x18,%esp
}
  801fd2:	90                   	nop
  801fd3:	c9                   	leave  
  801fd4:	c3                   	ret    

00801fd5 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801fd5:	55                   	push   %ebp
  801fd6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801fd8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	50                   	push   %eax
  801fe4:	6a 1b                	push   $0x1b
  801fe6:	e8 37 fd ff ff       	call   801d22 <syscall>
  801feb:	83 c4 18             	add    $0x18,%esp
}
  801fee:	c9                   	leave  
  801fef:	c3                   	ret    

00801ff0 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801ff0:	55                   	push   %ebp
  801ff1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801ff3:	6a 00                	push   $0x0
  801ff5:	6a 00                	push   $0x0
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 05                	push   $0x5
  801fff:	e8 1e fd ff ff       	call   801d22 <syscall>
  802004:	83 c4 18             	add    $0x18,%esp
}
  802007:	c9                   	leave  
  802008:	c3                   	ret    

00802009 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802009:	55                   	push   %ebp
  80200a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80200c:	6a 00                	push   $0x0
  80200e:	6a 00                	push   $0x0
  802010:	6a 00                	push   $0x0
  802012:	6a 00                	push   $0x0
  802014:	6a 00                	push   $0x0
  802016:	6a 06                	push   $0x6
  802018:	e8 05 fd ff ff       	call   801d22 <syscall>
  80201d:	83 c4 18             	add    $0x18,%esp
}
  802020:	c9                   	leave  
  802021:	c3                   	ret    

00802022 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802022:	55                   	push   %ebp
  802023:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802025:	6a 00                	push   $0x0
  802027:	6a 00                	push   $0x0
  802029:	6a 00                	push   $0x0
  80202b:	6a 00                	push   $0x0
  80202d:	6a 00                	push   $0x0
  80202f:	6a 07                	push   $0x7
  802031:	e8 ec fc ff ff       	call   801d22 <syscall>
  802036:	83 c4 18             	add    $0x18,%esp
}
  802039:	c9                   	leave  
  80203a:	c3                   	ret    

0080203b <sys_exit_env>:


void sys_exit_env(void)
{
  80203b:	55                   	push   %ebp
  80203c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80203e:	6a 00                	push   $0x0
  802040:	6a 00                	push   $0x0
  802042:	6a 00                	push   $0x0
  802044:	6a 00                	push   $0x0
  802046:	6a 00                	push   $0x0
  802048:	6a 1c                	push   $0x1c
  80204a:	e8 d3 fc ff ff       	call   801d22 <syscall>
  80204f:	83 c4 18             	add    $0x18,%esp
}
  802052:	90                   	nop
  802053:	c9                   	leave  
  802054:	c3                   	ret    

00802055 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802055:	55                   	push   %ebp
  802056:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802058:	6a 00                	push   $0x0
  80205a:	6a 00                	push   $0x0
  80205c:	ff 75 10             	pushl  0x10(%ebp)
  80205f:	ff 75 0c             	pushl  0xc(%ebp)
  802062:	ff 75 08             	pushl  0x8(%ebp)
  802065:	6a 13                	push   $0x13
  802067:	e8 b6 fc ff ff       	call   801d22 <syscall>
  80206c:	83 c4 18             	add    $0x18,%esp
	return ;
  80206f:	90                   	nop
}
  802070:	c9                   	leave  
  802071:	c3                   	ret    

00802072 <sys_rcr2>:
uint32 sys_rcr2()
{
  802072:	55                   	push   %ebp
  802073:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802075:	6a 00                	push   $0x0
  802077:	6a 00                	push   $0x0
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 1e                	push   $0x1e
  802081:	e8 9c fc ff ff       	call   801d22 <syscall>
  802086:	83 c4 18             	add    $0x18,%esp
}
  802089:	c9                   	leave  
  80208a:	c3                   	ret    

0080208b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80208b:	55                   	push   %ebp
  80208c:	89 e5                	mov    %esp,%ebp
  80208e:	83 ec 04             	sub    $0x4,%esp
  802091:	8b 45 08             	mov    0x8(%ebp),%eax
  802094:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802097:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80209b:	6a 00                	push   $0x0
  80209d:	6a 00                	push   $0x0
  80209f:	6a 00                	push   $0x0
  8020a1:	6a 00                	push   $0x0
  8020a3:	50                   	push   %eax
  8020a4:	6a 1f                	push   $0x1f
  8020a6:	e8 77 fc ff ff       	call   801d22 <syscall>
  8020ab:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ae:	90                   	nop
}
  8020af:	c9                   	leave  
  8020b0:	c3                   	ret    

008020b1 <rsttst>:
void rsttst()
{
  8020b1:	55                   	push   %ebp
  8020b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 00                	push   $0x0
  8020ba:	6a 00                	push   $0x0
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 21                	push   $0x21
  8020c0:	e8 5d fc ff ff       	call   801d22 <syscall>
  8020c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8020c8:	90                   	nop
}
  8020c9:	c9                   	leave  
  8020ca:	c3                   	ret    

008020cb <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8020cb:	55                   	push   %ebp
  8020cc:	89 e5                	mov    %esp,%ebp
  8020ce:	83 ec 04             	sub    $0x4,%esp
  8020d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8020d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8020d7:	8b 55 18             	mov    0x18(%ebp),%edx
  8020da:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8020de:	52                   	push   %edx
  8020df:	50                   	push   %eax
  8020e0:	ff 75 10             	pushl  0x10(%ebp)
  8020e3:	ff 75 0c             	pushl  0xc(%ebp)
  8020e6:	ff 75 08             	pushl  0x8(%ebp)
  8020e9:	6a 20                	push   $0x20
  8020eb:	e8 32 fc ff ff       	call   801d22 <syscall>
  8020f0:	83 c4 18             	add    $0x18,%esp
	return ;
  8020f3:	90                   	nop
}
  8020f4:	c9                   	leave  
  8020f5:	c3                   	ret    

008020f6 <chktst>:
void chktst(uint32 n)
{
  8020f6:	55                   	push   %ebp
  8020f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8020f9:	6a 00                	push   $0x0
  8020fb:	6a 00                	push   $0x0
  8020fd:	6a 00                	push   $0x0
  8020ff:	6a 00                	push   $0x0
  802101:	ff 75 08             	pushl  0x8(%ebp)
  802104:	6a 22                	push   $0x22
  802106:	e8 17 fc ff ff       	call   801d22 <syscall>
  80210b:	83 c4 18             	add    $0x18,%esp
	return ;
  80210e:	90                   	nop
}
  80210f:	c9                   	leave  
  802110:	c3                   	ret    

00802111 <inctst>:

void inctst()
{
  802111:	55                   	push   %ebp
  802112:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802114:	6a 00                	push   $0x0
  802116:	6a 00                	push   $0x0
  802118:	6a 00                	push   $0x0
  80211a:	6a 00                	push   $0x0
  80211c:	6a 00                	push   $0x0
  80211e:	6a 23                	push   $0x23
  802120:	e8 fd fb ff ff       	call   801d22 <syscall>
  802125:	83 c4 18             	add    $0x18,%esp
	return ;
  802128:	90                   	nop
}
  802129:	c9                   	leave  
  80212a:	c3                   	ret    

0080212b <gettst>:
uint32 gettst()
{
  80212b:	55                   	push   %ebp
  80212c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80212e:	6a 00                	push   $0x0
  802130:	6a 00                	push   $0x0
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	6a 00                	push   $0x0
  802138:	6a 24                	push   $0x24
  80213a:	e8 e3 fb ff ff       	call   801d22 <syscall>
  80213f:	83 c4 18             	add    $0x18,%esp
}
  802142:	c9                   	leave  
  802143:	c3                   	ret    

00802144 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802144:	55                   	push   %ebp
  802145:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802147:	6a 00                	push   $0x0
  802149:	6a 00                	push   $0x0
  80214b:	6a 00                	push   $0x0
  80214d:	6a 00                	push   $0x0
  80214f:	6a 00                	push   $0x0
  802151:	6a 25                	push   $0x25
  802153:	e8 ca fb ff ff       	call   801d22 <syscall>
  802158:	83 c4 18             	add    $0x18,%esp
  80215b:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802160:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802165:	c9                   	leave  
  802166:	c3                   	ret    

00802167 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802167:	55                   	push   %ebp
  802168:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80216a:	8b 45 08             	mov    0x8(%ebp),%eax
  80216d:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802172:	6a 00                	push   $0x0
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	6a 00                	push   $0x0
  80217a:	ff 75 08             	pushl  0x8(%ebp)
  80217d:	6a 26                	push   $0x26
  80217f:	e8 9e fb ff ff       	call   801d22 <syscall>
  802184:	83 c4 18             	add    $0x18,%esp
	return ;
  802187:	90                   	nop
}
  802188:	c9                   	leave  
  802189:	c3                   	ret    

0080218a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80218a:	55                   	push   %ebp
  80218b:	89 e5                	mov    %esp,%ebp
  80218d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80218e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802191:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802194:	8b 55 0c             	mov    0xc(%ebp),%edx
  802197:	8b 45 08             	mov    0x8(%ebp),%eax
  80219a:	6a 00                	push   $0x0
  80219c:	53                   	push   %ebx
  80219d:	51                   	push   %ecx
  80219e:	52                   	push   %edx
  80219f:	50                   	push   %eax
  8021a0:	6a 27                	push   $0x27
  8021a2:	e8 7b fb ff ff       	call   801d22 <syscall>
  8021a7:	83 c4 18             	add    $0x18,%esp
}
  8021aa:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021ad:	c9                   	leave  
  8021ae:	c3                   	ret    

008021af <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021af:	55                   	push   %ebp
  8021b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021b8:	6a 00                	push   $0x0
  8021ba:	6a 00                	push   $0x0
  8021bc:	6a 00                	push   $0x0
  8021be:	52                   	push   %edx
  8021bf:	50                   	push   %eax
  8021c0:	6a 28                	push   $0x28
  8021c2:	e8 5b fb ff ff       	call   801d22 <syscall>
  8021c7:	83 c4 18             	add    $0x18,%esp
}
  8021ca:	c9                   	leave  
  8021cb:	c3                   	ret    

008021cc <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8021cc:	55                   	push   %ebp
  8021cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8021cf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8021d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d8:	6a 00                	push   $0x0
  8021da:	51                   	push   %ecx
  8021db:	ff 75 10             	pushl  0x10(%ebp)
  8021de:	52                   	push   %edx
  8021df:	50                   	push   %eax
  8021e0:	6a 29                	push   $0x29
  8021e2:	e8 3b fb ff ff       	call   801d22 <syscall>
  8021e7:	83 c4 18             	add    $0x18,%esp
}
  8021ea:	c9                   	leave  
  8021eb:	c3                   	ret    

008021ec <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8021ec:	55                   	push   %ebp
  8021ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8021ef:	6a 00                	push   $0x0
  8021f1:	6a 00                	push   $0x0
  8021f3:	ff 75 10             	pushl  0x10(%ebp)
  8021f6:	ff 75 0c             	pushl  0xc(%ebp)
  8021f9:	ff 75 08             	pushl  0x8(%ebp)
  8021fc:	6a 12                	push   $0x12
  8021fe:	e8 1f fb ff ff       	call   801d22 <syscall>
  802203:	83 c4 18             	add    $0x18,%esp
	return ;
  802206:	90                   	nop
}
  802207:	c9                   	leave  
  802208:	c3                   	ret    

00802209 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802209:	55                   	push   %ebp
  80220a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80220c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80220f:	8b 45 08             	mov    0x8(%ebp),%eax
  802212:	6a 00                	push   $0x0
  802214:	6a 00                	push   $0x0
  802216:	6a 00                	push   $0x0
  802218:	52                   	push   %edx
  802219:	50                   	push   %eax
  80221a:	6a 2a                	push   $0x2a
  80221c:	e8 01 fb ff ff       	call   801d22 <syscall>
  802221:	83 c4 18             	add    $0x18,%esp
	return;
  802224:	90                   	nop
}
  802225:	c9                   	leave  
  802226:	c3                   	ret    

00802227 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802227:	55                   	push   %ebp
  802228:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80222a:	6a 00                	push   $0x0
  80222c:	6a 00                	push   $0x0
  80222e:	6a 00                	push   $0x0
  802230:	6a 00                	push   $0x0
  802232:	6a 00                	push   $0x0
  802234:	6a 2b                	push   $0x2b
  802236:	e8 e7 fa ff ff       	call   801d22 <syscall>
  80223b:	83 c4 18             	add    $0x18,%esp
}
  80223e:	c9                   	leave  
  80223f:	c3                   	ret    

00802240 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802240:	55                   	push   %ebp
  802241:	89 e5                	mov    %esp,%ebp
  802243:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802246:	83 ec 04             	sub    $0x4,%esp
  802249:	68 0c 35 80 00       	push   $0x80350c
  80224e:	68 0a 01 00 00       	push   $0x10a
  802253:	68 1c 35 80 00       	push   $0x80351c
  802258:	e8 89 e1 ff ff       	call   8003e6 <_panic>

0080225d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80225d:	55                   	push   %ebp
  80225e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802260:	6a 00                	push   $0x0
  802262:	6a 00                	push   $0x0
  802264:	6a 00                	push   $0x0
  802266:	ff 75 0c             	pushl  0xc(%ebp)
  802269:	ff 75 08             	pushl  0x8(%ebp)
  80226c:	6a 33                	push   $0x33
  80226e:	e8 af fa ff ff       	call   801d22 <syscall>
  802273:	83 c4 18             	add    $0x18,%esp
	return;
  802276:	90                   	nop
}
  802277:	c9                   	leave  
  802278:	c3                   	ret    

00802279 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802279:	55                   	push   %ebp
  80227a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80227c:	6a 00                	push   $0x0
  80227e:	6a 00                	push   $0x0
  802280:	6a 00                	push   $0x0
  802282:	ff 75 0c             	pushl  0xc(%ebp)
  802285:	ff 75 08             	pushl  0x8(%ebp)
  802288:	6a 34                	push   $0x34
  80228a:	e8 93 fa ff ff       	call   801d22 <syscall>
  80228f:	83 c4 18             	add    $0x18,%esp
	return ;
  802292:	90                   	nop
}
  802293:	c9                   	leave  
  802294:	c3                   	ret    

00802295 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802295:	55                   	push   %ebp
  802296:	89 e5                	mov    %esp,%ebp
  802298:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80229b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022a2:	eb 36                	jmp    8022da <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022a7:	c1 e0 04             	shl    $0x4,%eax
  8022aa:	05 60 40 80 00       	add    $0x804060,%eax
  8022af:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022b5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022b8:	c1 e0 04             	shl    $0x4,%eax
  8022bb:	05 64 40 80 00       	add    $0x804064,%eax
  8022c0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022c9:	c1 e0 04             	shl    $0x4,%eax
  8022cc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022d1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022d7:	ff 45 fc             	incl   -0x4(%ebp)
  8022da:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8022de:	7e c4                	jle    8022a4 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8022e0:	90                   	nop
  8022e1:	c9                   	leave  
  8022e2:	c3                   	ret    

008022e3 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8022e3:	55                   	push   %ebp
  8022e4:	89 e5                	mov    %esp,%ebp
  8022e6:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022e9:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8022f0:	eb 24                	jmp    802316 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8022f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022f5:	c1 e0 04             	shl    $0x4,%eax
  8022f8:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022fd:	8b 00                	mov    (%eax),%eax
  8022ff:	83 ec 04             	sub    $0x4,%esp
  802302:	50                   	push   %eax
  802303:	ff 75 f4             	pushl  -0xc(%ebp)
  802306:	68 2c 35 80 00       	push   $0x80352c
  80230b:	e8 a4 e3 ff ff       	call   8006b4 <cprintf>
  802310:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802313:	ff 45 f4             	incl   -0xc(%ebp)
  802316:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80231a:	7e d6                	jle    8022f2 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80231c:	90                   	nop
  80231d:	c9                   	leave  
  80231e:	c3                   	ret    

0080231f <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80231f:	55                   	push   %ebp
  802320:	89 e5                	mov    %esp,%ebp
  802322:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802325:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802329:	75 07                	jne    802332 <get_block_size+0x13>
			return 0;
  80232b:	b8 00 00 00 00       	mov    $0x0,%eax
  802330:	eb 1c                	jmp    80234e <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802332:	8b 45 08             	mov    0x8(%ebp),%eax
  802335:	83 e8 0a             	sub    $0xa,%eax
  802338:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80233b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80233e:	8a 00                	mov    (%eax),%al
  802340:	0f b6 c0             	movzbl %al,%eax
  802343:	ba 01 00 00 00       	mov    $0x1,%edx
  802348:	88 c1                	mov    %al,%cl
  80234a:	d3 e2                	shl    %cl,%edx
  80234c:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80234e:	c9                   	leave  
  80234f:	c3                   	ret    

00802350 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802350:	55                   	push   %ebp
  802351:	89 e5                	mov    %esp,%ebp
  802353:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802356:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80235a:	75 0a                	jne    802366 <alloc_block+0x16>
			return NULL;
  80235c:	b8 00 00 00 00       	mov    $0x0,%eax
  802361:	e9 b7 02 00 00       	jmp    80261d <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802366:	8b 45 08             	mov    0x8(%ebp),%eax
  802369:	83 c0 0a             	add    $0xa,%eax
  80236c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  80236f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802376:	eb 03                	jmp    80237b <alloc_block+0x2b>
		{
			target_level++;
  802378:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  80237b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80237e:	ba 01 00 00 00       	mov    $0x1,%edx
  802383:	88 c1                	mov    %al,%cl
  802385:	d3 e2                	shl    %cl,%edx
  802387:	89 d0                	mov    %edx,%eax
  802389:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80238c:	72 ea                	jb     802378 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80238e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802392:	7e 0a                	jle    80239e <alloc_block+0x4e>
			return NULL;
  802394:	b8 00 00 00 00       	mov    $0x0,%eax
  802399:	e9 7f 02 00 00       	jmp    80261d <alloc_block+0x2cd>

		int current_level = target_level;
  80239e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023a1:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023a4:	eb 03                	jmp    8023a9 <alloc_block+0x59>
		{
			current_level++;
  8023a6:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023a9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023ad:	7f 11                	jg     8023c0 <alloc_block+0x70>
  8023af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023b2:	c1 e0 04             	shl    $0x4,%eax
  8023b5:	05 60 40 80 00       	add    $0x804060,%eax
  8023ba:	8b 00                	mov    (%eax),%eax
  8023bc:	85 c0                	test   %eax,%eax
  8023be:	74 e6                	je     8023a6 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8023c0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023c4:	0f 8e 94 00 00 00    	jle    80245e <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8023ca:	e8 09 f2 ff ff       	call   8015d8 <create_buddy_space>
  8023cf:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8023d2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023d6:	75 0a                	jne    8023e2 <alloc_block+0x92>
				return NULL;
  8023d8:	b8 00 00 00 00       	mov    $0x0,%eax
  8023dd:	e9 3b 02 00 00       	jmp    80261d <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8023e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8023e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023eb:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8023ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023f1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8023f5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023f9:	75 14                	jne    80240f <alloc_block+0xbf>
  8023fb:	83 ec 04             	sub    $0x4,%esp
  8023fe:	68 3c 35 80 00       	push   $0x80353c
  802403:	6a 5b                	push   $0x5b
  802405:	68 5f 35 80 00       	push   $0x80355f
  80240a:	e8 d7 df ff ff       	call   8003e6 <_panic>
  80240f:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802415:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802418:	89 50 02             	mov    %edx,0x2(%eax)
  80241b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80241e:	8b 40 02             	mov    0x2(%eax),%eax
  802421:	85 c0                	test   %eax,%eax
  802423:	74 0d                	je     802432 <alloc_block+0xe2>
  802425:	a1 10 41 80 00       	mov    0x804110,%eax
  80242a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80242d:	89 50 06             	mov    %edx,0x6(%eax)
  802430:	eb 08                	jmp    80243a <alloc_block+0xea>
  802432:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802435:	a3 14 41 80 00       	mov    %eax,0x804114
  80243a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80243d:	a3 10 41 80 00       	mov    %eax,0x804110
  802442:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802445:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80244c:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802451:	40                   	inc    %eax
  802452:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802457:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  80245e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802461:	c1 e0 04             	shl    $0x4,%eax
  802464:	05 60 40 80 00       	add    $0x804060,%eax
  802469:	8b 00                	mov    (%eax),%eax
  80246b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  80246e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802472:	75 14                	jne    802488 <alloc_block+0x138>
  802474:	83 ec 04             	sub    $0x4,%esp
  802477:	68 77 35 80 00       	push   $0x803577
  80247c:	6a 60                	push   $0x60
  80247e:	68 5f 35 80 00       	push   $0x80355f
  802483:	e8 5e df ff ff       	call   8003e6 <_panic>
  802488:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80248b:	8b 40 02             	mov    0x2(%eax),%eax
  80248e:	85 c0                	test   %eax,%eax
  802490:	74 11                	je     8024a3 <alloc_block+0x153>
  802492:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802495:	8b 40 02             	mov    0x2(%eax),%eax
  802498:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80249b:	8b 52 06             	mov    0x6(%edx),%edx
  80249e:	89 50 06             	mov    %edx,0x6(%eax)
  8024a1:	eb 14                	jmp    8024b7 <alloc_block+0x167>
  8024a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024a6:	8b 40 06             	mov    0x6(%eax),%eax
  8024a9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8024ac:	c1 e2 04             	shl    $0x4,%edx
  8024af:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8024b5:	89 02                	mov    %eax,(%edx)
  8024b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024ba:	8b 40 06             	mov    0x6(%eax),%eax
  8024bd:	85 c0                	test   %eax,%eax
  8024bf:	74 11                	je     8024d2 <alloc_block+0x182>
  8024c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024c4:	8b 40 06             	mov    0x6(%eax),%eax
  8024c7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8024ca:	8b 52 02             	mov    0x2(%edx),%edx
  8024cd:	89 50 02             	mov    %edx,0x2(%eax)
  8024d0:	eb 14                	jmp    8024e6 <alloc_block+0x196>
  8024d2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024d5:	8b 40 02             	mov    0x2(%eax),%eax
  8024d8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8024db:	c1 e2 04             	shl    $0x4,%edx
  8024de:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8024e4:	89 02                	mov    %eax,(%edx)
  8024e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024e9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8024f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024f3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024fd:	c1 e0 04             	shl    $0x4,%eax
  802500:	05 6c 40 80 00       	add    $0x80406c,%eax
  802505:	8b 00                	mov    (%eax),%eax
  802507:	8d 50 ff             	lea    -0x1(%eax),%edx
  80250a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80250d:	c1 e0 04             	shl    $0x4,%eax
  802510:	05 6c 40 80 00       	add    $0x80406c,%eax
  802515:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802517:	e9 de 00 00 00       	jmp    8025fa <alloc_block+0x2aa>
		{
			current_level--;
  80251c:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  80251f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802522:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802525:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802528:	ba 01 00 00 00       	mov    $0x1,%edx
  80252d:	88 c1                	mov    %al,%cl
  80252f:	d3 e2                	shl    %cl,%edx
  802531:	89 d0                	mov    %edx,%eax
  802533:	89 c2                	mov    %eax,%edx
  802535:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802538:	01 d0                	add    %edx,%eax
  80253a:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80253d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802540:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802543:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802546:	88 c2                	mov    %al,%dl
  802548:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80254b:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  80254d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802550:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802554:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802557:	88 c2                	mov    %al,%dl
  802559:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80255c:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  80255e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802561:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802565:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802569:	75 14                	jne    80257f <alloc_block+0x22f>
  80256b:	83 ec 04             	sub    $0x4,%esp
  80256e:	68 3c 35 80 00       	push   $0x80353c
  802573:	6a 70                	push   $0x70
  802575:	68 5f 35 80 00       	push   $0x80355f
  80257a:	e8 67 de ff ff       	call   8003e6 <_panic>
  80257f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802582:	c1 e0 04             	shl    $0x4,%eax
  802585:	05 60 40 80 00       	add    $0x804060,%eax
  80258a:	8b 10                	mov    (%eax),%edx
  80258c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80258f:	89 50 02             	mov    %edx,0x2(%eax)
  802592:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802595:	8b 40 02             	mov    0x2(%eax),%eax
  802598:	85 c0                	test   %eax,%eax
  80259a:	74 15                	je     8025b1 <alloc_block+0x261>
  80259c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80259f:	c1 e0 04             	shl    $0x4,%eax
  8025a2:	05 60 40 80 00       	add    $0x804060,%eax
  8025a7:	8b 00                	mov    (%eax),%eax
  8025a9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025ac:	89 50 06             	mov    %edx,0x6(%eax)
  8025af:	eb 11                	jmp    8025c2 <alloc_block+0x272>
  8025b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025b4:	c1 e0 04             	shl    $0x4,%eax
  8025b7:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c0:	89 02                	mov    %eax,(%edx)
  8025c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025c5:	c1 e0 04             	shl    $0x4,%eax
  8025c8:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8025ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d1:	89 02                	mov    %eax,(%edx)
  8025d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025e0:	c1 e0 04             	shl    $0x4,%eax
  8025e3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025e8:	8b 00                	mov    (%eax),%eax
  8025ea:	8d 50 01             	lea    0x1(%eax),%edx
  8025ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025f0:	c1 e0 04             	shl    $0x4,%eax
  8025f3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025f8:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8025fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025fd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802600:	0f 8f 16 ff ff ff    	jg     80251c <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802606:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802609:	88 c2                	mov    %al,%dl
  80260b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80260e:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802610:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802613:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802617:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80261a:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  80261d:	c9                   	leave  
  80261e:	c3                   	ret    

0080261f <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80261f:	55                   	push   %ebp
  802620:	89 e5                	mov    %esp,%ebp
  802622:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802625:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802629:	0f 84 6e 03 00 00    	je     80299d <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80262f:	8b 45 08             	mov    0x8(%ebp),%eax
  802632:	83 e8 0a             	sub    $0xa,%eax
  802635:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802638:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80263b:	8a 40 01             	mov    0x1(%eax),%al
  80263e:	84 c0                	test   %al,%al
  802640:	0f 85 5a 03 00 00    	jne    8029a0 <free_block+0x381>
			return;

		int current_level = block->level;
  802646:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802649:	8a 00                	mov    (%eax),%al
  80264b:	0f b6 c0             	movzbl %al,%eax
  80264e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802651:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802654:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802658:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80265b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  80265e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802661:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802664:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802667:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80266c:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  80266f:	e9 34 01 00 00       	jmp    8027a8 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802674:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802677:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80267a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  80267d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802680:	ba 01 00 00 00       	mov    $0x1,%edx
  802685:	88 c1                	mov    %al,%cl
  802687:	d3 e2                	shl    %cl,%edx
  802689:	89 d0                	mov    %edx,%eax
  80268b:	33 45 e0             	xor    -0x20(%ebp),%eax
  80268e:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802691:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802694:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802697:	01 d0                	add    %edx,%eax
  802699:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  80269c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80269f:	05 00 10 00 00       	add    $0x1000,%eax
  8026a4:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8026a7:	0f 86 07 01 00 00    	jbe    8027b4 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8026ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8026b0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8026b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026b6:	8a 40 01             	mov    0x1(%eax),%al
  8026b9:	84 c0                	test   %al,%al
  8026bb:	0f 84 f4 00 00 00    	je     8027b5 <free_block+0x196>
  8026c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026c4:	8a 00                	mov    (%eax),%al
  8026c6:	0f b6 c0             	movzbl %al,%eax
  8026c9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8026cc:	0f 85 e3 00 00 00    	jne    8027b5 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8026d2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8026d6:	75 17                	jne    8026ef <free_block+0xd0>
  8026d8:	83 ec 04             	sub    $0x4,%esp
  8026db:	68 77 35 80 00       	push   $0x803577
  8026e0:	68 9f 00 00 00       	push   $0x9f
  8026e5:	68 5f 35 80 00       	push   $0x80355f
  8026ea:	e8 f7 dc ff ff       	call   8003e6 <_panic>
  8026ef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026f2:	8b 40 02             	mov    0x2(%eax),%eax
  8026f5:	85 c0                	test   %eax,%eax
  8026f7:	74 11                	je     80270a <free_block+0xeb>
  8026f9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026fc:	8b 40 02             	mov    0x2(%eax),%eax
  8026ff:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802702:	8b 52 06             	mov    0x6(%edx),%edx
  802705:	89 50 06             	mov    %edx,0x6(%eax)
  802708:	eb 14                	jmp    80271e <free_block+0xff>
  80270a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80270d:	8b 40 06             	mov    0x6(%eax),%eax
  802710:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802713:	c1 e2 04             	shl    $0x4,%edx
  802716:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80271c:	89 02                	mov    %eax,(%edx)
  80271e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802721:	8b 40 06             	mov    0x6(%eax),%eax
  802724:	85 c0                	test   %eax,%eax
  802726:	74 11                	je     802739 <free_block+0x11a>
  802728:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80272b:	8b 40 06             	mov    0x6(%eax),%eax
  80272e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802731:	8b 52 02             	mov    0x2(%edx),%edx
  802734:	89 50 02             	mov    %edx,0x2(%eax)
  802737:	eb 14                	jmp    80274d <free_block+0x12e>
  802739:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80273c:	8b 40 02             	mov    0x2(%eax),%eax
  80273f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802742:	c1 e2 04             	shl    $0x4,%edx
  802745:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80274b:	89 02                	mov    %eax,(%edx)
  80274d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802750:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802757:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80275a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802761:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802764:	c1 e0 04             	shl    $0x4,%eax
  802767:	05 6c 40 80 00       	add    $0x80406c,%eax
  80276c:	8b 00                	mov    (%eax),%eax
  80276e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802771:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802774:	c1 e0 04             	shl    $0x4,%eax
  802777:	05 6c 40 80 00       	add    $0x80406c,%eax
  80277c:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80277e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802781:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802784:	39 c2                	cmp    %eax,%edx
  802786:	73 06                	jae    80278e <free_block+0x16f>
				{
					block = buddy;
  802788:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80278b:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80278e:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802791:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802794:	88 c2                	mov    %al,%dl
  802796:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802799:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80279b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80279e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8027a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8027a8:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8027ac:	0f 8e c2 fe ff ff    	jle    802674 <free_block+0x55>
  8027b2:	eb 01                	jmp    8027b5 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8027b4:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8027b5:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8027b9:	0f 85 44 01 00 00    	jne    802903 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8027bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c2:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8027c5:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8027c8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8027cb:	80 f4 08             	xor    $0x8,%ah
  8027ce:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8027d1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8027d4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8027d7:	01 d0                	add    %edx,%eax
  8027d9:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8027dc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027df:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8027e2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027e5:	8a 40 01             	mov    0x1(%eax),%al
  8027e8:	84 c0                	test   %al,%al
  8027ea:	0f 84 a9 00 00 00    	je     802899 <free_block+0x27a>
  8027f0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027f3:	8a 00                	mov    (%eax),%al
  8027f5:	3c 0b                	cmp    $0xb,%al
  8027f7:	0f 85 9c 00 00 00    	jne    802899 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8027fd:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802801:	75 17                	jne    80281a <free_block+0x1fb>
  802803:	83 ec 04             	sub    $0x4,%esp
  802806:	68 77 35 80 00       	push   $0x803577
  80280b:	68 bb 00 00 00       	push   $0xbb
  802810:	68 5f 35 80 00       	push   $0x80355f
  802815:	e8 cc db ff ff       	call   8003e6 <_panic>
  80281a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80281d:	8b 40 02             	mov    0x2(%eax),%eax
  802820:	85 c0                	test   %eax,%eax
  802822:	74 11                	je     802835 <free_block+0x216>
  802824:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802827:	8b 40 02             	mov    0x2(%eax),%eax
  80282a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80282d:	8b 52 06             	mov    0x6(%edx),%edx
  802830:	89 50 06             	mov    %edx,0x6(%eax)
  802833:	eb 0b                	jmp    802840 <free_block+0x221>
  802835:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802838:	8b 40 06             	mov    0x6(%eax),%eax
  80283b:	a3 14 41 80 00       	mov    %eax,0x804114
  802840:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802843:	8b 40 06             	mov    0x6(%eax),%eax
  802846:	85 c0                	test   %eax,%eax
  802848:	74 11                	je     80285b <free_block+0x23c>
  80284a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80284d:	8b 40 06             	mov    0x6(%eax),%eax
  802850:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802853:	8b 52 02             	mov    0x2(%edx),%edx
  802856:	89 50 02             	mov    %edx,0x2(%eax)
  802859:	eb 0b                	jmp    802866 <free_block+0x247>
  80285b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80285e:	8b 40 02             	mov    0x2(%eax),%eax
  802861:	a3 10 41 80 00       	mov    %eax,0x804110
  802866:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802869:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802870:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802873:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80287a:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80287f:	48                   	dec    %eax
  802880:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802885:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802888:	83 ec 0c             	sub    $0xc,%esp
  80288b:	50                   	push   %eax
  80288c:	e8 11 ee ff ff       	call   8016a2 <delete_buddy_space>
  802891:	83 c4 10             	add    $0x10,%esp
  802894:	e9 08 01 00 00       	jmp    8029a1 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802899:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80289d:	75 17                	jne    8028b6 <free_block+0x297>
  80289f:	83 ec 04             	sub    $0x4,%esp
  8028a2:	68 98 35 80 00       	push   $0x803598
  8028a7:	68 c0 00 00 00       	push   $0xc0
  8028ac:	68 5f 35 80 00       	push   $0x80355f
  8028b1:	e8 30 db ff ff       	call   8003e6 <_panic>
  8028b6:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8028bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028bf:	89 50 06             	mov    %edx,0x6(%eax)
  8028c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c5:	8b 40 06             	mov    0x6(%eax),%eax
  8028c8:	85 c0                	test   %eax,%eax
  8028ca:	74 0d                	je     8028d9 <free_block+0x2ba>
  8028cc:	a1 14 41 80 00       	mov    0x804114,%eax
  8028d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028d4:	89 50 02             	mov    %edx,0x2(%eax)
  8028d7:	eb 08                	jmp    8028e1 <free_block+0x2c2>
  8028d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028dc:	a3 10 41 80 00       	mov    %eax,0x804110
  8028e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e4:	a3 14 41 80 00       	mov    %eax,0x804114
  8028e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ec:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028f3:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028f8:	40                   	inc    %eax
  8028f9:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8028fe:	e9 9e 00 00 00       	jmp    8029a1 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802903:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802907:	75 17                	jne    802920 <free_block+0x301>
  802909:	83 ec 04             	sub    $0x4,%esp
  80290c:	68 98 35 80 00       	push   $0x803598
  802911:	68 c5 00 00 00       	push   $0xc5
  802916:	68 5f 35 80 00       	push   $0x80355f
  80291b:	e8 c6 da ff ff       	call   8003e6 <_panic>
  802920:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802923:	c1 e0 04             	shl    $0x4,%eax
  802926:	05 64 40 80 00       	add    $0x804064,%eax
  80292b:	8b 10                	mov    (%eax),%edx
  80292d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802930:	89 50 06             	mov    %edx,0x6(%eax)
  802933:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802936:	8b 40 06             	mov    0x6(%eax),%eax
  802939:	85 c0                	test   %eax,%eax
  80293b:	74 15                	je     802952 <free_block+0x333>
  80293d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802940:	c1 e0 04             	shl    $0x4,%eax
  802943:	05 64 40 80 00       	add    $0x804064,%eax
  802948:	8b 00                	mov    (%eax),%eax
  80294a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80294d:	89 50 02             	mov    %edx,0x2(%eax)
  802950:	eb 11                	jmp    802963 <free_block+0x344>
  802952:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802955:	c1 e0 04             	shl    $0x4,%eax
  802958:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80295e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802961:	89 02                	mov    %eax,(%edx)
  802963:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802966:	c1 e0 04             	shl    $0x4,%eax
  802969:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80296f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802972:	89 02                	mov    %eax,(%edx)
  802974:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802977:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80297e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802981:	c1 e0 04             	shl    $0x4,%eax
  802984:	05 6c 40 80 00       	add    $0x80406c,%eax
  802989:	8b 00                	mov    (%eax),%eax
  80298b:	8d 50 01             	lea    0x1(%eax),%edx
  80298e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802991:	c1 e0 04             	shl    $0x4,%eax
  802994:	05 6c 40 80 00       	add    $0x80406c,%eax
  802999:	89 10                	mov    %edx,(%eax)
  80299b:	eb 04                	jmp    8029a1 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80299d:	90                   	nop
  80299e:	eb 01                	jmp    8029a1 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8029a0:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8029a1:	c9                   	leave  
  8029a2:	c3                   	ret    

008029a3 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029a3:	55                   	push   %ebp
  8029a4:	89 e5                	mov    %esp,%ebp
  8029a6:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029a9:	83 ec 04             	sub    $0x4,%esp
  8029ac:	68 bc 35 80 00       	push   $0x8035bc
  8029b1:	68 d6 00 00 00       	push   $0xd6
  8029b6:	68 5f 35 80 00       	push   $0x80355f
  8029bb:	e8 26 da ff ff       	call   8003e6 <_panic>

008029c0 <__udivdi3>:
  8029c0:	55                   	push   %ebp
  8029c1:	57                   	push   %edi
  8029c2:	56                   	push   %esi
  8029c3:	53                   	push   %ebx
  8029c4:	83 ec 1c             	sub    $0x1c,%esp
  8029c7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8029cb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8029cf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8029d3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8029d7:	89 ca                	mov    %ecx,%edx
  8029d9:	89 f8                	mov    %edi,%eax
  8029db:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8029df:	85 f6                	test   %esi,%esi
  8029e1:	75 2d                	jne    802a10 <__udivdi3+0x50>
  8029e3:	39 cf                	cmp    %ecx,%edi
  8029e5:	77 65                	ja     802a4c <__udivdi3+0x8c>
  8029e7:	89 fd                	mov    %edi,%ebp
  8029e9:	85 ff                	test   %edi,%edi
  8029eb:	75 0b                	jne    8029f8 <__udivdi3+0x38>
  8029ed:	b8 01 00 00 00       	mov    $0x1,%eax
  8029f2:	31 d2                	xor    %edx,%edx
  8029f4:	f7 f7                	div    %edi
  8029f6:	89 c5                	mov    %eax,%ebp
  8029f8:	31 d2                	xor    %edx,%edx
  8029fa:	89 c8                	mov    %ecx,%eax
  8029fc:	f7 f5                	div    %ebp
  8029fe:	89 c1                	mov    %eax,%ecx
  802a00:	89 d8                	mov    %ebx,%eax
  802a02:	f7 f5                	div    %ebp
  802a04:	89 cf                	mov    %ecx,%edi
  802a06:	89 fa                	mov    %edi,%edx
  802a08:	83 c4 1c             	add    $0x1c,%esp
  802a0b:	5b                   	pop    %ebx
  802a0c:	5e                   	pop    %esi
  802a0d:	5f                   	pop    %edi
  802a0e:	5d                   	pop    %ebp
  802a0f:	c3                   	ret    
  802a10:	39 ce                	cmp    %ecx,%esi
  802a12:	77 28                	ja     802a3c <__udivdi3+0x7c>
  802a14:	0f bd fe             	bsr    %esi,%edi
  802a17:	83 f7 1f             	xor    $0x1f,%edi
  802a1a:	75 40                	jne    802a5c <__udivdi3+0x9c>
  802a1c:	39 ce                	cmp    %ecx,%esi
  802a1e:	72 0a                	jb     802a2a <__udivdi3+0x6a>
  802a20:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802a24:	0f 87 9e 00 00 00    	ja     802ac8 <__udivdi3+0x108>
  802a2a:	b8 01 00 00 00       	mov    $0x1,%eax
  802a2f:	89 fa                	mov    %edi,%edx
  802a31:	83 c4 1c             	add    $0x1c,%esp
  802a34:	5b                   	pop    %ebx
  802a35:	5e                   	pop    %esi
  802a36:	5f                   	pop    %edi
  802a37:	5d                   	pop    %ebp
  802a38:	c3                   	ret    
  802a39:	8d 76 00             	lea    0x0(%esi),%esi
  802a3c:	31 ff                	xor    %edi,%edi
  802a3e:	31 c0                	xor    %eax,%eax
  802a40:	89 fa                	mov    %edi,%edx
  802a42:	83 c4 1c             	add    $0x1c,%esp
  802a45:	5b                   	pop    %ebx
  802a46:	5e                   	pop    %esi
  802a47:	5f                   	pop    %edi
  802a48:	5d                   	pop    %ebp
  802a49:	c3                   	ret    
  802a4a:	66 90                	xchg   %ax,%ax
  802a4c:	89 d8                	mov    %ebx,%eax
  802a4e:	f7 f7                	div    %edi
  802a50:	31 ff                	xor    %edi,%edi
  802a52:	89 fa                	mov    %edi,%edx
  802a54:	83 c4 1c             	add    $0x1c,%esp
  802a57:	5b                   	pop    %ebx
  802a58:	5e                   	pop    %esi
  802a59:	5f                   	pop    %edi
  802a5a:	5d                   	pop    %ebp
  802a5b:	c3                   	ret    
  802a5c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802a61:	89 eb                	mov    %ebp,%ebx
  802a63:	29 fb                	sub    %edi,%ebx
  802a65:	89 f9                	mov    %edi,%ecx
  802a67:	d3 e6                	shl    %cl,%esi
  802a69:	89 c5                	mov    %eax,%ebp
  802a6b:	88 d9                	mov    %bl,%cl
  802a6d:	d3 ed                	shr    %cl,%ebp
  802a6f:	89 e9                	mov    %ebp,%ecx
  802a71:	09 f1                	or     %esi,%ecx
  802a73:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802a77:	89 f9                	mov    %edi,%ecx
  802a79:	d3 e0                	shl    %cl,%eax
  802a7b:	89 c5                	mov    %eax,%ebp
  802a7d:	89 d6                	mov    %edx,%esi
  802a7f:	88 d9                	mov    %bl,%cl
  802a81:	d3 ee                	shr    %cl,%esi
  802a83:	89 f9                	mov    %edi,%ecx
  802a85:	d3 e2                	shl    %cl,%edx
  802a87:	8b 44 24 08          	mov    0x8(%esp),%eax
  802a8b:	88 d9                	mov    %bl,%cl
  802a8d:	d3 e8                	shr    %cl,%eax
  802a8f:	09 c2                	or     %eax,%edx
  802a91:	89 d0                	mov    %edx,%eax
  802a93:	89 f2                	mov    %esi,%edx
  802a95:	f7 74 24 0c          	divl   0xc(%esp)
  802a99:	89 d6                	mov    %edx,%esi
  802a9b:	89 c3                	mov    %eax,%ebx
  802a9d:	f7 e5                	mul    %ebp
  802a9f:	39 d6                	cmp    %edx,%esi
  802aa1:	72 19                	jb     802abc <__udivdi3+0xfc>
  802aa3:	74 0b                	je     802ab0 <__udivdi3+0xf0>
  802aa5:	89 d8                	mov    %ebx,%eax
  802aa7:	31 ff                	xor    %edi,%edi
  802aa9:	e9 58 ff ff ff       	jmp    802a06 <__udivdi3+0x46>
  802aae:	66 90                	xchg   %ax,%ax
  802ab0:	8b 54 24 08          	mov    0x8(%esp),%edx
  802ab4:	89 f9                	mov    %edi,%ecx
  802ab6:	d3 e2                	shl    %cl,%edx
  802ab8:	39 c2                	cmp    %eax,%edx
  802aba:	73 e9                	jae    802aa5 <__udivdi3+0xe5>
  802abc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802abf:	31 ff                	xor    %edi,%edi
  802ac1:	e9 40 ff ff ff       	jmp    802a06 <__udivdi3+0x46>
  802ac6:	66 90                	xchg   %ax,%ax
  802ac8:	31 c0                	xor    %eax,%eax
  802aca:	e9 37 ff ff ff       	jmp    802a06 <__udivdi3+0x46>
  802acf:	90                   	nop

00802ad0 <__umoddi3>:
  802ad0:	55                   	push   %ebp
  802ad1:	57                   	push   %edi
  802ad2:	56                   	push   %esi
  802ad3:	53                   	push   %ebx
  802ad4:	83 ec 1c             	sub    $0x1c,%esp
  802ad7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802adb:	8b 74 24 34          	mov    0x34(%esp),%esi
  802adf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ae3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802ae7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802aeb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802aef:	89 f3                	mov    %esi,%ebx
  802af1:	89 fa                	mov    %edi,%edx
  802af3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802af7:	89 34 24             	mov    %esi,(%esp)
  802afa:	85 c0                	test   %eax,%eax
  802afc:	75 1a                	jne    802b18 <__umoddi3+0x48>
  802afe:	39 f7                	cmp    %esi,%edi
  802b00:	0f 86 a2 00 00 00    	jbe    802ba8 <__umoddi3+0xd8>
  802b06:	89 c8                	mov    %ecx,%eax
  802b08:	89 f2                	mov    %esi,%edx
  802b0a:	f7 f7                	div    %edi
  802b0c:	89 d0                	mov    %edx,%eax
  802b0e:	31 d2                	xor    %edx,%edx
  802b10:	83 c4 1c             	add    $0x1c,%esp
  802b13:	5b                   	pop    %ebx
  802b14:	5e                   	pop    %esi
  802b15:	5f                   	pop    %edi
  802b16:	5d                   	pop    %ebp
  802b17:	c3                   	ret    
  802b18:	39 f0                	cmp    %esi,%eax
  802b1a:	0f 87 ac 00 00 00    	ja     802bcc <__umoddi3+0xfc>
  802b20:	0f bd e8             	bsr    %eax,%ebp
  802b23:	83 f5 1f             	xor    $0x1f,%ebp
  802b26:	0f 84 ac 00 00 00    	je     802bd8 <__umoddi3+0x108>
  802b2c:	bf 20 00 00 00       	mov    $0x20,%edi
  802b31:	29 ef                	sub    %ebp,%edi
  802b33:	89 fe                	mov    %edi,%esi
  802b35:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802b39:	89 e9                	mov    %ebp,%ecx
  802b3b:	d3 e0                	shl    %cl,%eax
  802b3d:	89 d7                	mov    %edx,%edi
  802b3f:	89 f1                	mov    %esi,%ecx
  802b41:	d3 ef                	shr    %cl,%edi
  802b43:	09 c7                	or     %eax,%edi
  802b45:	89 e9                	mov    %ebp,%ecx
  802b47:	d3 e2                	shl    %cl,%edx
  802b49:	89 14 24             	mov    %edx,(%esp)
  802b4c:	89 d8                	mov    %ebx,%eax
  802b4e:	d3 e0                	shl    %cl,%eax
  802b50:	89 c2                	mov    %eax,%edx
  802b52:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b56:	d3 e0                	shl    %cl,%eax
  802b58:	89 44 24 04          	mov    %eax,0x4(%esp)
  802b5c:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b60:	89 f1                	mov    %esi,%ecx
  802b62:	d3 e8                	shr    %cl,%eax
  802b64:	09 d0                	or     %edx,%eax
  802b66:	d3 eb                	shr    %cl,%ebx
  802b68:	89 da                	mov    %ebx,%edx
  802b6a:	f7 f7                	div    %edi
  802b6c:	89 d3                	mov    %edx,%ebx
  802b6e:	f7 24 24             	mull   (%esp)
  802b71:	89 c6                	mov    %eax,%esi
  802b73:	89 d1                	mov    %edx,%ecx
  802b75:	39 d3                	cmp    %edx,%ebx
  802b77:	0f 82 87 00 00 00    	jb     802c04 <__umoddi3+0x134>
  802b7d:	0f 84 91 00 00 00    	je     802c14 <__umoddi3+0x144>
  802b83:	8b 54 24 04          	mov    0x4(%esp),%edx
  802b87:	29 f2                	sub    %esi,%edx
  802b89:	19 cb                	sbb    %ecx,%ebx
  802b8b:	89 d8                	mov    %ebx,%eax
  802b8d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802b91:	d3 e0                	shl    %cl,%eax
  802b93:	89 e9                	mov    %ebp,%ecx
  802b95:	d3 ea                	shr    %cl,%edx
  802b97:	09 d0                	or     %edx,%eax
  802b99:	89 e9                	mov    %ebp,%ecx
  802b9b:	d3 eb                	shr    %cl,%ebx
  802b9d:	89 da                	mov    %ebx,%edx
  802b9f:	83 c4 1c             	add    $0x1c,%esp
  802ba2:	5b                   	pop    %ebx
  802ba3:	5e                   	pop    %esi
  802ba4:	5f                   	pop    %edi
  802ba5:	5d                   	pop    %ebp
  802ba6:	c3                   	ret    
  802ba7:	90                   	nop
  802ba8:	89 fd                	mov    %edi,%ebp
  802baa:	85 ff                	test   %edi,%edi
  802bac:	75 0b                	jne    802bb9 <__umoddi3+0xe9>
  802bae:	b8 01 00 00 00       	mov    $0x1,%eax
  802bb3:	31 d2                	xor    %edx,%edx
  802bb5:	f7 f7                	div    %edi
  802bb7:	89 c5                	mov    %eax,%ebp
  802bb9:	89 f0                	mov    %esi,%eax
  802bbb:	31 d2                	xor    %edx,%edx
  802bbd:	f7 f5                	div    %ebp
  802bbf:	89 c8                	mov    %ecx,%eax
  802bc1:	f7 f5                	div    %ebp
  802bc3:	89 d0                	mov    %edx,%eax
  802bc5:	e9 44 ff ff ff       	jmp    802b0e <__umoddi3+0x3e>
  802bca:	66 90                	xchg   %ax,%ax
  802bcc:	89 c8                	mov    %ecx,%eax
  802bce:	89 f2                	mov    %esi,%edx
  802bd0:	83 c4 1c             	add    $0x1c,%esp
  802bd3:	5b                   	pop    %ebx
  802bd4:	5e                   	pop    %esi
  802bd5:	5f                   	pop    %edi
  802bd6:	5d                   	pop    %ebp
  802bd7:	c3                   	ret    
  802bd8:	3b 04 24             	cmp    (%esp),%eax
  802bdb:	72 06                	jb     802be3 <__umoddi3+0x113>
  802bdd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802be1:	77 0f                	ja     802bf2 <__umoddi3+0x122>
  802be3:	89 f2                	mov    %esi,%edx
  802be5:	29 f9                	sub    %edi,%ecx
  802be7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802beb:	89 14 24             	mov    %edx,(%esp)
  802bee:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802bf2:	8b 44 24 04          	mov    0x4(%esp),%eax
  802bf6:	8b 14 24             	mov    (%esp),%edx
  802bf9:	83 c4 1c             	add    $0x1c,%esp
  802bfc:	5b                   	pop    %ebx
  802bfd:	5e                   	pop    %esi
  802bfe:	5f                   	pop    %edi
  802bff:	5d                   	pop    %ebp
  802c00:	c3                   	ret    
  802c01:	8d 76 00             	lea    0x0(%esi),%esi
  802c04:	2b 04 24             	sub    (%esp),%eax
  802c07:	19 fa                	sbb    %edi,%edx
  802c09:	89 d1                	mov    %edx,%ecx
  802c0b:	89 c6                	mov    %eax,%esi
  802c0d:	e9 71 ff ff ff       	jmp    802b83 <__umoddi3+0xb3>
  802c12:	66 90                	xchg   %ax,%ax
  802c14:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802c18:	72 ea                	jb     802c04 <__umoddi3+0x134>
  802c1a:	89 d9                	mov    %ebx,%ecx
  802c1c:	e9 62 ff ff ff       	jmp    802b83 <__umoddi3+0xb3>
