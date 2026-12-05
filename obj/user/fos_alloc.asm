
obj/user/fos_alloc:     file format elf32-i386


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
  800031:	e8 02 01 00 00       	call   800138 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>


void _main(void)
{	
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	//uint32 size = 2*1024*1024 +120*4096+1;
	//uint32 size = 1*1024*1024 + 256*1024;
	//uint32 size = 1*1024*1024;
	uint32 size = 100;
  80003e:	c7 45 f0 64 00 00 00 	movl   $0x64,-0x10(%ebp)

	unsigned char *x = malloc(sizeof(unsigned char)*size) ;
  800045:	83 ec 0c             	sub    $0xc,%esp
  800048:	ff 75 f0             	pushl  -0x10(%ebp)
  80004b:	e8 9c 13 00 00       	call   8013ec <malloc>
  800050:	83 c4 10             	add    $0x10,%esp
  800053:	89 45 ec             	mov    %eax,-0x14(%ebp)
	atomic_cprintf("x allocated at %x\n",x);
  800056:	83 ec 08             	sub    $0x8,%esp
  800059:	ff 75 ec             	pushl  -0x14(%ebp)
  80005c:	68 a0 25 80 00       	push   $0x8025a0
  800061:	e8 a0 04 00 00       	call   800506 <atomic_cprintf>
  800066:	83 c4 10             	add    $0x10,%esp

	//unsigned char *z = malloc(sizeof(unsigned char)*size) ;
	//cprintf("z allocated at %x\n",z);
	
	int i ;
	for (i = 0 ; i < size ; i++)
  800069:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800070:	eb 20                	jmp    800092 <_main+0x5a>
	{
		x[i] = i%256 ;
  800072:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800075:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800078:	01 c2                	add    %eax,%edx
  80007a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80007d:	25 ff 00 00 80       	and    $0x800000ff,%eax
  800082:	85 c0                	test   %eax,%eax
  800084:	79 07                	jns    80008d <_main+0x55>
  800086:	48                   	dec    %eax
  800087:	0d 00 ff ff ff       	or     $0xffffff00,%eax
  80008c:	40                   	inc    %eax
  80008d:	88 02                	mov    %al,(%edx)

	//unsigned char *z = malloc(sizeof(unsigned char)*size) ;
	//cprintf("z allocated at %x\n",z);
	
	int i ;
	for (i = 0 ; i < size ; i++)
  80008f:	ff 45 f4             	incl   -0xc(%ebp)
  800092:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800095:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800098:	72 d8                	jb     800072 <_main+0x3a>
		////z[i] = (int)(x[i]  * y[i]);
		////z[i] = i%256;
	}

	
	for (i = size-7 ; i < size ; i++)
  80009a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80009d:	83 e8 07             	sub    $0x7,%eax
  8000a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8000a3:	eb 24                	jmp    8000c9 <_main+0x91>
		atomic_cprintf("x[%d] = %d\n",i, x[i]);
  8000a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000ab:	01 d0                	add    %edx,%eax
  8000ad:	8a 00                	mov    (%eax),%al
  8000af:	0f b6 c0             	movzbl %al,%eax
  8000b2:	83 ec 04             	sub    $0x4,%esp
  8000b5:	50                   	push   %eax
  8000b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8000b9:	68 b3 25 80 00       	push   $0x8025b3
  8000be:	e8 43 04 00 00       	call   800506 <atomic_cprintf>
  8000c3:	83 c4 10             	add    $0x10,%esp
		////z[i] = (int)(x[i]  * y[i]);
		////z[i] = i%256;
	}

	
	for (i = size-7 ; i < size ; i++)
  8000c6:	ff 45 f4             	incl   -0xc(%ebp)
  8000c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000cc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8000cf:	72 d4                	jb     8000a5 <_main+0x6d>
		atomic_cprintf("x[%d] = %d\n",i, x[i]);
	
	free(x);
  8000d1:	83 ec 0c             	sub    $0xc,%esp
  8000d4:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d7:	e8 3e 13 00 00       	call   80141a <free>
  8000dc:	83 c4 10             	add    $0x10,%esp

	x = malloc(sizeof(unsigned char)*size) ;
  8000df:	83 ec 0c             	sub    $0xc,%esp
  8000e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e5:	e8 02 13 00 00       	call   8013ec <malloc>
  8000ea:	83 c4 10             	add    $0x10,%esp
  8000ed:	89 45 ec             	mov    %eax,-0x14(%ebp)
	
	for (i = size-7 ; i < size ; i++)
  8000f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000f3:	83 e8 07             	sub    $0x7,%eax
  8000f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8000f9:	eb 24                	jmp    80011f <_main+0xe7>
	{
		atomic_cprintf("x[%d] = %d\n",i,x[i]);
  8000fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800101:	01 d0                	add    %edx,%eax
  800103:	8a 00                	mov    (%eax),%al
  800105:	0f b6 c0             	movzbl %al,%eax
  800108:	83 ec 04             	sub    $0x4,%esp
  80010b:	50                   	push   %eax
  80010c:	ff 75 f4             	pushl  -0xc(%ebp)
  80010f:	68 b3 25 80 00       	push   $0x8025b3
  800114:	e8 ed 03 00 00       	call   800506 <atomic_cprintf>
  800119:	83 c4 10             	add    $0x10,%esp
	
	free(x);

	x = malloc(sizeof(unsigned char)*size) ;
	
	for (i = size-7 ; i < size ; i++)
  80011c:	ff 45 f4             	incl   -0xc(%ebp)
  80011f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800122:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800125:	72 d4                	jb     8000fb <_main+0xc3>
	{
		atomic_cprintf("x[%d] = %d\n",i,x[i]);
	}

	free(x);
  800127:	83 ec 0c             	sub    $0xc,%esp
  80012a:	ff 75 ec             	pushl  -0x14(%ebp)
  80012d:	e8 e8 12 00 00       	call   80141a <free>
  800132:	83 c4 10             	add    $0x10,%esp
	
	return;	
  800135:	90                   	nop
}
  800136:	c9                   	leave  
  800137:	c3                   	ret    

00800138 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800138:	55                   	push   %ebp
  800139:	89 e5                	mov    %esp,%ebp
  80013b:	57                   	push   %edi
  80013c:	56                   	push   %esi
  80013d:	53                   	push   %ebx
  80013e:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800144:	e8 3f 16 00 00       	call   801788 <sys_getenvindex>
  800149:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80014c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80014f:	89 d0                	mov    %edx,%eax
  800151:	c1 e0 03             	shl    $0x3,%eax
  800154:	01 d0                	add    %edx,%eax
  800156:	c1 e0 06             	shl    $0x6,%eax
  800159:	01 d0                	add    %edx,%eax
  80015b:	c1 e0 03             	shl    $0x3,%eax
  80015e:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800163:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800168:	a1 20 30 80 00       	mov    0x803020,%eax
  80016d:	8a 40 10             	mov    0x10(%eax),%al
  800170:	84 c0                	test   %al,%al
  800172:	74 0d                	je     800181 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800174:	a1 20 30 80 00       	mov    0x803020,%eax
  800179:	83 c0 10             	add    $0x10,%eax
  80017c:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800181:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800185:	7e 0a                	jle    800191 <libmain+0x59>
		binaryname = argv[0];
  800187:	8b 45 0c             	mov    0xc(%ebp),%eax
  80018a:	8b 00                	mov    (%eax),%eax
  80018c:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800191:	83 ec 08             	sub    $0x8,%esp
  800194:	ff 75 0c             	pushl  0xc(%ebp)
  800197:	ff 75 08             	pushl  0x8(%ebp)
  80019a:	e8 99 fe ff ff       	call   800038 <_main>
  80019f:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001a2:	a1 00 30 80 00       	mov    0x803000,%eax
  8001a7:	85 c0                	test   %eax,%eax
  8001a9:	0f 84 d3 01 00 00    	je     800382 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001af:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001b5:	bb 3b 27 80 00       	mov    $0x80273b,%ebx
  8001ba:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001bf:	89 c7                	mov    %eax,%edi
  8001c1:	89 de                	mov    %ebx,%esi
  8001c3:	89 d1                	mov    %edx,%ecx
  8001c5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c7:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001cd:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001d2:	b0 00                	mov    $0x0,%al
  8001d4:	89 d7                	mov    %edx,%edi
  8001d6:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001d8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001df:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001e2:	83 ec 08             	sub    $0x8,%esp
  8001e5:	50                   	push   %eax
  8001e6:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001ec:	50                   	push   %eax
  8001ed:	e8 96 17 00 00       	call   801988 <sys_utilities>
  8001f2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f5:	e8 16 13 00 00       	call   801510 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 d8 25 80 00       	push   $0x8025d8
  800202:	e8 8d 02 00 00       	call   800494 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80020a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80020d:	85 c0                	test   %eax,%eax
  80020f:	74 58                	je     800269 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800211:	e8 90 17 00 00       	call   8019a6 <sys_get_optimal_num_faults>
  800216:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800219:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021f:	bb 9f 27 80 00       	mov    $0x80279f,%ebx
  800224:	ba 11 00 00 00       	mov    $0x11,%edx
  800229:	89 c7                	mov    %eax,%edi
  80022b:	89 de                	mov    %ebx,%esi
  80022d:	89 d1                	mov    %edx,%ecx
  80022f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800231:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800234:	b9 53 00 00 00       	mov    $0x53,%ecx
  800239:	b0 00                	mov    $0x0,%al
  80023b:	89 d7                	mov    %edx,%edi
  80023d:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80023f:	83 ec 08             	sub    $0x8,%esp
  800242:	ff 75 dc             	pushl  -0x24(%ebp)
  800245:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80024b:	50                   	push   %eax
  80024c:	e8 37 17 00 00       	call   801988 <sys_utilities>
  800251:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800254:	83 ec 08             	sub    $0x8,%esp
  800257:	ff 75 dc             	pushl  -0x24(%ebp)
  80025a:	68 00 26 80 00       	push   $0x802600
  80025f:	e8 30 02 00 00       	call   800494 <cprintf>
  800264:	83 c4 10             	add    $0x10,%esp
  800267:	eb 59                	jmp    8002c2 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800269:	a1 20 30 80 00       	mov    0x803020,%eax
  80026e:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800274:	a1 20 30 80 00       	mov    0x803020,%eax
  800279:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80027f:	83 ec 04             	sub    $0x4,%esp
  800282:	52                   	push   %edx
  800283:	50                   	push   %eax
  800284:	68 24 26 80 00       	push   $0x802624
  800289:	e8 06 02 00 00       	call   800494 <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800291:	a1 20 30 80 00       	mov    0x803020,%eax
  800296:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80029c:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a1:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002a7:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ac:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002b2:	51                   	push   %ecx
  8002b3:	52                   	push   %edx
  8002b4:	50                   	push   %eax
  8002b5:	68 50 26 80 00       	push   $0x802650
  8002ba:	e8 d5 01 00 00       	call   800494 <cprintf>
  8002bf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002c2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c7:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002cd:	83 ec 08             	sub    $0x8,%esp
  8002d0:	50                   	push   %eax
  8002d1:	68 ad 26 80 00       	push   $0x8026ad
  8002d6:	e8 b9 01 00 00       	call   800494 <cprintf>
  8002db:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002de:	83 ec 0c             	sub    $0xc,%esp
  8002e1:	68 c6 26 80 00       	push   $0x8026c6
  8002e6:	e8 a9 01 00 00       	call   800494 <cprintf>
  8002eb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002f5:	eb 28                	jmp    80031f <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002f7:	a1 20 30 80 00       	mov    0x803020,%eax
  8002fc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002ff:	81 c2 74 04 00 00    	add    $0x474,%edx
  800305:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800308:	83 ec 04             	sub    $0x4,%esp
  80030b:	50                   	push   %eax
  80030c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80030f:	68 e2 26 80 00       	push   $0x8026e2
  800314:	e8 7b 01 00 00       	call   800494 <cprintf>
  800319:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80031c:	ff 45 e4             	incl   -0x1c(%ebp)
  80031f:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800323:	7e d2                	jle    8002f7 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800325:	83 ec 0c             	sub    $0xc,%esp
  800328:	68 f1 26 80 00       	push   $0x8026f1
  80032d:	e8 62 01 00 00       	call   800494 <cprintf>
  800332:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800335:	a1 20 30 80 00       	mov    0x803020,%eax
  80033a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800340:	83 ec 08             	sub    $0x8,%esp
  800343:	50                   	push   %eax
  800344:	68 f8 26 80 00       	push   $0x8026f8
  800349:	e8 46 01 00 00       	call   800494 <cprintf>
  80034e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800351:	a1 20 30 80 00       	mov    0x803020,%eax
  800356:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80035c:	83 ec 08             	sub    $0x8,%esp
  80035f:	50                   	push   %eax
  800360:	68 18 27 80 00       	push   $0x802718
  800365:	e8 2a 01 00 00       	call   800494 <cprintf>
  80036a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80036d:	83 ec 0c             	sub    $0xc,%esp
  800370:	68 d8 25 80 00       	push   $0x8025d8
  800375:	e8 1a 01 00 00       	call   800494 <cprintf>
  80037a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80037d:	e8 a8 11 00 00       	call   80152a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800382:	e8 1f 00 00 00       	call   8003a6 <exit>
}
  800387:	90                   	nop
  800388:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80038b:	5b                   	pop    %ebx
  80038c:	5e                   	pop    %esi
  80038d:	5f                   	pop    %edi
  80038e:	5d                   	pop    %ebp
  80038f:	c3                   	ret    

00800390 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800390:	55                   	push   %ebp
  800391:	89 e5                	mov    %esp,%ebp
  800393:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800396:	83 ec 0c             	sub    $0xc,%esp
  800399:	6a 00                	push   $0x0
  80039b:	e8 b4 13 00 00       	call   801754 <sys_destroy_env>
  8003a0:	83 c4 10             	add    $0x10,%esp
}
  8003a3:	90                   	nop
  8003a4:	c9                   	leave  
  8003a5:	c3                   	ret    

008003a6 <exit>:

void
exit(void)
{
  8003a6:	55                   	push   %ebp
  8003a7:	89 e5                	mov    %esp,%ebp
  8003a9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003ac:	e8 09 14 00 00       	call   8017ba <sys_exit_env>
}
  8003b1:	90                   	nop
  8003b2:	c9                   	leave  
  8003b3:	c3                   	ret    

008003b4 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8003b4:	55                   	push   %ebp
  8003b5:	89 e5                	mov    %esp,%ebp
  8003b7:	53                   	push   %ebx
  8003b8:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8003bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003be:	8b 00                	mov    (%eax),%eax
  8003c0:	8d 48 01             	lea    0x1(%eax),%ecx
  8003c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003c6:	89 0a                	mov    %ecx,(%edx)
  8003c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8003cb:	88 d1                	mov    %dl,%cl
  8003cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003d0:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8003d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003d7:	8b 00                	mov    (%eax),%eax
  8003d9:	3d ff 00 00 00       	cmp    $0xff,%eax
  8003de:	75 30                	jne    800410 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8003e0:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003e6:	a0 40 30 80 00       	mov    0x803040,%al
  8003eb:	0f b6 c0             	movzbl %al,%eax
  8003ee:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003f1:	8b 09                	mov    (%ecx),%ecx
  8003f3:	89 cb                	mov    %ecx,%ebx
  8003f5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003f8:	83 c1 08             	add    $0x8,%ecx
  8003fb:	52                   	push   %edx
  8003fc:	50                   	push   %eax
  8003fd:	53                   	push   %ebx
  8003fe:	51                   	push   %ecx
  8003ff:	e8 c8 10 00 00       	call   8014cc <sys_cputs>
  800404:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800407:	8b 45 0c             	mov    0xc(%ebp),%eax
  80040a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800410:	8b 45 0c             	mov    0xc(%ebp),%eax
  800413:	8b 40 04             	mov    0x4(%eax),%eax
  800416:	8d 50 01             	lea    0x1(%eax),%edx
  800419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80041f:	90                   	nop
  800420:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800423:	c9                   	leave  
  800424:	c3                   	ret    

00800425 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800425:	55                   	push   %ebp
  800426:	89 e5                	mov    %esp,%ebp
  800428:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80042e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800435:	00 00 00 
	b.cnt = 0;
  800438:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80043f:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800442:	ff 75 0c             	pushl  0xc(%ebp)
  800445:	ff 75 08             	pushl  0x8(%ebp)
  800448:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80044e:	50                   	push   %eax
  80044f:	68 b4 03 80 00       	push   $0x8003b4
  800454:	e8 5a 02 00 00       	call   8006b3 <vprintfmt>
  800459:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80045c:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800462:	a0 40 30 80 00       	mov    0x803040,%al
  800467:	0f b6 c0             	movzbl %al,%eax
  80046a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800470:	52                   	push   %edx
  800471:	50                   	push   %eax
  800472:	51                   	push   %ecx
  800473:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800479:	83 c0 08             	add    $0x8,%eax
  80047c:	50                   	push   %eax
  80047d:	e8 4a 10 00 00       	call   8014cc <sys_cputs>
  800482:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800485:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80048c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800492:	c9                   	leave  
  800493:	c3                   	ret    

00800494 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800494:	55                   	push   %ebp
  800495:	89 e5                	mov    %esp,%ebp
  800497:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80049a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8004a1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004aa:	83 ec 08             	sub    $0x8,%esp
  8004ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8004b0:	50                   	push   %eax
  8004b1:	e8 6f ff ff ff       	call   800425 <vcprintf>
  8004b6:	83 c4 10             	add    $0x10,%esp
  8004b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004bf:	c9                   	leave  
  8004c0:	c3                   	ret    

008004c1 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8004c1:	55                   	push   %ebp
  8004c2:	89 e5                	mov    %esp,%ebp
  8004c4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004c7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8004ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d1:	c1 e0 08             	shl    $0x8,%eax
  8004d4:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  8004d9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004dc:	83 c0 04             	add    $0x4,%eax
  8004df:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004e5:	83 ec 08             	sub    $0x8,%esp
  8004e8:	ff 75 f4             	pushl  -0xc(%ebp)
  8004eb:	50                   	push   %eax
  8004ec:	e8 34 ff ff ff       	call   800425 <vcprintf>
  8004f1:	83 c4 10             	add    $0x10,%esp
  8004f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004f7:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  8004fe:	07 00 00 

	return cnt;
  800501:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800504:	c9                   	leave  
  800505:	c3                   	ret    

00800506 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800506:	55                   	push   %ebp
  800507:	89 e5                	mov    %esp,%ebp
  800509:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80050c:	e8 ff 0f 00 00       	call   801510 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800511:	8d 45 0c             	lea    0xc(%ebp),%eax
  800514:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800517:	8b 45 08             	mov    0x8(%ebp),%eax
  80051a:	83 ec 08             	sub    $0x8,%esp
  80051d:	ff 75 f4             	pushl  -0xc(%ebp)
  800520:	50                   	push   %eax
  800521:	e8 ff fe ff ff       	call   800425 <vcprintf>
  800526:	83 c4 10             	add    $0x10,%esp
  800529:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80052c:	e8 f9 0f 00 00       	call   80152a <sys_unlock_cons>
	return cnt;
  800531:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800534:	c9                   	leave  
  800535:	c3                   	ret    

00800536 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800536:	55                   	push   %ebp
  800537:	89 e5                	mov    %esp,%ebp
  800539:	53                   	push   %ebx
  80053a:	83 ec 14             	sub    $0x14,%esp
  80053d:	8b 45 10             	mov    0x10(%ebp),%eax
  800540:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800543:	8b 45 14             	mov    0x14(%ebp),%eax
  800546:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800549:	8b 45 18             	mov    0x18(%ebp),%eax
  80054c:	ba 00 00 00 00       	mov    $0x0,%edx
  800551:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800554:	77 55                	ja     8005ab <printnum+0x75>
  800556:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800559:	72 05                	jb     800560 <printnum+0x2a>
  80055b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80055e:	77 4b                	ja     8005ab <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800560:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800563:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800566:	8b 45 18             	mov    0x18(%ebp),%eax
  800569:	ba 00 00 00 00       	mov    $0x0,%edx
  80056e:	52                   	push   %edx
  80056f:	50                   	push   %eax
  800570:	ff 75 f4             	pushl  -0xc(%ebp)
  800573:	ff 75 f0             	pushl  -0x10(%ebp)
  800576:	e8 b5 1d 00 00       	call   802330 <__udivdi3>
  80057b:	83 c4 10             	add    $0x10,%esp
  80057e:	83 ec 04             	sub    $0x4,%esp
  800581:	ff 75 20             	pushl  0x20(%ebp)
  800584:	53                   	push   %ebx
  800585:	ff 75 18             	pushl  0x18(%ebp)
  800588:	52                   	push   %edx
  800589:	50                   	push   %eax
  80058a:	ff 75 0c             	pushl  0xc(%ebp)
  80058d:	ff 75 08             	pushl  0x8(%ebp)
  800590:	e8 a1 ff ff ff       	call   800536 <printnum>
  800595:	83 c4 20             	add    $0x20,%esp
  800598:	eb 1a                	jmp    8005b4 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80059a:	83 ec 08             	sub    $0x8,%esp
  80059d:	ff 75 0c             	pushl  0xc(%ebp)
  8005a0:	ff 75 20             	pushl  0x20(%ebp)
  8005a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a6:	ff d0                	call   *%eax
  8005a8:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8005ab:	ff 4d 1c             	decl   0x1c(%ebp)
  8005ae:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8005b2:	7f e6                	jg     80059a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8005b4:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8005b7:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8005c2:	53                   	push   %ebx
  8005c3:	51                   	push   %ecx
  8005c4:	52                   	push   %edx
  8005c5:	50                   	push   %eax
  8005c6:	e8 75 1e 00 00       	call   802440 <__umoddi3>
  8005cb:	83 c4 10             	add    $0x10,%esp
  8005ce:	05 34 2a 80 00       	add    $0x802a34,%eax
  8005d3:	8a 00                	mov    (%eax),%al
  8005d5:	0f be c0             	movsbl %al,%eax
  8005d8:	83 ec 08             	sub    $0x8,%esp
  8005db:	ff 75 0c             	pushl  0xc(%ebp)
  8005de:	50                   	push   %eax
  8005df:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e2:	ff d0                	call   *%eax
  8005e4:	83 c4 10             	add    $0x10,%esp
}
  8005e7:	90                   	nop
  8005e8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005eb:	c9                   	leave  
  8005ec:	c3                   	ret    

008005ed <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005ed:	55                   	push   %ebp
  8005ee:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005f0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005f4:	7e 1c                	jle    800612 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f9:	8b 00                	mov    (%eax),%eax
  8005fb:	8d 50 08             	lea    0x8(%eax),%edx
  8005fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800601:	89 10                	mov    %edx,(%eax)
  800603:	8b 45 08             	mov    0x8(%ebp),%eax
  800606:	8b 00                	mov    (%eax),%eax
  800608:	83 e8 08             	sub    $0x8,%eax
  80060b:	8b 50 04             	mov    0x4(%eax),%edx
  80060e:	8b 00                	mov    (%eax),%eax
  800610:	eb 40                	jmp    800652 <getuint+0x65>
	else if (lflag)
  800612:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800616:	74 1e                	je     800636 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800618:	8b 45 08             	mov    0x8(%ebp),%eax
  80061b:	8b 00                	mov    (%eax),%eax
  80061d:	8d 50 04             	lea    0x4(%eax),%edx
  800620:	8b 45 08             	mov    0x8(%ebp),%eax
  800623:	89 10                	mov    %edx,(%eax)
  800625:	8b 45 08             	mov    0x8(%ebp),%eax
  800628:	8b 00                	mov    (%eax),%eax
  80062a:	83 e8 04             	sub    $0x4,%eax
  80062d:	8b 00                	mov    (%eax),%eax
  80062f:	ba 00 00 00 00       	mov    $0x0,%edx
  800634:	eb 1c                	jmp    800652 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	8d 50 04             	lea    0x4(%eax),%edx
  80063e:	8b 45 08             	mov    0x8(%ebp),%eax
  800641:	89 10                	mov    %edx,(%eax)
  800643:	8b 45 08             	mov    0x8(%ebp),%eax
  800646:	8b 00                	mov    (%eax),%eax
  800648:	83 e8 04             	sub    $0x4,%eax
  80064b:	8b 00                	mov    (%eax),%eax
  80064d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800652:	5d                   	pop    %ebp
  800653:	c3                   	ret    

00800654 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800654:	55                   	push   %ebp
  800655:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800657:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80065b:	7e 1c                	jle    800679 <getint+0x25>
		return va_arg(*ap, long long);
  80065d:	8b 45 08             	mov    0x8(%ebp),%eax
  800660:	8b 00                	mov    (%eax),%eax
  800662:	8d 50 08             	lea    0x8(%eax),%edx
  800665:	8b 45 08             	mov    0x8(%ebp),%eax
  800668:	89 10                	mov    %edx,(%eax)
  80066a:	8b 45 08             	mov    0x8(%ebp),%eax
  80066d:	8b 00                	mov    (%eax),%eax
  80066f:	83 e8 08             	sub    $0x8,%eax
  800672:	8b 50 04             	mov    0x4(%eax),%edx
  800675:	8b 00                	mov    (%eax),%eax
  800677:	eb 38                	jmp    8006b1 <getint+0x5d>
	else if (lflag)
  800679:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80067d:	74 1a                	je     800699 <getint+0x45>
		return va_arg(*ap, long);
  80067f:	8b 45 08             	mov    0x8(%ebp),%eax
  800682:	8b 00                	mov    (%eax),%eax
  800684:	8d 50 04             	lea    0x4(%eax),%edx
  800687:	8b 45 08             	mov    0x8(%ebp),%eax
  80068a:	89 10                	mov    %edx,(%eax)
  80068c:	8b 45 08             	mov    0x8(%ebp),%eax
  80068f:	8b 00                	mov    (%eax),%eax
  800691:	83 e8 04             	sub    $0x4,%eax
  800694:	8b 00                	mov    (%eax),%eax
  800696:	99                   	cltd   
  800697:	eb 18                	jmp    8006b1 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800699:	8b 45 08             	mov    0x8(%ebp),%eax
  80069c:	8b 00                	mov    (%eax),%eax
  80069e:	8d 50 04             	lea    0x4(%eax),%edx
  8006a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a4:	89 10                	mov    %edx,(%eax)
  8006a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a9:	8b 00                	mov    (%eax),%eax
  8006ab:	83 e8 04             	sub    $0x4,%eax
  8006ae:	8b 00                	mov    (%eax),%eax
  8006b0:	99                   	cltd   
}
  8006b1:	5d                   	pop    %ebp
  8006b2:	c3                   	ret    

008006b3 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8006b3:	55                   	push   %ebp
  8006b4:	89 e5                	mov    %esp,%ebp
  8006b6:	56                   	push   %esi
  8006b7:	53                   	push   %ebx
  8006b8:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006bb:	eb 17                	jmp    8006d4 <vprintfmt+0x21>
			if (ch == '\0')
  8006bd:	85 db                	test   %ebx,%ebx
  8006bf:	0f 84 c1 03 00 00    	je     800a86 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8006c5:	83 ec 08             	sub    $0x8,%esp
  8006c8:	ff 75 0c             	pushl  0xc(%ebp)
  8006cb:	53                   	push   %ebx
  8006cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cf:	ff d0                	call   *%eax
  8006d1:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8006d7:	8d 50 01             	lea    0x1(%eax),%edx
  8006da:	89 55 10             	mov    %edx,0x10(%ebp)
  8006dd:	8a 00                	mov    (%eax),%al
  8006df:	0f b6 d8             	movzbl %al,%ebx
  8006e2:	83 fb 25             	cmp    $0x25,%ebx
  8006e5:	75 d6                	jne    8006bd <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8006e7:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006eb:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006f2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006f9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800700:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800707:	8b 45 10             	mov    0x10(%ebp),%eax
  80070a:	8d 50 01             	lea    0x1(%eax),%edx
  80070d:	89 55 10             	mov    %edx,0x10(%ebp)
  800710:	8a 00                	mov    (%eax),%al
  800712:	0f b6 d8             	movzbl %al,%ebx
  800715:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800718:	83 f8 5b             	cmp    $0x5b,%eax
  80071b:	0f 87 3d 03 00 00    	ja     800a5e <vprintfmt+0x3ab>
  800721:	8b 04 85 58 2a 80 00 	mov    0x802a58(,%eax,4),%eax
  800728:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80072a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80072e:	eb d7                	jmp    800707 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800730:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800734:	eb d1                	jmp    800707 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800736:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80073d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800740:	89 d0                	mov    %edx,%eax
  800742:	c1 e0 02             	shl    $0x2,%eax
  800745:	01 d0                	add    %edx,%eax
  800747:	01 c0                	add    %eax,%eax
  800749:	01 d8                	add    %ebx,%eax
  80074b:	83 e8 30             	sub    $0x30,%eax
  80074e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800751:	8b 45 10             	mov    0x10(%ebp),%eax
  800754:	8a 00                	mov    (%eax),%al
  800756:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800759:	83 fb 2f             	cmp    $0x2f,%ebx
  80075c:	7e 3e                	jle    80079c <vprintfmt+0xe9>
  80075e:	83 fb 39             	cmp    $0x39,%ebx
  800761:	7f 39                	jg     80079c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800763:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800766:	eb d5                	jmp    80073d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800768:	8b 45 14             	mov    0x14(%ebp),%eax
  80076b:	83 c0 04             	add    $0x4,%eax
  80076e:	89 45 14             	mov    %eax,0x14(%ebp)
  800771:	8b 45 14             	mov    0x14(%ebp),%eax
  800774:	83 e8 04             	sub    $0x4,%eax
  800777:	8b 00                	mov    (%eax),%eax
  800779:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80077c:	eb 1f                	jmp    80079d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80077e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800782:	79 83                	jns    800707 <vprintfmt+0x54>
				width = 0;
  800784:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80078b:	e9 77 ff ff ff       	jmp    800707 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800790:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800797:	e9 6b ff ff ff       	jmp    800707 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80079c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80079d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007a1:	0f 89 60 ff ff ff    	jns    800707 <vprintfmt+0x54>
				width = precision, precision = -1;
  8007a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007aa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8007ad:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8007b4:	e9 4e ff ff ff       	jmp    800707 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8007b9:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007bc:	e9 46 ff ff ff       	jmp    800707 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8007c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8007c4:	83 c0 04             	add    $0x4,%eax
  8007c7:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8007cd:	83 e8 04             	sub    $0x4,%eax
  8007d0:	8b 00                	mov    (%eax),%eax
  8007d2:	83 ec 08             	sub    $0x8,%esp
  8007d5:	ff 75 0c             	pushl  0xc(%ebp)
  8007d8:	50                   	push   %eax
  8007d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dc:	ff d0                	call   *%eax
  8007de:	83 c4 10             	add    $0x10,%esp
			break;
  8007e1:	e9 9b 02 00 00       	jmp    800a81 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8007e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e9:	83 c0 04             	add    $0x4,%eax
  8007ec:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f2:	83 e8 04             	sub    $0x4,%eax
  8007f5:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007f7:	85 db                	test   %ebx,%ebx
  8007f9:	79 02                	jns    8007fd <vprintfmt+0x14a>
				err = -err;
  8007fb:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007fd:	83 fb 64             	cmp    $0x64,%ebx
  800800:	7f 0b                	jg     80080d <vprintfmt+0x15a>
  800802:	8b 34 9d a0 28 80 00 	mov    0x8028a0(,%ebx,4),%esi
  800809:	85 f6                	test   %esi,%esi
  80080b:	75 19                	jne    800826 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80080d:	53                   	push   %ebx
  80080e:	68 45 2a 80 00       	push   $0x802a45
  800813:	ff 75 0c             	pushl  0xc(%ebp)
  800816:	ff 75 08             	pushl  0x8(%ebp)
  800819:	e8 70 02 00 00       	call   800a8e <printfmt>
  80081e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800821:	e9 5b 02 00 00       	jmp    800a81 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800826:	56                   	push   %esi
  800827:	68 4e 2a 80 00       	push   $0x802a4e
  80082c:	ff 75 0c             	pushl  0xc(%ebp)
  80082f:	ff 75 08             	pushl  0x8(%ebp)
  800832:	e8 57 02 00 00       	call   800a8e <printfmt>
  800837:	83 c4 10             	add    $0x10,%esp
			break;
  80083a:	e9 42 02 00 00       	jmp    800a81 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80083f:	8b 45 14             	mov    0x14(%ebp),%eax
  800842:	83 c0 04             	add    $0x4,%eax
  800845:	89 45 14             	mov    %eax,0x14(%ebp)
  800848:	8b 45 14             	mov    0x14(%ebp),%eax
  80084b:	83 e8 04             	sub    $0x4,%eax
  80084e:	8b 30                	mov    (%eax),%esi
  800850:	85 f6                	test   %esi,%esi
  800852:	75 05                	jne    800859 <vprintfmt+0x1a6>
				p = "(null)";
  800854:	be 51 2a 80 00       	mov    $0x802a51,%esi
			if (width > 0 && padc != '-')
  800859:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80085d:	7e 6d                	jle    8008cc <vprintfmt+0x219>
  80085f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800863:	74 67                	je     8008cc <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800865:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800868:	83 ec 08             	sub    $0x8,%esp
  80086b:	50                   	push   %eax
  80086c:	56                   	push   %esi
  80086d:	e8 1e 03 00 00       	call   800b90 <strnlen>
  800872:	83 c4 10             	add    $0x10,%esp
  800875:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800878:	eb 16                	jmp    800890 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80087a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80087e:	83 ec 08             	sub    $0x8,%esp
  800881:	ff 75 0c             	pushl  0xc(%ebp)
  800884:	50                   	push   %eax
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	ff d0                	call   *%eax
  80088a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80088d:	ff 4d e4             	decl   -0x1c(%ebp)
  800890:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800894:	7f e4                	jg     80087a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800896:	eb 34                	jmp    8008cc <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800898:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80089c:	74 1c                	je     8008ba <vprintfmt+0x207>
  80089e:	83 fb 1f             	cmp    $0x1f,%ebx
  8008a1:	7e 05                	jle    8008a8 <vprintfmt+0x1f5>
  8008a3:	83 fb 7e             	cmp    $0x7e,%ebx
  8008a6:	7e 12                	jle    8008ba <vprintfmt+0x207>
					putch('?', putdat);
  8008a8:	83 ec 08             	sub    $0x8,%esp
  8008ab:	ff 75 0c             	pushl  0xc(%ebp)
  8008ae:	6a 3f                	push   $0x3f
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	ff d0                	call   *%eax
  8008b5:	83 c4 10             	add    $0x10,%esp
  8008b8:	eb 0f                	jmp    8008c9 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8008ba:	83 ec 08             	sub    $0x8,%esp
  8008bd:	ff 75 0c             	pushl  0xc(%ebp)
  8008c0:	53                   	push   %ebx
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	ff d0                	call   *%eax
  8008c6:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008c9:	ff 4d e4             	decl   -0x1c(%ebp)
  8008cc:	89 f0                	mov    %esi,%eax
  8008ce:	8d 70 01             	lea    0x1(%eax),%esi
  8008d1:	8a 00                	mov    (%eax),%al
  8008d3:	0f be d8             	movsbl %al,%ebx
  8008d6:	85 db                	test   %ebx,%ebx
  8008d8:	74 24                	je     8008fe <vprintfmt+0x24b>
  8008da:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008de:	78 b8                	js     800898 <vprintfmt+0x1e5>
  8008e0:	ff 4d e0             	decl   -0x20(%ebp)
  8008e3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008e7:	79 af                	jns    800898 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008e9:	eb 13                	jmp    8008fe <vprintfmt+0x24b>
				putch(' ', putdat);
  8008eb:	83 ec 08             	sub    $0x8,%esp
  8008ee:	ff 75 0c             	pushl  0xc(%ebp)
  8008f1:	6a 20                	push   $0x20
  8008f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f6:	ff d0                	call   *%eax
  8008f8:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008fb:	ff 4d e4             	decl   -0x1c(%ebp)
  8008fe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800902:	7f e7                	jg     8008eb <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800904:	e9 78 01 00 00       	jmp    800a81 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800909:	83 ec 08             	sub    $0x8,%esp
  80090c:	ff 75 e8             	pushl  -0x18(%ebp)
  80090f:	8d 45 14             	lea    0x14(%ebp),%eax
  800912:	50                   	push   %eax
  800913:	e8 3c fd ff ff       	call   800654 <getint>
  800918:	83 c4 10             	add    $0x10,%esp
  80091b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80091e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800921:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800924:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800927:	85 d2                	test   %edx,%edx
  800929:	79 23                	jns    80094e <vprintfmt+0x29b>
				putch('-', putdat);
  80092b:	83 ec 08             	sub    $0x8,%esp
  80092e:	ff 75 0c             	pushl  0xc(%ebp)
  800931:	6a 2d                	push   $0x2d
  800933:	8b 45 08             	mov    0x8(%ebp),%eax
  800936:	ff d0                	call   *%eax
  800938:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80093b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80093e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800941:	f7 d8                	neg    %eax
  800943:	83 d2 00             	adc    $0x0,%edx
  800946:	f7 da                	neg    %edx
  800948:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80094b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80094e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800955:	e9 bc 00 00 00       	jmp    800a16 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80095a:	83 ec 08             	sub    $0x8,%esp
  80095d:	ff 75 e8             	pushl  -0x18(%ebp)
  800960:	8d 45 14             	lea    0x14(%ebp),%eax
  800963:	50                   	push   %eax
  800964:	e8 84 fc ff ff       	call   8005ed <getuint>
  800969:	83 c4 10             	add    $0x10,%esp
  80096c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80096f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800972:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800979:	e9 98 00 00 00       	jmp    800a16 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80097e:	83 ec 08             	sub    $0x8,%esp
  800981:	ff 75 0c             	pushl  0xc(%ebp)
  800984:	6a 58                	push   $0x58
  800986:	8b 45 08             	mov    0x8(%ebp),%eax
  800989:	ff d0                	call   *%eax
  80098b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80098e:	83 ec 08             	sub    $0x8,%esp
  800991:	ff 75 0c             	pushl  0xc(%ebp)
  800994:	6a 58                	push   $0x58
  800996:	8b 45 08             	mov    0x8(%ebp),%eax
  800999:	ff d0                	call   *%eax
  80099b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80099e:	83 ec 08             	sub    $0x8,%esp
  8009a1:	ff 75 0c             	pushl  0xc(%ebp)
  8009a4:	6a 58                	push   $0x58
  8009a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a9:	ff d0                	call   *%eax
  8009ab:	83 c4 10             	add    $0x10,%esp
			break;
  8009ae:	e9 ce 00 00 00       	jmp    800a81 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8009b3:	83 ec 08             	sub    $0x8,%esp
  8009b6:	ff 75 0c             	pushl  0xc(%ebp)
  8009b9:	6a 30                	push   $0x30
  8009bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009be:	ff d0                	call   *%eax
  8009c0:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8009c3:	83 ec 08             	sub    $0x8,%esp
  8009c6:	ff 75 0c             	pushl  0xc(%ebp)
  8009c9:	6a 78                	push   $0x78
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	ff d0                	call   *%eax
  8009d0:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8009d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d6:	83 c0 04             	add    $0x4,%eax
  8009d9:	89 45 14             	mov    %eax,0x14(%ebp)
  8009dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8009df:	83 e8 04             	sub    $0x4,%eax
  8009e2:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8009e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009e7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009ee:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009f5:	eb 1f                	jmp    800a16 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009f7:	83 ec 08             	sub    $0x8,%esp
  8009fa:	ff 75 e8             	pushl  -0x18(%ebp)
  8009fd:	8d 45 14             	lea    0x14(%ebp),%eax
  800a00:	50                   	push   %eax
  800a01:	e8 e7 fb ff ff       	call   8005ed <getuint>
  800a06:	83 c4 10             	add    $0x10,%esp
  800a09:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a0c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a0f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a16:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a1d:	83 ec 04             	sub    $0x4,%esp
  800a20:	52                   	push   %edx
  800a21:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a24:	50                   	push   %eax
  800a25:	ff 75 f4             	pushl  -0xc(%ebp)
  800a28:	ff 75 f0             	pushl  -0x10(%ebp)
  800a2b:	ff 75 0c             	pushl  0xc(%ebp)
  800a2e:	ff 75 08             	pushl  0x8(%ebp)
  800a31:	e8 00 fb ff ff       	call   800536 <printnum>
  800a36:	83 c4 20             	add    $0x20,%esp
			break;
  800a39:	eb 46                	jmp    800a81 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a3b:	83 ec 08             	sub    $0x8,%esp
  800a3e:	ff 75 0c             	pushl  0xc(%ebp)
  800a41:	53                   	push   %ebx
  800a42:	8b 45 08             	mov    0x8(%ebp),%eax
  800a45:	ff d0                	call   *%eax
  800a47:	83 c4 10             	add    $0x10,%esp
			break;
  800a4a:	eb 35                	jmp    800a81 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a4c:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800a53:	eb 2c                	jmp    800a81 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a55:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800a5c:	eb 23                	jmp    800a81 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a5e:	83 ec 08             	sub    $0x8,%esp
  800a61:	ff 75 0c             	pushl  0xc(%ebp)
  800a64:	6a 25                	push   $0x25
  800a66:	8b 45 08             	mov    0x8(%ebp),%eax
  800a69:	ff d0                	call   *%eax
  800a6b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a6e:	ff 4d 10             	decl   0x10(%ebp)
  800a71:	eb 03                	jmp    800a76 <vprintfmt+0x3c3>
  800a73:	ff 4d 10             	decl   0x10(%ebp)
  800a76:	8b 45 10             	mov    0x10(%ebp),%eax
  800a79:	48                   	dec    %eax
  800a7a:	8a 00                	mov    (%eax),%al
  800a7c:	3c 25                	cmp    $0x25,%al
  800a7e:	75 f3                	jne    800a73 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a80:	90                   	nop
		}
	}
  800a81:	e9 35 fc ff ff       	jmp    8006bb <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a86:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a87:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a8a:	5b                   	pop    %ebx
  800a8b:	5e                   	pop    %esi
  800a8c:	5d                   	pop    %ebp
  800a8d:	c3                   	ret    

00800a8e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a8e:	55                   	push   %ebp
  800a8f:	89 e5                	mov    %esp,%ebp
  800a91:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a94:	8d 45 10             	lea    0x10(%ebp),%eax
  800a97:	83 c0 04             	add    $0x4,%eax
  800a9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a9d:	8b 45 10             	mov    0x10(%ebp),%eax
  800aa0:	ff 75 f4             	pushl  -0xc(%ebp)
  800aa3:	50                   	push   %eax
  800aa4:	ff 75 0c             	pushl  0xc(%ebp)
  800aa7:	ff 75 08             	pushl  0x8(%ebp)
  800aaa:	e8 04 fc ff ff       	call   8006b3 <vprintfmt>
  800aaf:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ab2:	90                   	nop
  800ab3:	c9                   	leave  
  800ab4:	c3                   	ret    

00800ab5 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ab5:	55                   	push   %ebp
  800ab6:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ab8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800abb:	8b 40 08             	mov    0x8(%eax),%eax
  800abe:	8d 50 01             	lea    0x1(%eax),%edx
  800ac1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac4:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ac7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aca:	8b 10                	mov    (%eax),%edx
  800acc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800acf:	8b 40 04             	mov    0x4(%eax),%eax
  800ad2:	39 c2                	cmp    %eax,%edx
  800ad4:	73 12                	jae    800ae8 <sprintputch+0x33>
		*b->buf++ = ch;
  800ad6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad9:	8b 00                	mov    (%eax),%eax
  800adb:	8d 48 01             	lea    0x1(%eax),%ecx
  800ade:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ae1:	89 0a                	mov    %ecx,(%edx)
  800ae3:	8b 55 08             	mov    0x8(%ebp),%edx
  800ae6:	88 10                	mov    %dl,(%eax)
}
  800ae8:	90                   	nop
  800ae9:	5d                   	pop    %ebp
  800aea:	c3                   	ret    

00800aeb <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800aeb:	55                   	push   %ebp
  800aec:	89 e5                	mov    %esp,%ebp
  800aee:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800af1:	8b 45 08             	mov    0x8(%ebp),%eax
  800af4:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800af7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800afa:	8d 50 ff             	lea    -0x1(%eax),%edx
  800afd:	8b 45 08             	mov    0x8(%ebp),%eax
  800b00:	01 d0                	add    %edx,%eax
  800b02:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b05:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b0c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b10:	74 06                	je     800b18 <vsnprintf+0x2d>
  800b12:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b16:	7f 07                	jg     800b1f <vsnprintf+0x34>
		return -E_INVAL;
  800b18:	b8 03 00 00 00       	mov    $0x3,%eax
  800b1d:	eb 20                	jmp    800b3f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b1f:	ff 75 14             	pushl  0x14(%ebp)
  800b22:	ff 75 10             	pushl  0x10(%ebp)
  800b25:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b28:	50                   	push   %eax
  800b29:	68 b5 0a 80 00       	push   $0x800ab5
  800b2e:	e8 80 fb ff ff       	call   8006b3 <vprintfmt>
  800b33:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b39:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b3f:	c9                   	leave  
  800b40:	c3                   	ret    

00800b41 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b41:	55                   	push   %ebp
  800b42:	89 e5                	mov    %esp,%ebp
  800b44:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b47:	8d 45 10             	lea    0x10(%ebp),%eax
  800b4a:	83 c0 04             	add    $0x4,%eax
  800b4d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b50:	8b 45 10             	mov    0x10(%ebp),%eax
  800b53:	ff 75 f4             	pushl  -0xc(%ebp)
  800b56:	50                   	push   %eax
  800b57:	ff 75 0c             	pushl  0xc(%ebp)
  800b5a:	ff 75 08             	pushl  0x8(%ebp)
  800b5d:	e8 89 ff ff ff       	call   800aeb <vsnprintf>
  800b62:	83 c4 10             	add    $0x10,%esp
  800b65:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b68:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b6b:	c9                   	leave  
  800b6c:	c3                   	ret    

00800b6d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b6d:	55                   	push   %ebp
  800b6e:	89 e5                	mov    %esp,%ebp
  800b70:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b73:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b7a:	eb 06                	jmp    800b82 <strlen+0x15>
		n++;
  800b7c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b7f:	ff 45 08             	incl   0x8(%ebp)
  800b82:	8b 45 08             	mov    0x8(%ebp),%eax
  800b85:	8a 00                	mov    (%eax),%al
  800b87:	84 c0                	test   %al,%al
  800b89:	75 f1                	jne    800b7c <strlen+0xf>
		n++;
	return n;
  800b8b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b8e:	c9                   	leave  
  800b8f:	c3                   	ret    

00800b90 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b90:	55                   	push   %ebp
  800b91:	89 e5                	mov    %esp,%ebp
  800b93:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b96:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b9d:	eb 09                	jmp    800ba8 <strnlen+0x18>
		n++;
  800b9f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ba2:	ff 45 08             	incl   0x8(%ebp)
  800ba5:	ff 4d 0c             	decl   0xc(%ebp)
  800ba8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800bac:	74 09                	je     800bb7 <strnlen+0x27>
  800bae:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb1:	8a 00                	mov    (%eax),%al
  800bb3:	84 c0                	test   %al,%al
  800bb5:	75 e8                	jne    800b9f <strnlen+0xf>
		n++;
	return n;
  800bb7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800bba:	c9                   	leave  
  800bbb:	c3                   	ret    

00800bbc <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800bbc:	55                   	push   %ebp
  800bbd:	89 e5                	mov    %esp,%ebp
  800bbf:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800bc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800bc8:	90                   	nop
  800bc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcc:	8d 50 01             	lea    0x1(%eax),%edx
  800bcf:	89 55 08             	mov    %edx,0x8(%ebp)
  800bd2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bd5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bd8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bdb:	8a 12                	mov    (%edx),%dl
  800bdd:	88 10                	mov    %dl,(%eax)
  800bdf:	8a 00                	mov    (%eax),%al
  800be1:	84 c0                	test   %al,%al
  800be3:	75 e4                	jne    800bc9 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800be5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800be8:	c9                   	leave  
  800be9:	c3                   	ret    

00800bea <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800bea:	55                   	push   %ebp
  800beb:	89 e5                	mov    %esp,%ebp
  800bed:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800bf6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800bfd:	eb 1f                	jmp    800c1e <strncpy+0x34>
		*dst++ = *src;
  800bff:	8b 45 08             	mov    0x8(%ebp),%eax
  800c02:	8d 50 01             	lea    0x1(%eax),%edx
  800c05:	89 55 08             	mov    %edx,0x8(%ebp)
  800c08:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c0b:	8a 12                	mov    (%edx),%dl
  800c0d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c12:	8a 00                	mov    (%eax),%al
  800c14:	84 c0                	test   %al,%al
  800c16:	74 03                	je     800c1b <strncpy+0x31>
			src++;
  800c18:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800c1b:	ff 45 fc             	incl   -0x4(%ebp)
  800c1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c21:	3b 45 10             	cmp    0x10(%ebp),%eax
  800c24:	72 d9                	jb     800bff <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800c26:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800c29:	c9                   	leave  
  800c2a:	c3                   	ret    

00800c2b <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800c2b:	55                   	push   %ebp
  800c2c:	89 e5                	mov    %esp,%ebp
  800c2e:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800c37:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c3b:	74 30                	je     800c6d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800c3d:	eb 16                	jmp    800c55 <strlcpy+0x2a>
			*dst++ = *src++;
  800c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c42:	8d 50 01             	lea    0x1(%eax),%edx
  800c45:	89 55 08             	mov    %edx,0x8(%ebp)
  800c48:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800c4e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800c51:	8a 12                	mov    (%edx),%dl
  800c53:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c55:	ff 4d 10             	decl   0x10(%ebp)
  800c58:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c5c:	74 09                	je     800c67 <strlcpy+0x3c>
  800c5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c61:	8a 00                	mov    (%eax),%al
  800c63:	84 c0                	test   %al,%al
  800c65:	75 d8                	jne    800c3f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c67:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c6d:	8b 55 08             	mov    0x8(%ebp),%edx
  800c70:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c73:	29 c2                	sub    %eax,%edx
  800c75:	89 d0                	mov    %edx,%eax
}
  800c77:	c9                   	leave  
  800c78:	c3                   	ret    

00800c79 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c79:	55                   	push   %ebp
  800c7a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c7c:	eb 06                	jmp    800c84 <strcmp+0xb>
		p++, q++;
  800c7e:	ff 45 08             	incl   0x8(%ebp)
  800c81:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c84:	8b 45 08             	mov    0x8(%ebp),%eax
  800c87:	8a 00                	mov    (%eax),%al
  800c89:	84 c0                	test   %al,%al
  800c8b:	74 0e                	je     800c9b <strcmp+0x22>
  800c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c90:	8a 10                	mov    (%eax),%dl
  800c92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c95:	8a 00                	mov    (%eax),%al
  800c97:	38 c2                	cmp    %al,%dl
  800c99:	74 e3                	je     800c7e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9e:	8a 00                	mov    (%eax),%al
  800ca0:	0f b6 d0             	movzbl %al,%edx
  800ca3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca6:	8a 00                	mov    (%eax),%al
  800ca8:	0f b6 c0             	movzbl %al,%eax
  800cab:	29 c2                	sub    %eax,%edx
  800cad:	89 d0                	mov    %edx,%eax
}
  800caf:	5d                   	pop    %ebp
  800cb0:	c3                   	ret    

00800cb1 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800cb1:	55                   	push   %ebp
  800cb2:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800cb4:	eb 09                	jmp    800cbf <strncmp+0xe>
		n--, p++, q++;
  800cb6:	ff 4d 10             	decl   0x10(%ebp)
  800cb9:	ff 45 08             	incl   0x8(%ebp)
  800cbc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800cbf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cc3:	74 17                	je     800cdc <strncmp+0x2b>
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	8a 00                	mov    (%eax),%al
  800cca:	84 c0                	test   %al,%al
  800ccc:	74 0e                	je     800cdc <strncmp+0x2b>
  800cce:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd1:	8a 10                	mov    (%eax),%dl
  800cd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd6:	8a 00                	mov    (%eax),%al
  800cd8:	38 c2                	cmp    %al,%dl
  800cda:	74 da                	je     800cb6 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800cdc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ce0:	75 07                	jne    800ce9 <strncmp+0x38>
		return 0;
  800ce2:	b8 00 00 00 00       	mov    $0x0,%eax
  800ce7:	eb 14                	jmp    800cfd <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cec:	8a 00                	mov    (%eax),%al
  800cee:	0f b6 d0             	movzbl %al,%edx
  800cf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf4:	8a 00                	mov    (%eax),%al
  800cf6:	0f b6 c0             	movzbl %al,%eax
  800cf9:	29 c2                	sub    %eax,%edx
  800cfb:	89 d0                	mov    %edx,%eax
}
  800cfd:	5d                   	pop    %ebp
  800cfe:	c3                   	ret    

00800cff <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800cff:	55                   	push   %ebp
  800d00:	89 e5                	mov    %esp,%ebp
  800d02:	83 ec 04             	sub    $0x4,%esp
  800d05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d08:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d0b:	eb 12                	jmp    800d1f <strchr+0x20>
		if (*s == c)
  800d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d10:	8a 00                	mov    (%eax),%al
  800d12:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d15:	75 05                	jne    800d1c <strchr+0x1d>
			return (char *) s;
  800d17:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1a:	eb 11                	jmp    800d2d <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800d1c:	ff 45 08             	incl   0x8(%ebp)
  800d1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d22:	8a 00                	mov    (%eax),%al
  800d24:	84 c0                	test   %al,%al
  800d26:	75 e5                	jne    800d0d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800d28:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800d2d:	c9                   	leave  
  800d2e:	c3                   	ret    

00800d2f <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800d2f:	55                   	push   %ebp
  800d30:	89 e5                	mov    %esp,%ebp
  800d32:	83 ec 04             	sub    $0x4,%esp
  800d35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d38:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d3b:	eb 0d                	jmp    800d4a <strfind+0x1b>
		if (*s == c)
  800d3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d40:	8a 00                	mov    (%eax),%al
  800d42:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d45:	74 0e                	je     800d55 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800d47:	ff 45 08             	incl   0x8(%ebp)
  800d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4d:	8a 00                	mov    (%eax),%al
  800d4f:	84 c0                	test   %al,%al
  800d51:	75 ea                	jne    800d3d <strfind+0xe>
  800d53:	eb 01                	jmp    800d56 <strfind+0x27>
		if (*s == c)
			break;
  800d55:	90                   	nop
	return (char *) s;
  800d56:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d59:	c9                   	leave  
  800d5a:	c3                   	ret    

00800d5b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d5b:	55                   	push   %ebp
  800d5c:	89 e5                	mov    %esp,%ebp
  800d5e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d61:	8b 45 08             	mov    0x8(%ebp),%eax
  800d64:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d67:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d6b:	76 63                	jbe    800dd0 <memset+0x75>
		uint64 data_block = c;
  800d6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d70:	99                   	cltd   
  800d71:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d74:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d7d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d81:	c1 e0 08             	shl    $0x8,%eax
  800d84:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d87:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d8d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d90:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d94:	c1 e0 10             	shl    $0x10,%eax
  800d97:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d9a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da3:	89 c2                	mov    %eax,%edx
  800da5:	b8 00 00 00 00       	mov    $0x0,%eax
  800daa:	09 45 f0             	or     %eax,-0x10(%ebp)
  800dad:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800db0:	eb 18                	jmp    800dca <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800db2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800db5:	8d 41 08             	lea    0x8(%ecx),%eax
  800db8:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800dbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dbe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dc1:	89 01                	mov    %eax,(%ecx)
  800dc3:	89 51 04             	mov    %edx,0x4(%ecx)
  800dc6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800dca:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dce:	77 e2                	ja     800db2 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800dd0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dd4:	74 23                	je     800df9 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800dd6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ddc:	eb 0e                	jmp    800dec <memset+0x91>
			*p8++ = (uint8)c;
  800dde:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800de1:	8d 50 01             	lea    0x1(%eax),%edx
  800de4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800de7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dea:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800dec:	8b 45 10             	mov    0x10(%ebp),%eax
  800def:	8d 50 ff             	lea    -0x1(%eax),%edx
  800df2:	89 55 10             	mov    %edx,0x10(%ebp)
  800df5:	85 c0                	test   %eax,%eax
  800df7:	75 e5                	jne    800dde <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800df9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dfc:	c9                   	leave  
  800dfd:	c3                   	ret    

00800dfe <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800dfe:	55                   	push   %ebp
  800dff:	89 e5                	mov    %esp,%ebp
  800e01:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e07:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800e10:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e14:	76 24                	jbe    800e3a <memcpy+0x3c>
		while(n >= 8){
  800e16:	eb 1c                	jmp    800e34 <memcpy+0x36>
			*d64 = *s64;
  800e18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1b:	8b 50 04             	mov    0x4(%eax),%edx
  800e1e:	8b 00                	mov    (%eax),%eax
  800e20:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800e23:	89 01                	mov    %eax,(%ecx)
  800e25:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800e28:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800e2c:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800e30:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800e34:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e38:	77 de                	ja     800e18 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800e3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e3e:	74 31                	je     800e71 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800e40:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e43:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800e46:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e49:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800e4c:	eb 16                	jmp    800e64 <memcpy+0x66>
			*d8++ = *s8++;
  800e4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e51:	8d 50 01             	lea    0x1(%eax),%edx
  800e54:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e57:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e5a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e5d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e60:	8a 12                	mov    (%edx),%dl
  800e62:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e64:	8b 45 10             	mov    0x10(%ebp),%eax
  800e67:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e6a:	89 55 10             	mov    %edx,0x10(%ebp)
  800e6d:	85 c0                	test   %eax,%eax
  800e6f:	75 dd                	jne    800e4e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e74:	c9                   	leave  
  800e75:	c3                   	ret    

00800e76 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e76:	55                   	push   %ebp
  800e77:	89 e5                	mov    %esp,%ebp
  800e79:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e82:	8b 45 08             	mov    0x8(%ebp),%eax
  800e85:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e88:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e8b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e8e:	73 50                	jae    800ee0 <memmove+0x6a>
  800e90:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e93:	8b 45 10             	mov    0x10(%ebp),%eax
  800e96:	01 d0                	add    %edx,%eax
  800e98:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e9b:	76 43                	jbe    800ee0 <memmove+0x6a>
		s += n;
  800e9d:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea0:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800ea3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea6:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ea9:	eb 10                	jmp    800ebb <memmove+0x45>
			*--d = *--s;
  800eab:	ff 4d f8             	decl   -0x8(%ebp)
  800eae:	ff 4d fc             	decl   -0x4(%ebp)
  800eb1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eb4:	8a 10                	mov    (%eax),%dl
  800eb6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb9:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800ebb:	8b 45 10             	mov    0x10(%ebp),%eax
  800ebe:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ec1:	89 55 10             	mov    %edx,0x10(%ebp)
  800ec4:	85 c0                	test   %eax,%eax
  800ec6:	75 e3                	jne    800eab <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800ec8:	eb 23                	jmp    800eed <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800eca:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ecd:	8d 50 01             	lea    0x1(%eax),%edx
  800ed0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ed3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ed6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800edc:	8a 12                	mov    (%edx),%dl
  800ede:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800ee0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ee6:	89 55 10             	mov    %edx,0x10(%ebp)
  800ee9:	85 c0                	test   %eax,%eax
  800eeb:	75 dd                	jne    800eca <memmove+0x54>
			*d++ = *s++;

	return dst;
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ef0:	c9                   	leave  
  800ef1:	c3                   	ret    

00800ef2 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ef2:	55                   	push   %ebp
  800ef3:	89 e5                	mov    %esp,%ebp
  800ef5:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  800efb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800efe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f01:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800f04:	eb 2a                	jmp    800f30 <memcmp+0x3e>
		if (*s1 != *s2)
  800f06:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f09:	8a 10                	mov    (%eax),%dl
  800f0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f0e:	8a 00                	mov    (%eax),%al
  800f10:	38 c2                	cmp    %al,%dl
  800f12:	74 16                	je     800f2a <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800f14:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f17:	8a 00                	mov    (%eax),%al
  800f19:	0f b6 d0             	movzbl %al,%edx
  800f1c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f1f:	8a 00                	mov    (%eax),%al
  800f21:	0f b6 c0             	movzbl %al,%eax
  800f24:	29 c2                	sub    %eax,%edx
  800f26:	89 d0                	mov    %edx,%eax
  800f28:	eb 18                	jmp    800f42 <memcmp+0x50>
		s1++, s2++;
  800f2a:	ff 45 fc             	incl   -0x4(%ebp)
  800f2d:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800f30:	8b 45 10             	mov    0x10(%ebp),%eax
  800f33:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f36:	89 55 10             	mov    %edx,0x10(%ebp)
  800f39:	85 c0                	test   %eax,%eax
  800f3b:	75 c9                	jne    800f06 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800f3d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f42:	c9                   	leave  
  800f43:	c3                   	ret    

00800f44 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800f44:	55                   	push   %ebp
  800f45:	89 e5                	mov    %esp,%ebp
  800f47:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800f4a:	8b 55 08             	mov    0x8(%ebp),%edx
  800f4d:	8b 45 10             	mov    0x10(%ebp),%eax
  800f50:	01 d0                	add    %edx,%eax
  800f52:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f55:	eb 15                	jmp    800f6c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f57:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5a:	8a 00                	mov    (%eax),%al
  800f5c:	0f b6 d0             	movzbl %al,%edx
  800f5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f62:	0f b6 c0             	movzbl %al,%eax
  800f65:	39 c2                	cmp    %eax,%edx
  800f67:	74 0d                	je     800f76 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f69:	ff 45 08             	incl   0x8(%ebp)
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f72:	72 e3                	jb     800f57 <memfind+0x13>
  800f74:	eb 01                	jmp    800f77 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f76:	90                   	nop
	return (void *) s;
  800f77:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f7a:	c9                   	leave  
  800f7b:	c3                   	ret    

00800f7c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f7c:	55                   	push   %ebp
  800f7d:	89 e5                	mov    %esp,%ebp
  800f7f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f82:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f89:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f90:	eb 03                	jmp    800f95 <strtol+0x19>
		s++;
  800f92:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f95:	8b 45 08             	mov    0x8(%ebp),%eax
  800f98:	8a 00                	mov    (%eax),%al
  800f9a:	3c 20                	cmp    $0x20,%al
  800f9c:	74 f4                	je     800f92 <strtol+0x16>
  800f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa1:	8a 00                	mov    (%eax),%al
  800fa3:	3c 09                	cmp    $0x9,%al
  800fa5:	74 eb                	je     800f92 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	3c 2b                	cmp    $0x2b,%al
  800fae:	75 05                	jne    800fb5 <strtol+0x39>
		s++;
  800fb0:	ff 45 08             	incl   0x8(%ebp)
  800fb3:	eb 13                	jmp    800fc8 <strtol+0x4c>
	else if (*s == '-')
  800fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb8:	8a 00                	mov    (%eax),%al
  800fba:	3c 2d                	cmp    $0x2d,%al
  800fbc:	75 0a                	jne    800fc8 <strtol+0x4c>
		s++, neg = 1;
  800fbe:	ff 45 08             	incl   0x8(%ebp)
  800fc1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800fc8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcc:	74 06                	je     800fd4 <strtol+0x58>
  800fce:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800fd2:	75 20                	jne    800ff4 <strtol+0x78>
  800fd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd7:	8a 00                	mov    (%eax),%al
  800fd9:	3c 30                	cmp    $0x30,%al
  800fdb:	75 17                	jne    800ff4 <strtol+0x78>
  800fdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe0:	40                   	inc    %eax
  800fe1:	8a 00                	mov    (%eax),%al
  800fe3:	3c 78                	cmp    $0x78,%al
  800fe5:	75 0d                	jne    800ff4 <strtol+0x78>
		s += 2, base = 16;
  800fe7:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800feb:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800ff2:	eb 28                	jmp    80101c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800ff4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff8:	75 15                	jne    80100f <strtol+0x93>
  800ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffd:	8a 00                	mov    (%eax),%al
  800fff:	3c 30                	cmp    $0x30,%al
  801001:	75 0c                	jne    80100f <strtol+0x93>
		s++, base = 8;
  801003:	ff 45 08             	incl   0x8(%ebp)
  801006:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80100d:	eb 0d                	jmp    80101c <strtol+0xa0>
	else if (base == 0)
  80100f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801013:	75 07                	jne    80101c <strtol+0xa0>
		base = 10;
  801015:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80101c:	8b 45 08             	mov    0x8(%ebp),%eax
  80101f:	8a 00                	mov    (%eax),%al
  801021:	3c 2f                	cmp    $0x2f,%al
  801023:	7e 19                	jle    80103e <strtol+0xc2>
  801025:	8b 45 08             	mov    0x8(%ebp),%eax
  801028:	8a 00                	mov    (%eax),%al
  80102a:	3c 39                	cmp    $0x39,%al
  80102c:	7f 10                	jg     80103e <strtol+0xc2>
			dig = *s - '0';
  80102e:	8b 45 08             	mov    0x8(%ebp),%eax
  801031:	8a 00                	mov    (%eax),%al
  801033:	0f be c0             	movsbl %al,%eax
  801036:	83 e8 30             	sub    $0x30,%eax
  801039:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80103c:	eb 42                	jmp    801080 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80103e:	8b 45 08             	mov    0x8(%ebp),%eax
  801041:	8a 00                	mov    (%eax),%al
  801043:	3c 60                	cmp    $0x60,%al
  801045:	7e 19                	jle    801060 <strtol+0xe4>
  801047:	8b 45 08             	mov    0x8(%ebp),%eax
  80104a:	8a 00                	mov    (%eax),%al
  80104c:	3c 7a                	cmp    $0x7a,%al
  80104e:	7f 10                	jg     801060 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801050:	8b 45 08             	mov    0x8(%ebp),%eax
  801053:	8a 00                	mov    (%eax),%al
  801055:	0f be c0             	movsbl %al,%eax
  801058:	83 e8 57             	sub    $0x57,%eax
  80105b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80105e:	eb 20                	jmp    801080 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801060:	8b 45 08             	mov    0x8(%ebp),%eax
  801063:	8a 00                	mov    (%eax),%al
  801065:	3c 40                	cmp    $0x40,%al
  801067:	7e 39                	jle    8010a2 <strtol+0x126>
  801069:	8b 45 08             	mov    0x8(%ebp),%eax
  80106c:	8a 00                	mov    (%eax),%al
  80106e:	3c 5a                	cmp    $0x5a,%al
  801070:	7f 30                	jg     8010a2 <strtol+0x126>
			dig = *s - 'A' + 10;
  801072:	8b 45 08             	mov    0x8(%ebp),%eax
  801075:	8a 00                	mov    (%eax),%al
  801077:	0f be c0             	movsbl %al,%eax
  80107a:	83 e8 37             	sub    $0x37,%eax
  80107d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801080:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801083:	3b 45 10             	cmp    0x10(%ebp),%eax
  801086:	7d 19                	jge    8010a1 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801088:	ff 45 08             	incl   0x8(%ebp)
  80108b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801092:	89 c2                	mov    %eax,%edx
  801094:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801097:	01 d0                	add    %edx,%eax
  801099:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80109c:	e9 7b ff ff ff       	jmp    80101c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8010a1:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8010a2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8010a6:	74 08                	je     8010b0 <strtol+0x134>
		*endptr = (char *) s;
  8010a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8010ae:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8010b0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010b4:	74 07                	je     8010bd <strtol+0x141>
  8010b6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b9:	f7 d8                	neg    %eax
  8010bb:	eb 03                	jmp    8010c0 <strtol+0x144>
  8010bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8010c0:	c9                   	leave  
  8010c1:	c3                   	ret    

008010c2 <ltostr>:

void
ltostr(long value, char *str)
{
  8010c2:	55                   	push   %ebp
  8010c3:	89 e5                	mov    %esp,%ebp
  8010c5:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8010c8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8010cf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8010d6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010da:	79 13                	jns    8010ef <ltostr+0x2d>
	{
		neg = 1;
  8010dc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8010e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e6:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8010e9:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8010ec:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8010ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f2:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010f7:	99                   	cltd   
  8010f8:	f7 f9                	idiv   %ecx
  8010fa:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801100:	8d 50 01             	lea    0x1(%eax),%edx
  801103:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801106:	89 c2                	mov    %eax,%edx
  801108:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110b:	01 d0                	add    %edx,%eax
  80110d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801110:	83 c2 30             	add    $0x30,%edx
  801113:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801115:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801118:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80111d:	f7 e9                	imul   %ecx
  80111f:	c1 fa 02             	sar    $0x2,%edx
  801122:	89 c8                	mov    %ecx,%eax
  801124:	c1 f8 1f             	sar    $0x1f,%eax
  801127:	29 c2                	sub    %eax,%edx
  801129:	89 d0                	mov    %edx,%eax
  80112b:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80112e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801132:	75 bb                	jne    8010ef <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801134:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80113b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113e:	48                   	dec    %eax
  80113f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801142:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801146:	74 3d                	je     801185 <ltostr+0xc3>
		start = 1 ;
  801148:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80114f:	eb 34                	jmp    801185 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801151:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801154:	8b 45 0c             	mov    0xc(%ebp),%eax
  801157:	01 d0                	add    %edx,%eax
  801159:	8a 00                	mov    (%eax),%al
  80115b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80115e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801161:	8b 45 0c             	mov    0xc(%ebp),%eax
  801164:	01 c2                	add    %eax,%edx
  801166:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801169:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116c:	01 c8                	add    %ecx,%eax
  80116e:	8a 00                	mov    (%eax),%al
  801170:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801172:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801175:	8b 45 0c             	mov    0xc(%ebp),%eax
  801178:	01 c2                	add    %eax,%edx
  80117a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80117d:	88 02                	mov    %al,(%edx)
		start++ ;
  80117f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801182:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801185:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801188:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80118b:	7c c4                	jl     801151 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80118d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801190:	8b 45 0c             	mov    0xc(%ebp),%eax
  801193:	01 d0                	add    %edx,%eax
  801195:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801198:	90                   	nop
  801199:	c9                   	leave  
  80119a:	c3                   	ret    

0080119b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80119b:	55                   	push   %ebp
  80119c:	89 e5                	mov    %esp,%ebp
  80119e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8011a1:	ff 75 08             	pushl  0x8(%ebp)
  8011a4:	e8 c4 f9 ff ff       	call   800b6d <strlen>
  8011a9:	83 c4 04             	add    $0x4,%esp
  8011ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8011af:	ff 75 0c             	pushl  0xc(%ebp)
  8011b2:	e8 b6 f9 ff ff       	call   800b6d <strlen>
  8011b7:	83 c4 04             	add    $0x4,%esp
  8011ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8011bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8011c4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011cb:	eb 17                	jmp    8011e4 <strcconcat+0x49>
		final[s] = str1[s] ;
  8011cd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d3:	01 c2                	add    %eax,%edx
  8011d5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8011d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011db:	01 c8                	add    %ecx,%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8011e1:	ff 45 fc             	incl   -0x4(%ebp)
  8011e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8011ea:	7c e1                	jl     8011cd <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8011ec:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8011f3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011fa:	eb 1f                	jmp    80121b <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ff:	8d 50 01             	lea    0x1(%eax),%edx
  801202:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801205:	89 c2                	mov    %eax,%edx
  801207:	8b 45 10             	mov    0x10(%ebp),%eax
  80120a:	01 c2                	add    %eax,%edx
  80120c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80120f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801212:	01 c8                	add    %ecx,%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801218:	ff 45 f8             	incl   -0x8(%ebp)
  80121b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801221:	7c d9                	jl     8011fc <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801223:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801226:	8b 45 10             	mov    0x10(%ebp),%eax
  801229:	01 d0                	add    %edx,%eax
  80122b:	c6 00 00             	movb   $0x0,(%eax)
}
  80122e:	90                   	nop
  80122f:	c9                   	leave  
  801230:	c3                   	ret    

00801231 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801231:	55                   	push   %ebp
  801232:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801234:	8b 45 14             	mov    0x14(%ebp),%eax
  801237:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80123d:	8b 45 14             	mov    0x14(%ebp),%eax
  801240:	8b 00                	mov    (%eax),%eax
  801242:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801249:	8b 45 10             	mov    0x10(%ebp),%eax
  80124c:	01 d0                	add    %edx,%eax
  80124e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801254:	eb 0c                	jmp    801262 <strsplit+0x31>
			*string++ = 0;
  801256:	8b 45 08             	mov    0x8(%ebp),%eax
  801259:	8d 50 01             	lea    0x1(%eax),%edx
  80125c:	89 55 08             	mov    %edx,0x8(%ebp)
  80125f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	8a 00                	mov    (%eax),%al
  801267:	84 c0                	test   %al,%al
  801269:	74 18                	je     801283 <strsplit+0x52>
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	8a 00                	mov    (%eax),%al
  801270:	0f be c0             	movsbl %al,%eax
  801273:	50                   	push   %eax
  801274:	ff 75 0c             	pushl  0xc(%ebp)
  801277:	e8 83 fa ff ff       	call   800cff <strchr>
  80127c:	83 c4 08             	add    $0x8,%esp
  80127f:	85 c0                	test   %eax,%eax
  801281:	75 d3                	jne    801256 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801283:	8b 45 08             	mov    0x8(%ebp),%eax
  801286:	8a 00                	mov    (%eax),%al
  801288:	84 c0                	test   %al,%al
  80128a:	74 5a                	je     8012e6 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80128c:	8b 45 14             	mov    0x14(%ebp),%eax
  80128f:	8b 00                	mov    (%eax),%eax
  801291:	83 f8 0f             	cmp    $0xf,%eax
  801294:	75 07                	jne    80129d <strsplit+0x6c>
		{
			return 0;
  801296:	b8 00 00 00 00       	mov    $0x0,%eax
  80129b:	eb 66                	jmp    801303 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80129d:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a0:	8b 00                	mov    (%eax),%eax
  8012a2:	8d 48 01             	lea    0x1(%eax),%ecx
  8012a5:	8b 55 14             	mov    0x14(%ebp),%edx
  8012a8:	89 0a                	mov    %ecx,(%edx)
  8012aa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b4:	01 c2                	add    %eax,%edx
  8012b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b9:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8012bb:	eb 03                	jmp    8012c0 <strsplit+0x8f>
			string++;
  8012bd:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	8a 00                	mov    (%eax),%al
  8012c5:	84 c0                	test   %al,%al
  8012c7:	74 8b                	je     801254 <strsplit+0x23>
  8012c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cc:	8a 00                	mov    (%eax),%al
  8012ce:	0f be c0             	movsbl %al,%eax
  8012d1:	50                   	push   %eax
  8012d2:	ff 75 0c             	pushl  0xc(%ebp)
  8012d5:	e8 25 fa ff ff       	call   800cff <strchr>
  8012da:	83 c4 08             	add    $0x8,%esp
  8012dd:	85 c0                	test   %eax,%eax
  8012df:	74 dc                	je     8012bd <strsplit+0x8c>
			string++;
	}
  8012e1:	e9 6e ff ff ff       	jmp    801254 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8012e6:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8012e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8012ea:	8b 00                	mov    (%eax),%eax
  8012ec:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8012f6:	01 d0                	add    %edx,%eax
  8012f8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012fe:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801303:	c9                   	leave  
  801304:	c3                   	ret    

00801305 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801305:	55                   	push   %ebp
  801306:	89 e5                	mov    %esp,%ebp
  801308:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80130b:	8b 45 08             	mov    0x8(%ebp),%eax
  80130e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801311:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801318:	eb 4a                	jmp    801364 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80131a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80131d:	8b 45 08             	mov    0x8(%ebp),%eax
  801320:	01 c2                	add    %eax,%edx
  801322:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801325:	8b 45 0c             	mov    0xc(%ebp),%eax
  801328:	01 c8                	add    %ecx,%eax
  80132a:	8a 00                	mov    (%eax),%al
  80132c:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80132e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801331:	8b 45 0c             	mov    0xc(%ebp),%eax
  801334:	01 d0                	add    %edx,%eax
  801336:	8a 00                	mov    (%eax),%al
  801338:	3c 40                	cmp    $0x40,%al
  80133a:	7e 25                	jle    801361 <str2lower+0x5c>
  80133c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801342:	01 d0                	add    %edx,%eax
  801344:	8a 00                	mov    (%eax),%al
  801346:	3c 5a                	cmp    $0x5a,%al
  801348:	7f 17                	jg     801361 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80134a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80134d:	8b 45 08             	mov    0x8(%ebp),%eax
  801350:	01 d0                	add    %edx,%eax
  801352:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801355:	8b 55 08             	mov    0x8(%ebp),%edx
  801358:	01 ca                	add    %ecx,%edx
  80135a:	8a 12                	mov    (%edx),%dl
  80135c:	83 c2 20             	add    $0x20,%edx
  80135f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801361:	ff 45 fc             	incl   -0x4(%ebp)
  801364:	ff 75 0c             	pushl  0xc(%ebp)
  801367:	e8 01 f8 ff ff       	call   800b6d <strlen>
  80136c:	83 c4 04             	add    $0x4,%esp
  80136f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801372:	7f a6                	jg     80131a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801374:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801377:	c9                   	leave  
  801378:	c3                   	ret    

00801379 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801379:	55                   	push   %ebp
  80137a:	89 e5                	mov    %esp,%ebp
  80137c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80137f:	a1 08 30 80 00       	mov    0x803008,%eax
  801384:	85 c0                	test   %eax,%eax
  801386:	74 2d                	je     8013b5 <uheap_init+0x3c>
	{
		buddy_init();
  801388:	e8 87 06 00 00       	call   801a14 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80138d:	e8 31 05 00 00       	call   8018c3 <sys_get_uheap_strategy>
  801392:	a3 48 30 80 00       	mov    %eax,0x803048
		uheapPageAllocStart = USER_HEAP_START;
  801397:	c7 05 20 31 80 00 00 	movl   $0x80000000,0x803120
  80139e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8013a1:	c7 05 4c 30 80 00 00 	movl   $0x80000000,0x80304c
  8013a8:	00 00 80 
		__firstTimeFlag = 0;
  8013ab:	c7 05 08 30 80 00 00 	movl   $0x0,0x803008
  8013b2:	00 00 00 
	}
}
  8013b5:	90                   	nop
  8013b6:	c9                   	leave  
  8013b7:	c3                   	ret    

008013b8 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8013b8:	55                   	push   %ebp
  8013b9:	89 e5                	mov    %esp,%ebp
  8013bb:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  8013be:	83 ec 04             	sub    $0x4,%esp
  8013c1:	68 c8 2b 80 00       	push   $0x802bc8
  8013c6:	6a 25                	push   $0x25
  8013c8:	68 f9 2b 80 00       	push   $0x802bf9
  8013cd:	e8 6d 0d 00 00       	call   80213f <_panic>

008013d2 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8013d2:	55                   	push   %ebp
  8013d3:	89 e5                	mov    %esp,%ebp
  8013d5:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  8013d8:	83 ec 04             	sub    $0x4,%esp
  8013db:	68 08 2c 80 00       	push   $0x802c08
  8013e0:	6a 2f                	push   $0x2f
  8013e2:	68 f9 2b 80 00       	push   $0x802bf9
  8013e7:	e8 53 0d 00 00       	call   80213f <_panic>

008013ec <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8013ec:	55                   	push   %ebp
  8013ed:	89 e5                	mov    %esp,%ebp
  8013ef:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8013f2:	e8 82 ff ff ff       	call   801379 <uheap_init>
	if (size == 0) return NULL ;
  8013f7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013fb:	75 07                	jne    801404 <malloc+0x18>
  8013fd:	b8 00 00 00 00       	mov    $0x0,%eax
  801402:	eb 14                	jmp    801418 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801404:	83 ec 04             	sub    $0x4,%esp
  801407:	68 3c 2c 80 00       	push   $0x802c3c
  80140c:	6a 43                	push   $0x43
  80140e:	68 f9 2b 80 00       	push   $0x802bf9
  801413:	e8 27 0d 00 00       	call   80213f <_panic>
}
  801418:	c9                   	leave  
  801419:	c3                   	ret    

0080141a <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80141a:	55                   	push   %ebp
  80141b:	89 e5                	mov    %esp,%ebp
  80141d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801420:	83 ec 04             	sub    $0x4,%esp
  801423:	68 64 2c 80 00       	push   $0x802c64
  801428:	6a 4e                	push   $0x4e
  80142a:	68 f9 2b 80 00       	push   $0x802bf9
  80142f:	e8 0b 0d 00 00       	call   80213f <_panic>

00801434 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801434:	55                   	push   %ebp
  801435:	89 e5                	mov    %esp,%ebp
  801437:	83 ec 18             	sub    $0x18,%esp
  80143a:	8b 45 10             	mov    0x10(%ebp),%eax
  80143d:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801440:	e8 34 ff ff ff       	call   801379 <uheap_init>
	if (size == 0) return NULL ;
  801445:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801449:	75 07                	jne    801452 <smalloc+0x1e>
  80144b:	b8 00 00 00 00       	mov    $0x0,%eax
  801450:	eb 14                	jmp    801466 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801452:	83 ec 04             	sub    $0x4,%esp
  801455:	68 88 2c 80 00       	push   $0x802c88
  80145a:	6a 5f                	push   $0x5f
  80145c:	68 f9 2b 80 00       	push   $0x802bf9
  801461:	e8 d9 0c 00 00       	call   80213f <_panic>
}
  801466:	c9                   	leave  
  801467:	c3                   	ret    

00801468 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801468:	55                   	push   %ebp
  801469:	89 e5                	mov    %esp,%ebp
  80146b:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80146e:	e8 06 ff ff ff       	call   801379 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801473:	83 ec 04             	sub    $0x4,%esp
  801476:	68 b0 2c 80 00       	push   $0x802cb0
  80147b:	6a 6f                	push   $0x6f
  80147d:	68 f9 2b 80 00       	push   $0x802bf9
  801482:	e8 b8 0c 00 00       	call   80213f <_panic>

00801487 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801487:	55                   	push   %ebp
  801488:	89 e5                	mov    %esp,%ebp
  80148a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80148d:	83 ec 04             	sub    $0x4,%esp
  801490:	68 d4 2c 80 00       	push   $0x802cd4
  801495:	6a 7e                	push   $0x7e
  801497:	68 f9 2b 80 00       	push   $0x802bf9
  80149c:	e8 9e 0c 00 00       	call   80213f <_panic>

008014a1 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8014a1:	55                   	push   %ebp
  8014a2:	89 e5                	mov    %esp,%ebp
  8014a4:	57                   	push   %edi
  8014a5:	56                   	push   %esi
  8014a6:	53                   	push   %ebx
  8014a7:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8014aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014b0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8014b3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8014b6:	8b 7d 18             	mov    0x18(%ebp),%edi
  8014b9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8014bc:	cd 30                	int    $0x30
  8014be:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8014c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8014c4:	83 c4 10             	add    $0x10,%esp
  8014c7:	5b                   	pop    %ebx
  8014c8:	5e                   	pop    %esi
  8014c9:	5f                   	pop    %edi
  8014ca:	5d                   	pop    %ebp
  8014cb:	c3                   	ret    

008014cc <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8014cc:	55                   	push   %ebp
  8014cd:	89 e5                	mov    %esp,%ebp
  8014cf:	83 ec 04             	sub    $0x4,%esp
  8014d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8014d8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014db:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014df:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e2:	6a 00                	push   $0x0
  8014e4:	51                   	push   %ecx
  8014e5:	52                   	push   %edx
  8014e6:	ff 75 0c             	pushl  0xc(%ebp)
  8014e9:	50                   	push   %eax
  8014ea:	6a 00                	push   $0x0
  8014ec:	e8 b0 ff ff ff       	call   8014a1 <syscall>
  8014f1:	83 c4 18             	add    $0x18,%esp
}
  8014f4:	90                   	nop
  8014f5:	c9                   	leave  
  8014f6:	c3                   	ret    

008014f7 <sys_cgetc>:

int
sys_cgetc(void)
{
  8014f7:	55                   	push   %ebp
  8014f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8014fa:	6a 00                	push   $0x0
  8014fc:	6a 00                	push   $0x0
  8014fe:	6a 00                	push   $0x0
  801500:	6a 00                	push   $0x0
  801502:	6a 00                	push   $0x0
  801504:	6a 02                	push   $0x2
  801506:	e8 96 ff ff ff       	call   8014a1 <syscall>
  80150b:	83 c4 18             	add    $0x18,%esp
}
  80150e:	c9                   	leave  
  80150f:	c3                   	ret    

00801510 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801510:	55                   	push   %ebp
  801511:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801513:	6a 00                	push   $0x0
  801515:	6a 00                	push   $0x0
  801517:	6a 00                	push   $0x0
  801519:	6a 00                	push   $0x0
  80151b:	6a 00                	push   $0x0
  80151d:	6a 03                	push   $0x3
  80151f:	e8 7d ff ff ff       	call   8014a1 <syscall>
  801524:	83 c4 18             	add    $0x18,%esp
}
  801527:	90                   	nop
  801528:	c9                   	leave  
  801529:	c3                   	ret    

0080152a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80152a:	55                   	push   %ebp
  80152b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80152d:	6a 00                	push   $0x0
  80152f:	6a 00                	push   $0x0
  801531:	6a 00                	push   $0x0
  801533:	6a 00                	push   $0x0
  801535:	6a 00                	push   $0x0
  801537:	6a 04                	push   $0x4
  801539:	e8 63 ff ff ff       	call   8014a1 <syscall>
  80153e:	83 c4 18             	add    $0x18,%esp
}
  801541:	90                   	nop
  801542:	c9                   	leave  
  801543:	c3                   	ret    

00801544 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801544:	55                   	push   %ebp
  801545:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801547:	8b 55 0c             	mov    0xc(%ebp),%edx
  80154a:	8b 45 08             	mov    0x8(%ebp),%eax
  80154d:	6a 00                	push   $0x0
  80154f:	6a 00                	push   $0x0
  801551:	6a 00                	push   $0x0
  801553:	52                   	push   %edx
  801554:	50                   	push   %eax
  801555:	6a 08                	push   $0x8
  801557:	e8 45 ff ff ff       	call   8014a1 <syscall>
  80155c:	83 c4 18             	add    $0x18,%esp
}
  80155f:	c9                   	leave  
  801560:	c3                   	ret    

00801561 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801561:	55                   	push   %ebp
  801562:	89 e5                	mov    %esp,%ebp
  801564:	56                   	push   %esi
  801565:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801566:	8b 75 18             	mov    0x18(%ebp),%esi
  801569:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80156c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80156f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801572:	8b 45 08             	mov    0x8(%ebp),%eax
  801575:	56                   	push   %esi
  801576:	53                   	push   %ebx
  801577:	51                   	push   %ecx
  801578:	52                   	push   %edx
  801579:	50                   	push   %eax
  80157a:	6a 09                	push   $0x9
  80157c:	e8 20 ff ff ff       	call   8014a1 <syscall>
  801581:	83 c4 18             	add    $0x18,%esp
}
  801584:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801587:	5b                   	pop    %ebx
  801588:	5e                   	pop    %esi
  801589:	5d                   	pop    %ebp
  80158a:	c3                   	ret    

0080158b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80158b:	55                   	push   %ebp
  80158c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80158e:	6a 00                	push   $0x0
  801590:	6a 00                	push   $0x0
  801592:	6a 00                	push   $0x0
  801594:	6a 00                	push   $0x0
  801596:	ff 75 08             	pushl  0x8(%ebp)
  801599:	6a 0a                	push   $0xa
  80159b:	e8 01 ff ff ff       	call   8014a1 <syscall>
  8015a0:	83 c4 18             	add    $0x18,%esp
}
  8015a3:	c9                   	leave  
  8015a4:	c3                   	ret    

008015a5 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8015a5:	55                   	push   %ebp
  8015a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8015a8:	6a 00                	push   $0x0
  8015aa:	6a 00                	push   $0x0
  8015ac:	6a 00                	push   $0x0
  8015ae:	ff 75 0c             	pushl  0xc(%ebp)
  8015b1:	ff 75 08             	pushl  0x8(%ebp)
  8015b4:	6a 0b                	push   $0xb
  8015b6:	e8 e6 fe ff ff       	call   8014a1 <syscall>
  8015bb:	83 c4 18             	add    $0x18,%esp
}
  8015be:	c9                   	leave  
  8015bf:	c3                   	ret    

008015c0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8015c0:	55                   	push   %ebp
  8015c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 0c                	push   $0xc
  8015cf:	e8 cd fe ff ff       	call   8014a1 <syscall>
  8015d4:	83 c4 18             	add    $0x18,%esp
}
  8015d7:	c9                   	leave  
  8015d8:	c3                   	ret    

008015d9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8015d9:	55                   	push   %ebp
  8015da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 0d                	push   $0xd
  8015e8:	e8 b4 fe ff ff       	call   8014a1 <syscall>
  8015ed:	83 c4 18             	add    $0x18,%esp
}
  8015f0:	c9                   	leave  
  8015f1:	c3                   	ret    

008015f2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8015f2:	55                   	push   %ebp
  8015f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 0e                	push   $0xe
  801601:	e8 9b fe ff ff       	call   8014a1 <syscall>
  801606:	83 c4 18             	add    $0x18,%esp
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 0f                	push   $0xf
  80161a:	e8 82 fe ff ff       	call   8014a1 <syscall>
  80161f:	83 c4 18             	add    $0x18,%esp
}
  801622:	c9                   	leave  
  801623:	c3                   	ret    

00801624 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801624:	55                   	push   %ebp
  801625:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	ff 75 08             	pushl  0x8(%ebp)
  801632:	6a 10                	push   $0x10
  801634:	e8 68 fe ff ff       	call   8014a1 <syscall>
  801639:	83 c4 18             	add    $0x18,%esp
}
  80163c:	c9                   	leave  
  80163d:	c3                   	ret    

0080163e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80163e:	55                   	push   %ebp
  80163f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801641:	6a 00                	push   $0x0
  801643:	6a 00                	push   $0x0
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 11                	push   $0x11
  80164d:	e8 4f fe ff ff       	call   8014a1 <syscall>
  801652:	83 c4 18             	add    $0x18,%esp
}
  801655:	90                   	nop
  801656:	c9                   	leave  
  801657:	c3                   	ret    

00801658 <sys_cputc>:

void
sys_cputc(const char c)
{
  801658:	55                   	push   %ebp
  801659:	89 e5                	mov    %esp,%ebp
  80165b:	83 ec 04             	sub    $0x4,%esp
  80165e:	8b 45 08             	mov    0x8(%ebp),%eax
  801661:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801664:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801668:	6a 00                	push   $0x0
  80166a:	6a 00                	push   $0x0
  80166c:	6a 00                	push   $0x0
  80166e:	6a 00                	push   $0x0
  801670:	50                   	push   %eax
  801671:	6a 01                	push   $0x1
  801673:	e8 29 fe ff ff       	call   8014a1 <syscall>
  801678:	83 c4 18             	add    $0x18,%esp
}
  80167b:	90                   	nop
  80167c:	c9                   	leave  
  80167d:	c3                   	ret    

0080167e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80167e:	55                   	push   %ebp
  80167f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801681:	6a 00                	push   $0x0
  801683:	6a 00                	push   $0x0
  801685:	6a 00                	push   $0x0
  801687:	6a 00                	push   $0x0
  801689:	6a 00                	push   $0x0
  80168b:	6a 14                	push   $0x14
  80168d:	e8 0f fe ff ff       	call   8014a1 <syscall>
  801692:	83 c4 18             	add    $0x18,%esp
}
  801695:	90                   	nop
  801696:	c9                   	leave  
  801697:	c3                   	ret    

00801698 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801698:	55                   	push   %ebp
  801699:	89 e5                	mov    %esp,%ebp
  80169b:	83 ec 04             	sub    $0x4,%esp
  80169e:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a1:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8016a4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016a7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ae:	6a 00                	push   $0x0
  8016b0:	51                   	push   %ecx
  8016b1:	52                   	push   %edx
  8016b2:	ff 75 0c             	pushl  0xc(%ebp)
  8016b5:	50                   	push   %eax
  8016b6:	6a 15                	push   $0x15
  8016b8:	e8 e4 fd ff ff       	call   8014a1 <syscall>
  8016bd:	83 c4 18             	add    $0x18,%esp
}
  8016c0:	c9                   	leave  
  8016c1:	c3                   	ret    

008016c2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8016c2:	55                   	push   %ebp
  8016c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8016c5:	8b 55 10             	mov    0x10(%ebp),%edx
  8016c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	52                   	push   %edx
  8016d0:	50                   	push   %eax
  8016d1:	ff 75 08             	pushl  0x8(%ebp)
  8016d4:	6a 16                	push   $0x16
  8016d6:	e8 c6 fd ff ff       	call   8014a1 <syscall>
  8016db:	83 c4 18             	add    $0x18,%esp
}
  8016de:	c9                   	leave  
  8016df:	c3                   	ret    

008016e0 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8016e0:	55                   	push   %ebp
  8016e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	52                   	push   %edx
  8016f0:	50                   	push   %eax
  8016f1:	6a 17                	push   $0x17
  8016f3:	e8 a9 fd ff ff       	call   8014a1 <syscall>
  8016f8:	83 c4 18             	add    $0x18,%esp
}
  8016fb:	c9                   	leave  
  8016fc:	c3                   	ret    

008016fd <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8016fd:	55                   	push   %ebp
  8016fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801700:	8b 55 0c             	mov    0xc(%ebp),%edx
  801703:	8b 45 08             	mov    0x8(%ebp),%eax
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	52                   	push   %edx
  80170d:	50                   	push   %eax
  80170e:	6a 18                	push   $0x18
  801710:	e8 8c fd ff ff       	call   8014a1 <syscall>
  801715:	83 c4 18             	add    $0x18,%esp
}
  801718:	c9                   	leave  
  801719:	c3                   	ret    

0080171a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80171a:	55                   	push   %ebp
  80171b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80171d:	8b 45 08             	mov    0x8(%ebp),%eax
  801720:	6a 00                	push   $0x0
  801722:	ff 75 14             	pushl  0x14(%ebp)
  801725:	ff 75 10             	pushl  0x10(%ebp)
  801728:	ff 75 0c             	pushl  0xc(%ebp)
  80172b:	50                   	push   %eax
  80172c:	6a 19                	push   $0x19
  80172e:	e8 6e fd ff ff       	call   8014a1 <syscall>
  801733:	83 c4 18             	add    $0x18,%esp
}
  801736:	c9                   	leave  
  801737:	c3                   	ret    

00801738 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801738:	55                   	push   %ebp
  801739:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80173b:	8b 45 08             	mov    0x8(%ebp),%eax
  80173e:	6a 00                	push   $0x0
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	6a 00                	push   $0x0
  801746:	50                   	push   %eax
  801747:	6a 1a                	push   $0x1a
  801749:	e8 53 fd ff ff       	call   8014a1 <syscall>
  80174e:	83 c4 18             	add    $0x18,%esp
}
  801751:	90                   	nop
  801752:	c9                   	leave  
  801753:	c3                   	ret    

00801754 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801754:	55                   	push   %ebp
  801755:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801757:	8b 45 08             	mov    0x8(%ebp),%eax
  80175a:	6a 00                	push   $0x0
  80175c:	6a 00                	push   $0x0
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	50                   	push   %eax
  801763:	6a 1b                	push   $0x1b
  801765:	e8 37 fd ff ff       	call   8014a1 <syscall>
  80176a:	83 c4 18             	add    $0x18,%esp
}
  80176d:	c9                   	leave  
  80176e:	c3                   	ret    

0080176f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80176f:	55                   	push   %ebp
  801770:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 00                	push   $0x0
  80177a:	6a 00                	push   $0x0
  80177c:	6a 05                	push   $0x5
  80177e:	e8 1e fd ff ff       	call   8014a1 <syscall>
  801783:	83 c4 18             	add    $0x18,%esp
}
  801786:	c9                   	leave  
  801787:	c3                   	ret    

00801788 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801788:	55                   	push   %ebp
  801789:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	6a 00                	push   $0x0
  801793:	6a 00                	push   $0x0
  801795:	6a 06                	push   $0x6
  801797:	e8 05 fd ff ff       	call   8014a1 <syscall>
  80179c:	83 c4 18             	add    $0x18,%esp
}
  80179f:	c9                   	leave  
  8017a0:	c3                   	ret    

008017a1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8017a1:	55                   	push   %ebp
  8017a2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 07                	push   $0x7
  8017b0:	e8 ec fc ff ff       	call   8014a1 <syscall>
  8017b5:	83 c4 18             	add    $0x18,%esp
}
  8017b8:	c9                   	leave  
  8017b9:	c3                   	ret    

008017ba <sys_exit_env>:


void sys_exit_env(void)
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 1c                	push   $0x1c
  8017c9:	e8 d3 fc ff ff       	call   8014a1 <syscall>
  8017ce:	83 c4 18             	add    $0x18,%esp
}
  8017d1:	90                   	nop
  8017d2:	c9                   	leave  
  8017d3:	c3                   	ret    

008017d4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8017d4:	55                   	push   %ebp
  8017d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	ff 75 10             	pushl  0x10(%ebp)
  8017de:	ff 75 0c             	pushl  0xc(%ebp)
  8017e1:	ff 75 08             	pushl  0x8(%ebp)
  8017e4:	6a 13                	push   $0x13
  8017e6:	e8 b6 fc ff ff       	call   8014a1 <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8017ee:	90                   	nop
}
  8017ef:	c9                   	leave  
  8017f0:	c3                   	ret    

008017f1 <sys_rcr2>:
uint32 sys_rcr2()
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 1e                	push   $0x1e
  801800:	e8 9c fc ff ff       	call   8014a1 <syscall>
  801805:	83 c4 18             	add    $0x18,%esp
}
  801808:	c9                   	leave  
  801809:	c3                   	ret    

0080180a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80180a:	55                   	push   %ebp
  80180b:	89 e5                	mov    %esp,%ebp
  80180d:	83 ec 04             	sub    $0x4,%esp
  801810:	8b 45 08             	mov    0x8(%ebp),%eax
  801813:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801816:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	50                   	push   %eax
  801823:	6a 1f                	push   $0x1f
  801825:	e8 77 fc ff ff       	call   8014a1 <syscall>
  80182a:	83 c4 18             	add    $0x18,%esp
	return ;
  80182d:	90                   	nop
}
  80182e:	c9                   	leave  
  80182f:	c3                   	ret    

00801830 <rsttst>:
void rsttst()
{
  801830:	55                   	push   %ebp
  801831:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801833:	6a 00                	push   $0x0
  801835:	6a 00                	push   $0x0
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 21                	push   $0x21
  80183f:	e8 5d fc ff ff       	call   8014a1 <syscall>
  801844:	83 c4 18             	add    $0x18,%esp
	return ;
  801847:	90                   	nop
}
  801848:	c9                   	leave  
  801849:	c3                   	ret    

0080184a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80184a:	55                   	push   %ebp
  80184b:	89 e5                	mov    %esp,%ebp
  80184d:	83 ec 04             	sub    $0x4,%esp
  801850:	8b 45 14             	mov    0x14(%ebp),%eax
  801853:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801856:	8b 55 18             	mov    0x18(%ebp),%edx
  801859:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80185d:	52                   	push   %edx
  80185e:	50                   	push   %eax
  80185f:	ff 75 10             	pushl  0x10(%ebp)
  801862:	ff 75 0c             	pushl  0xc(%ebp)
  801865:	ff 75 08             	pushl  0x8(%ebp)
  801868:	6a 20                	push   $0x20
  80186a:	e8 32 fc ff ff       	call   8014a1 <syscall>
  80186f:	83 c4 18             	add    $0x18,%esp
	return ;
  801872:	90                   	nop
}
  801873:	c9                   	leave  
  801874:	c3                   	ret    

00801875 <chktst>:
void chktst(uint32 n)
{
  801875:	55                   	push   %ebp
  801876:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	ff 75 08             	pushl  0x8(%ebp)
  801883:	6a 22                	push   $0x22
  801885:	e8 17 fc ff ff       	call   8014a1 <syscall>
  80188a:	83 c4 18             	add    $0x18,%esp
	return ;
  80188d:	90                   	nop
}
  80188e:	c9                   	leave  
  80188f:	c3                   	ret    

00801890 <inctst>:

void inctst()
{
  801890:	55                   	push   %ebp
  801891:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801893:	6a 00                	push   $0x0
  801895:	6a 00                	push   $0x0
  801897:	6a 00                	push   $0x0
  801899:	6a 00                	push   $0x0
  80189b:	6a 00                	push   $0x0
  80189d:	6a 23                	push   $0x23
  80189f:	e8 fd fb ff ff       	call   8014a1 <syscall>
  8018a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018a7:	90                   	nop
}
  8018a8:	c9                   	leave  
  8018a9:	c3                   	ret    

008018aa <gettst>:
uint32 gettst()
{
  8018aa:	55                   	push   %ebp
  8018ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	6a 24                	push   $0x24
  8018b9:	e8 e3 fb ff ff       	call   8014a1 <syscall>
  8018be:	83 c4 18             	add    $0x18,%esp
}
  8018c1:	c9                   	leave  
  8018c2:	c3                   	ret    

008018c3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8018c3:	55                   	push   %ebp
  8018c4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8018c6:	6a 00                	push   $0x0
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 25                	push   $0x25
  8018d2:	e8 ca fb ff ff       	call   8014a1 <syscall>
  8018d7:	83 c4 18             	add    $0x18,%esp
  8018da:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8018df:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8018e4:	c9                   	leave  
  8018e5:	c3                   	ret    

008018e6 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8018e6:	55                   	push   %ebp
  8018e7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8018e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ec:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8018f1:	6a 00                	push   $0x0
  8018f3:	6a 00                	push   $0x0
  8018f5:	6a 00                	push   $0x0
  8018f7:	6a 00                	push   $0x0
  8018f9:	ff 75 08             	pushl  0x8(%ebp)
  8018fc:	6a 26                	push   $0x26
  8018fe:	e8 9e fb ff ff       	call   8014a1 <syscall>
  801903:	83 c4 18             	add    $0x18,%esp
	return ;
  801906:	90                   	nop
}
  801907:	c9                   	leave  
  801908:	c3                   	ret    

00801909 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801909:	55                   	push   %ebp
  80190a:	89 e5                	mov    %esp,%ebp
  80190c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80190d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801910:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801913:	8b 55 0c             	mov    0xc(%ebp),%edx
  801916:	8b 45 08             	mov    0x8(%ebp),%eax
  801919:	6a 00                	push   $0x0
  80191b:	53                   	push   %ebx
  80191c:	51                   	push   %ecx
  80191d:	52                   	push   %edx
  80191e:	50                   	push   %eax
  80191f:	6a 27                	push   $0x27
  801921:	e8 7b fb ff ff       	call   8014a1 <syscall>
  801926:	83 c4 18             	add    $0x18,%esp
}
  801929:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80192c:	c9                   	leave  
  80192d:	c3                   	ret    

0080192e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80192e:	55                   	push   %ebp
  80192f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801931:	8b 55 0c             	mov    0xc(%ebp),%edx
  801934:	8b 45 08             	mov    0x8(%ebp),%eax
  801937:	6a 00                	push   $0x0
  801939:	6a 00                	push   $0x0
  80193b:	6a 00                	push   $0x0
  80193d:	52                   	push   %edx
  80193e:	50                   	push   %eax
  80193f:	6a 28                	push   $0x28
  801941:	e8 5b fb ff ff       	call   8014a1 <syscall>
  801946:	83 c4 18             	add    $0x18,%esp
}
  801949:	c9                   	leave  
  80194a:	c3                   	ret    

0080194b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80194b:	55                   	push   %ebp
  80194c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80194e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801951:	8b 55 0c             	mov    0xc(%ebp),%edx
  801954:	8b 45 08             	mov    0x8(%ebp),%eax
  801957:	6a 00                	push   $0x0
  801959:	51                   	push   %ecx
  80195a:	ff 75 10             	pushl  0x10(%ebp)
  80195d:	52                   	push   %edx
  80195e:	50                   	push   %eax
  80195f:	6a 29                	push   $0x29
  801961:	e8 3b fb ff ff       	call   8014a1 <syscall>
  801966:	83 c4 18             	add    $0x18,%esp
}
  801969:	c9                   	leave  
  80196a:	c3                   	ret    

0080196b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80196b:	55                   	push   %ebp
  80196c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	ff 75 10             	pushl  0x10(%ebp)
  801975:	ff 75 0c             	pushl  0xc(%ebp)
  801978:	ff 75 08             	pushl  0x8(%ebp)
  80197b:	6a 12                	push   $0x12
  80197d:	e8 1f fb ff ff       	call   8014a1 <syscall>
  801982:	83 c4 18             	add    $0x18,%esp
	return ;
  801985:	90                   	nop
}
  801986:	c9                   	leave  
  801987:	c3                   	ret    

00801988 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801988:	55                   	push   %ebp
  801989:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80198b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80198e:	8b 45 08             	mov    0x8(%ebp),%eax
  801991:	6a 00                	push   $0x0
  801993:	6a 00                	push   $0x0
  801995:	6a 00                	push   $0x0
  801997:	52                   	push   %edx
  801998:	50                   	push   %eax
  801999:	6a 2a                	push   $0x2a
  80199b:	e8 01 fb ff ff       	call   8014a1 <syscall>
  8019a0:	83 c4 18             	add    $0x18,%esp
	return;
  8019a3:	90                   	nop
}
  8019a4:	c9                   	leave  
  8019a5:	c3                   	ret    

008019a6 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8019a6:	55                   	push   %ebp
  8019a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8019a9:	6a 00                	push   $0x0
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 00                	push   $0x0
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 2b                	push   $0x2b
  8019b5:	e8 e7 fa ff ff       	call   8014a1 <syscall>
  8019ba:	83 c4 18             	add    $0x18,%esp
}
  8019bd:	c9                   	leave  
  8019be:	c3                   	ret    

008019bf <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8019bf:	55                   	push   %ebp
  8019c0:	89 e5                	mov    %esp,%ebp
  8019c2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8019c5:	83 ec 04             	sub    $0x4,%esp
  8019c8:	68 f8 2c 80 00       	push   $0x802cf8
  8019cd:	68 0a 01 00 00       	push   $0x10a
  8019d2:	68 08 2d 80 00       	push   $0x802d08
  8019d7:	e8 63 07 00 00       	call   80213f <_panic>

008019dc <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8019dc:	55                   	push   %ebp
  8019dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 00                	push   $0x0
  8019e5:	ff 75 0c             	pushl  0xc(%ebp)
  8019e8:	ff 75 08             	pushl  0x8(%ebp)
  8019eb:	6a 33                	push   $0x33
  8019ed:	e8 af fa ff ff       	call   8014a1 <syscall>
  8019f2:	83 c4 18             	add    $0x18,%esp
	return;
  8019f5:	90                   	nop
}
  8019f6:	c9                   	leave  
  8019f7:	c3                   	ret    

008019f8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8019f8:	55                   	push   %ebp
  8019f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	6a 00                	push   $0x0
  801a01:	ff 75 0c             	pushl  0xc(%ebp)
  801a04:	ff 75 08             	pushl  0x8(%ebp)
  801a07:	6a 34                	push   $0x34
  801a09:	e8 93 fa ff ff       	call   8014a1 <syscall>
  801a0e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a11:	90                   	nop
}
  801a12:	c9                   	leave  
  801a13:	c3                   	ret    

00801a14 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  801a14:	55                   	push   %ebp
  801a15:	89 e5                	mov    %esp,%ebp
  801a17:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801a1a:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  801a21:	eb 36                	jmp    801a59 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  801a23:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a26:	c1 e0 04             	shl    $0x4,%eax
  801a29:	05 60 30 80 00       	add    $0x803060,%eax
  801a2e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801a34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a37:	c1 e0 04             	shl    $0x4,%eax
  801a3a:	05 64 30 80 00       	add    $0x803064,%eax
  801a3f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  801a45:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a48:	c1 e0 04             	shl    $0x4,%eax
  801a4b:	05 6c 30 80 00       	add    $0x80306c,%eax
  801a50:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801a56:	ff 45 fc             	incl   -0x4(%ebp)
  801a59:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  801a5d:	7e c4                	jle    801a23 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  801a5f:	90                   	nop
  801a60:	c9                   	leave  
  801a61:	c3                   	ret    

00801a62 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  801a62:	55                   	push   %ebp
  801a63:	89 e5                	mov    %esp,%ebp
  801a65:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801a68:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  801a6f:	eb 24                	jmp    801a95 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  801a71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a74:	c1 e0 04             	shl    $0x4,%eax
  801a77:	05 6c 30 80 00       	add    $0x80306c,%eax
  801a7c:	8b 00                	mov    (%eax),%eax
  801a7e:	83 ec 04             	sub    $0x4,%esp
  801a81:	50                   	push   %eax
  801a82:	ff 75 f4             	pushl  -0xc(%ebp)
  801a85:	68 18 2d 80 00       	push   $0x802d18
  801a8a:	e8 05 ea ff ff       	call   800494 <cprintf>
  801a8f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  801a92:	ff 45 f4             	incl   -0xc(%ebp)
  801a95:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801a99:	7e d6                	jle    801a71 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  801a9b:	90                   	nop
  801a9c:	c9                   	leave  
  801a9d:	c3                   	ret    

00801a9e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  801a9e:	55                   	push   %ebp
  801a9f:	89 e5                	mov    %esp,%ebp
  801aa1:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801aa4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801aa8:	75 07                	jne    801ab1 <get_block_size+0x13>
			return 0;
  801aaa:	b8 00 00 00 00       	mov    $0x0,%eax
  801aaf:	eb 1c                	jmp    801acd <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801ab1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab4:	83 e8 0a             	sub    $0xa,%eax
  801ab7:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  801aba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801abd:	8a 00                	mov    (%eax),%al
  801abf:	0f b6 c0             	movzbl %al,%eax
  801ac2:	ba 01 00 00 00       	mov    $0x1,%edx
  801ac7:	88 c1                	mov    %al,%cl
  801ac9:	d3 e2                	shl    %cl,%edx
  801acb:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  801acd:	c9                   	leave  
  801ace:	c3                   	ret    

00801acf <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  801acf:	55                   	push   %ebp
  801ad0:	89 e5                	mov    %esp,%ebp
  801ad2:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  801ad5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ad9:	75 0a                	jne    801ae5 <alloc_block+0x16>
			return NULL;
  801adb:	b8 00 00 00 00       	mov    $0x0,%eax
  801ae0:	e9 b7 02 00 00       	jmp    801d9c <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  801ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae8:	83 c0 0a             	add    $0xa,%eax
  801aeb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  801aee:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  801af5:	eb 03                	jmp    801afa <alloc_block+0x2b>
		{
			target_level++;
  801af7:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  801afa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801afd:	ba 01 00 00 00       	mov    $0x1,%edx
  801b02:	88 c1                	mov    %al,%cl
  801b04:	d3 e2                	shl    %cl,%edx
  801b06:	89 d0                	mov    %edx,%eax
  801b08:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801b0b:	72 ea                	jb     801af7 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  801b0d:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  801b11:	7e 0a                	jle    801b1d <alloc_block+0x4e>
			return NULL;
  801b13:	b8 00 00 00 00       	mov    $0x0,%eax
  801b18:	e9 7f 02 00 00       	jmp    801d9c <alloc_block+0x2cd>

		int current_level = target_level;
  801b1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b20:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801b23:	eb 03                	jmp    801b28 <alloc_block+0x59>
		{
			current_level++;
  801b25:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  801b28:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801b2c:	7f 11                	jg     801b3f <alloc_block+0x70>
  801b2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b31:	c1 e0 04             	shl    $0x4,%eax
  801b34:	05 60 30 80 00       	add    $0x803060,%eax
  801b39:	8b 00                	mov    (%eax),%eax
  801b3b:	85 c0                	test   %eax,%eax
  801b3d:	74 e6                	je     801b25 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  801b3f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801b43:	0f 8e 94 00 00 00    	jle    801bdd <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  801b49:	e8 6a f8 ff ff       	call   8013b8 <create_buddy_space>
  801b4e:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  801b51:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801b55:	75 0a                	jne    801b61 <alloc_block+0x92>
				return NULL;
  801b57:	b8 00 00 00 00       	mov    $0x0,%eax
  801b5c:	e9 3b 02 00 00       	jmp    801d9c <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  801b61:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b64:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  801b67:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b6a:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  801b6d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b70:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  801b74:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801b78:	75 14                	jne    801b8e <alloc_block+0xbf>
  801b7a:	83 ec 04             	sub    $0x4,%esp
  801b7d:	68 28 2d 80 00       	push   $0x802d28
  801b82:	6a 5b                	push   $0x5b
  801b84:	68 4b 2d 80 00       	push   $0x802d4b
  801b89:	e8 b1 05 00 00       	call   80213f <_panic>
  801b8e:	8b 15 10 31 80 00    	mov    0x803110,%edx
  801b94:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b97:	89 50 02             	mov    %edx,0x2(%eax)
  801b9a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b9d:	8b 40 02             	mov    0x2(%eax),%eax
  801ba0:	85 c0                	test   %eax,%eax
  801ba2:	74 0d                	je     801bb1 <alloc_block+0xe2>
  801ba4:	a1 10 31 80 00       	mov    0x803110,%eax
  801ba9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801bac:	89 50 06             	mov    %edx,0x6(%eax)
  801baf:	eb 08                	jmp    801bb9 <alloc_block+0xea>
  801bb1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801bb4:	a3 14 31 80 00       	mov    %eax,0x803114
  801bb9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801bbc:	a3 10 31 80 00       	mov    %eax,0x803110
  801bc1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801bc4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801bcb:	a1 1c 31 80 00       	mov    0x80311c,%eax
  801bd0:	40                   	inc    %eax
  801bd1:	a3 1c 31 80 00       	mov    %eax,0x80311c
			current_level = BUDDY_UPPER_LEVEL;
  801bd6:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  801bdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801be0:	c1 e0 04             	shl    $0x4,%eax
  801be3:	05 60 30 80 00       	add    $0x803060,%eax
  801be8:	8b 00                	mov    (%eax),%eax
  801bea:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  801bed:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801bf1:	75 14                	jne    801c07 <alloc_block+0x138>
  801bf3:	83 ec 04             	sub    $0x4,%esp
  801bf6:	68 63 2d 80 00       	push   $0x802d63
  801bfb:	6a 60                	push   $0x60
  801bfd:	68 4b 2d 80 00       	push   $0x802d4b
  801c02:	e8 38 05 00 00       	call   80213f <_panic>
  801c07:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c0a:	8b 40 02             	mov    0x2(%eax),%eax
  801c0d:	85 c0                	test   %eax,%eax
  801c0f:	74 11                	je     801c22 <alloc_block+0x153>
  801c11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c14:	8b 40 02             	mov    0x2(%eax),%eax
  801c17:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c1a:	8b 52 06             	mov    0x6(%edx),%edx
  801c1d:	89 50 06             	mov    %edx,0x6(%eax)
  801c20:	eb 14                	jmp    801c36 <alloc_block+0x167>
  801c22:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c25:	8b 40 06             	mov    0x6(%eax),%eax
  801c28:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c2b:	c1 e2 04             	shl    $0x4,%edx
  801c2e:	81 c2 64 30 80 00    	add    $0x803064,%edx
  801c34:	89 02                	mov    %eax,(%edx)
  801c36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c39:	8b 40 06             	mov    0x6(%eax),%eax
  801c3c:	85 c0                	test   %eax,%eax
  801c3e:	74 11                	je     801c51 <alloc_block+0x182>
  801c40:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c43:	8b 40 06             	mov    0x6(%eax),%eax
  801c46:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c49:	8b 52 02             	mov    0x2(%edx),%edx
  801c4c:	89 50 02             	mov    %edx,0x2(%eax)
  801c4f:	eb 14                	jmp    801c65 <alloc_block+0x196>
  801c51:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c54:	8b 40 02             	mov    0x2(%eax),%eax
  801c57:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c5a:	c1 e2 04             	shl    $0x4,%edx
  801c5d:	81 c2 60 30 80 00    	add    $0x803060,%edx
  801c63:	89 02                	mov    %eax,(%edx)
  801c65:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c68:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801c6f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c72:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801c79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c7c:	c1 e0 04             	shl    $0x4,%eax
  801c7f:	05 6c 30 80 00       	add    $0x80306c,%eax
  801c84:	8b 00                	mov    (%eax),%eax
  801c86:	8d 50 ff             	lea    -0x1(%eax),%edx
  801c89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c8c:	c1 e0 04             	shl    $0x4,%eax
  801c8f:	05 6c 30 80 00       	add    $0x80306c,%eax
  801c94:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  801c96:	e9 de 00 00 00       	jmp    801d79 <alloc_block+0x2aa>
		{
			current_level--;
  801c9b:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  801c9e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ca1:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  801ca4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ca7:	ba 01 00 00 00       	mov    $0x1,%edx
  801cac:	88 c1                	mov    %al,%cl
  801cae:	d3 e2                	shl    %cl,%edx
  801cb0:	89 d0                	mov    %edx,%eax
  801cb2:	89 c2                	mov    %eax,%edx
  801cb4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cb7:	01 d0                	add    %edx,%eax
  801cb9:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801cbc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cbf:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  801cc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cc5:	88 c2                	mov    %al,%dl
  801cc7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cca:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  801ccc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ccf:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  801cd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cd6:	88 c2                	mov    %al,%dl
  801cd8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801cdb:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  801cdd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ce0:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  801ce4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801ce8:	75 14                	jne    801cfe <alloc_block+0x22f>
  801cea:	83 ec 04             	sub    $0x4,%esp
  801ced:	68 28 2d 80 00       	push   $0x802d28
  801cf2:	6a 70                	push   $0x70
  801cf4:	68 4b 2d 80 00       	push   $0x802d4b
  801cf9:	e8 41 04 00 00       	call   80213f <_panic>
  801cfe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d01:	c1 e0 04             	shl    $0x4,%eax
  801d04:	05 60 30 80 00       	add    $0x803060,%eax
  801d09:	8b 10                	mov    (%eax),%edx
  801d0b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d0e:	89 50 02             	mov    %edx,0x2(%eax)
  801d11:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d14:	8b 40 02             	mov    0x2(%eax),%eax
  801d17:	85 c0                	test   %eax,%eax
  801d19:	74 15                	je     801d30 <alloc_block+0x261>
  801d1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d1e:	c1 e0 04             	shl    $0x4,%eax
  801d21:	05 60 30 80 00       	add    $0x803060,%eax
  801d26:	8b 00                	mov    (%eax),%eax
  801d28:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801d2b:	89 50 06             	mov    %edx,0x6(%eax)
  801d2e:	eb 11                	jmp    801d41 <alloc_block+0x272>
  801d30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d33:	c1 e0 04             	shl    $0x4,%eax
  801d36:	8d 90 64 30 80 00    	lea    0x803064(%eax),%edx
  801d3c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d3f:	89 02                	mov    %eax,(%edx)
  801d41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d44:	c1 e0 04             	shl    $0x4,%eax
  801d47:	8d 90 60 30 80 00    	lea    0x803060(%eax),%edx
  801d4d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d50:	89 02                	mov    %eax,(%edx)
  801d52:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d55:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801d5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d5f:	c1 e0 04             	shl    $0x4,%eax
  801d62:	05 6c 30 80 00       	add    $0x80306c,%eax
  801d67:	8b 00                	mov    (%eax),%eax
  801d69:	8d 50 01             	lea    0x1(%eax),%edx
  801d6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d6f:	c1 e0 04             	shl    $0x4,%eax
  801d72:	05 6c 30 80 00       	add    $0x80306c,%eax
  801d77:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  801d79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d7c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801d7f:	0f 8f 16 ff ff ff    	jg     801c9b <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  801d85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d88:	88 c2                	mov    %al,%dl
  801d8a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d8d:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  801d8f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d92:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  801d96:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d99:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  801d9c:	c9                   	leave  
  801d9d:	c3                   	ret    

00801d9e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  801d9e:	55                   	push   %ebp
  801d9f:	89 e5                	mov    %esp,%ebp
  801da1:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  801da4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801da8:	0f 84 6e 03 00 00    	je     80211c <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  801dae:	8b 45 08             	mov    0x8(%ebp),%eax
  801db1:	83 e8 0a             	sub    $0xa,%eax
  801db4:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  801db7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dba:	8a 40 01             	mov    0x1(%eax),%al
  801dbd:	84 c0                	test   %al,%al
  801dbf:	0f 85 5a 03 00 00    	jne    80211f <free_block+0x381>
			return;

		int current_level = block->level;
  801dc5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dc8:	8a 00                	mov    (%eax),%al
  801dca:	0f b6 c0             	movzbl %al,%eax
  801dcd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  801dd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dd3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  801dd7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dda:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  801ddd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801de0:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801de3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801deb:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  801dee:	e9 34 01 00 00       	jmp    801f27 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  801df3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801df6:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  801df9:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  801dfc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dff:	ba 01 00 00 00       	mov    $0x1,%edx
  801e04:	88 c1                	mov    %al,%cl
  801e06:	d3 e2                	shl    %cl,%edx
  801e08:	89 d0                	mov    %edx,%eax
  801e0a:	33 45 e0             	xor    -0x20(%ebp),%eax
  801e0d:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  801e10:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801e13:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e16:	01 d0                	add    %edx,%eax
  801e18:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  801e1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e1e:	05 00 10 00 00       	add    $0x1000,%eax
  801e23:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801e26:	0f 86 07 01 00 00    	jbe    801f33 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801e2c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e2f:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  801e32:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e35:	8a 40 01             	mov    0x1(%eax),%al
  801e38:	84 c0                	test   %al,%al
  801e3a:	0f 84 f4 00 00 00    	je     801f34 <free_block+0x196>
  801e40:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e43:	8a 00                	mov    (%eax),%al
  801e45:	0f b6 c0             	movzbl %al,%eax
  801e48:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e4b:	0f 85 e3 00 00 00    	jne    801f34 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  801e51:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  801e55:	75 17                	jne    801e6e <free_block+0xd0>
  801e57:	83 ec 04             	sub    $0x4,%esp
  801e5a:	68 63 2d 80 00       	push   $0x802d63
  801e5f:	68 9f 00 00 00       	push   $0x9f
  801e64:	68 4b 2d 80 00       	push   $0x802d4b
  801e69:	e8 d1 02 00 00       	call   80213f <_panic>
  801e6e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e71:	8b 40 02             	mov    0x2(%eax),%eax
  801e74:	85 c0                	test   %eax,%eax
  801e76:	74 11                	je     801e89 <free_block+0xeb>
  801e78:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e7b:	8b 40 02             	mov    0x2(%eax),%eax
  801e7e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801e81:	8b 52 06             	mov    0x6(%edx),%edx
  801e84:	89 50 06             	mov    %edx,0x6(%eax)
  801e87:	eb 14                	jmp    801e9d <free_block+0xff>
  801e89:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e8c:	8b 40 06             	mov    0x6(%eax),%eax
  801e8f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e92:	c1 e2 04             	shl    $0x4,%edx
  801e95:	81 c2 64 30 80 00    	add    $0x803064,%edx
  801e9b:	89 02                	mov    %eax,(%edx)
  801e9d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ea0:	8b 40 06             	mov    0x6(%eax),%eax
  801ea3:	85 c0                	test   %eax,%eax
  801ea5:	74 11                	je     801eb8 <free_block+0x11a>
  801ea7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801eaa:	8b 40 06             	mov    0x6(%eax),%eax
  801ead:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801eb0:	8b 52 02             	mov    0x2(%edx),%edx
  801eb3:	89 50 02             	mov    %edx,0x2(%eax)
  801eb6:	eb 14                	jmp    801ecc <free_block+0x12e>
  801eb8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ebb:	8b 40 02             	mov    0x2(%eax),%eax
  801ebe:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801ec1:	c1 e2 04             	shl    $0x4,%edx
  801ec4:	81 c2 60 30 80 00    	add    $0x803060,%edx
  801eca:	89 02                	mov    %eax,(%edx)
  801ecc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ecf:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801ed6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ed9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801ee0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee3:	c1 e0 04             	shl    $0x4,%eax
  801ee6:	05 6c 30 80 00       	add    $0x80306c,%eax
  801eeb:	8b 00                	mov    (%eax),%eax
  801eed:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ef0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ef3:	c1 e0 04             	shl    $0x4,%eax
  801ef6:	05 6c 30 80 00       	add    $0x80306c,%eax
  801efb:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  801efd:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801f00:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f03:	39 c2                	cmp    %eax,%edx
  801f05:	73 06                	jae    801f0d <free_block+0x16f>
				{
					block = buddy;
  801f07:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f0a:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  801f0d:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  801f10:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f13:	88 c2                	mov    %al,%dl
  801f15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f18:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  801f1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f1d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  801f21:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f24:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  801f27:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  801f2b:	0f 8e c2 fe ff ff    	jle    801df3 <free_block+0x55>
  801f31:	eb 01                	jmp    801f34 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  801f33:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  801f34:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  801f38:	0f 85 44 01 00 00    	jne    802082 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  801f3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f41:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  801f44:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  801f47:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f4a:	80 f4 08             	xor    $0x8,%ah
  801f4d:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  801f50:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f53:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f56:	01 d0                	add    %edx,%eax
  801f58:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  801f5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801f5e:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  801f61:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801f64:	8a 40 01             	mov    0x1(%eax),%al
  801f67:	84 c0                	test   %al,%al
  801f69:	0f 84 a9 00 00 00    	je     802018 <free_block+0x27a>
  801f6f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801f72:	8a 00                	mov    (%eax),%al
  801f74:	3c 0b                	cmp    $0xb,%al
  801f76:	0f 85 9c 00 00 00    	jne    802018 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  801f7c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  801f80:	75 17                	jne    801f99 <free_block+0x1fb>
  801f82:	83 ec 04             	sub    $0x4,%esp
  801f85:	68 63 2d 80 00       	push   $0x802d63
  801f8a:	68 bb 00 00 00       	push   $0xbb
  801f8f:	68 4b 2d 80 00       	push   $0x802d4b
  801f94:	e8 a6 01 00 00       	call   80213f <_panic>
  801f99:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801f9c:	8b 40 02             	mov    0x2(%eax),%eax
  801f9f:	85 c0                	test   %eax,%eax
  801fa1:	74 11                	je     801fb4 <free_block+0x216>
  801fa3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801fa6:	8b 40 02             	mov    0x2(%eax),%eax
  801fa9:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801fac:	8b 52 06             	mov    0x6(%edx),%edx
  801faf:	89 50 06             	mov    %edx,0x6(%eax)
  801fb2:	eb 0b                	jmp    801fbf <free_block+0x221>
  801fb4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801fb7:	8b 40 06             	mov    0x6(%eax),%eax
  801fba:	a3 14 31 80 00       	mov    %eax,0x803114
  801fbf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801fc2:	8b 40 06             	mov    0x6(%eax),%eax
  801fc5:	85 c0                	test   %eax,%eax
  801fc7:	74 11                	je     801fda <free_block+0x23c>
  801fc9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801fcc:	8b 40 06             	mov    0x6(%eax),%eax
  801fcf:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801fd2:	8b 52 02             	mov    0x2(%edx),%edx
  801fd5:	89 50 02             	mov    %edx,0x2(%eax)
  801fd8:	eb 0b                	jmp    801fe5 <free_block+0x247>
  801fda:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801fdd:	8b 40 02             	mov    0x2(%eax),%eax
  801fe0:	a3 10 31 80 00       	mov    %eax,0x803110
  801fe5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801fe8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  801fef:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801ff2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801ff9:	a1 1c 31 80 00       	mov    0x80311c,%eax
  801ffe:	48                   	dec    %eax
  801fff:	a3 1c 31 80 00       	mov    %eax,0x80311c
				delete_buddy_space((void *)page_start_va);
  802004:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802007:	83 ec 0c             	sub    $0xc,%esp
  80200a:	50                   	push   %eax
  80200b:	e8 c2 f3 ff ff       	call   8013d2 <delete_buddy_space>
  802010:	83 c4 10             	add    $0x10,%esp
  802013:	e9 08 01 00 00       	jmp    802120 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802018:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80201c:	75 17                	jne    802035 <free_block+0x297>
  80201e:	83 ec 04             	sub    $0x4,%esp
  802021:	68 84 2d 80 00       	push   $0x802d84
  802026:	68 c0 00 00 00       	push   $0xc0
  80202b:	68 4b 2d 80 00       	push   $0x802d4b
  802030:	e8 0a 01 00 00       	call   80213f <_panic>
  802035:	8b 15 14 31 80 00    	mov    0x803114,%edx
  80203b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80203e:	89 50 06             	mov    %edx,0x6(%eax)
  802041:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802044:	8b 40 06             	mov    0x6(%eax),%eax
  802047:	85 c0                	test   %eax,%eax
  802049:	74 0d                	je     802058 <free_block+0x2ba>
  80204b:	a1 14 31 80 00       	mov    0x803114,%eax
  802050:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802053:	89 50 02             	mov    %edx,0x2(%eax)
  802056:	eb 08                	jmp    802060 <free_block+0x2c2>
  802058:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80205b:	a3 10 31 80 00       	mov    %eax,0x803110
  802060:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802063:	a3 14 31 80 00       	mov    %eax,0x803114
  802068:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80206b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802072:	a1 1c 31 80 00       	mov    0x80311c,%eax
  802077:	40                   	inc    %eax
  802078:	a3 1c 31 80 00       	mov    %eax,0x80311c
  80207d:	e9 9e 00 00 00       	jmp    802120 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802082:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802086:	75 17                	jne    80209f <free_block+0x301>
  802088:	83 ec 04             	sub    $0x4,%esp
  80208b:	68 84 2d 80 00       	push   $0x802d84
  802090:	68 c5 00 00 00       	push   $0xc5
  802095:	68 4b 2d 80 00       	push   $0x802d4b
  80209a:	e8 a0 00 00 00       	call   80213f <_panic>
  80209f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a2:	c1 e0 04             	shl    $0x4,%eax
  8020a5:	05 64 30 80 00       	add    $0x803064,%eax
  8020aa:	8b 10                	mov    (%eax),%edx
  8020ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020af:	89 50 06             	mov    %edx,0x6(%eax)
  8020b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b5:	8b 40 06             	mov    0x6(%eax),%eax
  8020b8:	85 c0                	test   %eax,%eax
  8020ba:	74 15                	je     8020d1 <free_block+0x333>
  8020bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020bf:	c1 e0 04             	shl    $0x4,%eax
  8020c2:	05 64 30 80 00       	add    $0x803064,%eax
  8020c7:	8b 00                	mov    (%eax),%eax
  8020c9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020cc:	89 50 02             	mov    %edx,0x2(%eax)
  8020cf:	eb 11                	jmp    8020e2 <free_block+0x344>
  8020d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020d4:	c1 e0 04             	shl    $0x4,%eax
  8020d7:	8d 90 60 30 80 00    	lea    0x803060(%eax),%edx
  8020dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020e0:	89 02                	mov    %eax,(%edx)
  8020e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020e5:	c1 e0 04             	shl    $0x4,%eax
  8020e8:	8d 90 64 30 80 00    	lea    0x803064(%eax),%edx
  8020ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f1:	89 02                	mov    %eax,(%edx)
  8020f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8020fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802100:	c1 e0 04             	shl    $0x4,%eax
  802103:	05 6c 30 80 00       	add    $0x80306c,%eax
  802108:	8b 00                	mov    (%eax),%eax
  80210a:	8d 50 01             	lea    0x1(%eax),%edx
  80210d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802110:	c1 e0 04             	shl    $0x4,%eax
  802113:	05 6c 30 80 00       	add    $0x80306c,%eax
  802118:	89 10                	mov    %edx,(%eax)
  80211a:	eb 04                	jmp    802120 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80211c:	90                   	nop
  80211d:	eb 01                	jmp    802120 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  80211f:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802120:	c9                   	leave  
  802121:	c3                   	ret    

00802122 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802122:	55                   	push   %ebp
  802123:	89 e5                	mov    %esp,%ebp
  802125:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802128:	83 ec 04             	sub    $0x4,%esp
  80212b:	68 a8 2d 80 00       	push   $0x802da8
  802130:	68 d6 00 00 00       	push   $0xd6
  802135:	68 4b 2d 80 00       	push   $0x802d4b
  80213a:	e8 00 00 00 00       	call   80213f <_panic>

0080213f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80213f:	55                   	push   %ebp
  802140:	89 e5                	mov    %esp,%ebp
  802142:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802145:	8d 45 10             	lea    0x10(%ebp),%eax
  802148:	83 c0 04             	add    $0x4,%eax
  80214b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80214e:	a1 2c 31 80 00       	mov    0x80312c,%eax
  802153:	85 c0                	test   %eax,%eax
  802155:	74 16                	je     80216d <_panic+0x2e>
		cprintf("%s: ", argv0);
  802157:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80215c:	83 ec 08             	sub    $0x8,%esp
  80215f:	50                   	push   %eax
  802160:	68 cc 2d 80 00       	push   $0x802dcc
  802165:	e8 2a e3 ff ff       	call   800494 <cprintf>
  80216a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80216d:	a1 04 30 80 00       	mov    0x803004,%eax
  802172:	83 ec 0c             	sub    $0xc,%esp
  802175:	ff 75 0c             	pushl  0xc(%ebp)
  802178:	ff 75 08             	pushl  0x8(%ebp)
  80217b:	50                   	push   %eax
  80217c:	68 d4 2d 80 00       	push   $0x802dd4
  802181:	6a 74                	push   $0x74
  802183:	e8 39 e3 ff ff       	call   8004c1 <cprintf_colored>
  802188:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80218b:	8b 45 10             	mov    0x10(%ebp),%eax
  80218e:	83 ec 08             	sub    $0x8,%esp
  802191:	ff 75 f4             	pushl  -0xc(%ebp)
  802194:	50                   	push   %eax
  802195:	e8 8b e2 ff ff       	call   800425 <vcprintf>
  80219a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80219d:	83 ec 08             	sub    $0x8,%esp
  8021a0:	6a 00                	push   $0x0
  8021a2:	68 fc 2d 80 00       	push   $0x802dfc
  8021a7:	e8 79 e2 ff ff       	call   800425 <vcprintf>
  8021ac:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8021af:	e8 f2 e1 ff ff       	call   8003a6 <exit>

	// should not return here
	while (1) ;
  8021b4:	eb fe                	jmp    8021b4 <_panic+0x75>

008021b6 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8021b6:	55                   	push   %ebp
  8021b7:	89 e5                	mov    %esp,%ebp
  8021b9:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8021bc:	a1 20 30 80 00       	mov    0x803020,%eax
  8021c1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8021c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021ca:	39 c2                	cmp    %eax,%edx
  8021cc:	74 14                	je     8021e2 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8021ce:	83 ec 04             	sub    $0x4,%esp
  8021d1:	68 00 2e 80 00       	push   $0x802e00
  8021d6:	6a 26                	push   $0x26
  8021d8:	68 4c 2e 80 00       	push   $0x802e4c
  8021dd:	e8 5d ff ff ff       	call   80213f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8021e2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8021e9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8021f0:	e9 c5 00 00 00       	jmp    8022ba <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8021f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021f8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8021ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802202:	01 d0                	add    %edx,%eax
  802204:	8b 00                	mov    (%eax),%eax
  802206:	85 c0                	test   %eax,%eax
  802208:	75 08                	jne    802212 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80220a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80220d:	e9 a5 00 00 00       	jmp    8022b7 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802212:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802219:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802220:	eb 69                	jmp    80228b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802222:	a1 20 30 80 00       	mov    0x803020,%eax
  802227:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80222d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802230:	89 d0                	mov    %edx,%eax
  802232:	01 c0                	add    %eax,%eax
  802234:	01 d0                	add    %edx,%eax
  802236:	c1 e0 03             	shl    $0x3,%eax
  802239:	01 c8                	add    %ecx,%eax
  80223b:	8a 40 04             	mov    0x4(%eax),%al
  80223e:	84 c0                	test   %al,%al
  802240:	75 46                	jne    802288 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802242:	a1 20 30 80 00       	mov    0x803020,%eax
  802247:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80224d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802250:	89 d0                	mov    %edx,%eax
  802252:	01 c0                	add    %eax,%eax
  802254:	01 d0                	add    %edx,%eax
  802256:	c1 e0 03             	shl    $0x3,%eax
  802259:	01 c8                	add    %ecx,%eax
  80225b:	8b 00                	mov    (%eax),%eax
  80225d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802260:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802263:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802268:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80226a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80226d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802274:	8b 45 08             	mov    0x8(%ebp),%eax
  802277:	01 c8                	add    %ecx,%eax
  802279:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80227b:	39 c2                	cmp    %eax,%edx
  80227d:	75 09                	jne    802288 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80227f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802286:	eb 15                	jmp    80229d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802288:	ff 45 e8             	incl   -0x18(%ebp)
  80228b:	a1 20 30 80 00       	mov    0x803020,%eax
  802290:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802296:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802299:	39 c2                	cmp    %eax,%edx
  80229b:	77 85                	ja     802222 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80229d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022a1:	75 14                	jne    8022b7 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8022a3:	83 ec 04             	sub    $0x4,%esp
  8022a6:	68 58 2e 80 00       	push   $0x802e58
  8022ab:	6a 3a                	push   $0x3a
  8022ad:	68 4c 2e 80 00       	push   $0x802e4c
  8022b2:	e8 88 fe ff ff       	call   80213f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8022b7:	ff 45 f0             	incl   -0x10(%ebp)
  8022ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022bd:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8022c0:	0f 8c 2f ff ff ff    	jl     8021f5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8022c6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8022cd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8022d4:	eb 26                	jmp    8022fc <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8022d6:	a1 20 30 80 00       	mov    0x803020,%eax
  8022db:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8022e1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8022e4:	89 d0                	mov    %edx,%eax
  8022e6:	01 c0                	add    %eax,%eax
  8022e8:	01 d0                	add    %edx,%eax
  8022ea:	c1 e0 03             	shl    $0x3,%eax
  8022ed:	01 c8                	add    %ecx,%eax
  8022ef:	8a 40 04             	mov    0x4(%eax),%al
  8022f2:	3c 01                	cmp    $0x1,%al
  8022f4:	75 03                	jne    8022f9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8022f6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8022f9:	ff 45 e0             	incl   -0x20(%ebp)
  8022fc:	a1 20 30 80 00       	mov    0x803020,%eax
  802301:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802307:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80230a:	39 c2                	cmp    %eax,%edx
  80230c:	77 c8                	ja     8022d6 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80230e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802311:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802314:	74 14                	je     80232a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802316:	83 ec 04             	sub    $0x4,%esp
  802319:	68 ac 2e 80 00       	push   $0x802eac
  80231e:	6a 44                	push   $0x44
  802320:	68 4c 2e 80 00       	push   $0x802e4c
  802325:	e8 15 fe ff ff       	call   80213f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80232a:	90                   	nop
  80232b:	c9                   	leave  
  80232c:	c3                   	ret    
  80232d:	66 90                	xchg   %ax,%ax
  80232f:	90                   	nop

00802330 <__udivdi3>:
  802330:	55                   	push   %ebp
  802331:	57                   	push   %edi
  802332:	56                   	push   %esi
  802333:	53                   	push   %ebx
  802334:	83 ec 1c             	sub    $0x1c,%esp
  802337:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80233b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80233f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802343:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802347:	89 ca                	mov    %ecx,%edx
  802349:	89 f8                	mov    %edi,%eax
  80234b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80234f:	85 f6                	test   %esi,%esi
  802351:	75 2d                	jne    802380 <__udivdi3+0x50>
  802353:	39 cf                	cmp    %ecx,%edi
  802355:	77 65                	ja     8023bc <__udivdi3+0x8c>
  802357:	89 fd                	mov    %edi,%ebp
  802359:	85 ff                	test   %edi,%edi
  80235b:	75 0b                	jne    802368 <__udivdi3+0x38>
  80235d:	b8 01 00 00 00       	mov    $0x1,%eax
  802362:	31 d2                	xor    %edx,%edx
  802364:	f7 f7                	div    %edi
  802366:	89 c5                	mov    %eax,%ebp
  802368:	31 d2                	xor    %edx,%edx
  80236a:	89 c8                	mov    %ecx,%eax
  80236c:	f7 f5                	div    %ebp
  80236e:	89 c1                	mov    %eax,%ecx
  802370:	89 d8                	mov    %ebx,%eax
  802372:	f7 f5                	div    %ebp
  802374:	89 cf                	mov    %ecx,%edi
  802376:	89 fa                	mov    %edi,%edx
  802378:	83 c4 1c             	add    $0x1c,%esp
  80237b:	5b                   	pop    %ebx
  80237c:	5e                   	pop    %esi
  80237d:	5f                   	pop    %edi
  80237e:	5d                   	pop    %ebp
  80237f:	c3                   	ret    
  802380:	39 ce                	cmp    %ecx,%esi
  802382:	77 28                	ja     8023ac <__udivdi3+0x7c>
  802384:	0f bd fe             	bsr    %esi,%edi
  802387:	83 f7 1f             	xor    $0x1f,%edi
  80238a:	75 40                	jne    8023cc <__udivdi3+0x9c>
  80238c:	39 ce                	cmp    %ecx,%esi
  80238e:	72 0a                	jb     80239a <__udivdi3+0x6a>
  802390:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802394:	0f 87 9e 00 00 00    	ja     802438 <__udivdi3+0x108>
  80239a:	b8 01 00 00 00       	mov    $0x1,%eax
  80239f:	89 fa                	mov    %edi,%edx
  8023a1:	83 c4 1c             	add    $0x1c,%esp
  8023a4:	5b                   	pop    %ebx
  8023a5:	5e                   	pop    %esi
  8023a6:	5f                   	pop    %edi
  8023a7:	5d                   	pop    %ebp
  8023a8:	c3                   	ret    
  8023a9:	8d 76 00             	lea    0x0(%esi),%esi
  8023ac:	31 ff                	xor    %edi,%edi
  8023ae:	31 c0                	xor    %eax,%eax
  8023b0:	89 fa                	mov    %edi,%edx
  8023b2:	83 c4 1c             	add    $0x1c,%esp
  8023b5:	5b                   	pop    %ebx
  8023b6:	5e                   	pop    %esi
  8023b7:	5f                   	pop    %edi
  8023b8:	5d                   	pop    %ebp
  8023b9:	c3                   	ret    
  8023ba:	66 90                	xchg   %ax,%ax
  8023bc:	89 d8                	mov    %ebx,%eax
  8023be:	f7 f7                	div    %edi
  8023c0:	31 ff                	xor    %edi,%edi
  8023c2:	89 fa                	mov    %edi,%edx
  8023c4:	83 c4 1c             	add    $0x1c,%esp
  8023c7:	5b                   	pop    %ebx
  8023c8:	5e                   	pop    %esi
  8023c9:	5f                   	pop    %edi
  8023ca:	5d                   	pop    %ebp
  8023cb:	c3                   	ret    
  8023cc:	bd 20 00 00 00       	mov    $0x20,%ebp
  8023d1:	89 eb                	mov    %ebp,%ebx
  8023d3:	29 fb                	sub    %edi,%ebx
  8023d5:	89 f9                	mov    %edi,%ecx
  8023d7:	d3 e6                	shl    %cl,%esi
  8023d9:	89 c5                	mov    %eax,%ebp
  8023db:	88 d9                	mov    %bl,%cl
  8023dd:	d3 ed                	shr    %cl,%ebp
  8023df:	89 e9                	mov    %ebp,%ecx
  8023e1:	09 f1                	or     %esi,%ecx
  8023e3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8023e7:	89 f9                	mov    %edi,%ecx
  8023e9:	d3 e0                	shl    %cl,%eax
  8023eb:	89 c5                	mov    %eax,%ebp
  8023ed:	89 d6                	mov    %edx,%esi
  8023ef:	88 d9                	mov    %bl,%cl
  8023f1:	d3 ee                	shr    %cl,%esi
  8023f3:	89 f9                	mov    %edi,%ecx
  8023f5:	d3 e2                	shl    %cl,%edx
  8023f7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8023fb:	88 d9                	mov    %bl,%cl
  8023fd:	d3 e8                	shr    %cl,%eax
  8023ff:	09 c2                	or     %eax,%edx
  802401:	89 d0                	mov    %edx,%eax
  802403:	89 f2                	mov    %esi,%edx
  802405:	f7 74 24 0c          	divl   0xc(%esp)
  802409:	89 d6                	mov    %edx,%esi
  80240b:	89 c3                	mov    %eax,%ebx
  80240d:	f7 e5                	mul    %ebp
  80240f:	39 d6                	cmp    %edx,%esi
  802411:	72 19                	jb     80242c <__udivdi3+0xfc>
  802413:	74 0b                	je     802420 <__udivdi3+0xf0>
  802415:	89 d8                	mov    %ebx,%eax
  802417:	31 ff                	xor    %edi,%edi
  802419:	e9 58 ff ff ff       	jmp    802376 <__udivdi3+0x46>
  80241e:	66 90                	xchg   %ax,%ax
  802420:	8b 54 24 08          	mov    0x8(%esp),%edx
  802424:	89 f9                	mov    %edi,%ecx
  802426:	d3 e2                	shl    %cl,%edx
  802428:	39 c2                	cmp    %eax,%edx
  80242a:	73 e9                	jae    802415 <__udivdi3+0xe5>
  80242c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80242f:	31 ff                	xor    %edi,%edi
  802431:	e9 40 ff ff ff       	jmp    802376 <__udivdi3+0x46>
  802436:	66 90                	xchg   %ax,%ax
  802438:	31 c0                	xor    %eax,%eax
  80243a:	e9 37 ff ff ff       	jmp    802376 <__udivdi3+0x46>
  80243f:	90                   	nop

00802440 <__umoddi3>:
  802440:	55                   	push   %ebp
  802441:	57                   	push   %edi
  802442:	56                   	push   %esi
  802443:	53                   	push   %ebx
  802444:	83 ec 1c             	sub    $0x1c,%esp
  802447:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80244b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80244f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802453:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802457:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80245b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80245f:	89 f3                	mov    %esi,%ebx
  802461:	89 fa                	mov    %edi,%edx
  802463:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802467:	89 34 24             	mov    %esi,(%esp)
  80246a:	85 c0                	test   %eax,%eax
  80246c:	75 1a                	jne    802488 <__umoddi3+0x48>
  80246e:	39 f7                	cmp    %esi,%edi
  802470:	0f 86 a2 00 00 00    	jbe    802518 <__umoddi3+0xd8>
  802476:	89 c8                	mov    %ecx,%eax
  802478:	89 f2                	mov    %esi,%edx
  80247a:	f7 f7                	div    %edi
  80247c:	89 d0                	mov    %edx,%eax
  80247e:	31 d2                	xor    %edx,%edx
  802480:	83 c4 1c             	add    $0x1c,%esp
  802483:	5b                   	pop    %ebx
  802484:	5e                   	pop    %esi
  802485:	5f                   	pop    %edi
  802486:	5d                   	pop    %ebp
  802487:	c3                   	ret    
  802488:	39 f0                	cmp    %esi,%eax
  80248a:	0f 87 ac 00 00 00    	ja     80253c <__umoddi3+0xfc>
  802490:	0f bd e8             	bsr    %eax,%ebp
  802493:	83 f5 1f             	xor    $0x1f,%ebp
  802496:	0f 84 ac 00 00 00    	je     802548 <__umoddi3+0x108>
  80249c:	bf 20 00 00 00       	mov    $0x20,%edi
  8024a1:	29 ef                	sub    %ebp,%edi
  8024a3:	89 fe                	mov    %edi,%esi
  8024a5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8024a9:	89 e9                	mov    %ebp,%ecx
  8024ab:	d3 e0                	shl    %cl,%eax
  8024ad:	89 d7                	mov    %edx,%edi
  8024af:	89 f1                	mov    %esi,%ecx
  8024b1:	d3 ef                	shr    %cl,%edi
  8024b3:	09 c7                	or     %eax,%edi
  8024b5:	89 e9                	mov    %ebp,%ecx
  8024b7:	d3 e2                	shl    %cl,%edx
  8024b9:	89 14 24             	mov    %edx,(%esp)
  8024bc:	89 d8                	mov    %ebx,%eax
  8024be:	d3 e0                	shl    %cl,%eax
  8024c0:	89 c2                	mov    %eax,%edx
  8024c2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8024c6:	d3 e0                	shl    %cl,%eax
  8024c8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8024cc:	8b 44 24 08          	mov    0x8(%esp),%eax
  8024d0:	89 f1                	mov    %esi,%ecx
  8024d2:	d3 e8                	shr    %cl,%eax
  8024d4:	09 d0                	or     %edx,%eax
  8024d6:	d3 eb                	shr    %cl,%ebx
  8024d8:	89 da                	mov    %ebx,%edx
  8024da:	f7 f7                	div    %edi
  8024dc:	89 d3                	mov    %edx,%ebx
  8024de:	f7 24 24             	mull   (%esp)
  8024e1:	89 c6                	mov    %eax,%esi
  8024e3:	89 d1                	mov    %edx,%ecx
  8024e5:	39 d3                	cmp    %edx,%ebx
  8024e7:	0f 82 87 00 00 00    	jb     802574 <__umoddi3+0x134>
  8024ed:	0f 84 91 00 00 00    	je     802584 <__umoddi3+0x144>
  8024f3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8024f7:	29 f2                	sub    %esi,%edx
  8024f9:	19 cb                	sbb    %ecx,%ebx
  8024fb:	89 d8                	mov    %ebx,%eax
  8024fd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802501:	d3 e0                	shl    %cl,%eax
  802503:	89 e9                	mov    %ebp,%ecx
  802505:	d3 ea                	shr    %cl,%edx
  802507:	09 d0                	or     %edx,%eax
  802509:	89 e9                	mov    %ebp,%ecx
  80250b:	d3 eb                	shr    %cl,%ebx
  80250d:	89 da                	mov    %ebx,%edx
  80250f:	83 c4 1c             	add    $0x1c,%esp
  802512:	5b                   	pop    %ebx
  802513:	5e                   	pop    %esi
  802514:	5f                   	pop    %edi
  802515:	5d                   	pop    %ebp
  802516:	c3                   	ret    
  802517:	90                   	nop
  802518:	89 fd                	mov    %edi,%ebp
  80251a:	85 ff                	test   %edi,%edi
  80251c:	75 0b                	jne    802529 <__umoddi3+0xe9>
  80251e:	b8 01 00 00 00       	mov    $0x1,%eax
  802523:	31 d2                	xor    %edx,%edx
  802525:	f7 f7                	div    %edi
  802527:	89 c5                	mov    %eax,%ebp
  802529:	89 f0                	mov    %esi,%eax
  80252b:	31 d2                	xor    %edx,%edx
  80252d:	f7 f5                	div    %ebp
  80252f:	89 c8                	mov    %ecx,%eax
  802531:	f7 f5                	div    %ebp
  802533:	89 d0                	mov    %edx,%eax
  802535:	e9 44 ff ff ff       	jmp    80247e <__umoddi3+0x3e>
  80253a:	66 90                	xchg   %ax,%ax
  80253c:	89 c8                	mov    %ecx,%eax
  80253e:	89 f2                	mov    %esi,%edx
  802540:	83 c4 1c             	add    $0x1c,%esp
  802543:	5b                   	pop    %ebx
  802544:	5e                   	pop    %esi
  802545:	5f                   	pop    %edi
  802546:	5d                   	pop    %ebp
  802547:	c3                   	ret    
  802548:	3b 04 24             	cmp    (%esp),%eax
  80254b:	72 06                	jb     802553 <__umoddi3+0x113>
  80254d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802551:	77 0f                	ja     802562 <__umoddi3+0x122>
  802553:	89 f2                	mov    %esi,%edx
  802555:	29 f9                	sub    %edi,%ecx
  802557:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80255b:	89 14 24             	mov    %edx,(%esp)
  80255e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802562:	8b 44 24 04          	mov    0x4(%esp),%eax
  802566:	8b 14 24             	mov    (%esp),%edx
  802569:	83 c4 1c             	add    $0x1c,%esp
  80256c:	5b                   	pop    %ebx
  80256d:	5e                   	pop    %esi
  80256e:	5f                   	pop    %edi
  80256f:	5d                   	pop    %ebp
  802570:	c3                   	ret    
  802571:	8d 76 00             	lea    0x0(%esi),%esi
  802574:	2b 04 24             	sub    (%esp),%eax
  802577:	19 fa                	sbb    %edi,%edx
  802579:	89 d1                	mov    %edx,%ecx
  80257b:	89 c6                	mov    %eax,%esi
  80257d:	e9 71 ff ff ff       	jmp    8024f3 <__umoddi3+0xb3>
  802582:	66 90                	xchg   %ax,%ax
  802584:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802588:	72 ea                	jb     802574 <__umoddi3+0x134>
  80258a:	89 d9                	mov    %ebx,%ecx
  80258c:	e9 62 ff ff ff       	jmp    8024f3 <__umoddi3+0xb3>
