
obj/user/quicksort_noleakage:     file format elf32-i386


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
  800031:	e8 dc 05 00 00       	call   800612 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void QuickSort(int *Elements, int NumOfElements);
void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex);
uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
		//2012: lock the interrupt
		//sys_lock_cons();
		//2024: lock the console only using a sleepLock
		int NumOfElements;
		int *Elements;
		sys_lock_cons();
  800041:	e8 9a 1d 00 00       	call   801de0 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 80 2c 80 00       	push   $0x802c80
  80004e:	e8 09 0b 00 00       	call   800b5c <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 82 2c 80 00       	push   $0x802c82
  80005e:	e8 f9 0a 00 00       	call   800b5c <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 9b 2c 80 00       	push   $0x802c9b
  80006e:	e8 e9 0a 00 00       	call   800b5c <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 82 2c 80 00       	push   $0x802c82
  80007e:	e8 d9 0a 00 00       	call   800b5c <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 80 2c 80 00       	push   $0x802c80
  80008e:	e8 c9 0a 00 00       	call   800b5c <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 b4 2c 80 00       	push   $0x802cb4
  8000a5:	e8 8b 11 00 00       	call   801235 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 8c 17 00 00       	call   80184c <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 d4 2c 80 00       	push   $0x802cd4
  8000ce:	e8 89 0a 00 00       	call   800b5c <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 f6 2c 80 00       	push   $0x802cf6
  8000de:	e8 79 0a 00 00       	call   800b5c <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 04 2d 80 00       	push   $0x802d04
  8000ee:	e8 69 0a 00 00       	call   800b5c <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 13 2d 80 00       	push   $0x802d13
  8000fe:	e8 59 0a 00 00       	call   800b5c <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 23 2d 80 00       	push   $0x802d23
  80010e:	e8 49 0a 00 00       	call   800b5c <cprintf>
  800113:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800116:	e8 d4 04 00 00       	call   8005ef <getchar>
  80011b:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80011e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800122:	83 ec 0c             	sub    $0xc,%esp
  800125:	50                   	push   %eax
  800126:	e8 a5 04 00 00       	call   8005d0 <cputchar>
  80012b:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80012e:	83 ec 0c             	sub    $0xc,%esp
  800131:	6a 0a                	push   $0xa
  800133:	e8 98 04 00 00       	call   8005d0 <cputchar>
  800138:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80013b:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80013f:	74 0c                	je     80014d <_main+0x115>
  800141:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800145:	74 06                	je     80014d <_main+0x115>
  800147:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80014b:	75 b9                	jne    800106 <_main+0xce>
		}
		//2012: unlock
		sys_unlock_cons();
  80014d:	e8 a8 1c 00 00       	call   801dfa <sys_unlock_cons>
		//sys_unlock_cons();

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 5b 1b 00 00       	call   801cbc <malloc>
  800161:	83 c4 10             	add    $0x10,%esp
  800164:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  800167:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80016b:	83 f8 62             	cmp    $0x62,%eax
  80016e:	74 1d                	je     80018d <_main+0x155>
  800170:	83 f8 63             	cmp    $0x63,%eax
  800173:	74 2b                	je     8001a0 <_main+0x168>
  800175:	83 f8 61             	cmp    $0x61,%eax
  800178:	75 39                	jne    8001b3 <_main+0x17b>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80017a:	83 ec 08             	sub    $0x8,%esp
  80017d:	ff 75 f0             	pushl  -0x10(%ebp)
  800180:	ff 75 ec             	pushl  -0x14(%ebp)
  800183:	e8 03 03 00 00       	call   80048b <InitializeAscending>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 37                	jmp    8001c4 <_main+0x18c>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 f0             	pushl  -0x10(%ebp)
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	e8 21 03 00 00       	call   8004bc <InitializeDescending>
  80019b:	83 c4 10             	add    $0x10,%esp
			break ;
  80019e:	eb 24                	jmp    8001c4 <_main+0x18c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 43 03 00 00       	call   8004f1 <InitializeSemiRandom>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 11                	jmp    8001c4 <_main+0x18c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 30 03 00 00       	call   8004f1 <InitializeSemiRandom>
  8001c1:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cd:	e8 fe 00 00 00       	call   8002d0 <QuickSort>
  8001d2:	83 c4 10             	add    $0x10,%esp

		//sys_lock_cons();
		sys_lock_cons();
  8001d5:	e8 06 1c 00 00       	call   801de0 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 2c 2d 80 00       	push   $0x802d2c
  8001e2:	e8 75 09 00 00       	call   800b5c <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 0b 1c 00 00       	call   801dfa <sys_unlock_cons>
		//sys_unlock_cons();

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001ef:	83 ec 08             	sub    $0x8,%esp
  8001f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f8:	e8 e4 01 00 00       	call   8003e1 <CheckSorted>
  8001fd:	83 c4 10             	add    $0x10,%esp
  800200:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800203:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800207:	75 14                	jne    80021d <_main+0x1e5>
  800209:	83 ec 04             	sub    $0x4,%esp
  80020c:	68 60 2d 80 00       	push   $0x802d60
  800211:	6a 54                	push   $0x54
  800213:	68 82 2d 80 00       	push   $0x802d82
  800218:	e8 71 06 00 00       	call   80088e <_panic>
		else
		{
			//			sys_lock_cons();
			sys_lock_cons();
  80021d:	e8 be 1b 00 00       	call   801de0 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 a0 2d 80 00       	push   $0x802da0
  80022a:	e8 2d 09 00 00       	call   800b5c <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 d4 2d 80 00       	push   $0x802dd4
  80023a:	e8 1d 09 00 00       	call   800b5c <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 08 2e 80 00       	push   $0x802e08
  80024a:	e8 0d 09 00 00       	call   800b5c <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 a3 1b 00 00       	call   801dfa <sys_unlock_cons>
			//			sys_unlock_cons();


		}

		free(Elements) ;
  800257:	83 ec 0c             	sub    $0xc,%esp
  80025a:	ff 75 ec             	pushl  -0x14(%ebp)
  80025d:	e8 88 1a 00 00       	call   801cea <free>
  800262:	83 c4 10             	add    $0x10,%esp

		//		sys_lock_cons();
		sys_lock_cons();
  800265:	e8 76 1b 00 00       	call   801de0 <sys_lock_cons>
		{
			Chose = 0 ;
  80026a:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80026e:	eb 42                	jmp    8002b2 <_main+0x27a>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	68 3a 2e 80 00       	push   $0x802e3a
  800278:	e8 df 08 00 00       	call   800b5c <cprintf>
  80027d:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800280:	e8 6a 03 00 00       	call   8005ef <getchar>
  800285:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800288:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	50                   	push   %eax
  800290:	e8 3b 03 00 00       	call   8005d0 <cputchar>
  800295:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800298:	83 ec 0c             	sub    $0xc,%esp
  80029b:	6a 0a                	push   $0xa
  80029d:	e8 2e 03 00 00       	call   8005d0 <cputchar>
  8002a2:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  8002a5:	83 ec 0c             	sub    $0xc,%esp
  8002a8:	6a 0a                	push   $0xa
  8002aa:	e8 21 03 00 00       	call   8005d0 <cputchar>
  8002af:	83 c4 10             	add    $0x10,%esp

		//		sys_lock_cons();
		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002b2:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002b6:	74 06                	je     8002be <_main+0x286>
  8002b8:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002bc:	75 b2                	jne    800270 <_main+0x238>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  8002be:	e8 37 1b 00 00       	call   801dfa <sys_unlock_cons>
		//		sys_unlock_cons();

	} while (Chose == 'y');
  8002c3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002c7:	0f 84 74 fd ff ff    	je     800041 <_main+0x9>

}
  8002cd:	90                   	nop
  8002ce:	c9                   	leave  
  8002cf:	c3                   	ret    

008002d0 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  8002d0:	55                   	push   %ebp
  8002d1:	89 e5                	mov    %esp,%ebp
  8002d3:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  8002d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d9:	48                   	dec    %eax
  8002da:	50                   	push   %eax
  8002db:	6a 00                	push   $0x0
  8002dd:	ff 75 0c             	pushl  0xc(%ebp)
  8002e0:	ff 75 08             	pushl  0x8(%ebp)
  8002e3:	e8 06 00 00 00       	call   8002ee <QSort>
  8002e8:	83 c4 10             	add    $0x10,%esp
}
  8002eb:	90                   	nop
  8002ec:	c9                   	leave  
  8002ed:	c3                   	ret    

008002ee <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002ee:	55                   	push   %ebp
  8002ef:	89 e5                	mov    %esp,%ebp
  8002f1:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8002f7:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002fa:	0f 8d de 00 00 00    	jge    8003de <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  800300:	8b 45 10             	mov    0x10(%ebp),%eax
  800303:	40                   	inc    %eax
  800304:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800307:	8b 45 14             	mov    0x14(%ebp),%eax
  80030a:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  80030d:	e9 80 00 00 00       	jmp    800392 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  800312:	ff 45 f4             	incl   -0xc(%ebp)
  800315:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800318:	3b 45 14             	cmp    0x14(%ebp),%eax
  80031b:	7f 2b                	jg     800348 <QSort+0x5a>
  80031d:	8b 45 10             	mov    0x10(%ebp),%eax
  800320:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800327:	8b 45 08             	mov    0x8(%ebp),%eax
  80032a:	01 d0                	add    %edx,%eax
  80032c:	8b 10                	mov    (%eax),%edx
  80032e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800331:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800338:	8b 45 08             	mov    0x8(%ebp),%eax
  80033b:	01 c8                	add    %ecx,%eax
  80033d:	8b 00                	mov    (%eax),%eax
  80033f:	39 c2                	cmp    %eax,%edx
  800341:	7d cf                	jge    800312 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  800343:	eb 03                	jmp    800348 <QSort+0x5a>
  800345:	ff 4d f0             	decl   -0x10(%ebp)
  800348:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80034b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80034e:	7e 26                	jle    800376 <QSort+0x88>
  800350:	8b 45 10             	mov    0x10(%ebp),%eax
  800353:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80035a:	8b 45 08             	mov    0x8(%ebp),%eax
  80035d:	01 d0                	add    %edx,%eax
  80035f:	8b 10                	mov    (%eax),%edx
  800361:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800364:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80036b:	8b 45 08             	mov    0x8(%ebp),%eax
  80036e:	01 c8                	add    %ecx,%eax
  800370:	8b 00                	mov    (%eax),%eax
  800372:	39 c2                	cmp    %eax,%edx
  800374:	7e cf                	jle    800345 <QSort+0x57>

		if (i <= j)
  800376:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800379:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80037c:	7f 14                	jg     800392 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  80037e:	83 ec 04             	sub    $0x4,%esp
  800381:	ff 75 f0             	pushl  -0x10(%ebp)
  800384:	ff 75 f4             	pushl  -0xc(%ebp)
  800387:	ff 75 08             	pushl  0x8(%ebp)
  80038a:	e8 a9 00 00 00       	call   800438 <Swap>
  80038f:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800392:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800395:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800398:	0f 8e 77 ff ff ff    	jle    800315 <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  80039e:	83 ec 04             	sub    $0x4,%esp
  8003a1:	ff 75 f0             	pushl  -0x10(%ebp)
  8003a4:	ff 75 10             	pushl  0x10(%ebp)
  8003a7:	ff 75 08             	pushl  0x8(%ebp)
  8003aa:	e8 89 00 00 00       	call   800438 <Swap>
  8003af:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  8003b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003b5:	48                   	dec    %eax
  8003b6:	50                   	push   %eax
  8003b7:	ff 75 10             	pushl  0x10(%ebp)
  8003ba:	ff 75 0c             	pushl  0xc(%ebp)
  8003bd:	ff 75 08             	pushl  0x8(%ebp)
  8003c0:	e8 29 ff ff ff       	call   8002ee <QSort>
  8003c5:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  8003c8:	ff 75 14             	pushl  0x14(%ebp)
  8003cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ce:	ff 75 0c             	pushl  0xc(%ebp)
  8003d1:	ff 75 08             	pushl  0x8(%ebp)
  8003d4:	e8 15 ff ff ff       	call   8002ee <QSort>
  8003d9:	83 c4 10             	add    $0x10,%esp
  8003dc:	eb 01                	jmp    8003df <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003de:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003df:	c9                   	leave  
  8003e0:	c3                   	ret    

008003e1 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003e1:	55                   	push   %ebp
  8003e2:	89 e5                	mov    %esp,%ebp
  8003e4:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003e7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003ee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003f5:	eb 33                	jmp    80042a <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 08             	mov    0x8(%ebp),%eax
  800404:	01 d0                	add    %edx,%eax
  800406:	8b 10                	mov    (%eax),%edx
  800408:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80040b:	40                   	inc    %eax
  80040c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800413:	8b 45 08             	mov    0x8(%ebp),%eax
  800416:	01 c8                	add    %ecx,%eax
  800418:	8b 00                	mov    (%eax),%eax
  80041a:	39 c2                	cmp    %eax,%edx
  80041c:	7e 09                	jle    800427 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  80041e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800425:	eb 0c                	jmp    800433 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800427:	ff 45 f8             	incl   -0x8(%ebp)
  80042a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80042d:	48                   	dec    %eax
  80042e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800431:	7f c4                	jg     8003f7 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800433:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800436:	c9                   	leave  
  800437:	c3                   	ret    

00800438 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800438:	55                   	push   %ebp
  800439:	89 e5                	mov    %esp,%ebp
  80043b:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  80043e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800441:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800448:	8b 45 08             	mov    0x8(%ebp),%eax
  80044b:	01 d0                	add    %edx,%eax
  80044d:	8b 00                	mov    (%eax),%eax
  80044f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800452:	8b 45 0c             	mov    0xc(%ebp),%eax
  800455:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045c:	8b 45 08             	mov    0x8(%ebp),%eax
  80045f:	01 c2                	add    %eax,%edx
  800461:	8b 45 10             	mov    0x10(%ebp),%eax
  800464:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80046b:	8b 45 08             	mov    0x8(%ebp),%eax
  80046e:	01 c8                	add    %ecx,%eax
  800470:	8b 00                	mov    (%eax),%eax
  800472:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800474:	8b 45 10             	mov    0x10(%ebp),%eax
  800477:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047e:	8b 45 08             	mov    0x8(%ebp),%eax
  800481:	01 c2                	add    %eax,%edx
  800483:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800486:	89 02                	mov    %eax,(%edx)
}
  800488:	90                   	nop
  800489:	c9                   	leave  
  80048a:	c3                   	ret    

0080048b <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80048b:	55                   	push   %ebp
  80048c:	89 e5                	mov    %esp,%ebp
  80048e:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800491:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800498:	eb 17                	jmp    8004b1 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80049a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80049d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	01 c2                	add    %eax,%edx
  8004a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004ac:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004ae:	ff 45 fc             	incl   -0x4(%ebp)
  8004b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004b4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004b7:	7c e1                	jl     80049a <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8004b9:	90                   	nop
  8004ba:	c9                   	leave  
  8004bb:	c3                   	ret    

008004bc <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  8004bc:	55                   	push   %ebp
  8004bd:	89 e5                	mov    %esp,%ebp
  8004bf:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004c9:	eb 1b                	jmp    8004e6 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8004cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d8:	01 c2                	add    %eax,%edx
  8004da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004dd:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004e0:	48                   	dec    %eax
  8004e1:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004e3:	ff 45 fc             	incl   -0x4(%ebp)
  8004e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004e9:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004ec:	7c dd                	jl     8004cb <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004ee:	90                   	nop
  8004ef:	c9                   	leave  
  8004f0:	c3                   	ret    

008004f1 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004f1:	55                   	push   %ebp
  8004f2:	89 e5                	mov    %esp,%ebp
  8004f4:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004f7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004fa:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004ff:	f7 e9                	imul   %ecx
  800501:	c1 f9 1f             	sar    $0x1f,%ecx
  800504:	89 d0                	mov    %edx,%eax
  800506:	29 c8                	sub    %ecx,%eax
  800508:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  80050b:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  80050f:	75 07                	jne    800518 <InitializeSemiRandom+0x27>
		Repetition = 3;
  800511:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800518:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80051f:	eb 1e                	jmp    80053f <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  800521:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800524:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80052b:	8b 45 08             	mov    0x8(%ebp),%eax
  80052e:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800531:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800534:	99                   	cltd   
  800535:	f7 7d f8             	idivl  -0x8(%ebp)
  800538:	89 d0                	mov    %edx,%eax
  80053a:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  80053c:	ff 45 fc             	incl   -0x4(%ebp)
  80053f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800542:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800545:	7c da                	jl     800521 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800547:	90                   	nop
  800548:	c9                   	leave  
  800549:	c3                   	ret    

0080054a <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80054a:	55                   	push   %ebp
  80054b:	89 e5                	mov    %esp,%ebp
  80054d:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800550:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800557:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80055e:	eb 42                	jmp    8005a2 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800560:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800563:	99                   	cltd   
  800564:	f7 7d f0             	idivl  -0x10(%ebp)
  800567:	89 d0                	mov    %edx,%eax
  800569:	85 c0                	test   %eax,%eax
  80056b:	75 10                	jne    80057d <PrintElements+0x33>
			cprintf("\n");
  80056d:	83 ec 0c             	sub    $0xc,%esp
  800570:	68 80 2c 80 00       	push   $0x802c80
  800575:	e8 e2 05 00 00       	call   800b5c <cprintf>
  80057a:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80057d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800580:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800587:	8b 45 08             	mov    0x8(%ebp),%eax
  80058a:	01 d0                	add    %edx,%eax
  80058c:	8b 00                	mov    (%eax),%eax
  80058e:	83 ec 08             	sub    $0x8,%esp
  800591:	50                   	push   %eax
  800592:	68 58 2e 80 00       	push   $0x802e58
  800597:	e8 c0 05 00 00       	call   800b5c <cprintf>
  80059c:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80059f:	ff 45 f4             	incl   -0xc(%ebp)
  8005a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a5:	48                   	dec    %eax
  8005a6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8005a9:	7f b5                	jg     800560 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  8005ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005ae:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b8:	01 d0                	add    %edx,%eax
  8005ba:	8b 00                	mov    (%eax),%eax
  8005bc:	83 ec 08             	sub    $0x8,%esp
  8005bf:	50                   	push   %eax
  8005c0:	68 5d 2e 80 00       	push   $0x802e5d
  8005c5:	e8 92 05 00 00       	call   800b5c <cprintf>
  8005ca:	83 c4 10             	add    $0x10,%esp

}
  8005cd:	90                   	nop
  8005ce:	c9                   	leave  
  8005cf:	c3                   	ret    

008005d0 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8005d0:	55                   	push   %ebp
  8005d1:	89 e5                	mov    %esp,%ebp
  8005d3:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8005d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d9:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005dc:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005e0:	83 ec 0c             	sub    $0xc,%esp
  8005e3:	50                   	push   %eax
  8005e4:	e8 3f 19 00 00       	call   801f28 <sys_cputc>
  8005e9:	83 c4 10             	add    $0x10,%esp
}
  8005ec:	90                   	nop
  8005ed:	c9                   	leave  
  8005ee:	c3                   	ret    

008005ef <getchar>:


int
getchar(void)
{
  8005ef:	55                   	push   %ebp
  8005f0:	89 e5                	mov    %esp,%ebp
  8005f2:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005f5:	e8 cd 17 00 00       	call   801dc7 <sys_cgetc>
  8005fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005fd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800601:	74 f2                	je     8005f5 <getchar+0x6>
	return c;
  800603:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800606:	c9                   	leave  
  800607:	c3                   	ret    

00800608 <iscons>:

int iscons(int fdnum)
{
  800608:	55                   	push   %ebp
  800609:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80060b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800610:	5d                   	pop    %ebp
  800611:	c3                   	ret    

00800612 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800612:	55                   	push   %ebp
  800613:	89 e5                	mov    %esp,%ebp
  800615:	57                   	push   %edi
  800616:	56                   	push   %esi
  800617:	53                   	push   %ebx
  800618:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80061e:	e8 35 1a 00 00       	call   802058 <sys_getenvindex>
  800623:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800626:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800629:	89 d0                	mov    %edx,%eax
  80062b:	c1 e0 03             	shl    $0x3,%eax
  80062e:	01 d0                	add    %edx,%eax
  800630:	c1 e0 06             	shl    $0x6,%eax
  800633:	01 d0                	add    %edx,%eax
  800635:	c1 e0 03             	shl    $0x3,%eax
  800638:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80063d:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800642:	a1 24 40 80 00       	mov    0x804024,%eax
  800647:	8a 40 10             	mov    0x10(%eax),%al
  80064a:	84 c0                	test   %al,%al
  80064c:	74 0d                	je     80065b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80064e:	a1 24 40 80 00       	mov    0x804024,%eax
  800653:	83 c0 10             	add    $0x10,%eax
  800656:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80065b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80065f:	7e 0a                	jle    80066b <libmain+0x59>
		binaryname = argv[0];
  800661:	8b 45 0c             	mov    0xc(%ebp),%eax
  800664:	8b 00                	mov    (%eax),%eax
  800666:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80066b:	83 ec 08             	sub    $0x8,%esp
  80066e:	ff 75 0c             	pushl  0xc(%ebp)
  800671:	ff 75 08             	pushl  0x8(%ebp)
  800674:	e8 bf f9 ff ff       	call   800038 <_main>
  800679:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80067c:	a1 00 40 80 00       	mov    0x804000,%eax
  800681:	85 c0                	test   %eax,%eax
  800683:	0f 84 d3 01 00 00    	je     80085c <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800689:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80068f:	bb df 2f 80 00       	mov    $0x802fdf,%ebx
  800694:	ba 0e 00 00 00       	mov    $0xe,%edx
  800699:	89 c7                	mov    %eax,%edi
  80069b:	89 de                	mov    %ebx,%esi
  80069d:	89 d1                	mov    %edx,%ecx
  80069f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006a1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8006a7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8006ac:	b0 00                	mov    $0x0,%al
  8006ae:	89 d7                	mov    %edx,%edi
  8006b0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8006b2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8006b9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8006bc:	83 ec 08             	sub    $0x8,%esp
  8006bf:	50                   	push   %eax
  8006c0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8006c6:	50                   	push   %eax
  8006c7:	e8 8c 1b 00 00       	call   802258 <sys_utilities>
  8006cc:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006cf:	e8 0c 17 00 00       	call   801de0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006d4:	83 ec 0c             	sub    $0xc,%esp
  8006d7:	68 7c 2e 80 00       	push   $0x802e7c
  8006dc:	e8 7b 04 00 00       	call   800b5c <cprintf>
  8006e1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006e7:	85 c0                	test   %eax,%eax
  8006e9:	74 58                	je     800743 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006eb:	e8 86 1b 00 00       	call   802276 <sys_get_optimal_num_faults>
  8006f0:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006f3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006f9:	bb 43 30 80 00       	mov    $0x803043,%ebx
  8006fe:	ba 11 00 00 00       	mov    $0x11,%edx
  800703:	89 c7                	mov    %eax,%edi
  800705:	89 de                	mov    %ebx,%esi
  800707:	89 d1                	mov    %edx,%ecx
  800709:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80070b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80070e:	b9 53 00 00 00       	mov    $0x53,%ecx
  800713:	b0 00                	mov    $0x0,%al
  800715:	89 d7                	mov    %edx,%edi
  800717:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800719:	83 ec 08             	sub    $0x8,%esp
  80071c:	ff 75 dc             	pushl  -0x24(%ebp)
  80071f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800725:	50                   	push   %eax
  800726:	e8 2d 1b 00 00       	call   802258 <sys_utilities>
  80072b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80072e:	83 ec 08             	sub    $0x8,%esp
  800731:	ff 75 dc             	pushl  -0x24(%ebp)
  800734:	68 a4 2e 80 00       	push   $0x802ea4
  800739:	e8 1e 04 00 00       	call   800b5c <cprintf>
  80073e:	83 c4 10             	add    $0x10,%esp
  800741:	eb 59                	jmp    80079c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800743:	a1 24 40 80 00       	mov    0x804024,%eax
  800748:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80074e:	a1 24 40 80 00       	mov    0x804024,%eax
  800753:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800759:	83 ec 04             	sub    $0x4,%esp
  80075c:	52                   	push   %edx
  80075d:	50                   	push   %eax
  80075e:	68 c8 2e 80 00       	push   $0x802ec8
  800763:	e8 f4 03 00 00       	call   800b5c <cprintf>
  800768:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80076b:	a1 24 40 80 00       	mov    0x804024,%eax
  800770:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800776:	a1 24 40 80 00       	mov    0x804024,%eax
  80077b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800781:	a1 24 40 80 00       	mov    0x804024,%eax
  800786:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80078c:	51                   	push   %ecx
  80078d:	52                   	push   %edx
  80078e:	50                   	push   %eax
  80078f:	68 f4 2e 80 00       	push   $0x802ef4
  800794:	e8 c3 03 00 00       	call   800b5c <cprintf>
  800799:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80079c:	a1 24 40 80 00       	mov    0x804024,%eax
  8007a1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8007a7:	83 ec 08             	sub    $0x8,%esp
  8007aa:	50                   	push   %eax
  8007ab:	68 51 2f 80 00       	push   $0x802f51
  8007b0:	e8 a7 03 00 00       	call   800b5c <cprintf>
  8007b5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007b8:	83 ec 0c             	sub    $0xc,%esp
  8007bb:	68 6a 2f 80 00       	push   $0x802f6a
  8007c0:	e8 97 03 00 00       	call   800b5c <cprintf>
  8007c5:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007c8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007cf:	eb 28                	jmp    8007f9 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007d1:	a1 24 40 80 00       	mov    0x804024,%eax
  8007d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007d9:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007df:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007e2:	83 ec 04             	sub    $0x4,%esp
  8007e5:	50                   	push   %eax
  8007e6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007e9:	68 86 2f 80 00       	push   $0x802f86
  8007ee:	e8 69 03 00 00       	call   800b5c <cprintf>
  8007f3:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007f6:	ff 45 e4             	incl   -0x1c(%ebp)
  8007f9:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8007fd:	7e d2                	jle    8007d1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007ff:	83 ec 0c             	sub    $0xc,%esp
  800802:	68 95 2f 80 00       	push   $0x802f95
  800807:	e8 50 03 00 00       	call   800b5c <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80080f:	a1 24 40 80 00       	mov    0x804024,%eax
  800814:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80081a:	83 ec 08             	sub    $0x8,%esp
  80081d:	50                   	push   %eax
  80081e:	68 9c 2f 80 00       	push   $0x802f9c
  800823:	e8 34 03 00 00       	call   800b5c <cprintf>
  800828:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80082b:	a1 24 40 80 00       	mov    0x804024,%eax
  800830:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800836:	83 ec 08             	sub    $0x8,%esp
  800839:	50                   	push   %eax
  80083a:	68 bc 2f 80 00       	push   $0x802fbc
  80083f:	e8 18 03 00 00       	call   800b5c <cprintf>
  800844:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800847:	83 ec 0c             	sub    $0xc,%esp
  80084a:	68 7c 2e 80 00       	push   $0x802e7c
  80084f:	e8 08 03 00 00       	call   800b5c <cprintf>
  800854:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800857:	e8 9e 15 00 00       	call   801dfa <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80085c:	e8 1f 00 00 00       	call   800880 <exit>
}
  800861:	90                   	nop
  800862:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800865:	5b                   	pop    %ebx
  800866:	5e                   	pop    %esi
  800867:	5f                   	pop    %edi
  800868:	5d                   	pop    %ebp
  800869:	c3                   	ret    

0080086a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80086a:	55                   	push   %ebp
  80086b:	89 e5                	mov    %esp,%ebp
  80086d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800870:	83 ec 0c             	sub    $0xc,%esp
  800873:	6a 00                	push   $0x0
  800875:	e8 aa 17 00 00       	call   802024 <sys_destroy_env>
  80087a:	83 c4 10             	add    $0x10,%esp
}
  80087d:	90                   	nop
  80087e:	c9                   	leave  
  80087f:	c3                   	ret    

00800880 <exit>:

void
exit(void)
{
  800880:	55                   	push   %ebp
  800881:	89 e5                	mov    %esp,%ebp
  800883:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800886:	e8 ff 17 00 00       	call   80208a <sys_exit_env>
}
  80088b:	90                   	nop
  80088c:	c9                   	leave  
  80088d:	c3                   	ret    

0080088e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80088e:	55                   	push   %ebp
  80088f:	89 e5                	mov    %esp,%ebp
  800891:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800894:	8d 45 10             	lea    0x10(%ebp),%eax
  800897:	83 c0 04             	add    $0x4,%eax
  80089a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80089d:	a1 28 41 80 00       	mov    0x804128,%eax
  8008a2:	85 c0                	test   %eax,%eax
  8008a4:	74 16                	je     8008bc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8008a6:	a1 28 41 80 00       	mov    0x804128,%eax
  8008ab:	83 ec 08             	sub    $0x8,%esp
  8008ae:	50                   	push   %eax
  8008af:	68 a8 30 80 00       	push   $0x8030a8
  8008b4:	e8 a3 02 00 00       	call   800b5c <cprintf>
  8008b9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008bc:	a1 04 40 80 00       	mov    0x804004,%eax
  8008c1:	83 ec 0c             	sub    $0xc,%esp
  8008c4:	ff 75 0c             	pushl  0xc(%ebp)
  8008c7:	ff 75 08             	pushl  0x8(%ebp)
  8008ca:	50                   	push   %eax
  8008cb:	68 b0 30 80 00       	push   $0x8030b0
  8008d0:	6a 74                	push   $0x74
  8008d2:	e8 b2 02 00 00       	call   800b89 <cprintf_colored>
  8008d7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008da:	8b 45 10             	mov    0x10(%ebp),%eax
  8008dd:	83 ec 08             	sub    $0x8,%esp
  8008e0:	ff 75 f4             	pushl  -0xc(%ebp)
  8008e3:	50                   	push   %eax
  8008e4:	e8 04 02 00 00       	call   800aed <vcprintf>
  8008e9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008ec:	83 ec 08             	sub    $0x8,%esp
  8008ef:	6a 00                	push   $0x0
  8008f1:	68 d8 30 80 00       	push   $0x8030d8
  8008f6:	e8 f2 01 00 00       	call   800aed <vcprintf>
  8008fb:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008fe:	e8 7d ff ff ff       	call   800880 <exit>

	// should not return here
	while (1) ;
  800903:	eb fe                	jmp    800903 <_panic+0x75>

00800905 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800905:	55                   	push   %ebp
  800906:	89 e5                	mov    %esp,%ebp
  800908:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80090b:	a1 24 40 80 00       	mov    0x804024,%eax
  800910:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800916:	8b 45 0c             	mov    0xc(%ebp),%eax
  800919:	39 c2                	cmp    %eax,%edx
  80091b:	74 14                	je     800931 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80091d:	83 ec 04             	sub    $0x4,%esp
  800920:	68 dc 30 80 00       	push   $0x8030dc
  800925:	6a 26                	push   $0x26
  800927:	68 28 31 80 00       	push   $0x803128
  80092c:	e8 5d ff ff ff       	call   80088e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800931:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800938:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80093f:	e9 c5 00 00 00       	jmp    800a09 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800944:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800947:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80094e:	8b 45 08             	mov    0x8(%ebp),%eax
  800951:	01 d0                	add    %edx,%eax
  800953:	8b 00                	mov    (%eax),%eax
  800955:	85 c0                	test   %eax,%eax
  800957:	75 08                	jne    800961 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800959:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80095c:	e9 a5 00 00 00       	jmp    800a06 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800961:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800968:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80096f:	eb 69                	jmp    8009da <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800971:	a1 24 40 80 00       	mov    0x804024,%eax
  800976:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80097c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80097f:	89 d0                	mov    %edx,%eax
  800981:	01 c0                	add    %eax,%eax
  800983:	01 d0                	add    %edx,%eax
  800985:	c1 e0 03             	shl    $0x3,%eax
  800988:	01 c8                	add    %ecx,%eax
  80098a:	8a 40 04             	mov    0x4(%eax),%al
  80098d:	84 c0                	test   %al,%al
  80098f:	75 46                	jne    8009d7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800991:	a1 24 40 80 00       	mov    0x804024,%eax
  800996:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80099c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80099f:	89 d0                	mov    %edx,%eax
  8009a1:	01 c0                	add    %eax,%eax
  8009a3:	01 d0                	add    %edx,%eax
  8009a5:	c1 e0 03             	shl    $0x3,%eax
  8009a8:	01 c8                	add    %ecx,%eax
  8009aa:	8b 00                	mov    (%eax),%eax
  8009ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8009af:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8009b2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8009b7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8009b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009bc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c6:	01 c8                	add    %ecx,%eax
  8009c8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009ca:	39 c2                	cmp    %eax,%edx
  8009cc:	75 09                	jne    8009d7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009ce:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009d5:	eb 15                	jmp    8009ec <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009d7:	ff 45 e8             	incl   -0x18(%ebp)
  8009da:	a1 24 40 80 00       	mov    0x804024,%eax
  8009df:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009e5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009e8:	39 c2                	cmp    %eax,%edx
  8009ea:	77 85                	ja     800971 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009ec:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009f0:	75 14                	jne    800a06 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009f2:	83 ec 04             	sub    $0x4,%esp
  8009f5:	68 34 31 80 00       	push   $0x803134
  8009fa:	6a 3a                	push   $0x3a
  8009fc:	68 28 31 80 00       	push   $0x803128
  800a01:	e8 88 fe ff ff       	call   80088e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800a06:	ff 45 f0             	incl   -0x10(%ebp)
  800a09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a0c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a0f:	0f 8c 2f ff ff ff    	jl     800944 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800a15:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a1c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a23:	eb 26                	jmp    800a4b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a25:	a1 24 40 80 00       	mov    0x804024,%eax
  800a2a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a30:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a33:	89 d0                	mov    %edx,%eax
  800a35:	01 c0                	add    %eax,%eax
  800a37:	01 d0                	add    %edx,%eax
  800a39:	c1 e0 03             	shl    $0x3,%eax
  800a3c:	01 c8                	add    %ecx,%eax
  800a3e:	8a 40 04             	mov    0x4(%eax),%al
  800a41:	3c 01                	cmp    $0x1,%al
  800a43:	75 03                	jne    800a48 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a45:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a48:	ff 45 e0             	incl   -0x20(%ebp)
  800a4b:	a1 24 40 80 00       	mov    0x804024,%eax
  800a50:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a56:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a59:	39 c2                	cmp    %eax,%edx
  800a5b:	77 c8                	ja     800a25 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a60:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a63:	74 14                	je     800a79 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a65:	83 ec 04             	sub    $0x4,%esp
  800a68:	68 88 31 80 00       	push   $0x803188
  800a6d:	6a 44                	push   $0x44
  800a6f:	68 28 31 80 00       	push   $0x803128
  800a74:	e8 15 fe ff ff       	call   80088e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a79:	90                   	nop
  800a7a:	c9                   	leave  
  800a7b:	c3                   	ret    

00800a7c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a7c:	55                   	push   %ebp
  800a7d:	89 e5                	mov    %esp,%ebp
  800a7f:	53                   	push   %ebx
  800a80:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a83:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a86:	8b 00                	mov    (%eax),%eax
  800a88:	8d 48 01             	lea    0x1(%eax),%ecx
  800a8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a8e:	89 0a                	mov    %ecx,(%edx)
  800a90:	8b 55 08             	mov    0x8(%ebp),%edx
  800a93:	88 d1                	mov    %dl,%cl
  800a95:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a98:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9f:	8b 00                	mov    (%eax),%eax
  800aa1:	3d ff 00 00 00       	cmp    $0xff,%eax
  800aa6:	75 30                	jne    800ad8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800aa8:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800aae:	a0 40 40 80 00       	mov    0x804040,%al
  800ab3:	0f b6 c0             	movzbl %al,%eax
  800ab6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ab9:	8b 09                	mov    (%ecx),%ecx
  800abb:	89 cb                	mov    %ecx,%ebx
  800abd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ac0:	83 c1 08             	add    $0x8,%ecx
  800ac3:	52                   	push   %edx
  800ac4:	50                   	push   %eax
  800ac5:	53                   	push   %ebx
  800ac6:	51                   	push   %ecx
  800ac7:	e8 d0 12 00 00       	call   801d9c <sys_cputs>
  800acc:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800acf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800ad8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800adb:	8b 40 04             	mov    0x4(%eax),%eax
  800ade:	8d 50 01             	lea    0x1(%eax),%edx
  800ae1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ae4:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ae7:	90                   	nop
  800ae8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800aeb:	c9                   	leave  
  800aec:	c3                   	ret    

00800aed <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800aed:	55                   	push   %ebp
  800aee:	89 e5                	mov    %esp,%ebp
  800af0:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800af6:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800afd:	00 00 00 
	b.cnt = 0;
  800b00:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800b07:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800b0a:	ff 75 0c             	pushl  0xc(%ebp)
  800b0d:	ff 75 08             	pushl  0x8(%ebp)
  800b10:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b16:	50                   	push   %eax
  800b17:	68 7c 0a 80 00       	push   $0x800a7c
  800b1c:	e8 5a 02 00 00       	call   800d7b <vprintfmt>
  800b21:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b24:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800b2a:	a0 40 40 80 00       	mov    0x804040,%al
  800b2f:	0f b6 c0             	movzbl %al,%eax
  800b32:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b38:	52                   	push   %edx
  800b39:	50                   	push   %eax
  800b3a:	51                   	push   %ecx
  800b3b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b41:	83 c0 08             	add    $0x8,%eax
  800b44:	50                   	push   %eax
  800b45:	e8 52 12 00 00       	call   801d9c <sys_cputs>
  800b4a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b4d:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b54:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b5a:	c9                   	leave  
  800b5b:	c3                   	ret    

00800b5c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b5c:	55                   	push   %ebp
  800b5d:	89 e5                	mov    %esp,%ebp
  800b5f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b62:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b69:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b72:	83 ec 08             	sub    $0x8,%esp
  800b75:	ff 75 f4             	pushl  -0xc(%ebp)
  800b78:	50                   	push   %eax
  800b79:	e8 6f ff ff ff       	call   800aed <vcprintf>
  800b7e:	83 c4 10             	add    $0x10,%esp
  800b81:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b84:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b87:	c9                   	leave  
  800b88:	c3                   	ret    

00800b89 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b89:	55                   	push   %ebp
  800b8a:	89 e5                	mov    %esp,%ebp
  800b8c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b8f:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b96:	8b 45 08             	mov    0x8(%ebp),%eax
  800b99:	c1 e0 08             	shl    $0x8,%eax
  800b9c:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800ba1:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ba4:	83 c0 04             	add    $0x4,%eax
  800ba7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800baa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bad:	83 ec 08             	sub    $0x8,%esp
  800bb0:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb3:	50                   	push   %eax
  800bb4:	e8 34 ff ff ff       	call   800aed <vcprintf>
  800bb9:	83 c4 10             	add    $0x10,%esp
  800bbc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800bbf:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800bc6:	07 00 00 

	return cnt;
  800bc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bcc:	c9                   	leave  
  800bcd:	c3                   	ret    

00800bce <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bce:	55                   	push   %ebp
  800bcf:	89 e5                	mov    %esp,%ebp
  800bd1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bd4:	e8 07 12 00 00       	call   801de0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bd9:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bdc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800be2:	83 ec 08             	sub    $0x8,%esp
  800be5:	ff 75 f4             	pushl  -0xc(%ebp)
  800be8:	50                   	push   %eax
  800be9:	e8 ff fe ff ff       	call   800aed <vcprintf>
  800bee:	83 c4 10             	add    $0x10,%esp
  800bf1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bf4:	e8 01 12 00 00       	call   801dfa <sys_unlock_cons>
	return cnt;
  800bf9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bfc:	c9                   	leave  
  800bfd:	c3                   	ret    

00800bfe <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bfe:	55                   	push   %ebp
  800bff:	89 e5                	mov    %esp,%ebp
  800c01:	53                   	push   %ebx
  800c02:	83 ec 14             	sub    $0x14,%esp
  800c05:	8b 45 10             	mov    0x10(%ebp),%eax
  800c08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0b:	8b 45 14             	mov    0x14(%ebp),%eax
  800c0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800c11:	8b 45 18             	mov    0x18(%ebp),%eax
  800c14:	ba 00 00 00 00       	mov    $0x0,%edx
  800c19:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c1c:	77 55                	ja     800c73 <printnum+0x75>
  800c1e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c21:	72 05                	jb     800c28 <printnum+0x2a>
  800c23:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c26:	77 4b                	ja     800c73 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c28:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c2b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c2e:	8b 45 18             	mov    0x18(%ebp),%eax
  800c31:	ba 00 00 00 00       	mov    $0x0,%edx
  800c36:	52                   	push   %edx
  800c37:	50                   	push   %eax
  800c38:	ff 75 f4             	pushl  -0xc(%ebp)
  800c3b:	ff 75 f0             	pushl  -0x10(%ebp)
  800c3e:	e8 cd 1d 00 00       	call   802a10 <__udivdi3>
  800c43:	83 c4 10             	add    $0x10,%esp
  800c46:	83 ec 04             	sub    $0x4,%esp
  800c49:	ff 75 20             	pushl  0x20(%ebp)
  800c4c:	53                   	push   %ebx
  800c4d:	ff 75 18             	pushl  0x18(%ebp)
  800c50:	52                   	push   %edx
  800c51:	50                   	push   %eax
  800c52:	ff 75 0c             	pushl  0xc(%ebp)
  800c55:	ff 75 08             	pushl  0x8(%ebp)
  800c58:	e8 a1 ff ff ff       	call   800bfe <printnum>
  800c5d:	83 c4 20             	add    $0x20,%esp
  800c60:	eb 1a                	jmp    800c7c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c62:	83 ec 08             	sub    $0x8,%esp
  800c65:	ff 75 0c             	pushl  0xc(%ebp)
  800c68:	ff 75 20             	pushl  0x20(%ebp)
  800c6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6e:	ff d0                	call   *%eax
  800c70:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c73:	ff 4d 1c             	decl   0x1c(%ebp)
  800c76:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c7a:	7f e6                	jg     800c62 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c7c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c7f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c87:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c8a:	53                   	push   %ebx
  800c8b:	51                   	push   %ecx
  800c8c:	52                   	push   %edx
  800c8d:	50                   	push   %eax
  800c8e:	e8 8d 1e 00 00       	call   802b20 <__umoddi3>
  800c93:	83 c4 10             	add    $0x10,%esp
  800c96:	05 f4 33 80 00       	add    $0x8033f4,%eax
  800c9b:	8a 00                	mov    (%eax),%al
  800c9d:	0f be c0             	movsbl %al,%eax
  800ca0:	83 ec 08             	sub    $0x8,%esp
  800ca3:	ff 75 0c             	pushl  0xc(%ebp)
  800ca6:	50                   	push   %eax
  800ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  800caa:	ff d0                	call   *%eax
  800cac:	83 c4 10             	add    $0x10,%esp
}
  800caf:	90                   	nop
  800cb0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800cb3:	c9                   	leave  
  800cb4:	c3                   	ret    

00800cb5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800cb5:	55                   	push   %ebp
  800cb6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cb8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cbc:	7e 1c                	jle    800cda <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc1:	8b 00                	mov    (%eax),%eax
  800cc3:	8d 50 08             	lea    0x8(%eax),%edx
  800cc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc9:	89 10                	mov    %edx,(%eax)
  800ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cce:	8b 00                	mov    (%eax),%eax
  800cd0:	83 e8 08             	sub    $0x8,%eax
  800cd3:	8b 50 04             	mov    0x4(%eax),%edx
  800cd6:	8b 00                	mov    (%eax),%eax
  800cd8:	eb 40                	jmp    800d1a <getuint+0x65>
	else if (lflag)
  800cda:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cde:	74 1e                	je     800cfe <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce3:	8b 00                	mov    (%eax),%eax
  800ce5:	8d 50 04             	lea    0x4(%eax),%edx
  800ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ceb:	89 10                	mov    %edx,(%eax)
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	8b 00                	mov    (%eax),%eax
  800cf2:	83 e8 04             	sub    $0x4,%eax
  800cf5:	8b 00                	mov    (%eax),%eax
  800cf7:	ba 00 00 00 00       	mov    $0x0,%edx
  800cfc:	eb 1c                	jmp    800d1a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	8b 00                	mov    (%eax),%eax
  800d03:	8d 50 04             	lea    0x4(%eax),%edx
  800d06:	8b 45 08             	mov    0x8(%ebp),%eax
  800d09:	89 10                	mov    %edx,(%eax)
  800d0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0e:	8b 00                	mov    (%eax),%eax
  800d10:	83 e8 04             	sub    $0x4,%eax
  800d13:	8b 00                	mov    (%eax),%eax
  800d15:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d1a:	5d                   	pop    %ebp
  800d1b:	c3                   	ret    

00800d1c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d1c:	55                   	push   %ebp
  800d1d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d1f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d23:	7e 1c                	jle    800d41 <getint+0x25>
		return va_arg(*ap, long long);
  800d25:	8b 45 08             	mov    0x8(%ebp),%eax
  800d28:	8b 00                	mov    (%eax),%eax
  800d2a:	8d 50 08             	lea    0x8(%eax),%edx
  800d2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d30:	89 10                	mov    %edx,(%eax)
  800d32:	8b 45 08             	mov    0x8(%ebp),%eax
  800d35:	8b 00                	mov    (%eax),%eax
  800d37:	83 e8 08             	sub    $0x8,%eax
  800d3a:	8b 50 04             	mov    0x4(%eax),%edx
  800d3d:	8b 00                	mov    (%eax),%eax
  800d3f:	eb 38                	jmp    800d79 <getint+0x5d>
	else if (lflag)
  800d41:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d45:	74 1a                	je     800d61 <getint+0x45>
		return va_arg(*ap, long);
  800d47:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4a:	8b 00                	mov    (%eax),%eax
  800d4c:	8d 50 04             	lea    0x4(%eax),%edx
  800d4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d52:	89 10                	mov    %edx,(%eax)
  800d54:	8b 45 08             	mov    0x8(%ebp),%eax
  800d57:	8b 00                	mov    (%eax),%eax
  800d59:	83 e8 04             	sub    $0x4,%eax
  800d5c:	8b 00                	mov    (%eax),%eax
  800d5e:	99                   	cltd   
  800d5f:	eb 18                	jmp    800d79 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d61:	8b 45 08             	mov    0x8(%ebp),%eax
  800d64:	8b 00                	mov    (%eax),%eax
  800d66:	8d 50 04             	lea    0x4(%eax),%edx
  800d69:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6c:	89 10                	mov    %edx,(%eax)
  800d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d71:	8b 00                	mov    (%eax),%eax
  800d73:	83 e8 04             	sub    $0x4,%eax
  800d76:	8b 00                	mov    (%eax),%eax
  800d78:	99                   	cltd   
}
  800d79:	5d                   	pop    %ebp
  800d7a:	c3                   	ret    

00800d7b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d7b:	55                   	push   %ebp
  800d7c:	89 e5                	mov    %esp,%ebp
  800d7e:	56                   	push   %esi
  800d7f:	53                   	push   %ebx
  800d80:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d83:	eb 17                	jmp    800d9c <vprintfmt+0x21>
			if (ch == '\0')
  800d85:	85 db                	test   %ebx,%ebx
  800d87:	0f 84 c1 03 00 00    	je     80114e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d8d:	83 ec 08             	sub    $0x8,%esp
  800d90:	ff 75 0c             	pushl  0xc(%ebp)
  800d93:	53                   	push   %ebx
  800d94:	8b 45 08             	mov    0x8(%ebp),%eax
  800d97:	ff d0                	call   *%eax
  800d99:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d9c:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9f:	8d 50 01             	lea    0x1(%eax),%edx
  800da2:	89 55 10             	mov    %edx,0x10(%ebp)
  800da5:	8a 00                	mov    (%eax),%al
  800da7:	0f b6 d8             	movzbl %al,%ebx
  800daa:	83 fb 25             	cmp    $0x25,%ebx
  800dad:	75 d6                	jne    800d85 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800daf:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800db3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800dba:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800dc1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dc8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800dcf:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd2:	8d 50 01             	lea    0x1(%eax),%edx
  800dd5:	89 55 10             	mov    %edx,0x10(%ebp)
  800dd8:	8a 00                	mov    (%eax),%al
  800dda:	0f b6 d8             	movzbl %al,%ebx
  800ddd:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800de0:	83 f8 5b             	cmp    $0x5b,%eax
  800de3:	0f 87 3d 03 00 00    	ja     801126 <vprintfmt+0x3ab>
  800de9:	8b 04 85 18 34 80 00 	mov    0x803418(,%eax,4),%eax
  800df0:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800df2:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800df6:	eb d7                	jmp    800dcf <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800df8:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dfc:	eb d1                	jmp    800dcf <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dfe:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800e05:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e08:	89 d0                	mov    %edx,%eax
  800e0a:	c1 e0 02             	shl    $0x2,%eax
  800e0d:	01 d0                	add    %edx,%eax
  800e0f:	01 c0                	add    %eax,%eax
  800e11:	01 d8                	add    %ebx,%eax
  800e13:	83 e8 30             	sub    $0x30,%eax
  800e16:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e19:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1c:	8a 00                	mov    (%eax),%al
  800e1e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e21:	83 fb 2f             	cmp    $0x2f,%ebx
  800e24:	7e 3e                	jle    800e64 <vprintfmt+0xe9>
  800e26:	83 fb 39             	cmp    $0x39,%ebx
  800e29:	7f 39                	jg     800e64 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e2b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e2e:	eb d5                	jmp    800e05 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e30:	8b 45 14             	mov    0x14(%ebp),%eax
  800e33:	83 c0 04             	add    $0x4,%eax
  800e36:	89 45 14             	mov    %eax,0x14(%ebp)
  800e39:	8b 45 14             	mov    0x14(%ebp),%eax
  800e3c:	83 e8 04             	sub    $0x4,%eax
  800e3f:	8b 00                	mov    (%eax),%eax
  800e41:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e44:	eb 1f                	jmp    800e65 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e46:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e4a:	79 83                	jns    800dcf <vprintfmt+0x54>
				width = 0;
  800e4c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e53:	e9 77 ff ff ff       	jmp    800dcf <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e58:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e5f:	e9 6b ff ff ff       	jmp    800dcf <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e64:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e65:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e69:	0f 89 60 ff ff ff    	jns    800dcf <vprintfmt+0x54>
				width = precision, precision = -1;
  800e6f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e72:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e75:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e7c:	e9 4e ff ff ff       	jmp    800dcf <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e81:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e84:	e9 46 ff ff ff       	jmp    800dcf <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e89:	8b 45 14             	mov    0x14(%ebp),%eax
  800e8c:	83 c0 04             	add    $0x4,%eax
  800e8f:	89 45 14             	mov    %eax,0x14(%ebp)
  800e92:	8b 45 14             	mov    0x14(%ebp),%eax
  800e95:	83 e8 04             	sub    $0x4,%eax
  800e98:	8b 00                	mov    (%eax),%eax
  800e9a:	83 ec 08             	sub    $0x8,%esp
  800e9d:	ff 75 0c             	pushl  0xc(%ebp)
  800ea0:	50                   	push   %eax
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	ff d0                	call   *%eax
  800ea6:	83 c4 10             	add    $0x10,%esp
			break;
  800ea9:	e9 9b 02 00 00       	jmp    801149 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800eae:	8b 45 14             	mov    0x14(%ebp),%eax
  800eb1:	83 c0 04             	add    $0x4,%eax
  800eb4:	89 45 14             	mov    %eax,0x14(%ebp)
  800eb7:	8b 45 14             	mov    0x14(%ebp),%eax
  800eba:	83 e8 04             	sub    $0x4,%eax
  800ebd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ebf:	85 db                	test   %ebx,%ebx
  800ec1:	79 02                	jns    800ec5 <vprintfmt+0x14a>
				err = -err;
  800ec3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ec5:	83 fb 64             	cmp    $0x64,%ebx
  800ec8:	7f 0b                	jg     800ed5 <vprintfmt+0x15a>
  800eca:	8b 34 9d 60 32 80 00 	mov    0x803260(,%ebx,4),%esi
  800ed1:	85 f6                	test   %esi,%esi
  800ed3:	75 19                	jne    800eee <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ed5:	53                   	push   %ebx
  800ed6:	68 05 34 80 00       	push   $0x803405
  800edb:	ff 75 0c             	pushl  0xc(%ebp)
  800ede:	ff 75 08             	pushl  0x8(%ebp)
  800ee1:	e8 70 02 00 00       	call   801156 <printfmt>
  800ee6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ee9:	e9 5b 02 00 00       	jmp    801149 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800eee:	56                   	push   %esi
  800eef:	68 0e 34 80 00       	push   $0x80340e
  800ef4:	ff 75 0c             	pushl  0xc(%ebp)
  800ef7:	ff 75 08             	pushl  0x8(%ebp)
  800efa:	e8 57 02 00 00       	call   801156 <printfmt>
  800eff:	83 c4 10             	add    $0x10,%esp
			break;
  800f02:	e9 42 02 00 00       	jmp    801149 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800f07:	8b 45 14             	mov    0x14(%ebp),%eax
  800f0a:	83 c0 04             	add    $0x4,%eax
  800f0d:	89 45 14             	mov    %eax,0x14(%ebp)
  800f10:	8b 45 14             	mov    0x14(%ebp),%eax
  800f13:	83 e8 04             	sub    $0x4,%eax
  800f16:	8b 30                	mov    (%eax),%esi
  800f18:	85 f6                	test   %esi,%esi
  800f1a:	75 05                	jne    800f21 <vprintfmt+0x1a6>
				p = "(null)";
  800f1c:	be 11 34 80 00       	mov    $0x803411,%esi
			if (width > 0 && padc != '-')
  800f21:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f25:	7e 6d                	jle    800f94 <vprintfmt+0x219>
  800f27:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f2b:	74 67                	je     800f94 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f30:	83 ec 08             	sub    $0x8,%esp
  800f33:	50                   	push   %eax
  800f34:	56                   	push   %esi
  800f35:	e8 26 05 00 00       	call   801460 <strnlen>
  800f3a:	83 c4 10             	add    $0x10,%esp
  800f3d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f40:	eb 16                	jmp    800f58 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f42:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f46:	83 ec 08             	sub    $0x8,%esp
  800f49:	ff 75 0c             	pushl  0xc(%ebp)
  800f4c:	50                   	push   %eax
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	ff d0                	call   *%eax
  800f52:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f55:	ff 4d e4             	decl   -0x1c(%ebp)
  800f58:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f5c:	7f e4                	jg     800f42 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f5e:	eb 34                	jmp    800f94 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f60:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f64:	74 1c                	je     800f82 <vprintfmt+0x207>
  800f66:	83 fb 1f             	cmp    $0x1f,%ebx
  800f69:	7e 05                	jle    800f70 <vprintfmt+0x1f5>
  800f6b:	83 fb 7e             	cmp    $0x7e,%ebx
  800f6e:	7e 12                	jle    800f82 <vprintfmt+0x207>
					putch('?', putdat);
  800f70:	83 ec 08             	sub    $0x8,%esp
  800f73:	ff 75 0c             	pushl  0xc(%ebp)
  800f76:	6a 3f                	push   $0x3f
  800f78:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7b:	ff d0                	call   *%eax
  800f7d:	83 c4 10             	add    $0x10,%esp
  800f80:	eb 0f                	jmp    800f91 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f82:	83 ec 08             	sub    $0x8,%esp
  800f85:	ff 75 0c             	pushl  0xc(%ebp)
  800f88:	53                   	push   %ebx
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8c:	ff d0                	call   *%eax
  800f8e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f91:	ff 4d e4             	decl   -0x1c(%ebp)
  800f94:	89 f0                	mov    %esi,%eax
  800f96:	8d 70 01             	lea    0x1(%eax),%esi
  800f99:	8a 00                	mov    (%eax),%al
  800f9b:	0f be d8             	movsbl %al,%ebx
  800f9e:	85 db                	test   %ebx,%ebx
  800fa0:	74 24                	je     800fc6 <vprintfmt+0x24b>
  800fa2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fa6:	78 b8                	js     800f60 <vprintfmt+0x1e5>
  800fa8:	ff 4d e0             	decl   -0x20(%ebp)
  800fab:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800faf:	79 af                	jns    800f60 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fb1:	eb 13                	jmp    800fc6 <vprintfmt+0x24b>
				putch(' ', putdat);
  800fb3:	83 ec 08             	sub    $0x8,%esp
  800fb6:	ff 75 0c             	pushl  0xc(%ebp)
  800fb9:	6a 20                	push   $0x20
  800fbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbe:	ff d0                	call   *%eax
  800fc0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fc3:	ff 4d e4             	decl   -0x1c(%ebp)
  800fc6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fca:	7f e7                	jg     800fb3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fcc:	e9 78 01 00 00       	jmp    801149 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fd1:	83 ec 08             	sub    $0x8,%esp
  800fd4:	ff 75 e8             	pushl  -0x18(%ebp)
  800fd7:	8d 45 14             	lea    0x14(%ebp),%eax
  800fda:	50                   	push   %eax
  800fdb:	e8 3c fd ff ff       	call   800d1c <getint>
  800fe0:	83 c4 10             	add    $0x10,%esp
  800fe3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fe6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fe9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fef:	85 d2                	test   %edx,%edx
  800ff1:	79 23                	jns    801016 <vprintfmt+0x29b>
				putch('-', putdat);
  800ff3:	83 ec 08             	sub    $0x8,%esp
  800ff6:	ff 75 0c             	pushl  0xc(%ebp)
  800ff9:	6a 2d                	push   $0x2d
  800ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffe:	ff d0                	call   *%eax
  801000:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801003:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801006:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801009:	f7 d8                	neg    %eax
  80100b:	83 d2 00             	adc    $0x0,%edx
  80100e:	f7 da                	neg    %edx
  801010:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801013:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801016:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80101d:	e9 bc 00 00 00       	jmp    8010de <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801022:	83 ec 08             	sub    $0x8,%esp
  801025:	ff 75 e8             	pushl  -0x18(%ebp)
  801028:	8d 45 14             	lea    0x14(%ebp),%eax
  80102b:	50                   	push   %eax
  80102c:	e8 84 fc ff ff       	call   800cb5 <getuint>
  801031:	83 c4 10             	add    $0x10,%esp
  801034:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801037:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80103a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801041:	e9 98 00 00 00       	jmp    8010de <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801046:	83 ec 08             	sub    $0x8,%esp
  801049:	ff 75 0c             	pushl  0xc(%ebp)
  80104c:	6a 58                	push   $0x58
  80104e:	8b 45 08             	mov    0x8(%ebp),%eax
  801051:	ff d0                	call   *%eax
  801053:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801056:	83 ec 08             	sub    $0x8,%esp
  801059:	ff 75 0c             	pushl  0xc(%ebp)
  80105c:	6a 58                	push   $0x58
  80105e:	8b 45 08             	mov    0x8(%ebp),%eax
  801061:	ff d0                	call   *%eax
  801063:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801066:	83 ec 08             	sub    $0x8,%esp
  801069:	ff 75 0c             	pushl  0xc(%ebp)
  80106c:	6a 58                	push   $0x58
  80106e:	8b 45 08             	mov    0x8(%ebp),%eax
  801071:	ff d0                	call   *%eax
  801073:	83 c4 10             	add    $0x10,%esp
			break;
  801076:	e9 ce 00 00 00       	jmp    801149 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80107b:	83 ec 08             	sub    $0x8,%esp
  80107e:	ff 75 0c             	pushl  0xc(%ebp)
  801081:	6a 30                	push   $0x30
  801083:	8b 45 08             	mov    0x8(%ebp),%eax
  801086:	ff d0                	call   *%eax
  801088:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80108b:	83 ec 08             	sub    $0x8,%esp
  80108e:	ff 75 0c             	pushl  0xc(%ebp)
  801091:	6a 78                	push   $0x78
  801093:	8b 45 08             	mov    0x8(%ebp),%eax
  801096:	ff d0                	call   *%eax
  801098:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80109b:	8b 45 14             	mov    0x14(%ebp),%eax
  80109e:	83 c0 04             	add    $0x4,%eax
  8010a1:	89 45 14             	mov    %eax,0x14(%ebp)
  8010a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8010a7:	83 e8 04             	sub    $0x4,%eax
  8010aa:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8010ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010af:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8010b6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010bd:	eb 1f                	jmp    8010de <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010bf:	83 ec 08             	sub    $0x8,%esp
  8010c2:	ff 75 e8             	pushl  -0x18(%ebp)
  8010c5:	8d 45 14             	lea    0x14(%ebp),%eax
  8010c8:	50                   	push   %eax
  8010c9:	e8 e7 fb ff ff       	call   800cb5 <getuint>
  8010ce:	83 c4 10             	add    $0x10,%esp
  8010d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010d4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010d7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010de:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010e5:	83 ec 04             	sub    $0x4,%esp
  8010e8:	52                   	push   %edx
  8010e9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010ec:	50                   	push   %eax
  8010ed:	ff 75 f4             	pushl  -0xc(%ebp)
  8010f0:	ff 75 f0             	pushl  -0x10(%ebp)
  8010f3:	ff 75 0c             	pushl  0xc(%ebp)
  8010f6:	ff 75 08             	pushl  0x8(%ebp)
  8010f9:	e8 00 fb ff ff       	call   800bfe <printnum>
  8010fe:	83 c4 20             	add    $0x20,%esp
			break;
  801101:	eb 46                	jmp    801149 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801103:	83 ec 08             	sub    $0x8,%esp
  801106:	ff 75 0c             	pushl  0xc(%ebp)
  801109:	53                   	push   %ebx
  80110a:	8b 45 08             	mov    0x8(%ebp),%eax
  80110d:	ff d0                	call   *%eax
  80110f:	83 c4 10             	add    $0x10,%esp
			break;
  801112:	eb 35                	jmp    801149 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801114:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80111b:	eb 2c                	jmp    801149 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80111d:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801124:	eb 23                	jmp    801149 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801126:	83 ec 08             	sub    $0x8,%esp
  801129:	ff 75 0c             	pushl  0xc(%ebp)
  80112c:	6a 25                	push   $0x25
  80112e:	8b 45 08             	mov    0x8(%ebp),%eax
  801131:	ff d0                	call   *%eax
  801133:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801136:	ff 4d 10             	decl   0x10(%ebp)
  801139:	eb 03                	jmp    80113e <vprintfmt+0x3c3>
  80113b:	ff 4d 10             	decl   0x10(%ebp)
  80113e:	8b 45 10             	mov    0x10(%ebp),%eax
  801141:	48                   	dec    %eax
  801142:	8a 00                	mov    (%eax),%al
  801144:	3c 25                	cmp    $0x25,%al
  801146:	75 f3                	jne    80113b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801148:	90                   	nop
		}
	}
  801149:	e9 35 fc ff ff       	jmp    800d83 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80114e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80114f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801152:	5b                   	pop    %ebx
  801153:	5e                   	pop    %esi
  801154:	5d                   	pop    %ebp
  801155:	c3                   	ret    

00801156 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801156:	55                   	push   %ebp
  801157:	89 e5                	mov    %esp,%ebp
  801159:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80115c:	8d 45 10             	lea    0x10(%ebp),%eax
  80115f:	83 c0 04             	add    $0x4,%eax
  801162:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801165:	8b 45 10             	mov    0x10(%ebp),%eax
  801168:	ff 75 f4             	pushl  -0xc(%ebp)
  80116b:	50                   	push   %eax
  80116c:	ff 75 0c             	pushl  0xc(%ebp)
  80116f:	ff 75 08             	pushl  0x8(%ebp)
  801172:	e8 04 fc ff ff       	call   800d7b <vprintfmt>
  801177:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80117a:	90                   	nop
  80117b:	c9                   	leave  
  80117c:	c3                   	ret    

0080117d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80117d:	55                   	push   %ebp
  80117e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801180:	8b 45 0c             	mov    0xc(%ebp),%eax
  801183:	8b 40 08             	mov    0x8(%eax),%eax
  801186:	8d 50 01             	lea    0x1(%eax),%edx
  801189:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80118f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801192:	8b 10                	mov    (%eax),%edx
  801194:	8b 45 0c             	mov    0xc(%ebp),%eax
  801197:	8b 40 04             	mov    0x4(%eax),%eax
  80119a:	39 c2                	cmp    %eax,%edx
  80119c:	73 12                	jae    8011b0 <sprintputch+0x33>
		*b->buf++ = ch;
  80119e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a1:	8b 00                	mov    (%eax),%eax
  8011a3:	8d 48 01             	lea    0x1(%eax),%ecx
  8011a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8011a9:	89 0a                	mov    %ecx,(%edx)
  8011ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8011ae:	88 10                	mov    %dl,(%eax)
}
  8011b0:	90                   	nop
  8011b1:	5d                   	pop    %ebp
  8011b2:	c3                   	ret    

008011b3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8011b3:	55                   	push   %ebp
  8011b4:	89 e5                	mov    %esp,%ebp
  8011b6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c8:	01 d0                	add    %edx,%eax
  8011ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011cd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011d4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011d8:	74 06                	je     8011e0 <vsnprintf+0x2d>
  8011da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011de:	7f 07                	jg     8011e7 <vsnprintf+0x34>
		return -E_INVAL;
  8011e0:	b8 03 00 00 00       	mov    $0x3,%eax
  8011e5:	eb 20                	jmp    801207 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011e7:	ff 75 14             	pushl  0x14(%ebp)
  8011ea:	ff 75 10             	pushl  0x10(%ebp)
  8011ed:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011f0:	50                   	push   %eax
  8011f1:	68 7d 11 80 00       	push   $0x80117d
  8011f6:	e8 80 fb ff ff       	call   800d7b <vprintfmt>
  8011fb:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801201:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801204:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801207:	c9                   	leave  
  801208:	c3                   	ret    

00801209 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801209:	55                   	push   %ebp
  80120a:	89 e5                	mov    %esp,%ebp
  80120c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80120f:	8d 45 10             	lea    0x10(%ebp),%eax
  801212:	83 c0 04             	add    $0x4,%eax
  801215:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801218:	8b 45 10             	mov    0x10(%ebp),%eax
  80121b:	ff 75 f4             	pushl  -0xc(%ebp)
  80121e:	50                   	push   %eax
  80121f:	ff 75 0c             	pushl  0xc(%ebp)
  801222:	ff 75 08             	pushl  0x8(%ebp)
  801225:	e8 89 ff ff ff       	call   8011b3 <vsnprintf>
  80122a:	83 c4 10             	add    $0x10,%esp
  80122d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801230:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801233:	c9                   	leave  
  801234:	c3                   	ret    

00801235 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801235:	55                   	push   %ebp
  801236:	89 e5                	mov    %esp,%ebp
  801238:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80123b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80123f:	74 13                	je     801254 <readline+0x1f>
		cprintf("%s", prompt);
  801241:	83 ec 08             	sub    $0x8,%esp
  801244:	ff 75 08             	pushl  0x8(%ebp)
  801247:	68 88 35 80 00       	push   $0x803588
  80124c:	e8 0b f9 ff ff       	call   800b5c <cprintf>
  801251:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801254:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80125b:	83 ec 0c             	sub    $0xc,%esp
  80125e:	6a 00                	push   $0x0
  801260:	e8 a3 f3 ff ff       	call   800608 <iscons>
  801265:	83 c4 10             	add    $0x10,%esp
  801268:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80126b:	e8 7f f3 ff ff       	call   8005ef <getchar>
  801270:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801273:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801277:	79 22                	jns    80129b <readline+0x66>
			if (c != -E_EOF)
  801279:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80127d:	0f 84 ad 00 00 00    	je     801330 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801283:	83 ec 08             	sub    $0x8,%esp
  801286:	ff 75 ec             	pushl  -0x14(%ebp)
  801289:	68 8b 35 80 00       	push   $0x80358b
  80128e:	e8 c9 f8 ff ff       	call   800b5c <cprintf>
  801293:	83 c4 10             	add    $0x10,%esp
			break;
  801296:	e9 95 00 00 00       	jmp    801330 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80129b:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  80129f:	7e 34                	jle    8012d5 <readline+0xa0>
  8012a1:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8012a8:	7f 2b                	jg     8012d5 <readline+0xa0>
			if (echoing)
  8012aa:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012ae:	74 0e                	je     8012be <readline+0x89>
				cputchar(c);
  8012b0:	83 ec 0c             	sub    $0xc,%esp
  8012b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8012b6:	e8 15 f3 ff ff       	call   8005d0 <cputchar>
  8012bb:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8012be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012c1:	8d 50 01             	lea    0x1(%eax),%edx
  8012c4:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8012c7:	89 c2                	mov    %eax,%edx
  8012c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cc:	01 d0                	add    %edx,%eax
  8012ce:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012d1:	88 10                	mov    %dl,(%eax)
  8012d3:	eb 56                	jmp    80132b <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012d5:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012d9:	75 1f                	jne    8012fa <readline+0xc5>
  8012db:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012df:	7e 19                	jle    8012fa <readline+0xc5>
			if (echoing)
  8012e1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012e5:	74 0e                	je     8012f5 <readline+0xc0>
				cputchar(c);
  8012e7:	83 ec 0c             	sub    $0xc,%esp
  8012ea:	ff 75 ec             	pushl  -0x14(%ebp)
  8012ed:	e8 de f2 ff ff       	call   8005d0 <cputchar>
  8012f2:	83 c4 10             	add    $0x10,%esp

			i--;
  8012f5:	ff 4d f4             	decl   -0xc(%ebp)
  8012f8:	eb 31                	jmp    80132b <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012fa:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012fe:	74 0a                	je     80130a <readline+0xd5>
  801300:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801304:	0f 85 61 ff ff ff    	jne    80126b <readline+0x36>
			if (echoing)
  80130a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80130e:	74 0e                	je     80131e <readline+0xe9>
				cputchar(c);
  801310:	83 ec 0c             	sub    $0xc,%esp
  801313:	ff 75 ec             	pushl  -0x14(%ebp)
  801316:	e8 b5 f2 ff ff       	call   8005d0 <cputchar>
  80131b:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  80131e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801321:	8b 45 0c             	mov    0xc(%ebp),%eax
  801324:	01 d0                	add    %edx,%eax
  801326:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801329:	eb 06                	jmp    801331 <readline+0xfc>
		}
	}
  80132b:	e9 3b ff ff ff       	jmp    80126b <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801330:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801331:	90                   	nop
  801332:	c9                   	leave  
  801333:	c3                   	ret    

00801334 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801334:	55                   	push   %ebp
  801335:	89 e5                	mov    %esp,%ebp
  801337:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80133a:	e8 a1 0a 00 00       	call   801de0 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80133f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801343:	74 13                	je     801358 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801345:	83 ec 08             	sub    $0x8,%esp
  801348:	ff 75 08             	pushl  0x8(%ebp)
  80134b:	68 88 35 80 00       	push   $0x803588
  801350:	e8 07 f8 ff ff       	call   800b5c <cprintf>
  801355:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801358:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  80135f:	83 ec 0c             	sub    $0xc,%esp
  801362:	6a 00                	push   $0x0
  801364:	e8 9f f2 ff ff       	call   800608 <iscons>
  801369:	83 c4 10             	add    $0x10,%esp
  80136c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  80136f:	e8 7b f2 ff ff       	call   8005ef <getchar>
  801374:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801377:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80137b:	79 22                	jns    80139f <atomic_readline+0x6b>
				if (c != -E_EOF)
  80137d:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801381:	0f 84 ad 00 00 00    	je     801434 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801387:	83 ec 08             	sub    $0x8,%esp
  80138a:	ff 75 ec             	pushl  -0x14(%ebp)
  80138d:	68 8b 35 80 00       	push   $0x80358b
  801392:	e8 c5 f7 ff ff       	call   800b5c <cprintf>
  801397:	83 c4 10             	add    $0x10,%esp
				break;
  80139a:	e9 95 00 00 00       	jmp    801434 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  80139f:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8013a3:	7e 34                	jle    8013d9 <atomic_readline+0xa5>
  8013a5:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8013ac:	7f 2b                	jg     8013d9 <atomic_readline+0xa5>
				if (echoing)
  8013ae:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013b2:	74 0e                	je     8013c2 <atomic_readline+0x8e>
					cputchar(c);
  8013b4:	83 ec 0c             	sub    $0xc,%esp
  8013b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8013ba:	e8 11 f2 ff ff       	call   8005d0 <cputchar>
  8013bf:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8013c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013c5:	8d 50 01             	lea    0x1(%eax),%edx
  8013c8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013cb:	89 c2                	mov    %eax,%edx
  8013cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d0:	01 d0                	add    %edx,%eax
  8013d2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013d5:	88 10                	mov    %dl,(%eax)
  8013d7:	eb 56                	jmp    80142f <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013d9:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013dd:	75 1f                	jne    8013fe <atomic_readline+0xca>
  8013df:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013e3:	7e 19                	jle    8013fe <atomic_readline+0xca>
				if (echoing)
  8013e5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013e9:	74 0e                	je     8013f9 <atomic_readline+0xc5>
					cputchar(c);
  8013eb:	83 ec 0c             	sub    $0xc,%esp
  8013ee:	ff 75 ec             	pushl  -0x14(%ebp)
  8013f1:	e8 da f1 ff ff       	call   8005d0 <cputchar>
  8013f6:	83 c4 10             	add    $0x10,%esp
				i--;
  8013f9:	ff 4d f4             	decl   -0xc(%ebp)
  8013fc:	eb 31                	jmp    80142f <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013fe:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801402:	74 0a                	je     80140e <atomic_readline+0xda>
  801404:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801408:	0f 85 61 ff ff ff    	jne    80136f <atomic_readline+0x3b>
				if (echoing)
  80140e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801412:	74 0e                	je     801422 <atomic_readline+0xee>
					cputchar(c);
  801414:	83 ec 0c             	sub    $0xc,%esp
  801417:	ff 75 ec             	pushl  -0x14(%ebp)
  80141a:	e8 b1 f1 ff ff       	call   8005d0 <cputchar>
  80141f:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801422:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801425:	8b 45 0c             	mov    0xc(%ebp),%eax
  801428:	01 d0                	add    %edx,%eax
  80142a:	c6 00 00             	movb   $0x0,(%eax)
				break;
  80142d:	eb 06                	jmp    801435 <atomic_readline+0x101>
			}
		}
  80142f:	e9 3b ff ff ff       	jmp    80136f <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801434:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801435:	e8 c0 09 00 00       	call   801dfa <sys_unlock_cons>
}
  80143a:	90                   	nop
  80143b:	c9                   	leave  
  80143c:	c3                   	ret    

0080143d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80143d:	55                   	push   %ebp
  80143e:	89 e5                	mov    %esp,%ebp
  801440:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801443:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80144a:	eb 06                	jmp    801452 <strlen+0x15>
		n++;
  80144c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80144f:	ff 45 08             	incl   0x8(%ebp)
  801452:	8b 45 08             	mov    0x8(%ebp),%eax
  801455:	8a 00                	mov    (%eax),%al
  801457:	84 c0                	test   %al,%al
  801459:	75 f1                	jne    80144c <strlen+0xf>
		n++;
	return n;
  80145b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80145e:	c9                   	leave  
  80145f:	c3                   	ret    

00801460 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801460:	55                   	push   %ebp
  801461:	89 e5                	mov    %esp,%ebp
  801463:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801466:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80146d:	eb 09                	jmp    801478 <strnlen+0x18>
		n++;
  80146f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801472:	ff 45 08             	incl   0x8(%ebp)
  801475:	ff 4d 0c             	decl   0xc(%ebp)
  801478:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80147c:	74 09                	je     801487 <strnlen+0x27>
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	8a 00                	mov    (%eax),%al
  801483:	84 c0                	test   %al,%al
  801485:	75 e8                	jne    80146f <strnlen+0xf>
		n++;
	return n;
  801487:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80148a:	c9                   	leave  
  80148b:	c3                   	ret    

0080148c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80148c:	55                   	push   %ebp
  80148d:	89 e5                	mov    %esp,%ebp
  80148f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801492:	8b 45 08             	mov    0x8(%ebp),%eax
  801495:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801498:	90                   	nop
  801499:	8b 45 08             	mov    0x8(%ebp),%eax
  80149c:	8d 50 01             	lea    0x1(%eax),%edx
  80149f:	89 55 08             	mov    %edx,0x8(%ebp)
  8014a2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014a5:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014a8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014ab:	8a 12                	mov    (%edx),%dl
  8014ad:	88 10                	mov    %dl,(%eax)
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	84 c0                	test   %al,%al
  8014b3:	75 e4                	jne    801499 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014b5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014b8:	c9                   	leave  
  8014b9:	c3                   	ret    

008014ba <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014ba:	55                   	push   %ebp
  8014bb:	89 e5                	mov    %esp,%ebp
  8014bd:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014c6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014cd:	eb 1f                	jmp    8014ee <strncpy+0x34>
		*dst++ = *src;
  8014cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d2:	8d 50 01             	lea    0x1(%eax),%edx
  8014d5:	89 55 08             	mov    %edx,0x8(%ebp)
  8014d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014db:	8a 12                	mov    (%edx),%dl
  8014dd:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e2:	8a 00                	mov    (%eax),%al
  8014e4:	84 c0                	test   %al,%al
  8014e6:	74 03                	je     8014eb <strncpy+0x31>
			src++;
  8014e8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014eb:	ff 45 fc             	incl   -0x4(%ebp)
  8014ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014f1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014f4:	72 d9                	jb     8014cf <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014f9:	c9                   	leave  
  8014fa:	c3                   	ret    

008014fb <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014fb:	55                   	push   %ebp
  8014fc:	89 e5                	mov    %esp,%ebp
  8014fe:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801501:	8b 45 08             	mov    0x8(%ebp),%eax
  801504:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801507:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80150b:	74 30                	je     80153d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80150d:	eb 16                	jmp    801525 <strlcpy+0x2a>
			*dst++ = *src++;
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
  801512:	8d 50 01             	lea    0x1(%eax),%edx
  801515:	89 55 08             	mov    %edx,0x8(%ebp)
  801518:	8b 55 0c             	mov    0xc(%ebp),%edx
  80151b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80151e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801521:	8a 12                	mov    (%edx),%dl
  801523:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801525:	ff 4d 10             	decl   0x10(%ebp)
  801528:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80152c:	74 09                	je     801537 <strlcpy+0x3c>
  80152e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801531:	8a 00                	mov    (%eax),%al
  801533:	84 c0                	test   %al,%al
  801535:	75 d8                	jne    80150f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801537:	8b 45 08             	mov    0x8(%ebp),%eax
  80153a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80153d:	8b 55 08             	mov    0x8(%ebp),%edx
  801540:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801543:	29 c2                	sub    %eax,%edx
  801545:	89 d0                	mov    %edx,%eax
}
  801547:	c9                   	leave  
  801548:	c3                   	ret    

00801549 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801549:	55                   	push   %ebp
  80154a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80154c:	eb 06                	jmp    801554 <strcmp+0xb>
		p++, q++;
  80154e:	ff 45 08             	incl   0x8(%ebp)
  801551:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801554:	8b 45 08             	mov    0x8(%ebp),%eax
  801557:	8a 00                	mov    (%eax),%al
  801559:	84 c0                	test   %al,%al
  80155b:	74 0e                	je     80156b <strcmp+0x22>
  80155d:	8b 45 08             	mov    0x8(%ebp),%eax
  801560:	8a 10                	mov    (%eax),%dl
  801562:	8b 45 0c             	mov    0xc(%ebp),%eax
  801565:	8a 00                	mov    (%eax),%al
  801567:	38 c2                	cmp    %al,%dl
  801569:	74 e3                	je     80154e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	8a 00                	mov    (%eax),%al
  801570:	0f b6 d0             	movzbl %al,%edx
  801573:	8b 45 0c             	mov    0xc(%ebp),%eax
  801576:	8a 00                	mov    (%eax),%al
  801578:	0f b6 c0             	movzbl %al,%eax
  80157b:	29 c2                	sub    %eax,%edx
  80157d:	89 d0                	mov    %edx,%eax
}
  80157f:	5d                   	pop    %ebp
  801580:	c3                   	ret    

00801581 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801581:	55                   	push   %ebp
  801582:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801584:	eb 09                	jmp    80158f <strncmp+0xe>
		n--, p++, q++;
  801586:	ff 4d 10             	decl   0x10(%ebp)
  801589:	ff 45 08             	incl   0x8(%ebp)
  80158c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80158f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801593:	74 17                	je     8015ac <strncmp+0x2b>
  801595:	8b 45 08             	mov    0x8(%ebp),%eax
  801598:	8a 00                	mov    (%eax),%al
  80159a:	84 c0                	test   %al,%al
  80159c:	74 0e                	je     8015ac <strncmp+0x2b>
  80159e:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a1:	8a 10                	mov    (%eax),%dl
  8015a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a6:	8a 00                	mov    (%eax),%al
  8015a8:	38 c2                	cmp    %al,%dl
  8015aa:	74 da                	je     801586 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8015ac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015b0:	75 07                	jne    8015b9 <strncmp+0x38>
		return 0;
  8015b2:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b7:	eb 14                	jmp    8015cd <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015bc:	8a 00                	mov    (%eax),%al
  8015be:	0f b6 d0             	movzbl %al,%edx
  8015c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c4:	8a 00                	mov    (%eax),%al
  8015c6:	0f b6 c0             	movzbl %al,%eax
  8015c9:	29 c2                	sub    %eax,%edx
  8015cb:	89 d0                	mov    %edx,%eax
}
  8015cd:	5d                   	pop    %ebp
  8015ce:	c3                   	ret    

008015cf <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015cf:	55                   	push   %ebp
  8015d0:	89 e5                	mov    %esp,%ebp
  8015d2:	83 ec 04             	sub    $0x4,%esp
  8015d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015db:	eb 12                	jmp    8015ef <strchr+0x20>
		if (*s == c)
  8015dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e0:	8a 00                	mov    (%eax),%al
  8015e2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015e5:	75 05                	jne    8015ec <strchr+0x1d>
			return (char *) s;
  8015e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ea:	eb 11                	jmp    8015fd <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015ec:	ff 45 08             	incl   0x8(%ebp)
  8015ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f2:	8a 00                	mov    (%eax),%al
  8015f4:	84 c0                	test   %al,%al
  8015f6:	75 e5                	jne    8015dd <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015f8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015fd:	c9                   	leave  
  8015fe:	c3                   	ret    

008015ff <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
  801602:	83 ec 04             	sub    $0x4,%esp
  801605:	8b 45 0c             	mov    0xc(%ebp),%eax
  801608:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80160b:	eb 0d                	jmp    80161a <strfind+0x1b>
		if (*s == c)
  80160d:	8b 45 08             	mov    0x8(%ebp),%eax
  801610:	8a 00                	mov    (%eax),%al
  801612:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801615:	74 0e                	je     801625 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801617:	ff 45 08             	incl   0x8(%ebp)
  80161a:	8b 45 08             	mov    0x8(%ebp),%eax
  80161d:	8a 00                	mov    (%eax),%al
  80161f:	84 c0                	test   %al,%al
  801621:	75 ea                	jne    80160d <strfind+0xe>
  801623:	eb 01                	jmp    801626 <strfind+0x27>
		if (*s == c)
			break;
  801625:	90                   	nop
	return (char *) s;
  801626:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801629:	c9                   	leave  
  80162a:	c3                   	ret    

0080162b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80162b:	55                   	push   %ebp
  80162c:	89 e5                	mov    %esp,%ebp
  80162e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801631:	8b 45 08             	mov    0x8(%ebp),%eax
  801634:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801637:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80163b:	76 63                	jbe    8016a0 <memset+0x75>
		uint64 data_block = c;
  80163d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801640:	99                   	cltd   
  801641:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801644:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801647:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80164a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80164d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801651:	c1 e0 08             	shl    $0x8,%eax
  801654:	09 45 f0             	or     %eax,-0x10(%ebp)
  801657:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80165a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80165d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801660:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801664:	c1 e0 10             	shl    $0x10,%eax
  801667:	09 45 f0             	or     %eax,-0x10(%ebp)
  80166a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80166d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801670:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801673:	89 c2                	mov    %eax,%edx
  801675:	b8 00 00 00 00       	mov    $0x0,%eax
  80167a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80167d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801680:	eb 18                	jmp    80169a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801682:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801685:	8d 41 08             	lea    0x8(%ecx),%eax
  801688:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80168b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801691:	89 01                	mov    %eax,(%ecx)
  801693:	89 51 04             	mov    %edx,0x4(%ecx)
  801696:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80169a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80169e:	77 e2                	ja     801682 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8016a0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a4:	74 23                	je     8016c9 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8016a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016ac:	eb 0e                	jmp    8016bc <memset+0x91>
			*p8++ = (uint8)c;
  8016ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016b1:	8d 50 01             	lea    0x1(%eax),%edx
  8016b4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ba:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016bf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016c2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016c5:	85 c0                	test   %eax,%eax
  8016c7:	75 e5                	jne    8016ae <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016cc:	c9                   	leave  
  8016cd:	c3                   	ret    

008016ce <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016ce:	55                   	push   %ebp
  8016cf:	89 e5                	mov    %esp,%ebp
  8016d1:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016da:	8b 45 08             	mov    0x8(%ebp),%eax
  8016dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016e0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016e4:	76 24                	jbe    80170a <memcpy+0x3c>
		while(n >= 8){
  8016e6:	eb 1c                	jmp    801704 <memcpy+0x36>
			*d64 = *s64;
  8016e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016eb:	8b 50 04             	mov    0x4(%eax),%edx
  8016ee:	8b 00                	mov    (%eax),%eax
  8016f0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016f3:	89 01                	mov    %eax,(%ecx)
  8016f5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016f8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016fc:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801700:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801704:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801708:	77 de                	ja     8016e8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80170a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80170e:	74 31                	je     801741 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801710:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801713:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801716:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801719:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80171c:	eb 16                	jmp    801734 <memcpy+0x66>
			*d8++ = *s8++;
  80171e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801721:	8d 50 01             	lea    0x1(%eax),%edx
  801724:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801727:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80172a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80172d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801730:	8a 12                	mov    (%edx),%dl
  801732:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801734:	8b 45 10             	mov    0x10(%ebp),%eax
  801737:	8d 50 ff             	lea    -0x1(%eax),%edx
  80173a:	89 55 10             	mov    %edx,0x10(%ebp)
  80173d:	85 c0                	test   %eax,%eax
  80173f:	75 dd                	jne    80171e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
  801749:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80174c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
  801755:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801758:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80175b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80175e:	73 50                	jae    8017b0 <memmove+0x6a>
  801760:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801763:	8b 45 10             	mov    0x10(%ebp),%eax
  801766:	01 d0                	add    %edx,%eax
  801768:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80176b:	76 43                	jbe    8017b0 <memmove+0x6a>
		s += n;
  80176d:	8b 45 10             	mov    0x10(%ebp),%eax
  801770:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801773:	8b 45 10             	mov    0x10(%ebp),%eax
  801776:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801779:	eb 10                	jmp    80178b <memmove+0x45>
			*--d = *--s;
  80177b:	ff 4d f8             	decl   -0x8(%ebp)
  80177e:	ff 4d fc             	decl   -0x4(%ebp)
  801781:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801784:	8a 10                	mov    (%eax),%dl
  801786:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801789:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80178b:	8b 45 10             	mov    0x10(%ebp),%eax
  80178e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801791:	89 55 10             	mov    %edx,0x10(%ebp)
  801794:	85 c0                	test   %eax,%eax
  801796:	75 e3                	jne    80177b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801798:	eb 23                	jmp    8017bd <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80179a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80179d:	8d 50 01             	lea    0x1(%eax),%edx
  8017a0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017a3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017a6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8017a9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8017ac:	8a 12                	mov    (%edx),%dl
  8017ae:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8017b3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017b6:	89 55 10             	mov    %edx,0x10(%ebp)
  8017b9:	85 c0                	test   %eax,%eax
  8017bb:	75 dd                	jne    80179a <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017bd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017c0:	c9                   	leave  
  8017c1:	c3                   	ret    

008017c2 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017c2:	55                   	push   %ebp
  8017c3:	89 e5                	mov    %esp,%ebp
  8017c5:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d1:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017d4:	eb 2a                	jmp    801800 <memcmp+0x3e>
		if (*s1 != *s2)
  8017d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017d9:	8a 10                	mov    (%eax),%dl
  8017db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017de:	8a 00                	mov    (%eax),%al
  8017e0:	38 c2                	cmp    %al,%dl
  8017e2:	74 16                	je     8017fa <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017e7:	8a 00                	mov    (%eax),%al
  8017e9:	0f b6 d0             	movzbl %al,%edx
  8017ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017ef:	8a 00                	mov    (%eax),%al
  8017f1:	0f b6 c0             	movzbl %al,%eax
  8017f4:	29 c2                	sub    %eax,%edx
  8017f6:	89 d0                	mov    %edx,%eax
  8017f8:	eb 18                	jmp    801812 <memcmp+0x50>
		s1++, s2++;
  8017fa:	ff 45 fc             	incl   -0x4(%ebp)
  8017fd:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801800:	8b 45 10             	mov    0x10(%ebp),%eax
  801803:	8d 50 ff             	lea    -0x1(%eax),%edx
  801806:	89 55 10             	mov    %edx,0x10(%ebp)
  801809:	85 c0                	test   %eax,%eax
  80180b:	75 c9                	jne    8017d6 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80180d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801812:	c9                   	leave  
  801813:	c3                   	ret    

00801814 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801814:	55                   	push   %ebp
  801815:	89 e5                	mov    %esp,%ebp
  801817:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80181a:	8b 55 08             	mov    0x8(%ebp),%edx
  80181d:	8b 45 10             	mov    0x10(%ebp),%eax
  801820:	01 d0                	add    %edx,%eax
  801822:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801825:	eb 15                	jmp    80183c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801827:	8b 45 08             	mov    0x8(%ebp),%eax
  80182a:	8a 00                	mov    (%eax),%al
  80182c:	0f b6 d0             	movzbl %al,%edx
  80182f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801832:	0f b6 c0             	movzbl %al,%eax
  801835:	39 c2                	cmp    %eax,%edx
  801837:	74 0d                	je     801846 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801839:	ff 45 08             	incl   0x8(%ebp)
  80183c:	8b 45 08             	mov    0x8(%ebp),%eax
  80183f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801842:	72 e3                	jb     801827 <memfind+0x13>
  801844:	eb 01                	jmp    801847 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801846:	90                   	nop
	return (void *) s;
  801847:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80184a:	c9                   	leave  
  80184b:	c3                   	ret    

0080184c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80184c:	55                   	push   %ebp
  80184d:	89 e5                	mov    %esp,%ebp
  80184f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801852:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801859:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801860:	eb 03                	jmp    801865 <strtol+0x19>
		s++;
  801862:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801865:	8b 45 08             	mov    0x8(%ebp),%eax
  801868:	8a 00                	mov    (%eax),%al
  80186a:	3c 20                	cmp    $0x20,%al
  80186c:	74 f4                	je     801862 <strtol+0x16>
  80186e:	8b 45 08             	mov    0x8(%ebp),%eax
  801871:	8a 00                	mov    (%eax),%al
  801873:	3c 09                	cmp    $0x9,%al
  801875:	74 eb                	je     801862 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801877:	8b 45 08             	mov    0x8(%ebp),%eax
  80187a:	8a 00                	mov    (%eax),%al
  80187c:	3c 2b                	cmp    $0x2b,%al
  80187e:	75 05                	jne    801885 <strtol+0x39>
		s++;
  801880:	ff 45 08             	incl   0x8(%ebp)
  801883:	eb 13                	jmp    801898 <strtol+0x4c>
	else if (*s == '-')
  801885:	8b 45 08             	mov    0x8(%ebp),%eax
  801888:	8a 00                	mov    (%eax),%al
  80188a:	3c 2d                	cmp    $0x2d,%al
  80188c:	75 0a                	jne    801898 <strtol+0x4c>
		s++, neg = 1;
  80188e:	ff 45 08             	incl   0x8(%ebp)
  801891:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801898:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80189c:	74 06                	je     8018a4 <strtol+0x58>
  80189e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8018a2:	75 20                	jne    8018c4 <strtol+0x78>
  8018a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a7:	8a 00                	mov    (%eax),%al
  8018a9:	3c 30                	cmp    $0x30,%al
  8018ab:	75 17                	jne    8018c4 <strtol+0x78>
  8018ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b0:	40                   	inc    %eax
  8018b1:	8a 00                	mov    (%eax),%al
  8018b3:	3c 78                	cmp    $0x78,%al
  8018b5:	75 0d                	jne    8018c4 <strtol+0x78>
		s += 2, base = 16;
  8018b7:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018bb:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018c2:	eb 28                	jmp    8018ec <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018c4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c8:	75 15                	jne    8018df <strtol+0x93>
  8018ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cd:	8a 00                	mov    (%eax),%al
  8018cf:	3c 30                	cmp    $0x30,%al
  8018d1:	75 0c                	jne    8018df <strtol+0x93>
		s++, base = 8;
  8018d3:	ff 45 08             	incl   0x8(%ebp)
  8018d6:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018dd:	eb 0d                	jmp    8018ec <strtol+0xa0>
	else if (base == 0)
  8018df:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018e3:	75 07                	jne    8018ec <strtol+0xa0>
		base = 10;
  8018e5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ef:	8a 00                	mov    (%eax),%al
  8018f1:	3c 2f                	cmp    $0x2f,%al
  8018f3:	7e 19                	jle    80190e <strtol+0xc2>
  8018f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f8:	8a 00                	mov    (%eax),%al
  8018fa:	3c 39                	cmp    $0x39,%al
  8018fc:	7f 10                	jg     80190e <strtol+0xc2>
			dig = *s - '0';
  8018fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801901:	8a 00                	mov    (%eax),%al
  801903:	0f be c0             	movsbl %al,%eax
  801906:	83 e8 30             	sub    $0x30,%eax
  801909:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80190c:	eb 42                	jmp    801950 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80190e:	8b 45 08             	mov    0x8(%ebp),%eax
  801911:	8a 00                	mov    (%eax),%al
  801913:	3c 60                	cmp    $0x60,%al
  801915:	7e 19                	jle    801930 <strtol+0xe4>
  801917:	8b 45 08             	mov    0x8(%ebp),%eax
  80191a:	8a 00                	mov    (%eax),%al
  80191c:	3c 7a                	cmp    $0x7a,%al
  80191e:	7f 10                	jg     801930 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801920:	8b 45 08             	mov    0x8(%ebp),%eax
  801923:	8a 00                	mov    (%eax),%al
  801925:	0f be c0             	movsbl %al,%eax
  801928:	83 e8 57             	sub    $0x57,%eax
  80192b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80192e:	eb 20                	jmp    801950 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801930:	8b 45 08             	mov    0x8(%ebp),%eax
  801933:	8a 00                	mov    (%eax),%al
  801935:	3c 40                	cmp    $0x40,%al
  801937:	7e 39                	jle    801972 <strtol+0x126>
  801939:	8b 45 08             	mov    0x8(%ebp),%eax
  80193c:	8a 00                	mov    (%eax),%al
  80193e:	3c 5a                	cmp    $0x5a,%al
  801940:	7f 30                	jg     801972 <strtol+0x126>
			dig = *s - 'A' + 10;
  801942:	8b 45 08             	mov    0x8(%ebp),%eax
  801945:	8a 00                	mov    (%eax),%al
  801947:	0f be c0             	movsbl %al,%eax
  80194a:	83 e8 37             	sub    $0x37,%eax
  80194d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801950:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801953:	3b 45 10             	cmp    0x10(%ebp),%eax
  801956:	7d 19                	jge    801971 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801958:	ff 45 08             	incl   0x8(%ebp)
  80195b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801962:	89 c2                	mov    %eax,%edx
  801964:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801967:	01 d0                	add    %edx,%eax
  801969:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80196c:	e9 7b ff ff ff       	jmp    8018ec <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801971:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801972:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801976:	74 08                	je     801980 <strtol+0x134>
		*endptr = (char *) s;
  801978:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197b:	8b 55 08             	mov    0x8(%ebp),%edx
  80197e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801980:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801984:	74 07                	je     80198d <strtol+0x141>
  801986:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801989:	f7 d8                	neg    %eax
  80198b:	eb 03                	jmp    801990 <strtol+0x144>
  80198d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801990:	c9                   	leave  
  801991:	c3                   	ret    

00801992 <ltostr>:

void
ltostr(long value, char *str)
{
  801992:	55                   	push   %ebp
  801993:	89 e5                	mov    %esp,%ebp
  801995:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801998:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80199f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8019a6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019aa:	79 13                	jns    8019bf <ltostr+0x2d>
	{
		neg = 1;
  8019ac:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b6:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019b9:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019bc:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c2:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019c7:	99                   	cltd   
  8019c8:	f7 f9                	idiv   %ecx
  8019ca:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019d0:	8d 50 01             	lea    0x1(%eax),%edx
  8019d3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019d6:	89 c2                	mov    %eax,%edx
  8019d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019db:	01 d0                	add    %edx,%eax
  8019dd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019e0:	83 c2 30             	add    $0x30,%edx
  8019e3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019e5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019e8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019ed:	f7 e9                	imul   %ecx
  8019ef:	c1 fa 02             	sar    $0x2,%edx
  8019f2:	89 c8                	mov    %ecx,%eax
  8019f4:	c1 f8 1f             	sar    $0x1f,%eax
  8019f7:	29 c2                	sub    %eax,%edx
  8019f9:	89 d0                	mov    %edx,%eax
  8019fb:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019fe:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a02:	75 bb                	jne    8019bf <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801a04:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801a0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a0e:	48                   	dec    %eax
  801a0f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a12:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a16:	74 3d                	je     801a55 <ltostr+0xc3>
		start = 1 ;
  801a18:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a1f:	eb 34                	jmp    801a55 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a21:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a27:	01 d0                	add    %edx,%eax
  801a29:	8a 00                	mov    (%eax),%al
  801a2b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a2e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a31:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a34:	01 c2                	add    %eax,%edx
  801a36:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a39:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3c:	01 c8                	add    %ecx,%eax
  801a3e:	8a 00                	mov    (%eax),%al
  801a40:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a42:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a45:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a48:	01 c2                	add    %eax,%edx
  801a4a:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a4d:	88 02                	mov    %al,(%edx)
		start++ ;
  801a4f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a52:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a58:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a5b:	7c c4                	jl     801a21 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a5d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a60:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a63:	01 d0                	add    %edx,%eax
  801a65:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a68:	90                   	nop
  801a69:	c9                   	leave  
  801a6a:	c3                   	ret    

00801a6b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a6b:	55                   	push   %ebp
  801a6c:	89 e5                	mov    %esp,%ebp
  801a6e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a71:	ff 75 08             	pushl  0x8(%ebp)
  801a74:	e8 c4 f9 ff ff       	call   80143d <strlen>
  801a79:	83 c4 04             	add    $0x4,%esp
  801a7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a7f:	ff 75 0c             	pushl  0xc(%ebp)
  801a82:	e8 b6 f9 ff ff       	call   80143d <strlen>
  801a87:	83 c4 04             	add    $0x4,%esp
  801a8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a8d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a94:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a9b:	eb 17                	jmp    801ab4 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a9d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801aa0:	8b 45 10             	mov    0x10(%ebp),%eax
  801aa3:	01 c2                	add    %eax,%edx
  801aa5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aab:	01 c8                	add    %ecx,%eax
  801aad:	8a 00                	mov    (%eax),%al
  801aaf:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801ab1:	ff 45 fc             	incl   -0x4(%ebp)
  801ab4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ab7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801aba:	7c e1                	jl     801a9d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801abc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ac3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801aca:	eb 1f                	jmp    801aeb <strcconcat+0x80>
		final[s++] = str2[i] ;
  801acc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801acf:	8d 50 01             	lea    0x1(%eax),%edx
  801ad2:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ad5:	89 c2                	mov    %eax,%edx
  801ad7:	8b 45 10             	mov    0x10(%ebp),%eax
  801ada:	01 c2                	add    %eax,%edx
  801adc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801adf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ae2:	01 c8                	add    %ecx,%eax
  801ae4:	8a 00                	mov    (%eax),%al
  801ae6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801ae8:	ff 45 f8             	incl   -0x8(%ebp)
  801aeb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801aee:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801af1:	7c d9                	jl     801acc <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801af3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af6:	8b 45 10             	mov    0x10(%ebp),%eax
  801af9:	01 d0                	add    %edx,%eax
  801afb:	c6 00 00             	movb   $0x0,(%eax)
}
  801afe:	90                   	nop
  801aff:	c9                   	leave  
  801b00:	c3                   	ret    

00801b01 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801b01:	55                   	push   %ebp
  801b02:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801b04:	8b 45 14             	mov    0x14(%ebp),%eax
  801b07:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801b0d:	8b 45 14             	mov    0x14(%ebp),%eax
  801b10:	8b 00                	mov    (%eax),%eax
  801b12:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b19:	8b 45 10             	mov    0x10(%ebp),%eax
  801b1c:	01 d0                	add    %edx,%eax
  801b1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b24:	eb 0c                	jmp    801b32 <strsplit+0x31>
			*string++ = 0;
  801b26:	8b 45 08             	mov    0x8(%ebp),%eax
  801b29:	8d 50 01             	lea    0x1(%eax),%edx
  801b2c:	89 55 08             	mov    %edx,0x8(%ebp)
  801b2f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b32:	8b 45 08             	mov    0x8(%ebp),%eax
  801b35:	8a 00                	mov    (%eax),%al
  801b37:	84 c0                	test   %al,%al
  801b39:	74 18                	je     801b53 <strsplit+0x52>
  801b3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3e:	8a 00                	mov    (%eax),%al
  801b40:	0f be c0             	movsbl %al,%eax
  801b43:	50                   	push   %eax
  801b44:	ff 75 0c             	pushl  0xc(%ebp)
  801b47:	e8 83 fa ff ff       	call   8015cf <strchr>
  801b4c:	83 c4 08             	add    $0x8,%esp
  801b4f:	85 c0                	test   %eax,%eax
  801b51:	75 d3                	jne    801b26 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b53:	8b 45 08             	mov    0x8(%ebp),%eax
  801b56:	8a 00                	mov    (%eax),%al
  801b58:	84 c0                	test   %al,%al
  801b5a:	74 5a                	je     801bb6 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b5c:	8b 45 14             	mov    0x14(%ebp),%eax
  801b5f:	8b 00                	mov    (%eax),%eax
  801b61:	83 f8 0f             	cmp    $0xf,%eax
  801b64:	75 07                	jne    801b6d <strsplit+0x6c>
		{
			return 0;
  801b66:	b8 00 00 00 00       	mov    $0x0,%eax
  801b6b:	eb 66                	jmp    801bd3 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b6d:	8b 45 14             	mov    0x14(%ebp),%eax
  801b70:	8b 00                	mov    (%eax),%eax
  801b72:	8d 48 01             	lea    0x1(%eax),%ecx
  801b75:	8b 55 14             	mov    0x14(%ebp),%edx
  801b78:	89 0a                	mov    %ecx,(%edx)
  801b7a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b81:	8b 45 10             	mov    0x10(%ebp),%eax
  801b84:	01 c2                	add    %eax,%edx
  801b86:	8b 45 08             	mov    0x8(%ebp),%eax
  801b89:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b8b:	eb 03                	jmp    801b90 <strsplit+0x8f>
			string++;
  801b8d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b90:	8b 45 08             	mov    0x8(%ebp),%eax
  801b93:	8a 00                	mov    (%eax),%al
  801b95:	84 c0                	test   %al,%al
  801b97:	74 8b                	je     801b24 <strsplit+0x23>
  801b99:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9c:	8a 00                	mov    (%eax),%al
  801b9e:	0f be c0             	movsbl %al,%eax
  801ba1:	50                   	push   %eax
  801ba2:	ff 75 0c             	pushl  0xc(%ebp)
  801ba5:	e8 25 fa ff ff       	call   8015cf <strchr>
  801baa:	83 c4 08             	add    $0x8,%esp
  801bad:	85 c0                	test   %eax,%eax
  801baf:	74 dc                	je     801b8d <strsplit+0x8c>
			string++;
	}
  801bb1:	e9 6e ff ff ff       	jmp    801b24 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801bb6:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801bb7:	8b 45 14             	mov    0x14(%ebp),%eax
  801bba:	8b 00                	mov    (%eax),%eax
  801bbc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bc3:	8b 45 10             	mov    0x10(%ebp),%eax
  801bc6:	01 d0                	add    %edx,%eax
  801bc8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801bce:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bd3:	c9                   	leave  
  801bd4:	c3                   	ret    

00801bd5 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bd5:	55                   	push   %ebp
  801bd6:	89 e5                	mov    %esp,%ebp
  801bd8:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bdb:	8b 45 08             	mov    0x8(%ebp),%eax
  801bde:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801be1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801be8:	eb 4a                	jmp    801c34 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801bea:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bed:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf0:	01 c2                	add    %eax,%edx
  801bf2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf8:	01 c8                	add    %ecx,%eax
  801bfa:	8a 00                	mov    (%eax),%al
  801bfc:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801bfe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c01:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c04:	01 d0                	add    %edx,%eax
  801c06:	8a 00                	mov    (%eax),%al
  801c08:	3c 40                	cmp    $0x40,%al
  801c0a:	7e 25                	jle    801c31 <str2lower+0x5c>
  801c0c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c12:	01 d0                	add    %edx,%eax
  801c14:	8a 00                	mov    (%eax),%al
  801c16:	3c 5a                	cmp    $0x5a,%al
  801c18:	7f 17                	jg     801c31 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c1a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c20:	01 d0                	add    %edx,%eax
  801c22:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c25:	8b 55 08             	mov    0x8(%ebp),%edx
  801c28:	01 ca                	add    %ecx,%edx
  801c2a:	8a 12                	mov    (%edx),%dl
  801c2c:	83 c2 20             	add    $0x20,%edx
  801c2f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c31:	ff 45 fc             	incl   -0x4(%ebp)
  801c34:	ff 75 0c             	pushl  0xc(%ebp)
  801c37:	e8 01 f8 ff ff       	call   80143d <strlen>
  801c3c:	83 c4 04             	add    $0x4,%esp
  801c3f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c42:	7f a6                	jg     801bea <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c44:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c47:	c9                   	leave  
  801c48:	c3                   	ret    

00801c49 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c49:	55                   	push   %ebp
  801c4a:	89 e5                	mov    %esp,%ebp
  801c4c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c4f:	a1 08 40 80 00       	mov    0x804008,%eax
  801c54:	85 c0                	test   %eax,%eax
  801c56:	74 2d                	je     801c85 <uheap_init+0x3c>
	{
		buddy_init();
  801c58:	e8 87 06 00 00       	call   8022e4 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c5d:	e8 31 05 00 00       	call   802193 <sys_get_uheap_strategy>
  801c62:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801c67:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801c6e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c71:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801c78:	00 00 80 
		__firstTimeFlag = 0;
  801c7b:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801c82:	00 00 00 
	}
}
  801c85:	90                   	nop
  801c86:	c9                   	leave  
  801c87:	c3                   	ret    

00801c88 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801c88:	55                   	push   %ebp
  801c89:	89 e5                	mov    %esp,%ebp
  801c8b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801c8e:	83 ec 04             	sub    $0x4,%esp
  801c91:	68 9c 35 80 00       	push   $0x80359c
  801c96:	6a 25                	push   $0x25
  801c98:	68 cd 35 80 00       	push   $0x8035cd
  801c9d:	e8 ec eb ff ff       	call   80088e <_panic>

00801ca2 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801ca2:	55                   	push   %ebp
  801ca3:	89 e5                	mov    %esp,%ebp
  801ca5:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801ca8:	83 ec 04             	sub    $0x4,%esp
  801cab:	68 dc 35 80 00       	push   $0x8035dc
  801cb0:	6a 2f                	push   $0x2f
  801cb2:	68 cd 35 80 00       	push   $0x8035cd
  801cb7:	e8 d2 eb ff ff       	call   80088e <_panic>

00801cbc <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801cbc:	55                   	push   %ebp
  801cbd:	89 e5                	mov    %esp,%ebp
  801cbf:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cc2:	e8 82 ff ff ff       	call   801c49 <uheap_init>
	if (size == 0) return NULL ;
  801cc7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ccb:	75 07                	jne    801cd4 <malloc+0x18>
  801ccd:	b8 00 00 00 00       	mov    $0x0,%eax
  801cd2:	eb 14                	jmp    801ce8 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801cd4:	83 ec 04             	sub    $0x4,%esp
  801cd7:	68 10 36 80 00       	push   $0x803610
  801cdc:	6a 43                	push   $0x43
  801cde:	68 cd 35 80 00       	push   $0x8035cd
  801ce3:	e8 a6 eb ff ff       	call   80088e <_panic>
}
  801ce8:	c9                   	leave  
  801ce9:	c3                   	ret    

00801cea <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801cea:	55                   	push   %ebp
  801ceb:	89 e5                	mov    %esp,%ebp
  801ced:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801cf0:	83 ec 04             	sub    $0x4,%esp
  801cf3:	68 38 36 80 00       	push   $0x803638
  801cf8:	6a 4e                	push   $0x4e
  801cfa:	68 cd 35 80 00       	push   $0x8035cd
  801cff:	e8 8a eb ff ff       	call   80088e <_panic>

00801d04 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801d04:	55                   	push   %ebp
  801d05:	89 e5                	mov    %esp,%ebp
  801d07:	83 ec 18             	sub    $0x18,%esp
  801d0a:	8b 45 10             	mov    0x10(%ebp),%eax
  801d0d:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d10:	e8 34 ff ff ff       	call   801c49 <uheap_init>
	if (size == 0) return NULL ;
  801d15:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d19:	75 07                	jne    801d22 <smalloc+0x1e>
  801d1b:	b8 00 00 00 00       	mov    $0x0,%eax
  801d20:	eb 14                	jmp    801d36 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801d22:	83 ec 04             	sub    $0x4,%esp
  801d25:	68 5c 36 80 00       	push   $0x80365c
  801d2a:	6a 5f                	push   $0x5f
  801d2c:	68 cd 35 80 00       	push   $0x8035cd
  801d31:	e8 58 eb ff ff       	call   80088e <_panic>
}
  801d36:	c9                   	leave  
  801d37:	c3                   	ret    

00801d38 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d38:	55                   	push   %ebp
  801d39:	89 e5                	mov    %esp,%ebp
  801d3b:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d3e:	e8 06 ff ff ff       	call   801c49 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801d43:	83 ec 04             	sub    $0x4,%esp
  801d46:	68 84 36 80 00       	push   $0x803684
  801d4b:	6a 6f                	push   $0x6f
  801d4d:	68 cd 35 80 00       	push   $0x8035cd
  801d52:	e8 37 eb ff ff       	call   80088e <_panic>

00801d57 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d57:	55                   	push   %ebp
  801d58:	89 e5                	mov    %esp,%ebp
  801d5a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d5d:	83 ec 04             	sub    $0x4,%esp
  801d60:	68 a8 36 80 00       	push   $0x8036a8
  801d65:	6a 7e                	push   $0x7e
  801d67:	68 cd 35 80 00       	push   $0x8035cd
  801d6c:	e8 1d eb ff ff       	call   80088e <_panic>

00801d71 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d71:	55                   	push   %ebp
  801d72:	89 e5                	mov    %esp,%ebp
  801d74:	57                   	push   %edi
  801d75:	56                   	push   %esi
  801d76:	53                   	push   %ebx
  801d77:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d7a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d80:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d83:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d86:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d89:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d8c:	cd 30                	int    $0x30
  801d8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d91:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d94:	83 c4 10             	add    $0x10,%esp
  801d97:	5b                   	pop    %ebx
  801d98:	5e                   	pop    %esi
  801d99:	5f                   	pop    %edi
  801d9a:	5d                   	pop    %ebp
  801d9b:	c3                   	ret    

00801d9c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d9c:	55                   	push   %ebp
  801d9d:	89 e5                	mov    %esp,%ebp
  801d9f:	83 ec 04             	sub    $0x4,%esp
  801da2:	8b 45 10             	mov    0x10(%ebp),%eax
  801da5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801da8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801dab:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801daf:	8b 45 08             	mov    0x8(%ebp),%eax
  801db2:	6a 00                	push   $0x0
  801db4:	51                   	push   %ecx
  801db5:	52                   	push   %edx
  801db6:	ff 75 0c             	pushl  0xc(%ebp)
  801db9:	50                   	push   %eax
  801dba:	6a 00                	push   $0x0
  801dbc:	e8 b0 ff ff ff       	call   801d71 <syscall>
  801dc1:	83 c4 18             	add    $0x18,%esp
}
  801dc4:	90                   	nop
  801dc5:	c9                   	leave  
  801dc6:	c3                   	ret    

00801dc7 <sys_cgetc>:

int
sys_cgetc(void)
{
  801dc7:	55                   	push   %ebp
  801dc8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801dca:	6a 00                	push   $0x0
  801dcc:	6a 00                	push   $0x0
  801dce:	6a 00                	push   $0x0
  801dd0:	6a 00                	push   $0x0
  801dd2:	6a 00                	push   $0x0
  801dd4:	6a 02                	push   $0x2
  801dd6:	e8 96 ff ff ff       	call   801d71 <syscall>
  801ddb:	83 c4 18             	add    $0x18,%esp
}
  801dde:	c9                   	leave  
  801ddf:	c3                   	ret    

00801de0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801de0:	55                   	push   %ebp
  801de1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801de3:	6a 00                	push   $0x0
  801de5:	6a 00                	push   $0x0
  801de7:	6a 00                	push   $0x0
  801de9:	6a 00                	push   $0x0
  801deb:	6a 00                	push   $0x0
  801ded:	6a 03                	push   $0x3
  801def:	e8 7d ff ff ff       	call   801d71 <syscall>
  801df4:	83 c4 18             	add    $0x18,%esp
}
  801df7:	90                   	nop
  801df8:	c9                   	leave  
  801df9:	c3                   	ret    

00801dfa <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 00                	push   $0x0
  801e01:	6a 00                	push   $0x0
  801e03:	6a 00                	push   $0x0
  801e05:	6a 00                	push   $0x0
  801e07:	6a 04                	push   $0x4
  801e09:	e8 63 ff ff ff       	call   801d71 <syscall>
  801e0e:	83 c4 18             	add    $0x18,%esp
}
  801e11:	90                   	nop
  801e12:	c9                   	leave  
  801e13:	c3                   	ret    

00801e14 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e14:	55                   	push   %ebp
  801e15:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e17:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1d:	6a 00                	push   $0x0
  801e1f:	6a 00                	push   $0x0
  801e21:	6a 00                	push   $0x0
  801e23:	52                   	push   %edx
  801e24:	50                   	push   %eax
  801e25:	6a 08                	push   $0x8
  801e27:	e8 45 ff ff ff       	call   801d71 <syscall>
  801e2c:	83 c4 18             	add    $0x18,%esp
}
  801e2f:	c9                   	leave  
  801e30:	c3                   	ret    

00801e31 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e31:	55                   	push   %ebp
  801e32:	89 e5                	mov    %esp,%ebp
  801e34:	56                   	push   %esi
  801e35:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e36:	8b 75 18             	mov    0x18(%ebp),%esi
  801e39:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e3c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e3f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e42:	8b 45 08             	mov    0x8(%ebp),%eax
  801e45:	56                   	push   %esi
  801e46:	53                   	push   %ebx
  801e47:	51                   	push   %ecx
  801e48:	52                   	push   %edx
  801e49:	50                   	push   %eax
  801e4a:	6a 09                	push   $0x9
  801e4c:	e8 20 ff ff ff       	call   801d71 <syscall>
  801e51:	83 c4 18             	add    $0x18,%esp
}
  801e54:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e57:	5b                   	pop    %ebx
  801e58:	5e                   	pop    %esi
  801e59:	5d                   	pop    %ebp
  801e5a:	c3                   	ret    

00801e5b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e5b:	55                   	push   %ebp
  801e5c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e5e:	6a 00                	push   $0x0
  801e60:	6a 00                	push   $0x0
  801e62:	6a 00                	push   $0x0
  801e64:	6a 00                	push   $0x0
  801e66:	ff 75 08             	pushl  0x8(%ebp)
  801e69:	6a 0a                	push   $0xa
  801e6b:	e8 01 ff ff ff       	call   801d71 <syscall>
  801e70:	83 c4 18             	add    $0x18,%esp
}
  801e73:	c9                   	leave  
  801e74:	c3                   	ret    

00801e75 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e75:	55                   	push   %ebp
  801e76:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e78:	6a 00                	push   $0x0
  801e7a:	6a 00                	push   $0x0
  801e7c:	6a 00                	push   $0x0
  801e7e:	ff 75 0c             	pushl  0xc(%ebp)
  801e81:	ff 75 08             	pushl  0x8(%ebp)
  801e84:	6a 0b                	push   $0xb
  801e86:	e8 e6 fe ff ff       	call   801d71 <syscall>
  801e8b:	83 c4 18             	add    $0x18,%esp
}
  801e8e:	c9                   	leave  
  801e8f:	c3                   	ret    

00801e90 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e90:	55                   	push   %ebp
  801e91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e93:	6a 00                	push   $0x0
  801e95:	6a 00                	push   $0x0
  801e97:	6a 00                	push   $0x0
  801e99:	6a 00                	push   $0x0
  801e9b:	6a 00                	push   $0x0
  801e9d:	6a 0c                	push   $0xc
  801e9f:	e8 cd fe ff ff       	call   801d71 <syscall>
  801ea4:	83 c4 18             	add    $0x18,%esp
}
  801ea7:	c9                   	leave  
  801ea8:	c3                   	ret    

00801ea9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801ea9:	55                   	push   %ebp
  801eaa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	6a 00                	push   $0x0
  801eb2:	6a 00                	push   $0x0
  801eb4:	6a 00                	push   $0x0
  801eb6:	6a 0d                	push   $0xd
  801eb8:	e8 b4 fe ff ff       	call   801d71 <syscall>
  801ebd:	83 c4 18             	add    $0x18,%esp
}
  801ec0:	c9                   	leave  
  801ec1:	c3                   	ret    

00801ec2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ec2:	55                   	push   %ebp
  801ec3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ec5:	6a 00                	push   $0x0
  801ec7:	6a 00                	push   $0x0
  801ec9:	6a 00                	push   $0x0
  801ecb:	6a 00                	push   $0x0
  801ecd:	6a 00                	push   $0x0
  801ecf:	6a 0e                	push   $0xe
  801ed1:	e8 9b fe ff ff       	call   801d71 <syscall>
  801ed6:	83 c4 18             	add    $0x18,%esp
}
  801ed9:	c9                   	leave  
  801eda:	c3                   	ret    

00801edb <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801edb:	55                   	push   %ebp
  801edc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ede:	6a 00                	push   $0x0
  801ee0:	6a 00                	push   $0x0
  801ee2:	6a 00                	push   $0x0
  801ee4:	6a 00                	push   $0x0
  801ee6:	6a 00                	push   $0x0
  801ee8:	6a 0f                	push   $0xf
  801eea:	e8 82 fe ff ff       	call   801d71 <syscall>
  801eef:	83 c4 18             	add    $0x18,%esp
}
  801ef2:	c9                   	leave  
  801ef3:	c3                   	ret    

00801ef4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ef4:	55                   	push   %ebp
  801ef5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801ef7:	6a 00                	push   $0x0
  801ef9:	6a 00                	push   $0x0
  801efb:	6a 00                	push   $0x0
  801efd:	6a 00                	push   $0x0
  801eff:	ff 75 08             	pushl  0x8(%ebp)
  801f02:	6a 10                	push   $0x10
  801f04:	e8 68 fe ff ff       	call   801d71 <syscall>
  801f09:	83 c4 18             	add    $0x18,%esp
}
  801f0c:	c9                   	leave  
  801f0d:	c3                   	ret    

00801f0e <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f0e:	55                   	push   %ebp
  801f0f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f11:	6a 00                	push   $0x0
  801f13:	6a 00                	push   $0x0
  801f15:	6a 00                	push   $0x0
  801f17:	6a 00                	push   $0x0
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 11                	push   $0x11
  801f1d:	e8 4f fe ff ff       	call   801d71 <syscall>
  801f22:	83 c4 18             	add    $0x18,%esp
}
  801f25:	90                   	nop
  801f26:	c9                   	leave  
  801f27:	c3                   	ret    

00801f28 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f28:	55                   	push   %ebp
  801f29:	89 e5                	mov    %esp,%ebp
  801f2b:	83 ec 04             	sub    $0x4,%esp
  801f2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f31:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f34:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f38:	6a 00                	push   $0x0
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	50                   	push   %eax
  801f41:	6a 01                	push   $0x1
  801f43:	e8 29 fe ff ff       	call   801d71 <syscall>
  801f48:	83 c4 18             	add    $0x18,%esp
}
  801f4b:	90                   	nop
  801f4c:	c9                   	leave  
  801f4d:	c3                   	ret    

00801f4e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f4e:	55                   	push   %ebp
  801f4f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f51:	6a 00                	push   $0x0
  801f53:	6a 00                	push   $0x0
  801f55:	6a 00                	push   $0x0
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	6a 14                	push   $0x14
  801f5d:	e8 0f fe ff ff       	call   801d71 <syscall>
  801f62:	83 c4 18             	add    $0x18,%esp
}
  801f65:	90                   	nop
  801f66:	c9                   	leave  
  801f67:	c3                   	ret    

00801f68 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f68:	55                   	push   %ebp
  801f69:	89 e5                	mov    %esp,%ebp
  801f6b:	83 ec 04             	sub    $0x4,%esp
  801f6e:	8b 45 10             	mov    0x10(%ebp),%eax
  801f71:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f74:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f77:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7e:	6a 00                	push   $0x0
  801f80:	51                   	push   %ecx
  801f81:	52                   	push   %edx
  801f82:	ff 75 0c             	pushl  0xc(%ebp)
  801f85:	50                   	push   %eax
  801f86:	6a 15                	push   $0x15
  801f88:	e8 e4 fd ff ff       	call   801d71 <syscall>
  801f8d:	83 c4 18             	add    $0x18,%esp
}
  801f90:	c9                   	leave  
  801f91:	c3                   	ret    

00801f92 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f92:	55                   	push   %ebp
  801f93:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f95:	8b 55 10             	mov    0x10(%ebp),%edx
  801f98:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	52                   	push   %edx
  801fa0:	50                   	push   %eax
  801fa1:	ff 75 08             	pushl  0x8(%ebp)
  801fa4:	6a 16                	push   $0x16
  801fa6:	e8 c6 fd ff ff       	call   801d71 <syscall>
  801fab:	83 c4 18             	add    $0x18,%esp
}
  801fae:	c9                   	leave  
  801faf:	c3                   	ret    

00801fb0 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fb0:	55                   	push   %ebp
  801fb1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fb3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fb6:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb9:	6a 00                	push   $0x0
  801fbb:	6a 00                	push   $0x0
  801fbd:	6a 00                	push   $0x0
  801fbf:	52                   	push   %edx
  801fc0:	50                   	push   %eax
  801fc1:	6a 17                	push   $0x17
  801fc3:	e8 a9 fd ff ff       	call   801d71 <syscall>
  801fc8:	83 c4 18             	add    $0x18,%esp
}
  801fcb:	c9                   	leave  
  801fcc:	c3                   	ret    

00801fcd <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fcd:	55                   	push   %ebp
  801fce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fd0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd6:	6a 00                	push   $0x0
  801fd8:	6a 00                	push   $0x0
  801fda:	6a 00                	push   $0x0
  801fdc:	52                   	push   %edx
  801fdd:	50                   	push   %eax
  801fde:	6a 18                	push   $0x18
  801fe0:	e8 8c fd ff ff       	call   801d71 <syscall>
  801fe5:	83 c4 18             	add    $0x18,%esp
}
  801fe8:	c9                   	leave  
  801fe9:	c3                   	ret    

00801fea <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fea:	55                   	push   %ebp
  801feb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801fed:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff0:	6a 00                	push   $0x0
  801ff2:	ff 75 14             	pushl  0x14(%ebp)
  801ff5:	ff 75 10             	pushl  0x10(%ebp)
  801ff8:	ff 75 0c             	pushl  0xc(%ebp)
  801ffb:	50                   	push   %eax
  801ffc:	6a 19                	push   $0x19
  801ffe:	e8 6e fd ff ff       	call   801d71 <syscall>
  802003:	83 c4 18             	add    $0x18,%esp
}
  802006:	c9                   	leave  
  802007:	c3                   	ret    

00802008 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802008:	55                   	push   %ebp
  802009:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80200b:	8b 45 08             	mov    0x8(%ebp),%eax
  80200e:	6a 00                	push   $0x0
  802010:	6a 00                	push   $0x0
  802012:	6a 00                	push   $0x0
  802014:	6a 00                	push   $0x0
  802016:	50                   	push   %eax
  802017:	6a 1a                	push   $0x1a
  802019:	e8 53 fd ff ff       	call   801d71 <syscall>
  80201e:	83 c4 18             	add    $0x18,%esp
}
  802021:	90                   	nop
  802022:	c9                   	leave  
  802023:	c3                   	ret    

00802024 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802024:	55                   	push   %ebp
  802025:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802027:	8b 45 08             	mov    0x8(%ebp),%eax
  80202a:	6a 00                	push   $0x0
  80202c:	6a 00                	push   $0x0
  80202e:	6a 00                	push   $0x0
  802030:	6a 00                	push   $0x0
  802032:	50                   	push   %eax
  802033:	6a 1b                	push   $0x1b
  802035:	e8 37 fd ff ff       	call   801d71 <syscall>
  80203a:	83 c4 18             	add    $0x18,%esp
}
  80203d:	c9                   	leave  
  80203e:	c3                   	ret    

0080203f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80203f:	55                   	push   %ebp
  802040:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802042:	6a 00                	push   $0x0
  802044:	6a 00                	push   $0x0
  802046:	6a 00                	push   $0x0
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	6a 05                	push   $0x5
  80204e:	e8 1e fd ff ff       	call   801d71 <syscall>
  802053:	83 c4 18             	add    $0x18,%esp
}
  802056:	c9                   	leave  
  802057:	c3                   	ret    

00802058 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802058:	55                   	push   %ebp
  802059:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80205b:	6a 00                	push   $0x0
  80205d:	6a 00                	push   $0x0
  80205f:	6a 00                	push   $0x0
  802061:	6a 00                	push   $0x0
  802063:	6a 00                	push   $0x0
  802065:	6a 06                	push   $0x6
  802067:	e8 05 fd ff ff       	call   801d71 <syscall>
  80206c:	83 c4 18             	add    $0x18,%esp
}
  80206f:	c9                   	leave  
  802070:	c3                   	ret    

00802071 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802071:	55                   	push   %ebp
  802072:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802074:	6a 00                	push   $0x0
  802076:	6a 00                	push   $0x0
  802078:	6a 00                	push   $0x0
  80207a:	6a 00                	push   $0x0
  80207c:	6a 00                	push   $0x0
  80207e:	6a 07                	push   $0x7
  802080:	e8 ec fc ff ff       	call   801d71 <syscall>
  802085:	83 c4 18             	add    $0x18,%esp
}
  802088:	c9                   	leave  
  802089:	c3                   	ret    

0080208a <sys_exit_env>:


void sys_exit_env(void)
{
  80208a:	55                   	push   %ebp
  80208b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80208d:	6a 00                	push   $0x0
  80208f:	6a 00                	push   $0x0
  802091:	6a 00                	push   $0x0
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	6a 1c                	push   $0x1c
  802099:	e8 d3 fc ff ff       	call   801d71 <syscall>
  80209e:	83 c4 18             	add    $0x18,%esp
}
  8020a1:	90                   	nop
  8020a2:	c9                   	leave  
  8020a3:	c3                   	ret    

008020a4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020a4:	55                   	push   %ebp
  8020a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020a7:	6a 00                	push   $0x0
  8020a9:	6a 00                	push   $0x0
  8020ab:	ff 75 10             	pushl  0x10(%ebp)
  8020ae:	ff 75 0c             	pushl  0xc(%ebp)
  8020b1:	ff 75 08             	pushl  0x8(%ebp)
  8020b4:	6a 13                	push   $0x13
  8020b6:	e8 b6 fc ff ff       	call   801d71 <syscall>
  8020bb:	83 c4 18             	add    $0x18,%esp
	return ;
  8020be:	90                   	nop
}
  8020bf:	c9                   	leave  
  8020c0:	c3                   	ret    

008020c1 <sys_rcr2>:
uint32 sys_rcr2()
{
  8020c1:	55                   	push   %ebp
  8020c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020c4:	6a 00                	push   $0x0
  8020c6:	6a 00                	push   $0x0
  8020c8:	6a 00                	push   $0x0
  8020ca:	6a 00                	push   $0x0
  8020cc:	6a 00                	push   $0x0
  8020ce:	6a 1e                	push   $0x1e
  8020d0:	e8 9c fc ff ff       	call   801d71 <syscall>
  8020d5:	83 c4 18             	add    $0x18,%esp
}
  8020d8:	c9                   	leave  
  8020d9:	c3                   	ret    

008020da <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020da:	55                   	push   %ebp
  8020db:	89 e5                	mov    %esp,%ebp
  8020dd:	83 ec 04             	sub    $0x4,%esp
  8020e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020e6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 00                	push   $0x0
  8020f2:	50                   	push   %eax
  8020f3:	6a 1f                	push   $0x1f
  8020f5:	e8 77 fc ff ff       	call   801d71 <syscall>
  8020fa:	83 c4 18             	add    $0x18,%esp
	return ;
  8020fd:	90                   	nop
}
  8020fe:	c9                   	leave  
  8020ff:	c3                   	ret    

00802100 <rsttst>:
void rsttst()
{
  802100:	55                   	push   %ebp
  802101:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802103:	6a 00                	push   $0x0
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	6a 00                	push   $0x0
  80210b:	6a 00                	push   $0x0
  80210d:	6a 21                	push   $0x21
  80210f:	e8 5d fc ff ff       	call   801d71 <syscall>
  802114:	83 c4 18             	add    $0x18,%esp
	return ;
  802117:	90                   	nop
}
  802118:	c9                   	leave  
  802119:	c3                   	ret    

0080211a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80211a:	55                   	push   %ebp
  80211b:	89 e5                	mov    %esp,%ebp
  80211d:	83 ec 04             	sub    $0x4,%esp
  802120:	8b 45 14             	mov    0x14(%ebp),%eax
  802123:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802126:	8b 55 18             	mov    0x18(%ebp),%edx
  802129:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80212d:	52                   	push   %edx
  80212e:	50                   	push   %eax
  80212f:	ff 75 10             	pushl  0x10(%ebp)
  802132:	ff 75 0c             	pushl  0xc(%ebp)
  802135:	ff 75 08             	pushl  0x8(%ebp)
  802138:	6a 20                	push   $0x20
  80213a:	e8 32 fc ff ff       	call   801d71 <syscall>
  80213f:	83 c4 18             	add    $0x18,%esp
	return ;
  802142:	90                   	nop
}
  802143:	c9                   	leave  
  802144:	c3                   	ret    

00802145 <chktst>:
void chktst(uint32 n)
{
  802145:	55                   	push   %ebp
  802146:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802148:	6a 00                	push   $0x0
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	6a 00                	push   $0x0
  802150:	ff 75 08             	pushl  0x8(%ebp)
  802153:	6a 22                	push   $0x22
  802155:	e8 17 fc ff ff       	call   801d71 <syscall>
  80215a:	83 c4 18             	add    $0x18,%esp
	return ;
  80215d:	90                   	nop
}
  80215e:	c9                   	leave  
  80215f:	c3                   	ret    

00802160 <inctst>:

void inctst()
{
  802160:	55                   	push   %ebp
  802161:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802163:	6a 00                	push   $0x0
  802165:	6a 00                	push   $0x0
  802167:	6a 00                	push   $0x0
  802169:	6a 00                	push   $0x0
  80216b:	6a 00                	push   $0x0
  80216d:	6a 23                	push   $0x23
  80216f:	e8 fd fb ff ff       	call   801d71 <syscall>
  802174:	83 c4 18             	add    $0x18,%esp
	return ;
  802177:	90                   	nop
}
  802178:	c9                   	leave  
  802179:	c3                   	ret    

0080217a <gettst>:
uint32 gettst()
{
  80217a:	55                   	push   %ebp
  80217b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80217d:	6a 00                	push   $0x0
  80217f:	6a 00                	push   $0x0
  802181:	6a 00                	push   $0x0
  802183:	6a 00                	push   $0x0
  802185:	6a 00                	push   $0x0
  802187:	6a 24                	push   $0x24
  802189:	e8 e3 fb ff ff       	call   801d71 <syscall>
  80218e:	83 c4 18             	add    $0x18,%esp
}
  802191:	c9                   	leave  
  802192:	c3                   	ret    

00802193 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802193:	55                   	push   %ebp
  802194:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802196:	6a 00                	push   $0x0
  802198:	6a 00                	push   $0x0
  80219a:	6a 00                	push   $0x0
  80219c:	6a 00                	push   $0x0
  80219e:	6a 00                	push   $0x0
  8021a0:	6a 25                	push   $0x25
  8021a2:	e8 ca fb ff ff       	call   801d71 <syscall>
  8021a7:	83 c4 18             	add    $0x18,%esp
  8021aa:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021af:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021b4:	c9                   	leave  
  8021b5:	c3                   	ret    

008021b6 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021b6:	55                   	push   %ebp
  8021b7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021bc:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021c1:	6a 00                	push   $0x0
  8021c3:	6a 00                	push   $0x0
  8021c5:	6a 00                	push   $0x0
  8021c7:	6a 00                	push   $0x0
  8021c9:	ff 75 08             	pushl  0x8(%ebp)
  8021cc:	6a 26                	push   $0x26
  8021ce:	e8 9e fb ff ff       	call   801d71 <syscall>
  8021d3:	83 c4 18             	add    $0x18,%esp
	return ;
  8021d6:	90                   	nop
}
  8021d7:	c9                   	leave  
  8021d8:	c3                   	ret    

008021d9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021d9:	55                   	push   %ebp
  8021da:	89 e5                	mov    %esp,%ebp
  8021dc:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021dd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021e0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e9:	6a 00                	push   $0x0
  8021eb:	53                   	push   %ebx
  8021ec:	51                   	push   %ecx
  8021ed:	52                   	push   %edx
  8021ee:	50                   	push   %eax
  8021ef:	6a 27                	push   $0x27
  8021f1:	e8 7b fb ff ff       	call   801d71 <syscall>
  8021f6:	83 c4 18             	add    $0x18,%esp
}
  8021f9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021fc:	c9                   	leave  
  8021fd:	c3                   	ret    

008021fe <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021fe:	55                   	push   %ebp
  8021ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802201:	8b 55 0c             	mov    0xc(%ebp),%edx
  802204:	8b 45 08             	mov    0x8(%ebp),%eax
  802207:	6a 00                	push   $0x0
  802209:	6a 00                	push   $0x0
  80220b:	6a 00                	push   $0x0
  80220d:	52                   	push   %edx
  80220e:	50                   	push   %eax
  80220f:	6a 28                	push   $0x28
  802211:	e8 5b fb ff ff       	call   801d71 <syscall>
  802216:	83 c4 18             	add    $0x18,%esp
}
  802219:	c9                   	leave  
  80221a:	c3                   	ret    

0080221b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80221b:	55                   	push   %ebp
  80221c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80221e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802221:	8b 55 0c             	mov    0xc(%ebp),%edx
  802224:	8b 45 08             	mov    0x8(%ebp),%eax
  802227:	6a 00                	push   $0x0
  802229:	51                   	push   %ecx
  80222a:	ff 75 10             	pushl  0x10(%ebp)
  80222d:	52                   	push   %edx
  80222e:	50                   	push   %eax
  80222f:	6a 29                	push   $0x29
  802231:	e8 3b fb ff ff       	call   801d71 <syscall>
  802236:	83 c4 18             	add    $0x18,%esp
}
  802239:	c9                   	leave  
  80223a:	c3                   	ret    

0080223b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80223b:	55                   	push   %ebp
  80223c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80223e:	6a 00                	push   $0x0
  802240:	6a 00                	push   $0x0
  802242:	ff 75 10             	pushl  0x10(%ebp)
  802245:	ff 75 0c             	pushl  0xc(%ebp)
  802248:	ff 75 08             	pushl  0x8(%ebp)
  80224b:	6a 12                	push   $0x12
  80224d:	e8 1f fb ff ff       	call   801d71 <syscall>
  802252:	83 c4 18             	add    $0x18,%esp
	return ;
  802255:	90                   	nop
}
  802256:	c9                   	leave  
  802257:	c3                   	ret    

00802258 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802258:	55                   	push   %ebp
  802259:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80225b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80225e:	8b 45 08             	mov    0x8(%ebp),%eax
  802261:	6a 00                	push   $0x0
  802263:	6a 00                	push   $0x0
  802265:	6a 00                	push   $0x0
  802267:	52                   	push   %edx
  802268:	50                   	push   %eax
  802269:	6a 2a                	push   $0x2a
  80226b:	e8 01 fb ff ff       	call   801d71 <syscall>
  802270:	83 c4 18             	add    $0x18,%esp
	return;
  802273:	90                   	nop
}
  802274:	c9                   	leave  
  802275:	c3                   	ret    

00802276 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802276:	55                   	push   %ebp
  802277:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802279:	6a 00                	push   $0x0
  80227b:	6a 00                	push   $0x0
  80227d:	6a 00                	push   $0x0
  80227f:	6a 00                	push   $0x0
  802281:	6a 00                	push   $0x0
  802283:	6a 2b                	push   $0x2b
  802285:	e8 e7 fa ff ff       	call   801d71 <syscall>
  80228a:	83 c4 18             	add    $0x18,%esp
}
  80228d:	c9                   	leave  
  80228e:	c3                   	ret    

0080228f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80228f:	55                   	push   %ebp
  802290:	89 e5                	mov    %esp,%ebp
  802292:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802295:	83 ec 04             	sub    $0x4,%esp
  802298:	68 cc 36 80 00       	push   $0x8036cc
  80229d:	68 0a 01 00 00       	push   $0x10a
  8022a2:	68 dc 36 80 00       	push   $0x8036dc
  8022a7:	e8 e2 e5 ff ff       	call   80088e <_panic>

008022ac <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022ac:	55                   	push   %ebp
  8022ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022af:	6a 00                	push   $0x0
  8022b1:	6a 00                	push   $0x0
  8022b3:	6a 00                	push   $0x0
  8022b5:	ff 75 0c             	pushl  0xc(%ebp)
  8022b8:	ff 75 08             	pushl  0x8(%ebp)
  8022bb:	6a 33                	push   $0x33
  8022bd:	e8 af fa ff ff       	call   801d71 <syscall>
  8022c2:	83 c4 18             	add    $0x18,%esp
	return;
  8022c5:	90                   	nop
}
  8022c6:	c9                   	leave  
  8022c7:	c3                   	ret    

008022c8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022c8:	55                   	push   %ebp
  8022c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022cb:	6a 00                	push   $0x0
  8022cd:	6a 00                	push   $0x0
  8022cf:	6a 00                	push   $0x0
  8022d1:	ff 75 0c             	pushl  0xc(%ebp)
  8022d4:	ff 75 08             	pushl  0x8(%ebp)
  8022d7:	6a 34                	push   $0x34
  8022d9:	e8 93 fa ff ff       	call   801d71 <syscall>
  8022de:	83 c4 18             	add    $0x18,%esp
	return ;
  8022e1:	90                   	nop
}
  8022e2:	c9                   	leave  
  8022e3:	c3                   	ret    

008022e4 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022e4:	55                   	push   %ebp
  8022e5:	89 e5                	mov    %esp,%ebp
  8022e7:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022ea:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022f1:	eb 36                	jmp    802329 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022f6:	c1 e0 04             	shl    $0x4,%eax
  8022f9:	05 60 40 80 00       	add    $0x804060,%eax
  8022fe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802304:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802307:	c1 e0 04             	shl    $0x4,%eax
  80230a:	05 64 40 80 00       	add    $0x804064,%eax
  80230f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802315:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802318:	c1 e0 04             	shl    $0x4,%eax
  80231b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802320:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802326:	ff 45 fc             	incl   -0x4(%ebp)
  802329:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80232d:	7e c4                	jle    8022f3 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80232f:	90                   	nop
  802330:	c9                   	leave  
  802331:	c3                   	ret    

00802332 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802332:	55                   	push   %ebp
  802333:	89 e5                	mov    %esp,%ebp
  802335:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802338:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80233f:	eb 24                	jmp    802365 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802341:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802344:	c1 e0 04             	shl    $0x4,%eax
  802347:	05 6c 40 80 00       	add    $0x80406c,%eax
  80234c:	8b 00                	mov    (%eax),%eax
  80234e:	83 ec 04             	sub    $0x4,%esp
  802351:	50                   	push   %eax
  802352:	ff 75 f4             	pushl  -0xc(%ebp)
  802355:	68 ec 36 80 00       	push   $0x8036ec
  80235a:	e8 fd e7 ff ff       	call   800b5c <cprintf>
  80235f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802362:	ff 45 f4             	incl   -0xc(%ebp)
  802365:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802369:	7e d6                	jle    802341 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80236b:	90                   	nop
  80236c:	c9                   	leave  
  80236d:	c3                   	ret    

0080236e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80236e:	55                   	push   %ebp
  80236f:	89 e5                	mov    %esp,%ebp
  802371:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802374:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802378:	75 07                	jne    802381 <get_block_size+0x13>
			return 0;
  80237a:	b8 00 00 00 00       	mov    $0x0,%eax
  80237f:	eb 1c                	jmp    80239d <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802381:	8b 45 08             	mov    0x8(%ebp),%eax
  802384:	83 e8 0a             	sub    $0xa,%eax
  802387:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80238a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80238d:	8a 00                	mov    (%eax),%al
  80238f:	0f b6 c0             	movzbl %al,%eax
  802392:	ba 01 00 00 00       	mov    $0x1,%edx
  802397:	88 c1                	mov    %al,%cl
  802399:	d3 e2                	shl    %cl,%edx
  80239b:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80239d:	c9                   	leave  
  80239e:	c3                   	ret    

0080239f <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80239f:	55                   	push   %ebp
  8023a0:	89 e5                	mov    %esp,%ebp
  8023a2:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8023a5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023a9:	75 0a                	jne    8023b5 <alloc_block+0x16>
			return NULL;
  8023ab:	b8 00 00 00 00       	mov    $0x0,%eax
  8023b0:	e9 b7 02 00 00       	jmp    80266c <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8023b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b8:	83 c0 0a             	add    $0xa,%eax
  8023bb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8023be:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8023c5:	eb 03                	jmp    8023ca <alloc_block+0x2b>
		{
			target_level++;
  8023c7:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8023ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023cd:	ba 01 00 00 00       	mov    $0x1,%edx
  8023d2:	88 c1                	mov    %al,%cl
  8023d4:	d3 e2                	shl    %cl,%edx
  8023d6:	89 d0                	mov    %edx,%eax
  8023d8:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8023db:	72 ea                	jb     8023c7 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8023dd:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023e1:	7e 0a                	jle    8023ed <alloc_block+0x4e>
			return NULL;
  8023e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8023e8:	e9 7f 02 00 00       	jmp    80266c <alloc_block+0x2cd>

		int current_level = target_level;
  8023ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023f0:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023f3:	eb 03                	jmp    8023f8 <alloc_block+0x59>
		{
			current_level++;
  8023f5:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023f8:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023fc:	7f 11                	jg     80240f <alloc_block+0x70>
  8023fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802401:	c1 e0 04             	shl    $0x4,%eax
  802404:	05 60 40 80 00       	add    $0x804060,%eax
  802409:	8b 00                	mov    (%eax),%eax
  80240b:	85 c0                	test   %eax,%eax
  80240d:	74 e6                	je     8023f5 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  80240f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802413:	0f 8e 94 00 00 00    	jle    8024ad <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802419:	e8 6a f8 ff ff       	call   801c88 <create_buddy_space>
  80241e:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802421:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802425:	75 0a                	jne    802431 <alloc_block+0x92>
				return NULL;
  802427:	b8 00 00 00 00       	mov    $0x0,%eax
  80242c:	e9 3b 02 00 00       	jmp    80266c <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802431:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802434:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802437:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80243a:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  80243d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802440:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802444:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802448:	75 14                	jne    80245e <alloc_block+0xbf>
  80244a:	83 ec 04             	sub    $0x4,%esp
  80244d:	68 fc 36 80 00       	push   $0x8036fc
  802452:	6a 5b                	push   $0x5b
  802454:	68 1f 37 80 00       	push   $0x80371f
  802459:	e8 30 e4 ff ff       	call   80088e <_panic>
  80245e:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802464:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802467:	89 50 02             	mov    %edx,0x2(%eax)
  80246a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80246d:	8b 40 02             	mov    0x2(%eax),%eax
  802470:	85 c0                	test   %eax,%eax
  802472:	74 0d                	je     802481 <alloc_block+0xe2>
  802474:	a1 10 41 80 00       	mov    0x804110,%eax
  802479:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80247c:	89 50 06             	mov    %edx,0x6(%eax)
  80247f:	eb 08                	jmp    802489 <alloc_block+0xea>
  802481:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802484:	a3 14 41 80 00       	mov    %eax,0x804114
  802489:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80248c:	a3 10 41 80 00       	mov    %eax,0x804110
  802491:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802494:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80249b:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8024a0:	40                   	inc    %eax
  8024a1:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8024a6:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8024ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b0:	c1 e0 04             	shl    $0x4,%eax
  8024b3:	05 60 40 80 00       	add    $0x804060,%eax
  8024b8:	8b 00                	mov    (%eax),%eax
  8024ba:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8024bd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8024c1:	75 14                	jne    8024d7 <alloc_block+0x138>
  8024c3:	83 ec 04             	sub    $0x4,%esp
  8024c6:	68 37 37 80 00       	push   $0x803737
  8024cb:	6a 60                	push   $0x60
  8024cd:	68 1f 37 80 00       	push   $0x80371f
  8024d2:	e8 b7 e3 ff ff       	call   80088e <_panic>
  8024d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024da:	8b 40 02             	mov    0x2(%eax),%eax
  8024dd:	85 c0                	test   %eax,%eax
  8024df:	74 11                	je     8024f2 <alloc_block+0x153>
  8024e1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024e4:	8b 40 02             	mov    0x2(%eax),%eax
  8024e7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8024ea:	8b 52 06             	mov    0x6(%edx),%edx
  8024ed:	89 50 06             	mov    %edx,0x6(%eax)
  8024f0:	eb 14                	jmp    802506 <alloc_block+0x167>
  8024f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024f5:	8b 40 06             	mov    0x6(%eax),%eax
  8024f8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8024fb:	c1 e2 04             	shl    $0x4,%edx
  8024fe:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802504:	89 02                	mov    %eax,(%edx)
  802506:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802509:	8b 40 06             	mov    0x6(%eax),%eax
  80250c:	85 c0                	test   %eax,%eax
  80250e:	74 11                	je     802521 <alloc_block+0x182>
  802510:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802513:	8b 40 06             	mov    0x6(%eax),%eax
  802516:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802519:	8b 52 02             	mov    0x2(%edx),%edx
  80251c:	89 50 02             	mov    %edx,0x2(%eax)
  80251f:	eb 14                	jmp    802535 <alloc_block+0x196>
  802521:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802524:	8b 40 02             	mov    0x2(%eax),%eax
  802527:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80252a:	c1 e2 04             	shl    $0x4,%edx
  80252d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802533:	89 02                	mov    %eax,(%edx)
  802535:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802538:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80253f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802542:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802549:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80254c:	c1 e0 04             	shl    $0x4,%eax
  80254f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802554:	8b 00                	mov    (%eax),%eax
  802556:	8d 50 ff             	lea    -0x1(%eax),%edx
  802559:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80255c:	c1 e0 04             	shl    $0x4,%eax
  80255f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802564:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802566:	e9 de 00 00 00       	jmp    802649 <alloc_block+0x2aa>
		{
			current_level--;
  80256b:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  80256e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802571:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802574:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802577:	ba 01 00 00 00       	mov    $0x1,%edx
  80257c:	88 c1                	mov    %al,%cl
  80257e:	d3 e2                	shl    %cl,%edx
  802580:	89 d0                	mov    %edx,%eax
  802582:	89 c2                	mov    %eax,%edx
  802584:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802587:	01 d0                	add    %edx,%eax
  802589:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80258c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80258f:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802592:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802595:	88 c2                	mov    %al,%dl
  802597:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80259a:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  80259c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80259f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  8025a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025a6:	88 c2                	mov    %al,%dl
  8025a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025ab:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8025ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025b0:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8025b4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025b8:	75 14                	jne    8025ce <alloc_block+0x22f>
  8025ba:	83 ec 04             	sub    $0x4,%esp
  8025bd:	68 fc 36 80 00       	push   $0x8036fc
  8025c2:	6a 70                	push   $0x70
  8025c4:	68 1f 37 80 00       	push   $0x80371f
  8025c9:	e8 c0 e2 ff ff       	call   80088e <_panic>
  8025ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025d1:	c1 e0 04             	shl    $0x4,%eax
  8025d4:	05 60 40 80 00       	add    $0x804060,%eax
  8025d9:	8b 10                	mov    (%eax),%edx
  8025db:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025de:	89 50 02             	mov    %edx,0x2(%eax)
  8025e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e4:	8b 40 02             	mov    0x2(%eax),%eax
  8025e7:	85 c0                	test   %eax,%eax
  8025e9:	74 15                	je     802600 <alloc_block+0x261>
  8025eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025ee:	c1 e0 04             	shl    $0x4,%eax
  8025f1:	05 60 40 80 00       	add    $0x804060,%eax
  8025f6:	8b 00                	mov    (%eax),%eax
  8025f8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025fb:	89 50 06             	mov    %edx,0x6(%eax)
  8025fe:	eb 11                	jmp    802611 <alloc_block+0x272>
  802600:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802603:	c1 e0 04             	shl    $0x4,%eax
  802606:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80260c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80260f:	89 02                	mov    %eax,(%edx)
  802611:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802614:	c1 e0 04             	shl    $0x4,%eax
  802617:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80261d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802620:	89 02                	mov    %eax,(%edx)
  802622:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802625:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80262c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80262f:	c1 e0 04             	shl    $0x4,%eax
  802632:	05 6c 40 80 00       	add    $0x80406c,%eax
  802637:	8b 00                	mov    (%eax),%eax
  802639:	8d 50 01             	lea    0x1(%eax),%edx
  80263c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80263f:	c1 e0 04             	shl    $0x4,%eax
  802642:	05 6c 40 80 00       	add    $0x80406c,%eax
  802647:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802649:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80264c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80264f:	0f 8f 16 ff ff ff    	jg     80256b <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802655:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802658:	88 c2                	mov    %al,%dl
  80265a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80265d:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  80265f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802662:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802666:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802669:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  80266c:	c9                   	leave  
  80266d:	c3                   	ret    

0080266e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80266e:	55                   	push   %ebp
  80266f:	89 e5                	mov    %esp,%ebp
  802671:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802674:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802678:	0f 84 6e 03 00 00    	je     8029ec <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80267e:	8b 45 08             	mov    0x8(%ebp),%eax
  802681:	83 e8 0a             	sub    $0xa,%eax
  802684:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802687:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80268a:	8a 40 01             	mov    0x1(%eax),%al
  80268d:	84 c0                	test   %al,%al
  80268f:	0f 85 5a 03 00 00    	jne    8029ef <free_block+0x381>
			return;

		int current_level = block->level;
  802695:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802698:	8a 00                	mov    (%eax),%al
  80269a:	0f b6 c0             	movzbl %al,%eax
  80269d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  8026a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026a3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8026a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026aa:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8026ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b0:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8026b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026b6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8026bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8026be:	e9 34 01 00 00       	jmp    8027f7 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8026c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c6:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8026c9:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8026cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026cf:	ba 01 00 00 00       	mov    $0x1,%edx
  8026d4:	88 c1                	mov    %al,%cl
  8026d6:	d3 e2                	shl    %cl,%edx
  8026d8:	89 d0                	mov    %edx,%eax
  8026da:	33 45 e0             	xor    -0x20(%ebp),%eax
  8026dd:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8026e0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026e3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026e6:	01 d0                	add    %edx,%eax
  8026e8:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8026eb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026ee:	05 00 10 00 00       	add    $0x1000,%eax
  8026f3:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8026f6:	0f 86 07 01 00 00    	jbe    802803 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8026fc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8026ff:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802702:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802705:	8a 40 01             	mov    0x1(%eax),%al
  802708:	84 c0                	test   %al,%al
  80270a:	0f 84 f4 00 00 00    	je     802804 <free_block+0x196>
  802710:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802713:	8a 00                	mov    (%eax),%al
  802715:	0f b6 c0             	movzbl %al,%eax
  802718:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80271b:	0f 85 e3 00 00 00    	jne    802804 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802721:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802725:	75 17                	jne    80273e <free_block+0xd0>
  802727:	83 ec 04             	sub    $0x4,%esp
  80272a:	68 37 37 80 00       	push   $0x803737
  80272f:	68 9f 00 00 00       	push   $0x9f
  802734:	68 1f 37 80 00       	push   $0x80371f
  802739:	e8 50 e1 ff ff       	call   80088e <_panic>
  80273e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802741:	8b 40 02             	mov    0x2(%eax),%eax
  802744:	85 c0                	test   %eax,%eax
  802746:	74 11                	je     802759 <free_block+0xeb>
  802748:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80274b:	8b 40 02             	mov    0x2(%eax),%eax
  80274e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802751:	8b 52 06             	mov    0x6(%edx),%edx
  802754:	89 50 06             	mov    %edx,0x6(%eax)
  802757:	eb 14                	jmp    80276d <free_block+0xff>
  802759:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80275c:	8b 40 06             	mov    0x6(%eax),%eax
  80275f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802762:	c1 e2 04             	shl    $0x4,%edx
  802765:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80276b:	89 02                	mov    %eax,(%edx)
  80276d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802770:	8b 40 06             	mov    0x6(%eax),%eax
  802773:	85 c0                	test   %eax,%eax
  802775:	74 11                	je     802788 <free_block+0x11a>
  802777:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80277a:	8b 40 06             	mov    0x6(%eax),%eax
  80277d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802780:	8b 52 02             	mov    0x2(%edx),%edx
  802783:	89 50 02             	mov    %edx,0x2(%eax)
  802786:	eb 14                	jmp    80279c <free_block+0x12e>
  802788:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80278b:	8b 40 02             	mov    0x2(%eax),%eax
  80278e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802791:	c1 e2 04             	shl    $0x4,%edx
  802794:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80279a:	89 02                	mov    %eax,(%edx)
  80279c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80279f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027a6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027a9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b3:	c1 e0 04             	shl    $0x4,%eax
  8027b6:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027bb:	8b 00                	mov    (%eax),%eax
  8027bd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c3:	c1 e0 04             	shl    $0x4,%eax
  8027c6:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027cb:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8027cd:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8027d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027d3:	39 c2                	cmp    %eax,%edx
  8027d5:	73 06                	jae    8027dd <free_block+0x16f>
				{
					block = buddy;
  8027d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027da:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8027dd:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8027e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027e3:	88 c2                	mov    %al,%dl
  8027e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e8:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8027ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027ed:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8027f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027f4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8027f7:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8027fb:	0f 8e c2 fe ff ff    	jle    8026c3 <free_block+0x55>
  802801:	eb 01                	jmp    802804 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802803:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802804:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802808:	0f 85 44 01 00 00    	jne    802952 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  80280e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802811:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802814:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802817:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80281a:	80 f4 08             	xor    $0x8,%ah
  80281d:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802820:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802823:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802826:	01 d0                	add    %edx,%eax
  802828:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80282b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80282e:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802831:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802834:	8a 40 01             	mov    0x1(%eax),%al
  802837:	84 c0                	test   %al,%al
  802839:	0f 84 a9 00 00 00    	je     8028e8 <free_block+0x27a>
  80283f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802842:	8a 00                	mov    (%eax),%al
  802844:	3c 0b                	cmp    $0xb,%al
  802846:	0f 85 9c 00 00 00    	jne    8028e8 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  80284c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802850:	75 17                	jne    802869 <free_block+0x1fb>
  802852:	83 ec 04             	sub    $0x4,%esp
  802855:	68 37 37 80 00       	push   $0x803737
  80285a:	68 bb 00 00 00       	push   $0xbb
  80285f:	68 1f 37 80 00       	push   $0x80371f
  802864:	e8 25 e0 ff ff       	call   80088e <_panic>
  802869:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80286c:	8b 40 02             	mov    0x2(%eax),%eax
  80286f:	85 c0                	test   %eax,%eax
  802871:	74 11                	je     802884 <free_block+0x216>
  802873:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802876:	8b 40 02             	mov    0x2(%eax),%eax
  802879:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80287c:	8b 52 06             	mov    0x6(%edx),%edx
  80287f:	89 50 06             	mov    %edx,0x6(%eax)
  802882:	eb 0b                	jmp    80288f <free_block+0x221>
  802884:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802887:	8b 40 06             	mov    0x6(%eax),%eax
  80288a:	a3 14 41 80 00       	mov    %eax,0x804114
  80288f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802892:	8b 40 06             	mov    0x6(%eax),%eax
  802895:	85 c0                	test   %eax,%eax
  802897:	74 11                	je     8028aa <free_block+0x23c>
  802899:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80289c:	8b 40 06             	mov    0x6(%eax),%eax
  80289f:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8028a2:	8b 52 02             	mov    0x2(%edx),%edx
  8028a5:	89 50 02             	mov    %edx,0x2(%eax)
  8028a8:	eb 0b                	jmp    8028b5 <free_block+0x247>
  8028aa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028ad:	8b 40 02             	mov    0x2(%eax),%eax
  8028b0:	a3 10 41 80 00       	mov    %eax,0x804110
  8028b5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028b8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028bf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028c2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028c9:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028ce:	48                   	dec    %eax
  8028cf:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8028d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d7:	83 ec 0c             	sub    $0xc,%esp
  8028da:	50                   	push   %eax
  8028db:	e8 c2 f3 ff ff       	call   801ca2 <delete_buddy_space>
  8028e0:	83 c4 10             	add    $0x10,%esp
  8028e3:	e9 08 01 00 00       	jmp    8029f0 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8028e8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8028ec:	75 17                	jne    802905 <free_block+0x297>
  8028ee:	83 ec 04             	sub    $0x4,%esp
  8028f1:	68 58 37 80 00       	push   $0x803758
  8028f6:	68 c0 00 00 00       	push   $0xc0
  8028fb:	68 1f 37 80 00       	push   $0x80371f
  802900:	e8 89 df ff ff       	call   80088e <_panic>
  802905:	8b 15 14 41 80 00    	mov    0x804114,%edx
  80290b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80290e:	89 50 06             	mov    %edx,0x6(%eax)
  802911:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802914:	8b 40 06             	mov    0x6(%eax),%eax
  802917:	85 c0                	test   %eax,%eax
  802919:	74 0d                	je     802928 <free_block+0x2ba>
  80291b:	a1 14 41 80 00       	mov    0x804114,%eax
  802920:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802923:	89 50 02             	mov    %edx,0x2(%eax)
  802926:	eb 08                	jmp    802930 <free_block+0x2c2>
  802928:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292b:	a3 10 41 80 00       	mov    %eax,0x804110
  802930:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802933:	a3 14 41 80 00       	mov    %eax,0x804114
  802938:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80293b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802942:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802947:	40                   	inc    %eax
  802948:	a3 1c 41 80 00       	mov    %eax,0x80411c
  80294d:	e9 9e 00 00 00       	jmp    8029f0 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802952:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802956:	75 17                	jne    80296f <free_block+0x301>
  802958:	83 ec 04             	sub    $0x4,%esp
  80295b:	68 58 37 80 00       	push   $0x803758
  802960:	68 c5 00 00 00       	push   $0xc5
  802965:	68 1f 37 80 00       	push   $0x80371f
  80296a:	e8 1f df ff ff       	call   80088e <_panic>
  80296f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802972:	c1 e0 04             	shl    $0x4,%eax
  802975:	05 64 40 80 00       	add    $0x804064,%eax
  80297a:	8b 10                	mov    (%eax),%edx
  80297c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80297f:	89 50 06             	mov    %edx,0x6(%eax)
  802982:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802985:	8b 40 06             	mov    0x6(%eax),%eax
  802988:	85 c0                	test   %eax,%eax
  80298a:	74 15                	je     8029a1 <free_block+0x333>
  80298c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80298f:	c1 e0 04             	shl    $0x4,%eax
  802992:	05 64 40 80 00       	add    $0x804064,%eax
  802997:	8b 00                	mov    (%eax),%eax
  802999:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80299c:	89 50 02             	mov    %edx,0x2(%eax)
  80299f:	eb 11                	jmp    8029b2 <free_block+0x344>
  8029a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a4:	c1 e0 04             	shl    $0x4,%eax
  8029a7:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8029ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b0:	89 02                	mov    %eax,(%edx)
  8029b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b5:	c1 e0 04             	shl    $0x4,%eax
  8029b8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8029be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c1:	89 02                	mov    %eax,(%edx)
  8029c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d0:	c1 e0 04             	shl    $0x4,%eax
  8029d3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029d8:	8b 00                	mov    (%eax),%eax
  8029da:	8d 50 01             	lea    0x1(%eax),%edx
  8029dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e0:	c1 e0 04             	shl    $0x4,%eax
  8029e3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029e8:	89 10                	mov    %edx,(%eax)
  8029ea:	eb 04                	jmp    8029f0 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8029ec:	90                   	nop
  8029ed:	eb 01                	jmp    8029f0 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8029ef:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8029f0:	c9                   	leave  
  8029f1:	c3                   	ret    

008029f2 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029f2:	55                   	push   %ebp
  8029f3:	89 e5                	mov    %esp,%ebp
  8029f5:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029f8:	83 ec 04             	sub    $0x4,%esp
  8029fb:	68 7c 37 80 00       	push   $0x80377c
  802a00:	68 d6 00 00 00       	push   $0xd6
  802a05:	68 1f 37 80 00       	push   $0x80371f
  802a0a:	e8 7f de ff ff       	call   80088e <_panic>
  802a0f:	90                   	nop

00802a10 <__udivdi3>:
  802a10:	55                   	push   %ebp
  802a11:	57                   	push   %edi
  802a12:	56                   	push   %esi
  802a13:	53                   	push   %ebx
  802a14:	83 ec 1c             	sub    $0x1c,%esp
  802a17:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802a1b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802a1f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a23:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802a27:	89 ca                	mov    %ecx,%edx
  802a29:	89 f8                	mov    %edi,%eax
  802a2b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802a2f:	85 f6                	test   %esi,%esi
  802a31:	75 2d                	jne    802a60 <__udivdi3+0x50>
  802a33:	39 cf                	cmp    %ecx,%edi
  802a35:	77 65                	ja     802a9c <__udivdi3+0x8c>
  802a37:	89 fd                	mov    %edi,%ebp
  802a39:	85 ff                	test   %edi,%edi
  802a3b:	75 0b                	jne    802a48 <__udivdi3+0x38>
  802a3d:	b8 01 00 00 00       	mov    $0x1,%eax
  802a42:	31 d2                	xor    %edx,%edx
  802a44:	f7 f7                	div    %edi
  802a46:	89 c5                	mov    %eax,%ebp
  802a48:	31 d2                	xor    %edx,%edx
  802a4a:	89 c8                	mov    %ecx,%eax
  802a4c:	f7 f5                	div    %ebp
  802a4e:	89 c1                	mov    %eax,%ecx
  802a50:	89 d8                	mov    %ebx,%eax
  802a52:	f7 f5                	div    %ebp
  802a54:	89 cf                	mov    %ecx,%edi
  802a56:	89 fa                	mov    %edi,%edx
  802a58:	83 c4 1c             	add    $0x1c,%esp
  802a5b:	5b                   	pop    %ebx
  802a5c:	5e                   	pop    %esi
  802a5d:	5f                   	pop    %edi
  802a5e:	5d                   	pop    %ebp
  802a5f:	c3                   	ret    
  802a60:	39 ce                	cmp    %ecx,%esi
  802a62:	77 28                	ja     802a8c <__udivdi3+0x7c>
  802a64:	0f bd fe             	bsr    %esi,%edi
  802a67:	83 f7 1f             	xor    $0x1f,%edi
  802a6a:	75 40                	jne    802aac <__udivdi3+0x9c>
  802a6c:	39 ce                	cmp    %ecx,%esi
  802a6e:	72 0a                	jb     802a7a <__udivdi3+0x6a>
  802a70:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802a74:	0f 87 9e 00 00 00    	ja     802b18 <__udivdi3+0x108>
  802a7a:	b8 01 00 00 00       	mov    $0x1,%eax
  802a7f:	89 fa                	mov    %edi,%edx
  802a81:	83 c4 1c             	add    $0x1c,%esp
  802a84:	5b                   	pop    %ebx
  802a85:	5e                   	pop    %esi
  802a86:	5f                   	pop    %edi
  802a87:	5d                   	pop    %ebp
  802a88:	c3                   	ret    
  802a89:	8d 76 00             	lea    0x0(%esi),%esi
  802a8c:	31 ff                	xor    %edi,%edi
  802a8e:	31 c0                	xor    %eax,%eax
  802a90:	89 fa                	mov    %edi,%edx
  802a92:	83 c4 1c             	add    $0x1c,%esp
  802a95:	5b                   	pop    %ebx
  802a96:	5e                   	pop    %esi
  802a97:	5f                   	pop    %edi
  802a98:	5d                   	pop    %ebp
  802a99:	c3                   	ret    
  802a9a:	66 90                	xchg   %ax,%ax
  802a9c:	89 d8                	mov    %ebx,%eax
  802a9e:	f7 f7                	div    %edi
  802aa0:	31 ff                	xor    %edi,%edi
  802aa2:	89 fa                	mov    %edi,%edx
  802aa4:	83 c4 1c             	add    $0x1c,%esp
  802aa7:	5b                   	pop    %ebx
  802aa8:	5e                   	pop    %esi
  802aa9:	5f                   	pop    %edi
  802aaa:	5d                   	pop    %ebp
  802aab:	c3                   	ret    
  802aac:	bd 20 00 00 00       	mov    $0x20,%ebp
  802ab1:	89 eb                	mov    %ebp,%ebx
  802ab3:	29 fb                	sub    %edi,%ebx
  802ab5:	89 f9                	mov    %edi,%ecx
  802ab7:	d3 e6                	shl    %cl,%esi
  802ab9:	89 c5                	mov    %eax,%ebp
  802abb:	88 d9                	mov    %bl,%cl
  802abd:	d3 ed                	shr    %cl,%ebp
  802abf:	89 e9                	mov    %ebp,%ecx
  802ac1:	09 f1                	or     %esi,%ecx
  802ac3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802ac7:	89 f9                	mov    %edi,%ecx
  802ac9:	d3 e0                	shl    %cl,%eax
  802acb:	89 c5                	mov    %eax,%ebp
  802acd:	89 d6                	mov    %edx,%esi
  802acf:	88 d9                	mov    %bl,%cl
  802ad1:	d3 ee                	shr    %cl,%esi
  802ad3:	89 f9                	mov    %edi,%ecx
  802ad5:	d3 e2                	shl    %cl,%edx
  802ad7:	8b 44 24 08          	mov    0x8(%esp),%eax
  802adb:	88 d9                	mov    %bl,%cl
  802add:	d3 e8                	shr    %cl,%eax
  802adf:	09 c2                	or     %eax,%edx
  802ae1:	89 d0                	mov    %edx,%eax
  802ae3:	89 f2                	mov    %esi,%edx
  802ae5:	f7 74 24 0c          	divl   0xc(%esp)
  802ae9:	89 d6                	mov    %edx,%esi
  802aeb:	89 c3                	mov    %eax,%ebx
  802aed:	f7 e5                	mul    %ebp
  802aef:	39 d6                	cmp    %edx,%esi
  802af1:	72 19                	jb     802b0c <__udivdi3+0xfc>
  802af3:	74 0b                	je     802b00 <__udivdi3+0xf0>
  802af5:	89 d8                	mov    %ebx,%eax
  802af7:	31 ff                	xor    %edi,%edi
  802af9:	e9 58 ff ff ff       	jmp    802a56 <__udivdi3+0x46>
  802afe:	66 90                	xchg   %ax,%ax
  802b00:	8b 54 24 08          	mov    0x8(%esp),%edx
  802b04:	89 f9                	mov    %edi,%ecx
  802b06:	d3 e2                	shl    %cl,%edx
  802b08:	39 c2                	cmp    %eax,%edx
  802b0a:	73 e9                	jae    802af5 <__udivdi3+0xe5>
  802b0c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802b0f:	31 ff                	xor    %edi,%edi
  802b11:	e9 40 ff ff ff       	jmp    802a56 <__udivdi3+0x46>
  802b16:	66 90                	xchg   %ax,%ax
  802b18:	31 c0                	xor    %eax,%eax
  802b1a:	e9 37 ff ff ff       	jmp    802a56 <__udivdi3+0x46>
  802b1f:	90                   	nop

00802b20 <__umoddi3>:
  802b20:	55                   	push   %ebp
  802b21:	57                   	push   %edi
  802b22:	56                   	push   %esi
  802b23:	53                   	push   %ebx
  802b24:	83 ec 1c             	sub    $0x1c,%esp
  802b27:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802b2b:	8b 74 24 34          	mov    0x34(%esp),%esi
  802b2f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802b33:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802b37:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802b3b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802b3f:	89 f3                	mov    %esi,%ebx
  802b41:	89 fa                	mov    %edi,%edx
  802b43:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802b47:	89 34 24             	mov    %esi,(%esp)
  802b4a:	85 c0                	test   %eax,%eax
  802b4c:	75 1a                	jne    802b68 <__umoddi3+0x48>
  802b4e:	39 f7                	cmp    %esi,%edi
  802b50:	0f 86 a2 00 00 00    	jbe    802bf8 <__umoddi3+0xd8>
  802b56:	89 c8                	mov    %ecx,%eax
  802b58:	89 f2                	mov    %esi,%edx
  802b5a:	f7 f7                	div    %edi
  802b5c:	89 d0                	mov    %edx,%eax
  802b5e:	31 d2                	xor    %edx,%edx
  802b60:	83 c4 1c             	add    $0x1c,%esp
  802b63:	5b                   	pop    %ebx
  802b64:	5e                   	pop    %esi
  802b65:	5f                   	pop    %edi
  802b66:	5d                   	pop    %ebp
  802b67:	c3                   	ret    
  802b68:	39 f0                	cmp    %esi,%eax
  802b6a:	0f 87 ac 00 00 00    	ja     802c1c <__umoddi3+0xfc>
  802b70:	0f bd e8             	bsr    %eax,%ebp
  802b73:	83 f5 1f             	xor    $0x1f,%ebp
  802b76:	0f 84 ac 00 00 00    	je     802c28 <__umoddi3+0x108>
  802b7c:	bf 20 00 00 00       	mov    $0x20,%edi
  802b81:	29 ef                	sub    %ebp,%edi
  802b83:	89 fe                	mov    %edi,%esi
  802b85:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802b89:	89 e9                	mov    %ebp,%ecx
  802b8b:	d3 e0                	shl    %cl,%eax
  802b8d:	89 d7                	mov    %edx,%edi
  802b8f:	89 f1                	mov    %esi,%ecx
  802b91:	d3 ef                	shr    %cl,%edi
  802b93:	09 c7                	or     %eax,%edi
  802b95:	89 e9                	mov    %ebp,%ecx
  802b97:	d3 e2                	shl    %cl,%edx
  802b99:	89 14 24             	mov    %edx,(%esp)
  802b9c:	89 d8                	mov    %ebx,%eax
  802b9e:	d3 e0                	shl    %cl,%eax
  802ba0:	89 c2                	mov    %eax,%edx
  802ba2:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ba6:	d3 e0                	shl    %cl,%eax
  802ba8:	89 44 24 04          	mov    %eax,0x4(%esp)
  802bac:	8b 44 24 08          	mov    0x8(%esp),%eax
  802bb0:	89 f1                	mov    %esi,%ecx
  802bb2:	d3 e8                	shr    %cl,%eax
  802bb4:	09 d0                	or     %edx,%eax
  802bb6:	d3 eb                	shr    %cl,%ebx
  802bb8:	89 da                	mov    %ebx,%edx
  802bba:	f7 f7                	div    %edi
  802bbc:	89 d3                	mov    %edx,%ebx
  802bbe:	f7 24 24             	mull   (%esp)
  802bc1:	89 c6                	mov    %eax,%esi
  802bc3:	89 d1                	mov    %edx,%ecx
  802bc5:	39 d3                	cmp    %edx,%ebx
  802bc7:	0f 82 87 00 00 00    	jb     802c54 <__umoddi3+0x134>
  802bcd:	0f 84 91 00 00 00    	je     802c64 <__umoddi3+0x144>
  802bd3:	8b 54 24 04          	mov    0x4(%esp),%edx
  802bd7:	29 f2                	sub    %esi,%edx
  802bd9:	19 cb                	sbb    %ecx,%ebx
  802bdb:	89 d8                	mov    %ebx,%eax
  802bdd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802be1:	d3 e0                	shl    %cl,%eax
  802be3:	89 e9                	mov    %ebp,%ecx
  802be5:	d3 ea                	shr    %cl,%edx
  802be7:	09 d0                	or     %edx,%eax
  802be9:	89 e9                	mov    %ebp,%ecx
  802beb:	d3 eb                	shr    %cl,%ebx
  802bed:	89 da                	mov    %ebx,%edx
  802bef:	83 c4 1c             	add    $0x1c,%esp
  802bf2:	5b                   	pop    %ebx
  802bf3:	5e                   	pop    %esi
  802bf4:	5f                   	pop    %edi
  802bf5:	5d                   	pop    %ebp
  802bf6:	c3                   	ret    
  802bf7:	90                   	nop
  802bf8:	89 fd                	mov    %edi,%ebp
  802bfa:	85 ff                	test   %edi,%edi
  802bfc:	75 0b                	jne    802c09 <__umoddi3+0xe9>
  802bfe:	b8 01 00 00 00       	mov    $0x1,%eax
  802c03:	31 d2                	xor    %edx,%edx
  802c05:	f7 f7                	div    %edi
  802c07:	89 c5                	mov    %eax,%ebp
  802c09:	89 f0                	mov    %esi,%eax
  802c0b:	31 d2                	xor    %edx,%edx
  802c0d:	f7 f5                	div    %ebp
  802c0f:	89 c8                	mov    %ecx,%eax
  802c11:	f7 f5                	div    %ebp
  802c13:	89 d0                	mov    %edx,%eax
  802c15:	e9 44 ff ff ff       	jmp    802b5e <__umoddi3+0x3e>
  802c1a:	66 90                	xchg   %ax,%ax
  802c1c:	89 c8                	mov    %ecx,%eax
  802c1e:	89 f2                	mov    %esi,%edx
  802c20:	83 c4 1c             	add    $0x1c,%esp
  802c23:	5b                   	pop    %ebx
  802c24:	5e                   	pop    %esi
  802c25:	5f                   	pop    %edi
  802c26:	5d                   	pop    %ebp
  802c27:	c3                   	ret    
  802c28:	3b 04 24             	cmp    (%esp),%eax
  802c2b:	72 06                	jb     802c33 <__umoddi3+0x113>
  802c2d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802c31:	77 0f                	ja     802c42 <__umoddi3+0x122>
  802c33:	89 f2                	mov    %esi,%edx
  802c35:	29 f9                	sub    %edi,%ecx
  802c37:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802c3b:	89 14 24             	mov    %edx,(%esp)
  802c3e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802c42:	8b 44 24 04          	mov    0x4(%esp),%eax
  802c46:	8b 14 24             	mov    (%esp),%edx
  802c49:	83 c4 1c             	add    $0x1c,%esp
  802c4c:	5b                   	pop    %ebx
  802c4d:	5e                   	pop    %esi
  802c4e:	5f                   	pop    %edi
  802c4f:	5d                   	pop    %ebp
  802c50:	c3                   	ret    
  802c51:	8d 76 00             	lea    0x0(%esi),%esi
  802c54:	2b 04 24             	sub    (%esp),%eax
  802c57:	19 fa                	sbb    %edi,%edx
  802c59:	89 d1                	mov    %edx,%ecx
  802c5b:	89 c6                	mov    %eax,%esi
  802c5d:	e9 71 ff ff ff       	jmp    802bd3 <__umoddi3+0xb3>
  802c62:	66 90                	xchg   %ax,%ax
  802c64:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802c68:	72 ea                	jb     802c54 <__umoddi3+0x134>
  802c6a:	89 d9                	mov    %ebx,%ecx
  802c6c:	e9 62 ff ff ff       	jmp    802bd3 <__umoddi3+0xb3>
