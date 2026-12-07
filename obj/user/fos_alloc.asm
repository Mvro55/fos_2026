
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
  80004b:	e8 cd 14 00 00       	call   80151d <malloc>
  800050:	83 c4 10             	add    $0x10,%esp
  800053:	89 45 ec             	mov    %eax,-0x14(%ebp)
	atomic_cprintf("x allocated at %x\n",x);
  800056:	83 ec 08             	sub    $0x8,%esp
  800059:	ff 75 ec             	pushl  -0x14(%ebp)
  80005c:	68 00 2c 80 00       	push   $0x802c00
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
  8000b9:	68 13 2c 80 00       	push   $0x802c13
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
  8000d7:	e8 c9 16 00 00       	call   8017a5 <free>
  8000dc:	83 c4 10             	add    $0x10,%esp

	x = malloc(sizeof(unsigned char)*size) ;
  8000df:	83 ec 0c             	sub    $0xc,%esp
  8000e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e5:	e8 33 14 00 00       	call   80151d <malloc>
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
  80010f:	68 13 2c 80 00       	push   $0x802c13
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
  80012d:	e8 73 16 00 00       	call   8017a5 <free>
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
  800144:	e8 a0 1c 00 00       	call   801de9 <sys_getenvindex>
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
  800163:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800168:	a1 20 40 80 00       	mov    0x804020,%eax
  80016d:	8a 40 10             	mov    0x10(%eax),%al
  800170:	84 c0                	test   %al,%al
  800172:	74 0d                	je     800181 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800174:	a1 20 40 80 00       	mov    0x804020,%eax
  800179:	83 c0 10             	add    $0x10,%eax
  80017c:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800181:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800185:	7e 0a                	jle    800191 <libmain+0x59>
		binaryname = argv[0];
  800187:	8b 45 0c             	mov    0xc(%ebp),%eax
  80018a:	8b 00                	mov    (%eax),%eax
  80018c:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800191:	83 ec 08             	sub    $0x8,%esp
  800194:	ff 75 0c             	pushl  0xc(%ebp)
  800197:	ff 75 08             	pushl  0x8(%ebp)
  80019a:	e8 99 fe ff ff       	call   800038 <_main>
  80019f:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001a2:	a1 00 40 80 00       	mov    0x804000,%eax
  8001a7:	85 c0                	test   %eax,%eax
  8001a9:	0f 84 d3 01 00 00    	je     800382 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001af:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001b5:	bb 9b 2d 80 00       	mov    $0x802d9b,%ebx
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
  8001ed:	e8 f7 1d 00 00       	call   801fe9 <sys_utilities>
  8001f2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f5:	e8 77 19 00 00       	call   801b71 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 38 2c 80 00       	push   $0x802c38
  800202:	e8 8d 02 00 00       	call   800494 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80020a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80020d:	85 c0                	test   %eax,%eax
  80020f:	74 58                	je     800269 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800211:	e8 f1 1d 00 00       	call   802007 <sys_get_optimal_num_faults>
  800216:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800219:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021f:	bb ff 2d 80 00       	mov    $0x802dff,%ebx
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
  80024c:	e8 98 1d 00 00       	call   801fe9 <sys_utilities>
  800251:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800254:	83 ec 08             	sub    $0x8,%esp
  800257:	ff 75 dc             	pushl  -0x24(%ebp)
  80025a:	68 60 2c 80 00       	push   $0x802c60
  80025f:	e8 30 02 00 00       	call   800494 <cprintf>
  800264:	83 c4 10             	add    $0x10,%esp
  800267:	eb 59                	jmp    8002c2 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800269:	a1 20 40 80 00       	mov    0x804020,%eax
  80026e:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800274:	a1 20 40 80 00       	mov    0x804020,%eax
  800279:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80027f:	83 ec 04             	sub    $0x4,%esp
  800282:	52                   	push   %edx
  800283:	50                   	push   %eax
  800284:	68 84 2c 80 00       	push   $0x802c84
  800289:	e8 06 02 00 00       	call   800494 <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800291:	a1 20 40 80 00       	mov    0x804020,%eax
  800296:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80029c:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a1:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ac:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002b2:	51                   	push   %ecx
  8002b3:	52                   	push   %edx
  8002b4:	50                   	push   %eax
  8002b5:	68 b0 2c 80 00       	push   $0x802cb0
  8002ba:	e8 d5 01 00 00       	call   800494 <cprintf>
  8002bf:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002c2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c7:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002cd:	83 ec 08             	sub    $0x8,%esp
  8002d0:	50                   	push   %eax
  8002d1:	68 0d 2d 80 00       	push   $0x802d0d
  8002d6:	e8 b9 01 00 00       	call   800494 <cprintf>
  8002db:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002de:	83 ec 0c             	sub    $0xc,%esp
  8002e1:	68 26 2d 80 00       	push   $0x802d26
  8002e6:	e8 a9 01 00 00       	call   800494 <cprintf>
  8002eb:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002f5:	eb 28                	jmp    80031f <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002f7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002ff:	81 c2 74 04 00 00    	add    $0x474,%edx
  800305:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800308:	83 ec 04             	sub    $0x4,%esp
  80030b:	50                   	push   %eax
  80030c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80030f:	68 42 2d 80 00       	push   $0x802d42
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
  800328:	68 51 2d 80 00       	push   $0x802d51
  80032d:	e8 62 01 00 00       	call   800494 <cprintf>
  800332:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800335:	a1 20 40 80 00       	mov    0x804020,%eax
  80033a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800340:	83 ec 08             	sub    $0x8,%esp
  800343:	50                   	push   %eax
  800344:	68 58 2d 80 00       	push   $0x802d58
  800349:	e8 46 01 00 00       	call   800494 <cprintf>
  80034e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800351:	a1 20 40 80 00       	mov    0x804020,%eax
  800356:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80035c:	83 ec 08             	sub    $0x8,%esp
  80035f:	50                   	push   %eax
  800360:	68 78 2d 80 00       	push   $0x802d78
  800365:	e8 2a 01 00 00       	call   800494 <cprintf>
  80036a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80036d:	83 ec 0c             	sub    $0xc,%esp
  800370:	68 38 2c 80 00       	push   $0x802c38
  800375:	e8 1a 01 00 00       	call   800494 <cprintf>
  80037a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80037d:	e8 09 18 00 00       	call   801b8b <sys_unlock_cons>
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
  80039b:	e8 15 1a 00 00       	call   801db5 <sys_destroy_env>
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
  8003ac:	e8 6a 1a 00 00       	call   801e1b <sys_exit_env>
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
  8003e0:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8003e6:	a0 40 40 80 00       	mov    0x804040,%al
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
  8003ff:	e8 29 17 00 00       	call   801b2d <sys_cputs>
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
  80045c:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800462:	a0 40 40 80 00       	mov    0x804040,%al
  800467:	0f b6 c0             	movzbl %al,%eax
  80046a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800470:	52                   	push   %edx
  800471:	50                   	push   %eax
  800472:	51                   	push   %ecx
  800473:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800479:	83 c0 08             	add    $0x8,%eax
  80047c:	50                   	push   %eax
  80047d:	e8 ab 16 00 00       	call   801b2d <sys_cputs>
  800482:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800485:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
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
  80049a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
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
  8004c7:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8004ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d1:	c1 e0 08             	shl    $0x8,%eax
  8004d4:	a3 28 41 80 00       	mov    %eax,0x804128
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
  8004f7:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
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
  80050c:	e8 60 16 00 00       	call   801b71 <sys_lock_cons>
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
  80052c:	e8 5a 16 00 00       	call   801b8b <sys_unlock_cons>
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
  800576:	e8 15 24 00 00       	call   802990 <__udivdi3>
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
  8005c6:	e8 d5 24 00 00       	call   802aa0 <__umoddi3>
  8005cb:	83 c4 10             	add    $0x10,%esp
  8005ce:	05 94 30 80 00       	add    $0x803094,%eax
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
  800721:	8b 04 85 b8 30 80 00 	mov    0x8030b8(,%eax,4),%eax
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
  800802:	8b 34 9d 00 2f 80 00 	mov    0x802f00(,%ebx,4),%esi
  800809:	85 f6                	test   %esi,%esi
  80080b:	75 19                	jne    800826 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80080d:	53                   	push   %ebx
  80080e:	68 a5 30 80 00       	push   $0x8030a5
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
  800827:	68 ae 30 80 00       	push   $0x8030ae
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
  800854:	be b1 30 80 00       	mov    $0x8030b1,%esi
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
  800a4c:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800a53:	eb 2c                	jmp    800a81 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a55:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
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
  80137f:	a1 08 40 80 00       	mov    0x804008,%eax
  801384:	85 c0                	test   %eax,%eax
  801386:	74 2d                	je     8013b5 <uheap_init+0x3c>
	{
		buddy_init();
  801388:	e8 e8 0c 00 00       	call   802075 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  80138d:	e8 92 0b 00 00       	call   801f24 <sys_get_uheap_strategy>
  801392:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801397:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  80139e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8013a1:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8013a8:	00 00 80 
		__firstTimeFlag = 0;
  8013ab:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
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
  8013bb:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  8013be:	83 ec 0c             	sub    $0xc,%esp
  8013c1:	68 00 10 00 00       	push   $0x1000
  8013c6:	e8 52 01 00 00       	call   80151d <malloc>
  8013cb:	83 c4 10             	add    $0x10,%esp
  8013ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  8013d1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013d5:	75 0a                	jne    8013e1 <create_buddy_space+0x29>
			return NULL;
  8013d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8013dc:	e9 9f 00 00 00       	jmp    801480 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  8013e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013e4:	a1 20 41 80 00       	mov    0x804120,%eax
  8013e9:	29 c2                	sub    %eax,%edx
  8013eb:	89 d0                	mov    %edx,%eax
  8013ed:	c1 e8 0c             	shr    $0xc,%eax
  8013f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  8013f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013f6:	01 c0                	add    %eax,%eax
  8013f8:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  8013ff:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801403:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801406:	05 00 08 00 00       	add    $0x800,%eax
  80140b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  80140e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801411:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801414:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801417:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  80141b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80141f:	75 14                	jne    801435 <create_buddy_space+0x7d>
  801421:	83 ec 04             	sub    $0x4,%esp
  801424:	68 28 32 80 00       	push   $0x803228
  801429:	6a 2f                	push   $0x2f
  80142b:	68 4b 32 80 00       	push   $0x80324b
  801430:	e8 6b 13 00 00       	call   8027a0 <_panic>
  801435:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80143b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80143e:	89 50 02             	mov    %edx,0x2(%eax)
  801441:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801444:	8b 40 02             	mov    0x2(%eax),%eax
  801447:	85 c0                	test   %eax,%eax
  801449:	74 0d                	je     801458 <create_buddy_space+0xa0>
  80144b:	a1 10 41 80 00       	mov    0x804110,%eax
  801450:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801453:	89 50 06             	mov    %edx,0x6(%eax)
  801456:	eb 08                	jmp    801460 <create_buddy_space+0xa8>
  801458:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80145b:	a3 14 41 80 00       	mov    %eax,0x804114
  801460:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801463:	a3 10 41 80 00       	mov    %eax,0x804110
  801468:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80146b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801472:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801477:	40                   	inc    %eax
  801478:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  80147d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801480:	c9                   	leave  
  801481:	c3                   	ret    

00801482 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801482:	55                   	push   %ebp
  801483:	89 e5                	mov    %esp,%ebp
  801485:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801488:	8b 45 08             	mov    0x8(%ebp),%eax
  80148b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  80148e:	a1 20 41 80 00       	mov    0x804120,%eax
  801493:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801496:	72 16                	jb     8014ae <delete_buddy_space+0x2c>
  801498:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80149d:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8014a0:	73 0c                	jae    8014ae <delete_buddy_space+0x2c>
  8014a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014a5:	25 ff 0f 00 00       	and    $0xfff,%eax
  8014aa:	85 c0                	test   %eax,%eax
  8014ac:	74 14                	je     8014c2 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  8014ae:	ff 75 f4             	pushl  -0xc(%ebp)
  8014b1:	68 58 32 80 00       	push   $0x803258
  8014b6:	6a 3e                	push   $0x3e
  8014b8:	68 4b 32 80 00       	push   $0x80324b
  8014bd:	e8 de 12 00 00       	call   8027a0 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  8014c2:	a1 20 41 80 00       	mov    0x804120,%eax
  8014c7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014ca:	29 c2                	sub    %eax,%edx
  8014cc:	89 d0                	mov    %edx,%eax
  8014ce:	c1 e8 0c             	shr    $0xc,%eax
  8014d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  8014d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014d7:	01 c0                	add    %eax,%eax
  8014d9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8014e0:	c1 e8 1c             	shr    $0x1c,%eax
  8014e3:	83 f8 02             	cmp    $0x2,%eax
  8014e6:	74 14                	je     8014fc <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  8014e8:	ff 75 f4             	pushl  -0xc(%ebp)
  8014eb:	68 84 32 80 00       	push   $0x803284
  8014f0:	6a 41                	push   $0x41
  8014f2:	68 4b 32 80 00       	push   $0x80324b
  8014f7:	e8 a4 12 00 00       	call   8027a0 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  8014fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014ff:	01 c0                	add    %eax,%eax
  801501:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801508:	01 00 00 10 
		free(va);
  80150c:	83 ec 0c             	sub    $0xc,%esp
  80150f:	ff 75 08             	pushl  0x8(%ebp)
  801512:	e8 8e 02 00 00       	call   8017a5 <free>
  801517:	83 c4 10             	add    $0x10,%esp
}
  80151a:	90                   	nop
  80151b:	c9                   	leave  
  80151c:	c3                   	ret    

0080151d <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80151d:	55                   	push   %ebp
  80151e:	89 e5                	mov    %esp,%ebp
  801520:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801523:	e8 51 fe ff ff       	call   801379 <uheap_init>
	if (size == 0) return NULL ;
  801528:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80152c:	75 0a                	jne    801538 <malloc+0x1b>
  80152e:	b8 00 00 00 00       	mov    $0x0,%eax
  801533:	e9 6b 02 00 00       	jmp    8017a3 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801538:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80153f:	77 13                	ja     801554 <malloc+0x37>
			return alloc_block(size);
  801541:	83 ec 0c             	sub    $0xc,%esp
  801544:	ff 75 08             	pushl  0x8(%ebp)
  801547:	e8 e4 0b 00 00       	call   802130 <alloc_block>
  80154c:	83 c4 10             	add    $0x10,%esp
  80154f:	e9 4f 02 00 00       	jmp    8017a3 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801554:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80155b:	76 0a                	jbe    801567 <malloc+0x4a>
			return NULL;
  80155d:	b8 00 00 00 00       	mov    $0x0,%eax
  801562:	e9 3c 02 00 00       	jmp    8017a3 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801567:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80156e:	8b 55 08             	mov    0x8(%ebp),%edx
  801571:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801574:	01 d0                	add    %edx,%eax
  801576:	48                   	dec    %eax
  801577:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80157a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80157d:	ba 00 00 00 00       	mov    $0x0,%edx
  801582:	f7 75 d4             	divl   -0x2c(%ebp)
  801585:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801588:	29 d0                	sub    %edx,%eax
  80158a:	c1 e8 0c             	shr    $0xc,%eax
  80158d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801590:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801597:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80159a:	01 c0                	add    %eax,%eax
  80159c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  80159f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8015a2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8015a9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8015ac:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  8015b3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8015ba:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8015c1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8015c8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8015cf:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  8015d6:	eb 64                	jmp    80163c <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8015d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015db:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8015e0:	01 c0                	add    %eax,%eax
  8015e2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8015e9:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8015ee:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  8015f1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8015f4:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8015f7:	75 0e                	jne    801607 <malloc+0xea>
			{
				exLink = cur;
  8015f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015fc:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  8015ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801602:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801605:	eb 3b                	jmp    801642 <malloc+0x125>
			}
			if (len > wLen)
  801607:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80160a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80160d:	76 12                	jbe    801621 <malloc+0x104>
			{
				wLen = len;
  80160f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801612:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801615:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801618:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  80161b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80161e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801621:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801624:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801627:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80162a:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80162f:	01 c0                	add    %eax,%eax
  801631:	40                   	inc    %eax
  801632:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801639:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  80163c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801640:	75 96                	jne    8015d8 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801642:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801646:	74 4f                	je     801697 <malloc+0x17a>
		{
			idx = exLink - 1;
  801648:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80164b:	48                   	dec    %eax
  80164c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  80164f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801653:	75 1c                	jne    801671 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801655:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801658:	01 c0                	add    %eax,%eax
  80165a:	40                   	inc    %eax
  80165b:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801662:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801665:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80166c:	e9 e2 00 00 00       	jmp    801753 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  801671:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801674:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801679:	01 c0                	add    %eax,%eax
  80167b:	8d 50 01             	lea    0x1(%eax),%edx
  80167e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801681:	01 c0                	add    %eax,%eax
  801683:	40                   	inc    %eax
  801684:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80168b:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801692:	e9 bc 00 00 00       	jmp    801753 <malloc+0x236>
		}
		else if (wLen > need)
  801697:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80169a:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80169d:	76 77                	jbe    801716 <malloc+0x1f9>
		{
			idx = wLink - 1;
  80169f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8016a2:	48                   	dec    %eax
  8016a3:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  8016a6:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8016a9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8016ac:	01 d0                	add    %edx,%eax
  8016ae:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  8016b1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8016b4:	01 c0                	add    %eax,%eax
  8016b6:	89 c2                	mov    %eax,%edx
  8016b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016bb:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8016be:	0d 00 00 00 30       	or     $0x30000000,%eax
  8016c3:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8016ca:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8016cd:	01 c0                	add    %eax,%eax
  8016cf:	8d 50 01             	lea    0x1(%eax),%edx
  8016d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8016d5:	01 c0                	add    %eax,%eax
  8016d7:	40                   	inc    %eax
  8016d8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8016df:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  8016e6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8016ea:	75 12                	jne    8016fe <malloc+0x1e1>
				__uhm[head] = r + 1;
  8016ec:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8016ef:	8d 50 01             	lea    0x1(%eax),%edx
  8016f2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8016f5:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8016fc:	eb 55                	jmp    801753 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  8016fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801701:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801706:	01 c0                	add    %eax,%eax
  801708:	40                   	inc    %eax
  801709:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80170c:	42                   	inc    %edx
  80170d:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801714:	eb 3d                	jmp    801753 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801716:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  80171c:	a1 20 41 80 00       	mov    0x804120,%eax
  801721:	29 c2                	sub    %eax,%edx
  801723:	89 d0                	mov    %edx,%eax
  801725:	c1 e8 0c             	shr    $0xc,%eax
  801728:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  80172b:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80172e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801731:	01 d0                	add    %edx,%eax
  801733:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801736:	76 07                	jbe    80173f <malloc+0x222>
				return NULL;
  801738:	b8 00 00 00 00       	mov    $0x0,%eax
  80173d:	eb 64                	jmp    8017a3 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  80173f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801742:	c1 e0 0c             	shl    $0xc,%eax
  801745:	89 c2                	mov    %eax,%edx
  801747:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80174c:	01 d0                	add    %edx,%eax
  80174e:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801753:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801756:	01 c0                	add    %eax,%eax
  801758:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80175b:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801761:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801768:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80176b:	01 c0                	add    %eax,%eax
  80176d:	40                   	inc    %eax
  80176e:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801775:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801779:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80177c:	c1 e0 0c             	shl    $0xc,%eax
  80177f:	89 c2                	mov    %eax,%edx
  801781:	a1 20 41 80 00       	mov    0x804120,%eax
  801786:	01 d0                	add    %edx,%eax
  801788:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  80178b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80178e:	c1 e0 0c             	shl    $0xc,%eax
  801791:	83 ec 08             	sub    $0x8,%esp
  801794:	50                   	push   %eax
  801795:	ff 75 b8             	pushl  -0x48(%ebp)
  801798:	e8 bc 08 00 00       	call   802059 <sys_allocate_user_mem>
  80179d:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  8017a0:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8017a3:	c9                   	leave  
  8017a4:	c3                   	ret    

008017a5 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8017a5:	55                   	push   %ebp
  8017a6:	89 e5                	mov    %esp,%ebp
  8017a8:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  8017ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ae:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  8017b1:	a1 20 41 80 00       	mov    0x804120,%eax
  8017b6:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8017b9:	72 0a                	jb     8017c5 <free+0x20>
  8017bb:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8017c0:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8017c3:	72 17                	jb     8017dc <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8017c5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8017c8:	68 b8 32 80 00       	push   $0x8032b8
  8017cd:	68 a8 00 00 00       	push   $0xa8
  8017d2:	68 4b 32 80 00       	push   $0x80324b
  8017d7:	e8 c4 0f 00 00       	call   8027a0 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8017dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017df:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8017e2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8017e5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8017ea:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8017ed:	a1 20 41 80 00       	mov    0x804120,%eax
  8017f2:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8017f5:	29 c2                	sub    %eax,%edx
  8017f7:	89 d0                	mov    %edx,%eax
  8017f9:	c1 e8 0c             	shr    $0xc,%eax
  8017fc:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  8017ff:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801802:	01 c0                	add    %eax,%eax
  801804:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80180b:	c1 e8 1c             	shr    $0x1c,%eax
  80180e:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  801811:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801815:	75 1b                	jne    801832 <free+0x8d>
  801817:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80181a:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80181d:	74 13                	je     801832 <free+0x8d>
		{
			free_block(virtual_address);
  80181f:	83 ec 0c             	sub    $0xc,%esp
  801822:	ff 75 08             	pushl  0x8(%ebp)
  801825:	e8 d5 0b 00 00       	call   8023ff <free_block>
  80182a:	83 c4 10             	add    $0x10,%esp
			return;
  80182d:	e9 58 02 00 00       	jmp    801a8a <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801832:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801836:	75 08                	jne    801840 <free+0x9b>
  801838:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80183b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80183e:	74 17                	je     801857 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801840:	ff 75 d4             	pushl  -0x2c(%ebp)
  801843:	68 b8 32 80 00       	push   $0x8032b8
  801848:	68 b4 00 00 00       	push   $0xb4
  80184d:	68 4b 32 80 00       	push   $0x80324b
  801852:	e8 49 0f 00 00       	call   8027a0 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801857:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80185a:	01 c0                	add    %eax,%eax
  80185c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801863:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801868:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  80186b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80186e:	c1 e0 0c             	shl    $0xc,%eax
  801871:	83 ec 08             	sub    $0x8,%esp
  801874:	50                   	push   %eax
  801875:	ff 75 d4             	pushl  -0x2c(%ebp)
  801878:	e8 c0 07 00 00       	call   80203d <sys_free_user_mem>
  80187d:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801880:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801887:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80188a:	01 c0                	add    %eax,%eax
  80188c:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  80188f:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801895:	a1 20 41 80 00       	mov    0x804120,%eax
  80189a:	29 c2                	sub    %eax,%edx
  80189c:	89 d0                	mov    %edx,%eax
  80189e:	c1 e8 0c             	shr    $0xc,%eax
  8018a1:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  8018a4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8018ab:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018b2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8018b5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018bc:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8018bf:	eb 21                	jmp    8018e2 <free+0x13d>
		{
			pp = prv;
  8018c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8018c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8018cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018d0:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8018d5:	01 c0                	add    %eax,%eax
  8018d7:	40                   	inc    %eax
  8018d8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018df:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8018e2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8018e6:	74 09                	je     8018f1 <free+0x14c>
  8018e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018eb:	48                   	dec    %eax
  8018ec:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8018ef:	72 d0                	jb     8018c1 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8018f1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8018f4:	01 c0                	add    %eax,%eax
  8018f6:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8018fd:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801901:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801904:	01 c0                	add    %eax,%eax
  801906:	40                   	inc    %eax
  801907:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80190e:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801912:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801915:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801918:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80191b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80191e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801921:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801924:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801927:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  80192a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80192e:	74 6b                	je     80199b <free+0x1f6>
  801930:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801933:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801936:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801939:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80193c:	01 d0                	add    %edx,%eax
  80193e:	39 c1                	cmp    %eax,%ecx
  801940:	75 59                	jne    80199b <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801942:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801945:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80194a:	01 c0                	add    %eax,%eax
  80194c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801953:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801958:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  80195b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80195e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801963:	01 c0                	add    %eax,%eax
  801965:	40                   	inc    %eax
  801966:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80196d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  801970:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801973:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801978:	01 c0                	add    %eax,%eax
  80197a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801981:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  801985:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801988:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80198d:	01 c0                	add    %eax,%eax
  80198f:	40                   	inc    %eax
  801990:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801997:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  80199b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80199f:	74 44                	je     8019e5 <free+0x240>
  8019a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019a4:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8019a9:	01 c0                	add    %eax,%eax
  8019ab:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019b2:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8019b7:	89 c2                	mov    %eax,%edx
  8019b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019bc:	01 d0                	add    %edx,%eax
  8019be:	48                   	dec    %eax
  8019bf:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8019c2:	75 21                	jne    8019e5 <free+0x240>
		{
			start = prv - 1;
  8019c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019c7:	48                   	dec    %eax
  8019c8:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8019cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019ce:	01 c0                	add    %eax,%eax
  8019d0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019d7:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8019dc:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  8019df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019e2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8019e5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8019e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8019eb:	01 d0                	add    %edx,%eax
  8019ed:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  8019f0:	75 3e                	jne    801a30 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  8019f2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019f5:	01 c0                	add    %eax,%eax
  8019f7:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8019fe:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  801a02:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a05:	01 c0                	add    %eax,%eax
  801a07:	40                   	inc    %eax
  801a08:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a0f:	00 00 00 00 
			link = 0;
  801a13:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  801a1a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a1d:	c1 e0 0c             	shl    $0xc,%eax
  801a20:	89 c2                	mov    %eax,%edx
  801a22:	a1 20 41 80 00       	mov    0x804120,%eax
  801a27:	01 d0                	add    %edx,%eax
  801a29:	a3 4c 40 80 00       	mov    %eax,0x80404c
  801a2e:	eb 2e                	jmp    801a5e <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  801a30:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a33:	01 c0                	add    %eax,%eax
  801a35:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801a38:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  801a3e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  801a45:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a48:	01 c0                	add    %eax,%eax
  801a4a:	8d 50 01             	lea    0x1(%eax),%edx
  801a4d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a50:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  801a57:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a5a:	40                   	inc    %eax
  801a5b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  801a5e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801a62:	75 0f                	jne    801a73 <free+0x2ce>
			__uhm[head] = link;
  801a64:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801a67:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a6a:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801a71:	eb 17                	jmp    801a8a <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  801a73:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a76:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801a7b:	01 c0                	add    %eax,%eax
  801a7d:	8d 50 01             	lea    0x1(%eax),%edx
  801a80:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a83:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  801a8a:	c9                   	leave  
  801a8b:	c3                   	ret    

00801a8c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801a8c:	55                   	push   %ebp
  801a8d:	89 e5                	mov    %esp,%ebp
  801a8f:	83 ec 18             	sub    $0x18,%esp
  801a92:	8b 45 10             	mov    0x10(%ebp),%eax
  801a95:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a98:	e8 dc f8 ff ff       	call   801379 <uheap_init>
	if (size == 0) return NULL ;
  801a9d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801aa1:	75 07                	jne    801aaa <smalloc+0x1e>
  801aa3:	b8 00 00 00 00       	mov    $0x0,%eax
  801aa8:	eb 17                	jmp    801ac1 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801aaa:	83 ec 04             	sub    $0x4,%esp
  801aad:	68 dc 32 80 00       	push   $0x8032dc
  801ab2:	68 fa 00 00 00       	push   $0xfa
  801ab7:	68 4b 32 80 00       	push   $0x80324b
  801abc:	e8 df 0c 00 00       	call   8027a0 <_panic>
}
  801ac1:	c9                   	leave  
  801ac2:	c3                   	ret    

00801ac3 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801ac3:	55                   	push   %ebp
  801ac4:	89 e5                	mov    %esp,%ebp
  801ac6:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ac9:	e8 ab f8 ff ff       	call   801379 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801ace:	83 ec 04             	sub    $0x4,%esp
  801ad1:	68 04 33 80 00       	push   $0x803304
  801ad6:	68 0a 01 00 00       	push   $0x10a
  801adb:	68 4b 32 80 00       	push   $0x80324b
  801ae0:	e8 bb 0c 00 00       	call   8027a0 <_panic>

00801ae5 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801ae5:	55                   	push   %ebp
  801ae6:	89 e5                	mov    %esp,%ebp
  801ae8:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801aeb:	83 ec 04             	sub    $0x4,%esp
  801aee:	68 28 33 80 00       	push   $0x803328
  801af3:	68 19 01 00 00       	push   $0x119
  801af8:	68 4b 32 80 00       	push   $0x80324b
  801afd:	e8 9e 0c 00 00       	call   8027a0 <_panic>

00801b02 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801b02:	55                   	push   %ebp
  801b03:	89 e5                	mov    %esp,%ebp
  801b05:	57                   	push   %edi
  801b06:	56                   	push   %esi
  801b07:	53                   	push   %ebx
  801b08:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801b0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b11:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b14:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b17:	8b 7d 18             	mov    0x18(%ebp),%edi
  801b1a:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801b1d:	cd 30                	int    $0x30
  801b1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801b22:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801b25:	83 c4 10             	add    $0x10,%esp
  801b28:	5b                   	pop    %ebx
  801b29:	5e                   	pop    %esi
  801b2a:	5f                   	pop    %edi
  801b2b:	5d                   	pop    %ebp
  801b2c:	c3                   	ret    

00801b2d <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801b2d:	55                   	push   %ebp
  801b2e:	89 e5                	mov    %esp,%ebp
  801b30:	83 ec 04             	sub    $0x4,%esp
  801b33:	8b 45 10             	mov    0x10(%ebp),%eax
  801b36:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801b39:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b3c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801b40:	8b 45 08             	mov    0x8(%ebp),%eax
  801b43:	6a 00                	push   $0x0
  801b45:	51                   	push   %ecx
  801b46:	52                   	push   %edx
  801b47:	ff 75 0c             	pushl  0xc(%ebp)
  801b4a:	50                   	push   %eax
  801b4b:	6a 00                	push   $0x0
  801b4d:	e8 b0 ff ff ff       	call   801b02 <syscall>
  801b52:	83 c4 18             	add    $0x18,%esp
}
  801b55:	90                   	nop
  801b56:	c9                   	leave  
  801b57:	c3                   	ret    

00801b58 <sys_cgetc>:

int
sys_cgetc(void)
{
  801b58:	55                   	push   %ebp
  801b59:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801b5b:	6a 00                	push   $0x0
  801b5d:	6a 00                	push   $0x0
  801b5f:	6a 00                	push   $0x0
  801b61:	6a 00                	push   $0x0
  801b63:	6a 00                	push   $0x0
  801b65:	6a 02                	push   $0x2
  801b67:	e8 96 ff ff ff       	call   801b02 <syscall>
  801b6c:	83 c4 18             	add    $0x18,%esp
}
  801b6f:	c9                   	leave  
  801b70:	c3                   	ret    

00801b71 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801b71:	55                   	push   %ebp
  801b72:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801b74:	6a 00                	push   $0x0
  801b76:	6a 00                	push   $0x0
  801b78:	6a 00                	push   $0x0
  801b7a:	6a 00                	push   $0x0
  801b7c:	6a 00                	push   $0x0
  801b7e:	6a 03                	push   $0x3
  801b80:	e8 7d ff ff ff       	call   801b02 <syscall>
  801b85:	83 c4 18             	add    $0x18,%esp
}
  801b88:	90                   	nop
  801b89:	c9                   	leave  
  801b8a:	c3                   	ret    

00801b8b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801b8b:	55                   	push   %ebp
  801b8c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801b8e:	6a 00                	push   $0x0
  801b90:	6a 00                	push   $0x0
  801b92:	6a 00                	push   $0x0
  801b94:	6a 00                	push   $0x0
  801b96:	6a 00                	push   $0x0
  801b98:	6a 04                	push   $0x4
  801b9a:	e8 63 ff ff ff       	call   801b02 <syscall>
  801b9f:	83 c4 18             	add    $0x18,%esp
}
  801ba2:	90                   	nop
  801ba3:	c9                   	leave  
  801ba4:	c3                   	ret    

00801ba5 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ba5:	55                   	push   %ebp
  801ba6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801ba8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bab:	8b 45 08             	mov    0x8(%ebp),%eax
  801bae:	6a 00                	push   $0x0
  801bb0:	6a 00                	push   $0x0
  801bb2:	6a 00                	push   $0x0
  801bb4:	52                   	push   %edx
  801bb5:	50                   	push   %eax
  801bb6:	6a 08                	push   $0x8
  801bb8:	e8 45 ff ff ff       	call   801b02 <syscall>
  801bbd:	83 c4 18             	add    $0x18,%esp
}
  801bc0:	c9                   	leave  
  801bc1:	c3                   	ret    

00801bc2 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801bc2:	55                   	push   %ebp
  801bc3:	89 e5                	mov    %esp,%ebp
  801bc5:	56                   	push   %esi
  801bc6:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801bc7:	8b 75 18             	mov    0x18(%ebp),%esi
  801bca:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801bcd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801bd0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd6:	56                   	push   %esi
  801bd7:	53                   	push   %ebx
  801bd8:	51                   	push   %ecx
  801bd9:	52                   	push   %edx
  801bda:	50                   	push   %eax
  801bdb:	6a 09                	push   $0x9
  801bdd:	e8 20 ff ff ff       	call   801b02 <syscall>
  801be2:	83 c4 18             	add    $0x18,%esp
}
  801be5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801be8:	5b                   	pop    %ebx
  801be9:	5e                   	pop    %esi
  801bea:	5d                   	pop    %ebp
  801beb:	c3                   	ret    

00801bec <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801bec:	55                   	push   %ebp
  801bed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801bef:	6a 00                	push   $0x0
  801bf1:	6a 00                	push   $0x0
  801bf3:	6a 00                	push   $0x0
  801bf5:	6a 00                	push   $0x0
  801bf7:	ff 75 08             	pushl  0x8(%ebp)
  801bfa:	6a 0a                	push   $0xa
  801bfc:	e8 01 ff ff ff       	call   801b02 <syscall>
  801c01:	83 c4 18             	add    $0x18,%esp
}
  801c04:	c9                   	leave  
  801c05:	c3                   	ret    

00801c06 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801c06:	55                   	push   %ebp
  801c07:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801c09:	6a 00                	push   $0x0
  801c0b:	6a 00                	push   $0x0
  801c0d:	6a 00                	push   $0x0
  801c0f:	ff 75 0c             	pushl  0xc(%ebp)
  801c12:	ff 75 08             	pushl  0x8(%ebp)
  801c15:	6a 0b                	push   $0xb
  801c17:	e8 e6 fe ff ff       	call   801b02 <syscall>
  801c1c:	83 c4 18             	add    $0x18,%esp
}
  801c1f:	c9                   	leave  
  801c20:	c3                   	ret    

00801c21 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801c21:	55                   	push   %ebp
  801c22:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801c24:	6a 00                	push   $0x0
  801c26:	6a 00                	push   $0x0
  801c28:	6a 00                	push   $0x0
  801c2a:	6a 00                	push   $0x0
  801c2c:	6a 00                	push   $0x0
  801c2e:	6a 0c                	push   $0xc
  801c30:	e8 cd fe ff ff       	call   801b02 <syscall>
  801c35:	83 c4 18             	add    $0x18,%esp
}
  801c38:	c9                   	leave  
  801c39:	c3                   	ret    

00801c3a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801c3a:	55                   	push   %ebp
  801c3b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801c3d:	6a 00                	push   $0x0
  801c3f:	6a 00                	push   $0x0
  801c41:	6a 00                	push   $0x0
  801c43:	6a 00                	push   $0x0
  801c45:	6a 00                	push   $0x0
  801c47:	6a 0d                	push   $0xd
  801c49:	e8 b4 fe ff ff       	call   801b02 <syscall>
  801c4e:	83 c4 18             	add    $0x18,%esp
}
  801c51:	c9                   	leave  
  801c52:	c3                   	ret    

00801c53 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801c53:	55                   	push   %ebp
  801c54:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801c56:	6a 00                	push   $0x0
  801c58:	6a 00                	push   $0x0
  801c5a:	6a 00                	push   $0x0
  801c5c:	6a 00                	push   $0x0
  801c5e:	6a 00                	push   $0x0
  801c60:	6a 0e                	push   $0xe
  801c62:	e8 9b fe ff ff       	call   801b02 <syscall>
  801c67:	83 c4 18             	add    $0x18,%esp
}
  801c6a:	c9                   	leave  
  801c6b:	c3                   	ret    

00801c6c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801c6c:	55                   	push   %ebp
  801c6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801c6f:	6a 00                	push   $0x0
  801c71:	6a 00                	push   $0x0
  801c73:	6a 00                	push   $0x0
  801c75:	6a 00                	push   $0x0
  801c77:	6a 00                	push   $0x0
  801c79:	6a 0f                	push   $0xf
  801c7b:	e8 82 fe ff ff       	call   801b02 <syscall>
  801c80:	83 c4 18             	add    $0x18,%esp
}
  801c83:	c9                   	leave  
  801c84:	c3                   	ret    

00801c85 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801c85:	55                   	push   %ebp
  801c86:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801c88:	6a 00                	push   $0x0
  801c8a:	6a 00                	push   $0x0
  801c8c:	6a 00                	push   $0x0
  801c8e:	6a 00                	push   $0x0
  801c90:	ff 75 08             	pushl  0x8(%ebp)
  801c93:	6a 10                	push   $0x10
  801c95:	e8 68 fe ff ff       	call   801b02 <syscall>
  801c9a:	83 c4 18             	add    $0x18,%esp
}
  801c9d:	c9                   	leave  
  801c9e:	c3                   	ret    

00801c9f <sys_scarce_memory>:

void sys_scarce_memory()
{
  801c9f:	55                   	push   %ebp
  801ca0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801ca2:	6a 00                	push   $0x0
  801ca4:	6a 00                	push   $0x0
  801ca6:	6a 00                	push   $0x0
  801ca8:	6a 00                	push   $0x0
  801caa:	6a 00                	push   $0x0
  801cac:	6a 11                	push   $0x11
  801cae:	e8 4f fe ff ff       	call   801b02 <syscall>
  801cb3:	83 c4 18             	add    $0x18,%esp
}
  801cb6:	90                   	nop
  801cb7:	c9                   	leave  
  801cb8:	c3                   	ret    

00801cb9 <sys_cputc>:

void
sys_cputc(const char c)
{
  801cb9:	55                   	push   %ebp
  801cba:	89 e5                	mov    %esp,%ebp
  801cbc:	83 ec 04             	sub    $0x4,%esp
  801cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801cc5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801cc9:	6a 00                	push   $0x0
  801ccb:	6a 00                	push   $0x0
  801ccd:	6a 00                	push   $0x0
  801ccf:	6a 00                	push   $0x0
  801cd1:	50                   	push   %eax
  801cd2:	6a 01                	push   $0x1
  801cd4:	e8 29 fe ff ff       	call   801b02 <syscall>
  801cd9:	83 c4 18             	add    $0x18,%esp
}
  801cdc:	90                   	nop
  801cdd:	c9                   	leave  
  801cde:	c3                   	ret    

00801cdf <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801cdf:	55                   	push   %ebp
  801ce0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801ce2:	6a 00                	push   $0x0
  801ce4:	6a 00                	push   $0x0
  801ce6:	6a 00                	push   $0x0
  801ce8:	6a 00                	push   $0x0
  801cea:	6a 00                	push   $0x0
  801cec:	6a 14                	push   $0x14
  801cee:	e8 0f fe ff ff       	call   801b02 <syscall>
  801cf3:	83 c4 18             	add    $0x18,%esp
}
  801cf6:	90                   	nop
  801cf7:	c9                   	leave  
  801cf8:	c3                   	ret    

00801cf9 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801cf9:	55                   	push   %ebp
  801cfa:	89 e5                	mov    %esp,%ebp
  801cfc:	83 ec 04             	sub    $0x4,%esp
  801cff:	8b 45 10             	mov    0x10(%ebp),%eax
  801d02:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801d05:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d08:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0f:	6a 00                	push   $0x0
  801d11:	51                   	push   %ecx
  801d12:	52                   	push   %edx
  801d13:	ff 75 0c             	pushl  0xc(%ebp)
  801d16:	50                   	push   %eax
  801d17:	6a 15                	push   $0x15
  801d19:	e8 e4 fd ff ff       	call   801b02 <syscall>
  801d1e:	83 c4 18             	add    $0x18,%esp
}
  801d21:	c9                   	leave  
  801d22:	c3                   	ret    

00801d23 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801d23:	55                   	push   %ebp
  801d24:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801d26:	8b 55 10             	mov    0x10(%ebp),%edx
  801d29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d2c:	6a 00                	push   $0x0
  801d2e:	6a 00                	push   $0x0
  801d30:	52                   	push   %edx
  801d31:	50                   	push   %eax
  801d32:	ff 75 08             	pushl  0x8(%ebp)
  801d35:	6a 16                	push   $0x16
  801d37:	e8 c6 fd ff ff       	call   801b02 <syscall>
  801d3c:	83 c4 18             	add    $0x18,%esp
}
  801d3f:	c9                   	leave  
  801d40:	c3                   	ret    

00801d41 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801d41:	55                   	push   %ebp
  801d42:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d44:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d47:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4a:	6a 00                	push   $0x0
  801d4c:	6a 00                	push   $0x0
  801d4e:	6a 00                	push   $0x0
  801d50:	52                   	push   %edx
  801d51:	50                   	push   %eax
  801d52:	6a 17                	push   $0x17
  801d54:	e8 a9 fd ff ff       	call   801b02 <syscall>
  801d59:	83 c4 18             	add    $0x18,%esp
}
  801d5c:	c9                   	leave  
  801d5d:	c3                   	ret    

00801d5e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801d5e:	55                   	push   %ebp
  801d5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d61:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d64:	8b 45 08             	mov    0x8(%ebp),%eax
  801d67:	6a 00                	push   $0x0
  801d69:	6a 00                	push   $0x0
  801d6b:	6a 00                	push   $0x0
  801d6d:	52                   	push   %edx
  801d6e:	50                   	push   %eax
  801d6f:	6a 18                	push   $0x18
  801d71:	e8 8c fd ff ff       	call   801b02 <syscall>
  801d76:	83 c4 18             	add    $0x18,%esp
}
  801d79:	c9                   	leave  
  801d7a:	c3                   	ret    

00801d7b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801d7b:	55                   	push   %ebp
  801d7c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801d7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d81:	6a 00                	push   $0x0
  801d83:	ff 75 14             	pushl  0x14(%ebp)
  801d86:	ff 75 10             	pushl  0x10(%ebp)
  801d89:	ff 75 0c             	pushl  0xc(%ebp)
  801d8c:	50                   	push   %eax
  801d8d:	6a 19                	push   $0x19
  801d8f:	e8 6e fd ff ff       	call   801b02 <syscall>
  801d94:	83 c4 18             	add    $0x18,%esp
}
  801d97:	c9                   	leave  
  801d98:	c3                   	ret    

00801d99 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801d99:	55                   	push   %ebp
  801d9a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9f:	6a 00                	push   $0x0
  801da1:	6a 00                	push   $0x0
  801da3:	6a 00                	push   $0x0
  801da5:	6a 00                	push   $0x0
  801da7:	50                   	push   %eax
  801da8:	6a 1a                	push   $0x1a
  801daa:	e8 53 fd ff ff       	call   801b02 <syscall>
  801daf:	83 c4 18             	add    $0x18,%esp
}
  801db2:	90                   	nop
  801db3:	c9                   	leave  
  801db4:	c3                   	ret    

00801db5 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801db5:	55                   	push   %ebp
  801db6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801db8:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbb:	6a 00                	push   $0x0
  801dbd:	6a 00                	push   $0x0
  801dbf:	6a 00                	push   $0x0
  801dc1:	6a 00                	push   $0x0
  801dc3:	50                   	push   %eax
  801dc4:	6a 1b                	push   $0x1b
  801dc6:	e8 37 fd ff ff       	call   801b02 <syscall>
  801dcb:	83 c4 18             	add    $0x18,%esp
}
  801dce:	c9                   	leave  
  801dcf:	c3                   	ret    

00801dd0 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801dd0:	55                   	push   %ebp
  801dd1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801dd3:	6a 00                	push   $0x0
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 00                	push   $0x0
  801ddb:	6a 00                	push   $0x0
  801ddd:	6a 05                	push   $0x5
  801ddf:	e8 1e fd ff ff       	call   801b02 <syscall>
  801de4:	83 c4 18             	add    $0x18,%esp
}
  801de7:	c9                   	leave  
  801de8:	c3                   	ret    

00801de9 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801de9:	55                   	push   %ebp
  801dea:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801dec:	6a 00                	push   $0x0
  801dee:	6a 00                	push   $0x0
  801df0:	6a 00                	push   $0x0
  801df2:	6a 00                	push   $0x0
  801df4:	6a 00                	push   $0x0
  801df6:	6a 06                	push   $0x6
  801df8:	e8 05 fd ff ff       	call   801b02 <syscall>
  801dfd:	83 c4 18             	add    $0x18,%esp
}
  801e00:	c9                   	leave  
  801e01:	c3                   	ret    

00801e02 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801e02:	55                   	push   %ebp
  801e03:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801e05:	6a 00                	push   $0x0
  801e07:	6a 00                	push   $0x0
  801e09:	6a 00                	push   $0x0
  801e0b:	6a 00                	push   $0x0
  801e0d:	6a 00                	push   $0x0
  801e0f:	6a 07                	push   $0x7
  801e11:	e8 ec fc ff ff       	call   801b02 <syscall>
  801e16:	83 c4 18             	add    $0x18,%esp
}
  801e19:	c9                   	leave  
  801e1a:	c3                   	ret    

00801e1b <sys_exit_env>:


void sys_exit_env(void)
{
  801e1b:	55                   	push   %ebp
  801e1c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801e1e:	6a 00                	push   $0x0
  801e20:	6a 00                	push   $0x0
  801e22:	6a 00                	push   $0x0
  801e24:	6a 00                	push   $0x0
  801e26:	6a 00                	push   $0x0
  801e28:	6a 1c                	push   $0x1c
  801e2a:	e8 d3 fc ff ff       	call   801b02 <syscall>
  801e2f:	83 c4 18             	add    $0x18,%esp
}
  801e32:	90                   	nop
  801e33:	c9                   	leave  
  801e34:	c3                   	ret    

00801e35 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801e35:	55                   	push   %ebp
  801e36:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801e38:	6a 00                	push   $0x0
  801e3a:	6a 00                	push   $0x0
  801e3c:	ff 75 10             	pushl  0x10(%ebp)
  801e3f:	ff 75 0c             	pushl  0xc(%ebp)
  801e42:	ff 75 08             	pushl  0x8(%ebp)
  801e45:	6a 13                	push   $0x13
  801e47:	e8 b6 fc ff ff       	call   801b02 <syscall>
  801e4c:	83 c4 18             	add    $0x18,%esp
	return ;
  801e4f:	90                   	nop
}
  801e50:	c9                   	leave  
  801e51:	c3                   	ret    

00801e52 <sys_rcr2>:
uint32 sys_rcr2()
{
  801e52:	55                   	push   %ebp
  801e53:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801e55:	6a 00                	push   $0x0
  801e57:	6a 00                	push   $0x0
  801e59:	6a 00                	push   $0x0
  801e5b:	6a 00                	push   $0x0
  801e5d:	6a 00                	push   $0x0
  801e5f:	6a 1e                	push   $0x1e
  801e61:	e8 9c fc ff ff       	call   801b02 <syscall>
  801e66:	83 c4 18             	add    $0x18,%esp
}
  801e69:	c9                   	leave  
  801e6a:	c3                   	ret    

00801e6b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801e6b:	55                   	push   %ebp
  801e6c:	89 e5                	mov    %esp,%ebp
  801e6e:	83 ec 04             	sub    $0x4,%esp
  801e71:	8b 45 08             	mov    0x8(%ebp),%eax
  801e74:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801e77:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801e7b:	6a 00                	push   $0x0
  801e7d:	6a 00                	push   $0x0
  801e7f:	6a 00                	push   $0x0
  801e81:	6a 00                	push   $0x0
  801e83:	50                   	push   %eax
  801e84:	6a 1f                	push   $0x1f
  801e86:	e8 77 fc ff ff       	call   801b02 <syscall>
  801e8b:	83 c4 18             	add    $0x18,%esp
	return ;
  801e8e:	90                   	nop
}
  801e8f:	c9                   	leave  
  801e90:	c3                   	ret    

00801e91 <rsttst>:
void rsttst()
{
  801e91:	55                   	push   %ebp
  801e92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801e94:	6a 00                	push   $0x0
  801e96:	6a 00                	push   $0x0
  801e98:	6a 00                	push   $0x0
  801e9a:	6a 00                	push   $0x0
  801e9c:	6a 00                	push   $0x0
  801e9e:	6a 21                	push   $0x21
  801ea0:	e8 5d fc ff ff       	call   801b02 <syscall>
  801ea5:	83 c4 18             	add    $0x18,%esp
	return ;
  801ea8:	90                   	nop
}
  801ea9:	c9                   	leave  
  801eaa:	c3                   	ret    

00801eab <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801eab:	55                   	push   %ebp
  801eac:	89 e5                	mov    %esp,%ebp
  801eae:	83 ec 04             	sub    $0x4,%esp
  801eb1:	8b 45 14             	mov    0x14(%ebp),%eax
  801eb4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801eb7:	8b 55 18             	mov    0x18(%ebp),%edx
  801eba:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ebe:	52                   	push   %edx
  801ebf:	50                   	push   %eax
  801ec0:	ff 75 10             	pushl  0x10(%ebp)
  801ec3:	ff 75 0c             	pushl  0xc(%ebp)
  801ec6:	ff 75 08             	pushl  0x8(%ebp)
  801ec9:	6a 20                	push   $0x20
  801ecb:	e8 32 fc ff ff       	call   801b02 <syscall>
  801ed0:	83 c4 18             	add    $0x18,%esp
	return ;
  801ed3:	90                   	nop
}
  801ed4:	c9                   	leave  
  801ed5:	c3                   	ret    

00801ed6 <chktst>:
void chktst(uint32 n)
{
  801ed6:	55                   	push   %ebp
  801ed7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 00                	push   $0x0
  801edd:	6a 00                	push   $0x0
  801edf:	6a 00                	push   $0x0
  801ee1:	ff 75 08             	pushl  0x8(%ebp)
  801ee4:	6a 22                	push   $0x22
  801ee6:	e8 17 fc ff ff       	call   801b02 <syscall>
  801eeb:	83 c4 18             	add    $0x18,%esp
	return ;
  801eee:	90                   	nop
}
  801eef:	c9                   	leave  
  801ef0:	c3                   	ret    

00801ef1 <inctst>:

void inctst()
{
  801ef1:	55                   	push   %ebp
  801ef2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ef4:	6a 00                	push   $0x0
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 00                	push   $0x0
  801efa:	6a 00                	push   $0x0
  801efc:	6a 00                	push   $0x0
  801efe:	6a 23                	push   $0x23
  801f00:	e8 fd fb ff ff       	call   801b02 <syscall>
  801f05:	83 c4 18             	add    $0x18,%esp
	return ;
  801f08:	90                   	nop
}
  801f09:	c9                   	leave  
  801f0a:	c3                   	ret    

00801f0b <gettst>:
uint32 gettst()
{
  801f0b:	55                   	push   %ebp
  801f0c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801f0e:	6a 00                	push   $0x0
  801f10:	6a 00                	push   $0x0
  801f12:	6a 00                	push   $0x0
  801f14:	6a 00                	push   $0x0
  801f16:	6a 00                	push   $0x0
  801f18:	6a 24                	push   $0x24
  801f1a:	e8 e3 fb ff ff       	call   801b02 <syscall>
  801f1f:	83 c4 18             	add    $0x18,%esp
}
  801f22:	c9                   	leave  
  801f23:	c3                   	ret    

00801f24 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801f24:	55                   	push   %ebp
  801f25:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801f27:	6a 00                	push   $0x0
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 00                	push   $0x0
  801f2f:	6a 00                	push   $0x0
  801f31:	6a 25                	push   $0x25
  801f33:	e8 ca fb ff ff       	call   801b02 <syscall>
  801f38:	83 c4 18             	add    $0x18,%esp
  801f3b:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801f40:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801f45:	c9                   	leave  
  801f46:	c3                   	ret    

00801f47 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801f47:	55                   	push   %ebp
  801f48:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f4d:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801f52:	6a 00                	push   $0x0
  801f54:	6a 00                	push   $0x0
  801f56:	6a 00                	push   $0x0
  801f58:	6a 00                	push   $0x0
  801f5a:	ff 75 08             	pushl  0x8(%ebp)
  801f5d:	6a 26                	push   $0x26
  801f5f:	e8 9e fb ff ff       	call   801b02 <syscall>
  801f64:	83 c4 18             	add    $0x18,%esp
	return ;
  801f67:	90                   	nop
}
  801f68:	c9                   	leave  
  801f69:	c3                   	ret    

00801f6a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801f6a:	55                   	push   %ebp
  801f6b:	89 e5                	mov    %esp,%ebp
  801f6d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801f6e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f71:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f74:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f77:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7a:	6a 00                	push   $0x0
  801f7c:	53                   	push   %ebx
  801f7d:	51                   	push   %ecx
  801f7e:	52                   	push   %edx
  801f7f:	50                   	push   %eax
  801f80:	6a 27                	push   $0x27
  801f82:	e8 7b fb ff ff       	call   801b02 <syscall>
  801f87:	83 c4 18             	add    $0x18,%esp
}
  801f8a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f8d:	c9                   	leave  
  801f8e:	c3                   	ret    

00801f8f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801f8f:	55                   	push   %ebp
  801f90:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801f92:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f95:	8b 45 08             	mov    0x8(%ebp),%eax
  801f98:	6a 00                	push   $0x0
  801f9a:	6a 00                	push   $0x0
  801f9c:	6a 00                	push   $0x0
  801f9e:	52                   	push   %edx
  801f9f:	50                   	push   %eax
  801fa0:	6a 28                	push   $0x28
  801fa2:	e8 5b fb ff ff       	call   801b02 <syscall>
  801fa7:	83 c4 18             	add    $0x18,%esp
}
  801faa:	c9                   	leave  
  801fab:	c3                   	ret    

00801fac <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801fac:	55                   	push   %ebp
  801fad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801faf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fb2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb8:	6a 00                	push   $0x0
  801fba:	51                   	push   %ecx
  801fbb:	ff 75 10             	pushl  0x10(%ebp)
  801fbe:	52                   	push   %edx
  801fbf:	50                   	push   %eax
  801fc0:	6a 29                	push   $0x29
  801fc2:	e8 3b fb ff ff       	call   801b02 <syscall>
  801fc7:	83 c4 18             	add    $0x18,%esp
}
  801fca:	c9                   	leave  
  801fcb:	c3                   	ret    

00801fcc <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801fcc:	55                   	push   %ebp
  801fcd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801fcf:	6a 00                	push   $0x0
  801fd1:	6a 00                	push   $0x0
  801fd3:	ff 75 10             	pushl  0x10(%ebp)
  801fd6:	ff 75 0c             	pushl  0xc(%ebp)
  801fd9:	ff 75 08             	pushl  0x8(%ebp)
  801fdc:	6a 12                	push   $0x12
  801fde:	e8 1f fb ff ff       	call   801b02 <syscall>
  801fe3:	83 c4 18             	add    $0x18,%esp
	return ;
  801fe6:	90                   	nop
}
  801fe7:	c9                   	leave  
  801fe8:	c3                   	ret    

00801fe9 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801fe9:	55                   	push   %ebp
  801fea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801fec:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fef:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff2:	6a 00                	push   $0x0
  801ff4:	6a 00                	push   $0x0
  801ff6:	6a 00                	push   $0x0
  801ff8:	52                   	push   %edx
  801ff9:	50                   	push   %eax
  801ffa:	6a 2a                	push   $0x2a
  801ffc:	e8 01 fb ff ff       	call   801b02 <syscall>
  802001:	83 c4 18             	add    $0x18,%esp
	return;
  802004:	90                   	nop
}
  802005:	c9                   	leave  
  802006:	c3                   	ret    

00802007 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802007:	55                   	push   %ebp
  802008:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80200a:	6a 00                	push   $0x0
  80200c:	6a 00                	push   $0x0
  80200e:	6a 00                	push   $0x0
  802010:	6a 00                	push   $0x0
  802012:	6a 00                	push   $0x0
  802014:	6a 2b                	push   $0x2b
  802016:	e8 e7 fa ff ff       	call   801b02 <syscall>
  80201b:	83 c4 18             	add    $0x18,%esp
}
  80201e:	c9                   	leave  
  80201f:	c3                   	ret    

00802020 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802020:	55                   	push   %ebp
  802021:	89 e5                	mov    %esp,%ebp
  802023:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802026:	83 ec 04             	sub    $0x4,%esp
  802029:	68 4c 33 80 00       	push   $0x80334c
  80202e:	68 0a 01 00 00       	push   $0x10a
  802033:	68 5c 33 80 00       	push   $0x80335c
  802038:	e8 63 07 00 00       	call   8027a0 <_panic>

0080203d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80203d:	55                   	push   %ebp
  80203e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802040:	6a 00                	push   $0x0
  802042:	6a 00                	push   $0x0
  802044:	6a 00                	push   $0x0
  802046:	ff 75 0c             	pushl  0xc(%ebp)
  802049:	ff 75 08             	pushl  0x8(%ebp)
  80204c:	6a 33                	push   $0x33
  80204e:	e8 af fa ff ff       	call   801b02 <syscall>
  802053:	83 c4 18             	add    $0x18,%esp
	return;
  802056:	90                   	nop
}
  802057:	c9                   	leave  
  802058:	c3                   	ret    

00802059 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802059:	55                   	push   %ebp
  80205a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80205c:	6a 00                	push   $0x0
  80205e:	6a 00                	push   $0x0
  802060:	6a 00                	push   $0x0
  802062:	ff 75 0c             	pushl  0xc(%ebp)
  802065:	ff 75 08             	pushl  0x8(%ebp)
  802068:	6a 34                	push   $0x34
  80206a:	e8 93 fa ff ff       	call   801b02 <syscall>
  80206f:	83 c4 18             	add    $0x18,%esp
	return ;
  802072:	90                   	nop
}
  802073:	c9                   	leave  
  802074:	c3                   	ret    

00802075 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802075:	55                   	push   %ebp
  802076:	89 e5                	mov    %esp,%ebp
  802078:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80207b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802082:	eb 36                	jmp    8020ba <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802084:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802087:	c1 e0 04             	shl    $0x4,%eax
  80208a:	05 60 40 80 00       	add    $0x804060,%eax
  80208f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802095:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802098:	c1 e0 04             	shl    $0x4,%eax
  80209b:	05 64 40 80 00       	add    $0x804064,%eax
  8020a0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8020a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020a9:	c1 e0 04             	shl    $0x4,%eax
  8020ac:	05 6c 40 80 00       	add    $0x80406c,%eax
  8020b1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8020b7:	ff 45 fc             	incl   -0x4(%ebp)
  8020ba:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8020be:	7e c4                	jle    802084 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8020c0:	90                   	nop
  8020c1:	c9                   	leave  
  8020c2:	c3                   	ret    

008020c3 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8020c3:	55                   	push   %ebp
  8020c4:	89 e5                	mov    %esp,%ebp
  8020c6:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8020c9:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8020d0:	eb 24                	jmp    8020f6 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8020d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020d5:	c1 e0 04             	shl    $0x4,%eax
  8020d8:	05 6c 40 80 00       	add    $0x80406c,%eax
  8020dd:	8b 00                	mov    (%eax),%eax
  8020df:	83 ec 04             	sub    $0x4,%esp
  8020e2:	50                   	push   %eax
  8020e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8020e6:	68 6c 33 80 00       	push   $0x80336c
  8020eb:	e8 a4 e3 ff ff       	call   800494 <cprintf>
  8020f0:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8020f3:	ff 45 f4             	incl   -0xc(%ebp)
  8020f6:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8020fa:	7e d6                	jle    8020d2 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8020fc:	90                   	nop
  8020fd:	c9                   	leave  
  8020fe:	c3                   	ret    

008020ff <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8020ff:	55                   	push   %ebp
  802100:	89 e5                	mov    %esp,%ebp
  802102:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802105:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802109:	75 07                	jne    802112 <get_block_size+0x13>
			return 0;
  80210b:	b8 00 00 00 00       	mov    $0x0,%eax
  802110:	eb 1c                	jmp    80212e <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802112:	8b 45 08             	mov    0x8(%ebp),%eax
  802115:	83 e8 0a             	sub    $0xa,%eax
  802118:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80211b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80211e:	8a 00                	mov    (%eax),%al
  802120:	0f b6 c0             	movzbl %al,%eax
  802123:	ba 01 00 00 00       	mov    $0x1,%edx
  802128:	88 c1                	mov    %al,%cl
  80212a:	d3 e2                	shl    %cl,%edx
  80212c:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80212e:	c9                   	leave  
  80212f:	c3                   	ret    

00802130 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802130:	55                   	push   %ebp
  802131:	89 e5                	mov    %esp,%ebp
  802133:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802136:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80213a:	75 0a                	jne    802146 <alloc_block+0x16>
			return NULL;
  80213c:	b8 00 00 00 00       	mov    $0x0,%eax
  802141:	e9 b7 02 00 00       	jmp    8023fd <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802146:	8b 45 08             	mov    0x8(%ebp),%eax
  802149:	83 c0 0a             	add    $0xa,%eax
  80214c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  80214f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802156:	eb 03                	jmp    80215b <alloc_block+0x2b>
		{
			target_level++;
  802158:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  80215b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80215e:	ba 01 00 00 00       	mov    $0x1,%edx
  802163:	88 c1                	mov    %al,%cl
  802165:	d3 e2                	shl    %cl,%edx
  802167:	89 d0                	mov    %edx,%eax
  802169:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80216c:	72 ea                	jb     802158 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80216e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802172:	7e 0a                	jle    80217e <alloc_block+0x4e>
			return NULL;
  802174:	b8 00 00 00 00       	mov    $0x0,%eax
  802179:	e9 7f 02 00 00       	jmp    8023fd <alloc_block+0x2cd>

		int current_level = target_level;
  80217e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802181:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802184:	eb 03                	jmp    802189 <alloc_block+0x59>
		{
			current_level++;
  802186:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802189:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80218d:	7f 11                	jg     8021a0 <alloc_block+0x70>
  80218f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802192:	c1 e0 04             	shl    $0x4,%eax
  802195:	05 60 40 80 00       	add    $0x804060,%eax
  80219a:	8b 00                	mov    (%eax),%eax
  80219c:	85 c0                	test   %eax,%eax
  80219e:	74 e6                	je     802186 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8021a0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8021a4:	0f 8e 94 00 00 00    	jle    80223e <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8021aa:	e8 09 f2 ff ff       	call   8013b8 <create_buddy_space>
  8021af:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8021b2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8021b6:	75 0a                	jne    8021c2 <alloc_block+0x92>
				return NULL;
  8021b8:	b8 00 00 00 00       	mov    $0x0,%eax
  8021bd:	e9 3b 02 00 00       	jmp    8023fd <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8021c2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021c5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8021c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021cb:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8021ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021d1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8021d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021d9:	75 14                	jne    8021ef <alloc_block+0xbf>
  8021db:	83 ec 04             	sub    $0x4,%esp
  8021de:	68 7c 33 80 00       	push   $0x80337c
  8021e3:	6a 5b                	push   $0x5b
  8021e5:	68 9f 33 80 00       	push   $0x80339f
  8021ea:	e8 b1 05 00 00       	call   8027a0 <_panic>
  8021ef:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8021f5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021f8:	89 50 02             	mov    %edx,0x2(%eax)
  8021fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021fe:	8b 40 02             	mov    0x2(%eax),%eax
  802201:	85 c0                	test   %eax,%eax
  802203:	74 0d                	je     802212 <alloc_block+0xe2>
  802205:	a1 10 41 80 00       	mov    0x804110,%eax
  80220a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80220d:	89 50 06             	mov    %edx,0x6(%eax)
  802210:	eb 08                	jmp    80221a <alloc_block+0xea>
  802212:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802215:	a3 14 41 80 00       	mov    %eax,0x804114
  80221a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80221d:	a3 10 41 80 00       	mov    %eax,0x804110
  802222:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802225:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80222c:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802231:	40                   	inc    %eax
  802232:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802237:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  80223e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802241:	c1 e0 04             	shl    $0x4,%eax
  802244:	05 60 40 80 00       	add    $0x804060,%eax
  802249:	8b 00                	mov    (%eax),%eax
  80224b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  80224e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802252:	75 14                	jne    802268 <alloc_block+0x138>
  802254:	83 ec 04             	sub    $0x4,%esp
  802257:	68 b7 33 80 00       	push   $0x8033b7
  80225c:	6a 60                	push   $0x60
  80225e:	68 9f 33 80 00       	push   $0x80339f
  802263:	e8 38 05 00 00       	call   8027a0 <_panic>
  802268:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80226b:	8b 40 02             	mov    0x2(%eax),%eax
  80226e:	85 c0                	test   %eax,%eax
  802270:	74 11                	je     802283 <alloc_block+0x153>
  802272:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802275:	8b 40 02             	mov    0x2(%eax),%eax
  802278:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80227b:	8b 52 06             	mov    0x6(%edx),%edx
  80227e:	89 50 06             	mov    %edx,0x6(%eax)
  802281:	eb 14                	jmp    802297 <alloc_block+0x167>
  802283:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802286:	8b 40 06             	mov    0x6(%eax),%eax
  802289:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80228c:	c1 e2 04             	shl    $0x4,%edx
  80228f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802295:	89 02                	mov    %eax,(%edx)
  802297:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80229a:	8b 40 06             	mov    0x6(%eax),%eax
  80229d:	85 c0                	test   %eax,%eax
  80229f:	74 11                	je     8022b2 <alloc_block+0x182>
  8022a1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022a4:	8b 40 06             	mov    0x6(%eax),%eax
  8022a7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8022aa:	8b 52 02             	mov    0x2(%edx),%edx
  8022ad:	89 50 02             	mov    %edx,0x2(%eax)
  8022b0:	eb 14                	jmp    8022c6 <alloc_block+0x196>
  8022b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022b5:	8b 40 02             	mov    0x2(%eax),%eax
  8022b8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8022bb:	c1 e2 04             	shl    $0x4,%edx
  8022be:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8022c4:	89 02                	mov    %eax,(%edx)
  8022c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022c9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8022d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022d3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8022da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022dd:	c1 e0 04             	shl    $0x4,%eax
  8022e0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022e5:	8b 00                	mov    (%eax),%eax
  8022e7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8022ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022ed:	c1 e0 04             	shl    $0x4,%eax
  8022f0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022f5:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  8022f7:	e9 de 00 00 00       	jmp    8023da <alloc_block+0x2aa>
		{
			current_level--;
  8022fc:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  8022ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802302:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802305:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802308:	ba 01 00 00 00       	mov    $0x1,%edx
  80230d:	88 c1                	mov    %al,%cl
  80230f:	d3 e2                	shl    %cl,%edx
  802311:	89 d0                	mov    %edx,%eax
  802313:	89 c2                	mov    %eax,%edx
  802315:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802318:	01 d0                	add    %edx,%eax
  80231a:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80231d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802320:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802323:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802326:	88 c2                	mov    %al,%dl
  802328:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80232b:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  80232d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802330:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802334:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802337:	88 c2                	mov    %al,%dl
  802339:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80233c:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  80233e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802341:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802345:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802349:	75 14                	jne    80235f <alloc_block+0x22f>
  80234b:	83 ec 04             	sub    $0x4,%esp
  80234e:	68 7c 33 80 00       	push   $0x80337c
  802353:	6a 70                	push   $0x70
  802355:	68 9f 33 80 00       	push   $0x80339f
  80235a:	e8 41 04 00 00       	call   8027a0 <_panic>
  80235f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802362:	c1 e0 04             	shl    $0x4,%eax
  802365:	05 60 40 80 00       	add    $0x804060,%eax
  80236a:	8b 10                	mov    (%eax),%edx
  80236c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80236f:	89 50 02             	mov    %edx,0x2(%eax)
  802372:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802375:	8b 40 02             	mov    0x2(%eax),%eax
  802378:	85 c0                	test   %eax,%eax
  80237a:	74 15                	je     802391 <alloc_block+0x261>
  80237c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80237f:	c1 e0 04             	shl    $0x4,%eax
  802382:	05 60 40 80 00       	add    $0x804060,%eax
  802387:	8b 00                	mov    (%eax),%eax
  802389:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80238c:	89 50 06             	mov    %edx,0x6(%eax)
  80238f:	eb 11                	jmp    8023a2 <alloc_block+0x272>
  802391:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802394:	c1 e0 04             	shl    $0x4,%eax
  802397:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80239d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023a0:	89 02                	mov    %eax,(%edx)
  8023a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023a5:	c1 e0 04             	shl    $0x4,%eax
  8023a8:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8023ae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023b1:	89 02                	mov    %eax,(%edx)
  8023b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023b6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c0:	c1 e0 04             	shl    $0x4,%eax
  8023c3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023c8:	8b 00                	mov    (%eax),%eax
  8023ca:	8d 50 01             	lea    0x1(%eax),%edx
  8023cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d0:	c1 e0 04             	shl    $0x4,%eax
  8023d3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023d8:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8023da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023dd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8023e0:	0f 8f 16 ff ff ff    	jg     8022fc <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  8023e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e9:	88 c2                	mov    %al,%dl
  8023eb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023ee:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  8023f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023f3:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  8023f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023fa:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  8023fd:	c9                   	leave  
  8023fe:	c3                   	ret    

008023ff <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8023ff:	55                   	push   %ebp
  802400:	89 e5                	mov    %esp,%ebp
  802402:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802405:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802409:	0f 84 6e 03 00 00    	je     80277d <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80240f:	8b 45 08             	mov    0x8(%ebp),%eax
  802412:	83 e8 0a             	sub    $0xa,%eax
  802415:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802418:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80241b:	8a 40 01             	mov    0x1(%eax),%al
  80241e:	84 c0                	test   %al,%al
  802420:	0f 85 5a 03 00 00    	jne    802780 <free_block+0x381>
			return;

		int current_level = block->level;
  802426:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802429:	8a 00                	mov    (%eax),%al
  80242b:	0f b6 c0             	movzbl %al,%eax
  80242e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802431:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802434:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802438:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80243b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  80243e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802441:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802444:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802447:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80244c:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  80244f:	e9 34 01 00 00       	jmp    802588 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802454:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802457:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80245a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  80245d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802460:	ba 01 00 00 00       	mov    $0x1,%edx
  802465:	88 c1                	mov    %al,%cl
  802467:	d3 e2                	shl    %cl,%edx
  802469:	89 d0                	mov    %edx,%eax
  80246b:	33 45 e0             	xor    -0x20(%ebp),%eax
  80246e:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802471:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802474:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802477:	01 d0                	add    %edx,%eax
  802479:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  80247c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80247f:	05 00 10 00 00       	add    $0x1000,%eax
  802484:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802487:	0f 86 07 01 00 00    	jbe    802594 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80248d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802490:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802493:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802496:	8a 40 01             	mov    0x1(%eax),%al
  802499:	84 c0                	test   %al,%al
  80249b:	0f 84 f4 00 00 00    	je     802595 <free_block+0x196>
  8024a1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024a4:	8a 00                	mov    (%eax),%al
  8024a6:	0f b6 c0             	movzbl %al,%eax
  8024a9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8024ac:	0f 85 e3 00 00 00    	jne    802595 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8024b2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024b6:	75 17                	jne    8024cf <free_block+0xd0>
  8024b8:	83 ec 04             	sub    $0x4,%esp
  8024bb:	68 b7 33 80 00       	push   $0x8033b7
  8024c0:	68 9f 00 00 00       	push   $0x9f
  8024c5:	68 9f 33 80 00       	push   $0x80339f
  8024ca:	e8 d1 02 00 00       	call   8027a0 <_panic>
  8024cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024d2:	8b 40 02             	mov    0x2(%eax),%eax
  8024d5:	85 c0                	test   %eax,%eax
  8024d7:	74 11                	je     8024ea <free_block+0xeb>
  8024d9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024dc:	8b 40 02             	mov    0x2(%eax),%eax
  8024df:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8024e2:	8b 52 06             	mov    0x6(%edx),%edx
  8024e5:	89 50 06             	mov    %edx,0x6(%eax)
  8024e8:	eb 14                	jmp    8024fe <free_block+0xff>
  8024ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ed:	8b 40 06             	mov    0x6(%eax),%eax
  8024f0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8024f3:	c1 e2 04             	shl    $0x4,%edx
  8024f6:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8024fc:	89 02                	mov    %eax,(%edx)
  8024fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802501:	8b 40 06             	mov    0x6(%eax),%eax
  802504:	85 c0                	test   %eax,%eax
  802506:	74 11                	je     802519 <free_block+0x11a>
  802508:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250b:	8b 40 06             	mov    0x6(%eax),%eax
  80250e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802511:	8b 52 02             	mov    0x2(%edx),%edx
  802514:	89 50 02             	mov    %edx,0x2(%eax)
  802517:	eb 14                	jmp    80252d <free_block+0x12e>
  802519:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80251c:	8b 40 02             	mov    0x2(%eax),%eax
  80251f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802522:	c1 e2 04             	shl    $0x4,%edx
  802525:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80252b:	89 02                	mov    %eax,(%edx)
  80252d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802530:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802537:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80253a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802541:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802544:	c1 e0 04             	shl    $0x4,%eax
  802547:	05 6c 40 80 00       	add    $0x80406c,%eax
  80254c:	8b 00                	mov    (%eax),%eax
  80254e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802551:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802554:	c1 e0 04             	shl    $0x4,%eax
  802557:	05 6c 40 80 00       	add    $0x80406c,%eax
  80255c:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80255e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802561:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802564:	39 c2                	cmp    %eax,%edx
  802566:	73 06                	jae    80256e <free_block+0x16f>
				{
					block = buddy;
  802568:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80256b:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80256e:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802571:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802574:	88 c2                	mov    %al,%dl
  802576:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802579:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80257b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80257e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802582:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802585:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802588:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80258c:	0f 8e c2 fe ff ff    	jle    802454 <free_block+0x55>
  802592:	eb 01                	jmp    802595 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802594:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802595:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802599:	0f 85 44 01 00 00    	jne    8026e3 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  80259f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025a2:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8025a5:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8025a8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8025ab:	80 f4 08             	xor    $0x8,%ah
  8025ae:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8025b1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025b4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025b7:	01 d0                	add    %edx,%eax
  8025b9:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8025bc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025bf:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8025c2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8025c5:	8a 40 01             	mov    0x1(%eax),%al
  8025c8:	84 c0                	test   %al,%al
  8025ca:	0f 84 a9 00 00 00    	je     802679 <free_block+0x27a>
  8025d0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8025d3:	8a 00                	mov    (%eax),%al
  8025d5:	3c 0b                	cmp    $0xb,%al
  8025d7:	0f 85 9c 00 00 00    	jne    802679 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8025dd:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8025e1:	75 17                	jne    8025fa <free_block+0x1fb>
  8025e3:	83 ec 04             	sub    $0x4,%esp
  8025e6:	68 b7 33 80 00       	push   $0x8033b7
  8025eb:	68 bb 00 00 00       	push   $0xbb
  8025f0:	68 9f 33 80 00       	push   $0x80339f
  8025f5:	e8 a6 01 00 00       	call   8027a0 <_panic>
  8025fa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8025fd:	8b 40 02             	mov    0x2(%eax),%eax
  802600:	85 c0                	test   %eax,%eax
  802602:	74 11                	je     802615 <free_block+0x216>
  802604:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802607:	8b 40 02             	mov    0x2(%eax),%eax
  80260a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80260d:	8b 52 06             	mov    0x6(%edx),%edx
  802610:	89 50 06             	mov    %edx,0x6(%eax)
  802613:	eb 0b                	jmp    802620 <free_block+0x221>
  802615:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802618:	8b 40 06             	mov    0x6(%eax),%eax
  80261b:	a3 14 41 80 00       	mov    %eax,0x804114
  802620:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802623:	8b 40 06             	mov    0x6(%eax),%eax
  802626:	85 c0                	test   %eax,%eax
  802628:	74 11                	je     80263b <free_block+0x23c>
  80262a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80262d:	8b 40 06             	mov    0x6(%eax),%eax
  802630:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802633:	8b 52 02             	mov    0x2(%edx),%edx
  802636:	89 50 02             	mov    %edx,0x2(%eax)
  802639:	eb 0b                	jmp    802646 <free_block+0x247>
  80263b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80263e:	8b 40 02             	mov    0x2(%eax),%eax
  802641:	a3 10 41 80 00       	mov    %eax,0x804110
  802646:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802649:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802650:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802653:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80265a:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80265f:	48                   	dec    %eax
  802660:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802665:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802668:	83 ec 0c             	sub    $0xc,%esp
  80266b:	50                   	push   %eax
  80266c:	e8 11 ee ff ff       	call   801482 <delete_buddy_space>
  802671:	83 c4 10             	add    $0x10,%esp
  802674:	e9 08 01 00 00       	jmp    802781 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802679:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80267d:	75 17                	jne    802696 <free_block+0x297>
  80267f:	83 ec 04             	sub    $0x4,%esp
  802682:	68 d8 33 80 00       	push   $0x8033d8
  802687:	68 c0 00 00 00       	push   $0xc0
  80268c:	68 9f 33 80 00       	push   $0x80339f
  802691:	e8 0a 01 00 00       	call   8027a0 <_panic>
  802696:	8b 15 14 41 80 00    	mov    0x804114,%edx
  80269c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80269f:	89 50 06             	mov    %edx,0x6(%eax)
  8026a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026a5:	8b 40 06             	mov    0x6(%eax),%eax
  8026a8:	85 c0                	test   %eax,%eax
  8026aa:	74 0d                	je     8026b9 <free_block+0x2ba>
  8026ac:	a1 14 41 80 00       	mov    0x804114,%eax
  8026b1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026b4:	89 50 02             	mov    %edx,0x2(%eax)
  8026b7:	eb 08                	jmp    8026c1 <free_block+0x2c2>
  8026b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026bc:	a3 10 41 80 00       	mov    %eax,0x804110
  8026c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026c4:	a3 14 41 80 00       	mov    %eax,0x804114
  8026c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026cc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026d3:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8026d8:	40                   	inc    %eax
  8026d9:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8026de:	e9 9e 00 00 00       	jmp    802781 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8026e3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8026e7:	75 17                	jne    802700 <free_block+0x301>
  8026e9:	83 ec 04             	sub    $0x4,%esp
  8026ec:	68 d8 33 80 00       	push   $0x8033d8
  8026f1:	68 c5 00 00 00       	push   $0xc5
  8026f6:	68 9f 33 80 00       	push   $0x80339f
  8026fb:	e8 a0 00 00 00       	call   8027a0 <_panic>
  802700:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802703:	c1 e0 04             	shl    $0x4,%eax
  802706:	05 64 40 80 00       	add    $0x804064,%eax
  80270b:	8b 10                	mov    (%eax),%edx
  80270d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802710:	89 50 06             	mov    %edx,0x6(%eax)
  802713:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802716:	8b 40 06             	mov    0x6(%eax),%eax
  802719:	85 c0                	test   %eax,%eax
  80271b:	74 15                	je     802732 <free_block+0x333>
  80271d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802720:	c1 e0 04             	shl    $0x4,%eax
  802723:	05 64 40 80 00       	add    $0x804064,%eax
  802728:	8b 00                	mov    (%eax),%eax
  80272a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80272d:	89 50 02             	mov    %edx,0x2(%eax)
  802730:	eb 11                	jmp    802743 <free_block+0x344>
  802732:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802735:	c1 e0 04             	shl    $0x4,%eax
  802738:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80273e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802741:	89 02                	mov    %eax,(%edx)
  802743:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802746:	c1 e0 04             	shl    $0x4,%eax
  802749:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80274f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802752:	89 02                	mov    %eax,(%edx)
  802754:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802757:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80275e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802761:	c1 e0 04             	shl    $0x4,%eax
  802764:	05 6c 40 80 00       	add    $0x80406c,%eax
  802769:	8b 00                	mov    (%eax),%eax
  80276b:	8d 50 01             	lea    0x1(%eax),%edx
  80276e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802771:	c1 e0 04             	shl    $0x4,%eax
  802774:	05 6c 40 80 00       	add    $0x80406c,%eax
  802779:	89 10                	mov    %edx,(%eax)
  80277b:	eb 04                	jmp    802781 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80277d:	90                   	nop
  80277e:	eb 01                	jmp    802781 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802780:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802781:	c9                   	leave  
  802782:	c3                   	ret    

00802783 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802783:	55                   	push   %ebp
  802784:	89 e5                	mov    %esp,%ebp
  802786:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802789:	83 ec 04             	sub    $0x4,%esp
  80278c:	68 fc 33 80 00       	push   $0x8033fc
  802791:	68 d6 00 00 00       	push   $0xd6
  802796:	68 9f 33 80 00       	push   $0x80339f
  80279b:	e8 00 00 00 00       	call   8027a0 <_panic>

008027a0 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8027a0:	55                   	push   %ebp
  8027a1:	89 e5                	mov    %esp,%ebp
  8027a3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8027a6:	8d 45 10             	lea    0x10(%ebp),%eax
  8027a9:	83 c0 04             	add    $0x4,%eax
  8027ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8027af:	a1 48 41 90 00       	mov    0x904148,%eax
  8027b4:	85 c0                	test   %eax,%eax
  8027b6:	74 16                	je     8027ce <_panic+0x2e>
		cprintf("%s: ", argv0);
  8027b8:	a1 48 41 90 00       	mov    0x904148,%eax
  8027bd:	83 ec 08             	sub    $0x8,%esp
  8027c0:	50                   	push   %eax
  8027c1:	68 20 34 80 00       	push   $0x803420
  8027c6:	e8 c9 dc ff ff       	call   800494 <cprintf>
  8027cb:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8027ce:	a1 04 40 80 00       	mov    0x804004,%eax
  8027d3:	83 ec 0c             	sub    $0xc,%esp
  8027d6:	ff 75 0c             	pushl  0xc(%ebp)
  8027d9:	ff 75 08             	pushl  0x8(%ebp)
  8027dc:	50                   	push   %eax
  8027dd:	68 28 34 80 00       	push   $0x803428
  8027e2:	6a 74                	push   $0x74
  8027e4:	e8 d8 dc ff ff       	call   8004c1 <cprintf_colored>
  8027e9:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8027ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ef:	83 ec 08             	sub    $0x8,%esp
  8027f2:	ff 75 f4             	pushl  -0xc(%ebp)
  8027f5:	50                   	push   %eax
  8027f6:	e8 2a dc ff ff       	call   800425 <vcprintf>
  8027fb:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8027fe:	83 ec 08             	sub    $0x8,%esp
  802801:	6a 00                	push   $0x0
  802803:	68 50 34 80 00       	push   $0x803450
  802808:	e8 18 dc ff ff       	call   800425 <vcprintf>
  80280d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802810:	e8 91 db ff ff       	call   8003a6 <exit>

	// should not return here
	while (1) ;
  802815:	eb fe                	jmp    802815 <_panic+0x75>

00802817 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802817:	55                   	push   %ebp
  802818:	89 e5                	mov    %esp,%ebp
  80281a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80281d:	a1 20 40 80 00       	mov    0x804020,%eax
  802822:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802828:	8b 45 0c             	mov    0xc(%ebp),%eax
  80282b:	39 c2                	cmp    %eax,%edx
  80282d:	74 14                	je     802843 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80282f:	83 ec 04             	sub    $0x4,%esp
  802832:	68 54 34 80 00       	push   $0x803454
  802837:	6a 26                	push   $0x26
  802839:	68 a0 34 80 00       	push   $0x8034a0
  80283e:	e8 5d ff ff ff       	call   8027a0 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802843:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80284a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802851:	e9 c5 00 00 00       	jmp    80291b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802856:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802859:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802860:	8b 45 08             	mov    0x8(%ebp),%eax
  802863:	01 d0                	add    %edx,%eax
  802865:	8b 00                	mov    (%eax),%eax
  802867:	85 c0                	test   %eax,%eax
  802869:	75 08                	jne    802873 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80286b:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80286e:	e9 a5 00 00 00       	jmp    802918 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802873:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80287a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802881:	eb 69                	jmp    8028ec <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802883:	a1 20 40 80 00       	mov    0x804020,%eax
  802888:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80288e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802891:	89 d0                	mov    %edx,%eax
  802893:	01 c0                	add    %eax,%eax
  802895:	01 d0                	add    %edx,%eax
  802897:	c1 e0 03             	shl    $0x3,%eax
  80289a:	01 c8                	add    %ecx,%eax
  80289c:	8a 40 04             	mov    0x4(%eax),%al
  80289f:	84 c0                	test   %al,%al
  8028a1:	75 46                	jne    8028e9 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8028a3:	a1 20 40 80 00       	mov    0x804020,%eax
  8028a8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8028ae:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8028b1:	89 d0                	mov    %edx,%eax
  8028b3:	01 c0                	add    %eax,%eax
  8028b5:	01 d0                	add    %edx,%eax
  8028b7:	c1 e0 03             	shl    $0x3,%eax
  8028ba:	01 c8                	add    %ecx,%eax
  8028bc:	8b 00                	mov    (%eax),%eax
  8028be:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8028c1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028c4:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8028c9:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8028cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028ce:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8028d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d8:	01 c8                	add    %ecx,%eax
  8028da:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8028dc:	39 c2                	cmp    %eax,%edx
  8028de:	75 09                	jne    8028e9 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8028e0:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8028e7:	eb 15                	jmp    8028fe <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8028e9:	ff 45 e8             	incl   -0x18(%ebp)
  8028ec:	a1 20 40 80 00       	mov    0x804020,%eax
  8028f1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8028f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028fa:	39 c2                	cmp    %eax,%edx
  8028fc:	77 85                	ja     802883 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8028fe:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802902:	75 14                	jne    802918 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802904:	83 ec 04             	sub    $0x4,%esp
  802907:	68 ac 34 80 00       	push   $0x8034ac
  80290c:	6a 3a                	push   $0x3a
  80290e:	68 a0 34 80 00       	push   $0x8034a0
  802913:	e8 88 fe ff ff       	call   8027a0 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802918:	ff 45 f0             	incl   -0x10(%ebp)
  80291b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80291e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802921:	0f 8c 2f ff ff ff    	jl     802856 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802927:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80292e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802935:	eb 26                	jmp    80295d <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802937:	a1 20 40 80 00       	mov    0x804020,%eax
  80293c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802942:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802945:	89 d0                	mov    %edx,%eax
  802947:	01 c0                	add    %eax,%eax
  802949:	01 d0                	add    %edx,%eax
  80294b:	c1 e0 03             	shl    $0x3,%eax
  80294e:	01 c8                	add    %ecx,%eax
  802950:	8a 40 04             	mov    0x4(%eax),%al
  802953:	3c 01                	cmp    $0x1,%al
  802955:	75 03                	jne    80295a <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802957:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80295a:	ff 45 e0             	incl   -0x20(%ebp)
  80295d:	a1 20 40 80 00       	mov    0x804020,%eax
  802962:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802968:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80296b:	39 c2                	cmp    %eax,%edx
  80296d:	77 c8                	ja     802937 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80296f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802972:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802975:	74 14                	je     80298b <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802977:	83 ec 04             	sub    $0x4,%esp
  80297a:	68 00 35 80 00       	push   $0x803500
  80297f:	6a 44                	push   $0x44
  802981:	68 a0 34 80 00       	push   $0x8034a0
  802986:	e8 15 fe ff ff       	call   8027a0 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80298b:	90                   	nop
  80298c:	c9                   	leave  
  80298d:	c3                   	ret    
  80298e:	66 90                	xchg   %ax,%ax

00802990 <__udivdi3>:
  802990:	55                   	push   %ebp
  802991:	57                   	push   %edi
  802992:	56                   	push   %esi
  802993:	53                   	push   %ebx
  802994:	83 ec 1c             	sub    $0x1c,%esp
  802997:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80299b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80299f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8029a3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8029a7:	89 ca                	mov    %ecx,%edx
  8029a9:	89 f8                	mov    %edi,%eax
  8029ab:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8029af:	85 f6                	test   %esi,%esi
  8029b1:	75 2d                	jne    8029e0 <__udivdi3+0x50>
  8029b3:	39 cf                	cmp    %ecx,%edi
  8029b5:	77 65                	ja     802a1c <__udivdi3+0x8c>
  8029b7:	89 fd                	mov    %edi,%ebp
  8029b9:	85 ff                	test   %edi,%edi
  8029bb:	75 0b                	jne    8029c8 <__udivdi3+0x38>
  8029bd:	b8 01 00 00 00       	mov    $0x1,%eax
  8029c2:	31 d2                	xor    %edx,%edx
  8029c4:	f7 f7                	div    %edi
  8029c6:	89 c5                	mov    %eax,%ebp
  8029c8:	31 d2                	xor    %edx,%edx
  8029ca:	89 c8                	mov    %ecx,%eax
  8029cc:	f7 f5                	div    %ebp
  8029ce:	89 c1                	mov    %eax,%ecx
  8029d0:	89 d8                	mov    %ebx,%eax
  8029d2:	f7 f5                	div    %ebp
  8029d4:	89 cf                	mov    %ecx,%edi
  8029d6:	89 fa                	mov    %edi,%edx
  8029d8:	83 c4 1c             	add    $0x1c,%esp
  8029db:	5b                   	pop    %ebx
  8029dc:	5e                   	pop    %esi
  8029dd:	5f                   	pop    %edi
  8029de:	5d                   	pop    %ebp
  8029df:	c3                   	ret    
  8029e0:	39 ce                	cmp    %ecx,%esi
  8029e2:	77 28                	ja     802a0c <__udivdi3+0x7c>
  8029e4:	0f bd fe             	bsr    %esi,%edi
  8029e7:	83 f7 1f             	xor    $0x1f,%edi
  8029ea:	75 40                	jne    802a2c <__udivdi3+0x9c>
  8029ec:	39 ce                	cmp    %ecx,%esi
  8029ee:	72 0a                	jb     8029fa <__udivdi3+0x6a>
  8029f0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8029f4:	0f 87 9e 00 00 00    	ja     802a98 <__udivdi3+0x108>
  8029fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8029ff:	89 fa                	mov    %edi,%edx
  802a01:	83 c4 1c             	add    $0x1c,%esp
  802a04:	5b                   	pop    %ebx
  802a05:	5e                   	pop    %esi
  802a06:	5f                   	pop    %edi
  802a07:	5d                   	pop    %ebp
  802a08:	c3                   	ret    
  802a09:	8d 76 00             	lea    0x0(%esi),%esi
  802a0c:	31 ff                	xor    %edi,%edi
  802a0e:	31 c0                	xor    %eax,%eax
  802a10:	89 fa                	mov    %edi,%edx
  802a12:	83 c4 1c             	add    $0x1c,%esp
  802a15:	5b                   	pop    %ebx
  802a16:	5e                   	pop    %esi
  802a17:	5f                   	pop    %edi
  802a18:	5d                   	pop    %ebp
  802a19:	c3                   	ret    
  802a1a:	66 90                	xchg   %ax,%ax
  802a1c:	89 d8                	mov    %ebx,%eax
  802a1e:	f7 f7                	div    %edi
  802a20:	31 ff                	xor    %edi,%edi
  802a22:	89 fa                	mov    %edi,%edx
  802a24:	83 c4 1c             	add    $0x1c,%esp
  802a27:	5b                   	pop    %ebx
  802a28:	5e                   	pop    %esi
  802a29:	5f                   	pop    %edi
  802a2a:	5d                   	pop    %ebp
  802a2b:	c3                   	ret    
  802a2c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802a31:	89 eb                	mov    %ebp,%ebx
  802a33:	29 fb                	sub    %edi,%ebx
  802a35:	89 f9                	mov    %edi,%ecx
  802a37:	d3 e6                	shl    %cl,%esi
  802a39:	89 c5                	mov    %eax,%ebp
  802a3b:	88 d9                	mov    %bl,%cl
  802a3d:	d3 ed                	shr    %cl,%ebp
  802a3f:	89 e9                	mov    %ebp,%ecx
  802a41:	09 f1                	or     %esi,%ecx
  802a43:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802a47:	89 f9                	mov    %edi,%ecx
  802a49:	d3 e0                	shl    %cl,%eax
  802a4b:	89 c5                	mov    %eax,%ebp
  802a4d:	89 d6                	mov    %edx,%esi
  802a4f:	88 d9                	mov    %bl,%cl
  802a51:	d3 ee                	shr    %cl,%esi
  802a53:	89 f9                	mov    %edi,%ecx
  802a55:	d3 e2                	shl    %cl,%edx
  802a57:	8b 44 24 08          	mov    0x8(%esp),%eax
  802a5b:	88 d9                	mov    %bl,%cl
  802a5d:	d3 e8                	shr    %cl,%eax
  802a5f:	09 c2                	or     %eax,%edx
  802a61:	89 d0                	mov    %edx,%eax
  802a63:	89 f2                	mov    %esi,%edx
  802a65:	f7 74 24 0c          	divl   0xc(%esp)
  802a69:	89 d6                	mov    %edx,%esi
  802a6b:	89 c3                	mov    %eax,%ebx
  802a6d:	f7 e5                	mul    %ebp
  802a6f:	39 d6                	cmp    %edx,%esi
  802a71:	72 19                	jb     802a8c <__udivdi3+0xfc>
  802a73:	74 0b                	je     802a80 <__udivdi3+0xf0>
  802a75:	89 d8                	mov    %ebx,%eax
  802a77:	31 ff                	xor    %edi,%edi
  802a79:	e9 58 ff ff ff       	jmp    8029d6 <__udivdi3+0x46>
  802a7e:	66 90                	xchg   %ax,%ax
  802a80:	8b 54 24 08          	mov    0x8(%esp),%edx
  802a84:	89 f9                	mov    %edi,%ecx
  802a86:	d3 e2                	shl    %cl,%edx
  802a88:	39 c2                	cmp    %eax,%edx
  802a8a:	73 e9                	jae    802a75 <__udivdi3+0xe5>
  802a8c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802a8f:	31 ff                	xor    %edi,%edi
  802a91:	e9 40 ff ff ff       	jmp    8029d6 <__udivdi3+0x46>
  802a96:	66 90                	xchg   %ax,%ax
  802a98:	31 c0                	xor    %eax,%eax
  802a9a:	e9 37 ff ff ff       	jmp    8029d6 <__udivdi3+0x46>
  802a9f:	90                   	nop

00802aa0 <__umoddi3>:
  802aa0:	55                   	push   %ebp
  802aa1:	57                   	push   %edi
  802aa2:	56                   	push   %esi
  802aa3:	53                   	push   %ebx
  802aa4:	83 ec 1c             	sub    $0x1c,%esp
  802aa7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802aab:	8b 74 24 34          	mov    0x34(%esp),%esi
  802aaf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ab3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802ab7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802abb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802abf:	89 f3                	mov    %esi,%ebx
  802ac1:	89 fa                	mov    %edi,%edx
  802ac3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802ac7:	89 34 24             	mov    %esi,(%esp)
  802aca:	85 c0                	test   %eax,%eax
  802acc:	75 1a                	jne    802ae8 <__umoddi3+0x48>
  802ace:	39 f7                	cmp    %esi,%edi
  802ad0:	0f 86 a2 00 00 00    	jbe    802b78 <__umoddi3+0xd8>
  802ad6:	89 c8                	mov    %ecx,%eax
  802ad8:	89 f2                	mov    %esi,%edx
  802ada:	f7 f7                	div    %edi
  802adc:	89 d0                	mov    %edx,%eax
  802ade:	31 d2                	xor    %edx,%edx
  802ae0:	83 c4 1c             	add    $0x1c,%esp
  802ae3:	5b                   	pop    %ebx
  802ae4:	5e                   	pop    %esi
  802ae5:	5f                   	pop    %edi
  802ae6:	5d                   	pop    %ebp
  802ae7:	c3                   	ret    
  802ae8:	39 f0                	cmp    %esi,%eax
  802aea:	0f 87 ac 00 00 00    	ja     802b9c <__umoddi3+0xfc>
  802af0:	0f bd e8             	bsr    %eax,%ebp
  802af3:	83 f5 1f             	xor    $0x1f,%ebp
  802af6:	0f 84 ac 00 00 00    	je     802ba8 <__umoddi3+0x108>
  802afc:	bf 20 00 00 00       	mov    $0x20,%edi
  802b01:	29 ef                	sub    %ebp,%edi
  802b03:	89 fe                	mov    %edi,%esi
  802b05:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802b09:	89 e9                	mov    %ebp,%ecx
  802b0b:	d3 e0                	shl    %cl,%eax
  802b0d:	89 d7                	mov    %edx,%edi
  802b0f:	89 f1                	mov    %esi,%ecx
  802b11:	d3 ef                	shr    %cl,%edi
  802b13:	09 c7                	or     %eax,%edi
  802b15:	89 e9                	mov    %ebp,%ecx
  802b17:	d3 e2                	shl    %cl,%edx
  802b19:	89 14 24             	mov    %edx,(%esp)
  802b1c:	89 d8                	mov    %ebx,%eax
  802b1e:	d3 e0                	shl    %cl,%eax
  802b20:	89 c2                	mov    %eax,%edx
  802b22:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b26:	d3 e0                	shl    %cl,%eax
  802b28:	89 44 24 04          	mov    %eax,0x4(%esp)
  802b2c:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b30:	89 f1                	mov    %esi,%ecx
  802b32:	d3 e8                	shr    %cl,%eax
  802b34:	09 d0                	or     %edx,%eax
  802b36:	d3 eb                	shr    %cl,%ebx
  802b38:	89 da                	mov    %ebx,%edx
  802b3a:	f7 f7                	div    %edi
  802b3c:	89 d3                	mov    %edx,%ebx
  802b3e:	f7 24 24             	mull   (%esp)
  802b41:	89 c6                	mov    %eax,%esi
  802b43:	89 d1                	mov    %edx,%ecx
  802b45:	39 d3                	cmp    %edx,%ebx
  802b47:	0f 82 87 00 00 00    	jb     802bd4 <__umoddi3+0x134>
  802b4d:	0f 84 91 00 00 00    	je     802be4 <__umoddi3+0x144>
  802b53:	8b 54 24 04          	mov    0x4(%esp),%edx
  802b57:	29 f2                	sub    %esi,%edx
  802b59:	19 cb                	sbb    %ecx,%ebx
  802b5b:	89 d8                	mov    %ebx,%eax
  802b5d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802b61:	d3 e0                	shl    %cl,%eax
  802b63:	89 e9                	mov    %ebp,%ecx
  802b65:	d3 ea                	shr    %cl,%edx
  802b67:	09 d0                	or     %edx,%eax
  802b69:	89 e9                	mov    %ebp,%ecx
  802b6b:	d3 eb                	shr    %cl,%ebx
  802b6d:	89 da                	mov    %ebx,%edx
  802b6f:	83 c4 1c             	add    $0x1c,%esp
  802b72:	5b                   	pop    %ebx
  802b73:	5e                   	pop    %esi
  802b74:	5f                   	pop    %edi
  802b75:	5d                   	pop    %ebp
  802b76:	c3                   	ret    
  802b77:	90                   	nop
  802b78:	89 fd                	mov    %edi,%ebp
  802b7a:	85 ff                	test   %edi,%edi
  802b7c:	75 0b                	jne    802b89 <__umoddi3+0xe9>
  802b7e:	b8 01 00 00 00       	mov    $0x1,%eax
  802b83:	31 d2                	xor    %edx,%edx
  802b85:	f7 f7                	div    %edi
  802b87:	89 c5                	mov    %eax,%ebp
  802b89:	89 f0                	mov    %esi,%eax
  802b8b:	31 d2                	xor    %edx,%edx
  802b8d:	f7 f5                	div    %ebp
  802b8f:	89 c8                	mov    %ecx,%eax
  802b91:	f7 f5                	div    %ebp
  802b93:	89 d0                	mov    %edx,%eax
  802b95:	e9 44 ff ff ff       	jmp    802ade <__umoddi3+0x3e>
  802b9a:	66 90                	xchg   %ax,%ax
  802b9c:	89 c8                	mov    %ecx,%eax
  802b9e:	89 f2                	mov    %esi,%edx
  802ba0:	83 c4 1c             	add    $0x1c,%esp
  802ba3:	5b                   	pop    %ebx
  802ba4:	5e                   	pop    %esi
  802ba5:	5f                   	pop    %edi
  802ba6:	5d                   	pop    %ebp
  802ba7:	c3                   	ret    
  802ba8:	3b 04 24             	cmp    (%esp),%eax
  802bab:	72 06                	jb     802bb3 <__umoddi3+0x113>
  802bad:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802bb1:	77 0f                	ja     802bc2 <__umoddi3+0x122>
  802bb3:	89 f2                	mov    %esi,%edx
  802bb5:	29 f9                	sub    %edi,%ecx
  802bb7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802bbb:	89 14 24             	mov    %edx,(%esp)
  802bbe:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802bc2:	8b 44 24 04          	mov    0x4(%esp),%eax
  802bc6:	8b 14 24             	mov    (%esp),%edx
  802bc9:	83 c4 1c             	add    $0x1c,%esp
  802bcc:	5b                   	pop    %ebx
  802bcd:	5e                   	pop    %esi
  802bce:	5f                   	pop    %edi
  802bcf:	5d                   	pop    %ebp
  802bd0:	c3                   	ret    
  802bd1:	8d 76 00             	lea    0x0(%esi),%esi
  802bd4:	2b 04 24             	sub    (%esp),%eax
  802bd7:	19 fa                	sbb    %edi,%edx
  802bd9:	89 d1                	mov    %edx,%ecx
  802bdb:	89 c6                	mov    %eax,%esi
  802bdd:	e9 71 ff ff ff       	jmp    802b53 <__umoddi3+0xb3>
  802be2:	66 90                	xchg   %ax,%ax
  802be4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802be8:	72 ea                	jb     802bd4 <__umoddi3+0x134>
  802bea:	89 d9                	mov    %ebx,%ecx
  802bec:	e9 62 ff ff ff       	jmp    802b53 <__umoddi3+0xb3>
