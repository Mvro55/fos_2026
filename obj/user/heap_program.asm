
obj/user/heap_program:     file format elf32-i386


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
  800031:	e8 12 02 00 00       	call   800248 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
/* *********************************************************** */

#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	83 ec 5c             	sub    $0x5c,%esp
	int kilo = 1024;
  800041:	c7 45 d8 00 04 00 00 	movl   $0x400,-0x28(%ebp)
	int Mega = 1024*1024;
  800048:	c7 45 d4 00 00 10 00 	movl   $0x100000,-0x2c(%ebp)

	/// testing freeHeap()
	{
		uint32 size = 13*Mega;
  80004f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  800052:	89 d0                	mov    %edx,%eax
  800054:	01 c0                	add    %eax,%eax
  800056:	01 d0                	add    %edx,%eax
  800058:	c1 e0 02             	shl    $0x2,%eax
  80005b:	01 d0                	add    %edx,%eax
  80005d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		char *x = malloc(sizeof( char)*size) ;
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	ff 75 d0             	pushl  -0x30(%ebp)
  800066:	e8 b0 17 00 00       	call   80181b <malloc>
  80006b:	83 c4 10             	add    $0x10,%esp
  80006e:	89 45 cc             	mov    %eax,-0x34(%ebp)

		char *y = malloc(sizeof( char)*size) ;
  800071:	83 ec 0c             	sub    $0xc,%esp
  800074:	ff 75 d0             	pushl  -0x30(%ebp)
  800077:	e8 9f 17 00 00       	call   80181b <malloc>
  80007c:	83 c4 10             	add    $0x10,%esp
  80007f:	89 45 c8             	mov    %eax,-0x38(%ebp)


		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800082:	e8 e3 1e 00 00       	call   801f6a <sys_pf_calculate_allocated_pages>
  800087:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		x[1]=-1;
  80008a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80008d:	40                   	inc    %eax
  80008e:	c6 00 ff             	movb   $0xff,(%eax)

		x[5*Mega]=-1;
  800091:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  800094:	89 d0                	mov    %edx,%eax
  800096:	c1 e0 02             	shl    $0x2,%eax
  800099:	01 d0                	add    %edx,%eax
  80009b:	89 c2                	mov    %eax,%edx
  80009d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8000a0:	01 d0                	add    %edx,%eax
  8000a2:	c6 00 ff             	movb   $0xff,(%eax)

		//Access VA 0x200000
		int *p1 = (int *)0x200000 ;
  8000a5:	c7 45 c0 00 00 20 00 	movl   $0x200000,-0x40(%ebp)
		*p1 = -1 ;
  8000ac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8000af:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)

		y[1*Mega]=-1;
  8000b5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8000b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8000bb:	01 d0                	add    %edx,%eax
  8000bd:	c6 00 ff             	movb   $0xff,(%eax)

		x[8*Mega] = -1;
  8000c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8000c3:	c1 e0 03             	shl    $0x3,%eax
  8000c6:	89 c2                	mov    %eax,%edx
  8000c8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8000cb:	01 d0                	add    %edx,%eax
  8000cd:	c6 00 ff             	movb   $0xff,(%eax)

		x[12*Mega]=-1;
  8000d0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8000d3:	89 d0                	mov    %edx,%eax
  8000d5:	01 c0                	add    %eax,%eax
  8000d7:	01 d0                	add    %edx,%eax
  8000d9:	c1 e0 02             	shl    $0x2,%eax
  8000dc:	89 c2                	mov    %eax,%edx
  8000de:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8000e1:	01 d0                	add    %edx,%eax
  8000e3:	c6 00 ff             	movb   $0xff,(%eax)


		//int usedDiskPages = sys_pf_calculate_allocated_pages() ;


		free(x);
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	ff 75 cc             	pushl  -0x34(%ebp)
  8000ec:	e8 b2 19 00 00       	call   801aa3 <free>
  8000f1:	83 c4 10             	add    $0x10,%esp
		free(y);
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	ff 75 c8             	pushl  -0x38(%ebp)
  8000fa:	e8 a4 19 00 00       	call   801aa3 <free>
  8000ff:	83 c4 10             	add    $0x10,%esp

		///		cprintf("%d\n",sys_pf_calculate_allocated_pages() - usedDiskPages);
		///assert((sys_pf_calculate_allocated_pages() - usedDiskPages) == 5 ); //4 pages + 1 table, that was not in WS

		int freePages = sys_calculate_free_frames();
  800102:	e8 18 1e 00 00       	call   801f1f <sys_calculate_free_frames>
  800107:	89 45 bc             	mov    %eax,-0x44(%ebp)
		x = malloc(sizeof(char)*size) ;
  80010a:	83 ec 0c             	sub    $0xc,%esp
  80010d:	ff 75 d0             	pushl  -0x30(%ebp)
  800110:	e8 06 17 00 00       	call   80181b <malloc>
  800115:	83 c4 10             	add    $0x10,%esp
  800118:	89 45 cc             	mov    %eax,-0x34(%ebp)

		//Access VA 0x200000
		*p1 = -1 ;
  80011b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80011e:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)


		x[1]=-2;
  800124:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800127:	40                   	inc    %eax
  800128:	c6 00 fe             	movb   $0xfe,(%eax)

		x[5*Mega]=-2;
  80012b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80012e:	89 d0                	mov    %edx,%eax
  800130:	c1 e0 02             	shl    $0x2,%eax
  800133:	01 d0                	add    %edx,%eax
  800135:	89 c2                	mov    %eax,%edx
  800137:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80013a:	01 d0                	add    %edx,%eax
  80013c:	c6 00 fe             	movb   $0xfe,(%eax)

		x[8*Mega] = -2;
  80013f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800142:	c1 e0 03             	shl    $0x3,%eax
  800145:	89 c2                	mov    %eax,%edx
  800147:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80014a:	01 d0                	add    %edx,%eax
  80014c:	c6 00 fe             	movb   $0xfe,(%eax)

//		x[12*Mega]=-2;

		uint32 pageWSEntries[7] = {0x80000000, 0x80500000, 0x80800000, 0x800000, 0x803000, 0x200000, 0xeebfd000};
  80014f:	8d 45 9c             	lea    -0x64(%ebp),%eax
  800152:	bb 1c 2e 80 00       	mov    $0x802e1c,%ebx
  800157:	ba 07 00 00 00       	mov    $0x7,%edx
  80015c:	89 c7                	mov    %eax,%edi
  80015e:	89 de                	mov    %ebx,%esi
  800160:	89 d1                	mov    %edx,%ecx
  800162:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)

		int i = 0, j ;
  800164:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
		for (; i < 7; i++)
  80016b:	e9 81 00 00 00       	jmp    8001f1 <_main+0x1b9>
		{
			int found = 0 ;
  800170:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			for (j=0; j < (myEnv->page_WS_max_size); j++)
  800177:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80017e:	eb 3d                	jmp    8001bd <_main+0x185>
			{
				if (pageWSEntries[i] == ROUNDDOWN(myEnv->__uptr_pws[j].virtual_address,PAGE_SIZE) )
  800180:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800183:	8b 4c 85 9c          	mov    -0x64(%ebp,%eax,4),%ecx
  800187:	a1 20 40 80 00       	mov    0x804020,%eax
  80018c:	8b 98 7c 05 00 00    	mov    0x57c(%eax),%ebx
  800192:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800195:	89 d0                	mov    %edx,%eax
  800197:	01 c0                	add    %eax,%eax
  800199:	01 d0                	add    %edx,%eax
  80019b:	c1 e0 03             	shl    $0x3,%eax
  80019e:	01 d8                	add    %ebx,%eax
  8001a0:	8b 00                	mov    (%eax),%eax
  8001a2:	89 45 b8             	mov    %eax,-0x48(%ebp)
  8001a5:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8001a8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8001ad:	39 c1                	cmp    %eax,%ecx
  8001af:	75 09                	jne    8001ba <_main+0x182>
				{
					found = 1 ;
  8001b1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
					break;
  8001b8:	eb 15                	jmp    8001cf <_main+0x197>

		int i = 0, j ;
		for (; i < 7; i++)
		{
			int found = 0 ;
			for (j=0; j < (myEnv->page_WS_max_size); j++)
  8001ba:	ff 45 e0             	incl   -0x20(%ebp)
  8001bd:	a1 20 40 80 00       	mov    0x804020,%eax
  8001c2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8001c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8001cb:	39 c2                	cmp    %eax,%edx
  8001cd:	77 b1                	ja     800180 <_main+0x148>
				{
					found = 1 ;
					break;
				}
			}
			if (!found)
  8001cf:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8001d3:	75 19                	jne    8001ee <_main+0x1b6>
				panic("PAGE Placement algorithm failed after applying freeHeap. Page at VA %x is expected but not found", pageWSEntries[i]);
  8001d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001d8:	8b 44 85 9c          	mov    -0x64(%ebp,%eax,4),%eax
  8001dc:	50                   	push   %eax
  8001dd:	68 20 2d 80 00       	push   $0x802d20
  8001e2:	6a 4c                	push   $0x4c
  8001e4:	68 81 2d 80 00       	push   $0x802d81
  8001e9:	e8 d6 02 00 00       	call   8004c4 <_panic>
//		x[12*Mega]=-2;

		uint32 pageWSEntries[7] = {0x80000000, 0x80500000, 0x80800000, 0x800000, 0x803000, 0x200000, 0xeebfd000};

		int i = 0, j ;
		for (; i < 7; i++)
  8001ee:	ff 45 e4             	incl   -0x1c(%ebp)
  8001f1:	83 7d e4 06          	cmpl   $0x6,-0x1c(%ebp)
  8001f5:	0f 8e 75 ff ff ff    	jle    800170 <_main+0x138>
			}
			if (!found)
				panic("PAGE Placement algorithm failed after applying freeHeap. Page at VA %x is expected but not found", pageWSEntries[i]);
		}

		if( (freePages - sys_calculate_free_frames() ) != 6 ) panic("Extra/Less memory are wrongly allocated. diff = %d, expected = %d", freePages - sys_calculate_free_frames(), 8);
  8001fb:	8b 5d bc             	mov    -0x44(%ebp),%ebx
  8001fe:	e8 1c 1d 00 00       	call   801f1f <sys_calculate_free_frames>
  800203:	29 c3                	sub    %eax,%ebx
  800205:	89 d8                	mov    %ebx,%eax
  800207:	83 f8 06             	cmp    $0x6,%eax
  80020a:	74 23                	je     80022f <_main+0x1f7>
  80020c:	8b 5d bc             	mov    -0x44(%ebp),%ebx
  80020f:	e8 0b 1d 00 00       	call   801f1f <sys_calculate_free_frames>
  800214:	29 c3                	sub    %eax,%ebx
  800216:	89 d8                	mov    %ebx,%eax
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	6a 08                	push   $0x8
  80021d:	50                   	push   %eax
  80021e:	68 98 2d 80 00       	push   $0x802d98
  800223:	6a 4f                	push   $0x4f
  800225:	68 81 2d 80 00       	push   $0x802d81
  80022a:	e8 95 02 00 00       	call   8004c4 <_panic>
	}

	cprintf("Congratulations!! test HEAP_PROGRAM completed successfully.\n");
  80022f:	83 ec 0c             	sub    $0xc,%esp
  800232:	68 dc 2d 80 00       	push   $0x802ddc
  800237:	e8 56 05 00 00       	call   800792 <cprintf>
  80023c:	83 c4 10             	add    $0x10,%esp


	return;
  80023f:	90                   	nop
}
  800240:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800243:	5b                   	pop    %ebx
  800244:	5e                   	pop    %esi
  800245:	5f                   	pop    %edi
  800246:	5d                   	pop    %ebp
  800247:	c3                   	ret    

00800248 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800248:	55                   	push   %ebp
  800249:	89 e5                	mov    %esp,%ebp
  80024b:	57                   	push   %edi
  80024c:	56                   	push   %esi
  80024d:	53                   	push   %ebx
  80024e:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800254:	e8 8e 1e 00 00       	call   8020e7 <sys_getenvindex>
  800259:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80025c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80025f:	89 d0                	mov    %edx,%eax
  800261:	c1 e0 03             	shl    $0x3,%eax
  800264:	01 d0                	add    %edx,%eax
  800266:	c1 e0 06             	shl    $0x6,%eax
  800269:	01 d0                	add    %edx,%eax
  80026b:	c1 e0 03             	shl    $0x3,%eax
  80026e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800273:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800278:	a1 20 40 80 00       	mov    0x804020,%eax
  80027d:	8a 40 10             	mov    0x10(%eax),%al
  800280:	84 c0                	test   %al,%al
  800282:	74 0d                	je     800291 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800284:	a1 20 40 80 00       	mov    0x804020,%eax
  800289:	83 c0 10             	add    $0x10,%eax
  80028c:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800291:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800295:	7e 0a                	jle    8002a1 <libmain+0x59>
		binaryname = argv[0];
  800297:	8b 45 0c             	mov    0xc(%ebp),%eax
  80029a:	8b 00                	mov    (%eax),%eax
  80029c:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8002a1:	83 ec 08             	sub    $0x8,%esp
  8002a4:	ff 75 0c             	pushl  0xc(%ebp)
  8002a7:	ff 75 08             	pushl  0x8(%ebp)
  8002aa:	e8 89 fd ff ff       	call   800038 <_main>
  8002af:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002b2:	a1 00 40 80 00       	mov    0x804000,%eax
  8002b7:	85 c0                	test   %eax,%eax
  8002b9:	0f 84 d3 01 00 00    	je     800492 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002bf:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002c5:	bb b3 2f 80 00       	mov    $0x802fb3,%ebx
  8002ca:	ba 0e 00 00 00       	mov    $0xe,%edx
  8002cf:	89 c7                	mov    %eax,%edi
  8002d1:	89 de                	mov    %ebx,%esi
  8002d3:	89 d1                	mov    %edx,%ecx
  8002d5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002d7:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8002dd:	b9 56 00 00 00       	mov    $0x56,%ecx
  8002e2:	b0 00                	mov    $0x0,%al
  8002e4:	89 d7                	mov    %edx,%edi
  8002e6:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8002e8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8002ef:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8002f2:	83 ec 08             	sub    $0x8,%esp
  8002f5:	50                   	push   %eax
  8002f6:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002fc:	50                   	push   %eax
  8002fd:	e8 e5 1f 00 00       	call   8022e7 <sys_utilities>
  800302:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800305:	e8 65 1b 00 00       	call   801e6f <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80030a:	83 ec 0c             	sub    $0xc,%esp
  80030d:	68 50 2e 80 00       	push   $0x802e50
  800312:	e8 7b 04 00 00       	call   800792 <cprintf>
  800317:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80031a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80031d:	85 c0                	test   %eax,%eax
  80031f:	74 58                	je     800379 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800321:	e8 df 1f 00 00       	call   802305 <sys_get_optimal_num_faults>
  800326:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800329:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80032f:	bb 17 30 80 00       	mov    $0x803017,%ebx
  800334:	ba 11 00 00 00       	mov    $0x11,%edx
  800339:	89 c7                	mov    %eax,%edi
  80033b:	89 de                	mov    %ebx,%esi
  80033d:	89 d1                	mov    %edx,%ecx
  80033f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800341:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800344:	b9 53 00 00 00       	mov    $0x53,%ecx
  800349:	b0 00                	mov    $0x0,%al
  80034b:	89 d7                	mov    %edx,%edi
  80034d:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80034f:	83 ec 08             	sub    $0x8,%esp
  800352:	ff 75 dc             	pushl  -0x24(%ebp)
  800355:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80035b:	50                   	push   %eax
  80035c:	e8 86 1f 00 00       	call   8022e7 <sys_utilities>
  800361:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800364:	83 ec 08             	sub    $0x8,%esp
  800367:	ff 75 dc             	pushl  -0x24(%ebp)
  80036a:	68 78 2e 80 00       	push   $0x802e78
  80036f:	e8 1e 04 00 00       	call   800792 <cprintf>
  800374:	83 c4 10             	add    $0x10,%esp
  800377:	eb 59                	jmp    8003d2 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800379:	a1 20 40 80 00       	mov    0x804020,%eax
  80037e:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800384:	a1 20 40 80 00       	mov    0x804020,%eax
  800389:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80038f:	83 ec 04             	sub    $0x4,%esp
  800392:	52                   	push   %edx
  800393:	50                   	push   %eax
  800394:	68 9c 2e 80 00       	push   $0x802e9c
  800399:	e8 f4 03 00 00       	call   800792 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003a1:	a1 20 40 80 00       	mov    0x804020,%eax
  8003a6:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8003ac:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b1:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8003b7:	a1 20 40 80 00       	mov    0x804020,%eax
  8003bc:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8003c2:	51                   	push   %ecx
  8003c3:	52                   	push   %edx
  8003c4:	50                   	push   %eax
  8003c5:	68 c8 2e 80 00       	push   $0x802ec8
  8003ca:	e8 c3 03 00 00       	call   800792 <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8003d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d7:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8003dd:	83 ec 08             	sub    $0x8,%esp
  8003e0:	50                   	push   %eax
  8003e1:	68 25 2f 80 00       	push   $0x802f25
  8003e6:	e8 a7 03 00 00       	call   800792 <cprintf>
  8003eb:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8003ee:	83 ec 0c             	sub    $0xc,%esp
  8003f1:	68 3e 2f 80 00       	push   $0x802f3e
  8003f6:	e8 97 03 00 00       	call   800792 <cprintf>
  8003fb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003fe:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800405:	eb 28                	jmp    80042f <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800407:	a1 20 40 80 00       	mov    0x804020,%eax
  80040c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80040f:	81 c2 74 04 00 00    	add    $0x474,%edx
  800415:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800418:	83 ec 04             	sub    $0x4,%esp
  80041b:	50                   	push   %eax
  80041c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80041f:	68 5a 2f 80 00       	push   $0x802f5a
  800424:	e8 69 03 00 00       	call   800792 <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80042c:	ff 45 e4             	incl   -0x1c(%ebp)
  80042f:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800433:	7e d2                	jle    800407 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800435:	83 ec 0c             	sub    $0xc,%esp
  800438:	68 69 2f 80 00       	push   $0x802f69
  80043d:	e8 50 03 00 00       	call   800792 <cprintf>
  800442:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800445:	a1 20 40 80 00       	mov    0x804020,%eax
  80044a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800450:	83 ec 08             	sub    $0x8,%esp
  800453:	50                   	push   %eax
  800454:	68 70 2f 80 00       	push   $0x802f70
  800459:	e8 34 03 00 00       	call   800792 <cprintf>
  80045e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800461:	a1 20 40 80 00       	mov    0x804020,%eax
  800466:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80046c:	83 ec 08             	sub    $0x8,%esp
  80046f:	50                   	push   %eax
  800470:	68 90 2f 80 00       	push   $0x802f90
  800475:	e8 18 03 00 00       	call   800792 <cprintf>
  80047a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80047d:	83 ec 0c             	sub    $0xc,%esp
  800480:	68 50 2e 80 00       	push   $0x802e50
  800485:	e8 08 03 00 00       	call   800792 <cprintf>
  80048a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80048d:	e8 f7 19 00 00       	call   801e89 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800492:	e8 1f 00 00 00       	call   8004b6 <exit>
}
  800497:	90                   	nop
  800498:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80049b:	5b                   	pop    %ebx
  80049c:	5e                   	pop    %esi
  80049d:	5f                   	pop    %edi
  80049e:	5d                   	pop    %ebp
  80049f:	c3                   	ret    

008004a0 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004a0:	55                   	push   %ebp
  8004a1:	89 e5                	mov    %esp,%ebp
  8004a3:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004a6:	83 ec 0c             	sub    $0xc,%esp
  8004a9:	6a 00                	push   $0x0
  8004ab:	e8 03 1c 00 00       	call   8020b3 <sys_destroy_env>
  8004b0:	83 c4 10             	add    $0x10,%esp
}
  8004b3:	90                   	nop
  8004b4:	c9                   	leave  
  8004b5:	c3                   	ret    

008004b6 <exit>:

void
exit(void)
{
  8004b6:	55                   	push   %ebp
  8004b7:	89 e5                	mov    %esp,%ebp
  8004b9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004bc:	e8 58 1c 00 00       	call   802119 <sys_exit_env>
}
  8004c1:	90                   	nop
  8004c2:	c9                   	leave  
  8004c3:	c3                   	ret    

008004c4 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004c4:	55                   	push   %ebp
  8004c5:	89 e5                	mov    %esp,%ebp
  8004c7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004ca:	8d 45 10             	lea    0x10(%ebp),%eax
  8004cd:	83 c0 04             	add    $0x4,%eax
  8004d0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004d3:	a1 28 41 80 00       	mov    0x804128,%eax
  8004d8:	85 c0                	test   %eax,%eax
  8004da:	74 16                	je     8004f2 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8004dc:	a1 28 41 80 00       	mov    0x804128,%eax
  8004e1:	83 ec 08             	sub    $0x8,%esp
  8004e4:	50                   	push   %eax
  8004e5:	68 7c 30 80 00       	push   $0x80307c
  8004ea:	e8 a3 02 00 00       	call   800792 <cprintf>
  8004ef:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8004f2:	a1 04 40 80 00       	mov    0x804004,%eax
  8004f7:	83 ec 0c             	sub    $0xc,%esp
  8004fa:	ff 75 0c             	pushl  0xc(%ebp)
  8004fd:	ff 75 08             	pushl  0x8(%ebp)
  800500:	50                   	push   %eax
  800501:	68 84 30 80 00       	push   $0x803084
  800506:	6a 74                	push   $0x74
  800508:	e8 b2 02 00 00       	call   8007bf <cprintf_colored>
  80050d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800510:	8b 45 10             	mov    0x10(%ebp),%eax
  800513:	83 ec 08             	sub    $0x8,%esp
  800516:	ff 75 f4             	pushl  -0xc(%ebp)
  800519:	50                   	push   %eax
  80051a:	e8 04 02 00 00       	call   800723 <vcprintf>
  80051f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800522:	83 ec 08             	sub    $0x8,%esp
  800525:	6a 00                	push   $0x0
  800527:	68 ac 30 80 00       	push   $0x8030ac
  80052c:	e8 f2 01 00 00       	call   800723 <vcprintf>
  800531:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800534:	e8 7d ff ff ff       	call   8004b6 <exit>

	// should not return here
	while (1) ;
  800539:	eb fe                	jmp    800539 <_panic+0x75>

0080053b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80053b:	55                   	push   %ebp
  80053c:	89 e5                	mov    %esp,%ebp
  80053e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800541:	a1 20 40 80 00       	mov    0x804020,%eax
  800546:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80054c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80054f:	39 c2                	cmp    %eax,%edx
  800551:	74 14                	je     800567 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800553:	83 ec 04             	sub    $0x4,%esp
  800556:	68 b0 30 80 00       	push   $0x8030b0
  80055b:	6a 26                	push   $0x26
  80055d:	68 fc 30 80 00       	push   $0x8030fc
  800562:	e8 5d ff ff ff       	call   8004c4 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800567:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80056e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800575:	e9 c5 00 00 00       	jmp    80063f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80057a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80057d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800584:	8b 45 08             	mov    0x8(%ebp),%eax
  800587:	01 d0                	add    %edx,%eax
  800589:	8b 00                	mov    (%eax),%eax
  80058b:	85 c0                	test   %eax,%eax
  80058d:	75 08                	jne    800597 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80058f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800592:	e9 a5 00 00 00       	jmp    80063c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800597:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80059e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a5:	eb 69                	jmp    800610 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8005ac:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005b2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005b5:	89 d0                	mov    %edx,%eax
  8005b7:	01 c0                	add    %eax,%eax
  8005b9:	01 d0                	add    %edx,%eax
  8005bb:	c1 e0 03             	shl    $0x3,%eax
  8005be:	01 c8                	add    %ecx,%eax
  8005c0:	8a 40 04             	mov    0x4(%eax),%al
  8005c3:	84 c0                	test   %al,%al
  8005c5:	75 46                	jne    80060d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005c7:	a1 20 40 80 00       	mov    0x804020,%eax
  8005cc:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005d2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005d5:	89 d0                	mov    %edx,%eax
  8005d7:	01 c0                	add    %eax,%eax
  8005d9:	01 d0                	add    %edx,%eax
  8005db:	c1 e0 03             	shl    $0x3,%eax
  8005de:	01 c8                	add    %ecx,%eax
  8005e0:	8b 00                	mov    (%eax),%eax
  8005e2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8005e5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005e8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8005ed:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8005ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fc:	01 c8                	add    %ecx,%eax
  8005fe:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800600:	39 c2                	cmp    %eax,%edx
  800602:	75 09                	jne    80060d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800604:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80060b:	eb 15                	jmp    800622 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80060d:	ff 45 e8             	incl   -0x18(%ebp)
  800610:	a1 20 40 80 00       	mov    0x804020,%eax
  800615:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80061b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80061e:	39 c2                	cmp    %eax,%edx
  800620:	77 85                	ja     8005a7 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800622:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800626:	75 14                	jne    80063c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800628:	83 ec 04             	sub    $0x4,%esp
  80062b:	68 08 31 80 00       	push   $0x803108
  800630:	6a 3a                	push   $0x3a
  800632:	68 fc 30 80 00       	push   $0x8030fc
  800637:	e8 88 fe ff ff       	call   8004c4 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80063c:	ff 45 f0             	incl   -0x10(%ebp)
  80063f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800642:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800645:	0f 8c 2f ff ff ff    	jl     80057a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80064b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800652:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800659:	eb 26                	jmp    800681 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80065b:	a1 20 40 80 00       	mov    0x804020,%eax
  800660:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800666:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800669:	89 d0                	mov    %edx,%eax
  80066b:	01 c0                	add    %eax,%eax
  80066d:	01 d0                	add    %edx,%eax
  80066f:	c1 e0 03             	shl    $0x3,%eax
  800672:	01 c8                	add    %ecx,%eax
  800674:	8a 40 04             	mov    0x4(%eax),%al
  800677:	3c 01                	cmp    $0x1,%al
  800679:	75 03                	jne    80067e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80067b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80067e:	ff 45 e0             	incl   -0x20(%ebp)
  800681:	a1 20 40 80 00       	mov    0x804020,%eax
  800686:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80068c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80068f:	39 c2                	cmp    %eax,%edx
  800691:	77 c8                	ja     80065b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800693:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800696:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800699:	74 14                	je     8006af <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80069b:	83 ec 04             	sub    $0x4,%esp
  80069e:	68 5c 31 80 00       	push   $0x80315c
  8006a3:	6a 44                	push   $0x44
  8006a5:	68 fc 30 80 00       	push   $0x8030fc
  8006aa:	e8 15 fe ff ff       	call   8004c4 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006af:	90                   	nop
  8006b0:	c9                   	leave  
  8006b1:	c3                   	ret    

008006b2 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006b2:	55                   	push   %ebp
  8006b3:	89 e5                	mov    %esp,%ebp
  8006b5:	53                   	push   %ebx
  8006b6:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006bc:	8b 00                	mov    (%eax),%eax
  8006be:	8d 48 01             	lea    0x1(%eax),%ecx
  8006c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006c4:	89 0a                	mov    %ecx,(%edx)
  8006c6:	8b 55 08             	mov    0x8(%ebp),%edx
  8006c9:	88 d1                	mov    %dl,%cl
  8006cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006ce:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d5:	8b 00                	mov    (%eax),%eax
  8006d7:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006dc:	75 30                	jne    80070e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8006de:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  8006e4:	a0 40 40 80 00       	mov    0x804040,%al
  8006e9:	0f b6 c0             	movzbl %al,%eax
  8006ec:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006ef:	8b 09                	mov    (%ecx),%ecx
  8006f1:	89 cb                	mov    %ecx,%ebx
  8006f3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006f6:	83 c1 08             	add    $0x8,%ecx
  8006f9:	52                   	push   %edx
  8006fa:	50                   	push   %eax
  8006fb:	53                   	push   %ebx
  8006fc:	51                   	push   %ecx
  8006fd:	e8 29 17 00 00       	call   801e2b <sys_cputs>
  800702:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800705:	8b 45 0c             	mov    0xc(%ebp),%eax
  800708:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80070e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800711:	8b 40 04             	mov    0x4(%eax),%eax
  800714:	8d 50 01             	lea    0x1(%eax),%edx
  800717:	8b 45 0c             	mov    0xc(%ebp),%eax
  80071a:	89 50 04             	mov    %edx,0x4(%eax)
}
  80071d:	90                   	nop
  80071e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800721:	c9                   	leave  
  800722:	c3                   	ret    

00800723 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800723:	55                   	push   %ebp
  800724:	89 e5                	mov    %esp,%ebp
  800726:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80072c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800733:	00 00 00 
	b.cnt = 0;
  800736:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80073d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800740:	ff 75 0c             	pushl  0xc(%ebp)
  800743:	ff 75 08             	pushl  0x8(%ebp)
  800746:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80074c:	50                   	push   %eax
  80074d:	68 b2 06 80 00       	push   $0x8006b2
  800752:	e8 5a 02 00 00       	call   8009b1 <vprintfmt>
  800757:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80075a:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800760:	a0 40 40 80 00       	mov    0x804040,%al
  800765:	0f b6 c0             	movzbl %al,%eax
  800768:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80076e:	52                   	push   %edx
  80076f:	50                   	push   %eax
  800770:	51                   	push   %ecx
  800771:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800777:	83 c0 08             	add    $0x8,%eax
  80077a:	50                   	push   %eax
  80077b:	e8 ab 16 00 00       	call   801e2b <sys_cputs>
  800780:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800783:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  80078a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800790:	c9                   	leave  
  800791:	c3                   	ret    

00800792 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800792:	55                   	push   %ebp
  800793:	89 e5                	mov    %esp,%ebp
  800795:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800798:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  80079f:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a8:	83 ec 08             	sub    $0x8,%esp
  8007ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8007ae:	50                   	push   %eax
  8007af:	e8 6f ff ff ff       	call   800723 <vcprintf>
  8007b4:	83 c4 10             	add    $0x10,%esp
  8007b7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007bd:	c9                   	leave  
  8007be:	c3                   	ret    

008007bf <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007bf:	55                   	push   %ebp
  8007c0:	89 e5                	mov    %esp,%ebp
  8007c2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007c5:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cf:	c1 e0 08             	shl    $0x8,%eax
  8007d2:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  8007d7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007da:	83 c0 04             	add    $0x4,%eax
  8007dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007e3:	83 ec 08             	sub    $0x8,%esp
  8007e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8007e9:	50                   	push   %eax
  8007ea:	e8 34 ff ff ff       	call   800723 <vcprintf>
  8007ef:	83 c4 10             	add    $0x10,%esp
  8007f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8007f5:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  8007fc:	07 00 00 

	return cnt;
  8007ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800802:	c9                   	leave  
  800803:	c3                   	ret    

00800804 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800804:	55                   	push   %ebp
  800805:	89 e5                	mov    %esp,%ebp
  800807:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80080a:	e8 60 16 00 00       	call   801e6f <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80080f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800812:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800815:	8b 45 08             	mov    0x8(%ebp),%eax
  800818:	83 ec 08             	sub    $0x8,%esp
  80081b:	ff 75 f4             	pushl  -0xc(%ebp)
  80081e:	50                   	push   %eax
  80081f:	e8 ff fe ff ff       	call   800723 <vcprintf>
  800824:	83 c4 10             	add    $0x10,%esp
  800827:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80082a:	e8 5a 16 00 00       	call   801e89 <sys_unlock_cons>
	return cnt;
  80082f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800832:	c9                   	leave  
  800833:	c3                   	ret    

00800834 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800834:	55                   	push   %ebp
  800835:	89 e5                	mov    %esp,%ebp
  800837:	53                   	push   %ebx
  800838:	83 ec 14             	sub    $0x14,%esp
  80083b:	8b 45 10             	mov    0x10(%ebp),%eax
  80083e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800841:	8b 45 14             	mov    0x14(%ebp),%eax
  800844:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800847:	8b 45 18             	mov    0x18(%ebp),%eax
  80084a:	ba 00 00 00 00       	mov    $0x0,%edx
  80084f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800852:	77 55                	ja     8008a9 <printnum+0x75>
  800854:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800857:	72 05                	jb     80085e <printnum+0x2a>
  800859:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80085c:	77 4b                	ja     8008a9 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80085e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800861:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800864:	8b 45 18             	mov    0x18(%ebp),%eax
  800867:	ba 00 00 00 00       	mov    $0x0,%edx
  80086c:	52                   	push   %edx
  80086d:	50                   	push   %eax
  80086e:	ff 75 f4             	pushl  -0xc(%ebp)
  800871:	ff 75 f0             	pushl  -0x10(%ebp)
  800874:	e8 27 22 00 00       	call   802aa0 <__udivdi3>
  800879:	83 c4 10             	add    $0x10,%esp
  80087c:	83 ec 04             	sub    $0x4,%esp
  80087f:	ff 75 20             	pushl  0x20(%ebp)
  800882:	53                   	push   %ebx
  800883:	ff 75 18             	pushl  0x18(%ebp)
  800886:	52                   	push   %edx
  800887:	50                   	push   %eax
  800888:	ff 75 0c             	pushl  0xc(%ebp)
  80088b:	ff 75 08             	pushl  0x8(%ebp)
  80088e:	e8 a1 ff ff ff       	call   800834 <printnum>
  800893:	83 c4 20             	add    $0x20,%esp
  800896:	eb 1a                	jmp    8008b2 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800898:	83 ec 08             	sub    $0x8,%esp
  80089b:	ff 75 0c             	pushl  0xc(%ebp)
  80089e:	ff 75 20             	pushl  0x20(%ebp)
  8008a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a4:	ff d0                	call   *%eax
  8008a6:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008a9:	ff 4d 1c             	decl   0x1c(%ebp)
  8008ac:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008b0:	7f e6                	jg     800898 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008b2:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008b5:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008c0:	53                   	push   %ebx
  8008c1:	51                   	push   %ecx
  8008c2:	52                   	push   %edx
  8008c3:	50                   	push   %eax
  8008c4:	e8 e7 22 00 00       	call   802bb0 <__umoddi3>
  8008c9:	83 c4 10             	add    $0x10,%esp
  8008cc:	05 d4 33 80 00       	add    $0x8033d4,%eax
  8008d1:	8a 00                	mov    (%eax),%al
  8008d3:	0f be c0             	movsbl %al,%eax
  8008d6:	83 ec 08             	sub    $0x8,%esp
  8008d9:	ff 75 0c             	pushl  0xc(%ebp)
  8008dc:	50                   	push   %eax
  8008dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e0:	ff d0                	call   *%eax
  8008e2:	83 c4 10             	add    $0x10,%esp
}
  8008e5:	90                   	nop
  8008e6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008e9:	c9                   	leave  
  8008ea:	c3                   	ret    

008008eb <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8008eb:	55                   	push   %ebp
  8008ec:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008ee:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008f2:	7e 1c                	jle    800910 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8008f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f7:	8b 00                	mov    (%eax),%eax
  8008f9:	8d 50 08             	lea    0x8(%eax),%edx
  8008fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ff:	89 10                	mov    %edx,(%eax)
  800901:	8b 45 08             	mov    0x8(%ebp),%eax
  800904:	8b 00                	mov    (%eax),%eax
  800906:	83 e8 08             	sub    $0x8,%eax
  800909:	8b 50 04             	mov    0x4(%eax),%edx
  80090c:	8b 00                	mov    (%eax),%eax
  80090e:	eb 40                	jmp    800950 <getuint+0x65>
	else if (lflag)
  800910:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800914:	74 1e                	je     800934 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800916:	8b 45 08             	mov    0x8(%ebp),%eax
  800919:	8b 00                	mov    (%eax),%eax
  80091b:	8d 50 04             	lea    0x4(%eax),%edx
  80091e:	8b 45 08             	mov    0x8(%ebp),%eax
  800921:	89 10                	mov    %edx,(%eax)
  800923:	8b 45 08             	mov    0x8(%ebp),%eax
  800926:	8b 00                	mov    (%eax),%eax
  800928:	83 e8 04             	sub    $0x4,%eax
  80092b:	8b 00                	mov    (%eax),%eax
  80092d:	ba 00 00 00 00       	mov    $0x0,%edx
  800932:	eb 1c                	jmp    800950 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800934:	8b 45 08             	mov    0x8(%ebp),%eax
  800937:	8b 00                	mov    (%eax),%eax
  800939:	8d 50 04             	lea    0x4(%eax),%edx
  80093c:	8b 45 08             	mov    0x8(%ebp),%eax
  80093f:	89 10                	mov    %edx,(%eax)
  800941:	8b 45 08             	mov    0x8(%ebp),%eax
  800944:	8b 00                	mov    (%eax),%eax
  800946:	83 e8 04             	sub    $0x4,%eax
  800949:	8b 00                	mov    (%eax),%eax
  80094b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800950:	5d                   	pop    %ebp
  800951:	c3                   	ret    

00800952 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800952:	55                   	push   %ebp
  800953:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800955:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800959:	7e 1c                	jle    800977 <getint+0x25>
		return va_arg(*ap, long long);
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	8b 00                	mov    (%eax),%eax
  800960:	8d 50 08             	lea    0x8(%eax),%edx
  800963:	8b 45 08             	mov    0x8(%ebp),%eax
  800966:	89 10                	mov    %edx,(%eax)
  800968:	8b 45 08             	mov    0x8(%ebp),%eax
  80096b:	8b 00                	mov    (%eax),%eax
  80096d:	83 e8 08             	sub    $0x8,%eax
  800970:	8b 50 04             	mov    0x4(%eax),%edx
  800973:	8b 00                	mov    (%eax),%eax
  800975:	eb 38                	jmp    8009af <getint+0x5d>
	else if (lflag)
  800977:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80097b:	74 1a                	je     800997 <getint+0x45>
		return va_arg(*ap, long);
  80097d:	8b 45 08             	mov    0x8(%ebp),%eax
  800980:	8b 00                	mov    (%eax),%eax
  800982:	8d 50 04             	lea    0x4(%eax),%edx
  800985:	8b 45 08             	mov    0x8(%ebp),%eax
  800988:	89 10                	mov    %edx,(%eax)
  80098a:	8b 45 08             	mov    0x8(%ebp),%eax
  80098d:	8b 00                	mov    (%eax),%eax
  80098f:	83 e8 04             	sub    $0x4,%eax
  800992:	8b 00                	mov    (%eax),%eax
  800994:	99                   	cltd   
  800995:	eb 18                	jmp    8009af <getint+0x5d>
	else
		return va_arg(*ap, int);
  800997:	8b 45 08             	mov    0x8(%ebp),%eax
  80099a:	8b 00                	mov    (%eax),%eax
  80099c:	8d 50 04             	lea    0x4(%eax),%edx
  80099f:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a2:	89 10                	mov    %edx,(%eax)
  8009a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a7:	8b 00                	mov    (%eax),%eax
  8009a9:	83 e8 04             	sub    $0x4,%eax
  8009ac:	8b 00                	mov    (%eax),%eax
  8009ae:	99                   	cltd   
}
  8009af:	5d                   	pop    %ebp
  8009b0:	c3                   	ret    

008009b1 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009b1:	55                   	push   %ebp
  8009b2:	89 e5                	mov    %esp,%ebp
  8009b4:	56                   	push   %esi
  8009b5:	53                   	push   %ebx
  8009b6:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009b9:	eb 17                	jmp    8009d2 <vprintfmt+0x21>
			if (ch == '\0')
  8009bb:	85 db                	test   %ebx,%ebx
  8009bd:	0f 84 c1 03 00 00    	je     800d84 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009c3:	83 ec 08             	sub    $0x8,%esp
  8009c6:	ff 75 0c             	pushl  0xc(%ebp)
  8009c9:	53                   	push   %ebx
  8009ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cd:	ff d0                	call   *%eax
  8009cf:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8009d5:	8d 50 01             	lea    0x1(%eax),%edx
  8009d8:	89 55 10             	mov    %edx,0x10(%ebp)
  8009db:	8a 00                	mov    (%eax),%al
  8009dd:	0f b6 d8             	movzbl %al,%ebx
  8009e0:	83 fb 25             	cmp    $0x25,%ebx
  8009e3:	75 d6                	jne    8009bb <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8009e5:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8009e9:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8009f0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8009f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8009fe:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a05:	8b 45 10             	mov    0x10(%ebp),%eax
  800a08:	8d 50 01             	lea    0x1(%eax),%edx
  800a0b:	89 55 10             	mov    %edx,0x10(%ebp)
  800a0e:	8a 00                	mov    (%eax),%al
  800a10:	0f b6 d8             	movzbl %al,%ebx
  800a13:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a16:	83 f8 5b             	cmp    $0x5b,%eax
  800a19:	0f 87 3d 03 00 00    	ja     800d5c <vprintfmt+0x3ab>
  800a1f:	8b 04 85 f8 33 80 00 	mov    0x8033f8(,%eax,4),%eax
  800a26:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a28:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a2c:	eb d7                	jmp    800a05 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a2e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a32:	eb d1                	jmp    800a05 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a34:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a3b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a3e:	89 d0                	mov    %edx,%eax
  800a40:	c1 e0 02             	shl    $0x2,%eax
  800a43:	01 d0                	add    %edx,%eax
  800a45:	01 c0                	add    %eax,%eax
  800a47:	01 d8                	add    %ebx,%eax
  800a49:	83 e8 30             	sub    $0x30,%eax
  800a4c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a4f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a52:	8a 00                	mov    (%eax),%al
  800a54:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a57:	83 fb 2f             	cmp    $0x2f,%ebx
  800a5a:	7e 3e                	jle    800a9a <vprintfmt+0xe9>
  800a5c:	83 fb 39             	cmp    $0x39,%ebx
  800a5f:	7f 39                	jg     800a9a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a61:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a64:	eb d5                	jmp    800a3b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a66:	8b 45 14             	mov    0x14(%ebp),%eax
  800a69:	83 c0 04             	add    $0x4,%eax
  800a6c:	89 45 14             	mov    %eax,0x14(%ebp)
  800a6f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a72:	83 e8 04             	sub    $0x4,%eax
  800a75:	8b 00                	mov    (%eax),%eax
  800a77:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a7a:	eb 1f                	jmp    800a9b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a7c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a80:	79 83                	jns    800a05 <vprintfmt+0x54>
				width = 0;
  800a82:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a89:	e9 77 ff ff ff       	jmp    800a05 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a8e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a95:	e9 6b ff ff ff       	jmp    800a05 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a9a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a9b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a9f:	0f 89 60 ff ff ff    	jns    800a05 <vprintfmt+0x54>
				width = precision, precision = -1;
  800aa5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aa8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800aab:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800ab2:	e9 4e ff ff ff       	jmp    800a05 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ab7:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800aba:	e9 46 ff ff ff       	jmp    800a05 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800abf:	8b 45 14             	mov    0x14(%ebp),%eax
  800ac2:	83 c0 04             	add    $0x4,%eax
  800ac5:	89 45 14             	mov    %eax,0x14(%ebp)
  800ac8:	8b 45 14             	mov    0x14(%ebp),%eax
  800acb:	83 e8 04             	sub    $0x4,%eax
  800ace:	8b 00                	mov    (%eax),%eax
  800ad0:	83 ec 08             	sub    $0x8,%esp
  800ad3:	ff 75 0c             	pushl  0xc(%ebp)
  800ad6:	50                   	push   %eax
  800ad7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ada:	ff d0                	call   *%eax
  800adc:	83 c4 10             	add    $0x10,%esp
			break;
  800adf:	e9 9b 02 00 00       	jmp    800d7f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ae4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae7:	83 c0 04             	add    $0x4,%eax
  800aea:	89 45 14             	mov    %eax,0x14(%ebp)
  800aed:	8b 45 14             	mov    0x14(%ebp),%eax
  800af0:	83 e8 04             	sub    $0x4,%eax
  800af3:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800af5:	85 db                	test   %ebx,%ebx
  800af7:	79 02                	jns    800afb <vprintfmt+0x14a>
				err = -err;
  800af9:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800afb:	83 fb 64             	cmp    $0x64,%ebx
  800afe:	7f 0b                	jg     800b0b <vprintfmt+0x15a>
  800b00:	8b 34 9d 40 32 80 00 	mov    0x803240(,%ebx,4),%esi
  800b07:	85 f6                	test   %esi,%esi
  800b09:	75 19                	jne    800b24 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b0b:	53                   	push   %ebx
  800b0c:	68 e5 33 80 00       	push   $0x8033e5
  800b11:	ff 75 0c             	pushl  0xc(%ebp)
  800b14:	ff 75 08             	pushl  0x8(%ebp)
  800b17:	e8 70 02 00 00       	call   800d8c <printfmt>
  800b1c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b1f:	e9 5b 02 00 00       	jmp    800d7f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b24:	56                   	push   %esi
  800b25:	68 ee 33 80 00       	push   $0x8033ee
  800b2a:	ff 75 0c             	pushl  0xc(%ebp)
  800b2d:	ff 75 08             	pushl  0x8(%ebp)
  800b30:	e8 57 02 00 00       	call   800d8c <printfmt>
  800b35:	83 c4 10             	add    $0x10,%esp
			break;
  800b38:	e9 42 02 00 00       	jmp    800d7f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b40:	83 c0 04             	add    $0x4,%eax
  800b43:	89 45 14             	mov    %eax,0x14(%ebp)
  800b46:	8b 45 14             	mov    0x14(%ebp),%eax
  800b49:	83 e8 04             	sub    $0x4,%eax
  800b4c:	8b 30                	mov    (%eax),%esi
  800b4e:	85 f6                	test   %esi,%esi
  800b50:	75 05                	jne    800b57 <vprintfmt+0x1a6>
				p = "(null)";
  800b52:	be f1 33 80 00       	mov    $0x8033f1,%esi
			if (width > 0 && padc != '-')
  800b57:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b5b:	7e 6d                	jle    800bca <vprintfmt+0x219>
  800b5d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b61:	74 67                	je     800bca <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b66:	83 ec 08             	sub    $0x8,%esp
  800b69:	50                   	push   %eax
  800b6a:	56                   	push   %esi
  800b6b:	e8 1e 03 00 00       	call   800e8e <strnlen>
  800b70:	83 c4 10             	add    $0x10,%esp
  800b73:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b76:	eb 16                	jmp    800b8e <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b78:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b7c:	83 ec 08             	sub    $0x8,%esp
  800b7f:	ff 75 0c             	pushl  0xc(%ebp)
  800b82:	50                   	push   %eax
  800b83:	8b 45 08             	mov    0x8(%ebp),%eax
  800b86:	ff d0                	call   *%eax
  800b88:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b8b:	ff 4d e4             	decl   -0x1c(%ebp)
  800b8e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b92:	7f e4                	jg     800b78 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b94:	eb 34                	jmp    800bca <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b96:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b9a:	74 1c                	je     800bb8 <vprintfmt+0x207>
  800b9c:	83 fb 1f             	cmp    $0x1f,%ebx
  800b9f:	7e 05                	jle    800ba6 <vprintfmt+0x1f5>
  800ba1:	83 fb 7e             	cmp    $0x7e,%ebx
  800ba4:	7e 12                	jle    800bb8 <vprintfmt+0x207>
					putch('?', putdat);
  800ba6:	83 ec 08             	sub    $0x8,%esp
  800ba9:	ff 75 0c             	pushl  0xc(%ebp)
  800bac:	6a 3f                	push   $0x3f
  800bae:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb1:	ff d0                	call   *%eax
  800bb3:	83 c4 10             	add    $0x10,%esp
  800bb6:	eb 0f                	jmp    800bc7 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bb8:	83 ec 08             	sub    $0x8,%esp
  800bbb:	ff 75 0c             	pushl  0xc(%ebp)
  800bbe:	53                   	push   %ebx
  800bbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc2:	ff d0                	call   *%eax
  800bc4:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bc7:	ff 4d e4             	decl   -0x1c(%ebp)
  800bca:	89 f0                	mov    %esi,%eax
  800bcc:	8d 70 01             	lea    0x1(%eax),%esi
  800bcf:	8a 00                	mov    (%eax),%al
  800bd1:	0f be d8             	movsbl %al,%ebx
  800bd4:	85 db                	test   %ebx,%ebx
  800bd6:	74 24                	je     800bfc <vprintfmt+0x24b>
  800bd8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bdc:	78 b8                	js     800b96 <vprintfmt+0x1e5>
  800bde:	ff 4d e0             	decl   -0x20(%ebp)
  800be1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800be5:	79 af                	jns    800b96 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800be7:	eb 13                	jmp    800bfc <vprintfmt+0x24b>
				putch(' ', putdat);
  800be9:	83 ec 08             	sub    $0x8,%esp
  800bec:	ff 75 0c             	pushl  0xc(%ebp)
  800bef:	6a 20                	push   $0x20
  800bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf4:	ff d0                	call   *%eax
  800bf6:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bf9:	ff 4d e4             	decl   -0x1c(%ebp)
  800bfc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c00:	7f e7                	jg     800be9 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c02:	e9 78 01 00 00       	jmp    800d7f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c07:	83 ec 08             	sub    $0x8,%esp
  800c0a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c0d:	8d 45 14             	lea    0x14(%ebp),%eax
  800c10:	50                   	push   %eax
  800c11:	e8 3c fd ff ff       	call   800952 <getint>
  800c16:	83 c4 10             	add    $0x10,%esp
  800c19:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c1c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c25:	85 d2                	test   %edx,%edx
  800c27:	79 23                	jns    800c4c <vprintfmt+0x29b>
				putch('-', putdat);
  800c29:	83 ec 08             	sub    $0x8,%esp
  800c2c:	ff 75 0c             	pushl  0xc(%ebp)
  800c2f:	6a 2d                	push   $0x2d
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	ff d0                	call   *%eax
  800c36:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c3f:	f7 d8                	neg    %eax
  800c41:	83 d2 00             	adc    $0x0,%edx
  800c44:	f7 da                	neg    %edx
  800c46:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c49:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c4c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c53:	e9 bc 00 00 00       	jmp    800d14 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c58:	83 ec 08             	sub    $0x8,%esp
  800c5b:	ff 75 e8             	pushl  -0x18(%ebp)
  800c5e:	8d 45 14             	lea    0x14(%ebp),%eax
  800c61:	50                   	push   %eax
  800c62:	e8 84 fc ff ff       	call   8008eb <getuint>
  800c67:	83 c4 10             	add    $0x10,%esp
  800c6a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c70:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c77:	e9 98 00 00 00       	jmp    800d14 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c7c:	83 ec 08             	sub    $0x8,%esp
  800c7f:	ff 75 0c             	pushl  0xc(%ebp)
  800c82:	6a 58                	push   $0x58
  800c84:	8b 45 08             	mov    0x8(%ebp),%eax
  800c87:	ff d0                	call   *%eax
  800c89:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c8c:	83 ec 08             	sub    $0x8,%esp
  800c8f:	ff 75 0c             	pushl  0xc(%ebp)
  800c92:	6a 58                	push   $0x58
  800c94:	8b 45 08             	mov    0x8(%ebp),%eax
  800c97:	ff d0                	call   *%eax
  800c99:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c9c:	83 ec 08             	sub    $0x8,%esp
  800c9f:	ff 75 0c             	pushl  0xc(%ebp)
  800ca2:	6a 58                	push   $0x58
  800ca4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca7:	ff d0                	call   *%eax
  800ca9:	83 c4 10             	add    $0x10,%esp
			break;
  800cac:	e9 ce 00 00 00       	jmp    800d7f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cb1:	83 ec 08             	sub    $0x8,%esp
  800cb4:	ff 75 0c             	pushl  0xc(%ebp)
  800cb7:	6a 30                	push   $0x30
  800cb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbc:	ff d0                	call   *%eax
  800cbe:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800cc1:	83 ec 08             	sub    $0x8,%esp
  800cc4:	ff 75 0c             	pushl  0xc(%ebp)
  800cc7:	6a 78                	push   $0x78
  800cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccc:	ff d0                	call   *%eax
  800cce:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cd1:	8b 45 14             	mov    0x14(%ebp),%eax
  800cd4:	83 c0 04             	add    $0x4,%eax
  800cd7:	89 45 14             	mov    %eax,0x14(%ebp)
  800cda:	8b 45 14             	mov    0x14(%ebp),%eax
  800cdd:	83 e8 04             	sub    $0x4,%eax
  800ce0:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ce2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800cec:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800cf3:	eb 1f                	jmp    800d14 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800cf5:	83 ec 08             	sub    $0x8,%esp
  800cf8:	ff 75 e8             	pushl  -0x18(%ebp)
  800cfb:	8d 45 14             	lea    0x14(%ebp),%eax
  800cfe:	50                   	push   %eax
  800cff:	e8 e7 fb ff ff       	call   8008eb <getuint>
  800d04:	83 c4 10             	add    $0x10,%esp
  800d07:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d0d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d14:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d1b:	83 ec 04             	sub    $0x4,%esp
  800d1e:	52                   	push   %edx
  800d1f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d22:	50                   	push   %eax
  800d23:	ff 75 f4             	pushl  -0xc(%ebp)
  800d26:	ff 75 f0             	pushl  -0x10(%ebp)
  800d29:	ff 75 0c             	pushl  0xc(%ebp)
  800d2c:	ff 75 08             	pushl  0x8(%ebp)
  800d2f:	e8 00 fb ff ff       	call   800834 <printnum>
  800d34:	83 c4 20             	add    $0x20,%esp
			break;
  800d37:	eb 46                	jmp    800d7f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d39:	83 ec 08             	sub    $0x8,%esp
  800d3c:	ff 75 0c             	pushl  0xc(%ebp)
  800d3f:	53                   	push   %ebx
  800d40:	8b 45 08             	mov    0x8(%ebp),%eax
  800d43:	ff d0                	call   *%eax
  800d45:	83 c4 10             	add    $0x10,%esp
			break;
  800d48:	eb 35                	jmp    800d7f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d4a:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800d51:	eb 2c                	jmp    800d7f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d53:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800d5a:	eb 23                	jmp    800d7f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d5c:	83 ec 08             	sub    $0x8,%esp
  800d5f:	ff 75 0c             	pushl  0xc(%ebp)
  800d62:	6a 25                	push   $0x25
  800d64:	8b 45 08             	mov    0x8(%ebp),%eax
  800d67:	ff d0                	call   *%eax
  800d69:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d6c:	ff 4d 10             	decl   0x10(%ebp)
  800d6f:	eb 03                	jmp    800d74 <vprintfmt+0x3c3>
  800d71:	ff 4d 10             	decl   0x10(%ebp)
  800d74:	8b 45 10             	mov    0x10(%ebp),%eax
  800d77:	48                   	dec    %eax
  800d78:	8a 00                	mov    (%eax),%al
  800d7a:	3c 25                	cmp    $0x25,%al
  800d7c:	75 f3                	jne    800d71 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d7e:	90                   	nop
		}
	}
  800d7f:	e9 35 fc ff ff       	jmp    8009b9 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d84:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d85:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d88:	5b                   	pop    %ebx
  800d89:	5e                   	pop    %esi
  800d8a:	5d                   	pop    %ebp
  800d8b:	c3                   	ret    

00800d8c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d8c:	55                   	push   %ebp
  800d8d:	89 e5                	mov    %esp,%ebp
  800d8f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d92:	8d 45 10             	lea    0x10(%ebp),%eax
  800d95:	83 c0 04             	add    $0x4,%eax
  800d98:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d9b:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9e:	ff 75 f4             	pushl  -0xc(%ebp)
  800da1:	50                   	push   %eax
  800da2:	ff 75 0c             	pushl  0xc(%ebp)
  800da5:	ff 75 08             	pushl  0x8(%ebp)
  800da8:	e8 04 fc ff ff       	call   8009b1 <vprintfmt>
  800dad:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800db0:	90                   	nop
  800db1:	c9                   	leave  
  800db2:	c3                   	ret    

00800db3 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800db3:	55                   	push   %ebp
  800db4:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800db6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db9:	8b 40 08             	mov    0x8(%eax),%eax
  800dbc:	8d 50 01             	lea    0x1(%eax),%edx
  800dbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc2:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800dc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc8:	8b 10                	mov    (%eax),%edx
  800dca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcd:	8b 40 04             	mov    0x4(%eax),%eax
  800dd0:	39 c2                	cmp    %eax,%edx
  800dd2:	73 12                	jae    800de6 <sprintputch+0x33>
		*b->buf++ = ch;
  800dd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd7:	8b 00                	mov    (%eax),%eax
  800dd9:	8d 48 01             	lea    0x1(%eax),%ecx
  800ddc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ddf:	89 0a                	mov    %ecx,(%edx)
  800de1:	8b 55 08             	mov    0x8(%ebp),%edx
  800de4:	88 10                	mov    %dl,(%eax)
}
  800de6:	90                   	nop
  800de7:	5d                   	pop    %ebp
  800de8:	c3                   	ret    

00800de9 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800de9:	55                   	push   %ebp
  800dea:	89 e5                	mov    %esp,%ebp
  800dec:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800df5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfe:	01 d0                	add    %edx,%eax
  800e00:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e03:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e0a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e0e:	74 06                	je     800e16 <vsnprintf+0x2d>
  800e10:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e14:	7f 07                	jg     800e1d <vsnprintf+0x34>
		return -E_INVAL;
  800e16:	b8 03 00 00 00       	mov    $0x3,%eax
  800e1b:	eb 20                	jmp    800e3d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e1d:	ff 75 14             	pushl  0x14(%ebp)
  800e20:	ff 75 10             	pushl  0x10(%ebp)
  800e23:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e26:	50                   	push   %eax
  800e27:	68 b3 0d 80 00       	push   $0x800db3
  800e2c:	e8 80 fb ff ff       	call   8009b1 <vprintfmt>
  800e31:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e34:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e37:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e3d:	c9                   	leave  
  800e3e:	c3                   	ret    

00800e3f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e3f:	55                   	push   %ebp
  800e40:	89 e5                	mov    %esp,%ebp
  800e42:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e45:	8d 45 10             	lea    0x10(%ebp),%eax
  800e48:	83 c0 04             	add    $0x4,%eax
  800e4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e51:	ff 75 f4             	pushl  -0xc(%ebp)
  800e54:	50                   	push   %eax
  800e55:	ff 75 0c             	pushl  0xc(%ebp)
  800e58:	ff 75 08             	pushl  0x8(%ebp)
  800e5b:	e8 89 ff ff ff       	call   800de9 <vsnprintf>
  800e60:	83 c4 10             	add    $0x10,%esp
  800e63:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e66:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e69:	c9                   	leave  
  800e6a:	c3                   	ret    

00800e6b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e6b:	55                   	push   %ebp
  800e6c:	89 e5                	mov    %esp,%ebp
  800e6e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e71:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e78:	eb 06                	jmp    800e80 <strlen+0x15>
		n++;
  800e7a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e7d:	ff 45 08             	incl   0x8(%ebp)
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	8a 00                	mov    (%eax),%al
  800e85:	84 c0                	test   %al,%al
  800e87:	75 f1                	jne    800e7a <strlen+0xf>
		n++;
	return n;
  800e89:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e8c:	c9                   	leave  
  800e8d:	c3                   	ret    

00800e8e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e8e:	55                   	push   %ebp
  800e8f:	89 e5                	mov    %esp,%ebp
  800e91:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e94:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e9b:	eb 09                	jmp    800ea6 <strnlen+0x18>
		n++;
  800e9d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ea0:	ff 45 08             	incl   0x8(%ebp)
  800ea3:	ff 4d 0c             	decl   0xc(%ebp)
  800ea6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eaa:	74 09                	je     800eb5 <strnlen+0x27>
  800eac:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaf:	8a 00                	mov    (%eax),%al
  800eb1:	84 c0                	test   %al,%al
  800eb3:	75 e8                	jne    800e9d <strnlen+0xf>
		n++;
	return n;
  800eb5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eb8:	c9                   	leave  
  800eb9:	c3                   	ret    

00800eba <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800eba:	55                   	push   %ebp
  800ebb:	89 e5                	mov    %esp,%ebp
  800ebd:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ec6:	90                   	nop
  800ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eca:	8d 50 01             	lea    0x1(%eax),%edx
  800ecd:	89 55 08             	mov    %edx,0x8(%ebp)
  800ed0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ed3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ed9:	8a 12                	mov    (%edx),%dl
  800edb:	88 10                	mov    %dl,(%eax)
  800edd:	8a 00                	mov    (%eax),%al
  800edf:	84 c0                	test   %al,%al
  800ee1:	75 e4                	jne    800ec7 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ee3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee6:	c9                   	leave  
  800ee7:	c3                   	ret    

00800ee8 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ee8:	55                   	push   %ebp
  800ee9:	89 e5                	mov    %esp,%ebp
  800eeb:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800ef4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800efb:	eb 1f                	jmp    800f1c <strncpy+0x34>
		*dst++ = *src;
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8d 50 01             	lea    0x1(%eax),%edx
  800f03:	89 55 08             	mov    %edx,0x8(%ebp)
  800f06:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f09:	8a 12                	mov    (%edx),%dl
  800f0b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f10:	8a 00                	mov    (%eax),%al
  800f12:	84 c0                	test   %al,%al
  800f14:	74 03                	je     800f19 <strncpy+0x31>
			src++;
  800f16:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f19:	ff 45 fc             	incl   -0x4(%ebp)
  800f1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f1f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f22:	72 d9                	jb     800efd <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f24:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f27:	c9                   	leave  
  800f28:	c3                   	ret    

00800f29 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f29:	55                   	push   %ebp
  800f2a:	89 e5                	mov    %esp,%ebp
  800f2c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f35:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f39:	74 30                	je     800f6b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f3b:	eb 16                	jmp    800f53 <strlcpy+0x2a>
			*dst++ = *src++;
  800f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f40:	8d 50 01             	lea    0x1(%eax),%edx
  800f43:	89 55 08             	mov    %edx,0x8(%ebp)
  800f46:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f49:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f4c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f4f:	8a 12                	mov    (%edx),%dl
  800f51:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f53:	ff 4d 10             	decl   0x10(%ebp)
  800f56:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5a:	74 09                	je     800f65 <strlcpy+0x3c>
  800f5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5f:	8a 00                	mov    (%eax),%al
  800f61:	84 c0                	test   %al,%al
  800f63:	75 d8                	jne    800f3d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f65:	8b 45 08             	mov    0x8(%ebp),%eax
  800f68:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f6b:	8b 55 08             	mov    0x8(%ebp),%edx
  800f6e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f71:	29 c2                	sub    %eax,%edx
  800f73:	89 d0                	mov    %edx,%eax
}
  800f75:	c9                   	leave  
  800f76:	c3                   	ret    

00800f77 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f77:	55                   	push   %ebp
  800f78:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f7a:	eb 06                	jmp    800f82 <strcmp+0xb>
		p++, q++;
  800f7c:	ff 45 08             	incl   0x8(%ebp)
  800f7f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	8a 00                	mov    (%eax),%al
  800f87:	84 c0                	test   %al,%al
  800f89:	74 0e                	je     800f99 <strcmp+0x22>
  800f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8e:	8a 10                	mov    (%eax),%dl
  800f90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f93:	8a 00                	mov    (%eax),%al
  800f95:	38 c2                	cmp    %al,%dl
  800f97:	74 e3                	je     800f7c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f99:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9c:	8a 00                	mov    (%eax),%al
  800f9e:	0f b6 d0             	movzbl %al,%edx
  800fa1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa4:	8a 00                	mov    (%eax),%al
  800fa6:	0f b6 c0             	movzbl %al,%eax
  800fa9:	29 c2                	sub    %eax,%edx
  800fab:	89 d0                	mov    %edx,%eax
}
  800fad:	5d                   	pop    %ebp
  800fae:	c3                   	ret    

00800faf <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800faf:	55                   	push   %ebp
  800fb0:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fb2:	eb 09                	jmp    800fbd <strncmp+0xe>
		n--, p++, q++;
  800fb4:	ff 4d 10             	decl   0x10(%ebp)
  800fb7:	ff 45 08             	incl   0x8(%ebp)
  800fba:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fbd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fc1:	74 17                	je     800fda <strncmp+0x2b>
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	84 c0                	test   %al,%al
  800fca:	74 0e                	je     800fda <strncmp+0x2b>
  800fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcf:	8a 10                	mov    (%eax),%dl
  800fd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd4:	8a 00                	mov    (%eax),%al
  800fd6:	38 c2                	cmp    %al,%dl
  800fd8:	74 da                	je     800fb4 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800fda:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fde:	75 07                	jne    800fe7 <strncmp+0x38>
		return 0;
  800fe0:	b8 00 00 00 00       	mov    $0x0,%eax
  800fe5:	eb 14                	jmp    800ffb <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800fe7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fea:	8a 00                	mov    (%eax),%al
  800fec:	0f b6 d0             	movzbl %al,%edx
  800fef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff2:	8a 00                	mov    (%eax),%al
  800ff4:	0f b6 c0             	movzbl %al,%eax
  800ff7:	29 c2                	sub    %eax,%edx
  800ff9:	89 d0                	mov    %edx,%eax
}
  800ffb:	5d                   	pop    %ebp
  800ffc:	c3                   	ret    

00800ffd <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ffd:	55                   	push   %ebp
  800ffe:	89 e5                	mov    %esp,%ebp
  801000:	83 ec 04             	sub    $0x4,%esp
  801003:	8b 45 0c             	mov    0xc(%ebp),%eax
  801006:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801009:	eb 12                	jmp    80101d <strchr+0x20>
		if (*s == c)
  80100b:	8b 45 08             	mov    0x8(%ebp),%eax
  80100e:	8a 00                	mov    (%eax),%al
  801010:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801013:	75 05                	jne    80101a <strchr+0x1d>
			return (char *) s;
  801015:	8b 45 08             	mov    0x8(%ebp),%eax
  801018:	eb 11                	jmp    80102b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80101a:	ff 45 08             	incl   0x8(%ebp)
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
  801020:	8a 00                	mov    (%eax),%al
  801022:	84 c0                	test   %al,%al
  801024:	75 e5                	jne    80100b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801026:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80102b:	c9                   	leave  
  80102c:	c3                   	ret    

0080102d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80102d:	55                   	push   %ebp
  80102e:	89 e5                	mov    %esp,%ebp
  801030:	83 ec 04             	sub    $0x4,%esp
  801033:	8b 45 0c             	mov    0xc(%ebp),%eax
  801036:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801039:	eb 0d                	jmp    801048 <strfind+0x1b>
		if (*s == c)
  80103b:	8b 45 08             	mov    0x8(%ebp),%eax
  80103e:	8a 00                	mov    (%eax),%al
  801040:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801043:	74 0e                	je     801053 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801045:	ff 45 08             	incl   0x8(%ebp)
  801048:	8b 45 08             	mov    0x8(%ebp),%eax
  80104b:	8a 00                	mov    (%eax),%al
  80104d:	84 c0                	test   %al,%al
  80104f:	75 ea                	jne    80103b <strfind+0xe>
  801051:	eb 01                	jmp    801054 <strfind+0x27>
		if (*s == c)
			break;
  801053:	90                   	nop
	return (char *) s;
  801054:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801057:	c9                   	leave  
  801058:	c3                   	ret    

00801059 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801059:	55                   	push   %ebp
  80105a:	89 e5                	mov    %esp,%ebp
  80105c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80105f:	8b 45 08             	mov    0x8(%ebp),%eax
  801062:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801065:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801069:	76 63                	jbe    8010ce <memset+0x75>
		uint64 data_block = c;
  80106b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106e:	99                   	cltd   
  80106f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801072:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801075:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801078:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80107f:	c1 e0 08             	shl    $0x8,%eax
  801082:	09 45 f0             	or     %eax,-0x10(%ebp)
  801085:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801088:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80108b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80108e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801092:	c1 e0 10             	shl    $0x10,%eax
  801095:	09 45 f0             	or     %eax,-0x10(%ebp)
  801098:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80109b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80109e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a1:	89 c2                	mov    %eax,%edx
  8010a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8010a8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010ab:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010ae:	eb 18                	jmp    8010c8 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010b0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010b3:	8d 41 08             	lea    0x8(%ecx),%eax
  8010b6:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010bf:	89 01                	mov    %eax,(%ecx)
  8010c1:	89 51 04             	mov    %edx,0x4(%ecx)
  8010c4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010c8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010cc:	77 e2                	ja     8010b0 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010ce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010d2:	74 23                	je     8010f7 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010da:	eb 0e                	jmp    8010ea <memset+0x91>
			*p8++ = (uint8)c;
  8010dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010df:	8d 50 01             	lea    0x1(%eax),%edx
  8010e2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010e8:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8010ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ed:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f0:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f3:	85 c0                	test   %eax,%eax
  8010f5:	75 e5                	jne    8010dc <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8010f7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010fa:	c9                   	leave  
  8010fb:	c3                   	ret    

008010fc <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8010fc:	55                   	push   %ebp
  8010fd:	89 e5                	mov    %esp,%ebp
  8010ff:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801102:	8b 45 0c             	mov    0xc(%ebp),%eax
  801105:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80110e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801112:	76 24                	jbe    801138 <memcpy+0x3c>
		while(n >= 8){
  801114:	eb 1c                	jmp    801132 <memcpy+0x36>
			*d64 = *s64;
  801116:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801119:	8b 50 04             	mov    0x4(%eax),%edx
  80111c:	8b 00                	mov    (%eax),%eax
  80111e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801121:	89 01                	mov    %eax,(%ecx)
  801123:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801126:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80112a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80112e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801132:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801136:	77 de                	ja     801116 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801138:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80113c:	74 31                	je     80116f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80113e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801141:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801144:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801147:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80114a:	eb 16                	jmp    801162 <memcpy+0x66>
			*d8++ = *s8++;
  80114c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80114f:	8d 50 01             	lea    0x1(%eax),%edx
  801152:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801155:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801158:	8d 4a 01             	lea    0x1(%edx),%ecx
  80115b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80115e:	8a 12                	mov    (%edx),%dl
  801160:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801162:	8b 45 10             	mov    0x10(%ebp),%eax
  801165:	8d 50 ff             	lea    -0x1(%eax),%edx
  801168:	89 55 10             	mov    %edx,0x10(%ebp)
  80116b:	85 c0                	test   %eax,%eax
  80116d:	75 dd                	jne    80114c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80116f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801172:	c9                   	leave  
  801173:	c3                   	ret    

00801174 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801174:	55                   	push   %ebp
  801175:	89 e5                	mov    %esp,%ebp
  801177:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80117a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801180:	8b 45 08             	mov    0x8(%ebp),%eax
  801183:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801186:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801189:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80118c:	73 50                	jae    8011de <memmove+0x6a>
  80118e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801191:	8b 45 10             	mov    0x10(%ebp),%eax
  801194:	01 d0                	add    %edx,%eax
  801196:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801199:	76 43                	jbe    8011de <memmove+0x6a>
		s += n;
  80119b:	8b 45 10             	mov    0x10(%ebp),%eax
  80119e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a4:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011a7:	eb 10                	jmp    8011b9 <memmove+0x45>
			*--d = *--s;
  8011a9:	ff 4d f8             	decl   -0x8(%ebp)
  8011ac:	ff 4d fc             	decl   -0x4(%ebp)
  8011af:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b2:	8a 10                	mov    (%eax),%dl
  8011b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b7:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011bf:	89 55 10             	mov    %edx,0x10(%ebp)
  8011c2:	85 c0                	test   %eax,%eax
  8011c4:	75 e3                	jne    8011a9 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011c6:	eb 23                	jmp    8011eb <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011cb:	8d 50 01             	lea    0x1(%eax),%edx
  8011ce:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011d1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011d7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8011da:	8a 12                	mov    (%edx),%dl
  8011dc:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8011de:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011e4:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e7:	85 c0                	test   %eax,%eax
  8011e9:	75 dd                	jne    8011c8 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8011eb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011ee:	c9                   	leave  
  8011ef:	c3                   	ret    

008011f0 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8011f0:	55                   	push   %ebp
  8011f1:	89 e5                	mov    %esp,%ebp
  8011f3:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8011f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8011fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011ff:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801202:	eb 2a                	jmp    80122e <memcmp+0x3e>
		if (*s1 != *s2)
  801204:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801207:	8a 10                	mov    (%eax),%dl
  801209:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80120c:	8a 00                	mov    (%eax),%al
  80120e:	38 c2                	cmp    %al,%dl
  801210:	74 16                	je     801228 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801212:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801215:	8a 00                	mov    (%eax),%al
  801217:	0f b6 d0             	movzbl %al,%edx
  80121a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	0f b6 c0             	movzbl %al,%eax
  801222:	29 c2                	sub    %eax,%edx
  801224:	89 d0                	mov    %edx,%eax
  801226:	eb 18                	jmp    801240 <memcmp+0x50>
		s1++, s2++;
  801228:	ff 45 fc             	incl   -0x4(%ebp)
  80122b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80122e:	8b 45 10             	mov    0x10(%ebp),%eax
  801231:	8d 50 ff             	lea    -0x1(%eax),%edx
  801234:	89 55 10             	mov    %edx,0x10(%ebp)
  801237:	85 c0                	test   %eax,%eax
  801239:	75 c9                	jne    801204 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80123b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801240:	c9                   	leave  
  801241:	c3                   	ret    

00801242 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801242:	55                   	push   %ebp
  801243:	89 e5                	mov    %esp,%ebp
  801245:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801248:	8b 55 08             	mov    0x8(%ebp),%edx
  80124b:	8b 45 10             	mov    0x10(%ebp),%eax
  80124e:	01 d0                	add    %edx,%eax
  801250:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801253:	eb 15                	jmp    80126a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801255:	8b 45 08             	mov    0x8(%ebp),%eax
  801258:	8a 00                	mov    (%eax),%al
  80125a:	0f b6 d0             	movzbl %al,%edx
  80125d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801260:	0f b6 c0             	movzbl %al,%eax
  801263:	39 c2                	cmp    %eax,%edx
  801265:	74 0d                	je     801274 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801267:	ff 45 08             	incl   0x8(%ebp)
  80126a:	8b 45 08             	mov    0x8(%ebp),%eax
  80126d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801270:	72 e3                	jb     801255 <memfind+0x13>
  801272:	eb 01                	jmp    801275 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801274:	90                   	nop
	return (void *) s;
  801275:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801278:	c9                   	leave  
  801279:	c3                   	ret    

0080127a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80127a:	55                   	push   %ebp
  80127b:	89 e5                	mov    %esp,%ebp
  80127d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801280:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801287:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80128e:	eb 03                	jmp    801293 <strtol+0x19>
		s++;
  801290:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801293:	8b 45 08             	mov    0x8(%ebp),%eax
  801296:	8a 00                	mov    (%eax),%al
  801298:	3c 20                	cmp    $0x20,%al
  80129a:	74 f4                	je     801290 <strtol+0x16>
  80129c:	8b 45 08             	mov    0x8(%ebp),%eax
  80129f:	8a 00                	mov    (%eax),%al
  8012a1:	3c 09                	cmp    $0x9,%al
  8012a3:	74 eb                	je     801290 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a8:	8a 00                	mov    (%eax),%al
  8012aa:	3c 2b                	cmp    $0x2b,%al
  8012ac:	75 05                	jne    8012b3 <strtol+0x39>
		s++;
  8012ae:	ff 45 08             	incl   0x8(%ebp)
  8012b1:	eb 13                	jmp    8012c6 <strtol+0x4c>
	else if (*s == '-')
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	8a 00                	mov    (%eax),%al
  8012b8:	3c 2d                	cmp    $0x2d,%al
  8012ba:	75 0a                	jne    8012c6 <strtol+0x4c>
		s++, neg = 1;
  8012bc:	ff 45 08             	incl   0x8(%ebp)
  8012bf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012c6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012ca:	74 06                	je     8012d2 <strtol+0x58>
  8012cc:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012d0:	75 20                	jne    8012f2 <strtol+0x78>
  8012d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d5:	8a 00                	mov    (%eax),%al
  8012d7:	3c 30                	cmp    $0x30,%al
  8012d9:	75 17                	jne    8012f2 <strtol+0x78>
  8012db:	8b 45 08             	mov    0x8(%ebp),%eax
  8012de:	40                   	inc    %eax
  8012df:	8a 00                	mov    (%eax),%al
  8012e1:	3c 78                	cmp    $0x78,%al
  8012e3:	75 0d                	jne    8012f2 <strtol+0x78>
		s += 2, base = 16;
  8012e5:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8012e9:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8012f0:	eb 28                	jmp    80131a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8012f2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f6:	75 15                	jne    80130d <strtol+0x93>
  8012f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	3c 30                	cmp    $0x30,%al
  8012ff:	75 0c                	jne    80130d <strtol+0x93>
		s++, base = 8;
  801301:	ff 45 08             	incl   0x8(%ebp)
  801304:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80130b:	eb 0d                	jmp    80131a <strtol+0xa0>
	else if (base == 0)
  80130d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801311:	75 07                	jne    80131a <strtol+0xa0>
		base = 10;
  801313:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80131a:	8b 45 08             	mov    0x8(%ebp),%eax
  80131d:	8a 00                	mov    (%eax),%al
  80131f:	3c 2f                	cmp    $0x2f,%al
  801321:	7e 19                	jle    80133c <strtol+0xc2>
  801323:	8b 45 08             	mov    0x8(%ebp),%eax
  801326:	8a 00                	mov    (%eax),%al
  801328:	3c 39                	cmp    $0x39,%al
  80132a:	7f 10                	jg     80133c <strtol+0xc2>
			dig = *s - '0';
  80132c:	8b 45 08             	mov    0x8(%ebp),%eax
  80132f:	8a 00                	mov    (%eax),%al
  801331:	0f be c0             	movsbl %al,%eax
  801334:	83 e8 30             	sub    $0x30,%eax
  801337:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80133a:	eb 42                	jmp    80137e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80133c:	8b 45 08             	mov    0x8(%ebp),%eax
  80133f:	8a 00                	mov    (%eax),%al
  801341:	3c 60                	cmp    $0x60,%al
  801343:	7e 19                	jle    80135e <strtol+0xe4>
  801345:	8b 45 08             	mov    0x8(%ebp),%eax
  801348:	8a 00                	mov    (%eax),%al
  80134a:	3c 7a                	cmp    $0x7a,%al
  80134c:	7f 10                	jg     80135e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80134e:	8b 45 08             	mov    0x8(%ebp),%eax
  801351:	8a 00                	mov    (%eax),%al
  801353:	0f be c0             	movsbl %al,%eax
  801356:	83 e8 57             	sub    $0x57,%eax
  801359:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80135c:	eb 20                	jmp    80137e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80135e:	8b 45 08             	mov    0x8(%ebp),%eax
  801361:	8a 00                	mov    (%eax),%al
  801363:	3c 40                	cmp    $0x40,%al
  801365:	7e 39                	jle    8013a0 <strtol+0x126>
  801367:	8b 45 08             	mov    0x8(%ebp),%eax
  80136a:	8a 00                	mov    (%eax),%al
  80136c:	3c 5a                	cmp    $0x5a,%al
  80136e:	7f 30                	jg     8013a0 <strtol+0x126>
			dig = *s - 'A' + 10;
  801370:	8b 45 08             	mov    0x8(%ebp),%eax
  801373:	8a 00                	mov    (%eax),%al
  801375:	0f be c0             	movsbl %al,%eax
  801378:	83 e8 37             	sub    $0x37,%eax
  80137b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80137e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801381:	3b 45 10             	cmp    0x10(%ebp),%eax
  801384:	7d 19                	jge    80139f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801386:	ff 45 08             	incl   0x8(%ebp)
  801389:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80138c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801390:	89 c2                	mov    %eax,%edx
  801392:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801395:	01 d0                	add    %edx,%eax
  801397:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80139a:	e9 7b ff ff ff       	jmp    80131a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80139f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013a0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013a4:	74 08                	je     8013ae <strtol+0x134>
		*endptr = (char *) s;
  8013a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a9:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ac:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013ae:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013b2:	74 07                	je     8013bb <strtol+0x141>
  8013b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013b7:	f7 d8                	neg    %eax
  8013b9:	eb 03                	jmp    8013be <strtol+0x144>
  8013bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013be:	c9                   	leave  
  8013bf:	c3                   	ret    

008013c0 <ltostr>:

void
ltostr(long value, char *str)
{
  8013c0:	55                   	push   %ebp
  8013c1:	89 e5                	mov    %esp,%ebp
  8013c3:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013c6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013cd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013d4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013d8:	79 13                	jns    8013ed <ltostr+0x2d>
	{
		neg = 1;
  8013da:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8013e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e4:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8013e7:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8013ea:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8013ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f0:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8013f5:	99                   	cltd   
  8013f6:	f7 f9                	idiv   %ecx
  8013f8:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8013fb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013fe:	8d 50 01             	lea    0x1(%eax),%edx
  801401:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801404:	89 c2                	mov    %eax,%edx
  801406:	8b 45 0c             	mov    0xc(%ebp),%eax
  801409:	01 d0                	add    %edx,%eax
  80140b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80140e:	83 c2 30             	add    $0x30,%edx
  801411:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801413:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801416:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80141b:	f7 e9                	imul   %ecx
  80141d:	c1 fa 02             	sar    $0x2,%edx
  801420:	89 c8                	mov    %ecx,%eax
  801422:	c1 f8 1f             	sar    $0x1f,%eax
  801425:	29 c2                	sub    %eax,%edx
  801427:	89 d0                	mov    %edx,%eax
  801429:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80142c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801430:	75 bb                	jne    8013ed <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801432:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801439:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80143c:	48                   	dec    %eax
  80143d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801440:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801444:	74 3d                	je     801483 <ltostr+0xc3>
		start = 1 ;
  801446:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80144d:	eb 34                	jmp    801483 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80144f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801452:	8b 45 0c             	mov    0xc(%ebp),%eax
  801455:	01 d0                	add    %edx,%eax
  801457:	8a 00                	mov    (%eax),%al
  801459:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80145c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80145f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801462:	01 c2                	add    %eax,%edx
  801464:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801467:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146a:	01 c8                	add    %ecx,%eax
  80146c:	8a 00                	mov    (%eax),%al
  80146e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801470:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801473:	8b 45 0c             	mov    0xc(%ebp),%eax
  801476:	01 c2                	add    %eax,%edx
  801478:	8a 45 eb             	mov    -0x15(%ebp),%al
  80147b:	88 02                	mov    %al,(%edx)
		start++ ;
  80147d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801480:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801483:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801486:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801489:	7c c4                	jl     80144f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80148b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80148e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801491:	01 d0                	add    %edx,%eax
  801493:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801496:	90                   	nop
  801497:	c9                   	leave  
  801498:	c3                   	ret    

00801499 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801499:	55                   	push   %ebp
  80149a:	89 e5                	mov    %esp,%ebp
  80149c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80149f:	ff 75 08             	pushl  0x8(%ebp)
  8014a2:	e8 c4 f9 ff ff       	call   800e6b <strlen>
  8014a7:	83 c4 04             	add    $0x4,%esp
  8014aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014ad:	ff 75 0c             	pushl  0xc(%ebp)
  8014b0:	e8 b6 f9 ff ff       	call   800e6b <strlen>
  8014b5:	83 c4 04             	add    $0x4,%esp
  8014b8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014bb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014c9:	eb 17                	jmp    8014e2 <strcconcat+0x49>
		final[s] = str1[s] ;
  8014cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d1:	01 c2                	add    %eax,%edx
  8014d3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d9:	01 c8                	add    %ecx,%eax
  8014db:	8a 00                	mov    (%eax),%al
  8014dd:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8014df:	ff 45 fc             	incl   -0x4(%ebp)
  8014e2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8014e8:	7c e1                	jl     8014cb <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8014ea:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8014f1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8014f8:	eb 1f                	jmp    801519 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8014fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014fd:	8d 50 01             	lea    0x1(%eax),%edx
  801500:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801503:	89 c2                	mov    %eax,%edx
  801505:	8b 45 10             	mov    0x10(%ebp),%eax
  801508:	01 c2                	add    %eax,%edx
  80150a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	01 c8                	add    %ecx,%eax
  801512:	8a 00                	mov    (%eax),%al
  801514:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801516:	ff 45 f8             	incl   -0x8(%ebp)
  801519:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80151c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80151f:	7c d9                	jl     8014fa <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801521:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801524:	8b 45 10             	mov    0x10(%ebp),%eax
  801527:	01 d0                	add    %edx,%eax
  801529:	c6 00 00             	movb   $0x0,(%eax)
}
  80152c:	90                   	nop
  80152d:	c9                   	leave  
  80152e:	c3                   	ret    

0080152f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80152f:	55                   	push   %ebp
  801530:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801532:	8b 45 14             	mov    0x14(%ebp),%eax
  801535:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80153b:	8b 45 14             	mov    0x14(%ebp),%eax
  80153e:	8b 00                	mov    (%eax),%eax
  801540:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801547:	8b 45 10             	mov    0x10(%ebp),%eax
  80154a:	01 d0                	add    %edx,%eax
  80154c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801552:	eb 0c                	jmp    801560 <strsplit+0x31>
			*string++ = 0;
  801554:	8b 45 08             	mov    0x8(%ebp),%eax
  801557:	8d 50 01             	lea    0x1(%eax),%edx
  80155a:	89 55 08             	mov    %edx,0x8(%ebp)
  80155d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801560:	8b 45 08             	mov    0x8(%ebp),%eax
  801563:	8a 00                	mov    (%eax),%al
  801565:	84 c0                	test   %al,%al
  801567:	74 18                	je     801581 <strsplit+0x52>
  801569:	8b 45 08             	mov    0x8(%ebp),%eax
  80156c:	8a 00                	mov    (%eax),%al
  80156e:	0f be c0             	movsbl %al,%eax
  801571:	50                   	push   %eax
  801572:	ff 75 0c             	pushl  0xc(%ebp)
  801575:	e8 83 fa ff ff       	call   800ffd <strchr>
  80157a:	83 c4 08             	add    $0x8,%esp
  80157d:	85 c0                	test   %eax,%eax
  80157f:	75 d3                	jne    801554 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801581:	8b 45 08             	mov    0x8(%ebp),%eax
  801584:	8a 00                	mov    (%eax),%al
  801586:	84 c0                	test   %al,%al
  801588:	74 5a                	je     8015e4 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80158a:	8b 45 14             	mov    0x14(%ebp),%eax
  80158d:	8b 00                	mov    (%eax),%eax
  80158f:	83 f8 0f             	cmp    $0xf,%eax
  801592:	75 07                	jne    80159b <strsplit+0x6c>
		{
			return 0;
  801594:	b8 00 00 00 00       	mov    $0x0,%eax
  801599:	eb 66                	jmp    801601 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80159b:	8b 45 14             	mov    0x14(%ebp),%eax
  80159e:	8b 00                	mov    (%eax),%eax
  8015a0:	8d 48 01             	lea    0x1(%eax),%ecx
  8015a3:	8b 55 14             	mov    0x14(%ebp),%edx
  8015a6:	89 0a                	mov    %ecx,(%edx)
  8015a8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015af:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b2:	01 c2                	add    %eax,%edx
  8015b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b7:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015b9:	eb 03                	jmp    8015be <strsplit+0x8f>
			string++;
  8015bb:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015be:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c1:	8a 00                	mov    (%eax),%al
  8015c3:	84 c0                	test   %al,%al
  8015c5:	74 8b                	je     801552 <strsplit+0x23>
  8015c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ca:	8a 00                	mov    (%eax),%al
  8015cc:	0f be c0             	movsbl %al,%eax
  8015cf:	50                   	push   %eax
  8015d0:	ff 75 0c             	pushl  0xc(%ebp)
  8015d3:	e8 25 fa ff ff       	call   800ffd <strchr>
  8015d8:	83 c4 08             	add    $0x8,%esp
  8015db:	85 c0                	test   %eax,%eax
  8015dd:	74 dc                	je     8015bb <strsplit+0x8c>
			string++;
	}
  8015df:	e9 6e ff ff ff       	jmp    801552 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8015e4:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8015e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e8:	8b 00                	mov    (%eax),%eax
  8015ea:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f4:	01 d0                	add    %edx,%eax
  8015f6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8015fc:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801601:	c9                   	leave  
  801602:	c3                   	ret    

00801603 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801603:	55                   	push   %ebp
  801604:	89 e5                	mov    %esp,%ebp
  801606:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801609:	8b 45 08             	mov    0x8(%ebp),%eax
  80160c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80160f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801616:	eb 4a                	jmp    801662 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801618:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80161b:	8b 45 08             	mov    0x8(%ebp),%eax
  80161e:	01 c2                	add    %eax,%edx
  801620:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801623:	8b 45 0c             	mov    0xc(%ebp),%eax
  801626:	01 c8                	add    %ecx,%eax
  801628:	8a 00                	mov    (%eax),%al
  80162a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80162c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80162f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801632:	01 d0                	add    %edx,%eax
  801634:	8a 00                	mov    (%eax),%al
  801636:	3c 40                	cmp    $0x40,%al
  801638:	7e 25                	jle    80165f <str2lower+0x5c>
  80163a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80163d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801640:	01 d0                	add    %edx,%eax
  801642:	8a 00                	mov    (%eax),%al
  801644:	3c 5a                	cmp    $0x5a,%al
  801646:	7f 17                	jg     80165f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801648:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80164b:	8b 45 08             	mov    0x8(%ebp),%eax
  80164e:	01 d0                	add    %edx,%eax
  801650:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801653:	8b 55 08             	mov    0x8(%ebp),%edx
  801656:	01 ca                	add    %ecx,%edx
  801658:	8a 12                	mov    (%edx),%dl
  80165a:	83 c2 20             	add    $0x20,%edx
  80165d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80165f:	ff 45 fc             	incl   -0x4(%ebp)
  801662:	ff 75 0c             	pushl  0xc(%ebp)
  801665:	e8 01 f8 ff ff       	call   800e6b <strlen>
  80166a:	83 c4 04             	add    $0x4,%esp
  80166d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801670:	7f a6                	jg     801618 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801672:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801675:	c9                   	leave  
  801676:	c3                   	ret    

00801677 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801677:	55                   	push   %ebp
  801678:	89 e5                	mov    %esp,%ebp
  80167a:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80167d:	a1 08 40 80 00       	mov    0x804008,%eax
  801682:	85 c0                	test   %eax,%eax
  801684:	74 2d                	je     8016b3 <uheap_init+0x3c>
	{
		buddy_init();
  801686:	e8 e8 0c 00 00       	call   802373 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80168b:	e8 92 0b 00 00       	call   802222 <sys_get_uheap_strategy>
  801690:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801695:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  80169c:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80169f:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8016a6:	00 00 80 
		__firstTimeFlag = 0;
  8016a9:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  8016b0:	00 00 00 
	}
}
  8016b3:	90                   	nop
  8016b4:	c9                   	leave  
  8016b5:	c3                   	ret    

008016b6 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8016b6:	55                   	push   %ebp
  8016b7:	89 e5                	mov    %esp,%ebp
  8016b9:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  8016bc:	83 ec 0c             	sub    $0xc,%esp
  8016bf:	68 00 10 00 00       	push   $0x1000
  8016c4:	e8 52 01 00 00       	call   80181b <malloc>
  8016c9:	83 c4 10             	add    $0x10,%esp
  8016cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  8016cf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8016d3:	75 0a                	jne    8016df <create_buddy_space+0x29>
			return NULL;
  8016d5:	b8 00 00 00 00       	mov    $0x0,%eax
  8016da:	e9 9f 00 00 00       	jmp    80177e <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  8016df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016e2:	a1 20 41 80 00       	mov    0x804120,%eax
  8016e7:	29 c2                	sub    %eax,%edx
  8016e9:	89 d0                	mov    %edx,%eax
  8016eb:	c1 e8 0c             	shr    $0xc,%eax
  8016ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  8016f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016f4:	01 c0                	add    %eax,%eax
  8016f6:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  8016fd:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801701:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801704:	05 00 08 00 00       	add    $0x800,%eax
  801709:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  80170c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80170f:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801712:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801715:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801719:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80171d:	75 14                	jne    801733 <create_buddy_space+0x7d>
  80171f:	83 ec 04             	sub    $0x4,%esp
  801722:	68 68 35 80 00       	push   $0x803568
  801727:	6a 2f                	push   $0x2f
  801729:	68 8b 35 80 00       	push   $0x80358b
  80172e:	e8 91 ed ff ff       	call   8004c4 <_panic>
  801733:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801739:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80173c:	89 50 02             	mov    %edx,0x2(%eax)
  80173f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801742:	8b 40 02             	mov    0x2(%eax),%eax
  801745:	85 c0                	test   %eax,%eax
  801747:	74 0d                	je     801756 <create_buddy_space+0xa0>
  801749:	a1 10 41 80 00       	mov    0x804110,%eax
  80174e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801751:	89 50 06             	mov    %edx,0x6(%eax)
  801754:	eb 08                	jmp    80175e <create_buddy_space+0xa8>
  801756:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801759:	a3 14 41 80 00       	mov    %eax,0x804114
  80175e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801761:	a3 10 41 80 00       	mov    %eax,0x804110
  801766:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801769:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801770:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801775:	40                   	inc    %eax
  801776:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  80177b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80177e:	c9                   	leave  
  80177f:	c3                   	ret    

00801780 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801780:	55                   	push   %ebp
  801781:	89 e5                	mov    %esp,%ebp
  801783:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  80178c:	a1 20 41 80 00       	mov    0x804120,%eax
  801791:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801794:	72 16                	jb     8017ac <delete_buddy_space+0x2c>
  801796:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80179b:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80179e:	73 0c                	jae    8017ac <delete_buddy_space+0x2c>
  8017a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017a3:	25 ff 0f 00 00       	and    $0xfff,%eax
  8017a8:	85 c0                	test   %eax,%eax
  8017aa:	74 14                	je     8017c0 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  8017ac:	ff 75 f4             	pushl  -0xc(%ebp)
  8017af:	68 98 35 80 00       	push   $0x803598
  8017b4:	6a 3e                	push   $0x3e
  8017b6:	68 8b 35 80 00       	push   $0x80358b
  8017bb:	e8 04 ed ff ff       	call   8004c4 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  8017c0:	a1 20 41 80 00       	mov    0x804120,%eax
  8017c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017c8:	29 c2                	sub    %eax,%edx
  8017ca:	89 d0                	mov    %edx,%eax
  8017cc:	c1 e8 0c             	shr    $0xc,%eax
  8017cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  8017d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017d5:	01 c0                	add    %eax,%eax
  8017d7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017de:	c1 e8 1c             	shr    $0x1c,%eax
  8017e1:	83 f8 02             	cmp    $0x2,%eax
  8017e4:	74 14                	je     8017fa <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  8017e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8017e9:	68 c4 35 80 00       	push   $0x8035c4
  8017ee:	6a 41                	push   $0x41
  8017f0:	68 8b 35 80 00       	push   $0x80358b
  8017f5:	e8 ca ec ff ff       	call   8004c4 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  8017fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017fd:	01 c0                	add    %eax,%eax
  8017ff:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801806:	01 00 00 10 
		free(va);
  80180a:	83 ec 0c             	sub    $0xc,%esp
  80180d:	ff 75 08             	pushl  0x8(%ebp)
  801810:	e8 8e 02 00 00       	call   801aa3 <free>
  801815:	83 c4 10             	add    $0x10,%esp
}
  801818:	90                   	nop
  801819:	c9                   	leave  
  80181a:	c3                   	ret    

0080181b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80181b:	55                   	push   %ebp
  80181c:	89 e5                	mov    %esp,%ebp
  80181e:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801821:	e8 51 fe ff ff       	call   801677 <uheap_init>
	if (size == 0) return NULL ;
  801826:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80182a:	75 0a                	jne    801836 <malloc+0x1b>
  80182c:	b8 00 00 00 00       	mov    $0x0,%eax
  801831:	e9 6b 02 00 00       	jmp    801aa1 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801836:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80183d:	77 13                	ja     801852 <malloc+0x37>
			return alloc_block(size);
  80183f:	83 ec 0c             	sub    $0xc,%esp
  801842:	ff 75 08             	pushl  0x8(%ebp)
  801845:	e8 e4 0b 00 00       	call   80242e <alloc_block>
  80184a:	83 c4 10             	add    $0x10,%esp
  80184d:	e9 4f 02 00 00       	jmp    801aa1 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801852:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801859:	76 0a                	jbe    801865 <malloc+0x4a>
			return NULL;
  80185b:	b8 00 00 00 00       	mov    $0x0,%eax
  801860:	e9 3c 02 00 00       	jmp    801aa1 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801865:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80186c:	8b 55 08             	mov    0x8(%ebp),%edx
  80186f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801872:	01 d0                	add    %edx,%eax
  801874:	48                   	dec    %eax
  801875:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801878:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80187b:	ba 00 00 00 00       	mov    $0x0,%edx
  801880:	f7 75 d4             	divl   -0x2c(%ebp)
  801883:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801886:	29 d0                	sub    %edx,%eax
  801888:	c1 e8 0c             	shr    $0xc,%eax
  80188b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  80188e:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801895:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801898:	01 c0                	add    %eax,%eax
  80189a:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  80189d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8018a0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018aa:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  8018b1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8018b8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018bf:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8018c6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8018cd:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  8018d4:	eb 64                	jmp    80193a <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8018d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018d9:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8018de:	01 c0                	add    %eax,%eax
  8018e0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018e7:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8018ec:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  8018ef:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8018f2:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8018f5:	75 0e                	jne    801905 <malloc+0xea>
			{
				exLink = cur;
  8018f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018fa:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  8018fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801900:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801903:	eb 3b                	jmp    801940 <malloc+0x125>
			}
			if (len > wLen)
  801905:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801908:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80190b:	76 12                	jbe    80191f <malloc+0x104>
			{
				wLen = len;
  80190d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801910:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801913:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801916:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801919:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80191c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  80191f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801922:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801925:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801928:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80192d:	01 c0                	add    %eax,%eax
  80192f:	40                   	inc    %eax
  801930:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801937:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  80193a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80193e:	75 96                	jne    8018d6 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801940:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801944:	74 4f                	je     801995 <malloc+0x17a>
		{
			idx = exLink - 1;
  801946:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801949:	48                   	dec    %eax
  80194a:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  80194d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801951:	75 1c                	jne    80196f <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801953:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801956:	01 c0                	add    %eax,%eax
  801958:	40                   	inc    %eax
  801959:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801960:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801963:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80196a:	e9 e2 00 00 00       	jmp    801a51 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  80196f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801972:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801977:	01 c0                	add    %eax,%eax
  801979:	8d 50 01             	lea    0x1(%eax),%edx
  80197c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80197f:	01 c0                	add    %eax,%eax
  801981:	40                   	inc    %eax
  801982:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801989:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801990:	e9 bc 00 00 00       	jmp    801a51 <malloc+0x236>
		}
		else if (wLen > need)
  801995:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801998:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80199b:	76 77                	jbe    801a14 <malloc+0x1f9>
		{
			idx = wLink - 1;
  80199d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8019a0:	48                   	dec    %eax
  8019a1:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  8019a4:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8019a7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019aa:	01 d0                	add    %edx,%eax
  8019ac:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  8019af:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8019b2:	01 c0                	add    %eax,%eax
  8019b4:	89 c2                	mov    %eax,%edx
  8019b6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019b9:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8019bc:	0d 00 00 00 30       	or     $0x30000000,%eax
  8019c1:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8019c8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8019cb:	01 c0                	add    %eax,%eax
  8019cd:	8d 50 01             	lea    0x1(%eax),%edx
  8019d0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019d3:	01 c0                	add    %eax,%eax
  8019d5:	40                   	inc    %eax
  8019d6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019dd:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  8019e4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8019e8:	75 12                	jne    8019fc <malloc+0x1e1>
				__uhm[head] = r + 1;
  8019ea:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8019ed:	8d 50 01             	lea    0x1(%eax),%edx
  8019f0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8019f3:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8019fa:	eb 55                	jmp    801a51 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  8019fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019ff:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801a04:	01 c0                	add    %eax,%eax
  801a06:	40                   	inc    %eax
  801a07:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801a0a:	42                   	inc    %edx
  801a0b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801a12:	eb 3d                	jmp    801a51 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801a14:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a1a:	a1 20 41 80 00       	mov    0x804120,%eax
  801a1f:	29 c2                	sub    %eax,%edx
  801a21:	89 d0                	mov    %edx,%eax
  801a23:	c1 e8 0c             	shr    $0xc,%eax
  801a26:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801a29:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a2c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a2f:	01 d0                	add    %edx,%eax
  801a31:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801a34:	76 07                	jbe    801a3d <malloc+0x222>
				return NULL;
  801a36:	b8 00 00 00 00       	mov    $0x0,%eax
  801a3b:	eb 64                	jmp    801aa1 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  801a3d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a40:	c1 e0 0c             	shl    $0xc,%eax
  801a43:	89 c2                	mov    %eax,%edx
  801a45:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a4a:	01 d0                	add    %edx,%eax
  801a4c:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801a51:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a54:	01 c0                	add    %eax,%eax
  801a56:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801a59:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801a5f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801a66:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a69:	01 c0                	add    %eax,%eax
  801a6b:	40                   	inc    %eax
  801a6c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a73:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801a77:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a7a:	c1 e0 0c             	shl    $0xc,%eax
  801a7d:	89 c2                	mov    %eax,%edx
  801a7f:	a1 20 41 80 00       	mov    0x804120,%eax
  801a84:	01 d0                	add    %edx,%eax
  801a86:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  801a89:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a8c:	c1 e0 0c             	shl    $0xc,%eax
  801a8f:	83 ec 08             	sub    $0x8,%esp
  801a92:	50                   	push   %eax
  801a93:	ff 75 b8             	pushl  -0x48(%ebp)
  801a96:	e8 bc 08 00 00       	call   802357 <sys_allocate_user_mem>
  801a9b:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  801a9e:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  801aa1:	c9                   	leave  
  801aa2:	c3                   	ret    

00801aa3 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801aa3:	55                   	push   %ebp
  801aa4:	89 e5                	mov    %esp,%ebp
  801aa6:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801aa9:	8b 45 08             	mov    0x8(%ebp),%eax
  801aac:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  801aaf:	a1 20 41 80 00       	mov    0x804120,%eax
  801ab4:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801ab7:	72 0a                	jb     801ac3 <free+0x20>
  801ab9:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801abe:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801ac1:	72 17                	jb     801ada <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801ac3:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ac6:	68 f8 35 80 00       	push   $0x8035f8
  801acb:	68 a8 00 00 00       	push   $0xa8
  801ad0:	68 8b 35 80 00       	push   $0x80358b
  801ad5:	e8 ea e9 ff ff       	call   8004c4 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801ada:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801add:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801ae0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ae3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801ae8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801aeb:	a1 20 41 80 00       	mov    0x804120,%eax
  801af0:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801af3:	29 c2                	sub    %eax,%edx
  801af5:	89 d0                	mov    %edx,%eax
  801af7:	c1 e8 0c             	shr    $0xc,%eax
  801afa:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801afd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b00:	01 c0                	add    %eax,%eax
  801b02:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b09:	c1 e8 1c             	shr    $0x1c,%eax
  801b0c:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  801b0f:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801b13:	75 1b                	jne    801b30 <free+0x8d>
  801b15:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b18:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801b1b:	74 13                	je     801b30 <free+0x8d>
		{
			free_block(virtual_address);
  801b1d:	83 ec 0c             	sub    $0xc,%esp
  801b20:	ff 75 08             	pushl  0x8(%ebp)
  801b23:	e8 d5 0b 00 00       	call   8026fd <free_block>
  801b28:	83 c4 10             	add    $0x10,%esp
			return;
  801b2b:	e9 58 02 00 00       	jmp    801d88 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801b30:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801b34:	75 08                	jne    801b3e <free+0x9b>
  801b36:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b39:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801b3c:	74 17                	je     801b55 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801b3e:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b41:	68 f8 35 80 00       	push   $0x8035f8
  801b46:	68 b4 00 00 00       	push   $0xb4
  801b4b:	68 8b 35 80 00       	push   $0x80358b
  801b50:	e8 6f e9 ff ff       	call   8004c4 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801b55:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b58:	01 c0                	add    %eax,%eax
  801b5a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b61:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801b66:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  801b69:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801b6c:	c1 e0 0c             	shl    $0xc,%eax
  801b6f:	83 ec 08             	sub    $0x8,%esp
  801b72:	50                   	push   %eax
  801b73:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b76:	e8 c0 07 00 00       	call   80233b <sys_free_user_mem>
  801b7b:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801b7e:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801b85:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b88:	01 c0                	add    %eax,%eax
  801b8a:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801b8d:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801b93:	a1 20 41 80 00       	mov    0x804120,%eax
  801b98:	29 c2                	sub    %eax,%edx
  801b9a:	89 d0                	mov    %edx,%eax
  801b9c:	c1 e8 0c             	shr    $0xc,%eax
  801b9f:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801ba2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801ba9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801bb0:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801bb3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bba:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801bbd:	eb 21                	jmp    801be0 <free+0x13d>
		{
			pp = prv;
  801bbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bc2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801bc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bc8:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801bcb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bce:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801bd3:	01 c0                	add    %eax,%eax
  801bd5:	40                   	inc    %eax
  801bd6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bdd:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801be0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801be4:	74 09                	je     801bef <free+0x14c>
  801be6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801be9:	48                   	dec    %eax
  801bea:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801bed:	72 d0                	jb     801bbf <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801bef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801bf2:	01 c0                	add    %eax,%eax
  801bf4:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bfb:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801bff:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801c02:	01 c0                	add    %eax,%eax
  801c04:	40                   	inc    %eax
  801c05:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c0c:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801c10:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801c13:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c16:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c19:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801c1c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c1f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c25:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801c28:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c2c:	74 6b                	je     801c99 <free+0x1f6>
  801c2e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c31:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801c34:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801c37:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c3a:	01 d0                	add    %edx,%eax
  801c3c:	39 c1                	cmp    %eax,%ecx
  801c3e:	75 59                	jne    801c99 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801c40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c43:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c48:	01 c0                	add    %eax,%eax
  801c4a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c51:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801c56:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801c59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c5c:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c61:	01 c0                	add    %eax,%eax
  801c63:	40                   	inc    %eax
  801c64:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c6b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801c6e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c71:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c76:	01 c0                	add    %eax,%eax
  801c78:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c7f:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801c83:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c86:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c8b:	01 c0                	add    %eax,%eax
  801c8d:	40                   	inc    %eax
  801c8e:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c95:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  801c99:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c9d:	74 44                	je     801ce3 <free+0x240>
  801c9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ca2:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ca7:	01 c0                	add    %eax,%eax
  801ca9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cb0:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801cb5:	89 c2                	mov    %eax,%edx
  801cb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cba:	01 d0                	add    %edx,%eax
  801cbc:	48                   	dec    %eax
  801cbd:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801cc0:	75 21                	jne    801ce3 <free+0x240>
		{
			start = prv - 1;
  801cc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cc5:	48                   	dec    %eax
  801cc6:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  801cc9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ccc:	01 c0                	add    %eax,%eax
  801cce:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cd5:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801cda:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  801cdd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce0:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  801ce3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ce6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ce9:	01 d0                	add    %edx,%eax
  801ceb:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  801cee:	75 3e                	jne    801d2e <free+0x28b>
		{
			__uhm[2 * start] = 0;
  801cf0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cf3:	01 c0                	add    %eax,%eax
  801cf5:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801cfc:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801d00:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d03:	01 c0                	add    %eax,%eax
  801d05:	40                   	inc    %eax
  801d06:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801d0d:	00 00 00 00 
			link = 0;
  801d11:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801d18:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d1b:	c1 e0 0c             	shl    $0xc,%eax
  801d1e:	89 c2                	mov    %eax,%edx
  801d20:	a1 20 41 80 00       	mov    0x804120,%eax
  801d25:	01 d0                	add    %edx,%eax
  801d27:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801d2c:	eb 2e                	jmp    801d5c <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801d2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d31:	01 c0                	add    %eax,%eax
  801d33:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d36:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801d3c:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801d43:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d46:	01 c0                	add    %eax,%eax
  801d48:	8d 50 01             	lea    0x1(%eax),%edx
  801d4b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d4e:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801d55:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d58:	40                   	inc    %eax
  801d59:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801d5c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801d60:	75 0f                	jne    801d71 <free+0x2ce>
			__uhm[head] = link;
  801d62:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d65:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801d68:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801d6f:	eb 17                	jmp    801d88 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801d71:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d74:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801d79:	01 c0                	add    %eax,%eax
  801d7b:	8d 50 01             	lea    0x1(%eax),%edx
  801d7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d81:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801d88:	c9                   	leave  
  801d89:	c3                   	ret    

00801d8a <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801d8a:	55                   	push   %ebp
  801d8b:	89 e5                	mov    %esp,%ebp
  801d8d:	83 ec 18             	sub    $0x18,%esp
  801d90:	8b 45 10             	mov    0x10(%ebp),%eax
  801d93:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d96:	e8 dc f8 ff ff       	call   801677 <uheap_init>
	if (size == 0) return NULL ;
  801d9b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d9f:	75 07                	jne    801da8 <smalloc+0x1e>
  801da1:	b8 00 00 00 00       	mov    $0x0,%eax
  801da6:	eb 17                	jmp    801dbf <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801da8:	83 ec 04             	sub    $0x4,%esp
  801dab:	68 1c 36 80 00       	push   $0x80361c
  801db0:	68 fa 00 00 00       	push   $0xfa
  801db5:	68 8b 35 80 00       	push   $0x80358b
  801dba:	e8 05 e7 ff ff       	call   8004c4 <_panic>
}
  801dbf:	c9                   	leave  
  801dc0:	c3                   	ret    

00801dc1 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801dc1:	55                   	push   %ebp
  801dc2:	89 e5                	mov    %esp,%ebp
  801dc4:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801dc7:	e8 ab f8 ff ff       	call   801677 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801dcc:	83 ec 04             	sub    $0x4,%esp
  801dcf:	68 44 36 80 00       	push   $0x803644
  801dd4:	68 0a 01 00 00       	push   $0x10a
  801dd9:	68 8b 35 80 00       	push   $0x80358b
  801dde:	e8 e1 e6 ff ff       	call   8004c4 <_panic>

00801de3 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801de3:	55                   	push   %ebp
  801de4:	89 e5                	mov    %esp,%ebp
  801de6:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801de9:	83 ec 04             	sub    $0x4,%esp
  801dec:	68 68 36 80 00       	push   $0x803668
  801df1:	68 19 01 00 00       	push   $0x119
  801df6:	68 8b 35 80 00       	push   $0x80358b
  801dfb:	e8 c4 e6 ff ff       	call   8004c4 <_panic>

00801e00 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e00:	55                   	push   %ebp
  801e01:	89 e5                	mov    %esp,%ebp
  801e03:	57                   	push   %edi
  801e04:	56                   	push   %esi
  801e05:	53                   	push   %ebx
  801e06:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e09:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e0f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e12:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e15:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e18:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e1b:	cd 30                	int    $0x30
  801e1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e20:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e23:	83 c4 10             	add    $0x10,%esp
  801e26:	5b                   	pop    %ebx
  801e27:	5e                   	pop    %esi
  801e28:	5f                   	pop    %edi
  801e29:	5d                   	pop    %ebp
  801e2a:	c3                   	ret    

00801e2b <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e2b:	55                   	push   %ebp
  801e2c:	89 e5                	mov    %esp,%ebp
  801e2e:	83 ec 04             	sub    $0x4,%esp
  801e31:	8b 45 10             	mov    0x10(%ebp),%eax
  801e34:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e37:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e3a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e41:	6a 00                	push   $0x0
  801e43:	51                   	push   %ecx
  801e44:	52                   	push   %edx
  801e45:	ff 75 0c             	pushl  0xc(%ebp)
  801e48:	50                   	push   %eax
  801e49:	6a 00                	push   $0x0
  801e4b:	e8 b0 ff ff ff       	call   801e00 <syscall>
  801e50:	83 c4 18             	add    $0x18,%esp
}
  801e53:	90                   	nop
  801e54:	c9                   	leave  
  801e55:	c3                   	ret    

00801e56 <sys_cgetc>:

int
sys_cgetc(void)
{
  801e56:	55                   	push   %ebp
  801e57:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e59:	6a 00                	push   $0x0
  801e5b:	6a 00                	push   $0x0
  801e5d:	6a 00                	push   $0x0
  801e5f:	6a 00                	push   $0x0
  801e61:	6a 00                	push   $0x0
  801e63:	6a 02                	push   $0x2
  801e65:	e8 96 ff ff ff       	call   801e00 <syscall>
  801e6a:	83 c4 18             	add    $0x18,%esp
}
  801e6d:	c9                   	leave  
  801e6e:	c3                   	ret    

00801e6f <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e6f:	55                   	push   %ebp
  801e70:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e72:	6a 00                	push   $0x0
  801e74:	6a 00                	push   $0x0
  801e76:	6a 00                	push   $0x0
  801e78:	6a 00                	push   $0x0
  801e7a:	6a 00                	push   $0x0
  801e7c:	6a 03                	push   $0x3
  801e7e:	e8 7d ff ff ff       	call   801e00 <syscall>
  801e83:	83 c4 18             	add    $0x18,%esp
}
  801e86:	90                   	nop
  801e87:	c9                   	leave  
  801e88:	c3                   	ret    

00801e89 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e89:	55                   	push   %ebp
  801e8a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e8c:	6a 00                	push   $0x0
  801e8e:	6a 00                	push   $0x0
  801e90:	6a 00                	push   $0x0
  801e92:	6a 00                	push   $0x0
  801e94:	6a 00                	push   $0x0
  801e96:	6a 04                	push   $0x4
  801e98:	e8 63 ff ff ff       	call   801e00 <syscall>
  801e9d:	83 c4 18             	add    $0x18,%esp
}
  801ea0:	90                   	nop
  801ea1:	c9                   	leave  
  801ea2:	c3                   	ret    

00801ea3 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ea3:	55                   	push   %ebp
  801ea4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801ea6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	6a 00                	push   $0x0
  801eb2:	52                   	push   %edx
  801eb3:	50                   	push   %eax
  801eb4:	6a 08                	push   $0x8
  801eb6:	e8 45 ff ff ff       	call   801e00 <syscall>
  801ebb:	83 c4 18             	add    $0x18,%esp
}
  801ebe:	c9                   	leave  
  801ebf:	c3                   	ret    

00801ec0 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801ec0:	55                   	push   %ebp
  801ec1:	89 e5                	mov    %esp,%ebp
  801ec3:	56                   	push   %esi
  801ec4:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801ec5:	8b 75 18             	mov    0x18(%ebp),%esi
  801ec8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ecb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ece:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed4:	56                   	push   %esi
  801ed5:	53                   	push   %ebx
  801ed6:	51                   	push   %ecx
  801ed7:	52                   	push   %edx
  801ed8:	50                   	push   %eax
  801ed9:	6a 09                	push   $0x9
  801edb:	e8 20 ff ff ff       	call   801e00 <syscall>
  801ee0:	83 c4 18             	add    $0x18,%esp
}
  801ee3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ee6:	5b                   	pop    %ebx
  801ee7:	5e                   	pop    %esi
  801ee8:	5d                   	pop    %ebp
  801ee9:	c3                   	ret    

00801eea <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801eea:	55                   	push   %ebp
  801eeb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 00                	push   $0x0
  801ef3:	6a 00                	push   $0x0
  801ef5:	ff 75 08             	pushl  0x8(%ebp)
  801ef8:	6a 0a                	push   $0xa
  801efa:	e8 01 ff ff ff       	call   801e00 <syscall>
  801eff:	83 c4 18             	add    $0x18,%esp
}
  801f02:	c9                   	leave  
  801f03:	c3                   	ret    

00801f04 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f04:	55                   	push   %ebp
  801f05:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	ff 75 0c             	pushl  0xc(%ebp)
  801f10:	ff 75 08             	pushl  0x8(%ebp)
  801f13:	6a 0b                	push   $0xb
  801f15:	e8 e6 fe ff ff       	call   801e00 <syscall>
  801f1a:	83 c4 18             	add    $0x18,%esp
}
  801f1d:	c9                   	leave  
  801f1e:	c3                   	ret    

00801f1f <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f1f:	55                   	push   %ebp
  801f20:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	6a 0c                	push   $0xc
  801f2e:	e8 cd fe ff ff       	call   801e00 <syscall>
  801f33:	83 c4 18             	add    $0x18,%esp
}
  801f36:	c9                   	leave  
  801f37:	c3                   	ret    

00801f38 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f38:	55                   	push   %ebp
  801f39:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 0d                	push   $0xd
  801f47:	e8 b4 fe ff ff       	call   801e00 <syscall>
  801f4c:	83 c4 18             	add    $0x18,%esp
}
  801f4f:	c9                   	leave  
  801f50:	c3                   	ret    

00801f51 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f51:	55                   	push   %ebp
  801f52:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f54:	6a 00                	push   $0x0
  801f56:	6a 00                	push   $0x0
  801f58:	6a 00                	push   $0x0
  801f5a:	6a 00                	push   $0x0
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 0e                	push   $0xe
  801f60:	e8 9b fe ff ff       	call   801e00 <syscall>
  801f65:	83 c4 18             	add    $0x18,%esp
}
  801f68:	c9                   	leave  
  801f69:	c3                   	ret    

00801f6a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f6a:	55                   	push   %ebp
  801f6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f6d:	6a 00                	push   $0x0
  801f6f:	6a 00                	push   $0x0
  801f71:	6a 00                	push   $0x0
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	6a 0f                	push   $0xf
  801f79:	e8 82 fe ff ff       	call   801e00 <syscall>
  801f7e:	83 c4 18             	add    $0x18,%esp
}
  801f81:	c9                   	leave  
  801f82:	c3                   	ret    

00801f83 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f83:	55                   	push   %ebp
  801f84:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f86:	6a 00                	push   $0x0
  801f88:	6a 00                	push   $0x0
  801f8a:	6a 00                	push   $0x0
  801f8c:	6a 00                	push   $0x0
  801f8e:	ff 75 08             	pushl  0x8(%ebp)
  801f91:	6a 10                	push   $0x10
  801f93:	e8 68 fe ff ff       	call   801e00 <syscall>
  801f98:	83 c4 18             	add    $0x18,%esp
}
  801f9b:	c9                   	leave  
  801f9c:	c3                   	ret    

00801f9d <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f9d:	55                   	push   %ebp
  801f9e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801fa0:	6a 00                	push   $0x0
  801fa2:	6a 00                	push   $0x0
  801fa4:	6a 00                	push   $0x0
  801fa6:	6a 00                	push   $0x0
  801fa8:	6a 00                	push   $0x0
  801faa:	6a 11                	push   $0x11
  801fac:	e8 4f fe ff ff       	call   801e00 <syscall>
  801fb1:	83 c4 18             	add    $0x18,%esp
}
  801fb4:	90                   	nop
  801fb5:	c9                   	leave  
  801fb6:	c3                   	ret    

00801fb7 <sys_cputc>:

void
sys_cputc(const char c)
{
  801fb7:	55                   	push   %ebp
  801fb8:	89 e5                	mov    %esp,%ebp
  801fba:	83 ec 04             	sub    $0x4,%esp
  801fbd:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801fc3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801fc7:	6a 00                	push   $0x0
  801fc9:	6a 00                	push   $0x0
  801fcb:	6a 00                	push   $0x0
  801fcd:	6a 00                	push   $0x0
  801fcf:	50                   	push   %eax
  801fd0:	6a 01                	push   $0x1
  801fd2:	e8 29 fe ff ff       	call   801e00 <syscall>
  801fd7:	83 c4 18             	add    $0x18,%esp
}
  801fda:	90                   	nop
  801fdb:	c9                   	leave  
  801fdc:	c3                   	ret    

00801fdd <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801fdd:	55                   	push   %ebp
  801fde:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801fe0:	6a 00                	push   $0x0
  801fe2:	6a 00                	push   $0x0
  801fe4:	6a 00                	push   $0x0
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 00                	push   $0x0
  801fea:	6a 14                	push   $0x14
  801fec:	e8 0f fe ff ff       	call   801e00 <syscall>
  801ff1:	83 c4 18             	add    $0x18,%esp
}
  801ff4:	90                   	nop
  801ff5:	c9                   	leave  
  801ff6:	c3                   	ret    

00801ff7 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801ff7:	55                   	push   %ebp
  801ff8:	89 e5                	mov    %esp,%ebp
  801ffa:	83 ec 04             	sub    $0x4,%esp
  801ffd:	8b 45 10             	mov    0x10(%ebp),%eax
  802000:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802003:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802006:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80200a:	8b 45 08             	mov    0x8(%ebp),%eax
  80200d:	6a 00                	push   $0x0
  80200f:	51                   	push   %ecx
  802010:	52                   	push   %edx
  802011:	ff 75 0c             	pushl  0xc(%ebp)
  802014:	50                   	push   %eax
  802015:	6a 15                	push   $0x15
  802017:	e8 e4 fd ff ff       	call   801e00 <syscall>
  80201c:	83 c4 18             	add    $0x18,%esp
}
  80201f:	c9                   	leave  
  802020:	c3                   	ret    

00802021 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802021:	55                   	push   %ebp
  802022:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802024:	8b 55 10             	mov    0x10(%ebp),%edx
  802027:	8b 45 0c             	mov    0xc(%ebp),%eax
  80202a:	6a 00                	push   $0x0
  80202c:	6a 00                	push   $0x0
  80202e:	52                   	push   %edx
  80202f:	50                   	push   %eax
  802030:	ff 75 08             	pushl  0x8(%ebp)
  802033:	6a 16                	push   $0x16
  802035:	e8 c6 fd ff ff       	call   801e00 <syscall>
  80203a:	83 c4 18             	add    $0x18,%esp
}
  80203d:	c9                   	leave  
  80203e:	c3                   	ret    

0080203f <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80203f:	55                   	push   %ebp
  802040:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802042:	8b 55 0c             	mov    0xc(%ebp),%edx
  802045:	8b 45 08             	mov    0x8(%ebp),%eax
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	6a 00                	push   $0x0
  80204e:	52                   	push   %edx
  80204f:	50                   	push   %eax
  802050:	6a 17                	push   $0x17
  802052:	e8 a9 fd ff ff       	call   801e00 <syscall>
  802057:	83 c4 18             	add    $0x18,%esp
}
  80205a:	c9                   	leave  
  80205b:	c3                   	ret    

0080205c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80205c:	55                   	push   %ebp
  80205d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80205f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802062:	8b 45 08             	mov    0x8(%ebp),%eax
  802065:	6a 00                	push   $0x0
  802067:	6a 00                	push   $0x0
  802069:	6a 00                	push   $0x0
  80206b:	52                   	push   %edx
  80206c:	50                   	push   %eax
  80206d:	6a 18                	push   $0x18
  80206f:	e8 8c fd ff ff       	call   801e00 <syscall>
  802074:	83 c4 18             	add    $0x18,%esp
}
  802077:	c9                   	leave  
  802078:	c3                   	ret    

00802079 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802079:	55                   	push   %ebp
  80207a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80207c:	8b 45 08             	mov    0x8(%ebp),%eax
  80207f:	6a 00                	push   $0x0
  802081:	ff 75 14             	pushl  0x14(%ebp)
  802084:	ff 75 10             	pushl  0x10(%ebp)
  802087:	ff 75 0c             	pushl  0xc(%ebp)
  80208a:	50                   	push   %eax
  80208b:	6a 19                	push   $0x19
  80208d:	e8 6e fd ff ff       	call   801e00 <syscall>
  802092:	83 c4 18             	add    $0x18,%esp
}
  802095:	c9                   	leave  
  802096:	c3                   	ret    

00802097 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802097:	55                   	push   %ebp
  802098:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80209a:	8b 45 08             	mov    0x8(%ebp),%eax
  80209d:	6a 00                	push   $0x0
  80209f:	6a 00                	push   $0x0
  8020a1:	6a 00                	push   $0x0
  8020a3:	6a 00                	push   $0x0
  8020a5:	50                   	push   %eax
  8020a6:	6a 1a                	push   $0x1a
  8020a8:	e8 53 fd ff ff       	call   801e00 <syscall>
  8020ad:	83 c4 18             	add    $0x18,%esp
}
  8020b0:	90                   	nop
  8020b1:	c9                   	leave  
  8020b2:	c3                   	ret    

008020b3 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8020b3:	55                   	push   %ebp
  8020b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8020b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 00                	push   $0x0
  8020bd:	6a 00                	push   $0x0
  8020bf:	6a 00                	push   $0x0
  8020c1:	50                   	push   %eax
  8020c2:	6a 1b                	push   $0x1b
  8020c4:	e8 37 fd ff ff       	call   801e00 <syscall>
  8020c9:	83 c4 18             	add    $0x18,%esp
}
  8020cc:	c9                   	leave  
  8020cd:	c3                   	ret    

008020ce <sys_getenvid>:

int32 sys_getenvid(void)
{
  8020ce:	55                   	push   %ebp
  8020cf:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	6a 00                	push   $0x0
  8020d9:	6a 00                	push   $0x0
  8020db:	6a 05                	push   $0x5
  8020dd:	e8 1e fd ff ff       	call   801e00 <syscall>
  8020e2:	83 c4 18             	add    $0x18,%esp
}
  8020e5:	c9                   	leave  
  8020e6:	c3                   	ret    

008020e7 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8020e7:	55                   	push   %ebp
  8020e8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 00                	push   $0x0
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 06                	push   $0x6
  8020f6:	e8 05 fd ff ff       	call   801e00 <syscall>
  8020fb:	83 c4 18             	add    $0x18,%esp
}
  8020fe:	c9                   	leave  
  8020ff:	c3                   	ret    

00802100 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802100:	55                   	push   %ebp
  802101:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802103:	6a 00                	push   $0x0
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	6a 00                	push   $0x0
  80210b:	6a 00                	push   $0x0
  80210d:	6a 07                	push   $0x7
  80210f:	e8 ec fc ff ff       	call   801e00 <syscall>
  802114:	83 c4 18             	add    $0x18,%esp
}
  802117:	c9                   	leave  
  802118:	c3                   	ret    

00802119 <sys_exit_env>:


void sys_exit_env(void)
{
  802119:	55                   	push   %ebp
  80211a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80211c:	6a 00                	push   $0x0
  80211e:	6a 00                	push   $0x0
  802120:	6a 00                	push   $0x0
  802122:	6a 00                	push   $0x0
  802124:	6a 00                	push   $0x0
  802126:	6a 1c                	push   $0x1c
  802128:	e8 d3 fc ff ff       	call   801e00 <syscall>
  80212d:	83 c4 18             	add    $0x18,%esp
}
  802130:	90                   	nop
  802131:	c9                   	leave  
  802132:	c3                   	ret    

00802133 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802133:	55                   	push   %ebp
  802134:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802136:	6a 00                	push   $0x0
  802138:	6a 00                	push   $0x0
  80213a:	ff 75 10             	pushl  0x10(%ebp)
  80213d:	ff 75 0c             	pushl  0xc(%ebp)
  802140:	ff 75 08             	pushl  0x8(%ebp)
  802143:	6a 13                	push   $0x13
  802145:	e8 b6 fc ff ff       	call   801e00 <syscall>
  80214a:	83 c4 18             	add    $0x18,%esp
	return ;
  80214d:	90                   	nop
}
  80214e:	c9                   	leave  
  80214f:	c3                   	ret    

00802150 <sys_rcr2>:
uint32 sys_rcr2()
{
  802150:	55                   	push   %ebp
  802151:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802153:	6a 00                	push   $0x0
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	6a 00                	push   $0x0
  80215b:	6a 00                	push   $0x0
  80215d:	6a 1e                	push   $0x1e
  80215f:	e8 9c fc ff ff       	call   801e00 <syscall>
  802164:	83 c4 18             	add    $0x18,%esp
}
  802167:	c9                   	leave  
  802168:	c3                   	ret    

00802169 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802169:	55                   	push   %ebp
  80216a:	89 e5                	mov    %esp,%ebp
  80216c:	83 ec 04             	sub    $0x4,%esp
  80216f:	8b 45 08             	mov    0x8(%ebp),%eax
  802172:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802175:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802179:	6a 00                	push   $0x0
  80217b:	6a 00                	push   $0x0
  80217d:	6a 00                	push   $0x0
  80217f:	6a 00                	push   $0x0
  802181:	50                   	push   %eax
  802182:	6a 1f                	push   $0x1f
  802184:	e8 77 fc ff ff       	call   801e00 <syscall>
  802189:	83 c4 18             	add    $0x18,%esp
	return ;
  80218c:	90                   	nop
}
  80218d:	c9                   	leave  
  80218e:	c3                   	ret    

0080218f <rsttst>:
void rsttst()
{
  80218f:	55                   	push   %ebp
  802190:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	6a 00                	push   $0x0
  802198:	6a 00                	push   $0x0
  80219a:	6a 00                	push   $0x0
  80219c:	6a 21                	push   $0x21
  80219e:	e8 5d fc ff ff       	call   801e00 <syscall>
  8021a3:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a6:	90                   	nop
}
  8021a7:	c9                   	leave  
  8021a8:	c3                   	ret    

008021a9 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021a9:	55                   	push   %ebp
  8021aa:	89 e5                	mov    %esp,%ebp
  8021ac:	83 ec 04             	sub    $0x4,%esp
  8021af:	8b 45 14             	mov    0x14(%ebp),%eax
  8021b2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8021b5:	8b 55 18             	mov    0x18(%ebp),%edx
  8021b8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8021bc:	52                   	push   %edx
  8021bd:	50                   	push   %eax
  8021be:	ff 75 10             	pushl  0x10(%ebp)
  8021c1:	ff 75 0c             	pushl  0xc(%ebp)
  8021c4:	ff 75 08             	pushl  0x8(%ebp)
  8021c7:	6a 20                	push   $0x20
  8021c9:	e8 32 fc ff ff       	call   801e00 <syscall>
  8021ce:	83 c4 18             	add    $0x18,%esp
	return ;
  8021d1:	90                   	nop
}
  8021d2:	c9                   	leave  
  8021d3:	c3                   	ret    

008021d4 <chktst>:
void chktst(uint32 n)
{
  8021d4:	55                   	push   %ebp
  8021d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8021d7:	6a 00                	push   $0x0
  8021d9:	6a 00                	push   $0x0
  8021db:	6a 00                	push   $0x0
  8021dd:	6a 00                	push   $0x0
  8021df:	ff 75 08             	pushl  0x8(%ebp)
  8021e2:	6a 22                	push   $0x22
  8021e4:	e8 17 fc ff ff       	call   801e00 <syscall>
  8021e9:	83 c4 18             	add    $0x18,%esp
	return ;
  8021ec:	90                   	nop
}
  8021ed:	c9                   	leave  
  8021ee:	c3                   	ret    

008021ef <inctst>:

void inctst()
{
  8021ef:	55                   	push   %ebp
  8021f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8021f2:	6a 00                	push   $0x0
  8021f4:	6a 00                	push   $0x0
  8021f6:	6a 00                	push   $0x0
  8021f8:	6a 00                	push   $0x0
  8021fa:	6a 00                	push   $0x0
  8021fc:	6a 23                	push   $0x23
  8021fe:	e8 fd fb ff ff       	call   801e00 <syscall>
  802203:	83 c4 18             	add    $0x18,%esp
	return ;
  802206:	90                   	nop
}
  802207:	c9                   	leave  
  802208:	c3                   	ret    

00802209 <gettst>:
uint32 gettst()
{
  802209:	55                   	push   %ebp
  80220a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80220c:	6a 00                	push   $0x0
  80220e:	6a 00                	push   $0x0
  802210:	6a 00                	push   $0x0
  802212:	6a 00                	push   $0x0
  802214:	6a 00                	push   $0x0
  802216:	6a 24                	push   $0x24
  802218:	e8 e3 fb ff ff       	call   801e00 <syscall>
  80221d:	83 c4 18             	add    $0x18,%esp
}
  802220:	c9                   	leave  
  802221:	c3                   	ret    

00802222 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802222:	55                   	push   %ebp
  802223:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802225:	6a 00                	push   $0x0
  802227:	6a 00                	push   $0x0
  802229:	6a 00                	push   $0x0
  80222b:	6a 00                	push   $0x0
  80222d:	6a 00                	push   $0x0
  80222f:	6a 25                	push   $0x25
  802231:	e8 ca fb ff ff       	call   801e00 <syscall>
  802236:	83 c4 18             	add    $0x18,%esp
  802239:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  80223e:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802243:	c9                   	leave  
  802244:	c3                   	ret    

00802245 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802245:	55                   	push   %ebp
  802246:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802248:	8b 45 08             	mov    0x8(%ebp),%eax
  80224b:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802250:	6a 00                	push   $0x0
  802252:	6a 00                	push   $0x0
  802254:	6a 00                	push   $0x0
  802256:	6a 00                	push   $0x0
  802258:	ff 75 08             	pushl  0x8(%ebp)
  80225b:	6a 26                	push   $0x26
  80225d:	e8 9e fb ff ff       	call   801e00 <syscall>
  802262:	83 c4 18             	add    $0x18,%esp
	return ;
  802265:	90                   	nop
}
  802266:	c9                   	leave  
  802267:	c3                   	ret    

00802268 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802268:	55                   	push   %ebp
  802269:	89 e5                	mov    %esp,%ebp
  80226b:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80226c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80226f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802272:	8b 55 0c             	mov    0xc(%ebp),%edx
  802275:	8b 45 08             	mov    0x8(%ebp),%eax
  802278:	6a 00                	push   $0x0
  80227a:	53                   	push   %ebx
  80227b:	51                   	push   %ecx
  80227c:	52                   	push   %edx
  80227d:	50                   	push   %eax
  80227e:	6a 27                	push   $0x27
  802280:	e8 7b fb ff ff       	call   801e00 <syscall>
  802285:	83 c4 18             	add    $0x18,%esp
}
  802288:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80228b:	c9                   	leave  
  80228c:	c3                   	ret    

0080228d <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80228d:	55                   	push   %ebp
  80228e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802290:	8b 55 0c             	mov    0xc(%ebp),%edx
  802293:	8b 45 08             	mov    0x8(%ebp),%eax
  802296:	6a 00                	push   $0x0
  802298:	6a 00                	push   $0x0
  80229a:	6a 00                	push   $0x0
  80229c:	52                   	push   %edx
  80229d:	50                   	push   %eax
  80229e:	6a 28                	push   $0x28
  8022a0:	e8 5b fb ff ff       	call   801e00 <syscall>
  8022a5:	83 c4 18             	add    $0x18,%esp
}
  8022a8:	c9                   	leave  
  8022a9:	c3                   	ret    

008022aa <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022aa:	55                   	push   %ebp
  8022ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8022ad:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b6:	6a 00                	push   $0x0
  8022b8:	51                   	push   %ecx
  8022b9:	ff 75 10             	pushl  0x10(%ebp)
  8022bc:	52                   	push   %edx
  8022bd:	50                   	push   %eax
  8022be:	6a 29                	push   $0x29
  8022c0:	e8 3b fb ff ff       	call   801e00 <syscall>
  8022c5:	83 c4 18             	add    $0x18,%esp
}
  8022c8:	c9                   	leave  
  8022c9:	c3                   	ret    

008022ca <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022ca:	55                   	push   %ebp
  8022cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8022cd:	6a 00                	push   $0x0
  8022cf:	6a 00                	push   $0x0
  8022d1:	ff 75 10             	pushl  0x10(%ebp)
  8022d4:	ff 75 0c             	pushl  0xc(%ebp)
  8022d7:	ff 75 08             	pushl  0x8(%ebp)
  8022da:	6a 12                	push   $0x12
  8022dc:	e8 1f fb ff ff       	call   801e00 <syscall>
  8022e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8022e4:	90                   	nop
}
  8022e5:	c9                   	leave  
  8022e6:	c3                   	ret    

008022e7 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8022e7:	55                   	push   %ebp
  8022e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8022ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f0:	6a 00                	push   $0x0
  8022f2:	6a 00                	push   $0x0
  8022f4:	6a 00                	push   $0x0
  8022f6:	52                   	push   %edx
  8022f7:	50                   	push   %eax
  8022f8:	6a 2a                	push   $0x2a
  8022fa:	e8 01 fb ff ff       	call   801e00 <syscall>
  8022ff:	83 c4 18             	add    $0x18,%esp
	return;
  802302:	90                   	nop
}
  802303:	c9                   	leave  
  802304:	c3                   	ret    

00802305 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802305:	55                   	push   %ebp
  802306:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802308:	6a 00                	push   $0x0
  80230a:	6a 00                	push   $0x0
  80230c:	6a 00                	push   $0x0
  80230e:	6a 00                	push   $0x0
  802310:	6a 00                	push   $0x0
  802312:	6a 2b                	push   $0x2b
  802314:	e8 e7 fa ff ff       	call   801e00 <syscall>
  802319:	83 c4 18             	add    $0x18,%esp
}
  80231c:	c9                   	leave  
  80231d:	c3                   	ret    

0080231e <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80231e:	55                   	push   %ebp
  80231f:	89 e5                	mov    %esp,%ebp
  802321:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802324:	83 ec 04             	sub    $0x4,%esp
  802327:	68 8c 36 80 00       	push   $0x80368c
  80232c:	68 0a 01 00 00       	push   $0x10a
  802331:	68 9c 36 80 00       	push   $0x80369c
  802336:	e8 89 e1 ff ff       	call   8004c4 <_panic>

0080233b <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80233b:	55                   	push   %ebp
  80233c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80233e:	6a 00                	push   $0x0
  802340:	6a 00                	push   $0x0
  802342:	6a 00                	push   $0x0
  802344:	ff 75 0c             	pushl  0xc(%ebp)
  802347:	ff 75 08             	pushl  0x8(%ebp)
  80234a:	6a 33                	push   $0x33
  80234c:	e8 af fa ff ff       	call   801e00 <syscall>
  802351:	83 c4 18             	add    $0x18,%esp
	return;
  802354:	90                   	nop
}
  802355:	c9                   	leave  
  802356:	c3                   	ret    

00802357 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802357:	55                   	push   %ebp
  802358:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80235a:	6a 00                	push   $0x0
  80235c:	6a 00                	push   $0x0
  80235e:	6a 00                	push   $0x0
  802360:	ff 75 0c             	pushl  0xc(%ebp)
  802363:	ff 75 08             	pushl  0x8(%ebp)
  802366:	6a 34                	push   $0x34
  802368:	e8 93 fa ff ff       	call   801e00 <syscall>
  80236d:	83 c4 18             	add    $0x18,%esp
	return ;
  802370:	90                   	nop
}
  802371:	c9                   	leave  
  802372:	c3                   	ret    

00802373 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802373:	55                   	push   %ebp
  802374:	89 e5                	mov    %esp,%ebp
  802376:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802379:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802380:	eb 36                	jmp    8023b8 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802382:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802385:	c1 e0 04             	shl    $0x4,%eax
  802388:	05 60 40 80 00       	add    $0x804060,%eax
  80238d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802393:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802396:	c1 e0 04             	shl    $0x4,%eax
  802399:	05 64 40 80 00       	add    $0x804064,%eax
  80239e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023a7:	c1 e0 04             	shl    $0x4,%eax
  8023aa:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023af:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023b5:	ff 45 fc             	incl   -0x4(%ebp)
  8023b8:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8023bc:	7e c4                	jle    802382 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8023be:	90                   	nop
  8023bf:	c9                   	leave  
  8023c0:	c3                   	ret    

008023c1 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8023c1:	55                   	push   %ebp
  8023c2:	89 e5                	mov    %esp,%ebp
  8023c4:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023c7:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8023ce:	eb 24                	jmp    8023f4 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8023d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023d3:	c1 e0 04             	shl    $0x4,%eax
  8023d6:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023db:	8b 00                	mov    (%eax),%eax
  8023dd:	83 ec 04             	sub    $0x4,%esp
  8023e0:	50                   	push   %eax
  8023e1:	ff 75 f4             	pushl  -0xc(%ebp)
  8023e4:	68 ac 36 80 00       	push   $0x8036ac
  8023e9:	e8 a4 e3 ff ff       	call   800792 <cprintf>
  8023ee:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023f1:	ff 45 f4             	incl   -0xc(%ebp)
  8023f4:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023f8:	7e d6                	jle    8023d0 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8023fa:	90                   	nop
  8023fb:	c9                   	leave  
  8023fc:	c3                   	ret    

008023fd <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8023fd:	55                   	push   %ebp
  8023fe:	89 e5                	mov    %esp,%ebp
  802400:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802403:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802407:	75 07                	jne    802410 <get_block_size+0x13>
			return 0;
  802409:	b8 00 00 00 00       	mov    $0x0,%eax
  80240e:	eb 1c                	jmp    80242c <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802410:	8b 45 08             	mov    0x8(%ebp),%eax
  802413:	83 e8 0a             	sub    $0xa,%eax
  802416:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802419:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80241c:	8a 00                	mov    (%eax),%al
  80241e:	0f b6 c0             	movzbl %al,%eax
  802421:	ba 01 00 00 00       	mov    $0x1,%edx
  802426:	88 c1                	mov    %al,%cl
  802428:	d3 e2                	shl    %cl,%edx
  80242a:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80242c:	c9                   	leave  
  80242d:	c3                   	ret    

0080242e <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80242e:	55                   	push   %ebp
  80242f:	89 e5                	mov    %esp,%ebp
  802431:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802434:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802438:	75 0a                	jne    802444 <alloc_block+0x16>
			return NULL;
  80243a:	b8 00 00 00 00       	mov    $0x0,%eax
  80243f:	e9 b7 02 00 00       	jmp    8026fb <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802444:	8b 45 08             	mov    0x8(%ebp),%eax
  802447:	83 c0 0a             	add    $0xa,%eax
  80244a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  80244d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802454:	eb 03                	jmp    802459 <alloc_block+0x2b>
		{
			target_level++;
  802456:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802459:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80245c:	ba 01 00 00 00       	mov    $0x1,%edx
  802461:	88 c1                	mov    %al,%cl
  802463:	d3 e2                	shl    %cl,%edx
  802465:	89 d0                	mov    %edx,%eax
  802467:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80246a:	72 ea                	jb     802456 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80246c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802470:	7e 0a                	jle    80247c <alloc_block+0x4e>
			return NULL;
  802472:	b8 00 00 00 00       	mov    $0x0,%eax
  802477:	e9 7f 02 00 00       	jmp    8026fb <alloc_block+0x2cd>

		int current_level = target_level;
  80247c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80247f:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802482:	eb 03                	jmp    802487 <alloc_block+0x59>
		{
			current_level++;
  802484:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802487:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80248b:	7f 11                	jg     80249e <alloc_block+0x70>
  80248d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802490:	c1 e0 04             	shl    $0x4,%eax
  802493:	05 60 40 80 00       	add    $0x804060,%eax
  802498:	8b 00                	mov    (%eax),%eax
  80249a:	85 c0                	test   %eax,%eax
  80249c:	74 e6                	je     802484 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  80249e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8024a2:	0f 8e 94 00 00 00    	jle    80253c <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8024a8:	e8 09 f2 ff ff       	call   8016b6 <create_buddy_space>
  8024ad:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8024b0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8024b4:	75 0a                	jne    8024c0 <alloc_block+0x92>
				return NULL;
  8024b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8024bb:	e9 3b 02 00 00       	jmp    8026fb <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8024c0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024c3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8024c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024c9:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8024cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024cf:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8024d3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024d7:	75 14                	jne    8024ed <alloc_block+0xbf>
  8024d9:	83 ec 04             	sub    $0x4,%esp
  8024dc:	68 bc 36 80 00       	push   $0x8036bc
  8024e1:	6a 5b                	push   $0x5b
  8024e3:	68 df 36 80 00       	push   $0x8036df
  8024e8:	e8 d7 df ff ff       	call   8004c4 <_panic>
  8024ed:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024f6:	89 50 02             	mov    %edx,0x2(%eax)
  8024f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024fc:	8b 40 02             	mov    0x2(%eax),%eax
  8024ff:	85 c0                	test   %eax,%eax
  802501:	74 0d                	je     802510 <alloc_block+0xe2>
  802503:	a1 10 41 80 00       	mov    0x804110,%eax
  802508:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80250b:	89 50 06             	mov    %edx,0x6(%eax)
  80250e:	eb 08                	jmp    802518 <alloc_block+0xea>
  802510:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802513:	a3 14 41 80 00       	mov    %eax,0x804114
  802518:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80251b:	a3 10 41 80 00       	mov    %eax,0x804110
  802520:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802523:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80252a:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80252f:	40                   	inc    %eax
  802530:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802535:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  80253c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80253f:	c1 e0 04             	shl    $0x4,%eax
  802542:	05 60 40 80 00       	add    $0x804060,%eax
  802547:	8b 00                	mov    (%eax),%eax
  802549:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  80254c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802550:	75 14                	jne    802566 <alloc_block+0x138>
  802552:	83 ec 04             	sub    $0x4,%esp
  802555:	68 f7 36 80 00       	push   $0x8036f7
  80255a:	6a 60                	push   $0x60
  80255c:	68 df 36 80 00       	push   $0x8036df
  802561:	e8 5e df ff ff       	call   8004c4 <_panic>
  802566:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802569:	8b 40 02             	mov    0x2(%eax),%eax
  80256c:	85 c0                	test   %eax,%eax
  80256e:	74 11                	je     802581 <alloc_block+0x153>
  802570:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802573:	8b 40 02             	mov    0x2(%eax),%eax
  802576:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802579:	8b 52 06             	mov    0x6(%edx),%edx
  80257c:	89 50 06             	mov    %edx,0x6(%eax)
  80257f:	eb 14                	jmp    802595 <alloc_block+0x167>
  802581:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802584:	8b 40 06             	mov    0x6(%eax),%eax
  802587:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80258a:	c1 e2 04             	shl    $0x4,%edx
  80258d:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802593:	89 02                	mov    %eax,(%edx)
  802595:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802598:	8b 40 06             	mov    0x6(%eax),%eax
  80259b:	85 c0                	test   %eax,%eax
  80259d:	74 11                	je     8025b0 <alloc_block+0x182>
  80259f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025a2:	8b 40 06             	mov    0x6(%eax),%eax
  8025a5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8025a8:	8b 52 02             	mov    0x2(%edx),%edx
  8025ab:	89 50 02             	mov    %edx,0x2(%eax)
  8025ae:	eb 14                	jmp    8025c4 <alloc_block+0x196>
  8025b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025b3:	8b 40 02             	mov    0x2(%eax),%eax
  8025b6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8025b9:	c1 e2 04             	shl    $0x4,%edx
  8025bc:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025c2:	89 02                	mov    %eax,(%edx)
  8025c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025c7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025d1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025db:	c1 e0 04             	shl    $0x4,%eax
  8025de:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025e3:	8b 00                	mov    (%eax),%eax
  8025e5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025eb:	c1 e0 04             	shl    $0x4,%eax
  8025ee:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025f3:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  8025f5:	e9 de 00 00 00       	jmp    8026d8 <alloc_block+0x2aa>
		{
			current_level--;
  8025fa:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  8025fd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802600:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802603:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802606:	ba 01 00 00 00       	mov    $0x1,%edx
  80260b:	88 c1                	mov    %al,%cl
  80260d:	d3 e2                	shl    %cl,%edx
  80260f:	89 d0                	mov    %edx,%eax
  802611:	89 c2                	mov    %eax,%edx
  802613:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802616:	01 d0                	add    %edx,%eax
  802618:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80261b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80261e:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802621:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802624:	88 c2                	mov    %al,%dl
  802626:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802629:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  80262b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80262e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802632:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802635:	88 c2                	mov    %al,%dl
  802637:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80263a:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  80263c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80263f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802643:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802647:	75 14                	jne    80265d <alloc_block+0x22f>
  802649:	83 ec 04             	sub    $0x4,%esp
  80264c:	68 bc 36 80 00       	push   $0x8036bc
  802651:	6a 70                	push   $0x70
  802653:	68 df 36 80 00       	push   $0x8036df
  802658:	e8 67 de ff ff       	call   8004c4 <_panic>
  80265d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802660:	c1 e0 04             	shl    $0x4,%eax
  802663:	05 60 40 80 00       	add    $0x804060,%eax
  802668:	8b 10                	mov    (%eax),%edx
  80266a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80266d:	89 50 02             	mov    %edx,0x2(%eax)
  802670:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802673:	8b 40 02             	mov    0x2(%eax),%eax
  802676:	85 c0                	test   %eax,%eax
  802678:	74 15                	je     80268f <alloc_block+0x261>
  80267a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80267d:	c1 e0 04             	shl    $0x4,%eax
  802680:	05 60 40 80 00       	add    $0x804060,%eax
  802685:	8b 00                	mov    (%eax),%eax
  802687:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80268a:	89 50 06             	mov    %edx,0x6(%eax)
  80268d:	eb 11                	jmp    8026a0 <alloc_block+0x272>
  80268f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802692:	c1 e0 04             	shl    $0x4,%eax
  802695:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80269b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80269e:	89 02                	mov    %eax,(%edx)
  8026a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026a3:	c1 e0 04             	shl    $0x4,%eax
  8026a6:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026af:	89 02                	mov    %eax,(%edx)
  8026b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026b4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026be:	c1 e0 04             	shl    $0x4,%eax
  8026c1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026c6:	8b 00                	mov    (%eax),%eax
  8026c8:	8d 50 01             	lea    0x1(%eax),%edx
  8026cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ce:	c1 e0 04             	shl    $0x4,%eax
  8026d1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026d6:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8026d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026db:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8026de:	0f 8f 16 ff ff ff    	jg     8025fa <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  8026e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e7:	88 c2                	mov    %al,%dl
  8026e9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026ec:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  8026ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026f1:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  8026f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026f8:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  8026fb:	c9                   	leave  
  8026fc:	c3                   	ret    

008026fd <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8026fd:	55                   	push   %ebp
  8026fe:	89 e5                	mov    %esp,%ebp
  802700:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802703:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802707:	0f 84 6e 03 00 00    	je     802a7b <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80270d:	8b 45 08             	mov    0x8(%ebp),%eax
  802710:	83 e8 0a             	sub    $0xa,%eax
  802713:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802716:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802719:	8a 40 01             	mov    0x1(%eax),%al
  80271c:	84 c0                	test   %al,%al
  80271e:	0f 85 5a 03 00 00    	jne    802a7e <free_block+0x381>
			return;

		int current_level = block->level;
  802724:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802727:	8a 00                	mov    (%eax),%al
  802729:	0f b6 c0             	movzbl %al,%eax
  80272c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  80272f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802732:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802736:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802739:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  80273c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80273f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802742:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802745:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80274a:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  80274d:	e9 34 01 00 00       	jmp    802886 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802752:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802755:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802758:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  80275b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80275e:	ba 01 00 00 00       	mov    $0x1,%edx
  802763:	88 c1                	mov    %al,%cl
  802765:	d3 e2                	shl    %cl,%edx
  802767:	89 d0                	mov    %edx,%eax
  802769:	33 45 e0             	xor    -0x20(%ebp),%eax
  80276c:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80276f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802772:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802775:	01 d0                	add    %edx,%eax
  802777:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  80277a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80277d:	05 00 10 00 00       	add    $0x1000,%eax
  802782:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802785:	0f 86 07 01 00 00    	jbe    802892 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80278b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80278e:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802791:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802794:	8a 40 01             	mov    0x1(%eax),%al
  802797:	84 c0                	test   %al,%al
  802799:	0f 84 f4 00 00 00    	je     802893 <free_block+0x196>
  80279f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027a2:	8a 00                	mov    (%eax),%al
  8027a4:	0f b6 c0             	movzbl %al,%eax
  8027a7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8027aa:	0f 85 e3 00 00 00    	jne    802893 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8027b0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8027b4:	75 17                	jne    8027cd <free_block+0xd0>
  8027b6:	83 ec 04             	sub    $0x4,%esp
  8027b9:	68 f7 36 80 00       	push   $0x8036f7
  8027be:	68 9f 00 00 00       	push   $0x9f
  8027c3:	68 df 36 80 00       	push   $0x8036df
  8027c8:	e8 f7 dc ff ff       	call   8004c4 <_panic>
  8027cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027d0:	8b 40 02             	mov    0x2(%eax),%eax
  8027d3:	85 c0                	test   %eax,%eax
  8027d5:	74 11                	je     8027e8 <free_block+0xeb>
  8027d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027da:	8b 40 02             	mov    0x2(%eax),%eax
  8027dd:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8027e0:	8b 52 06             	mov    0x6(%edx),%edx
  8027e3:	89 50 06             	mov    %edx,0x6(%eax)
  8027e6:	eb 14                	jmp    8027fc <free_block+0xff>
  8027e8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027eb:	8b 40 06             	mov    0x6(%eax),%eax
  8027ee:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027f1:	c1 e2 04             	shl    $0x4,%edx
  8027f4:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8027fa:	89 02                	mov    %eax,(%edx)
  8027fc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027ff:	8b 40 06             	mov    0x6(%eax),%eax
  802802:	85 c0                	test   %eax,%eax
  802804:	74 11                	je     802817 <free_block+0x11a>
  802806:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802809:	8b 40 06             	mov    0x6(%eax),%eax
  80280c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80280f:	8b 52 02             	mov    0x2(%edx),%edx
  802812:	89 50 02             	mov    %edx,0x2(%eax)
  802815:	eb 14                	jmp    80282b <free_block+0x12e>
  802817:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80281a:	8b 40 02             	mov    0x2(%eax),%eax
  80281d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802820:	c1 e2 04             	shl    $0x4,%edx
  802823:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802829:	89 02                	mov    %eax,(%edx)
  80282b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80282e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802835:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802838:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80283f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802842:	c1 e0 04             	shl    $0x4,%eax
  802845:	05 6c 40 80 00       	add    $0x80406c,%eax
  80284a:	8b 00                	mov    (%eax),%eax
  80284c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80284f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802852:	c1 e0 04             	shl    $0x4,%eax
  802855:	05 6c 40 80 00       	add    $0x80406c,%eax
  80285a:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80285c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80285f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802862:	39 c2                	cmp    %eax,%edx
  802864:	73 06                	jae    80286c <free_block+0x16f>
				{
					block = buddy;
  802866:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802869:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80286c:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  80286f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802872:	88 c2                	mov    %al,%dl
  802874:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802877:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802879:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802880:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802883:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802886:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80288a:	0f 8e c2 fe ff ff    	jle    802752 <free_block+0x55>
  802890:	eb 01                	jmp    802893 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802892:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802893:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802897:	0f 85 44 01 00 00    	jne    8029e1 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  80289d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028a0:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8028a3:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8028a6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8028a9:	80 f4 08             	xor    $0x8,%ah
  8028ac:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8028af:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028b2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8028b5:	01 d0                	add    %edx,%eax
  8028b7:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8028ba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8028bd:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8028c0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028c3:	8a 40 01             	mov    0x1(%eax),%al
  8028c6:	84 c0                	test   %al,%al
  8028c8:	0f 84 a9 00 00 00    	je     802977 <free_block+0x27a>
  8028ce:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028d1:	8a 00                	mov    (%eax),%al
  8028d3:	3c 0b                	cmp    $0xb,%al
  8028d5:	0f 85 9c 00 00 00    	jne    802977 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8028db:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8028df:	75 17                	jne    8028f8 <free_block+0x1fb>
  8028e1:	83 ec 04             	sub    $0x4,%esp
  8028e4:	68 f7 36 80 00       	push   $0x8036f7
  8028e9:	68 bb 00 00 00       	push   $0xbb
  8028ee:	68 df 36 80 00       	push   $0x8036df
  8028f3:	e8 cc db ff ff       	call   8004c4 <_panic>
  8028f8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028fb:	8b 40 02             	mov    0x2(%eax),%eax
  8028fe:	85 c0                	test   %eax,%eax
  802900:	74 11                	je     802913 <free_block+0x216>
  802902:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802905:	8b 40 02             	mov    0x2(%eax),%eax
  802908:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80290b:	8b 52 06             	mov    0x6(%edx),%edx
  80290e:	89 50 06             	mov    %edx,0x6(%eax)
  802911:	eb 0b                	jmp    80291e <free_block+0x221>
  802913:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802916:	8b 40 06             	mov    0x6(%eax),%eax
  802919:	a3 14 41 80 00       	mov    %eax,0x804114
  80291e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802921:	8b 40 06             	mov    0x6(%eax),%eax
  802924:	85 c0                	test   %eax,%eax
  802926:	74 11                	je     802939 <free_block+0x23c>
  802928:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80292b:	8b 40 06             	mov    0x6(%eax),%eax
  80292e:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802931:	8b 52 02             	mov    0x2(%edx),%edx
  802934:	89 50 02             	mov    %edx,0x2(%eax)
  802937:	eb 0b                	jmp    802944 <free_block+0x247>
  802939:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80293c:	8b 40 02             	mov    0x2(%eax),%eax
  80293f:	a3 10 41 80 00       	mov    %eax,0x804110
  802944:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802947:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80294e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802951:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802958:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80295d:	48                   	dec    %eax
  80295e:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802963:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802966:	83 ec 0c             	sub    $0xc,%esp
  802969:	50                   	push   %eax
  80296a:	e8 11 ee ff ff       	call   801780 <delete_buddy_space>
  80296f:	83 c4 10             	add    $0x10,%esp
  802972:	e9 08 01 00 00       	jmp    802a7f <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802977:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80297b:	75 17                	jne    802994 <free_block+0x297>
  80297d:	83 ec 04             	sub    $0x4,%esp
  802980:	68 18 37 80 00       	push   $0x803718
  802985:	68 c0 00 00 00       	push   $0xc0
  80298a:	68 df 36 80 00       	push   $0x8036df
  80298f:	e8 30 db ff ff       	call   8004c4 <_panic>
  802994:	8b 15 14 41 80 00    	mov    0x804114,%edx
  80299a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80299d:	89 50 06             	mov    %edx,0x6(%eax)
  8029a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a3:	8b 40 06             	mov    0x6(%eax),%eax
  8029a6:	85 c0                	test   %eax,%eax
  8029a8:	74 0d                	je     8029b7 <free_block+0x2ba>
  8029aa:	a1 14 41 80 00       	mov    0x804114,%eax
  8029af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029b2:	89 50 02             	mov    %edx,0x2(%eax)
  8029b5:	eb 08                	jmp    8029bf <free_block+0x2c2>
  8029b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ba:	a3 10 41 80 00       	mov    %eax,0x804110
  8029bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c2:	a3 14 41 80 00       	mov    %eax,0x804114
  8029c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ca:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029d1:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8029d6:	40                   	inc    %eax
  8029d7:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8029dc:	e9 9e 00 00 00       	jmp    802a7f <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8029e1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8029e5:	75 17                	jne    8029fe <free_block+0x301>
  8029e7:	83 ec 04             	sub    $0x4,%esp
  8029ea:	68 18 37 80 00       	push   $0x803718
  8029ef:	68 c5 00 00 00       	push   $0xc5
  8029f4:	68 df 36 80 00       	push   $0x8036df
  8029f9:	e8 c6 da ff ff       	call   8004c4 <_panic>
  8029fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a01:	c1 e0 04             	shl    $0x4,%eax
  802a04:	05 64 40 80 00       	add    $0x804064,%eax
  802a09:	8b 10                	mov    (%eax),%edx
  802a0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a0e:	89 50 06             	mov    %edx,0x6(%eax)
  802a11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a14:	8b 40 06             	mov    0x6(%eax),%eax
  802a17:	85 c0                	test   %eax,%eax
  802a19:	74 15                	je     802a30 <free_block+0x333>
  802a1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1e:	c1 e0 04             	shl    $0x4,%eax
  802a21:	05 64 40 80 00       	add    $0x804064,%eax
  802a26:	8b 00                	mov    (%eax),%eax
  802a28:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a2b:	89 50 02             	mov    %edx,0x2(%eax)
  802a2e:	eb 11                	jmp    802a41 <free_block+0x344>
  802a30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a33:	c1 e0 04             	shl    $0x4,%eax
  802a36:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a3f:	89 02                	mov    %eax,(%edx)
  802a41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a44:	c1 e0 04             	shl    $0x4,%eax
  802a47:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a50:	89 02                	mov    %eax,(%edx)
  802a52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a55:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5f:	c1 e0 04             	shl    $0x4,%eax
  802a62:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a67:	8b 00                	mov    (%eax),%eax
  802a69:	8d 50 01             	lea    0x1(%eax),%edx
  802a6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6f:	c1 e0 04             	shl    $0x4,%eax
  802a72:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a77:	89 10                	mov    %edx,(%eax)
  802a79:	eb 04                	jmp    802a7f <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802a7b:	90                   	nop
  802a7c:	eb 01                	jmp    802a7f <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802a7e:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802a7f:	c9                   	leave  
  802a80:	c3                   	ret    

00802a81 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a81:	55                   	push   %ebp
  802a82:	89 e5                	mov    %esp,%ebp
  802a84:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802a87:	83 ec 04             	sub    $0x4,%esp
  802a8a:	68 3c 37 80 00       	push   $0x80373c
  802a8f:	68 d6 00 00 00       	push   $0xd6
  802a94:	68 df 36 80 00       	push   $0x8036df
  802a99:	e8 26 da ff ff       	call   8004c4 <_panic>
  802a9e:	66 90                	xchg   %ax,%ax

00802aa0 <__udivdi3>:
  802aa0:	55                   	push   %ebp
  802aa1:	57                   	push   %edi
  802aa2:	56                   	push   %esi
  802aa3:	53                   	push   %ebx
  802aa4:	83 ec 1c             	sub    $0x1c,%esp
  802aa7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802aab:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802aaf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ab3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802ab7:	89 ca                	mov    %ecx,%edx
  802ab9:	89 f8                	mov    %edi,%eax
  802abb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802abf:	85 f6                	test   %esi,%esi
  802ac1:	75 2d                	jne    802af0 <__udivdi3+0x50>
  802ac3:	39 cf                	cmp    %ecx,%edi
  802ac5:	77 65                	ja     802b2c <__udivdi3+0x8c>
  802ac7:	89 fd                	mov    %edi,%ebp
  802ac9:	85 ff                	test   %edi,%edi
  802acb:	75 0b                	jne    802ad8 <__udivdi3+0x38>
  802acd:	b8 01 00 00 00       	mov    $0x1,%eax
  802ad2:	31 d2                	xor    %edx,%edx
  802ad4:	f7 f7                	div    %edi
  802ad6:	89 c5                	mov    %eax,%ebp
  802ad8:	31 d2                	xor    %edx,%edx
  802ada:	89 c8                	mov    %ecx,%eax
  802adc:	f7 f5                	div    %ebp
  802ade:	89 c1                	mov    %eax,%ecx
  802ae0:	89 d8                	mov    %ebx,%eax
  802ae2:	f7 f5                	div    %ebp
  802ae4:	89 cf                	mov    %ecx,%edi
  802ae6:	89 fa                	mov    %edi,%edx
  802ae8:	83 c4 1c             	add    $0x1c,%esp
  802aeb:	5b                   	pop    %ebx
  802aec:	5e                   	pop    %esi
  802aed:	5f                   	pop    %edi
  802aee:	5d                   	pop    %ebp
  802aef:	c3                   	ret    
  802af0:	39 ce                	cmp    %ecx,%esi
  802af2:	77 28                	ja     802b1c <__udivdi3+0x7c>
  802af4:	0f bd fe             	bsr    %esi,%edi
  802af7:	83 f7 1f             	xor    $0x1f,%edi
  802afa:	75 40                	jne    802b3c <__udivdi3+0x9c>
  802afc:	39 ce                	cmp    %ecx,%esi
  802afe:	72 0a                	jb     802b0a <__udivdi3+0x6a>
  802b00:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802b04:	0f 87 9e 00 00 00    	ja     802ba8 <__udivdi3+0x108>
  802b0a:	b8 01 00 00 00       	mov    $0x1,%eax
  802b0f:	89 fa                	mov    %edi,%edx
  802b11:	83 c4 1c             	add    $0x1c,%esp
  802b14:	5b                   	pop    %ebx
  802b15:	5e                   	pop    %esi
  802b16:	5f                   	pop    %edi
  802b17:	5d                   	pop    %ebp
  802b18:	c3                   	ret    
  802b19:	8d 76 00             	lea    0x0(%esi),%esi
  802b1c:	31 ff                	xor    %edi,%edi
  802b1e:	31 c0                	xor    %eax,%eax
  802b20:	89 fa                	mov    %edi,%edx
  802b22:	83 c4 1c             	add    $0x1c,%esp
  802b25:	5b                   	pop    %ebx
  802b26:	5e                   	pop    %esi
  802b27:	5f                   	pop    %edi
  802b28:	5d                   	pop    %ebp
  802b29:	c3                   	ret    
  802b2a:	66 90                	xchg   %ax,%ax
  802b2c:	89 d8                	mov    %ebx,%eax
  802b2e:	f7 f7                	div    %edi
  802b30:	31 ff                	xor    %edi,%edi
  802b32:	89 fa                	mov    %edi,%edx
  802b34:	83 c4 1c             	add    $0x1c,%esp
  802b37:	5b                   	pop    %ebx
  802b38:	5e                   	pop    %esi
  802b39:	5f                   	pop    %edi
  802b3a:	5d                   	pop    %ebp
  802b3b:	c3                   	ret    
  802b3c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802b41:	89 eb                	mov    %ebp,%ebx
  802b43:	29 fb                	sub    %edi,%ebx
  802b45:	89 f9                	mov    %edi,%ecx
  802b47:	d3 e6                	shl    %cl,%esi
  802b49:	89 c5                	mov    %eax,%ebp
  802b4b:	88 d9                	mov    %bl,%cl
  802b4d:	d3 ed                	shr    %cl,%ebp
  802b4f:	89 e9                	mov    %ebp,%ecx
  802b51:	09 f1                	or     %esi,%ecx
  802b53:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802b57:	89 f9                	mov    %edi,%ecx
  802b59:	d3 e0                	shl    %cl,%eax
  802b5b:	89 c5                	mov    %eax,%ebp
  802b5d:	89 d6                	mov    %edx,%esi
  802b5f:	88 d9                	mov    %bl,%cl
  802b61:	d3 ee                	shr    %cl,%esi
  802b63:	89 f9                	mov    %edi,%ecx
  802b65:	d3 e2                	shl    %cl,%edx
  802b67:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b6b:	88 d9                	mov    %bl,%cl
  802b6d:	d3 e8                	shr    %cl,%eax
  802b6f:	09 c2                	or     %eax,%edx
  802b71:	89 d0                	mov    %edx,%eax
  802b73:	89 f2                	mov    %esi,%edx
  802b75:	f7 74 24 0c          	divl   0xc(%esp)
  802b79:	89 d6                	mov    %edx,%esi
  802b7b:	89 c3                	mov    %eax,%ebx
  802b7d:	f7 e5                	mul    %ebp
  802b7f:	39 d6                	cmp    %edx,%esi
  802b81:	72 19                	jb     802b9c <__udivdi3+0xfc>
  802b83:	74 0b                	je     802b90 <__udivdi3+0xf0>
  802b85:	89 d8                	mov    %ebx,%eax
  802b87:	31 ff                	xor    %edi,%edi
  802b89:	e9 58 ff ff ff       	jmp    802ae6 <__udivdi3+0x46>
  802b8e:	66 90                	xchg   %ax,%ax
  802b90:	8b 54 24 08          	mov    0x8(%esp),%edx
  802b94:	89 f9                	mov    %edi,%ecx
  802b96:	d3 e2                	shl    %cl,%edx
  802b98:	39 c2                	cmp    %eax,%edx
  802b9a:	73 e9                	jae    802b85 <__udivdi3+0xe5>
  802b9c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802b9f:	31 ff                	xor    %edi,%edi
  802ba1:	e9 40 ff ff ff       	jmp    802ae6 <__udivdi3+0x46>
  802ba6:	66 90                	xchg   %ax,%ax
  802ba8:	31 c0                	xor    %eax,%eax
  802baa:	e9 37 ff ff ff       	jmp    802ae6 <__udivdi3+0x46>
  802baf:	90                   	nop

00802bb0 <__umoddi3>:
  802bb0:	55                   	push   %ebp
  802bb1:	57                   	push   %edi
  802bb2:	56                   	push   %esi
  802bb3:	53                   	push   %ebx
  802bb4:	83 ec 1c             	sub    $0x1c,%esp
  802bb7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802bbb:	8b 74 24 34          	mov    0x34(%esp),%esi
  802bbf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802bc3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802bc7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802bcb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802bcf:	89 f3                	mov    %esi,%ebx
  802bd1:	89 fa                	mov    %edi,%edx
  802bd3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802bd7:	89 34 24             	mov    %esi,(%esp)
  802bda:	85 c0                	test   %eax,%eax
  802bdc:	75 1a                	jne    802bf8 <__umoddi3+0x48>
  802bde:	39 f7                	cmp    %esi,%edi
  802be0:	0f 86 a2 00 00 00    	jbe    802c88 <__umoddi3+0xd8>
  802be6:	89 c8                	mov    %ecx,%eax
  802be8:	89 f2                	mov    %esi,%edx
  802bea:	f7 f7                	div    %edi
  802bec:	89 d0                	mov    %edx,%eax
  802bee:	31 d2                	xor    %edx,%edx
  802bf0:	83 c4 1c             	add    $0x1c,%esp
  802bf3:	5b                   	pop    %ebx
  802bf4:	5e                   	pop    %esi
  802bf5:	5f                   	pop    %edi
  802bf6:	5d                   	pop    %ebp
  802bf7:	c3                   	ret    
  802bf8:	39 f0                	cmp    %esi,%eax
  802bfa:	0f 87 ac 00 00 00    	ja     802cac <__umoddi3+0xfc>
  802c00:	0f bd e8             	bsr    %eax,%ebp
  802c03:	83 f5 1f             	xor    $0x1f,%ebp
  802c06:	0f 84 ac 00 00 00    	je     802cb8 <__umoddi3+0x108>
  802c0c:	bf 20 00 00 00       	mov    $0x20,%edi
  802c11:	29 ef                	sub    %ebp,%edi
  802c13:	89 fe                	mov    %edi,%esi
  802c15:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802c19:	89 e9                	mov    %ebp,%ecx
  802c1b:	d3 e0                	shl    %cl,%eax
  802c1d:	89 d7                	mov    %edx,%edi
  802c1f:	89 f1                	mov    %esi,%ecx
  802c21:	d3 ef                	shr    %cl,%edi
  802c23:	09 c7                	or     %eax,%edi
  802c25:	89 e9                	mov    %ebp,%ecx
  802c27:	d3 e2                	shl    %cl,%edx
  802c29:	89 14 24             	mov    %edx,(%esp)
  802c2c:	89 d8                	mov    %ebx,%eax
  802c2e:	d3 e0                	shl    %cl,%eax
  802c30:	89 c2                	mov    %eax,%edx
  802c32:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c36:	d3 e0                	shl    %cl,%eax
  802c38:	89 44 24 04          	mov    %eax,0x4(%esp)
  802c3c:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c40:	89 f1                	mov    %esi,%ecx
  802c42:	d3 e8                	shr    %cl,%eax
  802c44:	09 d0                	or     %edx,%eax
  802c46:	d3 eb                	shr    %cl,%ebx
  802c48:	89 da                	mov    %ebx,%edx
  802c4a:	f7 f7                	div    %edi
  802c4c:	89 d3                	mov    %edx,%ebx
  802c4e:	f7 24 24             	mull   (%esp)
  802c51:	89 c6                	mov    %eax,%esi
  802c53:	89 d1                	mov    %edx,%ecx
  802c55:	39 d3                	cmp    %edx,%ebx
  802c57:	0f 82 87 00 00 00    	jb     802ce4 <__umoddi3+0x134>
  802c5d:	0f 84 91 00 00 00    	je     802cf4 <__umoddi3+0x144>
  802c63:	8b 54 24 04          	mov    0x4(%esp),%edx
  802c67:	29 f2                	sub    %esi,%edx
  802c69:	19 cb                	sbb    %ecx,%ebx
  802c6b:	89 d8                	mov    %ebx,%eax
  802c6d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802c71:	d3 e0                	shl    %cl,%eax
  802c73:	89 e9                	mov    %ebp,%ecx
  802c75:	d3 ea                	shr    %cl,%edx
  802c77:	09 d0                	or     %edx,%eax
  802c79:	89 e9                	mov    %ebp,%ecx
  802c7b:	d3 eb                	shr    %cl,%ebx
  802c7d:	89 da                	mov    %ebx,%edx
  802c7f:	83 c4 1c             	add    $0x1c,%esp
  802c82:	5b                   	pop    %ebx
  802c83:	5e                   	pop    %esi
  802c84:	5f                   	pop    %edi
  802c85:	5d                   	pop    %ebp
  802c86:	c3                   	ret    
  802c87:	90                   	nop
  802c88:	89 fd                	mov    %edi,%ebp
  802c8a:	85 ff                	test   %edi,%edi
  802c8c:	75 0b                	jne    802c99 <__umoddi3+0xe9>
  802c8e:	b8 01 00 00 00       	mov    $0x1,%eax
  802c93:	31 d2                	xor    %edx,%edx
  802c95:	f7 f7                	div    %edi
  802c97:	89 c5                	mov    %eax,%ebp
  802c99:	89 f0                	mov    %esi,%eax
  802c9b:	31 d2                	xor    %edx,%edx
  802c9d:	f7 f5                	div    %ebp
  802c9f:	89 c8                	mov    %ecx,%eax
  802ca1:	f7 f5                	div    %ebp
  802ca3:	89 d0                	mov    %edx,%eax
  802ca5:	e9 44 ff ff ff       	jmp    802bee <__umoddi3+0x3e>
  802caa:	66 90                	xchg   %ax,%ax
  802cac:	89 c8                	mov    %ecx,%eax
  802cae:	89 f2                	mov    %esi,%edx
  802cb0:	83 c4 1c             	add    $0x1c,%esp
  802cb3:	5b                   	pop    %ebx
  802cb4:	5e                   	pop    %esi
  802cb5:	5f                   	pop    %edi
  802cb6:	5d                   	pop    %ebp
  802cb7:	c3                   	ret    
  802cb8:	3b 04 24             	cmp    (%esp),%eax
  802cbb:	72 06                	jb     802cc3 <__umoddi3+0x113>
  802cbd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802cc1:	77 0f                	ja     802cd2 <__umoddi3+0x122>
  802cc3:	89 f2                	mov    %esi,%edx
  802cc5:	29 f9                	sub    %edi,%ecx
  802cc7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802ccb:	89 14 24             	mov    %edx,(%esp)
  802cce:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802cd2:	8b 44 24 04          	mov    0x4(%esp),%eax
  802cd6:	8b 14 24             	mov    (%esp),%edx
  802cd9:	83 c4 1c             	add    $0x1c,%esp
  802cdc:	5b                   	pop    %ebx
  802cdd:	5e                   	pop    %esi
  802cde:	5f                   	pop    %edi
  802cdf:	5d                   	pop    %ebp
  802ce0:	c3                   	ret    
  802ce1:	8d 76 00             	lea    0x0(%esi),%esi
  802ce4:	2b 04 24             	sub    (%esp),%eax
  802ce7:	19 fa                	sbb    %edi,%edx
  802ce9:	89 d1                	mov    %edx,%ecx
  802ceb:	89 c6                	mov    %eax,%esi
  802ced:	e9 71 ff ff ff       	jmp    802c63 <__umoddi3+0xb3>
  802cf2:	66 90                	xchg   %ax,%ax
  802cf4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802cf8:	72 ea                	jb     802ce4 <__umoddi3+0x134>
  802cfa:	89 d9                	mov    %ebx,%ecx
  802cfc:	e9 62 ff ff ff       	jmp    802c63 <__umoddi3+0xb3>
