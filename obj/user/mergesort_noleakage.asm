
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
  800041:	e8 6b 1f 00 00       	call   801fb1 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 60 2e 80 00       	push   $0x802e60
  80004e:	e8 da 0c 00 00       	call   800d2d <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 62 2e 80 00       	push   $0x802e62
  80005e:	e8 ca 0c 00 00       	call   800d2d <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 78 2e 80 00       	push   $0x802e78
  80006e:	e8 ba 0c 00 00       	call   800d2d <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 62 2e 80 00       	push   $0x802e62
  80007e:	e8 aa 0c 00 00       	call   800d2d <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 60 2e 80 00       	push   $0x802e60
  80008e:	e8 9a 0c 00 00       	call   800d2d <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 90 2e 80 00       	push   $0x802e90
  8000a5:	e8 5c 13 00 00       	call   801406 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000ad:	83 ec 0c             	sub    $0xc,%esp
  8000b0:	68 b0 2e 80 00       	push   $0x802eb0
  8000b5:	e8 73 0c 00 00       	call   800d2d <cprintf>
  8000ba:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000bd:	83 ec 0c             	sub    $0xc,%esp
  8000c0:	68 d2 2e 80 00       	push   $0x802ed2
  8000c5:	e8 63 0c 00 00       	call   800d2d <cprintf>
  8000ca:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000cd:	83 ec 0c             	sub    $0xc,%esp
  8000d0:	68 e0 2e 80 00       	push   $0x802ee0
  8000d5:	e8 53 0c 00 00       	call   800d2d <cprintf>
  8000da:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000dd:	83 ec 0c             	sub    $0xc,%esp
  8000e0:	68 ef 2e 80 00       	push   $0x802eef
  8000e5:	e8 43 0c 00 00       	call   800d2d <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 ff 2e 80 00       	push   $0x802eff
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
  800134:	e8 92 1e 00 00       	call   801fcb <sys_unlock_cons>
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
  800182:	e8 06 1d 00 00       	call   801e8d <malloc>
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
  800200:	68 08 2f 80 00       	push   $0x802f08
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
  80022a:	68 3c 2f 80 00       	push   $0x802f3c
  80022f:	6a 4e                	push   $0x4e
  800231:	68 5e 2f 80 00       	push   $0x802f5e
  800236:	e8 24 08 00 00       	call   800a5f <_panic>
		else
		{
			//sys_lock_cons();
			sys_lock_cons();
  80023b:	e8 71 1d 00 00       	call   801fb1 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 7c 2f 80 00       	push   $0x802f7c
  800248:	e8 e0 0a 00 00       	call   800d2d <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 b0 2f 80 00       	push   $0x802fb0
  800258:	e8 d0 0a 00 00       	call   800d2d <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800260:	83 ec 0c             	sub    $0xc,%esp
  800263:	68 e4 2f 80 00       	push   $0x802fe4
  800268:	e8 c0 0a 00 00       	call   800d2d <cprintf>
  80026d:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800270:	e8 56 1d 00 00       	call   801fcb <sys_unlock_cons>
			//sys_unlock_cons();
		}

		free(Elements) ;
  800275:	83 ec 0c             	sub    $0xc,%esp
  800278:	ff 75 ec             	pushl  -0x14(%ebp)
  80027b:	e8 3b 1c 00 00       	call   801ebb <free>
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
  8002a9:	e8 03 1d 00 00       	call   801fb1 <sys_lock_cons>
		{
			cprintf_colored(TEXT_light_green, "tic = %u - %u\n", tic.hi, tic.low);
  8002ae:	8b 95 e0 fe ff ff    	mov    -0x120(%ebp),%edx
  8002b4:	8b 85 e4 fe ff ff    	mov    -0x11c(%ebp),%eax
  8002ba:	52                   	push   %edx
  8002bb:	50                   	push   %eax
  8002bc:	68 16 30 80 00       	push   $0x803016
  8002c1:	6a 0a                	push   $0xa
  8002c3:	e8 92 0a 00 00       	call   800d5a <cprintf_colored>
  8002c8:	83 c4 10             	add    $0x10,%esp
			cprintf_colored(TEXT_light_red, "toc = %u - %u\n", toc.hi, toc.low);
  8002cb:	8b 95 d8 fe ff ff    	mov    -0x128(%ebp),%edx
  8002d1:	8b 85 dc fe ff ff    	mov    -0x124(%ebp),%eax
  8002d7:	52                   	push   %edx
  8002d8:	50                   	push   %eax
  8002d9:	68 25 30 80 00       	push   $0x803025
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
  8002f1:	68 34 30 80 00       	push   $0x803034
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
  80033c:	e8 8a 1c 00 00       	call   801fcb <sys_unlock_cons>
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
  8004d0:	68 60 2e 80 00       	push   $0x802e60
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
  8004f2:	68 52 30 80 00       	push   $0x803052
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
  800520:	68 57 30 80 00       	push   $0x803057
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
  8005c6:	e8 c2 18 00 00       	call   801e8d <malloc>
  8005cb:	83 c4 10             	add    $0x10,%esp
  8005ce:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//cprintf("allocate RIGHT\n");
	int* Right = malloc(sizeof(int) * rightCapacity);
  8005d1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005d4:	c1 e0 02             	shl    $0x2,%eax
  8005d7:	83 ec 0c             	sub    $0xc,%esp
  8005da:	50                   	push   %eax
  8005db:	e8 ad 18 00 00       	call   801e8d <malloc>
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
  800788:	e8 2e 17 00 00       	call   801ebb <free>
  80078d:	83 c4 10             	add    $0x10,%esp
	//cprintf("free RIGHT\n");
	free(Right);
  800790:	83 ec 0c             	sub    $0xc,%esp
  800793:	ff 75 d4             	pushl  -0x2c(%ebp)
  800796:	e8 20 17 00 00       	call   801ebb <free>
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
  8007b5:	e8 3f 19 00 00       	call   8020f9 <sys_cputc>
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
  8007c6:	e8 cd 17 00 00       	call   801f98 <sys_cgetc>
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
  8007ef:	e8 35 1a 00 00       	call   802229 <sys_getenvindex>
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
  800860:	bb d7 31 80 00       	mov    $0x8031d7,%ebx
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
  800898:	e8 8c 1b 00 00       	call   802429 <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8008a0:	e8 0c 17 00 00       	call   801fb1 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8008a5:	83 ec 0c             	sub    $0xc,%esp
  8008a8:	68 74 30 80 00       	push   $0x803074
  8008ad:	e8 7b 04 00 00       	call   800d2d <cprintf>
  8008b2:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8008b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8008b8:	85 c0                	test   %eax,%eax
  8008ba:	74 58                	je     800914 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8008bc:	e8 86 1b 00 00       	call   802447 <sys_get_optimal_num_faults>
  8008c1:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8008c4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8008ca:	bb 3b 32 80 00       	mov    $0x80323b,%ebx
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
  8008f7:	e8 2d 1b 00 00       	call   802429 <sys_utilities>
  8008fc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008ff:	83 ec 08             	sub    $0x8,%esp
  800902:	ff 75 dc             	pushl  -0x24(%ebp)
  800905:	68 9c 30 80 00       	push   $0x80309c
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
  80092f:	68 c0 30 80 00       	push   $0x8030c0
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
  800960:	68 ec 30 80 00       	push   $0x8030ec
  800965:	e8 c3 03 00 00       	call   800d2d <cprintf>
  80096a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80096d:	a1 24 40 80 00       	mov    0x804024,%eax
  800972:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800978:	83 ec 08             	sub    $0x8,%esp
  80097b:	50                   	push   %eax
  80097c:	68 49 31 80 00       	push   $0x803149
  800981:	e8 a7 03 00 00       	call   800d2d <cprintf>
  800986:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800989:	83 ec 0c             	sub    $0xc,%esp
  80098c:	68 62 31 80 00       	push   $0x803162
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
  8009ba:	68 7e 31 80 00       	push   $0x80317e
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
  8009d3:	68 8d 31 80 00       	push   $0x80318d
  8009d8:	e8 50 03 00 00       	call   800d2d <cprintf>
  8009dd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8009e0:	a1 24 40 80 00       	mov    0x804024,%eax
  8009e5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8009eb:	83 ec 08             	sub    $0x8,%esp
  8009ee:	50                   	push   %eax
  8009ef:	68 94 31 80 00       	push   $0x803194
  8009f4:	e8 34 03 00 00       	call   800d2d <cprintf>
  8009f9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8009fc:	a1 24 40 80 00       	mov    0x804024,%eax
  800a01:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800a07:	83 ec 08             	sub    $0x8,%esp
  800a0a:	50                   	push   %eax
  800a0b:	68 b4 31 80 00       	push   $0x8031b4
  800a10:	e8 18 03 00 00       	call   800d2d <cprintf>
  800a15:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800a18:	83 ec 0c             	sub    $0xc,%esp
  800a1b:	68 74 30 80 00       	push   $0x803074
  800a20:	e8 08 03 00 00       	call   800d2d <cprintf>
  800a25:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800a28:	e8 9e 15 00 00       	call   801fcb <sys_unlock_cons>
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
  800a46:	e8 aa 17 00 00       	call   8021f5 <sys_destroy_env>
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
  800a57:	e8 ff 17 00 00       	call   80225b <sys_exit_env>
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
  800a80:	68 a0 32 80 00       	push   $0x8032a0
  800a85:	e8 a3 02 00 00       	call   800d2d <cprintf>
  800a8a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a8d:	a1 04 40 80 00       	mov    0x804004,%eax
  800a92:	83 ec 0c             	sub    $0xc,%esp
  800a95:	ff 75 0c             	pushl  0xc(%ebp)
  800a98:	ff 75 08             	pushl  0x8(%ebp)
  800a9b:	50                   	push   %eax
  800a9c:	68 a8 32 80 00       	push   $0x8032a8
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
  800ac2:	68 d0 32 80 00       	push   $0x8032d0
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
  800af1:	68 d4 32 80 00       	push   $0x8032d4
  800af6:	6a 26                	push   $0x26
  800af8:	68 20 33 80 00       	push   $0x803320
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
  800bc6:	68 2c 33 80 00       	push   $0x80332c
  800bcb:	6a 3a                	push   $0x3a
  800bcd:	68 20 33 80 00       	push   $0x803320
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
  800c39:	68 80 33 80 00       	push   $0x803380
  800c3e:	6a 44                	push   $0x44
  800c40:	68 20 33 80 00       	push   $0x803320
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
  800c98:	e8 d0 12 00 00       	call   801f6d <sys_cputs>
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
  800d16:	e8 52 12 00 00       	call   801f6d <sys_cputs>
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
  800da5:	e8 07 12 00 00       	call   801fb1 <sys_lock_cons>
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
  800dc5:	e8 01 12 00 00       	call   801fcb <sys_unlock_cons>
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
  800e0f:	e8 cc 1d 00 00       	call   802be0 <__udivdi3>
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
  800e5f:	e8 8c 1e 00 00       	call   802cf0 <__umoddi3>
  800e64:	83 c4 10             	add    $0x10,%esp
  800e67:	05 f4 35 80 00       	add    $0x8035f4,%eax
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
  800fba:	8b 04 85 18 36 80 00 	mov    0x803618(,%eax,4),%eax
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
  80109b:	8b 34 9d 60 34 80 00 	mov    0x803460(,%ebx,4),%esi
  8010a2:	85 f6                	test   %esi,%esi
  8010a4:	75 19                	jne    8010bf <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010a6:	53                   	push   %ebx
  8010a7:	68 05 36 80 00       	push   $0x803605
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
  8010c0:	68 0e 36 80 00       	push   $0x80360e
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
  8010ed:	be 11 36 80 00       	mov    $0x803611,%esi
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
  801418:	68 88 37 80 00       	push   $0x803788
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
  80145a:	68 8b 37 80 00       	push   $0x80378b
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
  80150b:	e8 a1 0a 00 00       	call   801fb1 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801510:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801514:	74 13                	je     801529 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801516:	83 ec 08             	sub    $0x8,%esp
  801519:	ff 75 08             	pushl  0x8(%ebp)
  80151c:	68 88 37 80 00       	push   $0x803788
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
  80155e:	68 8b 37 80 00       	push   $0x80378b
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
  801606:	e8 c0 09 00 00       	call   801fcb <sys_unlock_cons>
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
  801e29:	e8 87 06 00 00       	call   8024b5 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e2e:	e8 31 05 00 00       	call   802364 <sys_get_uheap_strategy>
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
  801e5c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801e5f:	83 ec 04             	sub    $0x4,%esp
  801e62:	68 9c 37 80 00       	push   $0x80379c
  801e67:	6a 25                	push   $0x25
  801e69:	68 cd 37 80 00       	push   $0x8037cd
  801e6e:	e8 ec eb ff ff       	call   800a5f <_panic>

00801e73 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801e73:	55                   	push   %ebp
  801e74:	89 e5                	mov    %esp,%ebp
  801e76:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801e79:	83 ec 04             	sub    $0x4,%esp
  801e7c:	68 dc 37 80 00       	push   $0x8037dc
  801e81:	6a 2f                	push   $0x2f
  801e83:	68 cd 37 80 00       	push   $0x8037cd
  801e88:	e8 d2 eb ff ff       	call   800a5f <_panic>

00801e8d <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e8d:	55                   	push   %ebp
  801e8e:	89 e5                	mov    %esp,%ebp
  801e90:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e93:	e8 82 ff ff ff       	call   801e1a <uheap_init>
	if (size == 0) return NULL ;
  801e98:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e9c:	75 07                	jne    801ea5 <malloc+0x18>
  801e9e:	b8 00 00 00 00       	mov    $0x0,%eax
  801ea3:	eb 14                	jmp    801eb9 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801ea5:	83 ec 04             	sub    $0x4,%esp
  801ea8:	68 10 38 80 00       	push   $0x803810
  801ead:	6a 43                	push   $0x43
  801eaf:	68 cd 37 80 00       	push   $0x8037cd
  801eb4:	e8 a6 eb ff ff       	call   800a5f <_panic>
}
  801eb9:	c9                   	leave  
  801eba:	c3                   	ret    

00801ebb <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801ebb:	55                   	push   %ebp
  801ebc:	89 e5                	mov    %esp,%ebp
  801ebe:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801ec1:	83 ec 04             	sub    $0x4,%esp
  801ec4:	68 38 38 80 00       	push   $0x803838
  801ec9:	6a 4e                	push   $0x4e
  801ecb:	68 cd 37 80 00       	push   $0x8037cd
  801ed0:	e8 8a eb ff ff       	call   800a5f <_panic>

00801ed5 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801ed5:	55                   	push   %ebp
  801ed6:	89 e5                	mov    %esp,%ebp
  801ed8:	83 ec 18             	sub    $0x18,%esp
  801edb:	8b 45 10             	mov    0x10(%ebp),%eax
  801ede:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ee1:	e8 34 ff ff ff       	call   801e1a <uheap_init>
	if (size == 0) return NULL ;
  801ee6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801eea:	75 07                	jne    801ef3 <smalloc+0x1e>
  801eec:	b8 00 00 00 00       	mov    $0x0,%eax
  801ef1:	eb 14                	jmp    801f07 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801ef3:	83 ec 04             	sub    $0x4,%esp
  801ef6:	68 5c 38 80 00       	push   $0x80385c
  801efb:	6a 5f                	push   $0x5f
  801efd:	68 cd 37 80 00       	push   $0x8037cd
  801f02:	e8 58 eb ff ff       	call   800a5f <_panic>
}
  801f07:	c9                   	leave  
  801f08:	c3                   	ret    

00801f09 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801f09:	55                   	push   %ebp
  801f0a:	89 e5                	mov    %esp,%ebp
  801f0c:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f0f:	e8 06 ff ff ff       	call   801e1a <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801f14:	83 ec 04             	sub    $0x4,%esp
  801f17:	68 84 38 80 00       	push   $0x803884
  801f1c:	6a 6f                	push   $0x6f
  801f1e:	68 cd 37 80 00       	push   $0x8037cd
  801f23:	e8 37 eb ff ff       	call   800a5f <_panic>

00801f28 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801f28:	55                   	push   %ebp
  801f29:	89 e5                	mov    %esp,%ebp
  801f2b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801f2e:	83 ec 04             	sub    $0x4,%esp
  801f31:	68 a8 38 80 00       	push   $0x8038a8
  801f36:	6a 7e                	push   $0x7e
  801f38:	68 cd 37 80 00       	push   $0x8037cd
  801f3d:	e8 1d eb ff ff       	call   800a5f <_panic>

00801f42 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801f42:	55                   	push   %ebp
  801f43:	89 e5                	mov    %esp,%ebp
  801f45:	57                   	push   %edi
  801f46:	56                   	push   %esi
  801f47:	53                   	push   %ebx
  801f48:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f51:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f54:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f57:	8b 7d 18             	mov    0x18(%ebp),%edi
  801f5a:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801f5d:	cd 30                	int    $0x30
  801f5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801f62:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f65:	83 c4 10             	add    $0x10,%esp
  801f68:	5b                   	pop    %ebx
  801f69:	5e                   	pop    %esi
  801f6a:	5f                   	pop    %edi
  801f6b:	5d                   	pop    %ebp
  801f6c:	c3                   	ret    

00801f6d <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801f6d:	55                   	push   %ebp
  801f6e:	89 e5                	mov    %esp,%ebp
  801f70:	83 ec 04             	sub    $0x4,%esp
  801f73:	8b 45 10             	mov    0x10(%ebp),%eax
  801f76:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801f79:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f7c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f80:	8b 45 08             	mov    0x8(%ebp),%eax
  801f83:	6a 00                	push   $0x0
  801f85:	51                   	push   %ecx
  801f86:	52                   	push   %edx
  801f87:	ff 75 0c             	pushl  0xc(%ebp)
  801f8a:	50                   	push   %eax
  801f8b:	6a 00                	push   $0x0
  801f8d:	e8 b0 ff ff ff       	call   801f42 <syscall>
  801f92:	83 c4 18             	add    $0x18,%esp
}
  801f95:	90                   	nop
  801f96:	c9                   	leave  
  801f97:	c3                   	ret    

00801f98 <sys_cgetc>:

int
sys_cgetc(void)
{
  801f98:	55                   	push   %ebp
  801f99:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	6a 00                	push   $0x0
  801fa1:	6a 00                	push   $0x0
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 02                	push   $0x2
  801fa7:	e8 96 ff ff ff       	call   801f42 <syscall>
  801fac:	83 c4 18             	add    $0x18,%esp
}
  801faf:	c9                   	leave  
  801fb0:	c3                   	ret    

00801fb1 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801fb1:	55                   	push   %ebp
  801fb2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801fb4:	6a 00                	push   $0x0
  801fb6:	6a 00                	push   $0x0
  801fb8:	6a 00                	push   $0x0
  801fba:	6a 00                	push   $0x0
  801fbc:	6a 00                	push   $0x0
  801fbe:	6a 03                	push   $0x3
  801fc0:	e8 7d ff ff ff       	call   801f42 <syscall>
  801fc5:	83 c4 18             	add    $0x18,%esp
}
  801fc8:	90                   	nop
  801fc9:	c9                   	leave  
  801fca:	c3                   	ret    

00801fcb <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801fcb:	55                   	push   %ebp
  801fcc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801fce:	6a 00                	push   $0x0
  801fd0:	6a 00                	push   $0x0
  801fd2:	6a 00                	push   $0x0
  801fd4:	6a 00                	push   $0x0
  801fd6:	6a 00                	push   $0x0
  801fd8:	6a 04                	push   $0x4
  801fda:	e8 63 ff ff ff       	call   801f42 <syscall>
  801fdf:	83 c4 18             	add    $0x18,%esp
}
  801fe2:	90                   	nop
  801fe3:	c9                   	leave  
  801fe4:	c3                   	ret    

00801fe5 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801fe5:	55                   	push   %ebp
  801fe6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801fe8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801feb:	8b 45 08             	mov    0x8(%ebp),%eax
  801fee:	6a 00                	push   $0x0
  801ff0:	6a 00                	push   $0x0
  801ff2:	6a 00                	push   $0x0
  801ff4:	52                   	push   %edx
  801ff5:	50                   	push   %eax
  801ff6:	6a 08                	push   $0x8
  801ff8:	e8 45 ff ff ff       	call   801f42 <syscall>
  801ffd:	83 c4 18             	add    $0x18,%esp
}
  802000:	c9                   	leave  
  802001:	c3                   	ret    

00802002 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802002:	55                   	push   %ebp
  802003:	89 e5                	mov    %esp,%ebp
  802005:	56                   	push   %esi
  802006:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802007:	8b 75 18             	mov    0x18(%ebp),%esi
  80200a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80200d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802010:	8b 55 0c             	mov    0xc(%ebp),%edx
  802013:	8b 45 08             	mov    0x8(%ebp),%eax
  802016:	56                   	push   %esi
  802017:	53                   	push   %ebx
  802018:	51                   	push   %ecx
  802019:	52                   	push   %edx
  80201a:	50                   	push   %eax
  80201b:	6a 09                	push   $0x9
  80201d:	e8 20 ff ff ff       	call   801f42 <syscall>
  802022:	83 c4 18             	add    $0x18,%esp
}
  802025:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802028:	5b                   	pop    %ebx
  802029:	5e                   	pop    %esi
  80202a:	5d                   	pop    %ebp
  80202b:	c3                   	ret    

0080202c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80202c:	55                   	push   %ebp
  80202d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	ff 75 08             	pushl  0x8(%ebp)
  80203a:	6a 0a                	push   $0xa
  80203c:	e8 01 ff ff ff       	call   801f42 <syscall>
  802041:	83 c4 18             	add    $0x18,%esp
}
  802044:	c9                   	leave  
  802045:	c3                   	ret    

00802046 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802046:	55                   	push   %ebp
  802047:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	6a 00                	push   $0x0
  80204f:	ff 75 0c             	pushl  0xc(%ebp)
  802052:	ff 75 08             	pushl  0x8(%ebp)
  802055:	6a 0b                	push   $0xb
  802057:	e8 e6 fe ff ff       	call   801f42 <syscall>
  80205c:	83 c4 18             	add    $0x18,%esp
}
  80205f:	c9                   	leave  
  802060:	c3                   	ret    

00802061 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802061:	55                   	push   %ebp
  802062:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802064:	6a 00                	push   $0x0
  802066:	6a 00                	push   $0x0
  802068:	6a 00                	push   $0x0
  80206a:	6a 00                	push   $0x0
  80206c:	6a 00                	push   $0x0
  80206e:	6a 0c                	push   $0xc
  802070:	e8 cd fe ff ff       	call   801f42 <syscall>
  802075:	83 c4 18             	add    $0x18,%esp
}
  802078:	c9                   	leave  
  802079:	c3                   	ret    

0080207a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80207a:	55                   	push   %ebp
  80207b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 00                	push   $0x0
  802085:	6a 00                	push   $0x0
  802087:	6a 0d                	push   $0xd
  802089:	e8 b4 fe ff ff       	call   801f42 <syscall>
  80208e:	83 c4 18             	add    $0x18,%esp
}
  802091:	c9                   	leave  
  802092:	c3                   	ret    

00802093 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802093:	55                   	push   %ebp
  802094:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 00                	push   $0x0
  8020a0:	6a 0e                	push   $0xe
  8020a2:	e8 9b fe ff ff       	call   801f42 <syscall>
  8020a7:	83 c4 18             	add    $0x18,%esp
}
  8020aa:	c9                   	leave  
  8020ab:	c3                   	ret    

008020ac <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8020ac:	55                   	push   %ebp
  8020ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8020af:	6a 00                	push   $0x0
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 0f                	push   $0xf
  8020bb:	e8 82 fe ff ff       	call   801f42 <syscall>
  8020c0:	83 c4 18             	add    $0x18,%esp
}
  8020c3:	c9                   	leave  
  8020c4:	c3                   	ret    

008020c5 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8020c5:	55                   	push   %ebp
  8020c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8020c8:	6a 00                	push   $0x0
  8020ca:	6a 00                	push   $0x0
  8020cc:	6a 00                	push   $0x0
  8020ce:	6a 00                	push   $0x0
  8020d0:	ff 75 08             	pushl  0x8(%ebp)
  8020d3:	6a 10                	push   $0x10
  8020d5:	e8 68 fe ff ff       	call   801f42 <syscall>
  8020da:	83 c4 18             	add    $0x18,%esp
}
  8020dd:	c9                   	leave  
  8020de:	c3                   	ret    

008020df <sys_scarce_memory>:

void sys_scarce_memory()
{
  8020df:	55                   	push   %ebp
  8020e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8020e2:	6a 00                	push   $0x0
  8020e4:	6a 00                	push   $0x0
  8020e6:	6a 00                	push   $0x0
  8020e8:	6a 00                	push   $0x0
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 11                	push   $0x11
  8020ee:	e8 4f fe ff ff       	call   801f42 <syscall>
  8020f3:	83 c4 18             	add    $0x18,%esp
}
  8020f6:	90                   	nop
  8020f7:	c9                   	leave  
  8020f8:	c3                   	ret    

008020f9 <sys_cputc>:

void
sys_cputc(const char c)
{
  8020f9:	55                   	push   %ebp
  8020fa:	89 e5                	mov    %esp,%ebp
  8020fc:	83 ec 04             	sub    $0x4,%esp
  8020ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802102:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802105:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802109:	6a 00                	push   $0x0
  80210b:	6a 00                	push   $0x0
  80210d:	6a 00                	push   $0x0
  80210f:	6a 00                	push   $0x0
  802111:	50                   	push   %eax
  802112:	6a 01                	push   $0x1
  802114:	e8 29 fe ff ff       	call   801f42 <syscall>
  802119:	83 c4 18             	add    $0x18,%esp
}
  80211c:	90                   	nop
  80211d:	c9                   	leave  
  80211e:	c3                   	ret    

0080211f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80211f:	55                   	push   %ebp
  802120:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802122:	6a 00                	push   $0x0
  802124:	6a 00                	push   $0x0
  802126:	6a 00                	push   $0x0
  802128:	6a 00                	push   $0x0
  80212a:	6a 00                	push   $0x0
  80212c:	6a 14                	push   $0x14
  80212e:	e8 0f fe ff ff       	call   801f42 <syscall>
  802133:	83 c4 18             	add    $0x18,%esp
}
  802136:	90                   	nop
  802137:	c9                   	leave  
  802138:	c3                   	ret    

00802139 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802139:	55                   	push   %ebp
  80213a:	89 e5                	mov    %esp,%ebp
  80213c:	83 ec 04             	sub    $0x4,%esp
  80213f:	8b 45 10             	mov    0x10(%ebp),%eax
  802142:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802145:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802148:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80214c:	8b 45 08             	mov    0x8(%ebp),%eax
  80214f:	6a 00                	push   $0x0
  802151:	51                   	push   %ecx
  802152:	52                   	push   %edx
  802153:	ff 75 0c             	pushl  0xc(%ebp)
  802156:	50                   	push   %eax
  802157:	6a 15                	push   $0x15
  802159:	e8 e4 fd ff ff       	call   801f42 <syscall>
  80215e:	83 c4 18             	add    $0x18,%esp
}
  802161:	c9                   	leave  
  802162:	c3                   	ret    

00802163 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802163:	55                   	push   %ebp
  802164:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802166:	8b 55 10             	mov    0x10(%ebp),%edx
  802169:	8b 45 0c             	mov    0xc(%ebp),%eax
  80216c:	6a 00                	push   $0x0
  80216e:	6a 00                	push   $0x0
  802170:	52                   	push   %edx
  802171:	50                   	push   %eax
  802172:	ff 75 08             	pushl  0x8(%ebp)
  802175:	6a 16                	push   $0x16
  802177:	e8 c6 fd ff ff       	call   801f42 <syscall>
  80217c:	83 c4 18             	add    $0x18,%esp
}
  80217f:	c9                   	leave  
  802180:	c3                   	ret    

00802181 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802181:	55                   	push   %ebp
  802182:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802184:	8b 55 0c             	mov    0xc(%ebp),%edx
  802187:	8b 45 08             	mov    0x8(%ebp),%eax
  80218a:	6a 00                	push   $0x0
  80218c:	6a 00                	push   $0x0
  80218e:	6a 00                	push   $0x0
  802190:	52                   	push   %edx
  802191:	50                   	push   %eax
  802192:	6a 17                	push   $0x17
  802194:	e8 a9 fd ff ff       	call   801f42 <syscall>
  802199:	83 c4 18             	add    $0x18,%esp
}
  80219c:	c9                   	leave  
  80219d:	c3                   	ret    

0080219e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80219e:	55                   	push   %ebp
  80219f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8021a1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a7:	6a 00                	push   $0x0
  8021a9:	6a 00                	push   $0x0
  8021ab:	6a 00                	push   $0x0
  8021ad:	52                   	push   %edx
  8021ae:	50                   	push   %eax
  8021af:	6a 18                	push   $0x18
  8021b1:	e8 8c fd ff ff       	call   801f42 <syscall>
  8021b6:	83 c4 18             	add    $0x18,%esp
}
  8021b9:	c9                   	leave  
  8021ba:	c3                   	ret    

008021bb <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8021bb:	55                   	push   %ebp
  8021bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8021be:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c1:	6a 00                	push   $0x0
  8021c3:	ff 75 14             	pushl  0x14(%ebp)
  8021c6:	ff 75 10             	pushl  0x10(%ebp)
  8021c9:	ff 75 0c             	pushl  0xc(%ebp)
  8021cc:	50                   	push   %eax
  8021cd:	6a 19                	push   $0x19
  8021cf:	e8 6e fd ff ff       	call   801f42 <syscall>
  8021d4:	83 c4 18             	add    $0x18,%esp
}
  8021d7:	c9                   	leave  
  8021d8:	c3                   	ret    

008021d9 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8021d9:	55                   	push   %ebp
  8021da:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8021dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8021df:	6a 00                	push   $0x0
  8021e1:	6a 00                	push   $0x0
  8021e3:	6a 00                	push   $0x0
  8021e5:	6a 00                	push   $0x0
  8021e7:	50                   	push   %eax
  8021e8:	6a 1a                	push   $0x1a
  8021ea:	e8 53 fd ff ff       	call   801f42 <syscall>
  8021ef:	83 c4 18             	add    $0x18,%esp
}
  8021f2:	90                   	nop
  8021f3:	c9                   	leave  
  8021f4:	c3                   	ret    

008021f5 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8021f5:	55                   	push   %ebp
  8021f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8021f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021fb:	6a 00                	push   $0x0
  8021fd:	6a 00                	push   $0x0
  8021ff:	6a 00                	push   $0x0
  802201:	6a 00                	push   $0x0
  802203:	50                   	push   %eax
  802204:	6a 1b                	push   $0x1b
  802206:	e8 37 fd ff ff       	call   801f42 <syscall>
  80220b:	83 c4 18             	add    $0x18,%esp
}
  80220e:	c9                   	leave  
  80220f:	c3                   	ret    

00802210 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802210:	55                   	push   %ebp
  802211:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802213:	6a 00                	push   $0x0
  802215:	6a 00                	push   $0x0
  802217:	6a 00                	push   $0x0
  802219:	6a 00                	push   $0x0
  80221b:	6a 00                	push   $0x0
  80221d:	6a 05                	push   $0x5
  80221f:	e8 1e fd ff ff       	call   801f42 <syscall>
  802224:	83 c4 18             	add    $0x18,%esp
}
  802227:	c9                   	leave  
  802228:	c3                   	ret    

00802229 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802229:	55                   	push   %ebp
  80222a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80222c:	6a 00                	push   $0x0
  80222e:	6a 00                	push   $0x0
  802230:	6a 00                	push   $0x0
  802232:	6a 00                	push   $0x0
  802234:	6a 00                	push   $0x0
  802236:	6a 06                	push   $0x6
  802238:	e8 05 fd ff ff       	call   801f42 <syscall>
  80223d:	83 c4 18             	add    $0x18,%esp
}
  802240:	c9                   	leave  
  802241:	c3                   	ret    

00802242 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802242:	55                   	push   %ebp
  802243:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802245:	6a 00                	push   $0x0
  802247:	6a 00                	push   $0x0
  802249:	6a 00                	push   $0x0
  80224b:	6a 00                	push   $0x0
  80224d:	6a 00                	push   $0x0
  80224f:	6a 07                	push   $0x7
  802251:	e8 ec fc ff ff       	call   801f42 <syscall>
  802256:	83 c4 18             	add    $0x18,%esp
}
  802259:	c9                   	leave  
  80225a:	c3                   	ret    

0080225b <sys_exit_env>:


void sys_exit_env(void)
{
  80225b:	55                   	push   %ebp
  80225c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80225e:	6a 00                	push   $0x0
  802260:	6a 00                	push   $0x0
  802262:	6a 00                	push   $0x0
  802264:	6a 00                	push   $0x0
  802266:	6a 00                	push   $0x0
  802268:	6a 1c                	push   $0x1c
  80226a:	e8 d3 fc ff ff       	call   801f42 <syscall>
  80226f:	83 c4 18             	add    $0x18,%esp
}
  802272:	90                   	nop
  802273:	c9                   	leave  
  802274:	c3                   	ret    

00802275 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802275:	55                   	push   %ebp
  802276:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802278:	6a 00                	push   $0x0
  80227a:	6a 00                	push   $0x0
  80227c:	ff 75 10             	pushl  0x10(%ebp)
  80227f:	ff 75 0c             	pushl  0xc(%ebp)
  802282:	ff 75 08             	pushl  0x8(%ebp)
  802285:	6a 13                	push   $0x13
  802287:	e8 b6 fc ff ff       	call   801f42 <syscall>
  80228c:	83 c4 18             	add    $0x18,%esp
	return ;
  80228f:	90                   	nop
}
  802290:	c9                   	leave  
  802291:	c3                   	ret    

00802292 <sys_rcr2>:
uint32 sys_rcr2()
{
  802292:	55                   	push   %ebp
  802293:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802295:	6a 00                	push   $0x0
  802297:	6a 00                	push   $0x0
  802299:	6a 00                	push   $0x0
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	6a 1e                	push   $0x1e
  8022a1:	e8 9c fc ff ff       	call   801f42 <syscall>
  8022a6:	83 c4 18             	add    $0x18,%esp
}
  8022a9:	c9                   	leave  
  8022aa:	c3                   	ret    

008022ab <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8022ab:	55                   	push   %ebp
  8022ac:	89 e5                	mov    %esp,%ebp
  8022ae:	83 ec 04             	sub    $0x4,%esp
  8022b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8022b7:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8022bb:	6a 00                	push   $0x0
  8022bd:	6a 00                	push   $0x0
  8022bf:	6a 00                	push   $0x0
  8022c1:	6a 00                	push   $0x0
  8022c3:	50                   	push   %eax
  8022c4:	6a 1f                	push   $0x1f
  8022c6:	e8 77 fc ff ff       	call   801f42 <syscall>
  8022cb:	83 c4 18             	add    $0x18,%esp
	return ;
  8022ce:	90                   	nop
}
  8022cf:	c9                   	leave  
  8022d0:	c3                   	ret    

008022d1 <rsttst>:
void rsttst()
{
  8022d1:	55                   	push   %ebp
  8022d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8022d4:	6a 00                	push   $0x0
  8022d6:	6a 00                	push   $0x0
  8022d8:	6a 00                	push   $0x0
  8022da:	6a 00                	push   $0x0
  8022dc:	6a 00                	push   $0x0
  8022de:	6a 21                	push   $0x21
  8022e0:	e8 5d fc ff ff       	call   801f42 <syscall>
  8022e5:	83 c4 18             	add    $0x18,%esp
	return ;
  8022e8:	90                   	nop
}
  8022e9:	c9                   	leave  
  8022ea:	c3                   	ret    

008022eb <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8022eb:	55                   	push   %ebp
  8022ec:	89 e5                	mov    %esp,%ebp
  8022ee:	83 ec 04             	sub    $0x4,%esp
  8022f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8022f4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8022f7:	8b 55 18             	mov    0x18(%ebp),%edx
  8022fa:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8022fe:	52                   	push   %edx
  8022ff:	50                   	push   %eax
  802300:	ff 75 10             	pushl  0x10(%ebp)
  802303:	ff 75 0c             	pushl  0xc(%ebp)
  802306:	ff 75 08             	pushl  0x8(%ebp)
  802309:	6a 20                	push   $0x20
  80230b:	e8 32 fc ff ff       	call   801f42 <syscall>
  802310:	83 c4 18             	add    $0x18,%esp
	return ;
  802313:	90                   	nop
}
  802314:	c9                   	leave  
  802315:	c3                   	ret    

00802316 <chktst>:
void chktst(uint32 n)
{
  802316:	55                   	push   %ebp
  802317:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802319:	6a 00                	push   $0x0
  80231b:	6a 00                	push   $0x0
  80231d:	6a 00                	push   $0x0
  80231f:	6a 00                	push   $0x0
  802321:	ff 75 08             	pushl  0x8(%ebp)
  802324:	6a 22                	push   $0x22
  802326:	e8 17 fc ff ff       	call   801f42 <syscall>
  80232b:	83 c4 18             	add    $0x18,%esp
	return ;
  80232e:	90                   	nop
}
  80232f:	c9                   	leave  
  802330:	c3                   	ret    

00802331 <inctst>:

void inctst()
{
  802331:	55                   	push   %ebp
  802332:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802334:	6a 00                	push   $0x0
  802336:	6a 00                	push   $0x0
  802338:	6a 00                	push   $0x0
  80233a:	6a 00                	push   $0x0
  80233c:	6a 00                	push   $0x0
  80233e:	6a 23                	push   $0x23
  802340:	e8 fd fb ff ff       	call   801f42 <syscall>
  802345:	83 c4 18             	add    $0x18,%esp
	return ;
  802348:	90                   	nop
}
  802349:	c9                   	leave  
  80234a:	c3                   	ret    

0080234b <gettst>:
uint32 gettst()
{
  80234b:	55                   	push   %ebp
  80234c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80234e:	6a 00                	push   $0x0
  802350:	6a 00                	push   $0x0
  802352:	6a 00                	push   $0x0
  802354:	6a 00                	push   $0x0
  802356:	6a 00                	push   $0x0
  802358:	6a 24                	push   $0x24
  80235a:	e8 e3 fb ff ff       	call   801f42 <syscall>
  80235f:	83 c4 18             	add    $0x18,%esp
}
  802362:	c9                   	leave  
  802363:	c3                   	ret    

00802364 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802364:	55                   	push   %ebp
  802365:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802367:	6a 00                	push   $0x0
  802369:	6a 00                	push   $0x0
  80236b:	6a 00                	push   $0x0
  80236d:	6a 00                	push   $0x0
  80236f:	6a 00                	push   $0x0
  802371:	6a 25                	push   $0x25
  802373:	e8 ca fb ff ff       	call   801f42 <syscall>
  802378:	83 c4 18             	add    $0x18,%esp
  80237b:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802380:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802385:	c9                   	leave  
  802386:	c3                   	ret    

00802387 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802387:	55                   	push   %ebp
  802388:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80238a:	8b 45 08             	mov    0x8(%ebp),%eax
  80238d:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802392:	6a 00                	push   $0x0
  802394:	6a 00                	push   $0x0
  802396:	6a 00                	push   $0x0
  802398:	6a 00                	push   $0x0
  80239a:	ff 75 08             	pushl  0x8(%ebp)
  80239d:	6a 26                	push   $0x26
  80239f:	e8 9e fb ff ff       	call   801f42 <syscall>
  8023a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8023a7:	90                   	nop
}
  8023a8:	c9                   	leave  
  8023a9:	c3                   	ret    

008023aa <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8023aa:	55                   	push   %ebp
  8023ab:	89 e5                	mov    %esp,%ebp
  8023ad:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8023ae:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023b1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ba:	6a 00                	push   $0x0
  8023bc:	53                   	push   %ebx
  8023bd:	51                   	push   %ecx
  8023be:	52                   	push   %edx
  8023bf:	50                   	push   %eax
  8023c0:	6a 27                	push   $0x27
  8023c2:	e8 7b fb ff ff       	call   801f42 <syscall>
  8023c7:	83 c4 18             	add    $0x18,%esp
}
  8023ca:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8023cd:	c9                   	leave  
  8023ce:	c3                   	ret    

008023cf <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8023cf:	55                   	push   %ebp
  8023d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8023d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d8:	6a 00                	push   $0x0
  8023da:	6a 00                	push   $0x0
  8023dc:	6a 00                	push   $0x0
  8023de:	52                   	push   %edx
  8023df:	50                   	push   %eax
  8023e0:	6a 28                	push   $0x28
  8023e2:	e8 5b fb ff ff       	call   801f42 <syscall>
  8023e7:	83 c4 18             	add    $0x18,%esp
}
  8023ea:	c9                   	leave  
  8023eb:	c3                   	ret    

008023ec <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8023ec:	55                   	push   %ebp
  8023ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8023ef:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f8:	6a 00                	push   $0x0
  8023fa:	51                   	push   %ecx
  8023fb:	ff 75 10             	pushl  0x10(%ebp)
  8023fe:	52                   	push   %edx
  8023ff:	50                   	push   %eax
  802400:	6a 29                	push   $0x29
  802402:	e8 3b fb ff ff       	call   801f42 <syscall>
  802407:	83 c4 18             	add    $0x18,%esp
}
  80240a:	c9                   	leave  
  80240b:	c3                   	ret    

0080240c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80240c:	55                   	push   %ebp
  80240d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80240f:	6a 00                	push   $0x0
  802411:	6a 00                	push   $0x0
  802413:	ff 75 10             	pushl  0x10(%ebp)
  802416:	ff 75 0c             	pushl  0xc(%ebp)
  802419:	ff 75 08             	pushl  0x8(%ebp)
  80241c:	6a 12                	push   $0x12
  80241e:	e8 1f fb ff ff       	call   801f42 <syscall>
  802423:	83 c4 18             	add    $0x18,%esp
	return ;
  802426:	90                   	nop
}
  802427:	c9                   	leave  
  802428:	c3                   	ret    

00802429 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802429:	55                   	push   %ebp
  80242a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80242c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80242f:	8b 45 08             	mov    0x8(%ebp),%eax
  802432:	6a 00                	push   $0x0
  802434:	6a 00                	push   $0x0
  802436:	6a 00                	push   $0x0
  802438:	52                   	push   %edx
  802439:	50                   	push   %eax
  80243a:	6a 2a                	push   $0x2a
  80243c:	e8 01 fb ff ff       	call   801f42 <syscall>
  802441:	83 c4 18             	add    $0x18,%esp
	return;
  802444:	90                   	nop
}
  802445:	c9                   	leave  
  802446:	c3                   	ret    

00802447 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802447:	55                   	push   %ebp
  802448:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80244a:	6a 00                	push   $0x0
  80244c:	6a 00                	push   $0x0
  80244e:	6a 00                	push   $0x0
  802450:	6a 00                	push   $0x0
  802452:	6a 00                	push   $0x0
  802454:	6a 2b                	push   $0x2b
  802456:	e8 e7 fa ff ff       	call   801f42 <syscall>
  80245b:	83 c4 18             	add    $0x18,%esp
}
  80245e:	c9                   	leave  
  80245f:	c3                   	ret    

00802460 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802460:	55                   	push   %ebp
  802461:	89 e5                	mov    %esp,%ebp
  802463:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802466:	83 ec 04             	sub    $0x4,%esp
  802469:	68 cc 38 80 00       	push   $0x8038cc
  80246e:	68 0a 01 00 00       	push   $0x10a
  802473:	68 dc 38 80 00       	push   $0x8038dc
  802478:	e8 e2 e5 ff ff       	call   800a5f <_panic>

0080247d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80247d:	55                   	push   %ebp
  80247e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802480:	6a 00                	push   $0x0
  802482:	6a 00                	push   $0x0
  802484:	6a 00                	push   $0x0
  802486:	ff 75 0c             	pushl  0xc(%ebp)
  802489:	ff 75 08             	pushl  0x8(%ebp)
  80248c:	6a 33                	push   $0x33
  80248e:	e8 af fa ff ff       	call   801f42 <syscall>
  802493:	83 c4 18             	add    $0x18,%esp
	return;
  802496:	90                   	nop
}
  802497:	c9                   	leave  
  802498:	c3                   	ret    

00802499 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802499:	55                   	push   %ebp
  80249a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80249c:	6a 00                	push   $0x0
  80249e:	6a 00                	push   $0x0
  8024a0:	6a 00                	push   $0x0
  8024a2:	ff 75 0c             	pushl  0xc(%ebp)
  8024a5:	ff 75 08             	pushl  0x8(%ebp)
  8024a8:	6a 34                	push   $0x34
  8024aa:	e8 93 fa ff ff       	call   801f42 <syscall>
  8024af:	83 c4 18             	add    $0x18,%esp
	return ;
  8024b2:	90                   	nop
}
  8024b3:	c9                   	leave  
  8024b4:	c3                   	ret    

008024b5 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8024b5:	55                   	push   %ebp
  8024b6:	89 e5                	mov    %esp,%ebp
  8024b8:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8024bb:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8024c2:	eb 36                	jmp    8024fa <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8024c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8024c7:	c1 e0 04             	shl    $0x4,%eax
  8024ca:	05 60 40 80 00       	add    $0x804060,%eax
  8024cf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8024d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8024d8:	c1 e0 04             	shl    $0x4,%eax
  8024db:	05 64 40 80 00       	add    $0x804064,%eax
  8024e0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8024e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8024e9:	c1 e0 04             	shl    $0x4,%eax
  8024ec:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024f1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8024f7:	ff 45 fc             	incl   -0x4(%ebp)
  8024fa:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8024fe:	7e c4                	jle    8024c4 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802500:	90                   	nop
  802501:	c9                   	leave  
  802502:	c3                   	ret    

00802503 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802503:	55                   	push   %ebp
  802504:	89 e5                	mov    %esp,%ebp
  802506:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802509:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802510:	eb 24                	jmp    802536 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802512:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802515:	c1 e0 04             	shl    $0x4,%eax
  802518:	05 6c 40 80 00       	add    $0x80406c,%eax
  80251d:	8b 00                	mov    (%eax),%eax
  80251f:	83 ec 04             	sub    $0x4,%esp
  802522:	50                   	push   %eax
  802523:	ff 75 f4             	pushl  -0xc(%ebp)
  802526:	68 ec 38 80 00       	push   $0x8038ec
  80252b:	e8 fd e7 ff ff       	call   800d2d <cprintf>
  802530:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802533:	ff 45 f4             	incl   -0xc(%ebp)
  802536:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80253a:	7e d6                	jle    802512 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80253c:	90                   	nop
  80253d:	c9                   	leave  
  80253e:	c3                   	ret    

0080253f <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80253f:	55                   	push   %ebp
  802540:	89 e5                	mov    %esp,%ebp
  802542:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802545:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802549:	75 07                	jne    802552 <get_block_size+0x13>
			return 0;
  80254b:	b8 00 00 00 00       	mov    $0x0,%eax
  802550:	eb 1c                	jmp    80256e <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802552:	8b 45 08             	mov    0x8(%ebp),%eax
  802555:	83 e8 0a             	sub    $0xa,%eax
  802558:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80255b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80255e:	8a 00                	mov    (%eax),%al
  802560:	0f b6 c0             	movzbl %al,%eax
  802563:	ba 01 00 00 00       	mov    $0x1,%edx
  802568:	88 c1                	mov    %al,%cl
  80256a:	d3 e2                	shl    %cl,%edx
  80256c:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80256e:	c9                   	leave  
  80256f:	c3                   	ret    

00802570 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802570:	55                   	push   %ebp
  802571:	89 e5                	mov    %esp,%ebp
  802573:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802576:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80257a:	75 0a                	jne    802586 <alloc_block+0x16>
			return NULL;
  80257c:	b8 00 00 00 00       	mov    $0x0,%eax
  802581:	e9 b7 02 00 00       	jmp    80283d <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802586:	8b 45 08             	mov    0x8(%ebp),%eax
  802589:	83 c0 0a             	add    $0xa,%eax
  80258c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  80258f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802596:	eb 03                	jmp    80259b <alloc_block+0x2b>
		{
			target_level++;
  802598:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  80259b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80259e:	ba 01 00 00 00       	mov    $0x1,%edx
  8025a3:	88 c1                	mov    %al,%cl
  8025a5:	d3 e2                	shl    %cl,%edx
  8025a7:	89 d0                	mov    %edx,%eax
  8025a9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8025ac:	72 ea                	jb     802598 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8025ae:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8025b2:	7e 0a                	jle    8025be <alloc_block+0x4e>
			return NULL;
  8025b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8025b9:	e9 7f 02 00 00       	jmp    80283d <alloc_block+0x2cd>

		int current_level = target_level;
  8025be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c1:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8025c4:	eb 03                	jmp    8025c9 <alloc_block+0x59>
		{
			current_level++;
  8025c6:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8025c9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8025cd:	7f 11                	jg     8025e0 <alloc_block+0x70>
  8025cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025d2:	c1 e0 04             	shl    $0x4,%eax
  8025d5:	05 60 40 80 00       	add    $0x804060,%eax
  8025da:	8b 00                	mov    (%eax),%eax
  8025dc:	85 c0                	test   %eax,%eax
  8025de:	74 e6                	je     8025c6 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8025e0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8025e4:	0f 8e 94 00 00 00    	jle    80267e <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8025ea:	e8 6a f8 ff ff       	call   801e59 <create_buddy_space>
  8025ef:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8025f2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8025f6:	75 0a                	jne    802602 <alloc_block+0x92>
				return NULL;
  8025f8:	b8 00 00 00 00       	mov    $0x0,%eax
  8025fd:	e9 3b 02 00 00       	jmp    80283d <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802602:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802605:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802608:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80260b:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  80260e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802611:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802615:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802619:	75 14                	jne    80262f <alloc_block+0xbf>
  80261b:	83 ec 04             	sub    $0x4,%esp
  80261e:	68 fc 38 80 00       	push   $0x8038fc
  802623:	6a 5b                	push   $0x5b
  802625:	68 1f 39 80 00       	push   $0x80391f
  80262a:	e8 30 e4 ff ff       	call   800a5f <_panic>
  80262f:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802635:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802638:	89 50 02             	mov    %edx,0x2(%eax)
  80263b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80263e:	8b 40 02             	mov    0x2(%eax),%eax
  802641:	85 c0                	test   %eax,%eax
  802643:	74 0d                	je     802652 <alloc_block+0xe2>
  802645:	a1 10 41 80 00       	mov    0x804110,%eax
  80264a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80264d:	89 50 06             	mov    %edx,0x6(%eax)
  802650:	eb 08                	jmp    80265a <alloc_block+0xea>
  802652:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802655:	a3 14 41 80 00       	mov    %eax,0x804114
  80265a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80265d:	a3 10 41 80 00       	mov    %eax,0x804110
  802662:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802665:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80266c:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802671:	40                   	inc    %eax
  802672:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802677:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  80267e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802681:	c1 e0 04             	shl    $0x4,%eax
  802684:	05 60 40 80 00       	add    $0x804060,%eax
  802689:	8b 00                	mov    (%eax),%eax
  80268b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  80268e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802692:	75 14                	jne    8026a8 <alloc_block+0x138>
  802694:	83 ec 04             	sub    $0x4,%esp
  802697:	68 37 39 80 00       	push   $0x803937
  80269c:	6a 60                	push   $0x60
  80269e:	68 1f 39 80 00       	push   $0x80391f
  8026a3:	e8 b7 e3 ff ff       	call   800a5f <_panic>
  8026a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026ab:	8b 40 02             	mov    0x2(%eax),%eax
  8026ae:	85 c0                	test   %eax,%eax
  8026b0:	74 11                	je     8026c3 <alloc_block+0x153>
  8026b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026b5:	8b 40 02             	mov    0x2(%eax),%eax
  8026b8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8026bb:	8b 52 06             	mov    0x6(%edx),%edx
  8026be:	89 50 06             	mov    %edx,0x6(%eax)
  8026c1:	eb 14                	jmp    8026d7 <alloc_block+0x167>
  8026c3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026c6:	8b 40 06             	mov    0x6(%eax),%eax
  8026c9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8026cc:	c1 e2 04             	shl    $0x4,%edx
  8026cf:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8026d5:	89 02                	mov    %eax,(%edx)
  8026d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026da:	8b 40 06             	mov    0x6(%eax),%eax
  8026dd:	85 c0                	test   %eax,%eax
  8026df:	74 11                	je     8026f2 <alloc_block+0x182>
  8026e1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026e4:	8b 40 06             	mov    0x6(%eax),%eax
  8026e7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8026ea:	8b 52 02             	mov    0x2(%edx),%edx
  8026ed:	89 50 02             	mov    %edx,0x2(%eax)
  8026f0:	eb 14                	jmp    802706 <alloc_block+0x196>
  8026f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026f5:	8b 40 02             	mov    0x2(%eax),%eax
  8026f8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8026fb:	c1 e2 04             	shl    $0x4,%edx
  8026fe:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802704:	89 02                	mov    %eax,(%edx)
  802706:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802709:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802710:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802713:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80271a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80271d:	c1 e0 04             	shl    $0x4,%eax
  802720:	05 6c 40 80 00       	add    $0x80406c,%eax
  802725:	8b 00                	mov    (%eax),%eax
  802727:	8d 50 ff             	lea    -0x1(%eax),%edx
  80272a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80272d:	c1 e0 04             	shl    $0x4,%eax
  802730:	05 6c 40 80 00       	add    $0x80406c,%eax
  802735:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802737:	e9 de 00 00 00       	jmp    80281a <alloc_block+0x2aa>
		{
			current_level--;
  80273c:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  80273f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802742:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802745:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802748:	ba 01 00 00 00       	mov    $0x1,%edx
  80274d:	88 c1                	mov    %al,%cl
  80274f:	d3 e2                	shl    %cl,%edx
  802751:	89 d0                	mov    %edx,%eax
  802753:	89 c2                	mov    %eax,%edx
  802755:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802758:	01 d0                	add    %edx,%eax
  80275a:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80275d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802760:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802763:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802766:	88 c2                	mov    %al,%dl
  802768:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80276b:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  80276d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802770:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802774:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802777:	88 c2                	mov    %al,%dl
  802779:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80277c:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  80277e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802781:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802785:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802789:	75 14                	jne    80279f <alloc_block+0x22f>
  80278b:	83 ec 04             	sub    $0x4,%esp
  80278e:	68 fc 38 80 00       	push   $0x8038fc
  802793:	6a 70                	push   $0x70
  802795:	68 1f 39 80 00       	push   $0x80391f
  80279a:	e8 c0 e2 ff ff       	call   800a5f <_panic>
  80279f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027a2:	c1 e0 04             	shl    $0x4,%eax
  8027a5:	05 60 40 80 00       	add    $0x804060,%eax
  8027aa:	8b 10                	mov    (%eax),%edx
  8027ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027af:	89 50 02             	mov    %edx,0x2(%eax)
  8027b2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027b5:	8b 40 02             	mov    0x2(%eax),%eax
  8027b8:	85 c0                	test   %eax,%eax
  8027ba:	74 15                	je     8027d1 <alloc_block+0x261>
  8027bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027bf:	c1 e0 04             	shl    $0x4,%eax
  8027c2:	05 60 40 80 00       	add    $0x804060,%eax
  8027c7:	8b 00                	mov    (%eax),%eax
  8027c9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8027cc:	89 50 06             	mov    %edx,0x6(%eax)
  8027cf:	eb 11                	jmp    8027e2 <alloc_block+0x272>
  8027d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027d4:	c1 e0 04             	shl    $0x4,%eax
  8027d7:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027e0:	89 02                	mov    %eax,(%edx)
  8027e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027e5:	c1 e0 04             	shl    $0x4,%eax
  8027e8:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8027ee:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027f1:	89 02                	mov    %eax,(%edx)
  8027f3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027f6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802800:	c1 e0 04             	shl    $0x4,%eax
  802803:	05 6c 40 80 00       	add    $0x80406c,%eax
  802808:	8b 00                	mov    (%eax),%eax
  80280a:	8d 50 01             	lea    0x1(%eax),%edx
  80280d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802810:	c1 e0 04             	shl    $0x4,%eax
  802813:	05 6c 40 80 00       	add    $0x80406c,%eax
  802818:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  80281a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80281d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802820:	0f 8f 16 ff ff ff    	jg     80273c <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802826:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802829:	88 c2                	mov    %al,%dl
  80282b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80282e:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802830:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802833:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802837:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80283a:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  80283d:	c9                   	leave  
  80283e:	c3                   	ret    

0080283f <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80283f:	55                   	push   %ebp
  802840:	89 e5                	mov    %esp,%ebp
  802842:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802845:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802849:	0f 84 6e 03 00 00    	je     802bbd <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80284f:	8b 45 08             	mov    0x8(%ebp),%eax
  802852:	83 e8 0a             	sub    $0xa,%eax
  802855:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802858:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80285b:	8a 40 01             	mov    0x1(%eax),%al
  80285e:	84 c0                	test   %al,%al
  802860:	0f 85 5a 03 00 00    	jne    802bc0 <free_block+0x381>
			return;

		int current_level = block->level;
  802866:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802869:	8a 00                	mov    (%eax),%al
  80286b:	0f b6 c0             	movzbl %al,%eax
  80286e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802871:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802874:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802878:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  80287e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802881:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802884:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802887:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80288c:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  80288f:	e9 34 01 00 00       	jmp    8029c8 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802894:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802897:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80289a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  80289d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028a0:	ba 01 00 00 00       	mov    $0x1,%edx
  8028a5:	88 c1                	mov    %al,%cl
  8028a7:	d3 e2                	shl    %cl,%edx
  8028a9:	89 d0                	mov    %edx,%eax
  8028ab:	33 45 e0             	xor    -0x20(%ebp),%eax
  8028ae:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8028b1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028b4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028b7:	01 d0                	add    %edx,%eax
  8028b9:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8028bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028bf:	05 00 10 00 00       	add    $0x1000,%eax
  8028c4:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8028c7:	0f 86 07 01 00 00    	jbe    8029d4 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8028cd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8028d0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8028d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028d6:	8a 40 01             	mov    0x1(%eax),%al
  8028d9:	84 c0                	test   %al,%al
  8028db:	0f 84 f4 00 00 00    	je     8029d5 <free_block+0x196>
  8028e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8028e4:	8a 00                	mov    (%eax),%al
  8028e6:	0f b6 c0             	movzbl %al,%eax
  8028e9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8028ec:	0f 85 e3 00 00 00    	jne    8029d5 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8028f2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8028f6:	75 17                	jne    80290f <free_block+0xd0>
  8028f8:	83 ec 04             	sub    $0x4,%esp
  8028fb:	68 37 39 80 00       	push   $0x803937
  802900:	68 9f 00 00 00       	push   $0x9f
  802905:	68 1f 39 80 00       	push   $0x80391f
  80290a:	e8 50 e1 ff ff       	call   800a5f <_panic>
  80290f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802912:	8b 40 02             	mov    0x2(%eax),%eax
  802915:	85 c0                	test   %eax,%eax
  802917:	74 11                	je     80292a <free_block+0xeb>
  802919:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80291c:	8b 40 02             	mov    0x2(%eax),%eax
  80291f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802922:	8b 52 06             	mov    0x6(%edx),%edx
  802925:	89 50 06             	mov    %edx,0x6(%eax)
  802928:	eb 14                	jmp    80293e <free_block+0xff>
  80292a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80292d:	8b 40 06             	mov    0x6(%eax),%eax
  802930:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802933:	c1 e2 04             	shl    $0x4,%edx
  802936:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80293c:	89 02                	mov    %eax,(%edx)
  80293e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802941:	8b 40 06             	mov    0x6(%eax),%eax
  802944:	85 c0                	test   %eax,%eax
  802946:	74 11                	je     802959 <free_block+0x11a>
  802948:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80294b:	8b 40 06             	mov    0x6(%eax),%eax
  80294e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802951:	8b 52 02             	mov    0x2(%edx),%edx
  802954:	89 50 02             	mov    %edx,0x2(%eax)
  802957:	eb 14                	jmp    80296d <free_block+0x12e>
  802959:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80295c:	8b 40 02             	mov    0x2(%eax),%eax
  80295f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802962:	c1 e2 04             	shl    $0x4,%edx
  802965:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80296b:	89 02                	mov    %eax,(%edx)
  80296d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802970:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802977:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80297a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802981:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802984:	c1 e0 04             	shl    $0x4,%eax
  802987:	05 6c 40 80 00       	add    $0x80406c,%eax
  80298c:	8b 00                	mov    (%eax),%eax
  80298e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802991:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802994:	c1 e0 04             	shl    $0x4,%eax
  802997:	05 6c 40 80 00       	add    $0x80406c,%eax
  80299c:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80299e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8029a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a4:	39 c2                	cmp    %eax,%edx
  8029a6:	73 06                	jae    8029ae <free_block+0x16f>
				{
					block = buddy;
  8029a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8029ae:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8029b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b4:	88 c2                	mov    %al,%dl
  8029b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b9:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8029bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029be:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8029c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8029c8:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8029cc:	0f 8e c2 fe ff ff    	jle    802894 <free_block+0x55>
  8029d2:	eb 01                	jmp    8029d5 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8029d4:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8029d5:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029d9:	0f 85 44 01 00 00    	jne    802b23 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8029df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8029e2:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8029e5:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8029e8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8029eb:	80 f4 08             	xor    $0x8,%ah
  8029ee:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8029f1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029f4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029f7:	01 d0                	add    %edx,%eax
  8029f9:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8029fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8029ff:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802a02:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a05:	8a 40 01             	mov    0x1(%eax),%al
  802a08:	84 c0                	test   %al,%al
  802a0a:	0f 84 a9 00 00 00    	je     802ab9 <free_block+0x27a>
  802a10:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a13:	8a 00                	mov    (%eax),%al
  802a15:	3c 0b                	cmp    $0xb,%al
  802a17:	0f 85 9c 00 00 00    	jne    802ab9 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802a1d:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802a21:	75 17                	jne    802a3a <free_block+0x1fb>
  802a23:	83 ec 04             	sub    $0x4,%esp
  802a26:	68 37 39 80 00       	push   $0x803937
  802a2b:	68 bb 00 00 00       	push   $0xbb
  802a30:	68 1f 39 80 00       	push   $0x80391f
  802a35:	e8 25 e0 ff ff       	call   800a5f <_panic>
  802a3a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a3d:	8b 40 02             	mov    0x2(%eax),%eax
  802a40:	85 c0                	test   %eax,%eax
  802a42:	74 11                	je     802a55 <free_block+0x216>
  802a44:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a47:	8b 40 02             	mov    0x2(%eax),%eax
  802a4a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802a4d:	8b 52 06             	mov    0x6(%edx),%edx
  802a50:	89 50 06             	mov    %edx,0x6(%eax)
  802a53:	eb 0b                	jmp    802a60 <free_block+0x221>
  802a55:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a58:	8b 40 06             	mov    0x6(%eax),%eax
  802a5b:	a3 14 41 80 00       	mov    %eax,0x804114
  802a60:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a63:	8b 40 06             	mov    0x6(%eax),%eax
  802a66:	85 c0                	test   %eax,%eax
  802a68:	74 11                	je     802a7b <free_block+0x23c>
  802a6a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a6d:	8b 40 06             	mov    0x6(%eax),%eax
  802a70:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802a73:	8b 52 02             	mov    0x2(%edx),%edx
  802a76:	89 50 02             	mov    %edx,0x2(%eax)
  802a79:	eb 0b                	jmp    802a86 <free_block+0x247>
  802a7b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a7e:	8b 40 02             	mov    0x2(%eax),%eax
  802a81:	a3 10 41 80 00       	mov    %eax,0x804110
  802a86:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a89:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a90:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a93:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a9a:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802a9f:	48                   	dec    %eax
  802aa0:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802aa5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa8:	83 ec 0c             	sub    $0xc,%esp
  802aab:	50                   	push   %eax
  802aac:	e8 c2 f3 ff ff       	call   801e73 <delete_buddy_space>
  802ab1:	83 c4 10             	add    $0x10,%esp
  802ab4:	e9 08 01 00 00       	jmp    802bc1 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802ab9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802abd:	75 17                	jne    802ad6 <free_block+0x297>
  802abf:	83 ec 04             	sub    $0x4,%esp
  802ac2:	68 58 39 80 00       	push   $0x803958
  802ac7:	68 c0 00 00 00       	push   $0xc0
  802acc:	68 1f 39 80 00       	push   $0x80391f
  802ad1:	e8 89 df ff ff       	call   800a5f <_panic>
  802ad6:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802adc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802adf:	89 50 06             	mov    %edx,0x6(%eax)
  802ae2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ae5:	8b 40 06             	mov    0x6(%eax),%eax
  802ae8:	85 c0                	test   %eax,%eax
  802aea:	74 0d                	je     802af9 <free_block+0x2ba>
  802aec:	a1 14 41 80 00       	mov    0x804114,%eax
  802af1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802af4:	89 50 02             	mov    %edx,0x2(%eax)
  802af7:	eb 08                	jmp    802b01 <free_block+0x2c2>
  802af9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802afc:	a3 10 41 80 00       	mov    %eax,0x804110
  802b01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b04:	a3 14 41 80 00       	mov    %eax,0x804114
  802b09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b0c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b13:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802b18:	40                   	inc    %eax
  802b19:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802b1e:	e9 9e 00 00 00       	jmp    802bc1 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802b23:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802b27:	75 17                	jne    802b40 <free_block+0x301>
  802b29:	83 ec 04             	sub    $0x4,%esp
  802b2c:	68 58 39 80 00       	push   $0x803958
  802b31:	68 c5 00 00 00       	push   $0xc5
  802b36:	68 1f 39 80 00       	push   $0x80391f
  802b3b:	e8 1f df ff ff       	call   800a5f <_panic>
  802b40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b43:	c1 e0 04             	shl    $0x4,%eax
  802b46:	05 64 40 80 00       	add    $0x804064,%eax
  802b4b:	8b 10                	mov    (%eax),%edx
  802b4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b50:	89 50 06             	mov    %edx,0x6(%eax)
  802b53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b56:	8b 40 06             	mov    0x6(%eax),%eax
  802b59:	85 c0                	test   %eax,%eax
  802b5b:	74 15                	je     802b72 <free_block+0x333>
  802b5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b60:	c1 e0 04             	shl    $0x4,%eax
  802b63:	05 64 40 80 00       	add    $0x804064,%eax
  802b68:	8b 00                	mov    (%eax),%eax
  802b6a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b6d:	89 50 02             	mov    %edx,0x2(%eax)
  802b70:	eb 11                	jmp    802b83 <free_block+0x344>
  802b72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b75:	c1 e0 04             	shl    $0x4,%eax
  802b78:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b81:	89 02                	mov    %eax,(%edx)
  802b83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b86:	c1 e0 04             	shl    $0x4,%eax
  802b89:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b92:	89 02                	mov    %eax,(%edx)
  802b94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b97:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba1:	c1 e0 04             	shl    $0x4,%eax
  802ba4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ba9:	8b 00                	mov    (%eax),%eax
  802bab:	8d 50 01             	lea    0x1(%eax),%edx
  802bae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb1:	c1 e0 04             	shl    $0x4,%eax
  802bb4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bb9:	89 10                	mov    %edx,(%eax)
  802bbb:	eb 04                	jmp    802bc1 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802bbd:	90                   	nop
  802bbe:	eb 01                	jmp    802bc1 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802bc0:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802bc1:	c9                   	leave  
  802bc2:	c3                   	ret    

00802bc3 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802bc3:	55                   	push   %ebp
  802bc4:	89 e5                	mov    %esp,%ebp
  802bc6:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802bc9:	83 ec 04             	sub    $0x4,%esp
  802bcc:	68 7c 39 80 00       	push   $0x80397c
  802bd1:	68 d6 00 00 00       	push   $0xd6
  802bd6:	68 1f 39 80 00       	push   $0x80391f
  802bdb:	e8 7f de ff ff       	call   800a5f <_panic>

00802be0 <__udivdi3>:
  802be0:	55                   	push   %ebp
  802be1:	57                   	push   %edi
  802be2:	56                   	push   %esi
  802be3:	53                   	push   %ebx
  802be4:	83 ec 1c             	sub    $0x1c,%esp
  802be7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802beb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802bef:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802bf3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802bf7:	89 ca                	mov    %ecx,%edx
  802bf9:	89 f8                	mov    %edi,%eax
  802bfb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802bff:	85 f6                	test   %esi,%esi
  802c01:	75 2d                	jne    802c30 <__udivdi3+0x50>
  802c03:	39 cf                	cmp    %ecx,%edi
  802c05:	77 65                	ja     802c6c <__udivdi3+0x8c>
  802c07:	89 fd                	mov    %edi,%ebp
  802c09:	85 ff                	test   %edi,%edi
  802c0b:	75 0b                	jne    802c18 <__udivdi3+0x38>
  802c0d:	b8 01 00 00 00       	mov    $0x1,%eax
  802c12:	31 d2                	xor    %edx,%edx
  802c14:	f7 f7                	div    %edi
  802c16:	89 c5                	mov    %eax,%ebp
  802c18:	31 d2                	xor    %edx,%edx
  802c1a:	89 c8                	mov    %ecx,%eax
  802c1c:	f7 f5                	div    %ebp
  802c1e:	89 c1                	mov    %eax,%ecx
  802c20:	89 d8                	mov    %ebx,%eax
  802c22:	f7 f5                	div    %ebp
  802c24:	89 cf                	mov    %ecx,%edi
  802c26:	89 fa                	mov    %edi,%edx
  802c28:	83 c4 1c             	add    $0x1c,%esp
  802c2b:	5b                   	pop    %ebx
  802c2c:	5e                   	pop    %esi
  802c2d:	5f                   	pop    %edi
  802c2e:	5d                   	pop    %ebp
  802c2f:	c3                   	ret    
  802c30:	39 ce                	cmp    %ecx,%esi
  802c32:	77 28                	ja     802c5c <__udivdi3+0x7c>
  802c34:	0f bd fe             	bsr    %esi,%edi
  802c37:	83 f7 1f             	xor    $0x1f,%edi
  802c3a:	75 40                	jne    802c7c <__udivdi3+0x9c>
  802c3c:	39 ce                	cmp    %ecx,%esi
  802c3e:	72 0a                	jb     802c4a <__udivdi3+0x6a>
  802c40:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802c44:	0f 87 9e 00 00 00    	ja     802ce8 <__udivdi3+0x108>
  802c4a:	b8 01 00 00 00       	mov    $0x1,%eax
  802c4f:	89 fa                	mov    %edi,%edx
  802c51:	83 c4 1c             	add    $0x1c,%esp
  802c54:	5b                   	pop    %ebx
  802c55:	5e                   	pop    %esi
  802c56:	5f                   	pop    %edi
  802c57:	5d                   	pop    %ebp
  802c58:	c3                   	ret    
  802c59:	8d 76 00             	lea    0x0(%esi),%esi
  802c5c:	31 ff                	xor    %edi,%edi
  802c5e:	31 c0                	xor    %eax,%eax
  802c60:	89 fa                	mov    %edi,%edx
  802c62:	83 c4 1c             	add    $0x1c,%esp
  802c65:	5b                   	pop    %ebx
  802c66:	5e                   	pop    %esi
  802c67:	5f                   	pop    %edi
  802c68:	5d                   	pop    %ebp
  802c69:	c3                   	ret    
  802c6a:	66 90                	xchg   %ax,%ax
  802c6c:	89 d8                	mov    %ebx,%eax
  802c6e:	f7 f7                	div    %edi
  802c70:	31 ff                	xor    %edi,%edi
  802c72:	89 fa                	mov    %edi,%edx
  802c74:	83 c4 1c             	add    $0x1c,%esp
  802c77:	5b                   	pop    %ebx
  802c78:	5e                   	pop    %esi
  802c79:	5f                   	pop    %edi
  802c7a:	5d                   	pop    %ebp
  802c7b:	c3                   	ret    
  802c7c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802c81:	89 eb                	mov    %ebp,%ebx
  802c83:	29 fb                	sub    %edi,%ebx
  802c85:	89 f9                	mov    %edi,%ecx
  802c87:	d3 e6                	shl    %cl,%esi
  802c89:	89 c5                	mov    %eax,%ebp
  802c8b:	88 d9                	mov    %bl,%cl
  802c8d:	d3 ed                	shr    %cl,%ebp
  802c8f:	89 e9                	mov    %ebp,%ecx
  802c91:	09 f1                	or     %esi,%ecx
  802c93:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802c97:	89 f9                	mov    %edi,%ecx
  802c99:	d3 e0                	shl    %cl,%eax
  802c9b:	89 c5                	mov    %eax,%ebp
  802c9d:	89 d6                	mov    %edx,%esi
  802c9f:	88 d9                	mov    %bl,%cl
  802ca1:	d3 ee                	shr    %cl,%esi
  802ca3:	89 f9                	mov    %edi,%ecx
  802ca5:	d3 e2                	shl    %cl,%edx
  802ca7:	8b 44 24 08          	mov    0x8(%esp),%eax
  802cab:	88 d9                	mov    %bl,%cl
  802cad:	d3 e8                	shr    %cl,%eax
  802caf:	09 c2                	or     %eax,%edx
  802cb1:	89 d0                	mov    %edx,%eax
  802cb3:	89 f2                	mov    %esi,%edx
  802cb5:	f7 74 24 0c          	divl   0xc(%esp)
  802cb9:	89 d6                	mov    %edx,%esi
  802cbb:	89 c3                	mov    %eax,%ebx
  802cbd:	f7 e5                	mul    %ebp
  802cbf:	39 d6                	cmp    %edx,%esi
  802cc1:	72 19                	jb     802cdc <__udivdi3+0xfc>
  802cc3:	74 0b                	je     802cd0 <__udivdi3+0xf0>
  802cc5:	89 d8                	mov    %ebx,%eax
  802cc7:	31 ff                	xor    %edi,%edi
  802cc9:	e9 58 ff ff ff       	jmp    802c26 <__udivdi3+0x46>
  802cce:	66 90                	xchg   %ax,%ax
  802cd0:	8b 54 24 08          	mov    0x8(%esp),%edx
  802cd4:	89 f9                	mov    %edi,%ecx
  802cd6:	d3 e2                	shl    %cl,%edx
  802cd8:	39 c2                	cmp    %eax,%edx
  802cda:	73 e9                	jae    802cc5 <__udivdi3+0xe5>
  802cdc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802cdf:	31 ff                	xor    %edi,%edi
  802ce1:	e9 40 ff ff ff       	jmp    802c26 <__udivdi3+0x46>
  802ce6:	66 90                	xchg   %ax,%ax
  802ce8:	31 c0                	xor    %eax,%eax
  802cea:	e9 37 ff ff ff       	jmp    802c26 <__udivdi3+0x46>
  802cef:	90                   	nop

00802cf0 <__umoddi3>:
  802cf0:	55                   	push   %ebp
  802cf1:	57                   	push   %edi
  802cf2:	56                   	push   %esi
  802cf3:	53                   	push   %ebx
  802cf4:	83 ec 1c             	sub    $0x1c,%esp
  802cf7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802cfb:	8b 74 24 34          	mov    0x34(%esp),%esi
  802cff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802d03:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802d07:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802d0b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802d0f:	89 f3                	mov    %esi,%ebx
  802d11:	89 fa                	mov    %edi,%edx
  802d13:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802d17:	89 34 24             	mov    %esi,(%esp)
  802d1a:	85 c0                	test   %eax,%eax
  802d1c:	75 1a                	jne    802d38 <__umoddi3+0x48>
  802d1e:	39 f7                	cmp    %esi,%edi
  802d20:	0f 86 a2 00 00 00    	jbe    802dc8 <__umoddi3+0xd8>
  802d26:	89 c8                	mov    %ecx,%eax
  802d28:	89 f2                	mov    %esi,%edx
  802d2a:	f7 f7                	div    %edi
  802d2c:	89 d0                	mov    %edx,%eax
  802d2e:	31 d2                	xor    %edx,%edx
  802d30:	83 c4 1c             	add    $0x1c,%esp
  802d33:	5b                   	pop    %ebx
  802d34:	5e                   	pop    %esi
  802d35:	5f                   	pop    %edi
  802d36:	5d                   	pop    %ebp
  802d37:	c3                   	ret    
  802d38:	39 f0                	cmp    %esi,%eax
  802d3a:	0f 87 ac 00 00 00    	ja     802dec <__umoddi3+0xfc>
  802d40:	0f bd e8             	bsr    %eax,%ebp
  802d43:	83 f5 1f             	xor    $0x1f,%ebp
  802d46:	0f 84 ac 00 00 00    	je     802df8 <__umoddi3+0x108>
  802d4c:	bf 20 00 00 00       	mov    $0x20,%edi
  802d51:	29 ef                	sub    %ebp,%edi
  802d53:	89 fe                	mov    %edi,%esi
  802d55:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802d59:	89 e9                	mov    %ebp,%ecx
  802d5b:	d3 e0                	shl    %cl,%eax
  802d5d:	89 d7                	mov    %edx,%edi
  802d5f:	89 f1                	mov    %esi,%ecx
  802d61:	d3 ef                	shr    %cl,%edi
  802d63:	09 c7                	or     %eax,%edi
  802d65:	89 e9                	mov    %ebp,%ecx
  802d67:	d3 e2                	shl    %cl,%edx
  802d69:	89 14 24             	mov    %edx,(%esp)
  802d6c:	89 d8                	mov    %ebx,%eax
  802d6e:	d3 e0                	shl    %cl,%eax
  802d70:	89 c2                	mov    %eax,%edx
  802d72:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d76:	d3 e0                	shl    %cl,%eax
  802d78:	89 44 24 04          	mov    %eax,0x4(%esp)
  802d7c:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d80:	89 f1                	mov    %esi,%ecx
  802d82:	d3 e8                	shr    %cl,%eax
  802d84:	09 d0                	or     %edx,%eax
  802d86:	d3 eb                	shr    %cl,%ebx
  802d88:	89 da                	mov    %ebx,%edx
  802d8a:	f7 f7                	div    %edi
  802d8c:	89 d3                	mov    %edx,%ebx
  802d8e:	f7 24 24             	mull   (%esp)
  802d91:	89 c6                	mov    %eax,%esi
  802d93:	89 d1                	mov    %edx,%ecx
  802d95:	39 d3                	cmp    %edx,%ebx
  802d97:	0f 82 87 00 00 00    	jb     802e24 <__umoddi3+0x134>
  802d9d:	0f 84 91 00 00 00    	je     802e34 <__umoddi3+0x144>
  802da3:	8b 54 24 04          	mov    0x4(%esp),%edx
  802da7:	29 f2                	sub    %esi,%edx
  802da9:	19 cb                	sbb    %ecx,%ebx
  802dab:	89 d8                	mov    %ebx,%eax
  802dad:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802db1:	d3 e0                	shl    %cl,%eax
  802db3:	89 e9                	mov    %ebp,%ecx
  802db5:	d3 ea                	shr    %cl,%edx
  802db7:	09 d0                	or     %edx,%eax
  802db9:	89 e9                	mov    %ebp,%ecx
  802dbb:	d3 eb                	shr    %cl,%ebx
  802dbd:	89 da                	mov    %ebx,%edx
  802dbf:	83 c4 1c             	add    $0x1c,%esp
  802dc2:	5b                   	pop    %ebx
  802dc3:	5e                   	pop    %esi
  802dc4:	5f                   	pop    %edi
  802dc5:	5d                   	pop    %ebp
  802dc6:	c3                   	ret    
  802dc7:	90                   	nop
  802dc8:	89 fd                	mov    %edi,%ebp
  802dca:	85 ff                	test   %edi,%edi
  802dcc:	75 0b                	jne    802dd9 <__umoddi3+0xe9>
  802dce:	b8 01 00 00 00       	mov    $0x1,%eax
  802dd3:	31 d2                	xor    %edx,%edx
  802dd5:	f7 f7                	div    %edi
  802dd7:	89 c5                	mov    %eax,%ebp
  802dd9:	89 f0                	mov    %esi,%eax
  802ddb:	31 d2                	xor    %edx,%edx
  802ddd:	f7 f5                	div    %ebp
  802ddf:	89 c8                	mov    %ecx,%eax
  802de1:	f7 f5                	div    %ebp
  802de3:	89 d0                	mov    %edx,%eax
  802de5:	e9 44 ff ff ff       	jmp    802d2e <__umoddi3+0x3e>
  802dea:	66 90                	xchg   %ax,%ax
  802dec:	89 c8                	mov    %ecx,%eax
  802dee:	89 f2                	mov    %esi,%edx
  802df0:	83 c4 1c             	add    $0x1c,%esp
  802df3:	5b                   	pop    %ebx
  802df4:	5e                   	pop    %esi
  802df5:	5f                   	pop    %edi
  802df6:	5d                   	pop    %ebp
  802df7:	c3                   	ret    
  802df8:	3b 04 24             	cmp    (%esp),%eax
  802dfb:	72 06                	jb     802e03 <__umoddi3+0x113>
  802dfd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802e01:	77 0f                	ja     802e12 <__umoddi3+0x122>
  802e03:	89 f2                	mov    %esi,%edx
  802e05:	29 f9                	sub    %edi,%ecx
  802e07:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802e0b:	89 14 24             	mov    %edx,(%esp)
  802e0e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e12:	8b 44 24 04          	mov    0x4(%esp),%eax
  802e16:	8b 14 24             	mov    (%esp),%edx
  802e19:	83 c4 1c             	add    $0x1c,%esp
  802e1c:	5b                   	pop    %ebx
  802e1d:	5e                   	pop    %esi
  802e1e:	5f                   	pop    %edi
  802e1f:	5d                   	pop    %ebp
  802e20:	c3                   	ret    
  802e21:	8d 76 00             	lea    0x0(%esi),%esi
  802e24:	2b 04 24             	sub    (%esp),%eax
  802e27:	19 fa                	sbb    %edi,%edx
  802e29:	89 d1                	mov    %edx,%ecx
  802e2b:	89 c6                	mov    %eax,%esi
  802e2d:	e9 71 ff ff ff       	jmp    802da3 <__umoddi3+0xb3>
  802e32:	66 90                	xchg   %ax,%ax
  802e34:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802e38:	72 ea                	jb     802e24 <__umoddi3+0x134>
  802e3a:	89 d9                	mov    %ebx,%ecx
  802e3c:	e9 62 ff ff ff       	jmp    802da3 <__umoddi3+0xb3>
