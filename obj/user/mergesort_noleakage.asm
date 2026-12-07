
obj/user/mergesort_noleakage:     file format elf32-i386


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
  800031:	e8 ad 07 00 00       	call   8007e3 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void Merge(int* A, int p, int q, int r);

uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 38 01 00 00    	sub    $0x138,%esp

	do
	{
		//2012: lock the interrupt
		//sys_lock_cons();
		sys_lock_cons();
  800041:	e8 cc 25 00 00       	call   802612 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 c0 34 80 00       	push   $0x8034c0
  80004e:	e8 da 0c 00 00       	call   800d2d <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 c2 34 80 00       	push   $0x8034c2
  80005e:	e8 ca 0c 00 00       	call   800d2d <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 d8 34 80 00       	push   $0x8034d8
  80006e:	e8 ba 0c 00 00       	call   800d2d <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 c2 34 80 00       	push   $0x8034c2
  80007e:	e8 aa 0c 00 00       	call   800d2d <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 c0 34 80 00       	push   $0x8034c0
  80008e:	e8 9a 0c 00 00       	call   800d2d <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 f0 34 80 00       	push   $0x8034f0
  8000a5:	e8 5c 13 00 00       	call   801406 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000ad:	83 ec 0c             	sub    $0xc,%esp
  8000b0:	68 10 35 80 00       	push   $0x803510
  8000b5:	e8 73 0c 00 00       	call   800d2d <cprintf>
  8000ba:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000bd:	83 ec 0c             	sub    $0xc,%esp
  8000c0:	68 32 35 80 00       	push   $0x803532
  8000c5:	e8 63 0c 00 00       	call   800d2d <cprintf>
  8000ca:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000cd:	83 ec 0c             	sub    $0xc,%esp
  8000d0:	68 40 35 80 00       	push   $0x803540
  8000d5:	e8 53 0c 00 00       	call   800d2d <cprintf>
  8000da:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000dd:	83 ec 0c             	sub    $0xc,%esp
  8000e0:	68 4f 35 80 00       	push   $0x80354f
  8000e5:	e8 43 0c 00 00       	call   800d2d <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 5f 35 80 00       	push   $0x80355f
  8000f5:	e8 33 0c 00 00       	call   800d2d <cprintf>
  8000fa:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  8000fd:	e8 be 06 00 00       	call   8007c0 <getchar>
  800102:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800105:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800109:	83 ec 0c             	sub    $0xc,%esp
  80010c:	50                   	push   %eax
  80010d:	e8 8f 06 00 00       	call   8007a1 <cputchar>
  800112:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800115:	83 ec 0c             	sub    $0xc,%esp
  800118:	6a 0a                	push   $0xa
  80011a:	e8 82 06 00 00       	call   8007a1 <cputchar>
  80011f:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800122:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800126:	74 0c                	je     800134 <_main+0xfc>
  800128:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80012c:	74 06                	je     800134 <_main+0xfc>
  80012e:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800132:	75 b9                	jne    8000ed <_main+0xb5>
		}
		sys_unlock_cons();
  800134:	e8 f3 24 00 00       	call   80262c <sys_unlock_cons>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800139:	0f 31                	rdtsc  
  80013b:	89 85 c8 fe ff ff    	mov    %eax,-0x138(%ebp)
  800141:	89 95 cc fe ff ff    	mov    %edx,-0x134(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800147:	8b 85 c8 fe ff ff    	mov    -0x138(%ebp),%eax
  80014d:	8b 95 cc fe ff ff    	mov    -0x134(%ebp),%edx
  800153:	89 85 e0 fe ff ff    	mov    %eax,-0x120(%ebp)
  800159:	89 95 e4 fe ff ff    	mov    %edx,-0x11c(%ebp)
		//sys_unlock_cons();

		struct uint64 tic = get_virtual_time();
		NumOfElements = strtol(Line, NULL, 10) ;
  80015f:	83 ec 04             	sub    $0x4,%esp
  800162:	6a 0a                	push   $0xa
  800164:	6a 00                	push   $0x0
  800166:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80016c:	50                   	push   %eax
  80016d:	e8 ab 18 00 00       	call   801a1d <strtol>
  800172:	83 c4 10             	add    $0x10,%esp
  800175:	89 45 f0             	mov    %eax,-0x10(%ebp)
		Elements = malloc(sizeof(int) * NumOfElements) ;
  800178:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80017b:	c1 e0 02             	shl    $0x2,%eax
  80017e:	83 ec 0c             	sub    $0xc,%esp
  800181:	50                   	push   %eax
  800182:	e8 37 1e 00 00       	call   801fbe <malloc>
  800187:	83 c4 10             	add    $0x10,%esp
  80018a:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  80018d:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800191:	83 f8 62             	cmp    $0x62,%eax
  800194:	74 1d                	je     8001b3 <_main+0x17b>
  800196:	83 f8 63             	cmp    $0x63,%eax
  800199:	74 2b                	je     8001c6 <_main+0x18e>
  80019b:	83 f8 61             	cmp    $0x61,%eax
  80019e:	75 39                	jne    8001d9 <_main+0x1a1>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 4a 02 00 00       	call   8003f8 <InitializeAscending>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 37                	jmp    8001ea <_main+0x1b2>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 68 02 00 00       	call   800429 <InitializeDescending>
  8001c1:	83 c4 10             	add    $0x10,%esp
			break ;
  8001c4:	eb 24                	jmp    8001ea <_main+0x1b2>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001c6:	83 ec 08             	sub    $0x8,%esp
  8001c9:	ff 75 f0             	pushl  -0x10(%ebp)
  8001cc:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cf:	e8 8a 02 00 00       	call   80045e <InitializeSemiRandom>
  8001d4:	83 c4 10             	add    $0x10,%esp
			break ;
  8001d7:	eb 11                	jmp    8001ea <_main+0x1b2>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001d9:	83 ec 08             	sub    $0x8,%esp
  8001dc:	ff 75 f0             	pushl  -0x10(%ebp)
  8001df:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e2:	e8 77 02 00 00       	call   80045e <InitializeSemiRandom>
  8001e7:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001ea:	83 ec 04             	sub    $0x4,%esp
  8001ed:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f0:	6a 01                	push   $0x1
  8001f2:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f5:	e8 36 03 00 00       	call   800530 <MSort>
  8001fa:	83 c4 10             	add    $0x10,%esp

		atomic_cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001fd:	83 ec 0c             	sub    $0xc,%esp
  800200:	68 68 35 80 00       	push   $0x803568
  800205:	e8 95 0b 00 00       	call   800d9f <atomic_cprintf>
  80020a:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  80020d:	83 ec 08             	sub    $0x8,%esp
  800210:	ff 75 f0             	pushl  -0x10(%ebp)
  800213:	ff 75 ec             	pushl  -0x14(%ebp)
  800216:	e8 33 01 00 00       	call   80034e <CheckSorted>
  80021b:	83 c4 10             	add    $0x10,%esp
  80021e:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800221:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800225:	75 14                	jne    80023b <_main+0x203>
  800227:	83 ec 04             	sub    $0x4,%esp
  80022a:	68 9c 35 80 00       	push   $0x80359c
  80022f:	6a 4e                	push   $0x4e
  800231:	68 be 35 80 00       	push   $0x8035be
  800236:	e8 24 08 00 00       	call   800a5f <_panic>
		else
		{
			//sys_lock_cons();
			sys_lock_cons();
  80023b:	e8 d2 23 00 00       	call   802612 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 dc 35 80 00       	push   $0x8035dc
  800248:	e8 e0 0a 00 00       	call   800d2d <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 10 36 80 00       	push   $0x803610
  800258:	e8 d0 0a 00 00       	call   800d2d <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800260:	83 ec 0c             	sub    $0xc,%esp
  800263:	68 44 36 80 00       	push   $0x803644
  800268:	e8 c0 0a 00 00       	call   800d2d <cprintf>
  80026d:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800270:	e8 b7 23 00 00       	call   80262c <sys_unlock_cons>
			//sys_unlock_cons();
		}

		free(Elements) ;
  800275:	83 ec 0c             	sub    $0xc,%esp
  800278:	ff 75 ec             	pushl  -0x14(%ebp)
  80027b:	e8 c6 1f 00 00       	call   802246 <free>
  800280:	83 c4 10             	add    $0x10,%esp
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800283:	0f 31                	rdtsc  
  800285:	89 85 d0 fe ff ff    	mov    %eax,-0x130(%ebp)
  80028b:	89 95 d4 fe ff ff    	mov    %edx,-0x12c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800291:	8b 85 d0 fe ff ff    	mov    -0x130(%ebp),%eax
  800297:	8b 95 d4 fe ff ff    	mov    -0x12c(%ebp),%edx
  80029d:	89 85 d8 fe ff ff    	mov    %eax,-0x128(%ebp)
  8002a3:	89 95 dc fe ff ff    	mov    %edx,-0x124(%ebp)

		struct uint64 toc = get_virtual_time();

		//sys_lock_cons();
		sys_lock_cons();
  8002a9:	e8 64 23 00 00       	call   802612 <sys_lock_cons>
		{
			cprintf_colored(TEXT_light_green, "tic = %u - %u\n", tic.hi, tic.low);
  8002ae:	8b 95 e0 fe ff ff    	mov    -0x120(%ebp),%edx
  8002b4:	8b 85 e4 fe ff ff    	mov    -0x11c(%ebp),%eax
  8002ba:	52                   	push   %edx
  8002bb:	50                   	push   %eax
  8002bc:	68 76 36 80 00       	push   $0x803676
  8002c1:	6a 0a                	push   $0xa
  8002c3:	e8 92 0a 00 00       	call   800d5a <cprintf_colored>
  8002c8:	83 c4 10             	add    $0x10,%esp
			cprintf_colored(TEXT_light_red, "toc = %u - %u\n", toc.hi, toc.low);
  8002cb:	8b 95 d8 fe ff ff    	mov    -0x128(%ebp),%edx
  8002d1:	8b 85 dc fe ff ff    	mov    -0x124(%ebp),%eax
  8002d7:	52                   	push   %edx
  8002d8:	50                   	push   %eax
  8002d9:	68 85 36 80 00       	push   $0x803685
  8002de:	6a 0c                	push   $0xc
  8002e0:	e8 75 0a 00 00       	call   800d5a <cprintf_colored>
  8002e5:	83 c4 10             	add    $0x10,%esp
			Chose = 0 ;
  8002e8:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  8002ec:	eb 42                	jmp    800330 <_main+0x2f8>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  8002ee:	83 ec 0c             	sub    $0xc,%esp
  8002f1:	68 94 36 80 00       	push   $0x803694
  8002f6:	e8 32 0a 00 00       	call   800d2d <cprintf>
  8002fb:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  8002fe:	e8 bd 04 00 00       	call   8007c0 <getchar>
  800303:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800306:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80030a:	83 ec 0c             	sub    $0xc,%esp
  80030d:	50                   	push   %eax
  80030e:	e8 8e 04 00 00       	call   8007a1 <cputchar>
  800313:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800316:	83 ec 0c             	sub    $0xc,%esp
  800319:	6a 0a                	push   $0xa
  80031b:	e8 81 04 00 00       	call   8007a1 <cputchar>
  800320:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800323:	83 ec 0c             	sub    $0xc,%esp
  800326:	6a 0a                	push   $0xa
  800328:	e8 74 04 00 00       	call   8007a1 <cputchar>
  80032d:	83 c4 10             	add    $0x10,%esp
		sys_lock_cons();
		{
			cprintf_colored(TEXT_light_green, "tic = %u - %u\n", tic.hi, tic.low);
			cprintf_colored(TEXT_light_red, "toc = %u - %u\n", toc.hi, toc.low);
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  800330:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800334:	74 06                	je     80033c <_main+0x304>
  800336:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  80033a:	75 b2                	jne    8002ee <_main+0x2b6>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  80033c:	e8 eb 22 00 00       	call   80262c <sys_unlock_cons>
		//sys_unlock_cons();

	} while (Chose == 'y');
  800341:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800345:	0f 84 f6 fc ff ff    	je     800041 <_main+0x9>

}
  80034b:	90                   	nop
  80034c:	c9                   	leave  
  80034d:	c3                   	ret    

0080034e <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  80034e:	55                   	push   %ebp
  80034f:	89 e5                	mov    %esp,%ebp
  800351:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  800354:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80035b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800362:	eb 33                	jmp    800397 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  800364:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800367:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80036e:	8b 45 08             	mov    0x8(%ebp),%eax
  800371:	01 d0                	add    %edx,%eax
  800373:	8b 10                	mov    (%eax),%edx
  800375:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800378:	40                   	inc    %eax
  800379:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800380:	8b 45 08             	mov    0x8(%ebp),%eax
  800383:	01 c8                	add    %ecx,%eax
  800385:	8b 00                	mov    (%eax),%eax
  800387:	39 c2                	cmp    %eax,%edx
  800389:	7e 09                	jle    800394 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  80038b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800392:	eb 0c                	jmp    8003a0 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800394:	ff 45 f8             	incl   -0x8(%ebp)
  800397:	8b 45 0c             	mov    0xc(%ebp),%eax
  80039a:	48                   	dec    %eax
  80039b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80039e:	7f c4                	jg     800364 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8003a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8003a3:	c9                   	leave  
  8003a4:	c3                   	ret    

008003a5 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  8003a5:	55                   	push   %ebp
  8003a6:	89 e5                	mov    %esp,%ebp
  8003a8:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  8003ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ae:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8003b8:	01 d0                	add    %edx,%eax
  8003ba:	8b 00                	mov    (%eax),%eax
  8003bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  8003bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cc:	01 c2                	add    %eax,%edx
  8003ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8003d1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003db:	01 c8                	add    %ecx,%eax
  8003dd:	8b 00                	mov    (%eax),%eax
  8003df:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  8003e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8003e4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ee:	01 c2                	add    %eax,%edx
  8003f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003f3:	89 02                	mov    %eax,(%edx)
}
  8003f5:	90                   	nop
  8003f6:	c9                   	leave  
  8003f7:	c3                   	ret    

008003f8 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  8003f8:	55                   	push   %ebp
  8003f9:	89 e5                	mov    %esp,%ebp
  8003fb:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003fe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800405:	eb 17                	jmp    80041e <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800407:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800411:	8b 45 08             	mov    0x8(%ebp),%eax
  800414:	01 c2                	add    %eax,%edx
  800416:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800419:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80041b:	ff 45 fc             	incl   -0x4(%ebp)
  80041e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800421:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800424:	7c e1                	jl     800407 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800426:	90                   	nop
  800427:	c9                   	leave  
  800428:	c3                   	ret    

00800429 <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  800429:	55                   	push   %ebp
  80042a:	89 e5                	mov    %esp,%ebp
  80042c:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80042f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800436:	eb 1b                	jmp    800453 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800438:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80043b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800442:	8b 45 08             	mov    0x8(%ebp),%eax
  800445:	01 c2                	add    %eax,%edx
  800447:	8b 45 0c             	mov    0xc(%ebp),%eax
  80044a:	2b 45 fc             	sub    -0x4(%ebp),%eax
  80044d:	48                   	dec    %eax
  80044e:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800450:	ff 45 fc             	incl   -0x4(%ebp)
  800453:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800456:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800459:	7c dd                	jl     800438 <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  80045b:	90                   	nop
  80045c:	c9                   	leave  
  80045d:	c3                   	ret    

0080045e <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  80045e:	55                   	push   %ebp
  80045f:	89 e5                	mov    %esp,%ebp
  800461:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  800464:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800467:	b8 56 55 55 55       	mov    $0x55555556,%eax
  80046c:	f7 e9                	imul   %ecx
  80046e:	c1 f9 1f             	sar    $0x1f,%ecx
  800471:	89 d0                	mov    %edx,%eax
  800473:	29 c8                	sub    %ecx,%eax
  800475:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800478:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80047f:	eb 1e                	jmp    80049f <InitializeSemiRandom+0x41>
	{
		Elements[i] = i % Repetition ;
  800481:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800484:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048b:	8b 45 08             	mov    0x8(%ebp),%eax
  80048e:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800491:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800494:	99                   	cltd   
  800495:	f7 7d f8             	idivl  -0x8(%ebp)
  800498:	89 d0                	mov    %edx,%eax
  80049a:	89 01                	mov    %eax,(%ecx)

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	for (i = 0 ; i < NumOfElements ; i++)
  80049c:	ff 45 fc             	incl   -0x4(%ebp)
  80049f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004a2:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004a5:	7c da                	jl     800481 <InitializeSemiRandom+0x23>
	{
		Elements[i] = i % Repetition ;
		//cprintf("i=%d\n",i);
	}

}
  8004a7:	90                   	nop
  8004a8:	c9                   	leave  
  8004a9:	c3                   	ret    

008004aa <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  8004aa:	55                   	push   %ebp
  8004ab:	89 e5                	mov    %esp,%ebp
  8004ad:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  8004b0:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  8004b7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8004be:	eb 42                	jmp    800502 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  8004c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004c3:	99                   	cltd   
  8004c4:	f7 7d f0             	idivl  -0x10(%ebp)
  8004c7:	89 d0                	mov    %edx,%eax
  8004c9:	85 c0                	test   %eax,%eax
  8004cb:	75 10                	jne    8004dd <PrintElements+0x33>
			cprintf("\n");
  8004cd:	83 ec 0c             	sub    $0xc,%esp
  8004d0:	68 c0 34 80 00       	push   $0x8034c0
  8004d5:	e8 53 08 00 00       	call   800d2d <cprintf>
  8004da:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  8004dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ea:	01 d0                	add    %edx,%eax
  8004ec:	8b 00                	mov    (%eax),%eax
  8004ee:	83 ec 08             	sub    $0x8,%esp
  8004f1:	50                   	push   %eax
  8004f2:	68 b2 36 80 00       	push   $0x8036b2
  8004f7:	e8 31 08 00 00       	call   800d2d <cprintf>
  8004fc:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  8004ff:	ff 45 f4             	incl   -0xc(%ebp)
  800502:	8b 45 0c             	mov    0xc(%ebp),%eax
  800505:	48                   	dec    %eax
  800506:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800509:	7f b5                	jg     8004c0 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  80050b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80050e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800515:	8b 45 08             	mov    0x8(%ebp),%eax
  800518:	01 d0                	add    %edx,%eax
  80051a:	8b 00                	mov    (%eax),%eax
  80051c:	83 ec 08             	sub    $0x8,%esp
  80051f:	50                   	push   %eax
  800520:	68 b7 36 80 00       	push   $0x8036b7
  800525:	e8 03 08 00 00       	call   800d2d <cprintf>
  80052a:	83 c4 10             	add    $0x10,%esp

}
  80052d:	90                   	nop
  80052e:	c9                   	leave  
  80052f:	c3                   	ret    

00800530 <MSort>:


void MSort(int* A, int p, int r)
{
  800530:	55                   	push   %ebp
  800531:	89 e5                	mov    %esp,%ebp
  800533:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  800536:	8b 45 0c             	mov    0xc(%ebp),%eax
  800539:	3b 45 10             	cmp    0x10(%ebp),%eax
  80053c:	7d 54                	jge    800592 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  80053e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800541:	8b 45 10             	mov    0x10(%ebp),%eax
  800544:	01 d0                	add    %edx,%eax
  800546:	89 c2                	mov    %eax,%edx
  800548:	c1 ea 1f             	shr    $0x1f,%edx
  80054b:	01 d0                	add    %edx,%eax
  80054d:	d1 f8                	sar    %eax
  80054f:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  800552:	83 ec 04             	sub    $0x4,%esp
  800555:	ff 75 f4             	pushl  -0xc(%ebp)
  800558:	ff 75 0c             	pushl  0xc(%ebp)
  80055b:	ff 75 08             	pushl  0x8(%ebp)
  80055e:	e8 cd ff ff ff       	call   800530 <MSort>
  800563:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  800566:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800569:	40                   	inc    %eax
  80056a:	83 ec 04             	sub    $0x4,%esp
  80056d:	ff 75 10             	pushl  0x10(%ebp)
  800570:	50                   	push   %eax
  800571:	ff 75 08             	pushl  0x8(%ebp)
  800574:	e8 b7 ff ff ff       	call   800530 <MSort>
  800579:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  80057c:	ff 75 10             	pushl  0x10(%ebp)
  80057f:	ff 75 f4             	pushl  -0xc(%ebp)
  800582:	ff 75 0c             	pushl  0xc(%ebp)
  800585:	ff 75 08             	pushl  0x8(%ebp)
  800588:	e8 08 00 00 00       	call   800595 <Merge>
  80058d:	83 c4 10             	add    $0x10,%esp
  800590:	eb 01                	jmp    800593 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  800592:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800593:	c9                   	leave  
  800594:	c3                   	ret    

00800595 <Merge>:

void Merge(int* A, int p, int q, int r)
{
  800595:	55                   	push   %ebp
  800596:	89 e5                	mov    %esp,%ebp
  800598:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  80059b:	8b 45 10             	mov    0x10(%ebp),%eax
  80059e:	2b 45 0c             	sub    0xc(%ebp),%eax
  8005a1:	40                   	inc    %eax
  8005a2:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  8005a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8005a8:	2b 45 10             	sub    0x10(%ebp),%eax
  8005ab:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  8005ae:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  8005b5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	//cprintf("allocate LEFT\n");
	int* Left = malloc(sizeof(int) * leftCapacity);
  8005bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005bf:	c1 e0 02             	shl    $0x2,%eax
  8005c2:	83 ec 0c             	sub    $0xc,%esp
  8005c5:	50                   	push   %eax
  8005c6:	e8 f3 19 00 00       	call   801fbe <malloc>
  8005cb:	83 c4 10             	add    $0x10,%esp
  8005ce:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//cprintf("allocate RIGHT\n");
	int* Right = malloc(sizeof(int) * rightCapacity);
  8005d1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005d4:	c1 e0 02             	shl    $0x2,%eax
  8005d7:	83 ec 0c             	sub    $0xc,%esp
  8005da:	50                   	push   %eax
  8005db:	e8 de 19 00 00       	call   801fbe <malloc>
  8005e0:	83 c4 10             	add    $0x10,%esp
  8005e3:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005e6:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8005ed:	eb 2f                	jmp    80061e <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  8005ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005fc:	01 c2                	add    %eax,%edx
  8005fe:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800601:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800604:	01 c8                	add    %ecx,%eax
  800606:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80060b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800612:	8b 45 08             	mov    0x8(%ebp),%eax
  800615:	01 c8                	add    %ecx,%eax
  800617:	8b 00                	mov    (%eax),%eax
  800619:	89 02                	mov    %eax,(%edx)

	//cprintf("allocate RIGHT\n");
	int* Right = malloc(sizeof(int) * rightCapacity);

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80061b:	ff 45 ec             	incl   -0x14(%ebp)
  80061e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800621:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800624:	7c c9                	jl     8005ef <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800626:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80062d:	eb 2a                	jmp    800659 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  80062f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800632:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800639:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80063c:	01 c2                	add    %eax,%edx
  80063e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800641:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800644:	01 c8                	add    %ecx,%eax
  800646:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80064d:	8b 45 08             	mov    0x8(%ebp),%eax
  800650:	01 c8                	add    %ecx,%eax
  800652:	8b 00                	mov    (%eax),%eax
  800654:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800656:	ff 45 e8             	incl   -0x18(%ebp)
  800659:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80065c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80065f:	7c ce                	jl     80062f <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  800661:	8b 45 0c             	mov    0xc(%ebp),%eax
  800664:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800667:	e9 0a 01 00 00       	jmp    800776 <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  80066c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80066f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800672:	0f 8d 95 00 00 00    	jge    80070d <Merge+0x178>
  800678:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80067b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80067e:	0f 8d 89 00 00 00    	jge    80070d <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800684:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800687:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800691:	01 d0                	add    %edx,%eax
  800693:	8b 10                	mov    (%eax),%edx
  800695:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800698:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80069f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006a2:	01 c8                	add    %ecx,%eax
  8006a4:	8b 00                	mov    (%eax),%eax
  8006a6:	39 c2                	cmp    %eax,%edx
  8006a8:	7d 33                	jge    8006dd <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  8006aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ad:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006b2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bc:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006c2:	8d 50 01             	lea    0x1(%eax),%edx
  8006c5:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006c8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006cf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006d2:	01 d0                	add    %edx,%eax
  8006d4:	8b 00                	mov    (%eax),%eax
  8006d6:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8006d8:	e9 96 00 00 00       	jmp    800773 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  8006dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006e0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006e5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ef:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006f5:	8d 50 01             	lea    0x1(%eax),%edx
  8006f8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006fb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800702:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800705:	01 d0                	add    %edx,%eax
  800707:	8b 00                	mov    (%eax),%eax
  800709:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80070b:	eb 66                	jmp    800773 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  80070d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800710:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800713:	7d 30                	jge    800745 <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  800715:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800718:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80071d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800724:	8b 45 08             	mov    0x8(%ebp),%eax
  800727:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80072a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80072d:	8d 50 01             	lea    0x1(%eax),%edx
  800730:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800733:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80073a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80073d:	01 d0                	add    %edx,%eax
  80073f:	8b 00                	mov    (%eax),%eax
  800741:	89 01                	mov    %eax,(%ecx)
  800743:	eb 2e                	jmp    800773 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  800745:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800748:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80074d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800754:	8b 45 08             	mov    0x8(%ebp),%eax
  800757:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80075a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80075d:	8d 50 01             	lea    0x1(%eax),%edx
  800760:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800763:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80076a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80076d:	01 d0                	add    %edx,%eax
  80076f:	8b 00                	mov    (%eax),%eax
  800771:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  800773:	ff 45 e4             	incl   -0x1c(%ebp)
  800776:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800779:	3b 45 14             	cmp    0x14(%ebp),%eax
  80077c:	0f 8e ea fe ff ff    	jle    80066c <Merge+0xd7>
			A[k - 1] = Right[rightIndex++];
		}
	}

	//cprintf("free LEFT\n");
	free(Left);
  800782:	83 ec 0c             	sub    $0xc,%esp
  800785:	ff 75 d8             	pushl  -0x28(%ebp)
  800788:	e8 b9 1a 00 00       	call   802246 <free>
  80078d:	83 c4 10             	add    $0x10,%esp
	//cprintf("free RIGHT\n");
	free(Right);
  800790:	83 ec 0c             	sub    $0xc,%esp
  800793:	ff 75 d4             	pushl  -0x2c(%ebp)
  800796:	e8 ab 1a 00 00       	call   802246 <free>
  80079b:	83 c4 10             	add    $0x10,%esp

}
  80079e:	90                   	nop
  80079f:	c9                   	leave  
  8007a0:	c3                   	ret    

008007a1 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8007a1:	55                   	push   %ebp
  8007a2:	89 e5                	mov    %esp,%ebp
  8007a4:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8007a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007aa:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8007ad:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8007b1:	83 ec 0c             	sub    $0xc,%esp
  8007b4:	50                   	push   %eax
  8007b5:	e8 a0 1f 00 00       	call   80275a <sys_cputc>
  8007ba:	83 c4 10             	add    $0x10,%esp
}
  8007bd:	90                   	nop
  8007be:	c9                   	leave  
  8007bf:	c3                   	ret    

008007c0 <getchar>:


int
getchar(void)
{
  8007c0:	55                   	push   %ebp
  8007c1:	89 e5                	mov    %esp,%ebp
  8007c3:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8007c6:	e8 2e 1e 00 00       	call   8025f9 <sys_cgetc>
  8007cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8007ce:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8007d2:	74 f2                	je     8007c6 <getchar+0x6>
	return c;
  8007d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8007d7:	c9                   	leave  
  8007d8:	c3                   	ret    

008007d9 <iscons>:

int iscons(int fdnum)
{
  8007d9:	55                   	push   %ebp
  8007da:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8007dc:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8007e1:	5d                   	pop    %ebp
  8007e2:	c3                   	ret    

008007e3 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8007e3:	55                   	push   %ebp
  8007e4:	89 e5                	mov    %esp,%ebp
  8007e6:	57                   	push   %edi
  8007e7:	56                   	push   %esi
  8007e8:	53                   	push   %ebx
  8007e9:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8007ef:	e8 96 20 00 00       	call   80288a <sys_getenvindex>
  8007f4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8007f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007fa:	89 d0                	mov    %edx,%eax
  8007fc:	c1 e0 03             	shl    $0x3,%eax
  8007ff:	01 d0                	add    %edx,%eax
  800801:	c1 e0 06             	shl    $0x6,%eax
  800804:	01 d0                	add    %edx,%eax
  800806:	c1 e0 03             	shl    $0x3,%eax
  800809:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80080e:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800813:	a1 24 40 80 00       	mov    0x804024,%eax
  800818:	8a 40 10             	mov    0x10(%eax),%al
  80081b:	84 c0                	test   %al,%al
  80081d:	74 0d                	je     80082c <libmain+0x49>
		binaryname = myEnv->prog_name;
  80081f:	a1 24 40 80 00       	mov    0x804024,%eax
  800824:	83 c0 10             	add    $0x10,%eax
  800827:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80082c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800830:	7e 0a                	jle    80083c <libmain+0x59>
		binaryname = argv[0];
  800832:	8b 45 0c             	mov    0xc(%ebp),%eax
  800835:	8b 00                	mov    (%eax),%eax
  800837:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80083c:	83 ec 08             	sub    $0x8,%esp
  80083f:	ff 75 0c             	pushl  0xc(%ebp)
  800842:	ff 75 08             	pushl  0x8(%ebp)
  800845:	e8 ee f7 ff ff       	call   800038 <_main>
  80084a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80084d:	a1 00 40 80 00       	mov    0x804000,%eax
  800852:	85 c0                	test   %eax,%eax
  800854:	0f 84 d3 01 00 00    	je     800a2d <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80085a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800860:	bb 37 38 80 00       	mov    $0x803837,%ebx
  800865:	ba 0e 00 00 00       	mov    $0xe,%edx
  80086a:	89 c7                	mov    %eax,%edi
  80086c:	89 de                	mov    %ebx,%esi
  80086e:	89 d1                	mov    %edx,%ecx
  800870:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800872:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800878:	b9 56 00 00 00       	mov    $0x56,%ecx
  80087d:	b0 00                	mov    $0x0,%al
  80087f:	89 d7                	mov    %edx,%edi
  800881:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800883:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80088a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80088d:	83 ec 08             	sub    $0x8,%esp
  800890:	50                   	push   %eax
  800891:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800897:	50                   	push   %eax
  800898:	e8 ed 21 00 00       	call   802a8a <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8008a0:	e8 6d 1d 00 00       	call   802612 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8008a5:	83 ec 0c             	sub    $0xc,%esp
  8008a8:	68 d4 36 80 00       	push   $0x8036d4
  8008ad:	e8 7b 04 00 00       	call   800d2d <cprintf>
  8008b2:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8008b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8008b8:	85 c0                	test   %eax,%eax
  8008ba:	74 58                	je     800914 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8008bc:	e8 e7 21 00 00       	call   802aa8 <sys_get_optimal_num_faults>
  8008c1:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8008c4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8008ca:	bb 9b 38 80 00       	mov    $0x80389b,%ebx
  8008cf:	ba 11 00 00 00       	mov    $0x11,%edx
  8008d4:	89 c7                	mov    %eax,%edi
  8008d6:	89 de                	mov    %ebx,%esi
  8008d8:	89 d1                	mov    %edx,%ecx
  8008da:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008dc:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8008df:	b9 53 00 00 00       	mov    $0x53,%ecx
  8008e4:	b0 00                	mov    $0x0,%al
  8008e6:	89 d7                	mov    %edx,%edi
  8008e8:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8008ea:	83 ec 08             	sub    $0x8,%esp
  8008ed:	ff 75 dc             	pushl  -0x24(%ebp)
  8008f0:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8008f6:	50                   	push   %eax
  8008f7:	e8 8e 21 00 00       	call   802a8a <sys_utilities>
  8008fc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008ff:	83 ec 08             	sub    $0x8,%esp
  800902:	ff 75 dc             	pushl  -0x24(%ebp)
  800905:	68 fc 36 80 00       	push   $0x8036fc
  80090a:	e8 1e 04 00 00       	call   800d2d <cprintf>
  80090f:	83 c4 10             	add    $0x10,%esp
  800912:	eb 59                	jmp    80096d <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800914:	a1 24 40 80 00       	mov    0x804024,%eax
  800919:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80091f:	a1 24 40 80 00       	mov    0x804024,%eax
  800924:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80092a:	83 ec 04             	sub    $0x4,%esp
  80092d:	52                   	push   %edx
  80092e:	50                   	push   %eax
  80092f:	68 20 37 80 00       	push   $0x803720
  800934:	e8 f4 03 00 00       	call   800d2d <cprintf>
  800939:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80093c:	a1 24 40 80 00       	mov    0x804024,%eax
  800941:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800947:	a1 24 40 80 00       	mov    0x804024,%eax
  80094c:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800952:	a1 24 40 80 00       	mov    0x804024,%eax
  800957:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80095d:	51                   	push   %ecx
  80095e:	52                   	push   %edx
  80095f:	50                   	push   %eax
  800960:	68 4c 37 80 00       	push   $0x80374c
  800965:	e8 c3 03 00 00       	call   800d2d <cprintf>
  80096a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80096d:	a1 24 40 80 00       	mov    0x804024,%eax
  800972:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800978:	83 ec 08             	sub    $0x8,%esp
  80097b:	50                   	push   %eax
  80097c:	68 a9 37 80 00       	push   $0x8037a9
  800981:	e8 a7 03 00 00       	call   800d2d <cprintf>
  800986:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800989:	83 ec 0c             	sub    $0xc,%esp
  80098c:	68 c2 37 80 00       	push   $0x8037c2
  800991:	e8 97 03 00 00       	call   800d2d <cprintf>
  800996:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800999:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8009a0:	eb 28                	jmp    8009ca <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8009a2:	a1 24 40 80 00       	mov    0x804024,%eax
  8009a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009aa:	81 c2 74 04 00 00    	add    $0x474,%edx
  8009b0:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8009b3:	83 ec 04             	sub    $0x4,%esp
  8009b6:	50                   	push   %eax
  8009b7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009ba:	68 de 37 80 00       	push   $0x8037de
  8009bf:	e8 69 03 00 00       	call   800d2d <cprintf>
  8009c4:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8009c7:	ff 45 e4             	incl   -0x1c(%ebp)
  8009ca:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8009ce:	7e d2                	jle    8009a2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8009d0:	83 ec 0c             	sub    $0xc,%esp
  8009d3:	68 ed 37 80 00       	push   $0x8037ed
  8009d8:	e8 50 03 00 00       	call   800d2d <cprintf>
  8009dd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8009e0:	a1 24 40 80 00       	mov    0x804024,%eax
  8009e5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8009eb:	83 ec 08             	sub    $0x8,%esp
  8009ee:	50                   	push   %eax
  8009ef:	68 f4 37 80 00       	push   $0x8037f4
  8009f4:	e8 34 03 00 00       	call   800d2d <cprintf>
  8009f9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8009fc:	a1 24 40 80 00       	mov    0x804024,%eax
  800a01:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800a07:	83 ec 08             	sub    $0x8,%esp
  800a0a:	50                   	push   %eax
  800a0b:	68 14 38 80 00       	push   $0x803814
  800a10:	e8 18 03 00 00       	call   800d2d <cprintf>
  800a15:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800a18:	83 ec 0c             	sub    $0xc,%esp
  800a1b:	68 d4 36 80 00       	push   $0x8036d4
  800a20:	e8 08 03 00 00       	call   800d2d <cprintf>
  800a25:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800a28:	e8 ff 1b 00 00       	call   80262c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800a2d:	e8 1f 00 00 00       	call   800a51 <exit>
}
  800a32:	90                   	nop
  800a33:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a36:	5b                   	pop    %ebx
  800a37:	5e                   	pop    %esi
  800a38:	5f                   	pop    %edi
  800a39:	5d                   	pop    %ebp
  800a3a:	c3                   	ret    

00800a3b <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800a3b:	55                   	push   %ebp
  800a3c:	89 e5                	mov    %esp,%ebp
  800a3e:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800a41:	83 ec 0c             	sub    $0xc,%esp
  800a44:	6a 00                	push   $0x0
  800a46:	e8 0b 1e 00 00       	call   802856 <sys_destroy_env>
  800a4b:	83 c4 10             	add    $0x10,%esp
}
  800a4e:	90                   	nop
  800a4f:	c9                   	leave  
  800a50:	c3                   	ret    

00800a51 <exit>:

void
exit(void)
{
  800a51:	55                   	push   %ebp
  800a52:	89 e5                	mov    %esp,%ebp
  800a54:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800a57:	e8 60 1e 00 00       	call   8028bc <sys_exit_env>
}
  800a5c:	90                   	nop
  800a5d:	c9                   	leave  
  800a5e:	c3                   	ret    

00800a5f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800a5f:	55                   	push   %ebp
  800a60:	89 e5                	mov    %esp,%ebp
  800a62:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800a65:	8d 45 10             	lea    0x10(%ebp),%eax
  800a68:	83 c0 04             	add    $0x4,%eax
  800a6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800a6e:	a1 28 41 80 00       	mov    0x804128,%eax
  800a73:	85 c0                	test   %eax,%eax
  800a75:	74 16                	je     800a8d <_panic+0x2e>
		cprintf("%s: ", argv0);
  800a77:	a1 28 41 80 00       	mov    0x804128,%eax
  800a7c:	83 ec 08             	sub    $0x8,%esp
  800a7f:	50                   	push   %eax
  800a80:	68 00 39 80 00       	push   $0x803900
  800a85:	e8 a3 02 00 00       	call   800d2d <cprintf>
  800a8a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a8d:	a1 04 40 80 00       	mov    0x804004,%eax
  800a92:	83 ec 0c             	sub    $0xc,%esp
  800a95:	ff 75 0c             	pushl  0xc(%ebp)
  800a98:	ff 75 08             	pushl  0x8(%ebp)
  800a9b:	50                   	push   %eax
  800a9c:	68 08 39 80 00       	push   $0x803908
  800aa1:	6a 74                	push   $0x74
  800aa3:	e8 b2 02 00 00       	call   800d5a <cprintf_colored>
  800aa8:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800aab:	8b 45 10             	mov    0x10(%ebp),%eax
  800aae:	83 ec 08             	sub    $0x8,%esp
  800ab1:	ff 75 f4             	pushl  -0xc(%ebp)
  800ab4:	50                   	push   %eax
  800ab5:	e8 04 02 00 00       	call   800cbe <vcprintf>
  800aba:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800abd:	83 ec 08             	sub    $0x8,%esp
  800ac0:	6a 00                	push   $0x0
  800ac2:	68 30 39 80 00       	push   $0x803930
  800ac7:	e8 f2 01 00 00       	call   800cbe <vcprintf>
  800acc:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800acf:	e8 7d ff ff ff       	call   800a51 <exit>

	// should not return here
	while (1) ;
  800ad4:	eb fe                	jmp    800ad4 <_panic+0x75>

00800ad6 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800ad6:	55                   	push   %ebp
  800ad7:	89 e5                	mov    %esp,%ebp
  800ad9:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800adc:	a1 24 40 80 00       	mov    0x804024,%eax
  800ae1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800ae7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aea:	39 c2                	cmp    %eax,%edx
  800aec:	74 14                	je     800b02 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800aee:	83 ec 04             	sub    $0x4,%esp
  800af1:	68 34 39 80 00       	push   $0x803934
  800af6:	6a 26                	push   $0x26
  800af8:	68 80 39 80 00       	push   $0x803980
  800afd:	e8 5d ff ff ff       	call   800a5f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800b02:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800b09:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b10:	e9 c5 00 00 00       	jmp    800bda <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800b15:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b18:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800b1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b22:	01 d0                	add    %edx,%eax
  800b24:	8b 00                	mov    (%eax),%eax
  800b26:	85 c0                	test   %eax,%eax
  800b28:	75 08                	jne    800b32 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800b2a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800b2d:	e9 a5 00 00 00       	jmp    800bd7 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800b32:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b39:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800b40:	eb 69                	jmp    800bab <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800b42:	a1 24 40 80 00       	mov    0x804024,%eax
  800b47:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b4d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b50:	89 d0                	mov    %edx,%eax
  800b52:	01 c0                	add    %eax,%eax
  800b54:	01 d0                	add    %edx,%eax
  800b56:	c1 e0 03             	shl    $0x3,%eax
  800b59:	01 c8                	add    %ecx,%eax
  800b5b:	8a 40 04             	mov    0x4(%eax),%al
  800b5e:	84 c0                	test   %al,%al
  800b60:	75 46                	jne    800ba8 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b62:	a1 24 40 80 00       	mov    0x804024,%eax
  800b67:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b6d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b70:	89 d0                	mov    %edx,%eax
  800b72:	01 c0                	add    %eax,%eax
  800b74:	01 d0                	add    %edx,%eax
  800b76:	c1 e0 03             	shl    $0x3,%eax
  800b79:	01 c8                	add    %ecx,%eax
  800b7b:	8b 00                	mov    (%eax),%eax
  800b7d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b80:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b83:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b88:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b8d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b94:	8b 45 08             	mov    0x8(%ebp),%eax
  800b97:	01 c8                	add    %ecx,%eax
  800b99:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b9b:	39 c2                	cmp    %eax,%edx
  800b9d:	75 09                	jne    800ba8 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b9f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ba6:	eb 15                	jmp    800bbd <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ba8:	ff 45 e8             	incl   -0x18(%ebp)
  800bab:	a1 24 40 80 00       	mov    0x804024,%eax
  800bb0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800bb6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800bb9:	39 c2                	cmp    %eax,%edx
  800bbb:	77 85                	ja     800b42 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800bbd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800bc1:	75 14                	jne    800bd7 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800bc3:	83 ec 04             	sub    $0x4,%esp
  800bc6:	68 8c 39 80 00       	push   $0x80398c
  800bcb:	6a 3a                	push   $0x3a
  800bcd:	68 80 39 80 00       	push   $0x803980
  800bd2:	e8 88 fe ff ff       	call   800a5f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800bd7:	ff 45 f0             	incl   -0x10(%ebp)
  800bda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bdd:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800be0:	0f 8c 2f ff ff ff    	jl     800b15 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800be6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bed:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800bf4:	eb 26                	jmp    800c1c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800bf6:	a1 24 40 80 00       	mov    0x804024,%eax
  800bfb:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800c01:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800c04:	89 d0                	mov    %edx,%eax
  800c06:	01 c0                	add    %eax,%eax
  800c08:	01 d0                	add    %edx,%eax
  800c0a:	c1 e0 03             	shl    $0x3,%eax
  800c0d:	01 c8                	add    %ecx,%eax
  800c0f:	8a 40 04             	mov    0x4(%eax),%al
  800c12:	3c 01                	cmp    $0x1,%al
  800c14:	75 03                	jne    800c19 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800c16:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800c19:	ff 45 e0             	incl   -0x20(%ebp)
  800c1c:	a1 24 40 80 00       	mov    0x804024,%eax
  800c21:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800c27:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c2a:	39 c2                	cmp    %eax,%edx
  800c2c:	77 c8                	ja     800bf6 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800c2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c31:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800c34:	74 14                	je     800c4a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800c36:	83 ec 04             	sub    $0x4,%esp
  800c39:	68 e0 39 80 00       	push   $0x8039e0
  800c3e:	6a 44                	push   $0x44
  800c40:	68 80 39 80 00       	push   $0x803980
  800c45:	e8 15 fe ff ff       	call   800a5f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800c4a:	90                   	nop
  800c4b:	c9                   	leave  
  800c4c:	c3                   	ret    

00800c4d <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c4d:	55                   	push   %ebp
  800c4e:	89 e5                	mov    %esp,%ebp
  800c50:	53                   	push   %ebx
  800c51:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c57:	8b 00                	mov    (%eax),%eax
  800c59:	8d 48 01             	lea    0x1(%eax),%ecx
  800c5c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c5f:	89 0a                	mov    %ecx,(%edx)
  800c61:	8b 55 08             	mov    0x8(%ebp),%edx
  800c64:	88 d1                	mov    %dl,%cl
  800c66:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c69:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c70:	8b 00                	mov    (%eax),%eax
  800c72:	3d ff 00 00 00       	cmp    $0xff,%eax
  800c77:	75 30                	jne    800ca9 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c79:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c7f:	a0 40 40 80 00       	mov    0x804040,%al
  800c84:	0f b6 c0             	movzbl %al,%eax
  800c87:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c8a:	8b 09                	mov    (%ecx),%ecx
  800c8c:	89 cb                	mov    %ecx,%ebx
  800c8e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c91:	83 c1 08             	add    $0x8,%ecx
  800c94:	52                   	push   %edx
  800c95:	50                   	push   %eax
  800c96:	53                   	push   %ebx
  800c97:	51                   	push   %ecx
  800c98:	e8 31 19 00 00       	call   8025ce <sys_cputs>
  800c9d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ca0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800ca9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cac:	8b 40 04             	mov    0x4(%eax),%eax
  800caf:	8d 50 01             	lea    0x1(%eax),%edx
  800cb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb5:	89 50 04             	mov    %edx,0x4(%eax)
}
  800cb8:	90                   	nop
  800cb9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800cbc:	c9                   	leave  
  800cbd:	c3                   	ret    

00800cbe <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800cbe:	55                   	push   %ebp
  800cbf:	89 e5                	mov    %esp,%ebp
  800cc1:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800cc7:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800cce:	00 00 00 
	b.cnt = 0;
  800cd1:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800cd8:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800cdb:	ff 75 0c             	pushl  0xc(%ebp)
  800cde:	ff 75 08             	pushl  0x8(%ebp)
  800ce1:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ce7:	50                   	push   %eax
  800ce8:	68 4d 0c 80 00       	push   $0x800c4d
  800ced:	e8 5a 02 00 00       	call   800f4c <vprintfmt>
  800cf2:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800cf5:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800cfb:	a0 40 40 80 00       	mov    0x804040,%al
  800d00:	0f b6 c0             	movzbl %al,%eax
  800d03:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d09:	52                   	push   %edx
  800d0a:	50                   	push   %eax
  800d0b:	51                   	push   %ecx
  800d0c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d12:	83 c0 08             	add    $0x8,%eax
  800d15:	50                   	push   %eax
  800d16:	e8 b3 18 00 00       	call   8025ce <sys_cputs>
  800d1b:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d1e:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800d25:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d2b:	c9                   	leave  
  800d2c:	c3                   	ret    

00800d2d <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d2d:	55                   	push   %ebp
  800d2e:	89 e5                	mov    %esp,%ebp
  800d30:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d33:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800d3a:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d3d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d40:	8b 45 08             	mov    0x8(%ebp),%eax
  800d43:	83 ec 08             	sub    $0x8,%esp
  800d46:	ff 75 f4             	pushl  -0xc(%ebp)
  800d49:	50                   	push   %eax
  800d4a:	e8 6f ff ff ff       	call   800cbe <vcprintf>
  800d4f:	83 c4 10             	add    $0x10,%esp
  800d52:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d55:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d58:	c9                   	leave  
  800d59:	c3                   	ret    

00800d5a <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800d5a:	55                   	push   %ebp
  800d5b:	89 e5                	mov    %esp,%ebp
  800d5d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d60:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d67:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6a:	c1 e0 08             	shl    $0x8,%eax
  800d6d:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800d72:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d75:	83 c0 04             	add    $0x4,%eax
  800d78:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7e:	83 ec 08             	sub    $0x8,%esp
  800d81:	ff 75 f4             	pushl  -0xc(%ebp)
  800d84:	50                   	push   %eax
  800d85:	e8 34 ff ff ff       	call   800cbe <vcprintf>
  800d8a:	83 c4 10             	add    $0x10,%esp
  800d8d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d90:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800d97:	07 00 00 

	return cnt;
  800d9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d9d:	c9                   	leave  
  800d9e:	c3                   	ret    

00800d9f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d9f:	55                   	push   %ebp
  800da0:	89 e5                	mov    %esp,%ebp
  800da2:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800da5:	e8 68 18 00 00       	call   802612 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800daa:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dad:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800db0:	8b 45 08             	mov    0x8(%ebp),%eax
  800db3:	83 ec 08             	sub    $0x8,%esp
  800db6:	ff 75 f4             	pushl  -0xc(%ebp)
  800db9:	50                   	push   %eax
  800dba:	e8 ff fe ff ff       	call   800cbe <vcprintf>
  800dbf:	83 c4 10             	add    $0x10,%esp
  800dc2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800dc5:	e8 62 18 00 00       	call   80262c <sys_unlock_cons>
	return cnt;
  800dca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dcd:	c9                   	leave  
  800dce:	c3                   	ret    

00800dcf <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800dcf:	55                   	push   %ebp
  800dd0:	89 e5                	mov    %esp,%ebp
  800dd2:	53                   	push   %ebx
  800dd3:	83 ec 14             	sub    $0x14,%esp
  800dd6:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ddc:	8b 45 14             	mov    0x14(%ebp),%eax
  800ddf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800de2:	8b 45 18             	mov    0x18(%ebp),%eax
  800de5:	ba 00 00 00 00       	mov    $0x0,%edx
  800dea:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800ded:	77 55                	ja     800e44 <printnum+0x75>
  800def:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800df2:	72 05                	jb     800df9 <printnum+0x2a>
  800df4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800df7:	77 4b                	ja     800e44 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800df9:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800dfc:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800dff:	8b 45 18             	mov    0x18(%ebp),%eax
  800e02:	ba 00 00 00 00       	mov    $0x0,%edx
  800e07:	52                   	push   %edx
  800e08:	50                   	push   %eax
  800e09:	ff 75 f4             	pushl  -0xc(%ebp)
  800e0c:	ff 75 f0             	pushl  -0x10(%ebp)
  800e0f:	e8 30 24 00 00       	call   803244 <__udivdi3>
  800e14:	83 c4 10             	add    $0x10,%esp
  800e17:	83 ec 04             	sub    $0x4,%esp
  800e1a:	ff 75 20             	pushl  0x20(%ebp)
  800e1d:	53                   	push   %ebx
  800e1e:	ff 75 18             	pushl  0x18(%ebp)
  800e21:	52                   	push   %edx
  800e22:	50                   	push   %eax
  800e23:	ff 75 0c             	pushl  0xc(%ebp)
  800e26:	ff 75 08             	pushl  0x8(%ebp)
  800e29:	e8 a1 ff ff ff       	call   800dcf <printnum>
  800e2e:	83 c4 20             	add    $0x20,%esp
  800e31:	eb 1a                	jmp    800e4d <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e33:	83 ec 08             	sub    $0x8,%esp
  800e36:	ff 75 0c             	pushl  0xc(%ebp)
  800e39:	ff 75 20             	pushl  0x20(%ebp)
  800e3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3f:	ff d0                	call   *%eax
  800e41:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e44:	ff 4d 1c             	decl   0x1c(%ebp)
  800e47:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e4b:	7f e6                	jg     800e33 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e4d:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e50:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e58:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e5b:	53                   	push   %ebx
  800e5c:	51                   	push   %ecx
  800e5d:	52                   	push   %edx
  800e5e:	50                   	push   %eax
  800e5f:	e8 f0 24 00 00       	call   803354 <__umoddi3>
  800e64:	83 c4 10             	add    $0x10,%esp
  800e67:	05 54 3c 80 00       	add    $0x803c54,%eax
  800e6c:	8a 00                	mov    (%eax),%al
  800e6e:	0f be c0             	movsbl %al,%eax
  800e71:	83 ec 08             	sub    $0x8,%esp
  800e74:	ff 75 0c             	pushl  0xc(%ebp)
  800e77:	50                   	push   %eax
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	ff d0                	call   *%eax
  800e7d:	83 c4 10             	add    $0x10,%esp
}
  800e80:	90                   	nop
  800e81:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e84:	c9                   	leave  
  800e85:	c3                   	ret    

00800e86 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e86:	55                   	push   %ebp
  800e87:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e89:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e8d:	7e 1c                	jle    800eab <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e92:	8b 00                	mov    (%eax),%eax
  800e94:	8d 50 08             	lea    0x8(%eax),%edx
  800e97:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9a:	89 10                	mov    %edx,(%eax)
  800e9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9f:	8b 00                	mov    (%eax),%eax
  800ea1:	83 e8 08             	sub    $0x8,%eax
  800ea4:	8b 50 04             	mov    0x4(%eax),%edx
  800ea7:	8b 00                	mov    (%eax),%eax
  800ea9:	eb 40                	jmp    800eeb <getuint+0x65>
	else if (lflag)
  800eab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eaf:	74 1e                	je     800ecf <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb4:	8b 00                	mov    (%eax),%eax
  800eb6:	8d 50 04             	lea    0x4(%eax),%edx
  800eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebc:	89 10                	mov    %edx,(%eax)
  800ebe:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec1:	8b 00                	mov    (%eax),%eax
  800ec3:	83 e8 04             	sub    $0x4,%eax
  800ec6:	8b 00                	mov    (%eax),%eax
  800ec8:	ba 00 00 00 00       	mov    $0x0,%edx
  800ecd:	eb 1c                	jmp    800eeb <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed2:	8b 00                	mov    (%eax),%eax
  800ed4:	8d 50 04             	lea    0x4(%eax),%edx
  800ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eda:	89 10                	mov    %edx,(%eax)
  800edc:	8b 45 08             	mov    0x8(%ebp),%eax
  800edf:	8b 00                	mov    (%eax),%eax
  800ee1:	83 e8 04             	sub    $0x4,%eax
  800ee4:	8b 00                	mov    (%eax),%eax
  800ee6:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800eeb:	5d                   	pop    %ebp
  800eec:	c3                   	ret    

00800eed <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800eed:	55                   	push   %ebp
  800eee:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ef0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ef4:	7e 1c                	jle    800f12 <getint+0x25>
		return va_arg(*ap, long long);
  800ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef9:	8b 00                	mov    (%eax),%eax
  800efb:	8d 50 08             	lea    0x8(%eax),%edx
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	89 10                	mov    %edx,(%eax)
  800f03:	8b 45 08             	mov    0x8(%ebp),%eax
  800f06:	8b 00                	mov    (%eax),%eax
  800f08:	83 e8 08             	sub    $0x8,%eax
  800f0b:	8b 50 04             	mov    0x4(%eax),%edx
  800f0e:	8b 00                	mov    (%eax),%eax
  800f10:	eb 38                	jmp    800f4a <getint+0x5d>
	else if (lflag)
  800f12:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f16:	74 1a                	je     800f32 <getint+0x45>
		return va_arg(*ap, long);
  800f18:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1b:	8b 00                	mov    (%eax),%eax
  800f1d:	8d 50 04             	lea    0x4(%eax),%edx
  800f20:	8b 45 08             	mov    0x8(%ebp),%eax
  800f23:	89 10                	mov    %edx,(%eax)
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	8b 00                	mov    (%eax),%eax
  800f2a:	83 e8 04             	sub    $0x4,%eax
  800f2d:	8b 00                	mov    (%eax),%eax
  800f2f:	99                   	cltd   
  800f30:	eb 18                	jmp    800f4a <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f32:	8b 45 08             	mov    0x8(%ebp),%eax
  800f35:	8b 00                	mov    (%eax),%eax
  800f37:	8d 50 04             	lea    0x4(%eax),%edx
  800f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3d:	89 10                	mov    %edx,(%eax)
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	8b 00                	mov    (%eax),%eax
  800f44:	83 e8 04             	sub    $0x4,%eax
  800f47:	8b 00                	mov    (%eax),%eax
  800f49:	99                   	cltd   
}
  800f4a:	5d                   	pop    %ebp
  800f4b:	c3                   	ret    

00800f4c <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f4c:	55                   	push   %ebp
  800f4d:	89 e5                	mov    %esp,%ebp
  800f4f:	56                   	push   %esi
  800f50:	53                   	push   %ebx
  800f51:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f54:	eb 17                	jmp    800f6d <vprintfmt+0x21>
			if (ch == '\0')
  800f56:	85 db                	test   %ebx,%ebx
  800f58:	0f 84 c1 03 00 00    	je     80131f <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800f5e:	83 ec 08             	sub    $0x8,%esp
  800f61:	ff 75 0c             	pushl  0xc(%ebp)
  800f64:	53                   	push   %ebx
  800f65:	8b 45 08             	mov    0x8(%ebp),%eax
  800f68:	ff d0                	call   *%eax
  800f6a:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f6d:	8b 45 10             	mov    0x10(%ebp),%eax
  800f70:	8d 50 01             	lea    0x1(%eax),%edx
  800f73:	89 55 10             	mov    %edx,0x10(%ebp)
  800f76:	8a 00                	mov    (%eax),%al
  800f78:	0f b6 d8             	movzbl %al,%ebx
  800f7b:	83 fb 25             	cmp    $0x25,%ebx
  800f7e:	75 d6                	jne    800f56 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f80:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f84:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f8b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f92:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f99:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fa0:	8b 45 10             	mov    0x10(%ebp),%eax
  800fa3:	8d 50 01             	lea    0x1(%eax),%edx
  800fa6:	89 55 10             	mov    %edx,0x10(%ebp)
  800fa9:	8a 00                	mov    (%eax),%al
  800fab:	0f b6 d8             	movzbl %al,%ebx
  800fae:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800fb1:	83 f8 5b             	cmp    $0x5b,%eax
  800fb4:	0f 87 3d 03 00 00    	ja     8012f7 <vprintfmt+0x3ab>
  800fba:	8b 04 85 78 3c 80 00 	mov    0x803c78(,%eax,4),%eax
  800fc1:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800fc3:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800fc7:	eb d7                	jmp    800fa0 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800fc9:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800fcd:	eb d1                	jmp    800fa0 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800fcf:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800fd6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800fd9:	89 d0                	mov    %edx,%eax
  800fdb:	c1 e0 02             	shl    $0x2,%eax
  800fde:	01 d0                	add    %edx,%eax
  800fe0:	01 c0                	add    %eax,%eax
  800fe2:	01 d8                	add    %ebx,%eax
  800fe4:	83 e8 30             	sub    $0x30,%eax
  800fe7:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800fea:	8b 45 10             	mov    0x10(%ebp),%eax
  800fed:	8a 00                	mov    (%eax),%al
  800fef:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ff2:	83 fb 2f             	cmp    $0x2f,%ebx
  800ff5:	7e 3e                	jle    801035 <vprintfmt+0xe9>
  800ff7:	83 fb 39             	cmp    $0x39,%ebx
  800ffa:	7f 39                	jg     801035 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ffc:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800fff:	eb d5                	jmp    800fd6 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  801001:	8b 45 14             	mov    0x14(%ebp),%eax
  801004:	83 c0 04             	add    $0x4,%eax
  801007:	89 45 14             	mov    %eax,0x14(%ebp)
  80100a:	8b 45 14             	mov    0x14(%ebp),%eax
  80100d:	83 e8 04             	sub    $0x4,%eax
  801010:	8b 00                	mov    (%eax),%eax
  801012:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801015:	eb 1f                	jmp    801036 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801017:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80101b:	79 83                	jns    800fa0 <vprintfmt+0x54>
				width = 0;
  80101d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801024:	e9 77 ff ff ff       	jmp    800fa0 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801029:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801030:	e9 6b ff ff ff       	jmp    800fa0 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801035:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801036:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80103a:	0f 89 60 ff ff ff    	jns    800fa0 <vprintfmt+0x54>
				width = precision, precision = -1;
  801040:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801043:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801046:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80104d:	e9 4e ff ff ff       	jmp    800fa0 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  801052:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801055:	e9 46 ff ff ff       	jmp    800fa0 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80105a:	8b 45 14             	mov    0x14(%ebp),%eax
  80105d:	83 c0 04             	add    $0x4,%eax
  801060:	89 45 14             	mov    %eax,0x14(%ebp)
  801063:	8b 45 14             	mov    0x14(%ebp),%eax
  801066:	83 e8 04             	sub    $0x4,%eax
  801069:	8b 00                	mov    (%eax),%eax
  80106b:	83 ec 08             	sub    $0x8,%esp
  80106e:	ff 75 0c             	pushl  0xc(%ebp)
  801071:	50                   	push   %eax
  801072:	8b 45 08             	mov    0x8(%ebp),%eax
  801075:	ff d0                	call   *%eax
  801077:	83 c4 10             	add    $0x10,%esp
			break;
  80107a:	e9 9b 02 00 00       	jmp    80131a <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80107f:	8b 45 14             	mov    0x14(%ebp),%eax
  801082:	83 c0 04             	add    $0x4,%eax
  801085:	89 45 14             	mov    %eax,0x14(%ebp)
  801088:	8b 45 14             	mov    0x14(%ebp),%eax
  80108b:	83 e8 04             	sub    $0x4,%eax
  80108e:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801090:	85 db                	test   %ebx,%ebx
  801092:	79 02                	jns    801096 <vprintfmt+0x14a>
				err = -err;
  801094:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801096:	83 fb 64             	cmp    $0x64,%ebx
  801099:	7f 0b                	jg     8010a6 <vprintfmt+0x15a>
  80109b:	8b 34 9d c0 3a 80 00 	mov    0x803ac0(,%ebx,4),%esi
  8010a2:	85 f6                	test   %esi,%esi
  8010a4:	75 19                	jne    8010bf <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010a6:	53                   	push   %ebx
  8010a7:	68 65 3c 80 00       	push   $0x803c65
  8010ac:	ff 75 0c             	pushl  0xc(%ebp)
  8010af:	ff 75 08             	pushl  0x8(%ebp)
  8010b2:	e8 70 02 00 00       	call   801327 <printfmt>
  8010b7:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8010ba:	e9 5b 02 00 00       	jmp    80131a <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8010bf:	56                   	push   %esi
  8010c0:	68 6e 3c 80 00       	push   $0x803c6e
  8010c5:	ff 75 0c             	pushl  0xc(%ebp)
  8010c8:	ff 75 08             	pushl  0x8(%ebp)
  8010cb:	e8 57 02 00 00       	call   801327 <printfmt>
  8010d0:	83 c4 10             	add    $0x10,%esp
			break;
  8010d3:	e9 42 02 00 00       	jmp    80131a <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8010d8:	8b 45 14             	mov    0x14(%ebp),%eax
  8010db:	83 c0 04             	add    $0x4,%eax
  8010de:	89 45 14             	mov    %eax,0x14(%ebp)
  8010e1:	8b 45 14             	mov    0x14(%ebp),%eax
  8010e4:	83 e8 04             	sub    $0x4,%eax
  8010e7:	8b 30                	mov    (%eax),%esi
  8010e9:	85 f6                	test   %esi,%esi
  8010eb:	75 05                	jne    8010f2 <vprintfmt+0x1a6>
				p = "(null)";
  8010ed:	be 71 3c 80 00       	mov    $0x803c71,%esi
			if (width > 0 && padc != '-')
  8010f2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f6:	7e 6d                	jle    801165 <vprintfmt+0x219>
  8010f8:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8010fc:	74 67                	je     801165 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8010fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801101:	83 ec 08             	sub    $0x8,%esp
  801104:	50                   	push   %eax
  801105:	56                   	push   %esi
  801106:	e8 26 05 00 00       	call   801631 <strnlen>
  80110b:	83 c4 10             	add    $0x10,%esp
  80110e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801111:	eb 16                	jmp    801129 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801113:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801117:	83 ec 08             	sub    $0x8,%esp
  80111a:	ff 75 0c             	pushl  0xc(%ebp)
  80111d:	50                   	push   %eax
  80111e:	8b 45 08             	mov    0x8(%ebp),%eax
  801121:	ff d0                	call   *%eax
  801123:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801126:	ff 4d e4             	decl   -0x1c(%ebp)
  801129:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80112d:	7f e4                	jg     801113 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80112f:	eb 34                	jmp    801165 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801131:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801135:	74 1c                	je     801153 <vprintfmt+0x207>
  801137:	83 fb 1f             	cmp    $0x1f,%ebx
  80113a:	7e 05                	jle    801141 <vprintfmt+0x1f5>
  80113c:	83 fb 7e             	cmp    $0x7e,%ebx
  80113f:	7e 12                	jle    801153 <vprintfmt+0x207>
					putch('?', putdat);
  801141:	83 ec 08             	sub    $0x8,%esp
  801144:	ff 75 0c             	pushl  0xc(%ebp)
  801147:	6a 3f                	push   $0x3f
  801149:	8b 45 08             	mov    0x8(%ebp),%eax
  80114c:	ff d0                	call   *%eax
  80114e:	83 c4 10             	add    $0x10,%esp
  801151:	eb 0f                	jmp    801162 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801153:	83 ec 08             	sub    $0x8,%esp
  801156:	ff 75 0c             	pushl  0xc(%ebp)
  801159:	53                   	push   %ebx
  80115a:	8b 45 08             	mov    0x8(%ebp),%eax
  80115d:	ff d0                	call   *%eax
  80115f:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801162:	ff 4d e4             	decl   -0x1c(%ebp)
  801165:	89 f0                	mov    %esi,%eax
  801167:	8d 70 01             	lea    0x1(%eax),%esi
  80116a:	8a 00                	mov    (%eax),%al
  80116c:	0f be d8             	movsbl %al,%ebx
  80116f:	85 db                	test   %ebx,%ebx
  801171:	74 24                	je     801197 <vprintfmt+0x24b>
  801173:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801177:	78 b8                	js     801131 <vprintfmt+0x1e5>
  801179:	ff 4d e0             	decl   -0x20(%ebp)
  80117c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801180:	79 af                	jns    801131 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801182:	eb 13                	jmp    801197 <vprintfmt+0x24b>
				putch(' ', putdat);
  801184:	83 ec 08             	sub    $0x8,%esp
  801187:	ff 75 0c             	pushl  0xc(%ebp)
  80118a:	6a 20                	push   $0x20
  80118c:	8b 45 08             	mov    0x8(%ebp),%eax
  80118f:	ff d0                	call   *%eax
  801191:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801194:	ff 4d e4             	decl   -0x1c(%ebp)
  801197:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80119b:	7f e7                	jg     801184 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80119d:	e9 78 01 00 00       	jmp    80131a <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011a2:	83 ec 08             	sub    $0x8,%esp
  8011a5:	ff 75 e8             	pushl  -0x18(%ebp)
  8011a8:	8d 45 14             	lea    0x14(%ebp),%eax
  8011ab:	50                   	push   %eax
  8011ac:	e8 3c fd ff ff       	call   800eed <getint>
  8011b1:	83 c4 10             	add    $0x10,%esp
  8011b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011b7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8011ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011c0:	85 d2                	test   %edx,%edx
  8011c2:	79 23                	jns    8011e7 <vprintfmt+0x29b>
				putch('-', putdat);
  8011c4:	83 ec 08             	sub    $0x8,%esp
  8011c7:	ff 75 0c             	pushl  0xc(%ebp)
  8011ca:	6a 2d                	push   $0x2d
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	ff d0                	call   *%eax
  8011d1:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8011d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011d7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011da:	f7 d8                	neg    %eax
  8011dc:	83 d2 00             	adc    $0x0,%edx
  8011df:	f7 da                	neg    %edx
  8011e1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011e4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8011e7:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011ee:	e9 bc 00 00 00       	jmp    8012af <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8011f3:	83 ec 08             	sub    $0x8,%esp
  8011f6:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f9:	8d 45 14             	lea    0x14(%ebp),%eax
  8011fc:	50                   	push   %eax
  8011fd:	e8 84 fc ff ff       	call   800e86 <getuint>
  801202:	83 c4 10             	add    $0x10,%esp
  801205:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801208:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80120b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801212:	e9 98 00 00 00       	jmp    8012af <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801217:	83 ec 08             	sub    $0x8,%esp
  80121a:	ff 75 0c             	pushl  0xc(%ebp)
  80121d:	6a 58                	push   $0x58
  80121f:	8b 45 08             	mov    0x8(%ebp),%eax
  801222:	ff d0                	call   *%eax
  801224:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801227:	83 ec 08             	sub    $0x8,%esp
  80122a:	ff 75 0c             	pushl  0xc(%ebp)
  80122d:	6a 58                	push   $0x58
  80122f:	8b 45 08             	mov    0x8(%ebp),%eax
  801232:	ff d0                	call   *%eax
  801234:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801237:	83 ec 08             	sub    $0x8,%esp
  80123a:	ff 75 0c             	pushl  0xc(%ebp)
  80123d:	6a 58                	push   $0x58
  80123f:	8b 45 08             	mov    0x8(%ebp),%eax
  801242:	ff d0                	call   *%eax
  801244:	83 c4 10             	add    $0x10,%esp
			break;
  801247:	e9 ce 00 00 00       	jmp    80131a <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80124c:	83 ec 08             	sub    $0x8,%esp
  80124f:	ff 75 0c             	pushl  0xc(%ebp)
  801252:	6a 30                	push   $0x30
  801254:	8b 45 08             	mov    0x8(%ebp),%eax
  801257:	ff d0                	call   *%eax
  801259:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80125c:	83 ec 08             	sub    $0x8,%esp
  80125f:	ff 75 0c             	pushl  0xc(%ebp)
  801262:	6a 78                	push   $0x78
  801264:	8b 45 08             	mov    0x8(%ebp),%eax
  801267:	ff d0                	call   *%eax
  801269:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80126c:	8b 45 14             	mov    0x14(%ebp),%eax
  80126f:	83 c0 04             	add    $0x4,%eax
  801272:	89 45 14             	mov    %eax,0x14(%ebp)
  801275:	8b 45 14             	mov    0x14(%ebp),%eax
  801278:	83 e8 04             	sub    $0x4,%eax
  80127b:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80127d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801280:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801287:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80128e:	eb 1f                	jmp    8012af <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801290:	83 ec 08             	sub    $0x8,%esp
  801293:	ff 75 e8             	pushl  -0x18(%ebp)
  801296:	8d 45 14             	lea    0x14(%ebp),%eax
  801299:	50                   	push   %eax
  80129a:	e8 e7 fb ff ff       	call   800e86 <getuint>
  80129f:	83 c4 10             	add    $0x10,%esp
  8012a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012a5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012a8:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012af:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8012b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8012b6:	83 ec 04             	sub    $0x4,%esp
  8012b9:	52                   	push   %edx
  8012ba:	ff 75 e4             	pushl  -0x1c(%ebp)
  8012bd:	50                   	push   %eax
  8012be:	ff 75 f4             	pushl  -0xc(%ebp)
  8012c1:	ff 75 f0             	pushl  -0x10(%ebp)
  8012c4:	ff 75 0c             	pushl  0xc(%ebp)
  8012c7:	ff 75 08             	pushl  0x8(%ebp)
  8012ca:	e8 00 fb ff ff       	call   800dcf <printnum>
  8012cf:	83 c4 20             	add    $0x20,%esp
			break;
  8012d2:	eb 46                	jmp    80131a <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8012d4:	83 ec 08             	sub    $0x8,%esp
  8012d7:	ff 75 0c             	pushl  0xc(%ebp)
  8012da:	53                   	push   %ebx
  8012db:	8b 45 08             	mov    0x8(%ebp),%eax
  8012de:	ff d0                	call   *%eax
  8012e0:	83 c4 10             	add    $0x10,%esp
			break;
  8012e3:	eb 35                	jmp    80131a <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8012e5:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8012ec:	eb 2c                	jmp    80131a <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8012ee:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8012f5:	eb 23                	jmp    80131a <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8012f7:	83 ec 08             	sub    $0x8,%esp
  8012fa:	ff 75 0c             	pushl  0xc(%ebp)
  8012fd:	6a 25                	push   $0x25
  8012ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801302:	ff d0                	call   *%eax
  801304:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801307:	ff 4d 10             	decl   0x10(%ebp)
  80130a:	eb 03                	jmp    80130f <vprintfmt+0x3c3>
  80130c:	ff 4d 10             	decl   0x10(%ebp)
  80130f:	8b 45 10             	mov    0x10(%ebp),%eax
  801312:	48                   	dec    %eax
  801313:	8a 00                	mov    (%eax),%al
  801315:	3c 25                	cmp    $0x25,%al
  801317:	75 f3                	jne    80130c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801319:	90                   	nop
		}
	}
  80131a:	e9 35 fc ff ff       	jmp    800f54 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80131f:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801320:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801323:	5b                   	pop    %ebx
  801324:	5e                   	pop    %esi
  801325:	5d                   	pop    %ebp
  801326:	c3                   	ret    

00801327 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801327:	55                   	push   %ebp
  801328:	89 e5                	mov    %esp,%ebp
  80132a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80132d:	8d 45 10             	lea    0x10(%ebp),%eax
  801330:	83 c0 04             	add    $0x4,%eax
  801333:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801336:	8b 45 10             	mov    0x10(%ebp),%eax
  801339:	ff 75 f4             	pushl  -0xc(%ebp)
  80133c:	50                   	push   %eax
  80133d:	ff 75 0c             	pushl  0xc(%ebp)
  801340:	ff 75 08             	pushl  0x8(%ebp)
  801343:	e8 04 fc ff ff       	call   800f4c <vprintfmt>
  801348:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80134b:	90                   	nop
  80134c:	c9                   	leave  
  80134d:	c3                   	ret    

0080134e <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80134e:	55                   	push   %ebp
  80134f:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801351:	8b 45 0c             	mov    0xc(%ebp),%eax
  801354:	8b 40 08             	mov    0x8(%eax),%eax
  801357:	8d 50 01             	lea    0x1(%eax),%edx
  80135a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80135d:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801360:	8b 45 0c             	mov    0xc(%ebp),%eax
  801363:	8b 10                	mov    (%eax),%edx
  801365:	8b 45 0c             	mov    0xc(%ebp),%eax
  801368:	8b 40 04             	mov    0x4(%eax),%eax
  80136b:	39 c2                	cmp    %eax,%edx
  80136d:	73 12                	jae    801381 <sprintputch+0x33>
		*b->buf++ = ch;
  80136f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801372:	8b 00                	mov    (%eax),%eax
  801374:	8d 48 01             	lea    0x1(%eax),%ecx
  801377:	8b 55 0c             	mov    0xc(%ebp),%edx
  80137a:	89 0a                	mov    %ecx,(%edx)
  80137c:	8b 55 08             	mov    0x8(%ebp),%edx
  80137f:	88 10                	mov    %dl,(%eax)
}
  801381:	90                   	nop
  801382:	5d                   	pop    %ebp
  801383:	c3                   	ret    

00801384 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801384:	55                   	push   %ebp
  801385:	89 e5                	mov    %esp,%ebp
  801387:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80138a:	8b 45 08             	mov    0x8(%ebp),%eax
  80138d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801390:	8b 45 0c             	mov    0xc(%ebp),%eax
  801393:	8d 50 ff             	lea    -0x1(%eax),%edx
  801396:	8b 45 08             	mov    0x8(%ebp),%eax
  801399:	01 d0                	add    %edx,%eax
  80139b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80139e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013a5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013a9:	74 06                	je     8013b1 <vsnprintf+0x2d>
  8013ab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013af:	7f 07                	jg     8013b8 <vsnprintf+0x34>
		return -E_INVAL;
  8013b1:	b8 03 00 00 00       	mov    $0x3,%eax
  8013b6:	eb 20                	jmp    8013d8 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8013b8:	ff 75 14             	pushl  0x14(%ebp)
  8013bb:	ff 75 10             	pushl  0x10(%ebp)
  8013be:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8013c1:	50                   	push   %eax
  8013c2:	68 4e 13 80 00       	push   $0x80134e
  8013c7:	e8 80 fb ff ff       	call   800f4c <vprintfmt>
  8013cc:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8013cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8013d2:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8013d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8013d8:	c9                   	leave  
  8013d9:	c3                   	ret    

008013da <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8013da:	55                   	push   %ebp
  8013db:	89 e5                	mov    %esp,%ebp
  8013dd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8013e0:	8d 45 10             	lea    0x10(%ebp),%eax
  8013e3:	83 c0 04             	add    $0x4,%eax
  8013e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8013e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ec:	ff 75 f4             	pushl  -0xc(%ebp)
  8013ef:	50                   	push   %eax
  8013f0:	ff 75 0c             	pushl  0xc(%ebp)
  8013f3:	ff 75 08             	pushl  0x8(%ebp)
  8013f6:	e8 89 ff ff ff       	call   801384 <vsnprintf>
  8013fb:	83 c4 10             	add    $0x10,%esp
  8013fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801401:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801404:	c9                   	leave  
  801405:	c3                   	ret    

00801406 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801406:	55                   	push   %ebp
  801407:	89 e5                	mov    %esp,%ebp
  801409:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80140c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801410:	74 13                	je     801425 <readline+0x1f>
		cprintf("%s", prompt);
  801412:	83 ec 08             	sub    $0x8,%esp
  801415:	ff 75 08             	pushl  0x8(%ebp)
  801418:	68 e8 3d 80 00       	push   $0x803de8
  80141d:	e8 0b f9 ff ff       	call   800d2d <cprintf>
  801422:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801425:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80142c:	83 ec 0c             	sub    $0xc,%esp
  80142f:	6a 00                	push   $0x0
  801431:	e8 a3 f3 ff ff       	call   8007d9 <iscons>
  801436:	83 c4 10             	add    $0x10,%esp
  801439:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80143c:	e8 7f f3 ff ff       	call   8007c0 <getchar>
  801441:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801444:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801448:	79 22                	jns    80146c <readline+0x66>
			if (c != -E_EOF)
  80144a:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80144e:	0f 84 ad 00 00 00    	je     801501 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801454:	83 ec 08             	sub    $0x8,%esp
  801457:	ff 75 ec             	pushl  -0x14(%ebp)
  80145a:	68 eb 3d 80 00       	push   $0x803deb
  80145f:	e8 c9 f8 ff ff       	call   800d2d <cprintf>
  801464:	83 c4 10             	add    $0x10,%esp
			break;
  801467:	e9 95 00 00 00       	jmp    801501 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80146c:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801470:	7e 34                	jle    8014a6 <readline+0xa0>
  801472:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  801479:	7f 2b                	jg     8014a6 <readline+0xa0>
			if (echoing)
  80147b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80147f:	74 0e                	je     80148f <readline+0x89>
				cputchar(c);
  801481:	83 ec 0c             	sub    $0xc,%esp
  801484:	ff 75 ec             	pushl  -0x14(%ebp)
  801487:	e8 15 f3 ff ff       	call   8007a1 <cputchar>
  80148c:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  80148f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801492:	8d 50 01             	lea    0x1(%eax),%edx
  801495:	89 55 f4             	mov    %edx,-0xc(%ebp)
  801498:	89 c2                	mov    %eax,%edx
  80149a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149d:	01 d0                	add    %edx,%eax
  80149f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014a2:	88 10                	mov    %dl,(%eax)
  8014a4:	eb 56                	jmp    8014fc <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8014a6:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8014aa:	75 1f                	jne    8014cb <readline+0xc5>
  8014ac:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8014b0:	7e 19                	jle    8014cb <readline+0xc5>
			if (echoing)
  8014b2:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014b6:	74 0e                	je     8014c6 <readline+0xc0>
				cputchar(c);
  8014b8:	83 ec 0c             	sub    $0xc,%esp
  8014bb:	ff 75 ec             	pushl  -0x14(%ebp)
  8014be:	e8 de f2 ff ff       	call   8007a1 <cputchar>
  8014c3:	83 c4 10             	add    $0x10,%esp

			i--;
  8014c6:	ff 4d f4             	decl   -0xc(%ebp)
  8014c9:	eb 31                	jmp    8014fc <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8014cb:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8014cf:	74 0a                	je     8014db <readline+0xd5>
  8014d1:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8014d5:	0f 85 61 ff ff ff    	jne    80143c <readline+0x36>
			if (echoing)
  8014db:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014df:	74 0e                	je     8014ef <readline+0xe9>
				cputchar(c);
  8014e1:	83 ec 0c             	sub    $0xc,%esp
  8014e4:	ff 75 ec             	pushl  -0x14(%ebp)
  8014e7:	e8 b5 f2 ff ff       	call   8007a1 <cputchar>
  8014ec:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  8014ef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f5:	01 d0                	add    %edx,%eax
  8014f7:	c6 00 00             	movb   $0x0,(%eax)
			break;
  8014fa:	eb 06                	jmp    801502 <readline+0xfc>
		}
	}
  8014fc:	e9 3b ff ff ff       	jmp    80143c <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801501:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801502:	90                   	nop
  801503:	c9                   	leave  
  801504:	c3                   	ret    

00801505 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801505:	55                   	push   %ebp
  801506:	89 e5                	mov    %esp,%ebp
  801508:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80150b:	e8 02 11 00 00       	call   802612 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801510:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801514:	74 13                	je     801529 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801516:	83 ec 08             	sub    $0x8,%esp
  801519:	ff 75 08             	pushl  0x8(%ebp)
  80151c:	68 e8 3d 80 00       	push   $0x803de8
  801521:	e8 07 f8 ff ff       	call   800d2d <cprintf>
  801526:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801529:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801530:	83 ec 0c             	sub    $0xc,%esp
  801533:	6a 00                	push   $0x0
  801535:	e8 9f f2 ff ff       	call   8007d9 <iscons>
  80153a:	83 c4 10             	add    $0x10,%esp
  80153d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801540:	e8 7b f2 ff ff       	call   8007c0 <getchar>
  801545:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801548:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80154c:	79 22                	jns    801570 <atomic_readline+0x6b>
				if (c != -E_EOF)
  80154e:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801552:	0f 84 ad 00 00 00    	je     801605 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801558:	83 ec 08             	sub    $0x8,%esp
  80155b:	ff 75 ec             	pushl  -0x14(%ebp)
  80155e:	68 eb 3d 80 00       	push   $0x803deb
  801563:	e8 c5 f7 ff ff       	call   800d2d <cprintf>
  801568:	83 c4 10             	add    $0x10,%esp
				break;
  80156b:	e9 95 00 00 00       	jmp    801605 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801570:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801574:	7e 34                	jle    8015aa <atomic_readline+0xa5>
  801576:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80157d:	7f 2b                	jg     8015aa <atomic_readline+0xa5>
				if (echoing)
  80157f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801583:	74 0e                	je     801593 <atomic_readline+0x8e>
					cputchar(c);
  801585:	83 ec 0c             	sub    $0xc,%esp
  801588:	ff 75 ec             	pushl  -0x14(%ebp)
  80158b:	e8 11 f2 ff ff       	call   8007a1 <cputchar>
  801590:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  801593:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801596:	8d 50 01             	lea    0x1(%eax),%edx
  801599:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80159c:	89 c2                	mov    %eax,%edx
  80159e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a1:	01 d0                	add    %edx,%eax
  8015a3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8015a6:	88 10                	mov    %dl,(%eax)
  8015a8:	eb 56                	jmp    801600 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8015aa:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8015ae:	75 1f                	jne    8015cf <atomic_readline+0xca>
  8015b0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015b4:	7e 19                	jle    8015cf <atomic_readline+0xca>
				if (echoing)
  8015b6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015ba:	74 0e                	je     8015ca <atomic_readline+0xc5>
					cputchar(c);
  8015bc:	83 ec 0c             	sub    $0xc,%esp
  8015bf:	ff 75 ec             	pushl  -0x14(%ebp)
  8015c2:	e8 da f1 ff ff       	call   8007a1 <cputchar>
  8015c7:	83 c4 10             	add    $0x10,%esp
				i--;
  8015ca:	ff 4d f4             	decl   -0xc(%ebp)
  8015cd:	eb 31                	jmp    801600 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8015cf:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8015d3:	74 0a                	je     8015df <atomic_readline+0xda>
  8015d5:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8015d9:	0f 85 61 ff ff ff    	jne    801540 <atomic_readline+0x3b>
				if (echoing)
  8015df:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015e3:	74 0e                	je     8015f3 <atomic_readline+0xee>
					cputchar(c);
  8015e5:	83 ec 0c             	sub    $0xc,%esp
  8015e8:	ff 75 ec             	pushl  -0x14(%ebp)
  8015eb:	e8 b1 f1 ff ff       	call   8007a1 <cputchar>
  8015f0:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  8015f3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f9:	01 d0                	add    %edx,%eax
  8015fb:	c6 00 00             	movb   $0x0,(%eax)
				break;
  8015fe:	eb 06                	jmp    801606 <atomic_readline+0x101>
			}
		}
  801600:	e9 3b ff ff ff       	jmp    801540 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801605:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801606:	e8 21 10 00 00       	call   80262c <sys_unlock_cons>
}
  80160b:	90                   	nop
  80160c:	c9                   	leave  
  80160d:	c3                   	ret    

0080160e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80160e:	55                   	push   %ebp
  80160f:	89 e5                	mov    %esp,%ebp
  801611:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801614:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80161b:	eb 06                	jmp    801623 <strlen+0x15>
		n++;
  80161d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801620:	ff 45 08             	incl   0x8(%ebp)
  801623:	8b 45 08             	mov    0x8(%ebp),%eax
  801626:	8a 00                	mov    (%eax),%al
  801628:	84 c0                	test   %al,%al
  80162a:	75 f1                	jne    80161d <strlen+0xf>
		n++;
	return n;
  80162c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80162f:	c9                   	leave  
  801630:	c3                   	ret    

00801631 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801631:	55                   	push   %ebp
  801632:	89 e5                	mov    %esp,%ebp
  801634:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801637:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80163e:	eb 09                	jmp    801649 <strnlen+0x18>
		n++;
  801640:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801643:	ff 45 08             	incl   0x8(%ebp)
  801646:	ff 4d 0c             	decl   0xc(%ebp)
  801649:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80164d:	74 09                	je     801658 <strnlen+0x27>
  80164f:	8b 45 08             	mov    0x8(%ebp),%eax
  801652:	8a 00                	mov    (%eax),%al
  801654:	84 c0                	test   %al,%al
  801656:	75 e8                	jne    801640 <strnlen+0xf>
		n++;
	return n;
  801658:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
  801660:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801663:	8b 45 08             	mov    0x8(%ebp),%eax
  801666:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801669:	90                   	nop
  80166a:	8b 45 08             	mov    0x8(%ebp),%eax
  80166d:	8d 50 01             	lea    0x1(%eax),%edx
  801670:	89 55 08             	mov    %edx,0x8(%ebp)
  801673:	8b 55 0c             	mov    0xc(%ebp),%edx
  801676:	8d 4a 01             	lea    0x1(%edx),%ecx
  801679:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80167c:	8a 12                	mov    (%edx),%dl
  80167e:	88 10                	mov    %dl,(%eax)
  801680:	8a 00                	mov    (%eax),%al
  801682:	84 c0                	test   %al,%al
  801684:	75 e4                	jne    80166a <strcpy+0xd>
		/* do nothing */;
	return ret;
  801686:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801689:	c9                   	leave  
  80168a:	c3                   	ret    

0080168b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80168b:	55                   	push   %ebp
  80168c:	89 e5                	mov    %esp,%ebp
  80168e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801691:	8b 45 08             	mov    0x8(%ebp),%eax
  801694:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801697:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80169e:	eb 1f                	jmp    8016bf <strncpy+0x34>
		*dst++ = *src;
  8016a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a3:	8d 50 01             	lea    0x1(%eax),%edx
  8016a6:	89 55 08             	mov    %edx,0x8(%ebp)
  8016a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ac:	8a 12                	mov    (%edx),%dl
  8016ae:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8016b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b3:	8a 00                	mov    (%eax),%al
  8016b5:	84 c0                	test   %al,%al
  8016b7:	74 03                	je     8016bc <strncpy+0x31>
			src++;
  8016b9:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8016bc:	ff 45 fc             	incl   -0x4(%ebp)
  8016bf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c2:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016c5:	72 d9                	jb     8016a0 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016ca:	c9                   	leave  
  8016cb:	c3                   	ret    

008016cc <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8016cc:	55                   	push   %ebp
  8016cd:	89 e5                	mov    %esp,%ebp
  8016cf:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8016d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8016d8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016dc:	74 30                	je     80170e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8016de:	eb 16                	jmp    8016f6 <strlcpy+0x2a>
			*dst++ = *src++;
  8016e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e3:	8d 50 01             	lea    0x1(%eax),%edx
  8016e6:	89 55 08             	mov    %edx,0x8(%ebp)
  8016e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ec:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ef:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016f2:	8a 12                	mov    (%edx),%dl
  8016f4:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8016f6:	ff 4d 10             	decl   0x10(%ebp)
  8016f9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016fd:	74 09                	je     801708 <strlcpy+0x3c>
  8016ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801702:	8a 00                	mov    (%eax),%al
  801704:	84 c0                	test   %al,%al
  801706:	75 d8                	jne    8016e0 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801708:	8b 45 08             	mov    0x8(%ebp),%eax
  80170b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80170e:	8b 55 08             	mov    0x8(%ebp),%edx
  801711:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801714:	29 c2                	sub    %eax,%edx
  801716:	89 d0                	mov    %edx,%eax
}
  801718:	c9                   	leave  
  801719:	c3                   	ret    

0080171a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80171a:	55                   	push   %ebp
  80171b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80171d:	eb 06                	jmp    801725 <strcmp+0xb>
		p++, q++;
  80171f:	ff 45 08             	incl   0x8(%ebp)
  801722:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801725:	8b 45 08             	mov    0x8(%ebp),%eax
  801728:	8a 00                	mov    (%eax),%al
  80172a:	84 c0                	test   %al,%al
  80172c:	74 0e                	je     80173c <strcmp+0x22>
  80172e:	8b 45 08             	mov    0x8(%ebp),%eax
  801731:	8a 10                	mov    (%eax),%dl
  801733:	8b 45 0c             	mov    0xc(%ebp),%eax
  801736:	8a 00                	mov    (%eax),%al
  801738:	38 c2                	cmp    %al,%dl
  80173a:	74 e3                	je     80171f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80173c:	8b 45 08             	mov    0x8(%ebp),%eax
  80173f:	8a 00                	mov    (%eax),%al
  801741:	0f b6 d0             	movzbl %al,%edx
  801744:	8b 45 0c             	mov    0xc(%ebp),%eax
  801747:	8a 00                	mov    (%eax),%al
  801749:	0f b6 c0             	movzbl %al,%eax
  80174c:	29 c2                	sub    %eax,%edx
  80174e:	89 d0                	mov    %edx,%eax
}
  801750:	5d                   	pop    %ebp
  801751:	c3                   	ret    

00801752 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801752:	55                   	push   %ebp
  801753:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801755:	eb 09                	jmp    801760 <strncmp+0xe>
		n--, p++, q++;
  801757:	ff 4d 10             	decl   0x10(%ebp)
  80175a:	ff 45 08             	incl   0x8(%ebp)
  80175d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801760:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801764:	74 17                	je     80177d <strncmp+0x2b>
  801766:	8b 45 08             	mov    0x8(%ebp),%eax
  801769:	8a 00                	mov    (%eax),%al
  80176b:	84 c0                	test   %al,%al
  80176d:	74 0e                	je     80177d <strncmp+0x2b>
  80176f:	8b 45 08             	mov    0x8(%ebp),%eax
  801772:	8a 10                	mov    (%eax),%dl
  801774:	8b 45 0c             	mov    0xc(%ebp),%eax
  801777:	8a 00                	mov    (%eax),%al
  801779:	38 c2                	cmp    %al,%dl
  80177b:	74 da                	je     801757 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80177d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801781:	75 07                	jne    80178a <strncmp+0x38>
		return 0;
  801783:	b8 00 00 00 00       	mov    $0x0,%eax
  801788:	eb 14                	jmp    80179e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80178a:	8b 45 08             	mov    0x8(%ebp),%eax
  80178d:	8a 00                	mov    (%eax),%al
  80178f:	0f b6 d0             	movzbl %al,%edx
  801792:	8b 45 0c             	mov    0xc(%ebp),%eax
  801795:	8a 00                	mov    (%eax),%al
  801797:	0f b6 c0             	movzbl %al,%eax
  80179a:	29 c2                	sub    %eax,%edx
  80179c:	89 d0                	mov    %edx,%eax
}
  80179e:	5d                   	pop    %ebp
  80179f:	c3                   	ret    

008017a0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017a0:	55                   	push   %ebp
  8017a1:	89 e5                	mov    %esp,%ebp
  8017a3:	83 ec 04             	sub    $0x4,%esp
  8017a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017ac:	eb 12                	jmp    8017c0 <strchr+0x20>
		if (*s == c)
  8017ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b1:	8a 00                	mov    (%eax),%al
  8017b3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017b6:	75 05                	jne    8017bd <strchr+0x1d>
			return (char *) s;
  8017b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bb:	eb 11                	jmp    8017ce <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8017bd:	ff 45 08             	incl   0x8(%ebp)
  8017c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c3:	8a 00                	mov    (%eax),%al
  8017c5:	84 c0                	test   %al,%al
  8017c7:	75 e5                	jne    8017ae <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017c9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017ce:	c9                   	leave  
  8017cf:	c3                   	ret    

008017d0 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8017d0:	55                   	push   %ebp
  8017d1:	89 e5                	mov    %esp,%ebp
  8017d3:	83 ec 04             	sub    $0x4,%esp
  8017d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017dc:	eb 0d                	jmp    8017eb <strfind+0x1b>
		if (*s == c)
  8017de:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e1:	8a 00                	mov    (%eax),%al
  8017e3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017e6:	74 0e                	je     8017f6 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8017e8:	ff 45 08             	incl   0x8(%ebp)
  8017eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ee:	8a 00                	mov    (%eax),%al
  8017f0:	84 c0                	test   %al,%al
  8017f2:	75 ea                	jne    8017de <strfind+0xe>
  8017f4:	eb 01                	jmp    8017f7 <strfind+0x27>
		if (*s == c)
			break;
  8017f6:	90                   	nop
	return (char *) s;
  8017f7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017fa:	c9                   	leave  
  8017fb:	c3                   	ret    

008017fc <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8017fc:	55                   	push   %ebp
  8017fd:	89 e5                	mov    %esp,%ebp
  8017ff:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801802:	8b 45 08             	mov    0x8(%ebp),%eax
  801805:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801808:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80180c:	76 63                	jbe    801871 <memset+0x75>
		uint64 data_block = c;
  80180e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801811:	99                   	cltd   
  801812:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801815:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801818:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80181b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80181e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801822:	c1 e0 08             	shl    $0x8,%eax
  801825:	09 45 f0             	or     %eax,-0x10(%ebp)
  801828:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80182b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80182e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801831:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801835:	c1 e0 10             	shl    $0x10,%eax
  801838:	09 45 f0             	or     %eax,-0x10(%ebp)
  80183b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80183e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801841:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801844:	89 c2                	mov    %eax,%edx
  801846:	b8 00 00 00 00       	mov    $0x0,%eax
  80184b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80184e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801851:	eb 18                	jmp    80186b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801853:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801856:	8d 41 08             	lea    0x8(%ecx),%eax
  801859:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80185c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80185f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801862:	89 01                	mov    %eax,(%ecx)
  801864:	89 51 04             	mov    %edx,0x4(%ecx)
  801867:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80186b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80186f:	77 e2                	ja     801853 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801871:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801875:	74 23                	je     80189a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801877:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80187a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80187d:	eb 0e                	jmp    80188d <memset+0x91>
			*p8++ = (uint8)c;
  80187f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801882:	8d 50 01             	lea    0x1(%eax),%edx
  801885:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801888:	8b 55 0c             	mov    0xc(%ebp),%edx
  80188b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80188d:	8b 45 10             	mov    0x10(%ebp),%eax
  801890:	8d 50 ff             	lea    -0x1(%eax),%edx
  801893:	89 55 10             	mov    %edx,0x10(%ebp)
  801896:	85 c0                	test   %eax,%eax
  801898:	75 e5                	jne    80187f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80189a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80189d:	c9                   	leave  
  80189e:	c3                   	ret    

0080189f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80189f:	55                   	push   %ebp
  8018a0:	89 e5                	mov    %esp,%ebp
  8018a2:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ae:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8018b1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018b5:	76 24                	jbe    8018db <memcpy+0x3c>
		while(n >= 8){
  8018b7:	eb 1c                	jmp    8018d5 <memcpy+0x36>
			*d64 = *s64;
  8018b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018bc:	8b 50 04             	mov    0x4(%eax),%edx
  8018bf:	8b 00                	mov    (%eax),%eax
  8018c1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018c4:	89 01                	mov    %eax,(%ecx)
  8018c6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018c9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8018cd:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8018d1:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8018d5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018d9:	77 de                	ja     8018b9 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8018db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018df:	74 31                	je     801912 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8018e1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8018e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8018ed:	eb 16                	jmp    801905 <memcpy+0x66>
			*d8++ = *s8++;
  8018ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f2:	8d 50 01             	lea    0x1(%eax),%edx
  8018f5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8018f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018fb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018fe:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801901:	8a 12                	mov    (%edx),%dl
  801903:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801905:	8b 45 10             	mov    0x10(%ebp),%eax
  801908:	8d 50 ff             	lea    -0x1(%eax),%edx
  80190b:	89 55 10             	mov    %edx,0x10(%ebp)
  80190e:	85 c0                	test   %eax,%eax
  801910:	75 dd                	jne    8018ef <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801912:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801915:	c9                   	leave  
  801916:	c3                   	ret    

00801917 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801917:	55                   	push   %ebp
  801918:	89 e5                	mov    %esp,%ebp
  80191a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80191d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801920:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801923:	8b 45 08             	mov    0x8(%ebp),%eax
  801926:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801929:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80192c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80192f:	73 50                	jae    801981 <memmove+0x6a>
  801931:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801934:	8b 45 10             	mov    0x10(%ebp),%eax
  801937:	01 d0                	add    %edx,%eax
  801939:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80193c:	76 43                	jbe    801981 <memmove+0x6a>
		s += n;
  80193e:	8b 45 10             	mov    0x10(%ebp),%eax
  801941:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801944:	8b 45 10             	mov    0x10(%ebp),%eax
  801947:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80194a:	eb 10                	jmp    80195c <memmove+0x45>
			*--d = *--s;
  80194c:	ff 4d f8             	decl   -0x8(%ebp)
  80194f:	ff 4d fc             	decl   -0x4(%ebp)
  801952:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801955:	8a 10                	mov    (%eax),%dl
  801957:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80195c:	8b 45 10             	mov    0x10(%ebp),%eax
  80195f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801962:	89 55 10             	mov    %edx,0x10(%ebp)
  801965:	85 c0                	test   %eax,%eax
  801967:	75 e3                	jne    80194c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801969:	eb 23                	jmp    80198e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80196b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80196e:	8d 50 01             	lea    0x1(%eax),%edx
  801971:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801974:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801977:	8d 4a 01             	lea    0x1(%edx),%ecx
  80197a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80197d:	8a 12                	mov    (%edx),%dl
  80197f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801981:	8b 45 10             	mov    0x10(%ebp),%eax
  801984:	8d 50 ff             	lea    -0x1(%eax),%edx
  801987:	89 55 10             	mov    %edx,0x10(%ebp)
  80198a:	85 c0                	test   %eax,%eax
  80198c:	75 dd                	jne    80196b <memmove+0x54>
			*d++ = *s++;

	return dst;
  80198e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801991:	c9                   	leave  
  801992:	c3                   	ret    

00801993 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801993:	55                   	push   %ebp
  801994:	89 e5                	mov    %esp,%ebp
  801996:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801999:	8b 45 08             	mov    0x8(%ebp),%eax
  80199c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80199f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a2:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019a5:	eb 2a                	jmp    8019d1 <memcmp+0x3e>
		if (*s1 != *s2)
  8019a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019aa:	8a 10                	mov    (%eax),%dl
  8019ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019af:	8a 00                	mov    (%eax),%al
  8019b1:	38 c2                	cmp    %al,%dl
  8019b3:	74 16                	je     8019cb <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8019b5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019b8:	8a 00                	mov    (%eax),%al
  8019ba:	0f b6 d0             	movzbl %al,%edx
  8019bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019c0:	8a 00                	mov    (%eax),%al
  8019c2:	0f b6 c0             	movzbl %al,%eax
  8019c5:	29 c2                	sub    %eax,%edx
  8019c7:	89 d0                	mov    %edx,%eax
  8019c9:	eb 18                	jmp    8019e3 <memcmp+0x50>
		s1++, s2++;
  8019cb:	ff 45 fc             	incl   -0x4(%ebp)
  8019ce:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8019d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019d7:	89 55 10             	mov    %edx,0x10(%ebp)
  8019da:	85 c0                	test   %eax,%eax
  8019dc:	75 c9                	jne    8019a7 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8019de:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8019e3:	c9                   	leave  
  8019e4:	c3                   	ret    

008019e5 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8019e5:	55                   	push   %ebp
  8019e6:	89 e5                	mov    %esp,%ebp
  8019e8:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8019eb:	8b 55 08             	mov    0x8(%ebp),%edx
  8019ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f1:	01 d0                	add    %edx,%eax
  8019f3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8019f6:	eb 15                	jmp    801a0d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8019f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fb:	8a 00                	mov    (%eax),%al
  8019fd:	0f b6 d0             	movzbl %al,%edx
  801a00:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a03:	0f b6 c0             	movzbl %al,%eax
  801a06:	39 c2                	cmp    %eax,%edx
  801a08:	74 0d                	je     801a17 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a0a:	ff 45 08             	incl   0x8(%ebp)
  801a0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a10:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a13:	72 e3                	jb     8019f8 <memfind+0x13>
  801a15:	eb 01                	jmp    801a18 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a17:	90                   	nop
	return (void *) s;
  801a18:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a1b:	c9                   	leave  
  801a1c:	c3                   	ret    

00801a1d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a1d:	55                   	push   %ebp
  801a1e:	89 e5                	mov    %esp,%ebp
  801a20:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a23:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a2a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a31:	eb 03                	jmp    801a36 <strtol+0x19>
		s++;
  801a33:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a36:	8b 45 08             	mov    0x8(%ebp),%eax
  801a39:	8a 00                	mov    (%eax),%al
  801a3b:	3c 20                	cmp    $0x20,%al
  801a3d:	74 f4                	je     801a33 <strtol+0x16>
  801a3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a42:	8a 00                	mov    (%eax),%al
  801a44:	3c 09                	cmp    $0x9,%al
  801a46:	74 eb                	je     801a33 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a48:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4b:	8a 00                	mov    (%eax),%al
  801a4d:	3c 2b                	cmp    $0x2b,%al
  801a4f:	75 05                	jne    801a56 <strtol+0x39>
		s++;
  801a51:	ff 45 08             	incl   0x8(%ebp)
  801a54:	eb 13                	jmp    801a69 <strtol+0x4c>
	else if (*s == '-')
  801a56:	8b 45 08             	mov    0x8(%ebp),%eax
  801a59:	8a 00                	mov    (%eax),%al
  801a5b:	3c 2d                	cmp    $0x2d,%al
  801a5d:	75 0a                	jne    801a69 <strtol+0x4c>
		s++, neg = 1;
  801a5f:	ff 45 08             	incl   0x8(%ebp)
  801a62:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a69:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a6d:	74 06                	je     801a75 <strtol+0x58>
  801a6f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801a73:	75 20                	jne    801a95 <strtol+0x78>
  801a75:	8b 45 08             	mov    0x8(%ebp),%eax
  801a78:	8a 00                	mov    (%eax),%al
  801a7a:	3c 30                	cmp    $0x30,%al
  801a7c:	75 17                	jne    801a95 <strtol+0x78>
  801a7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a81:	40                   	inc    %eax
  801a82:	8a 00                	mov    (%eax),%al
  801a84:	3c 78                	cmp    $0x78,%al
  801a86:	75 0d                	jne    801a95 <strtol+0x78>
		s += 2, base = 16;
  801a88:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801a8c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801a93:	eb 28                	jmp    801abd <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801a95:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a99:	75 15                	jne    801ab0 <strtol+0x93>
  801a9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9e:	8a 00                	mov    (%eax),%al
  801aa0:	3c 30                	cmp    $0x30,%al
  801aa2:	75 0c                	jne    801ab0 <strtol+0x93>
		s++, base = 8;
  801aa4:	ff 45 08             	incl   0x8(%ebp)
  801aa7:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801aae:	eb 0d                	jmp    801abd <strtol+0xa0>
	else if (base == 0)
  801ab0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ab4:	75 07                	jne    801abd <strtol+0xa0>
		base = 10;
  801ab6:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801abd:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac0:	8a 00                	mov    (%eax),%al
  801ac2:	3c 2f                	cmp    $0x2f,%al
  801ac4:	7e 19                	jle    801adf <strtol+0xc2>
  801ac6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac9:	8a 00                	mov    (%eax),%al
  801acb:	3c 39                	cmp    $0x39,%al
  801acd:	7f 10                	jg     801adf <strtol+0xc2>
			dig = *s - '0';
  801acf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad2:	8a 00                	mov    (%eax),%al
  801ad4:	0f be c0             	movsbl %al,%eax
  801ad7:	83 e8 30             	sub    $0x30,%eax
  801ada:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801add:	eb 42                	jmp    801b21 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801adf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae2:	8a 00                	mov    (%eax),%al
  801ae4:	3c 60                	cmp    $0x60,%al
  801ae6:	7e 19                	jle    801b01 <strtol+0xe4>
  801ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aeb:	8a 00                	mov    (%eax),%al
  801aed:	3c 7a                	cmp    $0x7a,%al
  801aef:	7f 10                	jg     801b01 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801af1:	8b 45 08             	mov    0x8(%ebp),%eax
  801af4:	8a 00                	mov    (%eax),%al
  801af6:	0f be c0             	movsbl %al,%eax
  801af9:	83 e8 57             	sub    $0x57,%eax
  801afc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801aff:	eb 20                	jmp    801b21 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b01:	8b 45 08             	mov    0x8(%ebp),%eax
  801b04:	8a 00                	mov    (%eax),%al
  801b06:	3c 40                	cmp    $0x40,%al
  801b08:	7e 39                	jle    801b43 <strtol+0x126>
  801b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0d:	8a 00                	mov    (%eax),%al
  801b0f:	3c 5a                	cmp    $0x5a,%al
  801b11:	7f 30                	jg     801b43 <strtol+0x126>
			dig = *s - 'A' + 10;
  801b13:	8b 45 08             	mov    0x8(%ebp),%eax
  801b16:	8a 00                	mov    (%eax),%al
  801b18:	0f be c0             	movsbl %al,%eax
  801b1b:	83 e8 37             	sub    $0x37,%eax
  801b1e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b21:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b24:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b27:	7d 19                	jge    801b42 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b29:	ff 45 08             	incl   0x8(%ebp)
  801b2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b2f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b33:	89 c2                	mov    %eax,%edx
  801b35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b38:	01 d0                	add    %edx,%eax
  801b3a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b3d:	e9 7b ff ff ff       	jmp    801abd <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b42:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b43:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b47:	74 08                	je     801b51 <strtol+0x134>
		*endptr = (char *) s;
  801b49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b4c:	8b 55 08             	mov    0x8(%ebp),%edx
  801b4f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b51:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b55:	74 07                	je     801b5e <strtol+0x141>
  801b57:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b5a:	f7 d8                	neg    %eax
  801b5c:	eb 03                	jmp    801b61 <strtol+0x144>
  801b5e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b61:	c9                   	leave  
  801b62:	c3                   	ret    

00801b63 <ltostr>:

void
ltostr(long value, char *str)
{
  801b63:	55                   	push   %ebp
  801b64:	89 e5                	mov    %esp,%ebp
  801b66:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b69:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801b70:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801b77:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b7b:	79 13                	jns    801b90 <ltostr+0x2d>
	{
		neg = 1;
  801b7d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801b84:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b87:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801b8a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801b8d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801b90:	8b 45 08             	mov    0x8(%ebp),%eax
  801b93:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801b98:	99                   	cltd   
  801b99:	f7 f9                	idiv   %ecx
  801b9b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801b9e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ba1:	8d 50 01             	lea    0x1(%eax),%edx
  801ba4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801ba7:	89 c2                	mov    %eax,%edx
  801ba9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bac:	01 d0                	add    %edx,%eax
  801bae:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bb1:	83 c2 30             	add    $0x30,%edx
  801bb4:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801bb6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801bb9:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801bbe:	f7 e9                	imul   %ecx
  801bc0:	c1 fa 02             	sar    $0x2,%edx
  801bc3:	89 c8                	mov    %ecx,%eax
  801bc5:	c1 f8 1f             	sar    $0x1f,%eax
  801bc8:	29 c2                	sub    %eax,%edx
  801bca:	89 d0                	mov    %edx,%eax
  801bcc:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801bcf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bd3:	75 bb                	jne    801b90 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801bd5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801bdc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bdf:	48                   	dec    %eax
  801be0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801be3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801be7:	74 3d                	je     801c26 <ltostr+0xc3>
		start = 1 ;
  801be9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801bf0:	eb 34                	jmp    801c26 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801bf2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf8:	01 d0                	add    %edx,%eax
  801bfa:	8a 00                	mov    (%eax),%al
  801bfc:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801bff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c02:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c05:	01 c2                	add    %eax,%edx
  801c07:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c0d:	01 c8                	add    %ecx,%eax
  801c0f:	8a 00                	mov    (%eax),%al
  801c11:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c13:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c19:	01 c2                	add    %eax,%edx
  801c1b:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c1e:	88 02                	mov    %al,(%edx)
		start++ ;
  801c20:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c23:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c29:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c2c:	7c c4                	jl     801bf2 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c2e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c31:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c34:	01 d0                	add    %edx,%eax
  801c36:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c39:	90                   	nop
  801c3a:	c9                   	leave  
  801c3b:	c3                   	ret    

00801c3c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c3c:	55                   	push   %ebp
  801c3d:	89 e5                	mov    %esp,%ebp
  801c3f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c42:	ff 75 08             	pushl  0x8(%ebp)
  801c45:	e8 c4 f9 ff ff       	call   80160e <strlen>
  801c4a:	83 c4 04             	add    $0x4,%esp
  801c4d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c50:	ff 75 0c             	pushl  0xc(%ebp)
  801c53:	e8 b6 f9 ff ff       	call   80160e <strlen>
  801c58:	83 c4 04             	add    $0x4,%esp
  801c5b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c5e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c65:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c6c:	eb 17                	jmp    801c85 <strcconcat+0x49>
		final[s] = str1[s] ;
  801c6e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c71:	8b 45 10             	mov    0x10(%ebp),%eax
  801c74:	01 c2                	add    %eax,%edx
  801c76:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c79:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7c:	01 c8                	add    %ecx,%eax
  801c7e:	8a 00                	mov    (%eax),%al
  801c80:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801c82:	ff 45 fc             	incl   -0x4(%ebp)
  801c85:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c88:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801c8b:	7c e1                	jl     801c6e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801c8d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801c94:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801c9b:	eb 1f                	jmp    801cbc <strcconcat+0x80>
		final[s++] = str2[i] ;
  801c9d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ca0:	8d 50 01             	lea    0x1(%eax),%edx
  801ca3:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ca6:	89 c2                	mov    %eax,%edx
  801ca8:	8b 45 10             	mov    0x10(%ebp),%eax
  801cab:	01 c2                	add    %eax,%edx
  801cad:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801cb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb3:	01 c8                	add    %ecx,%eax
  801cb5:	8a 00                	mov    (%eax),%al
  801cb7:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801cb9:	ff 45 f8             	incl   -0x8(%ebp)
  801cbc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801cbf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801cc2:	7c d9                	jl     801c9d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801cc4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cc7:	8b 45 10             	mov    0x10(%ebp),%eax
  801cca:	01 d0                	add    %edx,%eax
  801ccc:	c6 00 00             	movb   $0x0,(%eax)
}
  801ccf:	90                   	nop
  801cd0:	c9                   	leave  
  801cd1:	c3                   	ret    

00801cd2 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801cd2:	55                   	push   %ebp
  801cd3:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801cd5:	8b 45 14             	mov    0x14(%ebp),%eax
  801cd8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801cde:	8b 45 14             	mov    0x14(%ebp),%eax
  801ce1:	8b 00                	mov    (%eax),%eax
  801ce3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cea:	8b 45 10             	mov    0x10(%ebp),%eax
  801ced:	01 d0                	add    %edx,%eax
  801cef:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801cf5:	eb 0c                	jmp    801d03 <strsplit+0x31>
			*string++ = 0;
  801cf7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfa:	8d 50 01             	lea    0x1(%eax),%edx
  801cfd:	89 55 08             	mov    %edx,0x8(%ebp)
  801d00:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d03:	8b 45 08             	mov    0x8(%ebp),%eax
  801d06:	8a 00                	mov    (%eax),%al
  801d08:	84 c0                	test   %al,%al
  801d0a:	74 18                	je     801d24 <strsplit+0x52>
  801d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0f:	8a 00                	mov    (%eax),%al
  801d11:	0f be c0             	movsbl %al,%eax
  801d14:	50                   	push   %eax
  801d15:	ff 75 0c             	pushl  0xc(%ebp)
  801d18:	e8 83 fa ff ff       	call   8017a0 <strchr>
  801d1d:	83 c4 08             	add    $0x8,%esp
  801d20:	85 c0                	test   %eax,%eax
  801d22:	75 d3                	jne    801cf7 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d24:	8b 45 08             	mov    0x8(%ebp),%eax
  801d27:	8a 00                	mov    (%eax),%al
  801d29:	84 c0                	test   %al,%al
  801d2b:	74 5a                	je     801d87 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d2d:	8b 45 14             	mov    0x14(%ebp),%eax
  801d30:	8b 00                	mov    (%eax),%eax
  801d32:	83 f8 0f             	cmp    $0xf,%eax
  801d35:	75 07                	jne    801d3e <strsplit+0x6c>
		{
			return 0;
  801d37:	b8 00 00 00 00       	mov    $0x0,%eax
  801d3c:	eb 66                	jmp    801da4 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d3e:	8b 45 14             	mov    0x14(%ebp),%eax
  801d41:	8b 00                	mov    (%eax),%eax
  801d43:	8d 48 01             	lea    0x1(%eax),%ecx
  801d46:	8b 55 14             	mov    0x14(%ebp),%edx
  801d49:	89 0a                	mov    %ecx,(%edx)
  801d4b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d52:	8b 45 10             	mov    0x10(%ebp),%eax
  801d55:	01 c2                	add    %eax,%edx
  801d57:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d5c:	eb 03                	jmp    801d61 <strsplit+0x8f>
			string++;
  801d5e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d61:	8b 45 08             	mov    0x8(%ebp),%eax
  801d64:	8a 00                	mov    (%eax),%al
  801d66:	84 c0                	test   %al,%al
  801d68:	74 8b                	je     801cf5 <strsplit+0x23>
  801d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6d:	8a 00                	mov    (%eax),%al
  801d6f:	0f be c0             	movsbl %al,%eax
  801d72:	50                   	push   %eax
  801d73:	ff 75 0c             	pushl  0xc(%ebp)
  801d76:	e8 25 fa ff ff       	call   8017a0 <strchr>
  801d7b:	83 c4 08             	add    $0x8,%esp
  801d7e:	85 c0                	test   %eax,%eax
  801d80:	74 dc                	je     801d5e <strsplit+0x8c>
			string++;
	}
  801d82:	e9 6e ff ff ff       	jmp    801cf5 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801d87:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801d88:	8b 45 14             	mov    0x14(%ebp),%eax
  801d8b:	8b 00                	mov    (%eax),%eax
  801d8d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d94:	8b 45 10             	mov    0x10(%ebp),%eax
  801d97:	01 d0                	add    %edx,%eax
  801d99:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801d9f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801da4:	c9                   	leave  
  801da5:	c3                   	ret    

00801da6 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801da6:	55                   	push   %ebp
  801da7:	89 e5                	mov    %esp,%ebp
  801da9:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801dac:	8b 45 08             	mov    0x8(%ebp),%eax
  801daf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801db2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801db9:	eb 4a                	jmp    801e05 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801dbb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc1:	01 c2                	add    %eax,%edx
  801dc3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801dc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc9:	01 c8                	add    %ecx,%eax
  801dcb:	8a 00                	mov    (%eax),%al
  801dcd:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801dcf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd5:	01 d0                	add    %edx,%eax
  801dd7:	8a 00                	mov    (%eax),%al
  801dd9:	3c 40                	cmp    $0x40,%al
  801ddb:	7e 25                	jle    801e02 <str2lower+0x5c>
  801ddd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801de0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801de3:	01 d0                	add    %edx,%eax
  801de5:	8a 00                	mov    (%eax),%al
  801de7:	3c 5a                	cmp    $0x5a,%al
  801de9:	7f 17                	jg     801e02 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801deb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dee:	8b 45 08             	mov    0x8(%ebp),%eax
  801df1:	01 d0                	add    %edx,%eax
  801df3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801df6:	8b 55 08             	mov    0x8(%ebp),%edx
  801df9:	01 ca                	add    %ecx,%edx
  801dfb:	8a 12                	mov    (%edx),%dl
  801dfd:	83 c2 20             	add    $0x20,%edx
  801e00:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e02:	ff 45 fc             	incl   -0x4(%ebp)
  801e05:	ff 75 0c             	pushl  0xc(%ebp)
  801e08:	e8 01 f8 ff ff       	call   80160e <strlen>
  801e0d:	83 c4 04             	add    $0x4,%esp
  801e10:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e13:	7f a6                	jg     801dbb <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e15:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e18:	c9                   	leave  
  801e19:	c3                   	ret    

00801e1a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e1a:	55                   	push   %ebp
  801e1b:	89 e5                	mov    %esp,%ebp
  801e1d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e20:	a1 08 40 80 00       	mov    0x804008,%eax
  801e25:	85 c0                	test   %eax,%eax
  801e27:	74 2d                	je     801e56 <uheap_init+0x3c>
	{
		buddy_init();
  801e29:	e8 e8 0c 00 00       	call   802b16 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e2e:	e8 92 0b 00 00       	call   8029c5 <sys_get_uheap_strategy>
  801e33:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801e38:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801e3f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e42:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801e49:	00 00 80 
		__firstTimeFlag = 0;
  801e4c:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801e53:	00 00 00 
	}
}
  801e56:	90                   	nop
  801e57:	c9                   	leave  
  801e58:	c3                   	ret    

00801e59 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801e59:	55                   	push   %ebp
  801e5a:	89 e5                	mov    %esp,%ebp
  801e5c:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801e5f:	83 ec 0c             	sub    $0xc,%esp
  801e62:	68 00 10 00 00       	push   $0x1000
  801e67:	e8 52 01 00 00       	call   801fbe <malloc>
  801e6c:	83 c4 10             	add    $0x10,%esp
  801e6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801e72:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e76:	75 0a                	jne    801e82 <create_buddy_space+0x29>
			return NULL;
  801e78:	b8 00 00 00 00       	mov    $0x0,%eax
  801e7d:	e9 9f 00 00 00       	jmp    801f21 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801e82:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e85:	a1 20 41 80 00       	mov    0x804120,%eax
  801e8a:	29 c2                	sub    %eax,%edx
  801e8c:	89 d0                	mov    %edx,%eax
  801e8e:	c1 e8 0c             	shr    $0xc,%eax
  801e91:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801e94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e97:	01 c0                	add    %eax,%eax
  801e99:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801ea0:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801ea4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ea7:	05 00 08 00 00       	add    $0x800,%eax
  801eac:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801eaf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801eb2:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801eb5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801eb8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801ebc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ec0:	75 14                	jne    801ed6 <create_buddy_space+0x7d>
  801ec2:	83 ec 04             	sub    $0x4,%esp
  801ec5:	68 fc 3d 80 00       	push   $0x803dfc
  801eca:	6a 2f                	push   $0x2f
  801ecc:	68 1f 3e 80 00       	push   $0x803e1f
  801ed1:	e8 89 eb ff ff       	call   800a5f <_panic>
  801ed6:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801edc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801edf:	89 50 02             	mov    %edx,0x2(%eax)
  801ee2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ee5:	8b 40 02             	mov    0x2(%eax),%eax
  801ee8:	85 c0                	test   %eax,%eax
  801eea:	74 0d                	je     801ef9 <create_buddy_space+0xa0>
  801eec:	a1 10 41 80 00       	mov    0x804110,%eax
  801ef1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801ef4:	89 50 06             	mov    %edx,0x6(%eax)
  801ef7:	eb 08                	jmp    801f01 <create_buddy_space+0xa8>
  801ef9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801efc:	a3 14 41 80 00       	mov    %eax,0x804114
  801f01:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f04:	a3 10 41 80 00       	mov    %eax,0x804110
  801f09:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f0c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801f13:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801f18:	40                   	inc    %eax
  801f19:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801f1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f21:	c9                   	leave  
  801f22:	c3                   	ret    

00801f23 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801f23:	55                   	push   %ebp
  801f24:	89 e5                	mov    %esp,%ebp
  801f26:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801f29:	8b 45 08             	mov    0x8(%ebp),%eax
  801f2c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801f2f:	a1 20 41 80 00       	mov    0x804120,%eax
  801f34:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801f37:	72 16                	jb     801f4f <delete_buddy_space+0x2c>
  801f39:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801f3e:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801f41:	73 0c                	jae    801f4f <delete_buddy_space+0x2c>
  801f43:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f46:	25 ff 0f 00 00       	and    $0xfff,%eax
  801f4b:	85 c0                	test   %eax,%eax
  801f4d:	74 14                	je     801f63 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801f4f:	ff 75 f4             	pushl  -0xc(%ebp)
  801f52:	68 2c 3e 80 00       	push   $0x803e2c
  801f57:	6a 3e                	push   $0x3e
  801f59:	68 1f 3e 80 00       	push   $0x803e1f
  801f5e:	e8 fc ea ff ff       	call   800a5f <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801f63:	a1 20 41 80 00       	mov    0x804120,%eax
  801f68:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f6b:	29 c2                	sub    %eax,%edx
  801f6d:	89 d0                	mov    %edx,%eax
  801f6f:	c1 e8 0c             	shr    $0xc,%eax
  801f72:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801f75:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f78:	01 c0                	add    %eax,%eax
  801f7a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f81:	c1 e8 1c             	shr    $0x1c,%eax
  801f84:	83 f8 02             	cmp    $0x2,%eax
  801f87:	74 14                	je     801f9d <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801f89:	ff 75 f4             	pushl  -0xc(%ebp)
  801f8c:	68 58 3e 80 00       	push   $0x803e58
  801f91:	6a 41                	push   $0x41
  801f93:	68 1f 3e 80 00       	push   $0x803e1f
  801f98:	e8 c2 ea ff ff       	call   800a5f <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801f9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa0:	01 c0                	add    %eax,%eax
  801fa2:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801fa9:	01 00 00 10 
		free(va);
  801fad:	83 ec 0c             	sub    $0xc,%esp
  801fb0:	ff 75 08             	pushl  0x8(%ebp)
  801fb3:	e8 8e 02 00 00       	call   802246 <free>
  801fb8:	83 c4 10             	add    $0x10,%esp
}
  801fbb:	90                   	nop
  801fbc:	c9                   	leave  
  801fbd:	c3                   	ret    

00801fbe <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801fbe:	55                   	push   %ebp
  801fbf:	89 e5                	mov    %esp,%ebp
  801fc1:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801fc4:	e8 51 fe ff ff       	call   801e1a <uheap_init>
	if (size == 0) return NULL ;
  801fc9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801fcd:	75 0a                	jne    801fd9 <malloc+0x1b>
  801fcf:	b8 00 00 00 00       	mov    $0x0,%eax
  801fd4:	e9 6b 02 00 00       	jmp    802244 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801fd9:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801fe0:	77 13                	ja     801ff5 <malloc+0x37>
			return alloc_block(size);
  801fe2:	83 ec 0c             	sub    $0xc,%esp
  801fe5:	ff 75 08             	pushl  0x8(%ebp)
  801fe8:	e8 e4 0b 00 00       	call   802bd1 <alloc_block>
  801fed:	83 c4 10             	add    $0x10,%esp
  801ff0:	e9 4f 02 00 00       	jmp    802244 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801ff5:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801ffc:	76 0a                	jbe    802008 <malloc+0x4a>
			return NULL;
  801ffe:	b8 00 00 00 00       	mov    $0x0,%eax
  802003:	e9 3c 02 00 00       	jmp    802244 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802008:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80200f:	8b 55 08             	mov    0x8(%ebp),%edx
  802012:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802015:	01 d0                	add    %edx,%eax
  802017:	48                   	dec    %eax
  802018:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80201b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80201e:	ba 00 00 00 00       	mov    $0x0,%edx
  802023:	f7 75 d4             	divl   -0x2c(%ebp)
  802026:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802029:	29 d0                	sub    %edx,%eax
  80202b:	c1 e8 0c             	shr    $0xc,%eax
  80202e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  802031:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  802038:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80203b:	01 c0                	add    %eax,%eax
  80203d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  802040:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802043:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80204a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80204d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  802054:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80205b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802062:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  802069:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802070:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  802077:	eb 64                	jmp    8020dd <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  802079:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80207c:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802081:	01 c0                	add    %eax,%eax
  802083:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80208a:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  80208f:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  802092:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802095:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802098:	75 0e                	jne    8020a8 <malloc+0xea>
			{
				exLink = cur;
  80209a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80209d:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  8020a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a3:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  8020a6:	eb 3b                	jmp    8020e3 <malloc+0x125>
			}
			if (len > wLen)
  8020a8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8020ab:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020ae:	76 12                	jbe    8020c2 <malloc+0x104>
			{
				wLen = len;
  8020b0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8020b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  8020b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  8020bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020bf:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  8020c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8020c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020cb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8020d0:	01 c0                	add    %eax,%eax
  8020d2:	40                   	inc    %eax
  8020d3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020da:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  8020dd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8020e1:	75 96                	jne    802079 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  8020e3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020e7:	74 4f                	je     802138 <malloc+0x17a>
		{
			idx = exLink - 1;
  8020e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020ec:	48                   	dec    %eax
  8020ed:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  8020f0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8020f4:	75 1c                	jne    802112 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  8020f6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020f9:	01 c0                	add    %eax,%eax
  8020fb:	40                   	inc    %eax
  8020fc:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  802103:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802106:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80210d:	e9 e2 00 00 00       	jmp    8021f4 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  802112:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802115:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80211a:	01 c0                	add    %eax,%eax
  80211c:	8d 50 01             	lea    0x1(%eax),%edx
  80211f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802122:	01 c0                	add    %eax,%eax
  802124:	40                   	inc    %eax
  802125:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80212c:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  802133:	e9 bc 00 00 00       	jmp    8021f4 <malloc+0x236>
		}
		else if (wLen > need)
  802138:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80213b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80213e:	76 77                	jbe    8021b7 <malloc+0x1f9>
		{
			idx = wLink - 1;
  802140:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802143:	48                   	dec    %eax
  802144:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  802147:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80214a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80214d:	01 d0                	add    %edx,%eax
  80214f:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  802152:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802155:	01 c0                	add    %eax,%eax
  802157:	89 c2                	mov    %eax,%edx
  802159:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80215c:	2b 45 cc             	sub    -0x34(%ebp),%eax
  80215f:	0d 00 00 00 30       	or     $0x30000000,%eax
  802164:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  80216b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80216e:	01 c0                	add    %eax,%eax
  802170:	8d 50 01             	lea    0x1(%eax),%edx
  802173:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802176:	01 c0                	add    %eax,%eax
  802178:	40                   	inc    %eax
  802179:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802180:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  802187:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80218b:	75 12                	jne    80219f <malloc+0x1e1>
				__uhm[head] = r + 1;
  80218d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802190:	8d 50 01             	lea    0x1(%eax),%edx
  802193:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802196:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80219d:	eb 55                	jmp    8021f4 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  80219f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a2:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021a7:	01 c0                	add    %eax,%eax
  8021a9:	40                   	inc    %eax
  8021aa:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8021ad:	42                   	inc    %edx
  8021ae:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8021b5:	eb 3d                	jmp    8021f4 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8021b7:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8021bd:	a1 20 41 80 00       	mov    0x804120,%eax
  8021c2:	29 c2                	sub    %eax,%edx
  8021c4:	89 d0                	mov    %edx,%eax
  8021c6:	c1 e8 0c             	shr    $0xc,%eax
  8021c9:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  8021cc:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8021cf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8021d2:	01 d0                	add    %edx,%eax
  8021d4:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8021d7:	76 07                	jbe    8021e0 <malloc+0x222>
				return NULL;
  8021d9:	b8 00 00 00 00       	mov    $0x0,%eax
  8021de:	eb 64                	jmp    802244 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  8021e0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8021e3:	c1 e0 0c             	shl    $0xc,%eax
  8021e6:	89 c2                	mov    %eax,%edx
  8021e8:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8021ed:	01 d0                	add    %edx,%eax
  8021ef:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  8021f4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021f7:	01 c0                	add    %eax,%eax
  8021f9:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8021fc:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  802202:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  802209:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80220c:	01 c0                	add    %eax,%eax
  80220e:	40                   	inc    %eax
  80220f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802216:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  80221a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80221d:	c1 e0 0c             	shl    $0xc,%eax
  802220:	89 c2                	mov    %eax,%edx
  802222:	a1 20 41 80 00       	mov    0x804120,%eax
  802227:	01 d0                	add    %edx,%eax
  802229:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  80222c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80222f:	c1 e0 0c             	shl    $0xc,%eax
  802232:	83 ec 08             	sub    $0x8,%esp
  802235:	50                   	push   %eax
  802236:	ff 75 b8             	pushl  -0x48(%ebp)
  802239:	e8 bc 08 00 00       	call   802afa <sys_allocate_user_mem>
  80223e:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  802241:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802244:	c9                   	leave  
  802245:	c3                   	ret    

00802246 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802246:	55                   	push   %ebp
  802247:	89 e5                	mov    %esp,%ebp
  802249:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  80224c:	8b 45 08             	mov    0x8(%ebp),%eax
  80224f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  802252:	a1 20 41 80 00       	mov    0x804120,%eax
  802257:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  80225a:	72 0a                	jb     802266 <free+0x20>
  80225c:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802261:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  802264:	72 17                	jb     80227d <free+0x37>
			panic("free(): invalid virtual address %x", va);
  802266:	ff 75 d4             	pushl  -0x2c(%ebp)
  802269:	68 8c 3e 80 00       	push   $0x803e8c
  80226e:	68 a8 00 00 00       	push   $0xa8
  802273:	68 1f 3e 80 00       	push   $0x803e1f
  802278:	e8 e2 e7 ff ff       	call   800a5f <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  80227d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802280:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802283:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802286:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80228b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  80228e:	a1 20 41 80 00       	mov    0x804120,%eax
  802293:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802296:	29 c2                	sub    %eax,%edx
  802298:	89 d0                	mov    %edx,%eax
  80229a:	c1 e8 0c             	shr    $0xc,%eax
  80229d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  8022a0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8022a3:	01 c0                	add    %eax,%eax
  8022a5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8022ac:	c1 e8 1c             	shr    $0x1c,%eax
  8022af:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  8022b2:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  8022b6:	75 1b                	jne    8022d3 <free+0x8d>
  8022b8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022bb:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022be:	74 13                	je     8022d3 <free+0x8d>
		{
			free_block(virtual_address);
  8022c0:	83 ec 0c             	sub    $0xc,%esp
  8022c3:	ff 75 08             	pushl  0x8(%ebp)
  8022c6:	e8 d5 0b 00 00       	call   802ea0 <free_block>
  8022cb:	83 c4 10             	add    $0x10,%esp
			return;
  8022ce:	e9 58 02 00 00       	jmp    80252b <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  8022d3:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  8022d7:	75 08                	jne    8022e1 <free+0x9b>
  8022d9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022dc:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022df:	74 17                	je     8022f8 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  8022e1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8022e4:	68 8c 3e 80 00       	push   $0x803e8c
  8022e9:	68 b4 00 00 00       	push   $0xb4
  8022ee:	68 1f 3e 80 00       	push   $0x803e1f
  8022f3:	e8 67 e7 ff ff       	call   800a5f <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  8022f8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8022fb:	01 c0                	add    %eax,%eax
  8022fd:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802304:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802309:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  80230c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80230f:	c1 e0 0c             	shl    $0xc,%eax
  802312:	83 ec 08             	sub    $0x8,%esp
  802315:	50                   	push   %eax
  802316:	ff 75 d4             	pushl  -0x2c(%ebp)
  802319:	e8 c0 07 00 00       	call   802ade <sys_free_user_mem>
  80231e:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  802321:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  802328:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80232b:	01 c0                	add    %eax,%eax
  80232d:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  802330:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  802336:	a1 20 41 80 00       	mov    0x804120,%eax
  80233b:	29 c2                	sub    %eax,%edx
  80233d:	89 d0                	mov    %edx,%eax
  80233f:	c1 e8 0c             	shr    $0xc,%eax
  802342:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  802345:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80234c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802353:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802356:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80235d:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  802360:	eb 21                	jmp    802383 <free+0x13d>
		{
			pp = prv;
  802362:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802365:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  802368:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80236b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  80236e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802371:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802376:	01 c0                	add    %eax,%eax
  802378:	40                   	inc    %eax
  802379:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802380:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  802383:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802387:	74 09                	je     802392 <free+0x14c>
  802389:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80238c:	48                   	dec    %eax
  80238d:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802390:	72 d0                	jb     802362 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  802392:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802395:	01 c0                	add    %eax,%eax
  802397:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80239e:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  8023a2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023a5:	01 c0                	add    %eax,%eax
  8023a7:	40                   	inc    %eax
  8023a8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8023af:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  8023b3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023b6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8023b9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8023bc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023c2:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8023c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c8:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  8023cb:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023cf:	74 6b                	je     80243c <free+0x1f6>
  8023d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023d4:	8d 48 ff             	lea    -0x1(%eax),%ecx
  8023d7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8023da:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8023dd:	01 d0                	add    %edx,%eax
  8023df:	39 c1                	cmp    %eax,%ecx
  8023e1:	75 59                	jne    80243c <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8023e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023e6:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8023eb:	01 c0                	add    %eax,%eax
  8023ed:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8023f4:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8023f9:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  8023fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023ff:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802404:	01 c0                	add    %eax,%eax
  802406:	40                   	inc    %eax
  802407:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80240e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  802411:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802414:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802419:	01 c0                	add    %eax,%eax
  80241b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802422:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  802426:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802429:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80242e:	01 c0                	add    %eax,%eax
  802430:	40                   	inc    %eax
  802431:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802438:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  80243c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802440:	74 44                	je     802486 <free+0x240>
  802442:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802445:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80244a:	01 c0                	add    %eax,%eax
  80244c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802453:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802458:	89 c2                	mov    %eax,%edx
  80245a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80245d:	01 d0                	add    %edx,%eax
  80245f:	48                   	dec    %eax
  802460:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802463:	75 21                	jne    802486 <free+0x240>
		{
			start = prv - 1;
  802465:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802468:	48                   	dec    %eax
  802469:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  80246c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80246f:	01 c0                	add    %eax,%eax
  802471:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802478:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  80247d:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  802480:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802483:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  802486:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802489:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80248c:	01 d0                	add    %edx,%eax
  80248e:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  802491:	75 3e                	jne    8024d1 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  802493:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802496:	01 c0                	add    %eax,%eax
  802498:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80249f:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  8024a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024a6:	01 c0                	add    %eax,%eax
  8024a8:	40                   	inc    %eax
  8024a9:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8024b0:	00 00 00 00 
			link = 0;
  8024b4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  8024bb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024be:	c1 e0 0c             	shl    $0xc,%eax
  8024c1:	89 c2                	mov    %eax,%edx
  8024c3:	a1 20 41 80 00       	mov    0x804120,%eax
  8024c8:	01 d0                	add    %edx,%eax
  8024ca:	a3 4c 40 80 00       	mov    %eax,0x80404c
  8024cf:	eb 2e                	jmp    8024ff <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  8024d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024d4:	01 c0                	add    %eax,%eax
  8024d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8024d9:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  8024df:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  8024e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024e9:	01 c0                	add    %eax,%eax
  8024eb:	8d 50 01             	lea    0x1(%eax),%edx
  8024ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024f1:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  8024f8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024fb:	40                   	inc    %eax
  8024fc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  8024ff:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802503:	75 0f                	jne    802514 <free+0x2ce>
			__uhm[head] = link;
  802505:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802508:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80250b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  802512:	eb 17                	jmp    80252b <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  802514:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802517:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80251c:	01 c0                	add    %eax,%eax
  80251e:	8d 50 01             	lea    0x1(%eax),%edx
  802521:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802524:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  80252b:	c9                   	leave  
  80252c:	c3                   	ret    

0080252d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80252d:	55                   	push   %ebp
  80252e:	89 e5                	mov    %esp,%ebp
  802530:	83 ec 18             	sub    $0x18,%esp
  802533:	8b 45 10             	mov    0x10(%ebp),%eax
  802536:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802539:	e8 dc f8 ff ff       	call   801e1a <uheap_init>
	if (size == 0) return NULL ;
  80253e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802542:	75 07                	jne    80254b <smalloc+0x1e>
  802544:	b8 00 00 00 00       	mov    $0x0,%eax
  802549:	eb 17                	jmp    802562 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  80254b:	83 ec 04             	sub    $0x4,%esp
  80254e:	68 b0 3e 80 00       	push   $0x803eb0
  802553:	68 fa 00 00 00       	push   $0xfa
  802558:	68 1f 3e 80 00       	push   $0x803e1f
  80255d:	e8 fd e4 ff ff       	call   800a5f <_panic>
}
  802562:	c9                   	leave  
  802563:	c3                   	ret    

00802564 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802564:	55                   	push   %ebp
  802565:	89 e5                	mov    %esp,%ebp
  802567:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80256a:	e8 ab f8 ff ff       	call   801e1a <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  80256f:	83 ec 04             	sub    $0x4,%esp
  802572:	68 d8 3e 80 00       	push   $0x803ed8
  802577:	68 0a 01 00 00       	push   $0x10a
  80257c:	68 1f 3e 80 00       	push   $0x803e1f
  802581:	e8 d9 e4 ff ff       	call   800a5f <_panic>

00802586 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802586:	55                   	push   %ebp
  802587:	89 e5                	mov    %esp,%ebp
  802589:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80258c:	83 ec 04             	sub    $0x4,%esp
  80258f:	68 fc 3e 80 00       	push   $0x803efc
  802594:	68 19 01 00 00       	push   $0x119
  802599:	68 1f 3e 80 00       	push   $0x803e1f
  80259e:	e8 bc e4 ff ff       	call   800a5f <_panic>

008025a3 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8025a3:	55                   	push   %ebp
  8025a4:	89 e5                	mov    %esp,%ebp
  8025a6:	57                   	push   %edi
  8025a7:	56                   	push   %esi
  8025a8:	53                   	push   %ebx
  8025a9:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8025ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8025af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025b2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025b5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025b8:	8b 7d 18             	mov    0x18(%ebp),%edi
  8025bb:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8025be:	cd 30                	int    $0x30
  8025c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8025c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025c6:	83 c4 10             	add    $0x10,%esp
  8025c9:	5b                   	pop    %ebx
  8025ca:	5e                   	pop    %esi
  8025cb:	5f                   	pop    %edi
  8025cc:	5d                   	pop    %ebp
  8025cd:	c3                   	ret    

008025ce <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8025ce:	55                   	push   %ebp
  8025cf:	89 e5                	mov    %esp,%ebp
  8025d1:	83 ec 04             	sub    $0x4,%esp
  8025d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8025d7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8025da:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025dd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8025e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e4:	6a 00                	push   $0x0
  8025e6:	51                   	push   %ecx
  8025e7:	52                   	push   %edx
  8025e8:	ff 75 0c             	pushl  0xc(%ebp)
  8025eb:	50                   	push   %eax
  8025ec:	6a 00                	push   $0x0
  8025ee:	e8 b0 ff ff ff       	call   8025a3 <syscall>
  8025f3:	83 c4 18             	add    $0x18,%esp
}
  8025f6:	90                   	nop
  8025f7:	c9                   	leave  
  8025f8:	c3                   	ret    

008025f9 <sys_cgetc>:

int
sys_cgetc(void)
{
  8025f9:	55                   	push   %ebp
  8025fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8025fc:	6a 00                	push   $0x0
  8025fe:	6a 00                	push   $0x0
  802600:	6a 00                	push   $0x0
  802602:	6a 00                	push   $0x0
  802604:	6a 00                	push   $0x0
  802606:	6a 02                	push   $0x2
  802608:	e8 96 ff ff ff       	call   8025a3 <syscall>
  80260d:	83 c4 18             	add    $0x18,%esp
}
  802610:	c9                   	leave  
  802611:	c3                   	ret    

00802612 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802612:	55                   	push   %ebp
  802613:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802615:	6a 00                	push   $0x0
  802617:	6a 00                	push   $0x0
  802619:	6a 00                	push   $0x0
  80261b:	6a 00                	push   $0x0
  80261d:	6a 00                	push   $0x0
  80261f:	6a 03                	push   $0x3
  802621:	e8 7d ff ff ff       	call   8025a3 <syscall>
  802626:	83 c4 18             	add    $0x18,%esp
}
  802629:	90                   	nop
  80262a:	c9                   	leave  
  80262b:	c3                   	ret    

0080262c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80262c:	55                   	push   %ebp
  80262d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80262f:	6a 00                	push   $0x0
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	6a 00                	push   $0x0
  802639:	6a 04                	push   $0x4
  80263b:	e8 63 ff ff ff       	call   8025a3 <syscall>
  802640:	83 c4 18             	add    $0x18,%esp
}
  802643:	90                   	nop
  802644:	c9                   	leave  
  802645:	c3                   	ret    

00802646 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802646:	55                   	push   %ebp
  802647:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802649:	8b 55 0c             	mov    0xc(%ebp),%edx
  80264c:	8b 45 08             	mov    0x8(%ebp),%eax
  80264f:	6a 00                	push   $0x0
  802651:	6a 00                	push   $0x0
  802653:	6a 00                	push   $0x0
  802655:	52                   	push   %edx
  802656:	50                   	push   %eax
  802657:	6a 08                	push   $0x8
  802659:	e8 45 ff ff ff       	call   8025a3 <syscall>
  80265e:	83 c4 18             	add    $0x18,%esp
}
  802661:	c9                   	leave  
  802662:	c3                   	ret    

00802663 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802663:	55                   	push   %ebp
  802664:	89 e5                	mov    %esp,%ebp
  802666:	56                   	push   %esi
  802667:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802668:	8b 75 18             	mov    0x18(%ebp),%esi
  80266b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80266e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802671:	8b 55 0c             	mov    0xc(%ebp),%edx
  802674:	8b 45 08             	mov    0x8(%ebp),%eax
  802677:	56                   	push   %esi
  802678:	53                   	push   %ebx
  802679:	51                   	push   %ecx
  80267a:	52                   	push   %edx
  80267b:	50                   	push   %eax
  80267c:	6a 09                	push   $0x9
  80267e:	e8 20 ff ff ff       	call   8025a3 <syscall>
  802683:	83 c4 18             	add    $0x18,%esp
}
  802686:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802689:	5b                   	pop    %ebx
  80268a:	5e                   	pop    %esi
  80268b:	5d                   	pop    %ebp
  80268c:	c3                   	ret    

0080268d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80268d:	55                   	push   %ebp
  80268e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802690:	6a 00                	push   $0x0
  802692:	6a 00                	push   $0x0
  802694:	6a 00                	push   $0x0
  802696:	6a 00                	push   $0x0
  802698:	ff 75 08             	pushl  0x8(%ebp)
  80269b:	6a 0a                	push   $0xa
  80269d:	e8 01 ff ff ff       	call   8025a3 <syscall>
  8026a2:	83 c4 18             	add    $0x18,%esp
}
  8026a5:	c9                   	leave  
  8026a6:	c3                   	ret    

008026a7 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8026a7:	55                   	push   %ebp
  8026a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8026aa:	6a 00                	push   $0x0
  8026ac:	6a 00                	push   $0x0
  8026ae:	6a 00                	push   $0x0
  8026b0:	ff 75 0c             	pushl  0xc(%ebp)
  8026b3:	ff 75 08             	pushl  0x8(%ebp)
  8026b6:	6a 0b                	push   $0xb
  8026b8:	e8 e6 fe ff ff       	call   8025a3 <syscall>
  8026bd:	83 c4 18             	add    $0x18,%esp
}
  8026c0:	c9                   	leave  
  8026c1:	c3                   	ret    

008026c2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8026c2:	55                   	push   %ebp
  8026c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8026c5:	6a 00                	push   $0x0
  8026c7:	6a 00                	push   $0x0
  8026c9:	6a 00                	push   $0x0
  8026cb:	6a 00                	push   $0x0
  8026cd:	6a 00                	push   $0x0
  8026cf:	6a 0c                	push   $0xc
  8026d1:	e8 cd fe ff ff       	call   8025a3 <syscall>
  8026d6:	83 c4 18             	add    $0x18,%esp
}
  8026d9:	c9                   	leave  
  8026da:	c3                   	ret    

008026db <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8026db:	55                   	push   %ebp
  8026dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8026de:	6a 00                	push   $0x0
  8026e0:	6a 00                	push   $0x0
  8026e2:	6a 00                	push   $0x0
  8026e4:	6a 00                	push   $0x0
  8026e6:	6a 00                	push   $0x0
  8026e8:	6a 0d                	push   $0xd
  8026ea:	e8 b4 fe ff ff       	call   8025a3 <syscall>
  8026ef:	83 c4 18             	add    $0x18,%esp
}
  8026f2:	c9                   	leave  
  8026f3:	c3                   	ret    

008026f4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8026f4:	55                   	push   %ebp
  8026f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8026f7:	6a 00                	push   $0x0
  8026f9:	6a 00                	push   $0x0
  8026fb:	6a 00                	push   $0x0
  8026fd:	6a 00                	push   $0x0
  8026ff:	6a 00                	push   $0x0
  802701:	6a 0e                	push   $0xe
  802703:	e8 9b fe ff ff       	call   8025a3 <syscall>
  802708:	83 c4 18             	add    $0x18,%esp
}
  80270b:	c9                   	leave  
  80270c:	c3                   	ret    

0080270d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80270d:	55                   	push   %ebp
  80270e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	6a 00                	push   $0x0
  802716:	6a 00                	push   $0x0
  802718:	6a 00                	push   $0x0
  80271a:	6a 0f                	push   $0xf
  80271c:	e8 82 fe ff ff       	call   8025a3 <syscall>
  802721:	83 c4 18             	add    $0x18,%esp
}
  802724:	c9                   	leave  
  802725:	c3                   	ret    

00802726 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802726:	55                   	push   %ebp
  802727:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	6a 00                	push   $0x0
  80272f:	6a 00                	push   $0x0
  802731:	ff 75 08             	pushl  0x8(%ebp)
  802734:	6a 10                	push   $0x10
  802736:	e8 68 fe ff ff       	call   8025a3 <syscall>
  80273b:	83 c4 18             	add    $0x18,%esp
}
  80273e:	c9                   	leave  
  80273f:	c3                   	ret    

00802740 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802740:	55                   	push   %ebp
  802741:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802743:	6a 00                	push   $0x0
  802745:	6a 00                	push   $0x0
  802747:	6a 00                	push   $0x0
  802749:	6a 00                	push   $0x0
  80274b:	6a 00                	push   $0x0
  80274d:	6a 11                	push   $0x11
  80274f:	e8 4f fe ff ff       	call   8025a3 <syscall>
  802754:	83 c4 18             	add    $0x18,%esp
}
  802757:	90                   	nop
  802758:	c9                   	leave  
  802759:	c3                   	ret    

0080275a <sys_cputc>:

void
sys_cputc(const char c)
{
  80275a:	55                   	push   %ebp
  80275b:	89 e5                	mov    %esp,%ebp
  80275d:	83 ec 04             	sub    $0x4,%esp
  802760:	8b 45 08             	mov    0x8(%ebp),%eax
  802763:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802766:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80276a:	6a 00                	push   $0x0
  80276c:	6a 00                	push   $0x0
  80276e:	6a 00                	push   $0x0
  802770:	6a 00                	push   $0x0
  802772:	50                   	push   %eax
  802773:	6a 01                	push   $0x1
  802775:	e8 29 fe ff ff       	call   8025a3 <syscall>
  80277a:	83 c4 18             	add    $0x18,%esp
}
  80277d:	90                   	nop
  80277e:	c9                   	leave  
  80277f:	c3                   	ret    

00802780 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802780:	55                   	push   %ebp
  802781:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	6a 00                	push   $0x0
  802789:	6a 00                	push   $0x0
  80278b:	6a 00                	push   $0x0
  80278d:	6a 14                	push   $0x14
  80278f:	e8 0f fe ff ff       	call   8025a3 <syscall>
  802794:	83 c4 18             	add    $0x18,%esp
}
  802797:	90                   	nop
  802798:	c9                   	leave  
  802799:	c3                   	ret    

0080279a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80279a:	55                   	push   %ebp
  80279b:	89 e5                	mov    %esp,%ebp
  80279d:	83 ec 04             	sub    $0x4,%esp
  8027a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8027a3:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8027a6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027a9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8027ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b0:	6a 00                	push   $0x0
  8027b2:	51                   	push   %ecx
  8027b3:	52                   	push   %edx
  8027b4:	ff 75 0c             	pushl  0xc(%ebp)
  8027b7:	50                   	push   %eax
  8027b8:	6a 15                	push   $0x15
  8027ba:	e8 e4 fd ff ff       	call   8025a3 <syscall>
  8027bf:	83 c4 18             	add    $0x18,%esp
}
  8027c2:	c9                   	leave  
  8027c3:	c3                   	ret    

008027c4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8027c4:	55                   	push   %ebp
  8027c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8027c7:	8b 55 10             	mov    0x10(%ebp),%edx
  8027ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027cd:	6a 00                	push   $0x0
  8027cf:	6a 00                	push   $0x0
  8027d1:	52                   	push   %edx
  8027d2:	50                   	push   %eax
  8027d3:	ff 75 08             	pushl  0x8(%ebp)
  8027d6:	6a 16                	push   $0x16
  8027d8:	e8 c6 fd ff ff       	call   8025a3 <syscall>
  8027dd:	83 c4 18             	add    $0x18,%esp
}
  8027e0:	c9                   	leave  
  8027e1:	c3                   	ret    

008027e2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8027e2:	55                   	push   %ebp
  8027e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8027e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	52                   	push   %edx
  8027f2:	50                   	push   %eax
  8027f3:	6a 17                	push   $0x17
  8027f5:	e8 a9 fd ff ff       	call   8025a3 <syscall>
  8027fa:	83 c4 18             	add    $0x18,%esp
}
  8027fd:	c9                   	leave  
  8027fe:	c3                   	ret    

008027ff <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8027ff:	55                   	push   %ebp
  802800:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802802:	8b 55 0c             	mov    0xc(%ebp),%edx
  802805:	8b 45 08             	mov    0x8(%ebp),%eax
  802808:	6a 00                	push   $0x0
  80280a:	6a 00                	push   $0x0
  80280c:	6a 00                	push   $0x0
  80280e:	52                   	push   %edx
  80280f:	50                   	push   %eax
  802810:	6a 18                	push   $0x18
  802812:	e8 8c fd ff ff       	call   8025a3 <syscall>
  802817:	83 c4 18             	add    $0x18,%esp
}
  80281a:	c9                   	leave  
  80281b:	c3                   	ret    

0080281c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80281c:	55                   	push   %ebp
  80281d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80281f:	8b 45 08             	mov    0x8(%ebp),%eax
  802822:	6a 00                	push   $0x0
  802824:	ff 75 14             	pushl  0x14(%ebp)
  802827:	ff 75 10             	pushl  0x10(%ebp)
  80282a:	ff 75 0c             	pushl  0xc(%ebp)
  80282d:	50                   	push   %eax
  80282e:	6a 19                	push   $0x19
  802830:	e8 6e fd ff ff       	call   8025a3 <syscall>
  802835:	83 c4 18             	add    $0x18,%esp
}
  802838:	c9                   	leave  
  802839:	c3                   	ret    

0080283a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80283a:	55                   	push   %ebp
  80283b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80283d:	8b 45 08             	mov    0x8(%ebp),%eax
  802840:	6a 00                	push   $0x0
  802842:	6a 00                	push   $0x0
  802844:	6a 00                	push   $0x0
  802846:	6a 00                	push   $0x0
  802848:	50                   	push   %eax
  802849:	6a 1a                	push   $0x1a
  80284b:	e8 53 fd ff ff       	call   8025a3 <syscall>
  802850:	83 c4 18             	add    $0x18,%esp
}
  802853:	90                   	nop
  802854:	c9                   	leave  
  802855:	c3                   	ret    

00802856 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802856:	55                   	push   %ebp
  802857:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802859:	8b 45 08             	mov    0x8(%ebp),%eax
  80285c:	6a 00                	push   $0x0
  80285e:	6a 00                	push   $0x0
  802860:	6a 00                	push   $0x0
  802862:	6a 00                	push   $0x0
  802864:	50                   	push   %eax
  802865:	6a 1b                	push   $0x1b
  802867:	e8 37 fd ff ff       	call   8025a3 <syscall>
  80286c:	83 c4 18             	add    $0x18,%esp
}
  80286f:	c9                   	leave  
  802870:	c3                   	ret    

00802871 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802871:	55                   	push   %ebp
  802872:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802874:	6a 00                	push   $0x0
  802876:	6a 00                	push   $0x0
  802878:	6a 00                	push   $0x0
  80287a:	6a 00                	push   $0x0
  80287c:	6a 00                	push   $0x0
  80287e:	6a 05                	push   $0x5
  802880:	e8 1e fd ff ff       	call   8025a3 <syscall>
  802885:	83 c4 18             	add    $0x18,%esp
}
  802888:	c9                   	leave  
  802889:	c3                   	ret    

0080288a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80288a:	55                   	push   %ebp
  80288b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80288d:	6a 00                	push   $0x0
  80288f:	6a 00                	push   $0x0
  802891:	6a 00                	push   $0x0
  802893:	6a 00                	push   $0x0
  802895:	6a 00                	push   $0x0
  802897:	6a 06                	push   $0x6
  802899:	e8 05 fd ff ff       	call   8025a3 <syscall>
  80289e:	83 c4 18             	add    $0x18,%esp
}
  8028a1:	c9                   	leave  
  8028a2:	c3                   	ret    

008028a3 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8028a3:	55                   	push   %ebp
  8028a4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8028a6:	6a 00                	push   $0x0
  8028a8:	6a 00                	push   $0x0
  8028aa:	6a 00                	push   $0x0
  8028ac:	6a 00                	push   $0x0
  8028ae:	6a 00                	push   $0x0
  8028b0:	6a 07                	push   $0x7
  8028b2:	e8 ec fc ff ff       	call   8025a3 <syscall>
  8028b7:	83 c4 18             	add    $0x18,%esp
}
  8028ba:	c9                   	leave  
  8028bb:	c3                   	ret    

008028bc <sys_exit_env>:


void sys_exit_env(void)
{
  8028bc:	55                   	push   %ebp
  8028bd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8028bf:	6a 00                	push   $0x0
  8028c1:	6a 00                	push   $0x0
  8028c3:	6a 00                	push   $0x0
  8028c5:	6a 00                	push   $0x0
  8028c7:	6a 00                	push   $0x0
  8028c9:	6a 1c                	push   $0x1c
  8028cb:	e8 d3 fc ff ff       	call   8025a3 <syscall>
  8028d0:	83 c4 18             	add    $0x18,%esp
}
  8028d3:	90                   	nop
  8028d4:	c9                   	leave  
  8028d5:	c3                   	ret    

008028d6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8028d6:	55                   	push   %ebp
  8028d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8028d9:	6a 00                	push   $0x0
  8028db:	6a 00                	push   $0x0
  8028dd:	ff 75 10             	pushl  0x10(%ebp)
  8028e0:	ff 75 0c             	pushl  0xc(%ebp)
  8028e3:	ff 75 08             	pushl  0x8(%ebp)
  8028e6:	6a 13                	push   $0x13
  8028e8:	e8 b6 fc ff ff       	call   8025a3 <syscall>
  8028ed:	83 c4 18             	add    $0x18,%esp
	return ;
  8028f0:	90                   	nop
}
  8028f1:	c9                   	leave  
  8028f2:	c3                   	ret    

008028f3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8028f3:	55                   	push   %ebp
  8028f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8028f6:	6a 00                	push   $0x0
  8028f8:	6a 00                	push   $0x0
  8028fa:	6a 00                	push   $0x0
  8028fc:	6a 00                	push   $0x0
  8028fe:	6a 00                	push   $0x0
  802900:	6a 1e                	push   $0x1e
  802902:	e8 9c fc ff ff       	call   8025a3 <syscall>
  802907:	83 c4 18             	add    $0x18,%esp
}
  80290a:	c9                   	leave  
  80290b:	c3                   	ret    

0080290c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80290c:	55                   	push   %ebp
  80290d:	89 e5                	mov    %esp,%ebp
  80290f:	83 ec 04             	sub    $0x4,%esp
  802912:	8b 45 08             	mov    0x8(%ebp),%eax
  802915:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802918:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80291c:	6a 00                	push   $0x0
  80291e:	6a 00                	push   $0x0
  802920:	6a 00                	push   $0x0
  802922:	6a 00                	push   $0x0
  802924:	50                   	push   %eax
  802925:	6a 1f                	push   $0x1f
  802927:	e8 77 fc ff ff       	call   8025a3 <syscall>
  80292c:	83 c4 18             	add    $0x18,%esp
	return ;
  80292f:	90                   	nop
}
  802930:	c9                   	leave  
  802931:	c3                   	ret    

00802932 <rsttst>:
void rsttst()
{
  802932:	55                   	push   %ebp
  802933:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802935:	6a 00                	push   $0x0
  802937:	6a 00                	push   $0x0
  802939:	6a 00                	push   $0x0
  80293b:	6a 00                	push   $0x0
  80293d:	6a 00                	push   $0x0
  80293f:	6a 21                	push   $0x21
  802941:	e8 5d fc ff ff       	call   8025a3 <syscall>
  802946:	83 c4 18             	add    $0x18,%esp
	return ;
  802949:	90                   	nop
}
  80294a:	c9                   	leave  
  80294b:	c3                   	ret    

0080294c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80294c:	55                   	push   %ebp
  80294d:	89 e5                	mov    %esp,%ebp
  80294f:	83 ec 04             	sub    $0x4,%esp
  802952:	8b 45 14             	mov    0x14(%ebp),%eax
  802955:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802958:	8b 55 18             	mov    0x18(%ebp),%edx
  80295b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80295f:	52                   	push   %edx
  802960:	50                   	push   %eax
  802961:	ff 75 10             	pushl  0x10(%ebp)
  802964:	ff 75 0c             	pushl  0xc(%ebp)
  802967:	ff 75 08             	pushl  0x8(%ebp)
  80296a:	6a 20                	push   $0x20
  80296c:	e8 32 fc ff ff       	call   8025a3 <syscall>
  802971:	83 c4 18             	add    $0x18,%esp
	return ;
  802974:	90                   	nop
}
  802975:	c9                   	leave  
  802976:	c3                   	ret    

00802977 <chktst>:
void chktst(uint32 n)
{
  802977:	55                   	push   %ebp
  802978:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	6a 00                	push   $0x0
  802980:	6a 00                	push   $0x0
  802982:	ff 75 08             	pushl  0x8(%ebp)
  802985:	6a 22                	push   $0x22
  802987:	e8 17 fc ff ff       	call   8025a3 <syscall>
  80298c:	83 c4 18             	add    $0x18,%esp
	return ;
  80298f:	90                   	nop
}
  802990:	c9                   	leave  
  802991:	c3                   	ret    

00802992 <inctst>:

void inctst()
{
  802992:	55                   	push   %ebp
  802993:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802995:	6a 00                	push   $0x0
  802997:	6a 00                	push   $0x0
  802999:	6a 00                	push   $0x0
  80299b:	6a 00                	push   $0x0
  80299d:	6a 00                	push   $0x0
  80299f:	6a 23                	push   $0x23
  8029a1:	e8 fd fb ff ff       	call   8025a3 <syscall>
  8029a6:	83 c4 18             	add    $0x18,%esp
	return ;
  8029a9:	90                   	nop
}
  8029aa:	c9                   	leave  
  8029ab:	c3                   	ret    

008029ac <gettst>:
uint32 gettst()
{
  8029ac:	55                   	push   %ebp
  8029ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8029af:	6a 00                	push   $0x0
  8029b1:	6a 00                	push   $0x0
  8029b3:	6a 00                	push   $0x0
  8029b5:	6a 00                	push   $0x0
  8029b7:	6a 00                	push   $0x0
  8029b9:	6a 24                	push   $0x24
  8029bb:	e8 e3 fb ff ff       	call   8025a3 <syscall>
  8029c0:	83 c4 18             	add    $0x18,%esp
}
  8029c3:	c9                   	leave  
  8029c4:	c3                   	ret    

008029c5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8029c5:	55                   	push   %ebp
  8029c6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8029c8:	6a 00                	push   $0x0
  8029ca:	6a 00                	push   $0x0
  8029cc:	6a 00                	push   $0x0
  8029ce:	6a 00                	push   $0x0
  8029d0:	6a 00                	push   $0x0
  8029d2:	6a 25                	push   $0x25
  8029d4:	e8 ca fb ff ff       	call   8025a3 <syscall>
  8029d9:	83 c4 18             	add    $0x18,%esp
  8029dc:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8029e1:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8029e6:	c9                   	leave  
  8029e7:	c3                   	ret    

008029e8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8029e8:	55                   	push   %ebp
  8029e9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8029eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ee:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8029f3:	6a 00                	push   $0x0
  8029f5:	6a 00                	push   $0x0
  8029f7:	6a 00                	push   $0x0
  8029f9:	6a 00                	push   $0x0
  8029fb:	ff 75 08             	pushl  0x8(%ebp)
  8029fe:	6a 26                	push   $0x26
  802a00:	e8 9e fb ff ff       	call   8025a3 <syscall>
  802a05:	83 c4 18             	add    $0x18,%esp
	return ;
  802a08:	90                   	nop
}
  802a09:	c9                   	leave  
  802a0a:	c3                   	ret    

00802a0b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802a0b:	55                   	push   %ebp
  802a0c:	89 e5                	mov    %esp,%ebp
  802a0e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802a0f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a12:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a15:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a18:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1b:	6a 00                	push   $0x0
  802a1d:	53                   	push   %ebx
  802a1e:	51                   	push   %ecx
  802a1f:	52                   	push   %edx
  802a20:	50                   	push   %eax
  802a21:	6a 27                	push   $0x27
  802a23:	e8 7b fb ff ff       	call   8025a3 <syscall>
  802a28:	83 c4 18             	add    $0x18,%esp
}
  802a2b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802a2e:	c9                   	leave  
  802a2f:	c3                   	ret    

00802a30 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802a30:	55                   	push   %ebp
  802a31:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802a33:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a36:	8b 45 08             	mov    0x8(%ebp),%eax
  802a39:	6a 00                	push   $0x0
  802a3b:	6a 00                	push   $0x0
  802a3d:	6a 00                	push   $0x0
  802a3f:	52                   	push   %edx
  802a40:	50                   	push   %eax
  802a41:	6a 28                	push   $0x28
  802a43:	e8 5b fb ff ff       	call   8025a3 <syscall>
  802a48:	83 c4 18             	add    $0x18,%esp
}
  802a4b:	c9                   	leave  
  802a4c:	c3                   	ret    

00802a4d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802a4d:	55                   	push   %ebp
  802a4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802a50:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802a53:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a56:	8b 45 08             	mov    0x8(%ebp),%eax
  802a59:	6a 00                	push   $0x0
  802a5b:	51                   	push   %ecx
  802a5c:	ff 75 10             	pushl  0x10(%ebp)
  802a5f:	52                   	push   %edx
  802a60:	50                   	push   %eax
  802a61:	6a 29                	push   $0x29
  802a63:	e8 3b fb ff ff       	call   8025a3 <syscall>
  802a68:	83 c4 18             	add    $0x18,%esp
}
  802a6b:	c9                   	leave  
  802a6c:	c3                   	ret    

00802a6d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802a6d:	55                   	push   %ebp
  802a6e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802a70:	6a 00                	push   $0x0
  802a72:	6a 00                	push   $0x0
  802a74:	ff 75 10             	pushl  0x10(%ebp)
  802a77:	ff 75 0c             	pushl  0xc(%ebp)
  802a7a:	ff 75 08             	pushl  0x8(%ebp)
  802a7d:	6a 12                	push   $0x12
  802a7f:	e8 1f fb ff ff       	call   8025a3 <syscall>
  802a84:	83 c4 18             	add    $0x18,%esp
	return ;
  802a87:	90                   	nop
}
  802a88:	c9                   	leave  
  802a89:	c3                   	ret    

00802a8a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802a8a:	55                   	push   %ebp
  802a8b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802a8d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a90:	8b 45 08             	mov    0x8(%ebp),%eax
  802a93:	6a 00                	push   $0x0
  802a95:	6a 00                	push   $0x0
  802a97:	6a 00                	push   $0x0
  802a99:	52                   	push   %edx
  802a9a:	50                   	push   %eax
  802a9b:	6a 2a                	push   $0x2a
  802a9d:	e8 01 fb ff ff       	call   8025a3 <syscall>
  802aa2:	83 c4 18             	add    $0x18,%esp
	return;
  802aa5:	90                   	nop
}
  802aa6:	c9                   	leave  
  802aa7:	c3                   	ret    

00802aa8 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802aa8:	55                   	push   %ebp
  802aa9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802aab:	6a 00                	push   $0x0
  802aad:	6a 00                	push   $0x0
  802aaf:	6a 00                	push   $0x0
  802ab1:	6a 00                	push   $0x0
  802ab3:	6a 00                	push   $0x0
  802ab5:	6a 2b                	push   $0x2b
  802ab7:	e8 e7 fa ff ff       	call   8025a3 <syscall>
  802abc:	83 c4 18             	add    $0x18,%esp
}
  802abf:	c9                   	leave  
  802ac0:	c3                   	ret    

00802ac1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802ac1:	55                   	push   %ebp
  802ac2:	89 e5                	mov    %esp,%ebp
  802ac4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802ac7:	83 ec 04             	sub    $0x4,%esp
  802aca:	68 20 3f 80 00       	push   $0x803f20
  802acf:	68 0a 01 00 00       	push   $0x10a
  802ad4:	68 30 3f 80 00       	push   $0x803f30
  802ad9:	e8 81 df ff ff       	call   800a5f <_panic>

00802ade <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802ade:	55                   	push   %ebp
  802adf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802ae1:	6a 00                	push   $0x0
  802ae3:	6a 00                	push   $0x0
  802ae5:	6a 00                	push   $0x0
  802ae7:	ff 75 0c             	pushl  0xc(%ebp)
  802aea:	ff 75 08             	pushl  0x8(%ebp)
  802aed:	6a 33                	push   $0x33
  802aef:	e8 af fa ff ff       	call   8025a3 <syscall>
  802af4:	83 c4 18             	add    $0x18,%esp
	return;
  802af7:	90                   	nop
}
  802af8:	c9                   	leave  
  802af9:	c3                   	ret    

00802afa <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802afa:	55                   	push   %ebp
  802afb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802afd:	6a 00                	push   $0x0
  802aff:	6a 00                	push   $0x0
  802b01:	6a 00                	push   $0x0
  802b03:	ff 75 0c             	pushl  0xc(%ebp)
  802b06:	ff 75 08             	pushl  0x8(%ebp)
  802b09:	6a 34                	push   $0x34
  802b0b:	e8 93 fa ff ff       	call   8025a3 <syscall>
  802b10:	83 c4 18             	add    $0x18,%esp
	return ;
  802b13:	90                   	nop
}
  802b14:	c9                   	leave  
  802b15:	c3                   	ret    

00802b16 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802b16:	55                   	push   %ebp
  802b17:	89 e5                	mov    %esp,%ebp
  802b19:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b1c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802b23:	eb 36                	jmp    802b5b <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802b25:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b28:	c1 e0 04             	shl    $0x4,%eax
  802b2b:	05 60 40 80 00       	add    $0x804060,%eax
  802b30:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802b36:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b39:	c1 e0 04             	shl    $0x4,%eax
  802b3c:	05 64 40 80 00       	add    $0x804064,%eax
  802b41:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802b47:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b4a:	c1 e0 04             	shl    $0x4,%eax
  802b4d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b52:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b58:	ff 45 fc             	incl   -0x4(%ebp)
  802b5b:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802b5f:	7e c4                	jle    802b25 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802b61:	90                   	nop
  802b62:	c9                   	leave  
  802b63:	c3                   	ret    

00802b64 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802b64:	55                   	push   %ebp
  802b65:	89 e5                	mov    %esp,%ebp
  802b67:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802b6a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802b71:	eb 24                	jmp    802b97 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802b73:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b76:	c1 e0 04             	shl    $0x4,%eax
  802b79:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b7e:	8b 00                	mov    (%eax),%eax
  802b80:	83 ec 04             	sub    $0x4,%esp
  802b83:	50                   	push   %eax
  802b84:	ff 75 f4             	pushl  -0xc(%ebp)
  802b87:	68 40 3f 80 00       	push   $0x803f40
  802b8c:	e8 9c e1 ff ff       	call   800d2d <cprintf>
  802b91:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802b94:	ff 45 f4             	incl   -0xc(%ebp)
  802b97:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802b9b:	7e d6                	jle    802b73 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802b9d:	90                   	nop
  802b9e:	c9                   	leave  
  802b9f:	c3                   	ret    

00802ba0 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802ba0:	55                   	push   %ebp
  802ba1:	89 e5                	mov    %esp,%ebp
  802ba3:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802ba6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802baa:	75 07                	jne    802bb3 <get_block_size+0x13>
			return 0;
  802bac:	b8 00 00 00 00       	mov    $0x0,%eax
  802bb1:	eb 1c                	jmp    802bcf <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802bb3:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb6:	83 e8 0a             	sub    $0xa,%eax
  802bb9:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802bbc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bbf:	8a 00                	mov    (%eax),%al
  802bc1:	0f b6 c0             	movzbl %al,%eax
  802bc4:	ba 01 00 00 00       	mov    $0x1,%edx
  802bc9:	88 c1                	mov    %al,%cl
  802bcb:	d3 e2                	shl    %cl,%edx
  802bcd:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802bcf:	c9                   	leave  
  802bd0:	c3                   	ret    

00802bd1 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802bd1:	55                   	push   %ebp
  802bd2:	89 e5                	mov    %esp,%ebp
  802bd4:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802bd7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bdb:	75 0a                	jne    802be7 <alloc_block+0x16>
			return NULL;
  802bdd:	b8 00 00 00 00       	mov    $0x0,%eax
  802be2:	e9 b7 02 00 00       	jmp    802e9e <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802be7:	8b 45 08             	mov    0x8(%ebp),%eax
  802bea:	83 c0 0a             	add    $0xa,%eax
  802bed:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802bf0:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802bf7:	eb 03                	jmp    802bfc <alloc_block+0x2b>
		{
			target_level++;
  802bf9:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802bfc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bff:	ba 01 00 00 00       	mov    $0x1,%edx
  802c04:	88 c1                	mov    %al,%cl
  802c06:	d3 e2                	shl    %cl,%edx
  802c08:	89 d0                	mov    %edx,%eax
  802c0a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c0d:	72 ea                	jb     802bf9 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  802c0f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c13:	7e 0a                	jle    802c1f <alloc_block+0x4e>
			return NULL;
  802c15:	b8 00 00 00 00       	mov    $0x0,%eax
  802c1a:	e9 7f 02 00 00       	jmp    802e9e <alloc_block+0x2cd>

		int current_level = target_level;
  802c1f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c22:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802c25:	eb 03                	jmp    802c2a <alloc_block+0x59>
		{
			current_level++;
  802c27:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802c2a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c2e:	7f 11                	jg     802c41 <alloc_block+0x70>
  802c30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c33:	c1 e0 04             	shl    $0x4,%eax
  802c36:	05 60 40 80 00       	add    $0x804060,%eax
  802c3b:	8b 00                	mov    (%eax),%eax
  802c3d:	85 c0                	test   %eax,%eax
  802c3f:	74 e6                	je     802c27 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802c41:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c45:	0f 8e 94 00 00 00    	jle    802cdf <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802c4b:	e8 09 f2 ff ff       	call   801e59 <create_buddy_space>
  802c50:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802c53:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802c57:	75 0a                	jne    802c63 <alloc_block+0x92>
				return NULL;
  802c59:	b8 00 00 00 00       	mov    $0x0,%eax
  802c5e:	e9 3b 02 00 00       	jmp    802e9e <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802c63:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c66:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802c69:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c6c:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802c6f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c72:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802c76:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802c7a:	75 14                	jne    802c90 <alloc_block+0xbf>
  802c7c:	83 ec 04             	sub    $0x4,%esp
  802c7f:	68 50 3f 80 00       	push   $0x803f50
  802c84:	6a 5b                	push   $0x5b
  802c86:	68 73 3f 80 00       	push   $0x803f73
  802c8b:	e8 cf dd ff ff       	call   800a5f <_panic>
  802c90:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802c96:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c99:	89 50 02             	mov    %edx,0x2(%eax)
  802c9c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c9f:	8b 40 02             	mov    0x2(%eax),%eax
  802ca2:	85 c0                	test   %eax,%eax
  802ca4:	74 0d                	je     802cb3 <alloc_block+0xe2>
  802ca6:	a1 10 41 80 00       	mov    0x804110,%eax
  802cab:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802cae:	89 50 06             	mov    %edx,0x6(%eax)
  802cb1:	eb 08                	jmp    802cbb <alloc_block+0xea>
  802cb3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cb6:	a3 14 41 80 00       	mov    %eax,0x804114
  802cbb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cbe:	a3 10 41 80 00       	mov    %eax,0x804110
  802cc3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cc6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ccd:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802cd2:	40                   	inc    %eax
  802cd3:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802cd8:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802cdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ce2:	c1 e0 04             	shl    $0x4,%eax
  802ce5:	05 60 40 80 00       	add    $0x804060,%eax
  802cea:	8b 00                	mov    (%eax),%eax
  802cec:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802cef:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802cf3:	75 14                	jne    802d09 <alloc_block+0x138>
  802cf5:	83 ec 04             	sub    $0x4,%esp
  802cf8:	68 8b 3f 80 00       	push   $0x803f8b
  802cfd:	6a 60                	push   $0x60
  802cff:	68 73 3f 80 00       	push   $0x803f73
  802d04:	e8 56 dd ff ff       	call   800a5f <_panic>
  802d09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d0c:	8b 40 02             	mov    0x2(%eax),%eax
  802d0f:	85 c0                	test   %eax,%eax
  802d11:	74 11                	je     802d24 <alloc_block+0x153>
  802d13:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d16:	8b 40 02             	mov    0x2(%eax),%eax
  802d19:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d1c:	8b 52 06             	mov    0x6(%edx),%edx
  802d1f:	89 50 06             	mov    %edx,0x6(%eax)
  802d22:	eb 14                	jmp    802d38 <alloc_block+0x167>
  802d24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d27:	8b 40 06             	mov    0x6(%eax),%eax
  802d2a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d2d:	c1 e2 04             	shl    $0x4,%edx
  802d30:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d36:	89 02                	mov    %eax,(%edx)
  802d38:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d3b:	8b 40 06             	mov    0x6(%eax),%eax
  802d3e:	85 c0                	test   %eax,%eax
  802d40:	74 11                	je     802d53 <alloc_block+0x182>
  802d42:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d45:	8b 40 06             	mov    0x6(%eax),%eax
  802d48:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d4b:	8b 52 02             	mov    0x2(%edx),%edx
  802d4e:	89 50 02             	mov    %edx,0x2(%eax)
  802d51:	eb 14                	jmp    802d67 <alloc_block+0x196>
  802d53:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d56:	8b 40 02             	mov    0x2(%eax),%eax
  802d59:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d5c:	c1 e2 04             	shl    $0x4,%edx
  802d5f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d65:	89 02                	mov    %eax,(%edx)
  802d67:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d6a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d74:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d7e:	c1 e0 04             	shl    $0x4,%eax
  802d81:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d86:	8b 00                	mov    (%eax),%eax
  802d88:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d8e:	c1 e0 04             	shl    $0x4,%eax
  802d91:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d96:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802d98:	e9 de 00 00 00       	jmp    802e7b <alloc_block+0x2aa>
		{
			current_level--;
  802d9d:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802da0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802da3:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802da6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802da9:	ba 01 00 00 00       	mov    $0x1,%edx
  802dae:	88 c1                	mov    %al,%cl
  802db0:	d3 e2                	shl    %cl,%edx
  802db2:	89 d0                	mov    %edx,%eax
  802db4:	89 c2                	mov    %eax,%edx
  802db6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802db9:	01 d0                	add    %edx,%eax
  802dbb:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802dbe:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802dc1:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802dc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dc7:	88 c2                	mov    %al,%dl
  802dc9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dcc:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802dce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dd1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802dd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dd8:	88 c2                	mov    %al,%dl
  802dda:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ddd:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802ddf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802de2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802de6:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802dea:	75 14                	jne    802e00 <alloc_block+0x22f>
  802dec:	83 ec 04             	sub    $0x4,%esp
  802def:	68 50 3f 80 00       	push   $0x803f50
  802df4:	6a 70                	push   $0x70
  802df6:	68 73 3f 80 00       	push   $0x803f73
  802dfb:	e8 5f dc ff ff       	call   800a5f <_panic>
  802e00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e03:	c1 e0 04             	shl    $0x4,%eax
  802e06:	05 60 40 80 00       	add    $0x804060,%eax
  802e0b:	8b 10                	mov    (%eax),%edx
  802e0d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e10:	89 50 02             	mov    %edx,0x2(%eax)
  802e13:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e16:	8b 40 02             	mov    0x2(%eax),%eax
  802e19:	85 c0                	test   %eax,%eax
  802e1b:	74 15                	je     802e32 <alloc_block+0x261>
  802e1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e20:	c1 e0 04             	shl    $0x4,%eax
  802e23:	05 60 40 80 00       	add    $0x804060,%eax
  802e28:	8b 00                	mov    (%eax),%eax
  802e2a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e2d:	89 50 06             	mov    %edx,0x6(%eax)
  802e30:	eb 11                	jmp    802e43 <alloc_block+0x272>
  802e32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e35:	c1 e0 04             	shl    $0x4,%eax
  802e38:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802e3e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e41:	89 02                	mov    %eax,(%edx)
  802e43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e46:	c1 e0 04             	shl    $0x4,%eax
  802e49:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802e4f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e52:	89 02                	mov    %eax,(%edx)
  802e54:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e57:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e61:	c1 e0 04             	shl    $0x4,%eax
  802e64:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e69:	8b 00                	mov    (%eax),%eax
  802e6b:	8d 50 01             	lea    0x1(%eax),%edx
  802e6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e71:	c1 e0 04             	shl    $0x4,%eax
  802e74:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e79:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802e7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e7e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e81:	0f 8f 16 ff ff ff    	jg     802d9d <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802e87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e8a:	88 c2                	mov    %al,%dl
  802e8c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e8f:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802e91:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e94:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802e98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e9b:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802e9e:	c9                   	leave  
  802e9f:	c3                   	ret    

00802ea0 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ea0:	55                   	push   %ebp
  802ea1:	89 e5                	mov    %esp,%ebp
  802ea3:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802ea6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802eaa:	0f 84 6e 03 00 00    	je     80321e <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb3:	83 e8 0a             	sub    $0xa,%eax
  802eb6:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802eb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ebc:	8a 40 01             	mov    0x1(%eax),%al
  802ebf:	84 c0                	test   %al,%al
  802ec1:	0f 85 5a 03 00 00    	jne    803221 <free_block+0x381>
			return;

		int current_level = block->level;
  802ec7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eca:	8a 00                	mov    (%eax),%al
  802ecc:	0f b6 c0             	movzbl %al,%eax
  802ecf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802ed2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed5:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802ed9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802edc:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802edf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ee2:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802ee5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ee8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802eed:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802ef0:	e9 34 01 00 00       	jmp    803029 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802ef5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef8:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802efb:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802efe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f01:	ba 01 00 00 00       	mov    $0x1,%edx
  802f06:	88 c1                	mov    %al,%cl
  802f08:	d3 e2                	shl    %cl,%edx
  802f0a:	89 d0                	mov    %edx,%eax
  802f0c:	33 45 e0             	xor    -0x20(%ebp),%eax
  802f0f:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802f12:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f15:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802f18:	01 d0                	add    %edx,%eax
  802f1a:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802f1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f20:	05 00 10 00 00       	add    $0x1000,%eax
  802f25:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802f28:	0f 86 07 01 00 00    	jbe    803035 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802f2e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f31:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802f34:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f37:	8a 40 01             	mov    0x1(%eax),%al
  802f3a:	84 c0                	test   %al,%al
  802f3c:	0f 84 f4 00 00 00    	je     803036 <free_block+0x196>
  802f42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f45:	8a 00                	mov    (%eax),%al
  802f47:	0f b6 c0             	movzbl %al,%eax
  802f4a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f4d:	0f 85 e3 00 00 00    	jne    803036 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802f53:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802f57:	75 17                	jne    802f70 <free_block+0xd0>
  802f59:	83 ec 04             	sub    $0x4,%esp
  802f5c:	68 8b 3f 80 00       	push   $0x803f8b
  802f61:	68 9f 00 00 00       	push   $0x9f
  802f66:	68 73 3f 80 00       	push   $0x803f73
  802f6b:	e8 ef da ff ff       	call   800a5f <_panic>
  802f70:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f73:	8b 40 02             	mov    0x2(%eax),%eax
  802f76:	85 c0                	test   %eax,%eax
  802f78:	74 11                	je     802f8b <free_block+0xeb>
  802f7a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f7d:	8b 40 02             	mov    0x2(%eax),%eax
  802f80:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802f83:	8b 52 06             	mov    0x6(%edx),%edx
  802f86:	89 50 06             	mov    %edx,0x6(%eax)
  802f89:	eb 14                	jmp    802f9f <free_block+0xff>
  802f8b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f8e:	8b 40 06             	mov    0x6(%eax),%eax
  802f91:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f94:	c1 e2 04             	shl    $0x4,%edx
  802f97:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802f9d:	89 02                	mov    %eax,(%edx)
  802f9f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fa2:	8b 40 06             	mov    0x6(%eax),%eax
  802fa5:	85 c0                	test   %eax,%eax
  802fa7:	74 11                	je     802fba <free_block+0x11a>
  802fa9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fac:	8b 40 06             	mov    0x6(%eax),%eax
  802faf:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802fb2:	8b 52 02             	mov    0x2(%edx),%edx
  802fb5:	89 50 02             	mov    %edx,0x2(%eax)
  802fb8:	eb 14                	jmp    802fce <free_block+0x12e>
  802fba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fbd:	8b 40 02             	mov    0x2(%eax),%eax
  802fc0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fc3:	c1 e2 04             	shl    $0x4,%edx
  802fc6:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802fcc:	89 02                	mov    %eax,(%edx)
  802fce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fd1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fd8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fdb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fe2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe5:	c1 e0 04             	shl    $0x4,%eax
  802fe8:	05 6c 40 80 00       	add    $0x80406c,%eax
  802fed:	8b 00                	mov    (%eax),%eax
  802fef:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ff2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff5:	c1 e0 04             	shl    $0x4,%eax
  802ff8:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ffd:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802fff:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803002:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803005:	39 c2                	cmp    %eax,%edx
  803007:	73 06                	jae    80300f <free_block+0x16f>
				{
					block = buddy;
  803009:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80300c:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80300f:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  803012:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803015:	88 c2                	mov    %al,%dl
  803017:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80301a:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80301c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80301f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  803023:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803026:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  803029:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80302d:	0f 8e c2 fe ff ff    	jle    802ef5 <free_block+0x55>
  803033:	eb 01                	jmp    803036 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  803035:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  803036:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80303a:	0f 85 44 01 00 00    	jne    803184 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  803040:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803043:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803046:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803049:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80304c:	80 f4 08             	xor    $0x8,%ah
  80304f:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803052:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803055:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803058:	01 d0                	add    %edx,%eax
  80305a:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80305d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803060:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  803063:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803066:	8a 40 01             	mov    0x1(%eax),%al
  803069:	84 c0                	test   %al,%al
  80306b:	0f 84 a9 00 00 00    	je     80311a <free_block+0x27a>
  803071:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803074:	8a 00                	mov    (%eax),%al
  803076:	3c 0b                	cmp    $0xb,%al
  803078:	0f 85 9c 00 00 00    	jne    80311a <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  80307e:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803082:	75 17                	jne    80309b <free_block+0x1fb>
  803084:	83 ec 04             	sub    $0x4,%esp
  803087:	68 8b 3f 80 00       	push   $0x803f8b
  80308c:	68 bb 00 00 00       	push   $0xbb
  803091:	68 73 3f 80 00       	push   $0x803f73
  803096:	e8 c4 d9 ff ff       	call   800a5f <_panic>
  80309b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80309e:	8b 40 02             	mov    0x2(%eax),%eax
  8030a1:	85 c0                	test   %eax,%eax
  8030a3:	74 11                	je     8030b6 <free_block+0x216>
  8030a5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030a8:	8b 40 02             	mov    0x2(%eax),%eax
  8030ab:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8030ae:	8b 52 06             	mov    0x6(%edx),%edx
  8030b1:	89 50 06             	mov    %edx,0x6(%eax)
  8030b4:	eb 0b                	jmp    8030c1 <free_block+0x221>
  8030b6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030b9:	8b 40 06             	mov    0x6(%eax),%eax
  8030bc:	a3 14 41 80 00       	mov    %eax,0x804114
  8030c1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030c4:	8b 40 06             	mov    0x6(%eax),%eax
  8030c7:	85 c0                	test   %eax,%eax
  8030c9:	74 11                	je     8030dc <free_block+0x23c>
  8030cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030ce:	8b 40 06             	mov    0x6(%eax),%eax
  8030d1:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8030d4:	8b 52 02             	mov    0x2(%edx),%edx
  8030d7:	89 50 02             	mov    %edx,0x2(%eax)
  8030da:	eb 0b                	jmp    8030e7 <free_block+0x247>
  8030dc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030df:	8b 40 02             	mov    0x2(%eax),%eax
  8030e2:	a3 10 41 80 00       	mov    %eax,0x804110
  8030e7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030ea:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030f1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030f4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030fb:	a1 1c 41 80 00       	mov    0x80411c,%eax
  803100:	48                   	dec    %eax
  803101:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  803106:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803109:	83 ec 0c             	sub    $0xc,%esp
  80310c:	50                   	push   %eax
  80310d:	e8 11 ee ff ff       	call   801f23 <delete_buddy_space>
  803112:	83 c4 10             	add    $0x10,%esp
  803115:	e9 08 01 00 00       	jmp    803222 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  80311a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80311e:	75 17                	jne    803137 <free_block+0x297>
  803120:	83 ec 04             	sub    $0x4,%esp
  803123:	68 ac 3f 80 00       	push   $0x803fac
  803128:	68 c0 00 00 00       	push   $0xc0
  80312d:	68 73 3f 80 00       	push   $0x803f73
  803132:	e8 28 d9 ff ff       	call   800a5f <_panic>
  803137:	8b 15 14 41 80 00    	mov    0x804114,%edx
  80313d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803140:	89 50 06             	mov    %edx,0x6(%eax)
  803143:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803146:	8b 40 06             	mov    0x6(%eax),%eax
  803149:	85 c0                	test   %eax,%eax
  80314b:	74 0d                	je     80315a <free_block+0x2ba>
  80314d:	a1 14 41 80 00       	mov    0x804114,%eax
  803152:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803155:	89 50 02             	mov    %edx,0x2(%eax)
  803158:	eb 08                	jmp    803162 <free_block+0x2c2>
  80315a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80315d:	a3 10 41 80 00       	mov    %eax,0x804110
  803162:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803165:	a3 14 41 80 00       	mov    %eax,0x804114
  80316a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80316d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803174:	a1 1c 41 80 00       	mov    0x80411c,%eax
  803179:	40                   	inc    %eax
  80317a:	a3 1c 41 80 00       	mov    %eax,0x80411c
  80317f:	e9 9e 00 00 00       	jmp    803222 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  803184:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803188:	75 17                	jne    8031a1 <free_block+0x301>
  80318a:	83 ec 04             	sub    $0x4,%esp
  80318d:	68 ac 3f 80 00       	push   $0x803fac
  803192:	68 c5 00 00 00       	push   $0xc5
  803197:	68 73 3f 80 00       	push   $0x803f73
  80319c:	e8 be d8 ff ff       	call   800a5f <_panic>
  8031a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031a4:	c1 e0 04             	shl    $0x4,%eax
  8031a7:	05 64 40 80 00       	add    $0x804064,%eax
  8031ac:	8b 10                	mov    (%eax),%edx
  8031ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031b1:	89 50 06             	mov    %edx,0x6(%eax)
  8031b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031b7:	8b 40 06             	mov    0x6(%eax),%eax
  8031ba:	85 c0                	test   %eax,%eax
  8031bc:	74 15                	je     8031d3 <free_block+0x333>
  8031be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c1:	c1 e0 04             	shl    $0x4,%eax
  8031c4:	05 64 40 80 00       	add    $0x804064,%eax
  8031c9:	8b 00                	mov    (%eax),%eax
  8031cb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8031ce:	89 50 02             	mov    %edx,0x2(%eax)
  8031d1:	eb 11                	jmp    8031e4 <free_block+0x344>
  8031d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d6:	c1 e0 04             	shl    $0x4,%eax
  8031d9:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8031df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031e2:	89 02                	mov    %eax,(%edx)
  8031e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031e7:	c1 e0 04             	shl    $0x4,%eax
  8031ea:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8031f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031f3:	89 02                	mov    %eax,(%edx)
  8031f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031f8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8031ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803202:	c1 e0 04             	shl    $0x4,%eax
  803205:	05 6c 40 80 00       	add    $0x80406c,%eax
  80320a:	8b 00                	mov    (%eax),%eax
  80320c:	8d 50 01             	lea    0x1(%eax),%edx
  80320f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803212:	c1 e0 04             	shl    $0x4,%eax
  803215:	05 6c 40 80 00       	add    $0x80406c,%eax
  80321a:	89 10                	mov    %edx,(%eax)
  80321c:	eb 04                	jmp    803222 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80321e:	90                   	nop
  80321f:	eb 01                	jmp    803222 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  803221:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  803222:	c9                   	leave  
  803223:	c3                   	ret    

00803224 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803224:	55                   	push   %ebp
  803225:	89 e5                	mov    %esp,%ebp
  803227:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80322a:	83 ec 04             	sub    $0x4,%esp
  80322d:	68 d0 3f 80 00       	push   $0x803fd0
  803232:	68 d6 00 00 00       	push   $0xd6
  803237:	68 73 3f 80 00       	push   $0x803f73
  80323c:	e8 1e d8 ff ff       	call   800a5f <_panic>
  803241:	66 90                	xchg   %ax,%ax
  803243:	90                   	nop

00803244 <__udivdi3>:
  803244:	55                   	push   %ebp
  803245:	57                   	push   %edi
  803246:	56                   	push   %esi
  803247:	53                   	push   %ebx
  803248:	83 ec 1c             	sub    $0x1c,%esp
  80324b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80324f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803253:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803257:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80325b:	89 ca                	mov    %ecx,%edx
  80325d:	89 f8                	mov    %edi,%eax
  80325f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803263:	85 f6                	test   %esi,%esi
  803265:	75 2d                	jne    803294 <__udivdi3+0x50>
  803267:	39 cf                	cmp    %ecx,%edi
  803269:	77 65                	ja     8032d0 <__udivdi3+0x8c>
  80326b:	89 fd                	mov    %edi,%ebp
  80326d:	85 ff                	test   %edi,%edi
  80326f:	75 0b                	jne    80327c <__udivdi3+0x38>
  803271:	b8 01 00 00 00       	mov    $0x1,%eax
  803276:	31 d2                	xor    %edx,%edx
  803278:	f7 f7                	div    %edi
  80327a:	89 c5                	mov    %eax,%ebp
  80327c:	31 d2                	xor    %edx,%edx
  80327e:	89 c8                	mov    %ecx,%eax
  803280:	f7 f5                	div    %ebp
  803282:	89 c1                	mov    %eax,%ecx
  803284:	89 d8                	mov    %ebx,%eax
  803286:	f7 f5                	div    %ebp
  803288:	89 cf                	mov    %ecx,%edi
  80328a:	89 fa                	mov    %edi,%edx
  80328c:	83 c4 1c             	add    $0x1c,%esp
  80328f:	5b                   	pop    %ebx
  803290:	5e                   	pop    %esi
  803291:	5f                   	pop    %edi
  803292:	5d                   	pop    %ebp
  803293:	c3                   	ret    
  803294:	39 ce                	cmp    %ecx,%esi
  803296:	77 28                	ja     8032c0 <__udivdi3+0x7c>
  803298:	0f bd fe             	bsr    %esi,%edi
  80329b:	83 f7 1f             	xor    $0x1f,%edi
  80329e:	75 40                	jne    8032e0 <__udivdi3+0x9c>
  8032a0:	39 ce                	cmp    %ecx,%esi
  8032a2:	72 0a                	jb     8032ae <__udivdi3+0x6a>
  8032a4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8032a8:	0f 87 9e 00 00 00    	ja     80334c <__udivdi3+0x108>
  8032ae:	b8 01 00 00 00       	mov    $0x1,%eax
  8032b3:	89 fa                	mov    %edi,%edx
  8032b5:	83 c4 1c             	add    $0x1c,%esp
  8032b8:	5b                   	pop    %ebx
  8032b9:	5e                   	pop    %esi
  8032ba:	5f                   	pop    %edi
  8032bb:	5d                   	pop    %ebp
  8032bc:	c3                   	ret    
  8032bd:	8d 76 00             	lea    0x0(%esi),%esi
  8032c0:	31 ff                	xor    %edi,%edi
  8032c2:	31 c0                	xor    %eax,%eax
  8032c4:	89 fa                	mov    %edi,%edx
  8032c6:	83 c4 1c             	add    $0x1c,%esp
  8032c9:	5b                   	pop    %ebx
  8032ca:	5e                   	pop    %esi
  8032cb:	5f                   	pop    %edi
  8032cc:	5d                   	pop    %ebp
  8032cd:	c3                   	ret    
  8032ce:	66 90                	xchg   %ax,%ax
  8032d0:	89 d8                	mov    %ebx,%eax
  8032d2:	f7 f7                	div    %edi
  8032d4:	31 ff                	xor    %edi,%edi
  8032d6:	89 fa                	mov    %edi,%edx
  8032d8:	83 c4 1c             	add    $0x1c,%esp
  8032db:	5b                   	pop    %ebx
  8032dc:	5e                   	pop    %esi
  8032dd:	5f                   	pop    %edi
  8032de:	5d                   	pop    %ebp
  8032df:	c3                   	ret    
  8032e0:	bd 20 00 00 00       	mov    $0x20,%ebp
  8032e5:	89 eb                	mov    %ebp,%ebx
  8032e7:	29 fb                	sub    %edi,%ebx
  8032e9:	89 f9                	mov    %edi,%ecx
  8032eb:	d3 e6                	shl    %cl,%esi
  8032ed:	89 c5                	mov    %eax,%ebp
  8032ef:	88 d9                	mov    %bl,%cl
  8032f1:	d3 ed                	shr    %cl,%ebp
  8032f3:	89 e9                	mov    %ebp,%ecx
  8032f5:	09 f1                	or     %esi,%ecx
  8032f7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8032fb:	89 f9                	mov    %edi,%ecx
  8032fd:	d3 e0                	shl    %cl,%eax
  8032ff:	89 c5                	mov    %eax,%ebp
  803301:	89 d6                	mov    %edx,%esi
  803303:	88 d9                	mov    %bl,%cl
  803305:	d3 ee                	shr    %cl,%esi
  803307:	89 f9                	mov    %edi,%ecx
  803309:	d3 e2                	shl    %cl,%edx
  80330b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80330f:	88 d9                	mov    %bl,%cl
  803311:	d3 e8                	shr    %cl,%eax
  803313:	09 c2                	or     %eax,%edx
  803315:	89 d0                	mov    %edx,%eax
  803317:	89 f2                	mov    %esi,%edx
  803319:	f7 74 24 0c          	divl   0xc(%esp)
  80331d:	89 d6                	mov    %edx,%esi
  80331f:	89 c3                	mov    %eax,%ebx
  803321:	f7 e5                	mul    %ebp
  803323:	39 d6                	cmp    %edx,%esi
  803325:	72 19                	jb     803340 <__udivdi3+0xfc>
  803327:	74 0b                	je     803334 <__udivdi3+0xf0>
  803329:	89 d8                	mov    %ebx,%eax
  80332b:	31 ff                	xor    %edi,%edi
  80332d:	e9 58 ff ff ff       	jmp    80328a <__udivdi3+0x46>
  803332:	66 90                	xchg   %ax,%ax
  803334:	8b 54 24 08          	mov    0x8(%esp),%edx
  803338:	89 f9                	mov    %edi,%ecx
  80333a:	d3 e2                	shl    %cl,%edx
  80333c:	39 c2                	cmp    %eax,%edx
  80333e:	73 e9                	jae    803329 <__udivdi3+0xe5>
  803340:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803343:	31 ff                	xor    %edi,%edi
  803345:	e9 40 ff ff ff       	jmp    80328a <__udivdi3+0x46>
  80334a:	66 90                	xchg   %ax,%ax
  80334c:	31 c0                	xor    %eax,%eax
  80334e:	e9 37 ff ff ff       	jmp    80328a <__udivdi3+0x46>
  803353:	90                   	nop

00803354 <__umoddi3>:
  803354:	55                   	push   %ebp
  803355:	57                   	push   %edi
  803356:	56                   	push   %esi
  803357:	53                   	push   %ebx
  803358:	83 ec 1c             	sub    $0x1c,%esp
  80335b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80335f:	8b 74 24 34          	mov    0x34(%esp),%esi
  803363:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803367:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80336b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80336f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803373:	89 f3                	mov    %esi,%ebx
  803375:	89 fa                	mov    %edi,%edx
  803377:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80337b:	89 34 24             	mov    %esi,(%esp)
  80337e:	85 c0                	test   %eax,%eax
  803380:	75 1a                	jne    80339c <__umoddi3+0x48>
  803382:	39 f7                	cmp    %esi,%edi
  803384:	0f 86 a2 00 00 00    	jbe    80342c <__umoddi3+0xd8>
  80338a:	89 c8                	mov    %ecx,%eax
  80338c:	89 f2                	mov    %esi,%edx
  80338e:	f7 f7                	div    %edi
  803390:	89 d0                	mov    %edx,%eax
  803392:	31 d2                	xor    %edx,%edx
  803394:	83 c4 1c             	add    $0x1c,%esp
  803397:	5b                   	pop    %ebx
  803398:	5e                   	pop    %esi
  803399:	5f                   	pop    %edi
  80339a:	5d                   	pop    %ebp
  80339b:	c3                   	ret    
  80339c:	39 f0                	cmp    %esi,%eax
  80339e:	0f 87 ac 00 00 00    	ja     803450 <__umoddi3+0xfc>
  8033a4:	0f bd e8             	bsr    %eax,%ebp
  8033a7:	83 f5 1f             	xor    $0x1f,%ebp
  8033aa:	0f 84 ac 00 00 00    	je     80345c <__umoddi3+0x108>
  8033b0:	bf 20 00 00 00       	mov    $0x20,%edi
  8033b5:	29 ef                	sub    %ebp,%edi
  8033b7:	89 fe                	mov    %edi,%esi
  8033b9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8033bd:	89 e9                	mov    %ebp,%ecx
  8033bf:	d3 e0                	shl    %cl,%eax
  8033c1:	89 d7                	mov    %edx,%edi
  8033c3:	89 f1                	mov    %esi,%ecx
  8033c5:	d3 ef                	shr    %cl,%edi
  8033c7:	09 c7                	or     %eax,%edi
  8033c9:	89 e9                	mov    %ebp,%ecx
  8033cb:	d3 e2                	shl    %cl,%edx
  8033cd:	89 14 24             	mov    %edx,(%esp)
  8033d0:	89 d8                	mov    %ebx,%eax
  8033d2:	d3 e0                	shl    %cl,%eax
  8033d4:	89 c2                	mov    %eax,%edx
  8033d6:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033da:	d3 e0                	shl    %cl,%eax
  8033dc:	89 44 24 04          	mov    %eax,0x4(%esp)
  8033e0:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033e4:	89 f1                	mov    %esi,%ecx
  8033e6:	d3 e8                	shr    %cl,%eax
  8033e8:	09 d0                	or     %edx,%eax
  8033ea:	d3 eb                	shr    %cl,%ebx
  8033ec:	89 da                	mov    %ebx,%edx
  8033ee:	f7 f7                	div    %edi
  8033f0:	89 d3                	mov    %edx,%ebx
  8033f2:	f7 24 24             	mull   (%esp)
  8033f5:	89 c6                	mov    %eax,%esi
  8033f7:	89 d1                	mov    %edx,%ecx
  8033f9:	39 d3                	cmp    %edx,%ebx
  8033fb:	0f 82 87 00 00 00    	jb     803488 <__umoddi3+0x134>
  803401:	0f 84 91 00 00 00    	je     803498 <__umoddi3+0x144>
  803407:	8b 54 24 04          	mov    0x4(%esp),%edx
  80340b:	29 f2                	sub    %esi,%edx
  80340d:	19 cb                	sbb    %ecx,%ebx
  80340f:	89 d8                	mov    %ebx,%eax
  803411:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803415:	d3 e0                	shl    %cl,%eax
  803417:	89 e9                	mov    %ebp,%ecx
  803419:	d3 ea                	shr    %cl,%edx
  80341b:	09 d0                	or     %edx,%eax
  80341d:	89 e9                	mov    %ebp,%ecx
  80341f:	d3 eb                	shr    %cl,%ebx
  803421:	89 da                	mov    %ebx,%edx
  803423:	83 c4 1c             	add    $0x1c,%esp
  803426:	5b                   	pop    %ebx
  803427:	5e                   	pop    %esi
  803428:	5f                   	pop    %edi
  803429:	5d                   	pop    %ebp
  80342a:	c3                   	ret    
  80342b:	90                   	nop
  80342c:	89 fd                	mov    %edi,%ebp
  80342e:	85 ff                	test   %edi,%edi
  803430:	75 0b                	jne    80343d <__umoddi3+0xe9>
  803432:	b8 01 00 00 00       	mov    $0x1,%eax
  803437:	31 d2                	xor    %edx,%edx
  803439:	f7 f7                	div    %edi
  80343b:	89 c5                	mov    %eax,%ebp
  80343d:	89 f0                	mov    %esi,%eax
  80343f:	31 d2                	xor    %edx,%edx
  803441:	f7 f5                	div    %ebp
  803443:	89 c8                	mov    %ecx,%eax
  803445:	f7 f5                	div    %ebp
  803447:	89 d0                	mov    %edx,%eax
  803449:	e9 44 ff ff ff       	jmp    803392 <__umoddi3+0x3e>
  80344e:	66 90                	xchg   %ax,%ax
  803450:	89 c8                	mov    %ecx,%eax
  803452:	89 f2                	mov    %esi,%edx
  803454:	83 c4 1c             	add    $0x1c,%esp
  803457:	5b                   	pop    %ebx
  803458:	5e                   	pop    %esi
  803459:	5f                   	pop    %edi
  80345a:	5d                   	pop    %ebp
  80345b:	c3                   	ret    
  80345c:	3b 04 24             	cmp    (%esp),%eax
  80345f:	72 06                	jb     803467 <__umoddi3+0x113>
  803461:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803465:	77 0f                	ja     803476 <__umoddi3+0x122>
  803467:	89 f2                	mov    %esi,%edx
  803469:	29 f9                	sub    %edi,%ecx
  80346b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80346f:	89 14 24             	mov    %edx,(%esp)
  803472:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803476:	8b 44 24 04          	mov    0x4(%esp),%eax
  80347a:	8b 14 24             	mov    (%esp),%edx
  80347d:	83 c4 1c             	add    $0x1c,%esp
  803480:	5b                   	pop    %ebx
  803481:	5e                   	pop    %esi
  803482:	5f                   	pop    %edi
  803483:	5d                   	pop    %ebp
  803484:	c3                   	ret    
  803485:	8d 76 00             	lea    0x0(%esi),%esi
  803488:	2b 04 24             	sub    (%esp),%eax
  80348b:	19 fa                	sbb    %edi,%edx
  80348d:	89 d1                	mov    %edx,%ecx
  80348f:	89 c6                	mov    %eax,%esi
  803491:	e9 71 ff ff ff       	jmp    803407 <__umoddi3+0xb3>
  803496:	66 90                	xchg   %ax,%ax
  803498:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80349c:	72 ea                	jb     803488 <__umoddi3+0x134>
  80349e:	89 d9                	mov    %ebx,%ecx
  8034a0:	e9 62 ff ff ff       	jmp    803407 <__umoddi3+0xb3>
