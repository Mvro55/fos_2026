
obj/user/quicksort_leakage:     file format elf32-i386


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
  800031:	e8 ce 05 00 00       	call   800604 <libmain>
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
  800041:	e8 8c 1d 00 00       	call   801dd2 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 80 2c 80 00       	push   $0x802c80
  80004e:	e8 fb 0a 00 00       	call   800b4e <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 82 2c 80 00       	push   $0x802c82
  80005e:	e8 eb 0a 00 00       	call   800b4e <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 9b 2c 80 00       	push   $0x802c9b
  80006e:	e8 db 0a 00 00       	call   800b4e <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 82 2c 80 00       	push   $0x802c82
  80007e:	e8 cb 0a 00 00       	call   800b4e <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 80 2c 80 00       	push   $0x802c80
  80008e:	e8 bb 0a 00 00       	call   800b4e <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 b4 2c 80 00       	push   $0x802cb4
  8000a5:	e8 7d 11 00 00       	call   801227 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 7e 17 00 00       	call   80183e <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 d4 2c 80 00       	push   $0x802cd4
  8000ce:	e8 7b 0a 00 00       	call   800b4e <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 f6 2c 80 00       	push   $0x802cf6
  8000de:	e8 6b 0a 00 00       	call   800b4e <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 04 2d 80 00       	push   $0x802d04
  8000ee:	e8 5b 0a 00 00       	call   800b4e <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 13 2d 80 00       	push   $0x802d13
  8000fe:	e8 4b 0a 00 00       	call   800b4e <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 23 2d 80 00       	push   $0x802d23
  80010e:	e8 3b 0a 00 00       	call   800b4e <cprintf>
  800113:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800116:	e8 c6 04 00 00       	call   8005e1 <getchar>
  80011b:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80011e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800122:	83 ec 0c             	sub    $0xc,%esp
  800125:	50                   	push   %eax
  800126:	e8 97 04 00 00       	call   8005c2 <cputchar>
  80012b:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80012e:	83 ec 0c             	sub    $0xc,%esp
  800131:	6a 0a                	push   $0xa
  800133:	e8 8a 04 00 00       	call   8005c2 <cputchar>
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
  80014d:	e8 9a 1c 00 00       	call   801dec <sys_unlock_cons>

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 4d 1b 00 00       	call   801cae <malloc>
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
  800183:	e8 f5 02 00 00       	call   80047d <InitializeAscending>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 37                	jmp    8001c4 <_main+0x18c>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 f0             	pushl  -0x10(%ebp)
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	e8 13 03 00 00       	call   8004ae <InitializeDescending>
  80019b:	83 c4 10             	add    $0x10,%esp
			break ;
  80019e:	eb 24                	jmp    8001c4 <_main+0x18c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 35 03 00 00       	call   8004e3 <InitializeSemiRandom>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 11                	jmp    8001c4 <_main+0x18c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 22 03 00 00       	call   8004e3 <InitializeSemiRandom>
  8001c1:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cd:	e8 f0 00 00 00       	call   8002c2 <QuickSort>
  8001d2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001d5:	e8 f8 1b 00 00       	call   801dd2 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 2c 2d 80 00       	push   $0x802d2c
  8001e2:	e8 67 09 00 00       	call   800b4e <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 fd 1b 00 00       	call   801dec <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001ef:	83 ec 08             	sub    $0x8,%esp
  8001f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f8:	e8 d6 01 00 00       	call   8003d3 <CheckSorted>
  8001fd:	83 c4 10             	add    $0x10,%esp
  800200:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800203:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800207:	75 14                	jne    80021d <_main+0x1e5>
  800209:	83 ec 04             	sub    $0x4,%esp
  80020c:	68 60 2d 80 00       	push   $0x802d60
  800211:	6a 51                	push   $0x51
  800213:	68 82 2d 80 00       	push   $0x802d82
  800218:	e8 63 06 00 00       	call   800880 <_panic>
		else
		{
			sys_lock_cons();
  80021d:	e8 b0 1b 00 00       	call   801dd2 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 9c 2d 80 00       	push   $0x802d9c
  80022a:	e8 1f 09 00 00       	call   800b4e <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 d0 2d 80 00       	push   $0x802dd0
  80023a:	e8 0f 09 00 00       	call   800b4e <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 04 2e 80 00       	push   $0x802e04
  80024a:	e8 ff 08 00 00       	call   800b4e <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 95 1b 00 00       	call   801dec <sys_unlock_cons>
		}

		sys_lock_cons();
  800257:	e8 76 1b 00 00       	call   801dd2 <sys_lock_cons>
		{
			Chose = 0 ;
  80025c:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800260:	eb 42                	jmp    8002a4 <_main+0x26c>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800262:	83 ec 0c             	sub    $0xc,%esp
  800265:	68 36 2e 80 00       	push   $0x802e36
  80026a:	e8 df 08 00 00       	call   800b4e <cprintf>
  80026f:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800272:	e8 6a 03 00 00       	call   8005e1 <getchar>
  800277:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80027a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80027e:	83 ec 0c             	sub    $0xc,%esp
  800281:	50                   	push   %eax
  800282:	e8 3b 03 00 00       	call   8005c2 <cputchar>
  800287:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80028a:	83 ec 0c             	sub    $0xc,%esp
  80028d:	6a 0a                	push   $0xa
  80028f:	e8 2e 03 00 00       	call   8005c2 <cputchar>
  800294:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800297:	83 ec 0c             	sub    $0xc,%esp
  80029a:	6a 0a                	push   $0xa
  80029c:	e8 21 03 00 00       	call   8005c2 <cputchar>
  8002a1:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002a4:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a8:	74 06                	je     8002b0 <_main+0x278>
  8002aa:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002ae:	75 b2                	jne    800262 <_main+0x22a>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  8002b0:	e8 37 1b 00 00       	call   801dec <sys_unlock_cons>

	} while (Chose == 'y');
  8002b5:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002b9:	0f 84 82 fd ff ff    	je     800041 <_main+0x9>

}
  8002bf:	90                   	nop
  8002c0:	c9                   	leave  
  8002c1:	c3                   	ret    

008002c2 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  8002c2:	55                   	push   %ebp
  8002c3:	89 e5                	mov    %esp,%ebp
  8002c5:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  8002c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002cb:	48                   	dec    %eax
  8002cc:	50                   	push   %eax
  8002cd:	6a 00                	push   $0x0
  8002cf:	ff 75 0c             	pushl  0xc(%ebp)
  8002d2:	ff 75 08             	pushl  0x8(%ebp)
  8002d5:	e8 06 00 00 00       	call   8002e0 <QSort>
  8002da:	83 c4 10             	add    $0x10,%esp
}
  8002dd:	90                   	nop
  8002de:	c9                   	leave  
  8002df:	c3                   	ret    

008002e0 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002e0:	55                   	push   %ebp
  8002e1:	89 e5                	mov    %esp,%ebp
  8002e3:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8002e9:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002ec:	0f 8d de 00 00 00    	jge    8003d0 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8002f5:	40                   	inc    %eax
  8002f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8002fc:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002ff:	e9 80 00 00 00       	jmp    800384 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  800304:	ff 45 f4             	incl   -0xc(%ebp)
  800307:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80030a:	3b 45 14             	cmp    0x14(%ebp),%eax
  80030d:	7f 2b                	jg     80033a <QSort+0x5a>
  80030f:	8b 45 10             	mov    0x10(%ebp),%eax
  800312:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800319:	8b 45 08             	mov    0x8(%ebp),%eax
  80031c:	01 d0                	add    %edx,%eax
  80031e:	8b 10                	mov    (%eax),%edx
  800320:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800323:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80032a:	8b 45 08             	mov    0x8(%ebp),%eax
  80032d:	01 c8                	add    %ecx,%eax
  80032f:	8b 00                	mov    (%eax),%eax
  800331:	39 c2                	cmp    %eax,%edx
  800333:	7d cf                	jge    800304 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  800335:	eb 03                	jmp    80033a <QSort+0x5a>
  800337:	ff 4d f0             	decl   -0x10(%ebp)
  80033a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80033d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800340:	7e 26                	jle    800368 <QSort+0x88>
  800342:	8b 45 10             	mov    0x10(%ebp),%eax
  800345:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80034c:	8b 45 08             	mov    0x8(%ebp),%eax
  80034f:	01 d0                	add    %edx,%eax
  800351:	8b 10                	mov    (%eax),%edx
  800353:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800356:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80035d:	8b 45 08             	mov    0x8(%ebp),%eax
  800360:	01 c8                	add    %ecx,%eax
  800362:	8b 00                	mov    (%eax),%eax
  800364:	39 c2                	cmp    %eax,%edx
  800366:	7e cf                	jle    800337 <QSort+0x57>

		if (i <= j)
  800368:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80036b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80036e:	7f 14                	jg     800384 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800370:	83 ec 04             	sub    $0x4,%esp
  800373:	ff 75 f0             	pushl  -0x10(%ebp)
  800376:	ff 75 f4             	pushl  -0xc(%ebp)
  800379:	ff 75 08             	pushl  0x8(%ebp)
  80037c:	e8 a9 00 00 00       	call   80042a <Swap>
  800381:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800384:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800387:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80038a:	0f 8e 77 ff ff ff    	jle    800307 <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800390:	83 ec 04             	sub    $0x4,%esp
  800393:	ff 75 f0             	pushl  -0x10(%ebp)
  800396:	ff 75 10             	pushl  0x10(%ebp)
  800399:	ff 75 08             	pushl  0x8(%ebp)
  80039c:	e8 89 00 00 00       	call   80042a <Swap>
  8003a1:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  8003a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003a7:	48                   	dec    %eax
  8003a8:	50                   	push   %eax
  8003a9:	ff 75 10             	pushl  0x10(%ebp)
  8003ac:	ff 75 0c             	pushl  0xc(%ebp)
  8003af:	ff 75 08             	pushl  0x8(%ebp)
  8003b2:	e8 29 ff ff ff       	call   8002e0 <QSort>
  8003b7:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  8003ba:	ff 75 14             	pushl  0x14(%ebp)
  8003bd:	ff 75 f4             	pushl  -0xc(%ebp)
  8003c0:	ff 75 0c             	pushl  0xc(%ebp)
  8003c3:	ff 75 08             	pushl  0x8(%ebp)
  8003c6:	e8 15 ff ff ff       	call   8002e0 <QSort>
  8003cb:	83 c4 10             	add    $0x10,%esp
  8003ce:	eb 01                	jmp    8003d1 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003d0:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003d1:	c9                   	leave  
  8003d2:	c3                   	ret    

008003d3 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003d3:	55                   	push   %ebp
  8003d4:	89 e5                	mov    %esp,%ebp
  8003d6:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003d9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003e7:	eb 33                	jmp    80041c <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003ec:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f6:	01 d0                	add    %edx,%eax
  8003f8:	8b 10                	mov    (%eax),%edx
  8003fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003fd:	40                   	inc    %eax
  8003fe:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800405:	8b 45 08             	mov    0x8(%ebp),%eax
  800408:	01 c8                	add    %ecx,%eax
  80040a:	8b 00                	mov    (%eax),%eax
  80040c:	39 c2                	cmp    %eax,%edx
  80040e:	7e 09                	jle    800419 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800410:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800417:	eb 0c                	jmp    800425 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800419:	ff 45 f8             	incl   -0x8(%ebp)
  80041c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041f:	48                   	dec    %eax
  800420:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800423:	7f c4                	jg     8003e9 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800425:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800428:	c9                   	leave  
  800429:	c3                   	ret    

0080042a <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80042a:	55                   	push   %ebp
  80042b:	89 e5                	mov    %esp,%ebp
  80042d:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800430:	8b 45 0c             	mov    0xc(%ebp),%eax
  800433:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043a:	8b 45 08             	mov    0x8(%ebp),%eax
  80043d:	01 d0                	add    %edx,%eax
  80043f:	8b 00                	mov    (%eax),%eax
  800441:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800444:	8b 45 0c             	mov    0xc(%ebp),%eax
  800447:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80044e:	8b 45 08             	mov    0x8(%ebp),%eax
  800451:	01 c2                	add    %eax,%edx
  800453:	8b 45 10             	mov    0x10(%ebp),%eax
  800456:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	01 c8                	add    %ecx,%eax
  800462:	8b 00                	mov    (%eax),%eax
  800464:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800466:	8b 45 10             	mov    0x10(%ebp),%eax
  800469:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800470:	8b 45 08             	mov    0x8(%ebp),%eax
  800473:	01 c2                	add    %eax,%edx
  800475:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800478:	89 02                	mov    %eax,(%edx)
}
  80047a:	90                   	nop
  80047b:	c9                   	leave  
  80047c:	c3                   	ret    

0080047d <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80047d:	55                   	push   %ebp
  80047e:	89 e5                	mov    %esp,%ebp
  800480:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800483:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80048a:	eb 17                	jmp    8004a3 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80048c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80048f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800496:	8b 45 08             	mov    0x8(%ebp),%eax
  800499:	01 c2                	add    %eax,%edx
  80049b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80049e:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004a0:	ff 45 fc             	incl   -0x4(%ebp)
  8004a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004a6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004a9:	7c e1                	jl     80048c <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8004ab:	90                   	nop
  8004ac:	c9                   	leave  
  8004ad:	c3                   	ret    

008004ae <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  8004ae:	55                   	push   %ebp
  8004af:	89 e5                	mov    %esp,%ebp
  8004b1:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004b4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004bb:	eb 1b                	jmp    8004d8 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8004bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004c0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ca:	01 c2                	add    %eax,%edx
  8004cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004cf:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004d2:	48                   	dec    %eax
  8004d3:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004d5:	ff 45 fc             	incl   -0x4(%ebp)
  8004d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004db:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004de:	7c dd                	jl     8004bd <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004e0:	90                   	nop
  8004e1:	c9                   	leave  
  8004e2:	c3                   	ret    

008004e3 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004e3:	55                   	push   %ebp
  8004e4:	89 e5                	mov    %esp,%ebp
  8004e6:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004e9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004ec:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004f1:	f7 e9                	imul   %ecx
  8004f3:	c1 f9 1f             	sar    $0x1f,%ecx
  8004f6:	89 d0                	mov    %edx,%eax
  8004f8:	29 c8                	sub    %ecx,%eax
  8004fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004fd:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  800501:	75 07                	jne    80050a <InitializeSemiRandom+0x27>
			Repetition = 3;
  800503:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  80050a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800511:	eb 1e                	jmp    800531 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  800513:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800516:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80051d:	8b 45 08             	mov    0x8(%ebp),%eax
  800520:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800523:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800526:	99                   	cltd   
  800527:	f7 7d f8             	idivl  -0x8(%ebp)
  80052a:	89 d0                	mov    %edx,%eax
  80052c:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  80052e:	ff 45 fc             	incl   -0x4(%ebp)
  800531:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800534:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800537:	7c da                	jl     800513 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800539:	90                   	nop
  80053a:	c9                   	leave  
  80053b:	c3                   	ret    

0080053c <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80053c:	55                   	push   %ebp
  80053d:	89 e5                	mov    %esp,%ebp
  80053f:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800542:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800549:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800550:	eb 42                	jmp    800594 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800552:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800555:	99                   	cltd   
  800556:	f7 7d f0             	idivl  -0x10(%ebp)
  800559:	89 d0                	mov    %edx,%eax
  80055b:	85 c0                	test   %eax,%eax
  80055d:	75 10                	jne    80056f <PrintElements+0x33>
			cprintf("\n");
  80055f:	83 ec 0c             	sub    $0xc,%esp
  800562:	68 80 2c 80 00       	push   $0x802c80
  800567:	e8 e2 05 00 00       	call   800b4e <cprintf>
  80056c:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80056f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800572:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800579:	8b 45 08             	mov    0x8(%ebp),%eax
  80057c:	01 d0                	add    %edx,%eax
  80057e:	8b 00                	mov    (%eax),%eax
  800580:	83 ec 08             	sub    $0x8,%esp
  800583:	50                   	push   %eax
  800584:	68 54 2e 80 00       	push   $0x802e54
  800589:	e8 c0 05 00 00       	call   800b4e <cprintf>
  80058e:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800591:	ff 45 f4             	incl   -0xc(%ebp)
  800594:	8b 45 0c             	mov    0xc(%ebp),%eax
  800597:	48                   	dec    %eax
  800598:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80059b:	7f b5                	jg     800552 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  80059d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005a0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005aa:	01 d0                	add    %edx,%eax
  8005ac:	8b 00                	mov    (%eax),%eax
  8005ae:	83 ec 08             	sub    $0x8,%esp
  8005b1:	50                   	push   %eax
  8005b2:	68 59 2e 80 00       	push   $0x802e59
  8005b7:	e8 92 05 00 00       	call   800b4e <cprintf>
  8005bc:	83 c4 10             	add    $0x10,%esp

}
  8005bf:	90                   	nop
  8005c0:	c9                   	leave  
  8005c1:	c3                   	ret    

008005c2 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8005c2:	55                   	push   %ebp
  8005c3:	89 e5                	mov    %esp,%ebp
  8005c5:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8005c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cb:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005ce:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005d2:	83 ec 0c             	sub    $0xc,%esp
  8005d5:	50                   	push   %eax
  8005d6:	e8 3f 19 00 00       	call   801f1a <sys_cputc>
  8005db:	83 c4 10             	add    $0x10,%esp
}
  8005de:	90                   	nop
  8005df:	c9                   	leave  
  8005e0:	c3                   	ret    

008005e1 <getchar>:


int
getchar(void)
{
  8005e1:	55                   	push   %ebp
  8005e2:	89 e5                	mov    %esp,%ebp
  8005e4:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005e7:	e8 cd 17 00 00       	call   801db9 <sys_cgetc>
  8005ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005ef:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005f3:	74 f2                	je     8005e7 <getchar+0x6>
	return c;
  8005f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005f8:	c9                   	leave  
  8005f9:	c3                   	ret    

008005fa <iscons>:

int iscons(int fdnum)
{
  8005fa:	55                   	push   %ebp
  8005fb:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005fd:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800602:	5d                   	pop    %ebp
  800603:	c3                   	ret    

00800604 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800604:	55                   	push   %ebp
  800605:	89 e5                	mov    %esp,%ebp
  800607:	57                   	push   %edi
  800608:	56                   	push   %esi
  800609:	53                   	push   %ebx
  80060a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800610:	e8 35 1a 00 00       	call   80204a <sys_getenvindex>
  800615:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800618:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80061b:	89 d0                	mov    %edx,%eax
  80061d:	c1 e0 03             	shl    $0x3,%eax
  800620:	01 d0                	add    %edx,%eax
  800622:	c1 e0 06             	shl    $0x6,%eax
  800625:	01 d0                	add    %edx,%eax
  800627:	c1 e0 03             	shl    $0x3,%eax
  80062a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80062f:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800634:	a1 24 40 80 00       	mov    0x804024,%eax
  800639:	8a 40 10             	mov    0x10(%eax),%al
  80063c:	84 c0                	test   %al,%al
  80063e:	74 0d                	je     80064d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800640:	a1 24 40 80 00       	mov    0x804024,%eax
  800645:	83 c0 10             	add    $0x10,%eax
  800648:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80064d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800651:	7e 0a                	jle    80065d <libmain+0x59>
		binaryname = argv[0];
  800653:	8b 45 0c             	mov    0xc(%ebp),%eax
  800656:	8b 00                	mov    (%eax),%eax
  800658:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80065d:	83 ec 08             	sub    $0x8,%esp
  800660:	ff 75 0c             	pushl  0xc(%ebp)
  800663:	ff 75 08             	pushl  0x8(%ebp)
  800666:	e8 cd f9 ff ff       	call   800038 <_main>
  80066b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80066e:	a1 00 40 80 00       	mov    0x804000,%eax
  800673:	85 c0                	test   %eax,%eax
  800675:	0f 84 d3 01 00 00    	je     80084e <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80067b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800681:	bb db 2f 80 00       	mov    $0x802fdb,%ebx
  800686:	ba 0e 00 00 00       	mov    $0xe,%edx
  80068b:	89 c7                	mov    %eax,%edi
  80068d:	89 de                	mov    %ebx,%esi
  80068f:	89 d1                	mov    %edx,%ecx
  800691:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800693:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800699:	b9 56 00 00 00       	mov    $0x56,%ecx
  80069e:	b0 00                	mov    $0x0,%al
  8006a0:	89 d7                	mov    %edx,%edi
  8006a2:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8006a4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8006ab:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8006ae:	83 ec 08             	sub    $0x8,%esp
  8006b1:	50                   	push   %eax
  8006b2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8006b8:	50                   	push   %eax
  8006b9:	e8 8c 1b 00 00       	call   80224a <sys_utilities>
  8006be:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006c1:	e8 0c 17 00 00       	call   801dd2 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006c6:	83 ec 0c             	sub    $0xc,%esp
  8006c9:	68 78 2e 80 00       	push   $0x802e78
  8006ce:	e8 7b 04 00 00       	call   800b4e <cprintf>
  8006d3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006d9:	85 c0                	test   %eax,%eax
  8006db:	74 58                	je     800735 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006dd:	e8 86 1b 00 00       	call   802268 <sys_get_optimal_num_faults>
  8006e2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006e5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006eb:	bb 3f 30 80 00       	mov    $0x80303f,%ebx
  8006f0:	ba 11 00 00 00       	mov    $0x11,%edx
  8006f5:	89 c7                	mov    %eax,%edi
  8006f7:	89 de                	mov    %ebx,%esi
  8006f9:	89 d1                	mov    %edx,%ecx
  8006fb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006fd:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800700:	b9 53 00 00 00       	mov    $0x53,%ecx
  800705:	b0 00                	mov    $0x0,%al
  800707:	89 d7                	mov    %edx,%edi
  800709:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80070b:	83 ec 08             	sub    $0x8,%esp
  80070e:	ff 75 dc             	pushl  -0x24(%ebp)
  800711:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800717:	50                   	push   %eax
  800718:	e8 2d 1b 00 00       	call   80224a <sys_utilities>
  80071d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800720:	83 ec 08             	sub    $0x8,%esp
  800723:	ff 75 dc             	pushl  -0x24(%ebp)
  800726:	68 a0 2e 80 00       	push   $0x802ea0
  80072b:	e8 1e 04 00 00       	call   800b4e <cprintf>
  800730:	83 c4 10             	add    $0x10,%esp
  800733:	eb 59                	jmp    80078e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800735:	a1 24 40 80 00       	mov    0x804024,%eax
  80073a:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800740:	a1 24 40 80 00       	mov    0x804024,%eax
  800745:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80074b:	83 ec 04             	sub    $0x4,%esp
  80074e:	52                   	push   %edx
  80074f:	50                   	push   %eax
  800750:	68 c4 2e 80 00       	push   $0x802ec4
  800755:	e8 f4 03 00 00       	call   800b4e <cprintf>
  80075a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80075d:	a1 24 40 80 00       	mov    0x804024,%eax
  800762:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800768:	a1 24 40 80 00       	mov    0x804024,%eax
  80076d:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800773:	a1 24 40 80 00       	mov    0x804024,%eax
  800778:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80077e:	51                   	push   %ecx
  80077f:	52                   	push   %edx
  800780:	50                   	push   %eax
  800781:	68 f0 2e 80 00       	push   $0x802ef0
  800786:	e8 c3 03 00 00       	call   800b4e <cprintf>
  80078b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80078e:	a1 24 40 80 00       	mov    0x804024,%eax
  800793:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800799:	83 ec 08             	sub    $0x8,%esp
  80079c:	50                   	push   %eax
  80079d:	68 4d 2f 80 00       	push   $0x802f4d
  8007a2:	e8 a7 03 00 00       	call   800b4e <cprintf>
  8007a7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007aa:	83 ec 0c             	sub    $0xc,%esp
  8007ad:	68 66 2f 80 00       	push   $0x802f66
  8007b2:	e8 97 03 00 00       	call   800b4e <cprintf>
  8007b7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007ba:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007c1:	eb 28                	jmp    8007eb <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007c3:	a1 24 40 80 00       	mov    0x804024,%eax
  8007c8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007cb:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007d1:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007d4:	83 ec 04             	sub    $0x4,%esp
  8007d7:	50                   	push   %eax
  8007d8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007db:	68 82 2f 80 00       	push   $0x802f82
  8007e0:	e8 69 03 00 00       	call   800b4e <cprintf>
  8007e5:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007e8:	ff 45 e4             	incl   -0x1c(%ebp)
  8007eb:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8007ef:	7e d2                	jle    8007c3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007f1:	83 ec 0c             	sub    $0xc,%esp
  8007f4:	68 91 2f 80 00       	push   $0x802f91
  8007f9:	e8 50 03 00 00       	call   800b4e <cprintf>
  8007fe:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800801:	a1 24 40 80 00       	mov    0x804024,%eax
  800806:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80080c:	83 ec 08             	sub    $0x8,%esp
  80080f:	50                   	push   %eax
  800810:	68 98 2f 80 00       	push   $0x802f98
  800815:	e8 34 03 00 00       	call   800b4e <cprintf>
  80081a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80081d:	a1 24 40 80 00       	mov    0x804024,%eax
  800822:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800828:	83 ec 08             	sub    $0x8,%esp
  80082b:	50                   	push   %eax
  80082c:	68 b8 2f 80 00       	push   $0x802fb8
  800831:	e8 18 03 00 00       	call   800b4e <cprintf>
  800836:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800839:	83 ec 0c             	sub    $0xc,%esp
  80083c:	68 78 2e 80 00       	push   $0x802e78
  800841:	e8 08 03 00 00       	call   800b4e <cprintf>
  800846:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800849:	e8 9e 15 00 00       	call   801dec <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80084e:	e8 1f 00 00 00       	call   800872 <exit>
}
  800853:	90                   	nop
  800854:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800857:	5b                   	pop    %ebx
  800858:	5e                   	pop    %esi
  800859:	5f                   	pop    %edi
  80085a:	5d                   	pop    %ebp
  80085b:	c3                   	ret    

0080085c <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80085c:	55                   	push   %ebp
  80085d:	89 e5                	mov    %esp,%ebp
  80085f:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800862:	83 ec 0c             	sub    $0xc,%esp
  800865:	6a 00                	push   $0x0
  800867:	e8 aa 17 00 00       	call   802016 <sys_destroy_env>
  80086c:	83 c4 10             	add    $0x10,%esp
}
  80086f:	90                   	nop
  800870:	c9                   	leave  
  800871:	c3                   	ret    

00800872 <exit>:

void
exit(void)
{
  800872:	55                   	push   %ebp
  800873:	89 e5                	mov    %esp,%ebp
  800875:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800878:	e8 ff 17 00 00       	call   80207c <sys_exit_env>
}
  80087d:	90                   	nop
  80087e:	c9                   	leave  
  80087f:	c3                   	ret    

00800880 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800880:	55                   	push   %ebp
  800881:	89 e5                	mov    %esp,%ebp
  800883:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800886:	8d 45 10             	lea    0x10(%ebp),%eax
  800889:	83 c0 04             	add    $0x4,%eax
  80088c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80088f:	a1 28 41 80 00       	mov    0x804128,%eax
  800894:	85 c0                	test   %eax,%eax
  800896:	74 16                	je     8008ae <_panic+0x2e>
		cprintf("%s: ", argv0);
  800898:	a1 28 41 80 00       	mov    0x804128,%eax
  80089d:	83 ec 08             	sub    $0x8,%esp
  8008a0:	50                   	push   %eax
  8008a1:	68 a4 30 80 00       	push   $0x8030a4
  8008a6:	e8 a3 02 00 00       	call   800b4e <cprintf>
  8008ab:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008ae:	a1 04 40 80 00       	mov    0x804004,%eax
  8008b3:	83 ec 0c             	sub    $0xc,%esp
  8008b6:	ff 75 0c             	pushl  0xc(%ebp)
  8008b9:	ff 75 08             	pushl  0x8(%ebp)
  8008bc:	50                   	push   %eax
  8008bd:	68 ac 30 80 00       	push   $0x8030ac
  8008c2:	6a 74                	push   $0x74
  8008c4:	e8 b2 02 00 00       	call   800b7b <cprintf_colored>
  8008c9:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8008cf:	83 ec 08             	sub    $0x8,%esp
  8008d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8008d5:	50                   	push   %eax
  8008d6:	e8 04 02 00 00       	call   800adf <vcprintf>
  8008db:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008de:	83 ec 08             	sub    $0x8,%esp
  8008e1:	6a 00                	push   $0x0
  8008e3:	68 d4 30 80 00       	push   $0x8030d4
  8008e8:	e8 f2 01 00 00       	call   800adf <vcprintf>
  8008ed:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008f0:	e8 7d ff ff ff       	call   800872 <exit>

	// should not return here
	while (1) ;
  8008f5:	eb fe                	jmp    8008f5 <_panic+0x75>

008008f7 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008f7:	55                   	push   %ebp
  8008f8:	89 e5                	mov    %esp,%ebp
  8008fa:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008fd:	a1 24 40 80 00       	mov    0x804024,%eax
  800902:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800908:	8b 45 0c             	mov    0xc(%ebp),%eax
  80090b:	39 c2                	cmp    %eax,%edx
  80090d:	74 14                	je     800923 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80090f:	83 ec 04             	sub    $0x4,%esp
  800912:	68 d8 30 80 00       	push   $0x8030d8
  800917:	6a 26                	push   $0x26
  800919:	68 24 31 80 00       	push   $0x803124
  80091e:	e8 5d ff ff ff       	call   800880 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800923:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80092a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800931:	e9 c5 00 00 00       	jmp    8009fb <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800936:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800939:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	01 d0                	add    %edx,%eax
  800945:	8b 00                	mov    (%eax),%eax
  800947:	85 c0                	test   %eax,%eax
  800949:	75 08                	jne    800953 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80094b:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80094e:	e9 a5 00 00 00       	jmp    8009f8 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800953:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80095a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800961:	eb 69                	jmp    8009cc <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800963:	a1 24 40 80 00       	mov    0x804024,%eax
  800968:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80096e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800971:	89 d0                	mov    %edx,%eax
  800973:	01 c0                	add    %eax,%eax
  800975:	01 d0                	add    %edx,%eax
  800977:	c1 e0 03             	shl    $0x3,%eax
  80097a:	01 c8                	add    %ecx,%eax
  80097c:	8a 40 04             	mov    0x4(%eax),%al
  80097f:	84 c0                	test   %al,%al
  800981:	75 46                	jne    8009c9 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800983:	a1 24 40 80 00       	mov    0x804024,%eax
  800988:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80098e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800991:	89 d0                	mov    %edx,%eax
  800993:	01 c0                	add    %eax,%eax
  800995:	01 d0                	add    %edx,%eax
  800997:	c1 e0 03             	shl    $0x3,%eax
  80099a:	01 c8                	add    %ecx,%eax
  80099c:	8b 00                	mov    (%eax),%eax
  80099e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8009a1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8009a4:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8009a9:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8009ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009ae:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	01 c8                	add    %ecx,%eax
  8009ba:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009bc:	39 c2                	cmp    %eax,%edx
  8009be:	75 09                	jne    8009c9 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009c0:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009c7:	eb 15                	jmp    8009de <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009c9:	ff 45 e8             	incl   -0x18(%ebp)
  8009cc:	a1 24 40 80 00       	mov    0x804024,%eax
  8009d1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009da:	39 c2                	cmp    %eax,%edx
  8009dc:	77 85                	ja     800963 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009de:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009e2:	75 14                	jne    8009f8 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009e4:	83 ec 04             	sub    $0x4,%esp
  8009e7:	68 30 31 80 00       	push   $0x803130
  8009ec:	6a 3a                	push   $0x3a
  8009ee:	68 24 31 80 00       	push   $0x803124
  8009f3:	e8 88 fe ff ff       	call   800880 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009f8:	ff 45 f0             	incl   -0x10(%ebp)
  8009fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009fe:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a01:	0f 8c 2f ff ff ff    	jl     800936 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800a07:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a0e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a15:	eb 26                	jmp    800a3d <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a17:	a1 24 40 80 00       	mov    0x804024,%eax
  800a1c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a22:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a25:	89 d0                	mov    %edx,%eax
  800a27:	01 c0                	add    %eax,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	c1 e0 03             	shl    $0x3,%eax
  800a2e:	01 c8                	add    %ecx,%eax
  800a30:	8a 40 04             	mov    0x4(%eax),%al
  800a33:	3c 01                	cmp    $0x1,%al
  800a35:	75 03                	jne    800a3a <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a37:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a3a:	ff 45 e0             	incl   -0x20(%ebp)
  800a3d:	a1 24 40 80 00       	mov    0x804024,%eax
  800a42:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a48:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a4b:	39 c2                	cmp    %eax,%edx
  800a4d:	77 c8                	ja     800a17 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a52:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a55:	74 14                	je     800a6b <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a57:	83 ec 04             	sub    $0x4,%esp
  800a5a:	68 84 31 80 00       	push   $0x803184
  800a5f:	6a 44                	push   $0x44
  800a61:	68 24 31 80 00       	push   $0x803124
  800a66:	e8 15 fe ff ff       	call   800880 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a6b:	90                   	nop
  800a6c:	c9                   	leave  
  800a6d:	c3                   	ret    

00800a6e <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a6e:	55                   	push   %ebp
  800a6f:	89 e5                	mov    %esp,%ebp
  800a71:	53                   	push   %ebx
  800a72:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a78:	8b 00                	mov    (%eax),%eax
  800a7a:	8d 48 01             	lea    0x1(%eax),%ecx
  800a7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a80:	89 0a                	mov    %ecx,(%edx)
  800a82:	8b 55 08             	mov    0x8(%ebp),%edx
  800a85:	88 d1                	mov    %dl,%cl
  800a87:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a8a:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a91:	8b 00                	mov    (%eax),%eax
  800a93:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a98:	75 30                	jne    800aca <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a9a:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800aa0:	a0 40 40 80 00       	mov    0x804040,%al
  800aa5:	0f b6 c0             	movzbl %al,%eax
  800aa8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800aab:	8b 09                	mov    (%ecx),%ecx
  800aad:	89 cb                	mov    %ecx,%ebx
  800aaf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ab2:	83 c1 08             	add    $0x8,%ecx
  800ab5:	52                   	push   %edx
  800ab6:	50                   	push   %eax
  800ab7:	53                   	push   %ebx
  800ab8:	51                   	push   %ecx
  800ab9:	e8 d0 12 00 00       	call   801d8e <sys_cputs>
  800abe:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ac1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800aca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800acd:	8b 40 04             	mov    0x4(%eax),%eax
  800ad0:	8d 50 01             	lea    0x1(%eax),%edx
  800ad3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad6:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ad9:	90                   	nop
  800ada:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800add:	c9                   	leave  
  800ade:	c3                   	ret    

00800adf <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800adf:	55                   	push   %ebp
  800ae0:	89 e5                	mov    %esp,%ebp
  800ae2:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800ae8:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800aef:	00 00 00 
	b.cnt = 0;
  800af2:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800af9:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800afc:	ff 75 0c             	pushl  0xc(%ebp)
  800aff:	ff 75 08             	pushl  0x8(%ebp)
  800b02:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b08:	50                   	push   %eax
  800b09:	68 6e 0a 80 00       	push   $0x800a6e
  800b0e:	e8 5a 02 00 00       	call   800d6d <vprintfmt>
  800b13:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b16:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800b1c:	a0 40 40 80 00       	mov    0x804040,%al
  800b21:	0f b6 c0             	movzbl %al,%eax
  800b24:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b2a:	52                   	push   %edx
  800b2b:	50                   	push   %eax
  800b2c:	51                   	push   %ecx
  800b2d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b33:	83 c0 08             	add    $0x8,%eax
  800b36:	50                   	push   %eax
  800b37:	e8 52 12 00 00       	call   801d8e <sys_cputs>
  800b3c:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b3f:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b46:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b4c:	c9                   	leave  
  800b4d:	c3                   	ret    

00800b4e <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b4e:	55                   	push   %ebp
  800b4f:	89 e5                	mov    %esp,%ebp
  800b51:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b54:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b5b:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b5e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b61:	8b 45 08             	mov    0x8(%ebp),%eax
  800b64:	83 ec 08             	sub    $0x8,%esp
  800b67:	ff 75 f4             	pushl  -0xc(%ebp)
  800b6a:	50                   	push   %eax
  800b6b:	e8 6f ff ff ff       	call   800adf <vcprintf>
  800b70:	83 c4 10             	add    $0x10,%esp
  800b73:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b76:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b79:	c9                   	leave  
  800b7a:	c3                   	ret    

00800b7b <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b7b:	55                   	push   %ebp
  800b7c:	89 e5                	mov    %esp,%ebp
  800b7e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b81:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b88:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8b:	c1 e0 08             	shl    $0x8,%eax
  800b8e:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800b93:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b96:	83 c0 04             	add    $0x4,%eax
  800b99:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b9f:	83 ec 08             	sub    $0x8,%esp
  800ba2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ba5:	50                   	push   %eax
  800ba6:	e8 34 ff ff ff       	call   800adf <vcprintf>
  800bab:	83 c4 10             	add    $0x10,%esp
  800bae:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800bb1:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800bb8:	07 00 00 

	return cnt;
  800bbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bbe:	c9                   	leave  
  800bbf:	c3                   	ret    

00800bc0 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bc0:	55                   	push   %ebp
  800bc1:	89 e5                	mov    %esp,%ebp
  800bc3:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bc6:	e8 07 12 00 00       	call   801dd2 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bcb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bce:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd4:	83 ec 08             	sub    $0x8,%esp
  800bd7:	ff 75 f4             	pushl  -0xc(%ebp)
  800bda:	50                   	push   %eax
  800bdb:	e8 ff fe ff ff       	call   800adf <vcprintf>
  800be0:	83 c4 10             	add    $0x10,%esp
  800be3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800be6:	e8 01 12 00 00       	call   801dec <sys_unlock_cons>
	return cnt;
  800beb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bee:	c9                   	leave  
  800bef:	c3                   	ret    

00800bf0 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bf0:	55                   	push   %ebp
  800bf1:	89 e5                	mov    %esp,%ebp
  800bf3:	53                   	push   %ebx
  800bf4:	83 ec 14             	sub    $0x14,%esp
  800bf7:	8b 45 10             	mov    0x10(%ebp),%eax
  800bfa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bfd:	8b 45 14             	mov    0x14(%ebp),%eax
  800c00:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800c03:	8b 45 18             	mov    0x18(%ebp),%eax
  800c06:	ba 00 00 00 00       	mov    $0x0,%edx
  800c0b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c0e:	77 55                	ja     800c65 <printnum+0x75>
  800c10:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c13:	72 05                	jb     800c1a <printnum+0x2a>
  800c15:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c18:	77 4b                	ja     800c65 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c1a:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c1d:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c20:	8b 45 18             	mov    0x18(%ebp),%eax
  800c23:	ba 00 00 00 00       	mov    $0x0,%edx
  800c28:	52                   	push   %edx
  800c29:	50                   	push   %eax
  800c2a:	ff 75 f4             	pushl  -0xc(%ebp)
  800c2d:	ff 75 f0             	pushl  -0x10(%ebp)
  800c30:	e8 cf 1d 00 00       	call   802a04 <__udivdi3>
  800c35:	83 c4 10             	add    $0x10,%esp
  800c38:	83 ec 04             	sub    $0x4,%esp
  800c3b:	ff 75 20             	pushl  0x20(%ebp)
  800c3e:	53                   	push   %ebx
  800c3f:	ff 75 18             	pushl  0x18(%ebp)
  800c42:	52                   	push   %edx
  800c43:	50                   	push   %eax
  800c44:	ff 75 0c             	pushl  0xc(%ebp)
  800c47:	ff 75 08             	pushl  0x8(%ebp)
  800c4a:	e8 a1 ff ff ff       	call   800bf0 <printnum>
  800c4f:	83 c4 20             	add    $0x20,%esp
  800c52:	eb 1a                	jmp    800c6e <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c54:	83 ec 08             	sub    $0x8,%esp
  800c57:	ff 75 0c             	pushl  0xc(%ebp)
  800c5a:	ff 75 20             	pushl  0x20(%ebp)
  800c5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c60:	ff d0                	call   *%eax
  800c62:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c65:	ff 4d 1c             	decl   0x1c(%ebp)
  800c68:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c6c:	7f e6                	jg     800c54 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c6e:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c71:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c79:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7c:	53                   	push   %ebx
  800c7d:	51                   	push   %ecx
  800c7e:	52                   	push   %edx
  800c7f:	50                   	push   %eax
  800c80:	e8 8f 1e 00 00       	call   802b14 <__umoddi3>
  800c85:	83 c4 10             	add    $0x10,%esp
  800c88:	05 f4 33 80 00       	add    $0x8033f4,%eax
  800c8d:	8a 00                	mov    (%eax),%al
  800c8f:	0f be c0             	movsbl %al,%eax
  800c92:	83 ec 08             	sub    $0x8,%esp
  800c95:	ff 75 0c             	pushl  0xc(%ebp)
  800c98:	50                   	push   %eax
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	ff d0                	call   *%eax
  800c9e:	83 c4 10             	add    $0x10,%esp
}
  800ca1:	90                   	nop
  800ca2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ca5:	c9                   	leave  
  800ca6:	c3                   	ret    

00800ca7 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ca7:	55                   	push   %ebp
  800ca8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800caa:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cae:	7e 1c                	jle    800ccc <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb3:	8b 00                	mov    (%eax),%eax
  800cb5:	8d 50 08             	lea    0x8(%eax),%edx
  800cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbb:	89 10                	mov    %edx,(%eax)
  800cbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc0:	8b 00                	mov    (%eax),%eax
  800cc2:	83 e8 08             	sub    $0x8,%eax
  800cc5:	8b 50 04             	mov    0x4(%eax),%edx
  800cc8:	8b 00                	mov    (%eax),%eax
  800cca:	eb 40                	jmp    800d0c <getuint+0x65>
	else if (lflag)
  800ccc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cd0:	74 1e                	je     800cf0 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd5:	8b 00                	mov    (%eax),%eax
  800cd7:	8d 50 04             	lea    0x4(%eax),%edx
  800cda:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdd:	89 10                	mov    %edx,(%eax)
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	8b 00                	mov    (%eax),%eax
  800ce4:	83 e8 04             	sub    $0x4,%eax
  800ce7:	8b 00                	mov    (%eax),%eax
  800ce9:	ba 00 00 00 00       	mov    $0x0,%edx
  800cee:	eb 1c                	jmp    800d0c <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf3:	8b 00                	mov    (%eax),%eax
  800cf5:	8d 50 04             	lea    0x4(%eax),%edx
  800cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfb:	89 10                	mov    %edx,(%eax)
  800cfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800d00:	8b 00                	mov    (%eax),%eax
  800d02:	83 e8 04             	sub    $0x4,%eax
  800d05:	8b 00                	mov    (%eax),%eax
  800d07:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d0c:	5d                   	pop    %ebp
  800d0d:	c3                   	ret    

00800d0e <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d0e:	55                   	push   %ebp
  800d0f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d11:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d15:	7e 1c                	jle    800d33 <getint+0x25>
		return va_arg(*ap, long long);
  800d17:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1a:	8b 00                	mov    (%eax),%eax
  800d1c:	8d 50 08             	lea    0x8(%eax),%edx
  800d1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d22:	89 10                	mov    %edx,(%eax)
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	8b 00                	mov    (%eax),%eax
  800d29:	83 e8 08             	sub    $0x8,%eax
  800d2c:	8b 50 04             	mov    0x4(%eax),%edx
  800d2f:	8b 00                	mov    (%eax),%eax
  800d31:	eb 38                	jmp    800d6b <getint+0x5d>
	else if (lflag)
  800d33:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d37:	74 1a                	je     800d53 <getint+0x45>
		return va_arg(*ap, long);
  800d39:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3c:	8b 00                	mov    (%eax),%eax
  800d3e:	8d 50 04             	lea    0x4(%eax),%edx
  800d41:	8b 45 08             	mov    0x8(%ebp),%eax
  800d44:	89 10                	mov    %edx,(%eax)
  800d46:	8b 45 08             	mov    0x8(%ebp),%eax
  800d49:	8b 00                	mov    (%eax),%eax
  800d4b:	83 e8 04             	sub    $0x4,%eax
  800d4e:	8b 00                	mov    (%eax),%eax
  800d50:	99                   	cltd   
  800d51:	eb 18                	jmp    800d6b <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d53:	8b 45 08             	mov    0x8(%ebp),%eax
  800d56:	8b 00                	mov    (%eax),%eax
  800d58:	8d 50 04             	lea    0x4(%eax),%edx
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	89 10                	mov    %edx,(%eax)
  800d60:	8b 45 08             	mov    0x8(%ebp),%eax
  800d63:	8b 00                	mov    (%eax),%eax
  800d65:	83 e8 04             	sub    $0x4,%eax
  800d68:	8b 00                	mov    (%eax),%eax
  800d6a:	99                   	cltd   
}
  800d6b:	5d                   	pop    %ebp
  800d6c:	c3                   	ret    

00800d6d <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d6d:	55                   	push   %ebp
  800d6e:	89 e5                	mov    %esp,%ebp
  800d70:	56                   	push   %esi
  800d71:	53                   	push   %ebx
  800d72:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d75:	eb 17                	jmp    800d8e <vprintfmt+0x21>
			if (ch == '\0')
  800d77:	85 db                	test   %ebx,%ebx
  800d79:	0f 84 c1 03 00 00    	je     801140 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d7f:	83 ec 08             	sub    $0x8,%esp
  800d82:	ff 75 0c             	pushl  0xc(%ebp)
  800d85:	53                   	push   %ebx
  800d86:	8b 45 08             	mov    0x8(%ebp),%eax
  800d89:	ff d0                	call   *%eax
  800d8b:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d8e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d91:	8d 50 01             	lea    0x1(%eax),%edx
  800d94:	89 55 10             	mov    %edx,0x10(%ebp)
  800d97:	8a 00                	mov    (%eax),%al
  800d99:	0f b6 d8             	movzbl %al,%ebx
  800d9c:	83 fb 25             	cmp    $0x25,%ebx
  800d9f:	75 d6                	jne    800d77 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800da1:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800da5:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800dac:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800db3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dba:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800dc1:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc4:	8d 50 01             	lea    0x1(%eax),%edx
  800dc7:	89 55 10             	mov    %edx,0x10(%ebp)
  800dca:	8a 00                	mov    (%eax),%al
  800dcc:	0f b6 d8             	movzbl %al,%ebx
  800dcf:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800dd2:	83 f8 5b             	cmp    $0x5b,%eax
  800dd5:	0f 87 3d 03 00 00    	ja     801118 <vprintfmt+0x3ab>
  800ddb:	8b 04 85 18 34 80 00 	mov    0x803418(,%eax,4),%eax
  800de2:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800de4:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800de8:	eb d7                	jmp    800dc1 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dea:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dee:	eb d1                	jmp    800dc1 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800df0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800df7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dfa:	89 d0                	mov    %edx,%eax
  800dfc:	c1 e0 02             	shl    $0x2,%eax
  800dff:	01 d0                	add    %edx,%eax
  800e01:	01 c0                	add    %eax,%eax
  800e03:	01 d8                	add    %ebx,%eax
  800e05:	83 e8 30             	sub    $0x30,%eax
  800e08:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e0b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e0e:	8a 00                	mov    (%eax),%al
  800e10:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e13:	83 fb 2f             	cmp    $0x2f,%ebx
  800e16:	7e 3e                	jle    800e56 <vprintfmt+0xe9>
  800e18:	83 fb 39             	cmp    $0x39,%ebx
  800e1b:	7f 39                	jg     800e56 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e1d:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e20:	eb d5                	jmp    800df7 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e22:	8b 45 14             	mov    0x14(%ebp),%eax
  800e25:	83 c0 04             	add    $0x4,%eax
  800e28:	89 45 14             	mov    %eax,0x14(%ebp)
  800e2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800e2e:	83 e8 04             	sub    $0x4,%eax
  800e31:	8b 00                	mov    (%eax),%eax
  800e33:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e36:	eb 1f                	jmp    800e57 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e38:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e3c:	79 83                	jns    800dc1 <vprintfmt+0x54>
				width = 0;
  800e3e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e45:	e9 77 ff ff ff       	jmp    800dc1 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e4a:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e51:	e9 6b ff ff ff       	jmp    800dc1 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e56:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e57:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e5b:	0f 89 60 ff ff ff    	jns    800dc1 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e61:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e64:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e67:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e6e:	e9 4e ff ff ff       	jmp    800dc1 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e73:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e76:	e9 46 ff ff ff       	jmp    800dc1 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e7b:	8b 45 14             	mov    0x14(%ebp),%eax
  800e7e:	83 c0 04             	add    $0x4,%eax
  800e81:	89 45 14             	mov    %eax,0x14(%ebp)
  800e84:	8b 45 14             	mov    0x14(%ebp),%eax
  800e87:	83 e8 04             	sub    $0x4,%eax
  800e8a:	8b 00                	mov    (%eax),%eax
  800e8c:	83 ec 08             	sub    $0x8,%esp
  800e8f:	ff 75 0c             	pushl  0xc(%ebp)
  800e92:	50                   	push   %eax
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	ff d0                	call   *%eax
  800e98:	83 c4 10             	add    $0x10,%esp
			break;
  800e9b:	e9 9b 02 00 00       	jmp    80113b <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ea0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ea3:	83 c0 04             	add    $0x4,%eax
  800ea6:	89 45 14             	mov    %eax,0x14(%ebp)
  800ea9:	8b 45 14             	mov    0x14(%ebp),%eax
  800eac:	83 e8 04             	sub    $0x4,%eax
  800eaf:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800eb1:	85 db                	test   %ebx,%ebx
  800eb3:	79 02                	jns    800eb7 <vprintfmt+0x14a>
				err = -err;
  800eb5:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800eb7:	83 fb 64             	cmp    $0x64,%ebx
  800eba:	7f 0b                	jg     800ec7 <vprintfmt+0x15a>
  800ebc:	8b 34 9d 60 32 80 00 	mov    0x803260(,%ebx,4),%esi
  800ec3:	85 f6                	test   %esi,%esi
  800ec5:	75 19                	jne    800ee0 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ec7:	53                   	push   %ebx
  800ec8:	68 05 34 80 00       	push   $0x803405
  800ecd:	ff 75 0c             	pushl  0xc(%ebp)
  800ed0:	ff 75 08             	pushl  0x8(%ebp)
  800ed3:	e8 70 02 00 00       	call   801148 <printfmt>
  800ed8:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800edb:	e9 5b 02 00 00       	jmp    80113b <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ee0:	56                   	push   %esi
  800ee1:	68 0e 34 80 00       	push   $0x80340e
  800ee6:	ff 75 0c             	pushl  0xc(%ebp)
  800ee9:	ff 75 08             	pushl  0x8(%ebp)
  800eec:	e8 57 02 00 00       	call   801148 <printfmt>
  800ef1:	83 c4 10             	add    $0x10,%esp
			break;
  800ef4:	e9 42 02 00 00       	jmp    80113b <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ef9:	8b 45 14             	mov    0x14(%ebp),%eax
  800efc:	83 c0 04             	add    $0x4,%eax
  800eff:	89 45 14             	mov    %eax,0x14(%ebp)
  800f02:	8b 45 14             	mov    0x14(%ebp),%eax
  800f05:	83 e8 04             	sub    $0x4,%eax
  800f08:	8b 30                	mov    (%eax),%esi
  800f0a:	85 f6                	test   %esi,%esi
  800f0c:	75 05                	jne    800f13 <vprintfmt+0x1a6>
				p = "(null)";
  800f0e:	be 11 34 80 00       	mov    $0x803411,%esi
			if (width > 0 && padc != '-')
  800f13:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f17:	7e 6d                	jle    800f86 <vprintfmt+0x219>
  800f19:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f1d:	74 67                	je     800f86 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f1f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f22:	83 ec 08             	sub    $0x8,%esp
  800f25:	50                   	push   %eax
  800f26:	56                   	push   %esi
  800f27:	e8 26 05 00 00       	call   801452 <strnlen>
  800f2c:	83 c4 10             	add    $0x10,%esp
  800f2f:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f32:	eb 16                	jmp    800f4a <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f34:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f38:	83 ec 08             	sub    $0x8,%esp
  800f3b:	ff 75 0c             	pushl  0xc(%ebp)
  800f3e:	50                   	push   %eax
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	ff d0                	call   *%eax
  800f44:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f47:	ff 4d e4             	decl   -0x1c(%ebp)
  800f4a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f4e:	7f e4                	jg     800f34 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f50:	eb 34                	jmp    800f86 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f52:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f56:	74 1c                	je     800f74 <vprintfmt+0x207>
  800f58:	83 fb 1f             	cmp    $0x1f,%ebx
  800f5b:	7e 05                	jle    800f62 <vprintfmt+0x1f5>
  800f5d:	83 fb 7e             	cmp    $0x7e,%ebx
  800f60:	7e 12                	jle    800f74 <vprintfmt+0x207>
					putch('?', putdat);
  800f62:	83 ec 08             	sub    $0x8,%esp
  800f65:	ff 75 0c             	pushl  0xc(%ebp)
  800f68:	6a 3f                	push   $0x3f
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	ff d0                	call   *%eax
  800f6f:	83 c4 10             	add    $0x10,%esp
  800f72:	eb 0f                	jmp    800f83 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f74:	83 ec 08             	sub    $0x8,%esp
  800f77:	ff 75 0c             	pushl  0xc(%ebp)
  800f7a:	53                   	push   %ebx
  800f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7e:	ff d0                	call   *%eax
  800f80:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f83:	ff 4d e4             	decl   -0x1c(%ebp)
  800f86:	89 f0                	mov    %esi,%eax
  800f88:	8d 70 01             	lea    0x1(%eax),%esi
  800f8b:	8a 00                	mov    (%eax),%al
  800f8d:	0f be d8             	movsbl %al,%ebx
  800f90:	85 db                	test   %ebx,%ebx
  800f92:	74 24                	je     800fb8 <vprintfmt+0x24b>
  800f94:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f98:	78 b8                	js     800f52 <vprintfmt+0x1e5>
  800f9a:	ff 4d e0             	decl   -0x20(%ebp)
  800f9d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fa1:	79 af                	jns    800f52 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fa3:	eb 13                	jmp    800fb8 <vprintfmt+0x24b>
				putch(' ', putdat);
  800fa5:	83 ec 08             	sub    $0x8,%esp
  800fa8:	ff 75 0c             	pushl  0xc(%ebp)
  800fab:	6a 20                	push   $0x20
  800fad:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb0:	ff d0                	call   *%eax
  800fb2:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fb5:	ff 4d e4             	decl   -0x1c(%ebp)
  800fb8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fbc:	7f e7                	jg     800fa5 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fbe:	e9 78 01 00 00       	jmp    80113b <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fc3:	83 ec 08             	sub    $0x8,%esp
  800fc6:	ff 75 e8             	pushl  -0x18(%ebp)
  800fc9:	8d 45 14             	lea    0x14(%ebp),%eax
  800fcc:	50                   	push   %eax
  800fcd:	e8 3c fd ff ff       	call   800d0e <getint>
  800fd2:	83 c4 10             	add    $0x10,%esp
  800fd5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fd8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe1:	85 d2                	test   %edx,%edx
  800fe3:	79 23                	jns    801008 <vprintfmt+0x29b>
				putch('-', putdat);
  800fe5:	83 ec 08             	sub    $0x8,%esp
  800fe8:	ff 75 0c             	pushl  0xc(%ebp)
  800feb:	6a 2d                	push   $0x2d
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	ff d0                	call   *%eax
  800ff2:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ff5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ffb:	f7 d8                	neg    %eax
  800ffd:	83 d2 00             	adc    $0x0,%edx
  801000:	f7 da                	neg    %edx
  801002:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801005:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801008:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80100f:	e9 bc 00 00 00       	jmp    8010d0 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801014:	83 ec 08             	sub    $0x8,%esp
  801017:	ff 75 e8             	pushl  -0x18(%ebp)
  80101a:	8d 45 14             	lea    0x14(%ebp),%eax
  80101d:	50                   	push   %eax
  80101e:	e8 84 fc ff ff       	call   800ca7 <getuint>
  801023:	83 c4 10             	add    $0x10,%esp
  801026:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801029:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80102c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801033:	e9 98 00 00 00       	jmp    8010d0 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801038:	83 ec 08             	sub    $0x8,%esp
  80103b:	ff 75 0c             	pushl  0xc(%ebp)
  80103e:	6a 58                	push   $0x58
  801040:	8b 45 08             	mov    0x8(%ebp),%eax
  801043:	ff d0                	call   *%eax
  801045:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801048:	83 ec 08             	sub    $0x8,%esp
  80104b:	ff 75 0c             	pushl  0xc(%ebp)
  80104e:	6a 58                	push   $0x58
  801050:	8b 45 08             	mov    0x8(%ebp),%eax
  801053:	ff d0                	call   *%eax
  801055:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801058:	83 ec 08             	sub    $0x8,%esp
  80105b:	ff 75 0c             	pushl  0xc(%ebp)
  80105e:	6a 58                	push   $0x58
  801060:	8b 45 08             	mov    0x8(%ebp),%eax
  801063:	ff d0                	call   *%eax
  801065:	83 c4 10             	add    $0x10,%esp
			break;
  801068:	e9 ce 00 00 00       	jmp    80113b <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80106d:	83 ec 08             	sub    $0x8,%esp
  801070:	ff 75 0c             	pushl  0xc(%ebp)
  801073:	6a 30                	push   $0x30
  801075:	8b 45 08             	mov    0x8(%ebp),%eax
  801078:	ff d0                	call   *%eax
  80107a:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80107d:	83 ec 08             	sub    $0x8,%esp
  801080:	ff 75 0c             	pushl  0xc(%ebp)
  801083:	6a 78                	push   $0x78
  801085:	8b 45 08             	mov    0x8(%ebp),%eax
  801088:	ff d0                	call   *%eax
  80108a:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80108d:	8b 45 14             	mov    0x14(%ebp),%eax
  801090:	83 c0 04             	add    $0x4,%eax
  801093:	89 45 14             	mov    %eax,0x14(%ebp)
  801096:	8b 45 14             	mov    0x14(%ebp),%eax
  801099:	83 e8 04             	sub    $0x4,%eax
  80109c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80109e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010a1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8010a8:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010af:	eb 1f                	jmp    8010d0 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010b1:	83 ec 08             	sub    $0x8,%esp
  8010b4:	ff 75 e8             	pushl  -0x18(%ebp)
  8010b7:	8d 45 14             	lea    0x14(%ebp),%eax
  8010ba:	50                   	push   %eax
  8010bb:	e8 e7 fb ff ff       	call   800ca7 <getuint>
  8010c0:	83 c4 10             	add    $0x10,%esp
  8010c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010c6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010c9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010d0:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010d4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010d7:	83 ec 04             	sub    $0x4,%esp
  8010da:	52                   	push   %edx
  8010db:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010de:	50                   	push   %eax
  8010df:	ff 75 f4             	pushl  -0xc(%ebp)
  8010e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8010e5:	ff 75 0c             	pushl  0xc(%ebp)
  8010e8:	ff 75 08             	pushl  0x8(%ebp)
  8010eb:	e8 00 fb ff ff       	call   800bf0 <printnum>
  8010f0:	83 c4 20             	add    $0x20,%esp
			break;
  8010f3:	eb 46                	jmp    80113b <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010f5:	83 ec 08             	sub    $0x8,%esp
  8010f8:	ff 75 0c             	pushl  0xc(%ebp)
  8010fb:	53                   	push   %ebx
  8010fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ff:	ff d0                	call   *%eax
  801101:	83 c4 10             	add    $0x10,%esp
			break;
  801104:	eb 35                	jmp    80113b <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801106:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80110d:	eb 2c                	jmp    80113b <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80110f:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801116:	eb 23                	jmp    80113b <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801118:	83 ec 08             	sub    $0x8,%esp
  80111b:	ff 75 0c             	pushl  0xc(%ebp)
  80111e:	6a 25                	push   $0x25
  801120:	8b 45 08             	mov    0x8(%ebp),%eax
  801123:	ff d0                	call   *%eax
  801125:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801128:	ff 4d 10             	decl   0x10(%ebp)
  80112b:	eb 03                	jmp    801130 <vprintfmt+0x3c3>
  80112d:	ff 4d 10             	decl   0x10(%ebp)
  801130:	8b 45 10             	mov    0x10(%ebp),%eax
  801133:	48                   	dec    %eax
  801134:	8a 00                	mov    (%eax),%al
  801136:	3c 25                	cmp    $0x25,%al
  801138:	75 f3                	jne    80112d <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80113a:	90                   	nop
		}
	}
  80113b:	e9 35 fc ff ff       	jmp    800d75 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801140:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801141:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801144:	5b                   	pop    %ebx
  801145:	5e                   	pop    %esi
  801146:	5d                   	pop    %ebp
  801147:	c3                   	ret    

00801148 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801148:	55                   	push   %ebp
  801149:	89 e5                	mov    %esp,%ebp
  80114b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80114e:	8d 45 10             	lea    0x10(%ebp),%eax
  801151:	83 c0 04             	add    $0x4,%eax
  801154:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801157:	8b 45 10             	mov    0x10(%ebp),%eax
  80115a:	ff 75 f4             	pushl  -0xc(%ebp)
  80115d:	50                   	push   %eax
  80115e:	ff 75 0c             	pushl  0xc(%ebp)
  801161:	ff 75 08             	pushl  0x8(%ebp)
  801164:	e8 04 fc ff ff       	call   800d6d <vprintfmt>
  801169:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80116c:	90                   	nop
  80116d:	c9                   	leave  
  80116e:	c3                   	ret    

0080116f <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80116f:	55                   	push   %ebp
  801170:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801172:	8b 45 0c             	mov    0xc(%ebp),%eax
  801175:	8b 40 08             	mov    0x8(%eax),%eax
  801178:	8d 50 01             	lea    0x1(%eax),%edx
  80117b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117e:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801181:	8b 45 0c             	mov    0xc(%ebp),%eax
  801184:	8b 10                	mov    (%eax),%edx
  801186:	8b 45 0c             	mov    0xc(%ebp),%eax
  801189:	8b 40 04             	mov    0x4(%eax),%eax
  80118c:	39 c2                	cmp    %eax,%edx
  80118e:	73 12                	jae    8011a2 <sprintputch+0x33>
		*b->buf++ = ch;
  801190:	8b 45 0c             	mov    0xc(%ebp),%eax
  801193:	8b 00                	mov    (%eax),%eax
  801195:	8d 48 01             	lea    0x1(%eax),%ecx
  801198:	8b 55 0c             	mov    0xc(%ebp),%edx
  80119b:	89 0a                	mov    %ecx,(%edx)
  80119d:	8b 55 08             	mov    0x8(%ebp),%edx
  8011a0:	88 10                	mov    %dl,(%eax)
}
  8011a2:	90                   	nop
  8011a3:	5d                   	pop    %ebp
  8011a4:	c3                   	ret    

008011a5 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8011a5:	55                   	push   %ebp
  8011a6:	89 e5                	mov    %esp,%ebp
  8011a8:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8011ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	01 d0                	add    %edx,%eax
  8011bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011bf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011c6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011ca:	74 06                	je     8011d2 <vsnprintf+0x2d>
  8011cc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011d0:	7f 07                	jg     8011d9 <vsnprintf+0x34>
		return -E_INVAL;
  8011d2:	b8 03 00 00 00       	mov    $0x3,%eax
  8011d7:	eb 20                	jmp    8011f9 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011d9:	ff 75 14             	pushl  0x14(%ebp)
  8011dc:	ff 75 10             	pushl  0x10(%ebp)
  8011df:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011e2:	50                   	push   %eax
  8011e3:	68 6f 11 80 00       	push   $0x80116f
  8011e8:	e8 80 fb ff ff       	call   800d6d <vprintfmt>
  8011ed:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011f3:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011f9:	c9                   	leave  
  8011fa:	c3                   	ret    

008011fb <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011fb:	55                   	push   %ebp
  8011fc:	89 e5                	mov    %esp,%ebp
  8011fe:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801201:	8d 45 10             	lea    0x10(%ebp),%eax
  801204:	83 c0 04             	add    $0x4,%eax
  801207:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80120a:	8b 45 10             	mov    0x10(%ebp),%eax
  80120d:	ff 75 f4             	pushl  -0xc(%ebp)
  801210:	50                   	push   %eax
  801211:	ff 75 0c             	pushl  0xc(%ebp)
  801214:	ff 75 08             	pushl  0x8(%ebp)
  801217:	e8 89 ff ff ff       	call   8011a5 <vsnprintf>
  80121c:	83 c4 10             	add    $0x10,%esp
  80121f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801222:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801225:	c9                   	leave  
  801226:	c3                   	ret    

00801227 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801227:	55                   	push   %ebp
  801228:	89 e5                	mov    %esp,%ebp
  80122a:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80122d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801231:	74 13                	je     801246 <readline+0x1f>
		cprintf("%s", prompt);
  801233:	83 ec 08             	sub    $0x8,%esp
  801236:	ff 75 08             	pushl  0x8(%ebp)
  801239:	68 88 35 80 00       	push   $0x803588
  80123e:	e8 0b f9 ff ff       	call   800b4e <cprintf>
  801243:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801246:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80124d:	83 ec 0c             	sub    $0xc,%esp
  801250:	6a 00                	push   $0x0
  801252:	e8 a3 f3 ff ff       	call   8005fa <iscons>
  801257:	83 c4 10             	add    $0x10,%esp
  80125a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80125d:	e8 7f f3 ff ff       	call   8005e1 <getchar>
  801262:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801265:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801269:	79 22                	jns    80128d <readline+0x66>
			if (c != -E_EOF)
  80126b:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80126f:	0f 84 ad 00 00 00    	je     801322 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801275:	83 ec 08             	sub    $0x8,%esp
  801278:	ff 75 ec             	pushl  -0x14(%ebp)
  80127b:	68 8b 35 80 00       	push   $0x80358b
  801280:	e8 c9 f8 ff ff       	call   800b4e <cprintf>
  801285:	83 c4 10             	add    $0x10,%esp
			break;
  801288:	e9 95 00 00 00       	jmp    801322 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80128d:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801291:	7e 34                	jle    8012c7 <readline+0xa0>
  801293:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80129a:	7f 2b                	jg     8012c7 <readline+0xa0>
			if (echoing)
  80129c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012a0:	74 0e                	je     8012b0 <readline+0x89>
				cputchar(c);
  8012a2:	83 ec 0c             	sub    $0xc,%esp
  8012a5:	ff 75 ec             	pushl  -0x14(%ebp)
  8012a8:	e8 15 f3 ff ff       	call   8005c2 <cputchar>
  8012ad:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8012b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012b3:	8d 50 01             	lea    0x1(%eax),%edx
  8012b6:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8012b9:	89 c2                	mov    %eax,%edx
  8012bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012be:	01 d0                	add    %edx,%eax
  8012c0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012c3:	88 10                	mov    %dl,(%eax)
  8012c5:	eb 56                	jmp    80131d <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012c7:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012cb:	75 1f                	jne    8012ec <readline+0xc5>
  8012cd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012d1:	7e 19                	jle    8012ec <readline+0xc5>
			if (echoing)
  8012d3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012d7:	74 0e                	je     8012e7 <readline+0xc0>
				cputchar(c);
  8012d9:	83 ec 0c             	sub    $0xc,%esp
  8012dc:	ff 75 ec             	pushl  -0x14(%ebp)
  8012df:	e8 de f2 ff ff       	call   8005c2 <cputchar>
  8012e4:	83 c4 10             	add    $0x10,%esp

			i--;
  8012e7:	ff 4d f4             	decl   -0xc(%ebp)
  8012ea:	eb 31                	jmp    80131d <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012ec:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012f0:	74 0a                	je     8012fc <readline+0xd5>
  8012f2:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8012f6:	0f 85 61 ff ff ff    	jne    80125d <readline+0x36>
			if (echoing)
  8012fc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801300:	74 0e                	je     801310 <readline+0xe9>
				cputchar(c);
  801302:	83 ec 0c             	sub    $0xc,%esp
  801305:	ff 75 ec             	pushl  -0x14(%ebp)
  801308:	e8 b5 f2 ff ff       	call   8005c2 <cputchar>
  80130d:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801310:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801313:	8b 45 0c             	mov    0xc(%ebp),%eax
  801316:	01 d0                	add    %edx,%eax
  801318:	c6 00 00             	movb   $0x0,(%eax)
			break;
  80131b:	eb 06                	jmp    801323 <readline+0xfc>
		}
	}
  80131d:	e9 3b ff ff ff       	jmp    80125d <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801322:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801323:	90                   	nop
  801324:	c9                   	leave  
  801325:	c3                   	ret    

00801326 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801326:	55                   	push   %ebp
  801327:	89 e5                	mov    %esp,%ebp
  801329:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80132c:	e8 a1 0a 00 00       	call   801dd2 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801331:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801335:	74 13                	je     80134a <atomic_readline+0x24>
			cprintf("%s", prompt);
  801337:	83 ec 08             	sub    $0x8,%esp
  80133a:	ff 75 08             	pushl  0x8(%ebp)
  80133d:	68 88 35 80 00       	push   $0x803588
  801342:	e8 07 f8 ff ff       	call   800b4e <cprintf>
  801347:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80134a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801351:	83 ec 0c             	sub    $0xc,%esp
  801354:	6a 00                	push   $0x0
  801356:	e8 9f f2 ff ff       	call   8005fa <iscons>
  80135b:	83 c4 10             	add    $0x10,%esp
  80135e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801361:	e8 7b f2 ff ff       	call   8005e1 <getchar>
  801366:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801369:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80136d:	79 22                	jns    801391 <atomic_readline+0x6b>
				if (c != -E_EOF)
  80136f:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801373:	0f 84 ad 00 00 00    	je     801426 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801379:	83 ec 08             	sub    $0x8,%esp
  80137c:	ff 75 ec             	pushl  -0x14(%ebp)
  80137f:	68 8b 35 80 00       	push   $0x80358b
  801384:	e8 c5 f7 ff ff       	call   800b4e <cprintf>
  801389:	83 c4 10             	add    $0x10,%esp
				break;
  80138c:	e9 95 00 00 00       	jmp    801426 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801391:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801395:	7e 34                	jle    8013cb <atomic_readline+0xa5>
  801397:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80139e:	7f 2b                	jg     8013cb <atomic_readline+0xa5>
				if (echoing)
  8013a0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013a4:	74 0e                	je     8013b4 <atomic_readline+0x8e>
					cputchar(c);
  8013a6:	83 ec 0c             	sub    $0xc,%esp
  8013a9:	ff 75 ec             	pushl  -0x14(%ebp)
  8013ac:	e8 11 f2 ff ff       	call   8005c2 <cputchar>
  8013b1:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8013b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013b7:	8d 50 01             	lea    0x1(%eax),%edx
  8013ba:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013bd:	89 c2                	mov    %eax,%edx
  8013bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c2:	01 d0                	add    %edx,%eax
  8013c4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013c7:	88 10                	mov    %dl,(%eax)
  8013c9:	eb 56                	jmp    801421 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013cb:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013cf:	75 1f                	jne    8013f0 <atomic_readline+0xca>
  8013d1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013d5:	7e 19                	jle    8013f0 <atomic_readline+0xca>
				if (echoing)
  8013d7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013db:	74 0e                	je     8013eb <atomic_readline+0xc5>
					cputchar(c);
  8013dd:	83 ec 0c             	sub    $0xc,%esp
  8013e0:	ff 75 ec             	pushl  -0x14(%ebp)
  8013e3:	e8 da f1 ff ff       	call   8005c2 <cputchar>
  8013e8:	83 c4 10             	add    $0x10,%esp
				i--;
  8013eb:	ff 4d f4             	decl   -0xc(%ebp)
  8013ee:	eb 31                	jmp    801421 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013f0:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8013f4:	74 0a                	je     801400 <atomic_readline+0xda>
  8013f6:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8013fa:	0f 85 61 ff ff ff    	jne    801361 <atomic_readline+0x3b>
				if (echoing)
  801400:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801404:	74 0e                	je     801414 <atomic_readline+0xee>
					cputchar(c);
  801406:	83 ec 0c             	sub    $0xc,%esp
  801409:	ff 75 ec             	pushl  -0x14(%ebp)
  80140c:	e8 b1 f1 ff ff       	call   8005c2 <cputchar>
  801411:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801414:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801417:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141a:	01 d0                	add    %edx,%eax
  80141c:	c6 00 00             	movb   $0x0,(%eax)
				break;
  80141f:	eb 06                	jmp    801427 <atomic_readline+0x101>
			}
		}
  801421:	e9 3b ff ff ff       	jmp    801361 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801426:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801427:	e8 c0 09 00 00       	call   801dec <sys_unlock_cons>
}
  80142c:	90                   	nop
  80142d:	c9                   	leave  
  80142e:	c3                   	ret    

0080142f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80142f:	55                   	push   %ebp
  801430:	89 e5                	mov    %esp,%ebp
  801432:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801435:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80143c:	eb 06                	jmp    801444 <strlen+0x15>
		n++;
  80143e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801441:	ff 45 08             	incl   0x8(%ebp)
  801444:	8b 45 08             	mov    0x8(%ebp),%eax
  801447:	8a 00                	mov    (%eax),%al
  801449:	84 c0                	test   %al,%al
  80144b:	75 f1                	jne    80143e <strlen+0xf>
		n++;
	return n;
  80144d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801450:	c9                   	leave  
  801451:	c3                   	ret    

00801452 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801452:	55                   	push   %ebp
  801453:	89 e5                	mov    %esp,%ebp
  801455:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801458:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80145f:	eb 09                	jmp    80146a <strnlen+0x18>
		n++;
  801461:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801464:	ff 45 08             	incl   0x8(%ebp)
  801467:	ff 4d 0c             	decl   0xc(%ebp)
  80146a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80146e:	74 09                	je     801479 <strnlen+0x27>
  801470:	8b 45 08             	mov    0x8(%ebp),%eax
  801473:	8a 00                	mov    (%eax),%al
  801475:	84 c0                	test   %al,%al
  801477:	75 e8                	jne    801461 <strnlen+0xf>
		n++;
	return n;
  801479:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80147c:	c9                   	leave  
  80147d:	c3                   	ret    

0080147e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80147e:	55                   	push   %ebp
  80147f:	89 e5                	mov    %esp,%ebp
  801481:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801484:	8b 45 08             	mov    0x8(%ebp),%eax
  801487:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80148a:	90                   	nop
  80148b:	8b 45 08             	mov    0x8(%ebp),%eax
  80148e:	8d 50 01             	lea    0x1(%eax),%edx
  801491:	89 55 08             	mov    %edx,0x8(%ebp)
  801494:	8b 55 0c             	mov    0xc(%ebp),%edx
  801497:	8d 4a 01             	lea    0x1(%edx),%ecx
  80149a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80149d:	8a 12                	mov    (%edx),%dl
  80149f:	88 10                	mov    %dl,(%eax)
  8014a1:	8a 00                	mov    (%eax),%al
  8014a3:	84 c0                	test   %al,%al
  8014a5:	75 e4                	jne    80148b <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014aa:	c9                   	leave  
  8014ab:	c3                   	ret    

008014ac <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014ac:	55                   	push   %ebp
  8014ad:	89 e5                	mov    %esp,%ebp
  8014af:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014b8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014bf:	eb 1f                	jmp    8014e0 <strncpy+0x34>
		*dst++ = *src;
  8014c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c4:	8d 50 01             	lea    0x1(%eax),%edx
  8014c7:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014cd:	8a 12                	mov    (%edx),%dl
  8014cf:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d4:	8a 00                	mov    (%eax),%al
  8014d6:	84 c0                	test   %al,%al
  8014d8:	74 03                	je     8014dd <strncpy+0x31>
			src++;
  8014da:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014dd:	ff 45 fc             	incl   -0x4(%ebp)
  8014e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014e6:	72 d9                	jb     8014c1 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014eb:	c9                   	leave  
  8014ec:	c3                   	ret    

008014ed <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014ed:	55                   	push   %ebp
  8014ee:	89 e5                	mov    %esp,%ebp
  8014f0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8014f9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014fd:	74 30                	je     80152f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8014ff:	eb 16                	jmp    801517 <strlcpy+0x2a>
			*dst++ = *src++;
  801501:	8b 45 08             	mov    0x8(%ebp),%eax
  801504:	8d 50 01             	lea    0x1(%eax),%edx
  801507:	89 55 08             	mov    %edx,0x8(%ebp)
  80150a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80150d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801510:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801513:	8a 12                	mov    (%edx),%dl
  801515:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801517:	ff 4d 10             	decl   0x10(%ebp)
  80151a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80151e:	74 09                	je     801529 <strlcpy+0x3c>
  801520:	8b 45 0c             	mov    0xc(%ebp),%eax
  801523:	8a 00                	mov    (%eax),%al
  801525:	84 c0                	test   %al,%al
  801527:	75 d8                	jne    801501 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80152f:	8b 55 08             	mov    0x8(%ebp),%edx
  801532:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801535:	29 c2                	sub    %eax,%edx
  801537:	89 d0                	mov    %edx,%eax
}
  801539:	c9                   	leave  
  80153a:	c3                   	ret    

0080153b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80153b:	55                   	push   %ebp
  80153c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80153e:	eb 06                	jmp    801546 <strcmp+0xb>
		p++, q++;
  801540:	ff 45 08             	incl   0x8(%ebp)
  801543:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801546:	8b 45 08             	mov    0x8(%ebp),%eax
  801549:	8a 00                	mov    (%eax),%al
  80154b:	84 c0                	test   %al,%al
  80154d:	74 0e                	je     80155d <strcmp+0x22>
  80154f:	8b 45 08             	mov    0x8(%ebp),%eax
  801552:	8a 10                	mov    (%eax),%dl
  801554:	8b 45 0c             	mov    0xc(%ebp),%eax
  801557:	8a 00                	mov    (%eax),%al
  801559:	38 c2                	cmp    %al,%dl
  80155b:	74 e3                	je     801540 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80155d:	8b 45 08             	mov    0x8(%ebp),%eax
  801560:	8a 00                	mov    (%eax),%al
  801562:	0f b6 d0             	movzbl %al,%edx
  801565:	8b 45 0c             	mov    0xc(%ebp),%eax
  801568:	8a 00                	mov    (%eax),%al
  80156a:	0f b6 c0             	movzbl %al,%eax
  80156d:	29 c2                	sub    %eax,%edx
  80156f:	89 d0                	mov    %edx,%eax
}
  801571:	5d                   	pop    %ebp
  801572:	c3                   	ret    

00801573 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801573:	55                   	push   %ebp
  801574:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801576:	eb 09                	jmp    801581 <strncmp+0xe>
		n--, p++, q++;
  801578:	ff 4d 10             	decl   0x10(%ebp)
  80157b:	ff 45 08             	incl   0x8(%ebp)
  80157e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801581:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801585:	74 17                	je     80159e <strncmp+0x2b>
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	8a 00                	mov    (%eax),%al
  80158c:	84 c0                	test   %al,%al
  80158e:	74 0e                	je     80159e <strncmp+0x2b>
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
  801593:	8a 10                	mov    (%eax),%dl
  801595:	8b 45 0c             	mov    0xc(%ebp),%eax
  801598:	8a 00                	mov    (%eax),%al
  80159a:	38 c2                	cmp    %al,%dl
  80159c:	74 da                	je     801578 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80159e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015a2:	75 07                	jne    8015ab <strncmp+0x38>
		return 0;
  8015a4:	b8 00 00 00 00       	mov    $0x0,%eax
  8015a9:	eb 14                	jmp    8015bf <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ae:	8a 00                	mov    (%eax),%al
  8015b0:	0f b6 d0             	movzbl %al,%edx
  8015b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b6:	8a 00                	mov    (%eax),%al
  8015b8:	0f b6 c0             	movzbl %al,%eax
  8015bb:	29 c2                	sub    %eax,%edx
  8015bd:	89 d0                	mov    %edx,%eax
}
  8015bf:	5d                   	pop    %ebp
  8015c0:	c3                   	ret    

008015c1 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015c1:	55                   	push   %ebp
  8015c2:	89 e5                	mov    %esp,%ebp
  8015c4:	83 ec 04             	sub    $0x4,%esp
  8015c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015cd:	eb 12                	jmp    8015e1 <strchr+0x20>
		if (*s == c)
  8015cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d2:	8a 00                	mov    (%eax),%al
  8015d4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015d7:	75 05                	jne    8015de <strchr+0x1d>
			return (char *) s;
  8015d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dc:	eb 11                	jmp    8015ef <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015de:	ff 45 08             	incl   0x8(%ebp)
  8015e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e4:	8a 00                	mov    (%eax),%al
  8015e6:	84 c0                	test   %al,%al
  8015e8:	75 e5                	jne    8015cf <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015ea:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015ef:	c9                   	leave  
  8015f0:	c3                   	ret    

008015f1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015f1:	55                   	push   %ebp
  8015f2:	89 e5                	mov    %esp,%ebp
  8015f4:	83 ec 04             	sub    $0x4,%esp
  8015f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015fd:	eb 0d                	jmp    80160c <strfind+0x1b>
		if (*s == c)
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801602:	8a 00                	mov    (%eax),%al
  801604:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801607:	74 0e                	je     801617 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801609:	ff 45 08             	incl   0x8(%ebp)
  80160c:	8b 45 08             	mov    0x8(%ebp),%eax
  80160f:	8a 00                	mov    (%eax),%al
  801611:	84 c0                	test   %al,%al
  801613:	75 ea                	jne    8015ff <strfind+0xe>
  801615:	eb 01                	jmp    801618 <strfind+0x27>
		if (*s == c)
			break;
  801617:	90                   	nop
	return (char *) s;
  801618:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80161b:	c9                   	leave  
  80161c:	c3                   	ret    

0080161d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80161d:	55                   	push   %ebp
  80161e:	89 e5                	mov    %esp,%ebp
  801620:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801623:	8b 45 08             	mov    0x8(%ebp),%eax
  801626:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801629:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80162d:	76 63                	jbe    801692 <memset+0x75>
		uint64 data_block = c;
  80162f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801632:	99                   	cltd   
  801633:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801636:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801639:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80163c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80163f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801643:	c1 e0 08             	shl    $0x8,%eax
  801646:	09 45 f0             	or     %eax,-0x10(%ebp)
  801649:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80164c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80164f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801652:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801656:	c1 e0 10             	shl    $0x10,%eax
  801659:	09 45 f0             	or     %eax,-0x10(%ebp)
  80165c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80165f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801662:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801665:	89 c2                	mov    %eax,%edx
  801667:	b8 00 00 00 00       	mov    $0x0,%eax
  80166c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80166f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801672:	eb 18                	jmp    80168c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801674:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801677:	8d 41 08             	lea    0x8(%ecx),%eax
  80167a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80167d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801680:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801683:	89 01                	mov    %eax,(%ecx)
  801685:	89 51 04             	mov    %edx,0x4(%ecx)
  801688:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80168c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801690:	77 e2                	ja     801674 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801692:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801696:	74 23                	je     8016bb <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801698:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80169e:	eb 0e                	jmp    8016ae <memset+0x91>
			*p8++ = (uint8)c;
  8016a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016a3:	8d 50 01             	lea    0x1(%eax),%edx
  8016a6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ac:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b4:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b7:	85 c0                	test   %eax,%eax
  8016b9:	75 e5                	jne    8016a0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016bb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
  8016c3:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016d2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016d6:	76 24                	jbe    8016fc <memcpy+0x3c>
		while(n >= 8){
  8016d8:	eb 1c                	jmp    8016f6 <memcpy+0x36>
			*d64 = *s64;
  8016da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016dd:	8b 50 04             	mov    0x4(%eax),%edx
  8016e0:	8b 00                	mov    (%eax),%eax
  8016e2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016e5:	89 01                	mov    %eax,(%ecx)
  8016e7:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016ea:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016ee:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8016f2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8016f6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016fa:	77 de                	ja     8016da <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8016fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801700:	74 31                	je     801733 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801702:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801705:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801708:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80170b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80170e:	eb 16                	jmp    801726 <memcpy+0x66>
			*d8++ = *s8++;
  801710:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801713:	8d 50 01             	lea    0x1(%eax),%edx
  801716:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801719:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80171c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80171f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801722:	8a 12                	mov    (%edx),%dl
  801724:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801726:	8b 45 10             	mov    0x10(%ebp),%eax
  801729:	8d 50 ff             	lea    -0x1(%eax),%edx
  80172c:	89 55 10             	mov    %edx,0x10(%ebp)
  80172f:	85 c0                	test   %eax,%eax
  801731:	75 dd                	jne    801710 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801733:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801736:	c9                   	leave  
  801737:	c3                   	ret    

00801738 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801738:	55                   	push   %ebp
  801739:	89 e5                	mov    %esp,%ebp
  80173b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80173e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801741:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801744:	8b 45 08             	mov    0x8(%ebp),%eax
  801747:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80174a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80174d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801750:	73 50                	jae    8017a2 <memmove+0x6a>
  801752:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801755:	8b 45 10             	mov    0x10(%ebp),%eax
  801758:	01 d0                	add    %edx,%eax
  80175a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80175d:	76 43                	jbe    8017a2 <memmove+0x6a>
		s += n;
  80175f:	8b 45 10             	mov    0x10(%ebp),%eax
  801762:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801765:	8b 45 10             	mov    0x10(%ebp),%eax
  801768:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80176b:	eb 10                	jmp    80177d <memmove+0x45>
			*--d = *--s;
  80176d:	ff 4d f8             	decl   -0x8(%ebp)
  801770:	ff 4d fc             	decl   -0x4(%ebp)
  801773:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801776:	8a 10                	mov    (%eax),%dl
  801778:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80177b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80177d:	8b 45 10             	mov    0x10(%ebp),%eax
  801780:	8d 50 ff             	lea    -0x1(%eax),%edx
  801783:	89 55 10             	mov    %edx,0x10(%ebp)
  801786:	85 c0                	test   %eax,%eax
  801788:	75 e3                	jne    80176d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80178a:	eb 23                	jmp    8017af <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80178c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80178f:	8d 50 01             	lea    0x1(%eax),%edx
  801792:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801795:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801798:	8d 4a 01             	lea    0x1(%edx),%ecx
  80179b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80179e:	8a 12                	mov    (%edx),%dl
  8017a0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8017a5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017a8:	89 55 10             	mov    %edx,0x10(%ebp)
  8017ab:	85 c0                	test   %eax,%eax
  8017ad:	75 dd                	jne    80178c <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017af:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017b2:	c9                   	leave  
  8017b3:	c3                   	ret    

008017b4 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017b4:	55                   	push   %ebp
  8017b5:	89 e5                	mov    %esp,%ebp
  8017b7:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c3:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017c6:	eb 2a                	jmp    8017f2 <memcmp+0x3e>
		if (*s1 != *s2)
  8017c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017cb:	8a 10                	mov    (%eax),%dl
  8017cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017d0:	8a 00                	mov    (%eax),%al
  8017d2:	38 c2                	cmp    %al,%dl
  8017d4:	74 16                	je     8017ec <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017d9:	8a 00                	mov    (%eax),%al
  8017db:	0f b6 d0             	movzbl %al,%edx
  8017de:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017e1:	8a 00                	mov    (%eax),%al
  8017e3:	0f b6 c0             	movzbl %al,%eax
  8017e6:	29 c2                	sub    %eax,%edx
  8017e8:	89 d0                	mov    %edx,%eax
  8017ea:	eb 18                	jmp    801804 <memcmp+0x50>
		s1++, s2++;
  8017ec:	ff 45 fc             	incl   -0x4(%ebp)
  8017ef:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8017f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8017f5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017f8:	89 55 10             	mov    %edx,0x10(%ebp)
  8017fb:	85 c0                	test   %eax,%eax
  8017fd:	75 c9                	jne    8017c8 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8017ff:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801804:	c9                   	leave  
  801805:	c3                   	ret    

00801806 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801806:	55                   	push   %ebp
  801807:	89 e5                	mov    %esp,%ebp
  801809:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80180c:	8b 55 08             	mov    0x8(%ebp),%edx
  80180f:	8b 45 10             	mov    0x10(%ebp),%eax
  801812:	01 d0                	add    %edx,%eax
  801814:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801817:	eb 15                	jmp    80182e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801819:	8b 45 08             	mov    0x8(%ebp),%eax
  80181c:	8a 00                	mov    (%eax),%al
  80181e:	0f b6 d0             	movzbl %al,%edx
  801821:	8b 45 0c             	mov    0xc(%ebp),%eax
  801824:	0f b6 c0             	movzbl %al,%eax
  801827:	39 c2                	cmp    %eax,%edx
  801829:	74 0d                	je     801838 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80182b:	ff 45 08             	incl   0x8(%ebp)
  80182e:	8b 45 08             	mov    0x8(%ebp),%eax
  801831:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801834:	72 e3                	jb     801819 <memfind+0x13>
  801836:	eb 01                	jmp    801839 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801838:	90                   	nop
	return (void *) s;
  801839:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80183c:	c9                   	leave  
  80183d:	c3                   	ret    

0080183e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80183e:	55                   	push   %ebp
  80183f:	89 e5                	mov    %esp,%ebp
  801841:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801844:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80184b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801852:	eb 03                	jmp    801857 <strtol+0x19>
		s++;
  801854:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801857:	8b 45 08             	mov    0x8(%ebp),%eax
  80185a:	8a 00                	mov    (%eax),%al
  80185c:	3c 20                	cmp    $0x20,%al
  80185e:	74 f4                	je     801854 <strtol+0x16>
  801860:	8b 45 08             	mov    0x8(%ebp),%eax
  801863:	8a 00                	mov    (%eax),%al
  801865:	3c 09                	cmp    $0x9,%al
  801867:	74 eb                	je     801854 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801869:	8b 45 08             	mov    0x8(%ebp),%eax
  80186c:	8a 00                	mov    (%eax),%al
  80186e:	3c 2b                	cmp    $0x2b,%al
  801870:	75 05                	jne    801877 <strtol+0x39>
		s++;
  801872:	ff 45 08             	incl   0x8(%ebp)
  801875:	eb 13                	jmp    80188a <strtol+0x4c>
	else if (*s == '-')
  801877:	8b 45 08             	mov    0x8(%ebp),%eax
  80187a:	8a 00                	mov    (%eax),%al
  80187c:	3c 2d                	cmp    $0x2d,%al
  80187e:	75 0a                	jne    80188a <strtol+0x4c>
		s++, neg = 1;
  801880:	ff 45 08             	incl   0x8(%ebp)
  801883:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80188a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80188e:	74 06                	je     801896 <strtol+0x58>
  801890:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801894:	75 20                	jne    8018b6 <strtol+0x78>
  801896:	8b 45 08             	mov    0x8(%ebp),%eax
  801899:	8a 00                	mov    (%eax),%al
  80189b:	3c 30                	cmp    $0x30,%al
  80189d:	75 17                	jne    8018b6 <strtol+0x78>
  80189f:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a2:	40                   	inc    %eax
  8018a3:	8a 00                	mov    (%eax),%al
  8018a5:	3c 78                	cmp    $0x78,%al
  8018a7:	75 0d                	jne    8018b6 <strtol+0x78>
		s += 2, base = 16;
  8018a9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018ad:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018b4:	eb 28                	jmp    8018de <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018b6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018ba:	75 15                	jne    8018d1 <strtol+0x93>
  8018bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bf:	8a 00                	mov    (%eax),%al
  8018c1:	3c 30                	cmp    $0x30,%al
  8018c3:	75 0c                	jne    8018d1 <strtol+0x93>
		s++, base = 8;
  8018c5:	ff 45 08             	incl   0x8(%ebp)
  8018c8:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018cf:	eb 0d                	jmp    8018de <strtol+0xa0>
	else if (base == 0)
  8018d1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018d5:	75 07                	jne    8018de <strtol+0xa0>
		base = 10;
  8018d7:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018de:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e1:	8a 00                	mov    (%eax),%al
  8018e3:	3c 2f                	cmp    $0x2f,%al
  8018e5:	7e 19                	jle    801900 <strtol+0xc2>
  8018e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ea:	8a 00                	mov    (%eax),%al
  8018ec:	3c 39                	cmp    $0x39,%al
  8018ee:	7f 10                	jg     801900 <strtol+0xc2>
			dig = *s - '0';
  8018f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f3:	8a 00                	mov    (%eax),%al
  8018f5:	0f be c0             	movsbl %al,%eax
  8018f8:	83 e8 30             	sub    $0x30,%eax
  8018fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018fe:	eb 42                	jmp    801942 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801900:	8b 45 08             	mov    0x8(%ebp),%eax
  801903:	8a 00                	mov    (%eax),%al
  801905:	3c 60                	cmp    $0x60,%al
  801907:	7e 19                	jle    801922 <strtol+0xe4>
  801909:	8b 45 08             	mov    0x8(%ebp),%eax
  80190c:	8a 00                	mov    (%eax),%al
  80190e:	3c 7a                	cmp    $0x7a,%al
  801910:	7f 10                	jg     801922 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801912:	8b 45 08             	mov    0x8(%ebp),%eax
  801915:	8a 00                	mov    (%eax),%al
  801917:	0f be c0             	movsbl %al,%eax
  80191a:	83 e8 57             	sub    $0x57,%eax
  80191d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801920:	eb 20                	jmp    801942 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801922:	8b 45 08             	mov    0x8(%ebp),%eax
  801925:	8a 00                	mov    (%eax),%al
  801927:	3c 40                	cmp    $0x40,%al
  801929:	7e 39                	jle    801964 <strtol+0x126>
  80192b:	8b 45 08             	mov    0x8(%ebp),%eax
  80192e:	8a 00                	mov    (%eax),%al
  801930:	3c 5a                	cmp    $0x5a,%al
  801932:	7f 30                	jg     801964 <strtol+0x126>
			dig = *s - 'A' + 10;
  801934:	8b 45 08             	mov    0x8(%ebp),%eax
  801937:	8a 00                	mov    (%eax),%al
  801939:	0f be c0             	movsbl %al,%eax
  80193c:	83 e8 37             	sub    $0x37,%eax
  80193f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801942:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801945:	3b 45 10             	cmp    0x10(%ebp),%eax
  801948:	7d 19                	jge    801963 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80194a:	ff 45 08             	incl   0x8(%ebp)
  80194d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801950:	0f af 45 10          	imul   0x10(%ebp),%eax
  801954:	89 c2                	mov    %eax,%edx
  801956:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801959:	01 d0                	add    %edx,%eax
  80195b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80195e:	e9 7b ff ff ff       	jmp    8018de <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801963:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801964:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801968:	74 08                	je     801972 <strtol+0x134>
		*endptr = (char *) s;
  80196a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80196d:	8b 55 08             	mov    0x8(%ebp),%edx
  801970:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801972:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801976:	74 07                	je     80197f <strtol+0x141>
  801978:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80197b:	f7 d8                	neg    %eax
  80197d:	eb 03                	jmp    801982 <strtol+0x144>
  80197f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801982:	c9                   	leave  
  801983:	c3                   	ret    

00801984 <ltostr>:

void
ltostr(long value, char *str)
{
  801984:	55                   	push   %ebp
  801985:	89 e5                	mov    %esp,%ebp
  801987:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80198a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801991:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801998:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80199c:	79 13                	jns    8019b1 <ltostr+0x2d>
	{
		neg = 1;
  80199e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019ab:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019ae:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b4:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019b9:	99                   	cltd   
  8019ba:	f7 f9                	idiv   %ecx
  8019bc:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019c2:	8d 50 01             	lea    0x1(%eax),%edx
  8019c5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019c8:	89 c2                	mov    %eax,%edx
  8019ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019cd:	01 d0                	add    %edx,%eax
  8019cf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019d2:	83 c2 30             	add    $0x30,%edx
  8019d5:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019d7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019da:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019df:	f7 e9                	imul   %ecx
  8019e1:	c1 fa 02             	sar    $0x2,%edx
  8019e4:	89 c8                	mov    %ecx,%eax
  8019e6:	c1 f8 1f             	sar    $0x1f,%eax
  8019e9:	29 c2                	sub    %eax,%edx
  8019eb:	89 d0                	mov    %edx,%eax
  8019ed:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019f0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019f4:	75 bb                	jne    8019b1 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8019f6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8019fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a00:	48                   	dec    %eax
  801a01:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a04:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a08:	74 3d                	je     801a47 <ltostr+0xc3>
		start = 1 ;
  801a0a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a11:	eb 34                	jmp    801a47 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a13:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a19:	01 d0                	add    %edx,%eax
  801a1b:	8a 00                	mov    (%eax),%al
  801a1d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a26:	01 c2                	add    %eax,%edx
  801a28:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a2e:	01 c8                	add    %ecx,%eax
  801a30:	8a 00                	mov    (%eax),%al
  801a32:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a34:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a37:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3a:	01 c2                	add    %eax,%edx
  801a3c:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a3f:	88 02                	mov    %al,(%edx)
		start++ ;
  801a41:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a44:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a4a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a4d:	7c c4                	jl     801a13 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a4f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a55:	01 d0                	add    %edx,%eax
  801a57:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a5a:	90                   	nop
  801a5b:	c9                   	leave  
  801a5c:	c3                   	ret    

00801a5d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a5d:	55                   	push   %ebp
  801a5e:	89 e5                	mov    %esp,%ebp
  801a60:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a63:	ff 75 08             	pushl  0x8(%ebp)
  801a66:	e8 c4 f9 ff ff       	call   80142f <strlen>
  801a6b:	83 c4 04             	add    $0x4,%esp
  801a6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a71:	ff 75 0c             	pushl  0xc(%ebp)
  801a74:	e8 b6 f9 ff ff       	call   80142f <strlen>
  801a79:	83 c4 04             	add    $0x4,%esp
  801a7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a7f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a86:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a8d:	eb 17                	jmp    801aa6 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a8f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a92:	8b 45 10             	mov    0x10(%ebp),%eax
  801a95:	01 c2                	add    %eax,%edx
  801a97:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9d:	01 c8                	add    %ecx,%eax
  801a9f:	8a 00                	mov    (%eax),%al
  801aa1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801aa3:	ff 45 fc             	incl   -0x4(%ebp)
  801aa6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801aa9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801aac:	7c e1                	jl     801a8f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801aae:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ab5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801abc:	eb 1f                	jmp    801add <strcconcat+0x80>
		final[s++] = str2[i] ;
  801abe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ac1:	8d 50 01             	lea    0x1(%eax),%edx
  801ac4:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ac7:	89 c2                	mov    %eax,%edx
  801ac9:	8b 45 10             	mov    0x10(%ebp),%eax
  801acc:	01 c2                	add    %eax,%edx
  801ace:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ad1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ad4:	01 c8                	add    %ecx,%eax
  801ad6:	8a 00                	mov    (%eax),%al
  801ad8:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801ada:	ff 45 f8             	incl   -0x8(%ebp)
  801add:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ae0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ae3:	7c d9                	jl     801abe <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ae5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ae8:	8b 45 10             	mov    0x10(%ebp),%eax
  801aeb:	01 d0                	add    %edx,%eax
  801aed:	c6 00 00             	movb   $0x0,(%eax)
}
  801af0:	90                   	nop
  801af1:	c9                   	leave  
  801af2:	c3                   	ret    

00801af3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801af3:	55                   	push   %ebp
  801af4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801af6:	8b 45 14             	mov    0x14(%ebp),%eax
  801af9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801aff:	8b 45 14             	mov    0x14(%ebp),%eax
  801b02:	8b 00                	mov    (%eax),%eax
  801b04:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b0b:	8b 45 10             	mov    0x10(%ebp),%eax
  801b0e:	01 d0                	add    %edx,%eax
  801b10:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b16:	eb 0c                	jmp    801b24 <strsplit+0x31>
			*string++ = 0;
  801b18:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1b:	8d 50 01             	lea    0x1(%eax),%edx
  801b1e:	89 55 08             	mov    %edx,0x8(%ebp)
  801b21:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b24:	8b 45 08             	mov    0x8(%ebp),%eax
  801b27:	8a 00                	mov    (%eax),%al
  801b29:	84 c0                	test   %al,%al
  801b2b:	74 18                	je     801b45 <strsplit+0x52>
  801b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b30:	8a 00                	mov    (%eax),%al
  801b32:	0f be c0             	movsbl %al,%eax
  801b35:	50                   	push   %eax
  801b36:	ff 75 0c             	pushl  0xc(%ebp)
  801b39:	e8 83 fa ff ff       	call   8015c1 <strchr>
  801b3e:	83 c4 08             	add    $0x8,%esp
  801b41:	85 c0                	test   %eax,%eax
  801b43:	75 d3                	jne    801b18 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b45:	8b 45 08             	mov    0x8(%ebp),%eax
  801b48:	8a 00                	mov    (%eax),%al
  801b4a:	84 c0                	test   %al,%al
  801b4c:	74 5a                	je     801ba8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b4e:	8b 45 14             	mov    0x14(%ebp),%eax
  801b51:	8b 00                	mov    (%eax),%eax
  801b53:	83 f8 0f             	cmp    $0xf,%eax
  801b56:	75 07                	jne    801b5f <strsplit+0x6c>
		{
			return 0;
  801b58:	b8 00 00 00 00       	mov    $0x0,%eax
  801b5d:	eb 66                	jmp    801bc5 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b5f:	8b 45 14             	mov    0x14(%ebp),%eax
  801b62:	8b 00                	mov    (%eax),%eax
  801b64:	8d 48 01             	lea    0x1(%eax),%ecx
  801b67:	8b 55 14             	mov    0x14(%ebp),%edx
  801b6a:	89 0a                	mov    %ecx,(%edx)
  801b6c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b73:	8b 45 10             	mov    0x10(%ebp),%eax
  801b76:	01 c2                	add    %eax,%edx
  801b78:	8b 45 08             	mov    0x8(%ebp),%eax
  801b7b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b7d:	eb 03                	jmp    801b82 <strsplit+0x8f>
			string++;
  801b7f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b82:	8b 45 08             	mov    0x8(%ebp),%eax
  801b85:	8a 00                	mov    (%eax),%al
  801b87:	84 c0                	test   %al,%al
  801b89:	74 8b                	je     801b16 <strsplit+0x23>
  801b8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8e:	8a 00                	mov    (%eax),%al
  801b90:	0f be c0             	movsbl %al,%eax
  801b93:	50                   	push   %eax
  801b94:	ff 75 0c             	pushl  0xc(%ebp)
  801b97:	e8 25 fa ff ff       	call   8015c1 <strchr>
  801b9c:	83 c4 08             	add    $0x8,%esp
  801b9f:	85 c0                	test   %eax,%eax
  801ba1:	74 dc                	je     801b7f <strsplit+0x8c>
			string++;
	}
  801ba3:	e9 6e ff ff ff       	jmp    801b16 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ba8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ba9:	8b 45 14             	mov    0x14(%ebp),%eax
  801bac:	8b 00                	mov    (%eax),%eax
  801bae:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bb5:	8b 45 10             	mov    0x10(%ebp),%eax
  801bb8:	01 d0                	add    %edx,%eax
  801bba:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801bc0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bc5:	c9                   	leave  
  801bc6:	c3                   	ret    

00801bc7 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bc7:	55                   	push   %ebp
  801bc8:	89 e5                	mov    %esp,%ebp
  801bca:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bcd:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bd3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bda:	eb 4a                	jmp    801c26 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801bdc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801be2:	01 c2                	add    %eax,%edx
  801be4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801be7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bea:	01 c8                	add    %ecx,%eax
  801bec:	8a 00                	mov    (%eax),%al
  801bee:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801bf0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf6:	01 d0                	add    %edx,%eax
  801bf8:	8a 00                	mov    (%eax),%al
  801bfa:	3c 40                	cmp    $0x40,%al
  801bfc:	7e 25                	jle    801c23 <str2lower+0x5c>
  801bfe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c01:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c04:	01 d0                	add    %edx,%eax
  801c06:	8a 00                	mov    (%eax),%al
  801c08:	3c 5a                	cmp    $0x5a,%al
  801c0a:	7f 17                	jg     801c23 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c0c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c12:	01 d0                	add    %edx,%eax
  801c14:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c17:	8b 55 08             	mov    0x8(%ebp),%edx
  801c1a:	01 ca                	add    %ecx,%edx
  801c1c:	8a 12                	mov    (%edx),%dl
  801c1e:	83 c2 20             	add    $0x20,%edx
  801c21:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c23:	ff 45 fc             	incl   -0x4(%ebp)
  801c26:	ff 75 0c             	pushl  0xc(%ebp)
  801c29:	e8 01 f8 ff ff       	call   80142f <strlen>
  801c2e:	83 c4 04             	add    $0x4,%esp
  801c31:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c34:	7f a6                	jg     801bdc <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c36:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c39:	c9                   	leave  
  801c3a:	c3                   	ret    

00801c3b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c3b:	55                   	push   %ebp
  801c3c:	89 e5                	mov    %esp,%ebp
  801c3e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c41:	a1 08 40 80 00       	mov    0x804008,%eax
  801c46:	85 c0                	test   %eax,%eax
  801c48:	74 2d                	je     801c77 <uheap_init+0x3c>
	{
		buddy_init();
  801c4a:	e8 87 06 00 00       	call   8022d6 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c4f:	e8 31 05 00 00       	call   802185 <sys_get_uheap_strategy>
  801c54:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801c59:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801c60:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c63:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801c6a:	00 00 80 
		__firstTimeFlag = 0;
  801c6d:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801c74:	00 00 00 
	}
}
  801c77:	90                   	nop
  801c78:	c9                   	leave  
  801c79:	c3                   	ret    

00801c7a <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801c7a:	55                   	push   %ebp
  801c7b:	89 e5                	mov    %esp,%ebp
  801c7d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801c80:	83 ec 04             	sub    $0x4,%esp
  801c83:	68 9c 35 80 00       	push   $0x80359c
  801c88:	6a 25                	push   $0x25
  801c8a:	68 cd 35 80 00       	push   $0x8035cd
  801c8f:	e8 ec eb ff ff       	call   800880 <_panic>

00801c94 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801c94:	55                   	push   %ebp
  801c95:	89 e5                	mov    %esp,%ebp
  801c97:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801c9a:	83 ec 04             	sub    $0x4,%esp
  801c9d:	68 dc 35 80 00       	push   $0x8035dc
  801ca2:	6a 2f                	push   $0x2f
  801ca4:	68 cd 35 80 00       	push   $0x8035cd
  801ca9:	e8 d2 eb ff ff       	call   800880 <_panic>

00801cae <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801cae:	55                   	push   %ebp
  801caf:	89 e5                	mov    %esp,%ebp
  801cb1:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cb4:	e8 82 ff ff ff       	call   801c3b <uheap_init>
	if (size == 0) return NULL ;
  801cb9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cbd:	75 07                	jne    801cc6 <malloc+0x18>
  801cbf:	b8 00 00 00 00       	mov    $0x0,%eax
  801cc4:	eb 14                	jmp    801cda <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801cc6:	83 ec 04             	sub    $0x4,%esp
  801cc9:	68 10 36 80 00       	push   $0x803610
  801cce:	6a 43                	push   $0x43
  801cd0:	68 cd 35 80 00       	push   $0x8035cd
  801cd5:	e8 a6 eb ff ff       	call   800880 <_panic>
}
  801cda:	c9                   	leave  
  801cdb:	c3                   	ret    

00801cdc <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801cdc:	55                   	push   %ebp
  801cdd:	89 e5                	mov    %esp,%ebp
  801cdf:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801ce2:	83 ec 04             	sub    $0x4,%esp
  801ce5:	68 38 36 80 00       	push   $0x803638
  801cea:	6a 4e                	push   $0x4e
  801cec:	68 cd 35 80 00       	push   $0x8035cd
  801cf1:	e8 8a eb ff ff       	call   800880 <_panic>

00801cf6 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801cf6:	55                   	push   %ebp
  801cf7:	89 e5                	mov    %esp,%ebp
  801cf9:	83 ec 18             	sub    $0x18,%esp
  801cfc:	8b 45 10             	mov    0x10(%ebp),%eax
  801cff:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d02:	e8 34 ff ff ff       	call   801c3b <uheap_init>
	if (size == 0) return NULL ;
  801d07:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d0b:	75 07                	jne    801d14 <smalloc+0x1e>
  801d0d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d12:	eb 14                	jmp    801d28 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801d14:	83 ec 04             	sub    $0x4,%esp
  801d17:	68 5c 36 80 00       	push   $0x80365c
  801d1c:	6a 5f                	push   $0x5f
  801d1e:	68 cd 35 80 00       	push   $0x8035cd
  801d23:	e8 58 eb ff ff       	call   800880 <_panic>
}
  801d28:	c9                   	leave  
  801d29:	c3                   	ret    

00801d2a <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d2a:	55                   	push   %ebp
  801d2b:	89 e5                	mov    %esp,%ebp
  801d2d:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d30:	e8 06 ff ff ff       	call   801c3b <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801d35:	83 ec 04             	sub    $0x4,%esp
  801d38:	68 84 36 80 00       	push   $0x803684
  801d3d:	6a 6f                	push   $0x6f
  801d3f:	68 cd 35 80 00       	push   $0x8035cd
  801d44:	e8 37 eb ff ff       	call   800880 <_panic>

00801d49 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d49:	55                   	push   %ebp
  801d4a:	89 e5                	mov    %esp,%ebp
  801d4c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d4f:	83 ec 04             	sub    $0x4,%esp
  801d52:	68 a8 36 80 00       	push   $0x8036a8
  801d57:	6a 7e                	push   $0x7e
  801d59:	68 cd 35 80 00       	push   $0x8035cd
  801d5e:	e8 1d eb ff ff       	call   800880 <_panic>

00801d63 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d63:	55                   	push   %ebp
  801d64:	89 e5                	mov    %esp,%ebp
  801d66:	57                   	push   %edi
  801d67:	56                   	push   %esi
  801d68:	53                   	push   %ebx
  801d69:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d6c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d72:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d75:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d78:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d7b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d7e:	cd 30                	int    $0x30
  801d80:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d83:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d86:	83 c4 10             	add    $0x10,%esp
  801d89:	5b                   	pop    %ebx
  801d8a:	5e                   	pop    %esi
  801d8b:	5f                   	pop    %edi
  801d8c:	5d                   	pop    %ebp
  801d8d:	c3                   	ret    

00801d8e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d8e:	55                   	push   %ebp
  801d8f:	89 e5                	mov    %esp,%ebp
  801d91:	83 ec 04             	sub    $0x4,%esp
  801d94:	8b 45 10             	mov    0x10(%ebp),%eax
  801d97:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d9a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d9d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801da1:	8b 45 08             	mov    0x8(%ebp),%eax
  801da4:	6a 00                	push   $0x0
  801da6:	51                   	push   %ecx
  801da7:	52                   	push   %edx
  801da8:	ff 75 0c             	pushl  0xc(%ebp)
  801dab:	50                   	push   %eax
  801dac:	6a 00                	push   $0x0
  801dae:	e8 b0 ff ff ff       	call   801d63 <syscall>
  801db3:	83 c4 18             	add    $0x18,%esp
}
  801db6:	90                   	nop
  801db7:	c9                   	leave  
  801db8:	c3                   	ret    

00801db9 <sys_cgetc>:

int
sys_cgetc(void)
{
  801db9:	55                   	push   %ebp
  801dba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801dbc:	6a 00                	push   $0x0
  801dbe:	6a 00                	push   $0x0
  801dc0:	6a 00                	push   $0x0
  801dc2:	6a 00                	push   $0x0
  801dc4:	6a 00                	push   $0x0
  801dc6:	6a 02                	push   $0x2
  801dc8:	e8 96 ff ff ff       	call   801d63 <syscall>
  801dcd:	83 c4 18             	add    $0x18,%esp
}
  801dd0:	c9                   	leave  
  801dd1:	c3                   	ret    

00801dd2 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801dd2:	55                   	push   %ebp
  801dd3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 00                	push   $0x0
  801ddb:	6a 00                	push   $0x0
  801ddd:	6a 00                	push   $0x0
  801ddf:	6a 03                	push   $0x3
  801de1:	e8 7d ff ff ff       	call   801d63 <syscall>
  801de6:	83 c4 18             	add    $0x18,%esp
}
  801de9:	90                   	nop
  801dea:	c9                   	leave  
  801deb:	c3                   	ret    

00801dec <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801dec:	55                   	push   %ebp
  801ded:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801def:	6a 00                	push   $0x0
  801df1:	6a 00                	push   $0x0
  801df3:	6a 00                	push   $0x0
  801df5:	6a 00                	push   $0x0
  801df7:	6a 00                	push   $0x0
  801df9:	6a 04                	push   $0x4
  801dfb:	e8 63 ff ff ff       	call   801d63 <syscall>
  801e00:	83 c4 18             	add    $0x18,%esp
}
  801e03:	90                   	nop
  801e04:	c9                   	leave  
  801e05:	c3                   	ret    

00801e06 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e06:	55                   	push   %ebp
  801e07:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e09:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e0c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	52                   	push   %edx
  801e16:	50                   	push   %eax
  801e17:	6a 08                	push   $0x8
  801e19:	e8 45 ff ff ff       	call   801d63 <syscall>
  801e1e:	83 c4 18             	add    $0x18,%esp
}
  801e21:	c9                   	leave  
  801e22:	c3                   	ret    

00801e23 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e23:	55                   	push   %ebp
  801e24:	89 e5                	mov    %esp,%ebp
  801e26:	56                   	push   %esi
  801e27:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e28:	8b 75 18             	mov    0x18(%ebp),%esi
  801e2b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e2e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e31:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e34:	8b 45 08             	mov    0x8(%ebp),%eax
  801e37:	56                   	push   %esi
  801e38:	53                   	push   %ebx
  801e39:	51                   	push   %ecx
  801e3a:	52                   	push   %edx
  801e3b:	50                   	push   %eax
  801e3c:	6a 09                	push   $0x9
  801e3e:	e8 20 ff ff ff       	call   801d63 <syscall>
  801e43:	83 c4 18             	add    $0x18,%esp
}
  801e46:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e49:	5b                   	pop    %ebx
  801e4a:	5e                   	pop    %esi
  801e4b:	5d                   	pop    %ebp
  801e4c:	c3                   	ret    

00801e4d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e4d:	55                   	push   %ebp
  801e4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	6a 00                	push   $0x0
  801e58:	ff 75 08             	pushl  0x8(%ebp)
  801e5b:	6a 0a                	push   $0xa
  801e5d:	e8 01 ff ff ff       	call   801d63 <syscall>
  801e62:	83 c4 18             	add    $0x18,%esp
}
  801e65:	c9                   	leave  
  801e66:	c3                   	ret    

00801e67 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e67:	55                   	push   %ebp
  801e68:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e6a:	6a 00                	push   $0x0
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	ff 75 0c             	pushl  0xc(%ebp)
  801e73:	ff 75 08             	pushl  0x8(%ebp)
  801e76:	6a 0b                	push   $0xb
  801e78:	e8 e6 fe ff ff       	call   801d63 <syscall>
  801e7d:	83 c4 18             	add    $0x18,%esp
}
  801e80:	c9                   	leave  
  801e81:	c3                   	ret    

00801e82 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e82:	55                   	push   %ebp
  801e83:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e85:	6a 00                	push   $0x0
  801e87:	6a 00                	push   $0x0
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 00                	push   $0x0
  801e8d:	6a 00                	push   $0x0
  801e8f:	6a 0c                	push   $0xc
  801e91:	e8 cd fe ff ff       	call   801d63 <syscall>
  801e96:	83 c4 18             	add    $0x18,%esp
}
  801e99:	c9                   	leave  
  801e9a:	c3                   	ret    

00801e9b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e9b:	55                   	push   %ebp
  801e9c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e9e:	6a 00                	push   $0x0
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 00                	push   $0x0
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 0d                	push   $0xd
  801eaa:	e8 b4 fe ff ff       	call   801d63 <syscall>
  801eaf:	83 c4 18             	add    $0x18,%esp
}
  801eb2:	c9                   	leave  
  801eb3:	c3                   	ret    

00801eb4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801eb4:	55                   	push   %ebp
  801eb5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 0e                	push   $0xe
  801ec3:	e8 9b fe ff ff       	call   801d63 <syscall>
  801ec8:	83 c4 18             	add    $0x18,%esp
}
  801ecb:	c9                   	leave  
  801ecc:	c3                   	ret    

00801ecd <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ecd:	55                   	push   %ebp
  801ece:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ed0:	6a 00                	push   $0x0
  801ed2:	6a 00                	push   $0x0
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 00                	push   $0x0
  801ed8:	6a 00                	push   $0x0
  801eda:	6a 0f                	push   $0xf
  801edc:	e8 82 fe ff ff       	call   801d63 <syscall>
  801ee1:	83 c4 18             	add    $0x18,%esp
}
  801ee4:	c9                   	leave  
  801ee5:	c3                   	ret    

00801ee6 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ee6:	55                   	push   %ebp
  801ee7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	ff 75 08             	pushl  0x8(%ebp)
  801ef4:	6a 10                	push   $0x10
  801ef6:	e8 68 fe ff ff       	call   801d63 <syscall>
  801efb:	83 c4 18             	add    $0x18,%esp
}
  801efe:	c9                   	leave  
  801eff:	c3                   	ret    

00801f00 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f00:	55                   	push   %ebp
  801f01:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	6a 11                	push   $0x11
  801f0f:	e8 4f fe ff ff       	call   801d63 <syscall>
  801f14:	83 c4 18             	add    $0x18,%esp
}
  801f17:	90                   	nop
  801f18:	c9                   	leave  
  801f19:	c3                   	ret    

00801f1a <sys_cputc>:

void
sys_cputc(const char c)
{
  801f1a:	55                   	push   %ebp
  801f1b:	89 e5                	mov    %esp,%ebp
  801f1d:	83 ec 04             	sub    $0x4,%esp
  801f20:	8b 45 08             	mov    0x8(%ebp),%eax
  801f23:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f26:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f2a:	6a 00                	push   $0x0
  801f2c:	6a 00                	push   $0x0
  801f2e:	6a 00                	push   $0x0
  801f30:	6a 00                	push   $0x0
  801f32:	50                   	push   %eax
  801f33:	6a 01                	push   $0x1
  801f35:	e8 29 fe ff ff       	call   801d63 <syscall>
  801f3a:	83 c4 18             	add    $0x18,%esp
}
  801f3d:	90                   	nop
  801f3e:	c9                   	leave  
  801f3f:	c3                   	ret    

00801f40 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f40:	55                   	push   %ebp
  801f41:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	6a 00                	push   $0x0
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 14                	push   $0x14
  801f4f:	e8 0f fe ff ff       	call   801d63 <syscall>
  801f54:	83 c4 18             	add    $0x18,%esp
}
  801f57:	90                   	nop
  801f58:	c9                   	leave  
  801f59:	c3                   	ret    

00801f5a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f5a:	55                   	push   %ebp
  801f5b:	89 e5                	mov    %esp,%ebp
  801f5d:	83 ec 04             	sub    $0x4,%esp
  801f60:	8b 45 10             	mov    0x10(%ebp),%eax
  801f63:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f66:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f69:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f70:	6a 00                	push   $0x0
  801f72:	51                   	push   %ecx
  801f73:	52                   	push   %edx
  801f74:	ff 75 0c             	pushl  0xc(%ebp)
  801f77:	50                   	push   %eax
  801f78:	6a 15                	push   $0x15
  801f7a:	e8 e4 fd ff ff       	call   801d63 <syscall>
  801f7f:	83 c4 18             	add    $0x18,%esp
}
  801f82:	c9                   	leave  
  801f83:	c3                   	ret    

00801f84 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f84:	55                   	push   %ebp
  801f85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f87:	8b 55 10             	mov    0x10(%ebp),%edx
  801f8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f8d:	6a 00                	push   $0x0
  801f8f:	6a 00                	push   $0x0
  801f91:	52                   	push   %edx
  801f92:	50                   	push   %eax
  801f93:	ff 75 08             	pushl  0x8(%ebp)
  801f96:	6a 16                	push   $0x16
  801f98:	e8 c6 fd ff ff       	call   801d63 <syscall>
  801f9d:	83 c4 18             	add    $0x18,%esp
}
  801fa0:	c9                   	leave  
  801fa1:	c3                   	ret    

00801fa2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fa2:	55                   	push   %ebp
  801fa3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fa5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fab:	6a 00                	push   $0x0
  801fad:	6a 00                	push   $0x0
  801faf:	6a 00                	push   $0x0
  801fb1:	52                   	push   %edx
  801fb2:	50                   	push   %eax
  801fb3:	6a 17                	push   $0x17
  801fb5:	e8 a9 fd ff ff       	call   801d63 <syscall>
  801fba:	83 c4 18             	add    $0x18,%esp
}
  801fbd:	c9                   	leave  
  801fbe:	c3                   	ret    

00801fbf <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fbf:	55                   	push   %ebp
  801fc0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fc2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 00                	push   $0x0
  801fcc:	6a 00                	push   $0x0
  801fce:	52                   	push   %edx
  801fcf:	50                   	push   %eax
  801fd0:	6a 18                	push   $0x18
  801fd2:	e8 8c fd ff ff       	call   801d63 <syscall>
  801fd7:	83 c4 18             	add    $0x18,%esp
}
  801fda:	c9                   	leave  
  801fdb:	c3                   	ret    

00801fdc <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fdc:	55                   	push   %ebp
  801fdd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe2:	6a 00                	push   $0x0
  801fe4:	ff 75 14             	pushl  0x14(%ebp)
  801fe7:	ff 75 10             	pushl  0x10(%ebp)
  801fea:	ff 75 0c             	pushl  0xc(%ebp)
  801fed:	50                   	push   %eax
  801fee:	6a 19                	push   $0x19
  801ff0:	e8 6e fd ff ff       	call   801d63 <syscall>
  801ff5:	83 c4 18             	add    $0x18,%esp
}
  801ff8:	c9                   	leave  
  801ff9:	c3                   	ret    

00801ffa <sys_run_env>:

void sys_run_env(int32 envId)
{
  801ffa:	55                   	push   %ebp
  801ffb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801ffd:	8b 45 08             	mov    0x8(%ebp),%eax
  802000:	6a 00                	push   $0x0
  802002:	6a 00                	push   $0x0
  802004:	6a 00                	push   $0x0
  802006:	6a 00                	push   $0x0
  802008:	50                   	push   %eax
  802009:	6a 1a                	push   $0x1a
  80200b:	e8 53 fd ff ff       	call   801d63 <syscall>
  802010:	83 c4 18             	add    $0x18,%esp
}
  802013:	90                   	nop
  802014:	c9                   	leave  
  802015:	c3                   	ret    

00802016 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802016:	55                   	push   %ebp
  802017:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802019:	8b 45 08             	mov    0x8(%ebp),%eax
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	50                   	push   %eax
  802025:	6a 1b                	push   $0x1b
  802027:	e8 37 fd ff ff       	call   801d63 <syscall>
  80202c:	83 c4 18             	add    $0x18,%esp
}
  80202f:	c9                   	leave  
  802030:	c3                   	ret    

00802031 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802031:	55                   	push   %ebp
  802032:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802034:	6a 00                	push   $0x0
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	6a 00                	push   $0x0
  80203e:	6a 05                	push   $0x5
  802040:	e8 1e fd ff ff       	call   801d63 <syscall>
  802045:	83 c4 18             	add    $0x18,%esp
}
  802048:	c9                   	leave  
  802049:	c3                   	ret    

0080204a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80204a:	55                   	push   %ebp
  80204b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80204d:	6a 00                	push   $0x0
  80204f:	6a 00                	push   $0x0
  802051:	6a 00                	push   $0x0
  802053:	6a 00                	push   $0x0
  802055:	6a 00                	push   $0x0
  802057:	6a 06                	push   $0x6
  802059:	e8 05 fd ff ff       	call   801d63 <syscall>
  80205e:	83 c4 18             	add    $0x18,%esp
}
  802061:	c9                   	leave  
  802062:	c3                   	ret    

00802063 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802063:	55                   	push   %ebp
  802064:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802066:	6a 00                	push   $0x0
  802068:	6a 00                	push   $0x0
  80206a:	6a 00                	push   $0x0
  80206c:	6a 00                	push   $0x0
  80206e:	6a 00                	push   $0x0
  802070:	6a 07                	push   $0x7
  802072:	e8 ec fc ff ff       	call   801d63 <syscall>
  802077:	83 c4 18             	add    $0x18,%esp
}
  80207a:	c9                   	leave  
  80207b:	c3                   	ret    

0080207c <sys_exit_env>:


void sys_exit_env(void)
{
  80207c:	55                   	push   %ebp
  80207d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 00                	push   $0x0
  802085:	6a 00                	push   $0x0
  802087:	6a 00                	push   $0x0
  802089:	6a 1c                	push   $0x1c
  80208b:	e8 d3 fc ff ff       	call   801d63 <syscall>
  802090:	83 c4 18             	add    $0x18,%esp
}
  802093:	90                   	nop
  802094:	c9                   	leave  
  802095:	c3                   	ret    

00802096 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802096:	55                   	push   %ebp
  802097:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802099:	6a 00                	push   $0x0
  80209b:	6a 00                	push   $0x0
  80209d:	ff 75 10             	pushl  0x10(%ebp)
  8020a0:	ff 75 0c             	pushl  0xc(%ebp)
  8020a3:	ff 75 08             	pushl  0x8(%ebp)
  8020a6:	6a 13                	push   $0x13
  8020a8:	e8 b6 fc ff ff       	call   801d63 <syscall>
  8020ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8020b0:	90                   	nop
}
  8020b1:	c9                   	leave  
  8020b2:	c3                   	ret    

008020b3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8020b3:	55                   	push   %ebp
  8020b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 00                	push   $0x0
  8020ba:	6a 00                	push   $0x0
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 00                	push   $0x0
  8020c0:	6a 1e                	push   $0x1e
  8020c2:	e8 9c fc ff ff       	call   801d63 <syscall>
  8020c7:	83 c4 18             	add    $0x18,%esp
}
  8020ca:	c9                   	leave  
  8020cb:	c3                   	ret    

008020cc <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020cc:	55                   	push   %ebp
  8020cd:	89 e5                	mov    %esp,%ebp
  8020cf:	83 ec 04             	sub    $0x4,%esp
  8020d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020d8:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020dc:	6a 00                	push   $0x0
  8020de:	6a 00                	push   $0x0
  8020e0:	6a 00                	push   $0x0
  8020e2:	6a 00                	push   $0x0
  8020e4:	50                   	push   %eax
  8020e5:	6a 1f                	push   $0x1f
  8020e7:	e8 77 fc ff ff       	call   801d63 <syscall>
  8020ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ef:	90                   	nop
}
  8020f0:	c9                   	leave  
  8020f1:	c3                   	ret    

008020f2 <rsttst>:
void rsttst()
{
  8020f2:	55                   	push   %ebp
  8020f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020f5:	6a 00                	push   $0x0
  8020f7:	6a 00                	push   $0x0
  8020f9:	6a 00                	push   $0x0
  8020fb:	6a 00                	push   $0x0
  8020fd:	6a 00                	push   $0x0
  8020ff:	6a 21                	push   $0x21
  802101:	e8 5d fc ff ff       	call   801d63 <syscall>
  802106:	83 c4 18             	add    $0x18,%esp
	return ;
  802109:	90                   	nop
}
  80210a:	c9                   	leave  
  80210b:	c3                   	ret    

0080210c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80210c:	55                   	push   %ebp
  80210d:	89 e5                	mov    %esp,%ebp
  80210f:	83 ec 04             	sub    $0x4,%esp
  802112:	8b 45 14             	mov    0x14(%ebp),%eax
  802115:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802118:	8b 55 18             	mov    0x18(%ebp),%edx
  80211b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80211f:	52                   	push   %edx
  802120:	50                   	push   %eax
  802121:	ff 75 10             	pushl  0x10(%ebp)
  802124:	ff 75 0c             	pushl  0xc(%ebp)
  802127:	ff 75 08             	pushl  0x8(%ebp)
  80212a:	6a 20                	push   $0x20
  80212c:	e8 32 fc ff ff       	call   801d63 <syscall>
  802131:	83 c4 18             	add    $0x18,%esp
	return ;
  802134:	90                   	nop
}
  802135:	c9                   	leave  
  802136:	c3                   	ret    

00802137 <chktst>:
void chktst(uint32 n)
{
  802137:	55                   	push   %ebp
  802138:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80213a:	6a 00                	push   $0x0
  80213c:	6a 00                	push   $0x0
  80213e:	6a 00                	push   $0x0
  802140:	6a 00                	push   $0x0
  802142:	ff 75 08             	pushl  0x8(%ebp)
  802145:	6a 22                	push   $0x22
  802147:	e8 17 fc ff ff       	call   801d63 <syscall>
  80214c:	83 c4 18             	add    $0x18,%esp
	return ;
  80214f:	90                   	nop
}
  802150:	c9                   	leave  
  802151:	c3                   	ret    

00802152 <inctst>:

void inctst()
{
  802152:	55                   	push   %ebp
  802153:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	6a 00                	push   $0x0
  80215b:	6a 00                	push   $0x0
  80215d:	6a 00                	push   $0x0
  80215f:	6a 23                	push   $0x23
  802161:	e8 fd fb ff ff       	call   801d63 <syscall>
  802166:	83 c4 18             	add    $0x18,%esp
	return ;
  802169:	90                   	nop
}
  80216a:	c9                   	leave  
  80216b:	c3                   	ret    

0080216c <gettst>:
uint32 gettst()
{
  80216c:	55                   	push   %ebp
  80216d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80216f:	6a 00                	push   $0x0
  802171:	6a 00                	push   $0x0
  802173:	6a 00                	push   $0x0
  802175:	6a 00                	push   $0x0
  802177:	6a 00                	push   $0x0
  802179:	6a 24                	push   $0x24
  80217b:	e8 e3 fb ff ff       	call   801d63 <syscall>
  802180:	83 c4 18             	add    $0x18,%esp
}
  802183:	c9                   	leave  
  802184:	c3                   	ret    

00802185 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802185:	55                   	push   %ebp
  802186:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802188:	6a 00                	push   $0x0
  80218a:	6a 00                	push   $0x0
  80218c:	6a 00                	push   $0x0
  80218e:	6a 00                	push   $0x0
  802190:	6a 00                	push   $0x0
  802192:	6a 25                	push   $0x25
  802194:	e8 ca fb ff ff       	call   801d63 <syscall>
  802199:	83 c4 18             	add    $0x18,%esp
  80219c:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021a1:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021a6:	c9                   	leave  
  8021a7:	c3                   	ret    

008021a8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021a8:	55                   	push   %ebp
  8021a9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ae:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021b3:	6a 00                	push   $0x0
  8021b5:	6a 00                	push   $0x0
  8021b7:	6a 00                	push   $0x0
  8021b9:	6a 00                	push   $0x0
  8021bb:	ff 75 08             	pushl  0x8(%ebp)
  8021be:	6a 26                	push   $0x26
  8021c0:	e8 9e fb ff ff       	call   801d63 <syscall>
  8021c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c8:	90                   	nop
}
  8021c9:	c9                   	leave  
  8021ca:	c3                   	ret    

008021cb <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021cb:	55                   	push   %ebp
  8021cc:	89 e5                	mov    %esp,%ebp
  8021ce:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021cf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021d2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021db:	6a 00                	push   $0x0
  8021dd:	53                   	push   %ebx
  8021de:	51                   	push   %ecx
  8021df:	52                   	push   %edx
  8021e0:	50                   	push   %eax
  8021e1:	6a 27                	push   $0x27
  8021e3:	e8 7b fb ff ff       	call   801d63 <syscall>
  8021e8:	83 c4 18             	add    $0x18,%esp
}
  8021eb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021ee:	c9                   	leave  
  8021ef:	c3                   	ret    

008021f0 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021f0:	55                   	push   %ebp
  8021f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f9:	6a 00                	push   $0x0
  8021fb:	6a 00                	push   $0x0
  8021fd:	6a 00                	push   $0x0
  8021ff:	52                   	push   %edx
  802200:	50                   	push   %eax
  802201:	6a 28                	push   $0x28
  802203:	e8 5b fb ff ff       	call   801d63 <syscall>
  802208:	83 c4 18             	add    $0x18,%esp
}
  80220b:	c9                   	leave  
  80220c:	c3                   	ret    

0080220d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80220d:	55                   	push   %ebp
  80220e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802210:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802213:	8b 55 0c             	mov    0xc(%ebp),%edx
  802216:	8b 45 08             	mov    0x8(%ebp),%eax
  802219:	6a 00                	push   $0x0
  80221b:	51                   	push   %ecx
  80221c:	ff 75 10             	pushl  0x10(%ebp)
  80221f:	52                   	push   %edx
  802220:	50                   	push   %eax
  802221:	6a 29                	push   $0x29
  802223:	e8 3b fb ff ff       	call   801d63 <syscall>
  802228:	83 c4 18             	add    $0x18,%esp
}
  80222b:	c9                   	leave  
  80222c:	c3                   	ret    

0080222d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80222d:	55                   	push   %ebp
  80222e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802230:	6a 00                	push   $0x0
  802232:	6a 00                	push   $0x0
  802234:	ff 75 10             	pushl  0x10(%ebp)
  802237:	ff 75 0c             	pushl  0xc(%ebp)
  80223a:	ff 75 08             	pushl  0x8(%ebp)
  80223d:	6a 12                	push   $0x12
  80223f:	e8 1f fb ff ff       	call   801d63 <syscall>
  802244:	83 c4 18             	add    $0x18,%esp
	return ;
  802247:	90                   	nop
}
  802248:	c9                   	leave  
  802249:	c3                   	ret    

0080224a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80224a:	55                   	push   %ebp
  80224b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80224d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802250:	8b 45 08             	mov    0x8(%ebp),%eax
  802253:	6a 00                	push   $0x0
  802255:	6a 00                	push   $0x0
  802257:	6a 00                	push   $0x0
  802259:	52                   	push   %edx
  80225a:	50                   	push   %eax
  80225b:	6a 2a                	push   $0x2a
  80225d:	e8 01 fb ff ff       	call   801d63 <syscall>
  802262:	83 c4 18             	add    $0x18,%esp
	return;
  802265:	90                   	nop
}
  802266:	c9                   	leave  
  802267:	c3                   	ret    

00802268 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802268:	55                   	push   %ebp
  802269:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80226b:	6a 00                	push   $0x0
  80226d:	6a 00                	push   $0x0
  80226f:	6a 00                	push   $0x0
  802271:	6a 00                	push   $0x0
  802273:	6a 00                	push   $0x0
  802275:	6a 2b                	push   $0x2b
  802277:	e8 e7 fa ff ff       	call   801d63 <syscall>
  80227c:	83 c4 18             	add    $0x18,%esp
}
  80227f:	c9                   	leave  
  802280:	c3                   	ret    

00802281 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802281:	55                   	push   %ebp
  802282:	89 e5                	mov    %esp,%ebp
  802284:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802287:	83 ec 04             	sub    $0x4,%esp
  80228a:	68 cc 36 80 00       	push   $0x8036cc
  80228f:	68 0a 01 00 00       	push   $0x10a
  802294:	68 dc 36 80 00       	push   $0x8036dc
  802299:	e8 e2 e5 ff ff       	call   800880 <_panic>

0080229e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80229e:	55                   	push   %ebp
  80229f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022a1:	6a 00                	push   $0x0
  8022a3:	6a 00                	push   $0x0
  8022a5:	6a 00                	push   $0x0
  8022a7:	ff 75 0c             	pushl  0xc(%ebp)
  8022aa:	ff 75 08             	pushl  0x8(%ebp)
  8022ad:	6a 33                	push   $0x33
  8022af:	e8 af fa ff ff       	call   801d63 <syscall>
  8022b4:	83 c4 18             	add    $0x18,%esp
	return;
  8022b7:	90                   	nop
}
  8022b8:	c9                   	leave  
  8022b9:	c3                   	ret    

008022ba <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022ba:	55                   	push   %ebp
  8022bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022bd:	6a 00                	push   $0x0
  8022bf:	6a 00                	push   $0x0
  8022c1:	6a 00                	push   $0x0
  8022c3:	ff 75 0c             	pushl  0xc(%ebp)
  8022c6:	ff 75 08             	pushl  0x8(%ebp)
  8022c9:	6a 34                	push   $0x34
  8022cb:	e8 93 fa ff ff       	call   801d63 <syscall>
  8022d0:	83 c4 18             	add    $0x18,%esp
	return ;
  8022d3:	90                   	nop
}
  8022d4:	c9                   	leave  
  8022d5:	c3                   	ret    

008022d6 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022d6:	55                   	push   %ebp
  8022d7:	89 e5                	mov    %esp,%ebp
  8022d9:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022dc:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022e3:	eb 36                	jmp    80231b <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022e5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022e8:	c1 e0 04             	shl    $0x4,%eax
  8022eb:	05 60 40 80 00       	add    $0x804060,%eax
  8022f0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022f9:	c1 e0 04             	shl    $0x4,%eax
  8022fc:	05 64 40 80 00       	add    $0x804064,%eax
  802301:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802307:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80230a:	c1 e0 04             	shl    $0x4,%eax
  80230d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802312:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802318:	ff 45 fc             	incl   -0x4(%ebp)
  80231b:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80231f:	7e c4                	jle    8022e5 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802321:	90                   	nop
  802322:	c9                   	leave  
  802323:	c3                   	ret    

00802324 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802324:	55                   	push   %ebp
  802325:	89 e5                	mov    %esp,%ebp
  802327:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80232a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802331:	eb 24                	jmp    802357 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802333:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802336:	c1 e0 04             	shl    $0x4,%eax
  802339:	05 6c 40 80 00       	add    $0x80406c,%eax
  80233e:	8b 00                	mov    (%eax),%eax
  802340:	83 ec 04             	sub    $0x4,%esp
  802343:	50                   	push   %eax
  802344:	ff 75 f4             	pushl  -0xc(%ebp)
  802347:	68 ec 36 80 00       	push   $0x8036ec
  80234c:	e8 fd e7 ff ff       	call   800b4e <cprintf>
  802351:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802354:	ff 45 f4             	incl   -0xc(%ebp)
  802357:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80235b:	7e d6                	jle    802333 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80235d:	90                   	nop
  80235e:	c9                   	leave  
  80235f:	c3                   	ret    

00802360 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802360:	55                   	push   %ebp
  802361:	89 e5                	mov    %esp,%ebp
  802363:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802366:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80236a:	75 07                	jne    802373 <get_block_size+0x13>
			return 0;
  80236c:	b8 00 00 00 00       	mov    $0x0,%eax
  802371:	eb 1c                	jmp    80238f <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802373:	8b 45 08             	mov    0x8(%ebp),%eax
  802376:	83 e8 0a             	sub    $0xa,%eax
  802379:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80237c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80237f:	8a 00                	mov    (%eax),%al
  802381:	0f b6 c0             	movzbl %al,%eax
  802384:	ba 01 00 00 00       	mov    $0x1,%edx
  802389:	88 c1                	mov    %al,%cl
  80238b:	d3 e2                	shl    %cl,%edx
  80238d:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80238f:	c9                   	leave  
  802390:	c3                   	ret    

00802391 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802391:	55                   	push   %ebp
  802392:	89 e5                	mov    %esp,%ebp
  802394:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802397:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80239b:	75 0a                	jne    8023a7 <alloc_block+0x16>
			return NULL;
  80239d:	b8 00 00 00 00       	mov    $0x0,%eax
  8023a2:	e9 b7 02 00 00       	jmp    80265e <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8023a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023aa:	83 c0 0a             	add    $0xa,%eax
  8023ad:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8023b0:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8023b7:	eb 03                	jmp    8023bc <alloc_block+0x2b>
		{
			target_level++;
  8023b9:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8023bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023bf:	ba 01 00 00 00       	mov    $0x1,%edx
  8023c4:	88 c1                	mov    %al,%cl
  8023c6:	d3 e2                	shl    %cl,%edx
  8023c8:	89 d0                	mov    %edx,%eax
  8023ca:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8023cd:	72 ea                	jb     8023b9 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8023cf:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023d3:	7e 0a                	jle    8023df <alloc_block+0x4e>
			return NULL;
  8023d5:	b8 00 00 00 00       	mov    $0x0,%eax
  8023da:	e9 7f 02 00 00       	jmp    80265e <alloc_block+0x2cd>

		int current_level = target_level;
  8023df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e2:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023e5:	eb 03                	jmp    8023ea <alloc_block+0x59>
		{
			current_level++;
  8023e7:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8023ea:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023ee:	7f 11                	jg     802401 <alloc_block+0x70>
  8023f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023f3:	c1 e0 04             	shl    $0x4,%eax
  8023f6:	05 60 40 80 00       	add    $0x804060,%eax
  8023fb:	8b 00                	mov    (%eax),%eax
  8023fd:	85 c0                	test   %eax,%eax
  8023ff:	74 e6                	je     8023e7 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802401:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802405:	0f 8e 94 00 00 00    	jle    80249f <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  80240b:	e8 6a f8 ff ff       	call   801c7a <create_buddy_space>
  802410:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802413:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802417:	75 0a                	jne    802423 <alloc_block+0x92>
				return NULL;
  802419:	b8 00 00 00 00       	mov    $0x0,%eax
  80241e:	e9 3b 02 00 00       	jmp    80265e <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802423:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802426:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802429:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80242c:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  80242f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802432:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802436:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80243a:	75 14                	jne    802450 <alloc_block+0xbf>
  80243c:	83 ec 04             	sub    $0x4,%esp
  80243f:	68 fc 36 80 00       	push   $0x8036fc
  802444:	6a 5b                	push   $0x5b
  802446:	68 1f 37 80 00       	push   $0x80371f
  80244b:	e8 30 e4 ff ff       	call   800880 <_panic>
  802450:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802456:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802459:	89 50 02             	mov    %edx,0x2(%eax)
  80245c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80245f:	8b 40 02             	mov    0x2(%eax),%eax
  802462:	85 c0                	test   %eax,%eax
  802464:	74 0d                	je     802473 <alloc_block+0xe2>
  802466:	a1 10 41 80 00       	mov    0x804110,%eax
  80246b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80246e:	89 50 06             	mov    %edx,0x6(%eax)
  802471:	eb 08                	jmp    80247b <alloc_block+0xea>
  802473:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802476:	a3 14 41 80 00       	mov    %eax,0x804114
  80247b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80247e:	a3 10 41 80 00       	mov    %eax,0x804110
  802483:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802486:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80248d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802492:	40                   	inc    %eax
  802493:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802498:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  80249f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a2:	c1 e0 04             	shl    $0x4,%eax
  8024a5:	05 60 40 80 00       	add    $0x804060,%eax
  8024aa:	8b 00                	mov    (%eax),%eax
  8024ac:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8024af:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8024b3:	75 14                	jne    8024c9 <alloc_block+0x138>
  8024b5:	83 ec 04             	sub    $0x4,%esp
  8024b8:	68 37 37 80 00       	push   $0x803737
  8024bd:	6a 60                	push   $0x60
  8024bf:	68 1f 37 80 00       	push   $0x80371f
  8024c4:	e8 b7 e3 ff ff       	call   800880 <_panic>
  8024c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024cc:	8b 40 02             	mov    0x2(%eax),%eax
  8024cf:	85 c0                	test   %eax,%eax
  8024d1:	74 11                	je     8024e4 <alloc_block+0x153>
  8024d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024d6:	8b 40 02             	mov    0x2(%eax),%eax
  8024d9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8024dc:	8b 52 06             	mov    0x6(%edx),%edx
  8024df:	89 50 06             	mov    %edx,0x6(%eax)
  8024e2:	eb 14                	jmp    8024f8 <alloc_block+0x167>
  8024e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024e7:	8b 40 06             	mov    0x6(%eax),%eax
  8024ea:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8024ed:	c1 e2 04             	shl    $0x4,%edx
  8024f0:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8024f6:	89 02                	mov    %eax,(%edx)
  8024f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024fb:	8b 40 06             	mov    0x6(%eax),%eax
  8024fe:	85 c0                	test   %eax,%eax
  802500:	74 11                	je     802513 <alloc_block+0x182>
  802502:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802505:	8b 40 06             	mov    0x6(%eax),%eax
  802508:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80250b:	8b 52 02             	mov    0x2(%edx),%edx
  80250e:	89 50 02             	mov    %edx,0x2(%eax)
  802511:	eb 14                	jmp    802527 <alloc_block+0x196>
  802513:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802516:	8b 40 02             	mov    0x2(%eax),%eax
  802519:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80251c:	c1 e2 04             	shl    $0x4,%edx
  80251f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802525:	89 02                	mov    %eax,(%edx)
  802527:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80252a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802531:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802534:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80253b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80253e:	c1 e0 04             	shl    $0x4,%eax
  802541:	05 6c 40 80 00       	add    $0x80406c,%eax
  802546:	8b 00                	mov    (%eax),%eax
  802548:	8d 50 ff             	lea    -0x1(%eax),%edx
  80254b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80254e:	c1 e0 04             	shl    $0x4,%eax
  802551:	05 6c 40 80 00       	add    $0x80406c,%eax
  802556:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802558:	e9 de 00 00 00       	jmp    80263b <alloc_block+0x2aa>
		{
			current_level--;
  80255d:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802560:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802563:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802566:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802569:	ba 01 00 00 00       	mov    $0x1,%edx
  80256e:	88 c1                	mov    %al,%cl
  802570:	d3 e2                	shl    %cl,%edx
  802572:	89 d0                	mov    %edx,%eax
  802574:	89 c2                	mov    %eax,%edx
  802576:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802579:	01 d0                	add    %edx,%eax
  80257b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80257e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802581:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802584:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802587:	88 c2                	mov    %al,%dl
  802589:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80258c:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  80258e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802591:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802595:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802598:	88 c2                	mov    %al,%dl
  80259a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80259d:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  80259f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025a2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8025a6:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025aa:	75 14                	jne    8025c0 <alloc_block+0x22f>
  8025ac:	83 ec 04             	sub    $0x4,%esp
  8025af:	68 fc 36 80 00       	push   $0x8036fc
  8025b4:	6a 70                	push   $0x70
  8025b6:	68 1f 37 80 00       	push   $0x80371f
  8025bb:	e8 c0 e2 ff ff       	call   800880 <_panic>
  8025c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025c3:	c1 e0 04             	shl    $0x4,%eax
  8025c6:	05 60 40 80 00       	add    $0x804060,%eax
  8025cb:	8b 10                	mov    (%eax),%edx
  8025cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d0:	89 50 02             	mov    %edx,0x2(%eax)
  8025d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d6:	8b 40 02             	mov    0x2(%eax),%eax
  8025d9:	85 c0                	test   %eax,%eax
  8025db:	74 15                	je     8025f2 <alloc_block+0x261>
  8025dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025e0:	c1 e0 04             	shl    $0x4,%eax
  8025e3:	05 60 40 80 00       	add    $0x804060,%eax
  8025e8:	8b 00                	mov    (%eax),%eax
  8025ea:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025ed:	89 50 06             	mov    %edx,0x6(%eax)
  8025f0:	eb 11                	jmp    802603 <alloc_block+0x272>
  8025f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025f5:	c1 e0 04             	shl    $0x4,%eax
  8025f8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802601:	89 02                	mov    %eax,(%edx)
  802603:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802606:	c1 e0 04             	shl    $0x4,%eax
  802609:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80260f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802612:	89 02                	mov    %eax,(%edx)
  802614:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802617:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80261e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802621:	c1 e0 04             	shl    $0x4,%eax
  802624:	05 6c 40 80 00       	add    $0x80406c,%eax
  802629:	8b 00                	mov    (%eax),%eax
  80262b:	8d 50 01             	lea    0x1(%eax),%edx
  80262e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802631:	c1 e0 04             	shl    $0x4,%eax
  802634:	05 6c 40 80 00       	add    $0x80406c,%eax
  802639:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  80263b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80263e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802641:	0f 8f 16 ff ff ff    	jg     80255d <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802647:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80264a:	88 c2                	mov    %al,%dl
  80264c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80264f:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802651:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802654:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802658:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80265b:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  80265e:	c9                   	leave  
  80265f:	c3                   	ret    

00802660 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802660:	55                   	push   %ebp
  802661:	89 e5                	mov    %esp,%ebp
  802663:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802666:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80266a:	0f 84 6e 03 00 00    	je     8029de <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802670:	8b 45 08             	mov    0x8(%ebp),%eax
  802673:	83 e8 0a             	sub    $0xa,%eax
  802676:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802679:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80267c:	8a 40 01             	mov    0x1(%eax),%al
  80267f:	84 c0                	test   %al,%al
  802681:	0f 85 5a 03 00 00    	jne    8029e1 <free_block+0x381>
			return;

		int current_level = block->level;
  802687:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80268a:	8a 00                	mov    (%eax),%al
  80268c:	0f b6 c0             	movzbl %al,%eax
  80268f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802692:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802695:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802699:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80269c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  80269f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a2:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8026a5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026a8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8026ad:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8026b0:	e9 34 01 00 00       	jmp    8027e9 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8026b5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b8:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8026bb:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8026be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026c1:	ba 01 00 00 00       	mov    $0x1,%edx
  8026c6:	88 c1                	mov    %al,%cl
  8026c8:	d3 e2                	shl    %cl,%edx
  8026ca:	89 d0                	mov    %edx,%eax
  8026cc:	33 45 e0             	xor    -0x20(%ebp),%eax
  8026cf:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8026d2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026d5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026d8:	01 d0                	add    %edx,%eax
  8026da:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8026dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026e0:	05 00 10 00 00       	add    $0x1000,%eax
  8026e5:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8026e8:	0f 86 07 01 00 00    	jbe    8027f5 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8026ee:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8026f1:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8026f4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026f7:	8a 40 01             	mov    0x1(%eax),%al
  8026fa:	84 c0                	test   %al,%al
  8026fc:	0f 84 f4 00 00 00    	je     8027f6 <free_block+0x196>
  802702:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802705:	8a 00                	mov    (%eax),%al
  802707:	0f b6 c0             	movzbl %al,%eax
  80270a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80270d:	0f 85 e3 00 00 00    	jne    8027f6 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802713:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802717:	75 17                	jne    802730 <free_block+0xd0>
  802719:	83 ec 04             	sub    $0x4,%esp
  80271c:	68 37 37 80 00       	push   $0x803737
  802721:	68 9f 00 00 00       	push   $0x9f
  802726:	68 1f 37 80 00       	push   $0x80371f
  80272b:	e8 50 e1 ff ff       	call   800880 <_panic>
  802730:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802733:	8b 40 02             	mov    0x2(%eax),%eax
  802736:	85 c0                	test   %eax,%eax
  802738:	74 11                	je     80274b <free_block+0xeb>
  80273a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80273d:	8b 40 02             	mov    0x2(%eax),%eax
  802740:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802743:	8b 52 06             	mov    0x6(%edx),%edx
  802746:	89 50 06             	mov    %edx,0x6(%eax)
  802749:	eb 14                	jmp    80275f <free_block+0xff>
  80274b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80274e:	8b 40 06             	mov    0x6(%eax),%eax
  802751:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802754:	c1 e2 04             	shl    $0x4,%edx
  802757:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80275d:	89 02                	mov    %eax,(%edx)
  80275f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802762:	8b 40 06             	mov    0x6(%eax),%eax
  802765:	85 c0                	test   %eax,%eax
  802767:	74 11                	je     80277a <free_block+0x11a>
  802769:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80276c:	8b 40 06             	mov    0x6(%eax),%eax
  80276f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802772:	8b 52 02             	mov    0x2(%edx),%edx
  802775:	89 50 02             	mov    %edx,0x2(%eax)
  802778:	eb 14                	jmp    80278e <free_block+0x12e>
  80277a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80277d:	8b 40 02             	mov    0x2(%eax),%eax
  802780:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802783:	c1 e2 04             	shl    $0x4,%edx
  802786:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80278c:	89 02                	mov    %eax,(%edx)
  80278e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802791:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802798:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80279b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027a5:	c1 e0 04             	shl    $0x4,%eax
  8027a8:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027ad:	8b 00                	mov    (%eax),%eax
  8027af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b5:	c1 e0 04             	shl    $0x4,%eax
  8027b8:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027bd:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8027bf:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8027c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c5:	39 c2                	cmp    %eax,%edx
  8027c7:	73 06                	jae    8027cf <free_block+0x16f>
				{
					block = buddy;
  8027c9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8027cf:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8027d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027d5:	88 c2                	mov    %al,%dl
  8027d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027da:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8027dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027df:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8027e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8027e9:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8027ed:	0f 8e c2 fe ff ff    	jle    8026b5 <free_block+0x55>
  8027f3:	eb 01                	jmp    8027f6 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8027f5:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8027f6:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8027fa:	0f 85 44 01 00 00    	jne    802944 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802800:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802803:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802806:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802809:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80280c:	80 f4 08             	xor    $0x8,%ah
  80280f:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802812:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802815:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802818:	01 d0                	add    %edx,%eax
  80281a:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80281d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802820:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802823:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802826:	8a 40 01             	mov    0x1(%eax),%al
  802829:	84 c0                	test   %al,%al
  80282b:	0f 84 a9 00 00 00    	je     8028da <free_block+0x27a>
  802831:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802834:	8a 00                	mov    (%eax),%al
  802836:	3c 0b                	cmp    $0xb,%al
  802838:	0f 85 9c 00 00 00    	jne    8028da <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  80283e:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802842:	75 17                	jne    80285b <free_block+0x1fb>
  802844:	83 ec 04             	sub    $0x4,%esp
  802847:	68 37 37 80 00       	push   $0x803737
  80284c:	68 bb 00 00 00       	push   $0xbb
  802851:	68 1f 37 80 00       	push   $0x80371f
  802856:	e8 25 e0 ff ff       	call   800880 <_panic>
  80285b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80285e:	8b 40 02             	mov    0x2(%eax),%eax
  802861:	85 c0                	test   %eax,%eax
  802863:	74 11                	je     802876 <free_block+0x216>
  802865:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802868:	8b 40 02             	mov    0x2(%eax),%eax
  80286b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80286e:	8b 52 06             	mov    0x6(%edx),%edx
  802871:	89 50 06             	mov    %edx,0x6(%eax)
  802874:	eb 0b                	jmp    802881 <free_block+0x221>
  802876:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802879:	8b 40 06             	mov    0x6(%eax),%eax
  80287c:	a3 14 41 80 00       	mov    %eax,0x804114
  802881:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802884:	8b 40 06             	mov    0x6(%eax),%eax
  802887:	85 c0                	test   %eax,%eax
  802889:	74 11                	je     80289c <free_block+0x23c>
  80288b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80288e:	8b 40 06             	mov    0x6(%eax),%eax
  802891:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802894:	8b 52 02             	mov    0x2(%edx),%edx
  802897:	89 50 02             	mov    %edx,0x2(%eax)
  80289a:	eb 0b                	jmp    8028a7 <free_block+0x247>
  80289c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80289f:	8b 40 02             	mov    0x2(%eax),%eax
  8028a2:	a3 10 41 80 00       	mov    %eax,0x804110
  8028a7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028aa:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028b1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8028b4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028bb:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028c0:	48                   	dec    %eax
  8028c1:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8028c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028c9:	83 ec 0c             	sub    $0xc,%esp
  8028cc:	50                   	push   %eax
  8028cd:	e8 c2 f3 ff ff       	call   801c94 <delete_buddy_space>
  8028d2:	83 c4 10             	add    $0x10,%esp
  8028d5:	e9 08 01 00 00       	jmp    8029e2 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8028da:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8028de:	75 17                	jne    8028f7 <free_block+0x297>
  8028e0:	83 ec 04             	sub    $0x4,%esp
  8028e3:	68 58 37 80 00       	push   $0x803758
  8028e8:	68 c0 00 00 00       	push   $0xc0
  8028ed:	68 1f 37 80 00       	push   $0x80371f
  8028f2:	e8 89 df ff ff       	call   800880 <_panic>
  8028f7:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8028fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802900:	89 50 06             	mov    %edx,0x6(%eax)
  802903:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802906:	8b 40 06             	mov    0x6(%eax),%eax
  802909:	85 c0                	test   %eax,%eax
  80290b:	74 0d                	je     80291a <free_block+0x2ba>
  80290d:	a1 14 41 80 00       	mov    0x804114,%eax
  802912:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802915:	89 50 02             	mov    %edx,0x2(%eax)
  802918:	eb 08                	jmp    802922 <free_block+0x2c2>
  80291a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291d:	a3 10 41 80 00       	mov    %eax,0x804110
  802922:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802925:	a3 14 41 80 00       	mov    %eax,0x804114
  80292a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802934:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802939:	40                   	inc    %eax
  80293a:	a3 1c 41 80 00       	mov    %eax,0x80411c
  80293f:	e9 9e 00 00 00       	jmp    8029e2 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802944:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802948:	75 17                	jne    802961 <free_block+0x301>
  80294a:	83 ec 04             	sub    $0x4,%esp
  80294d:	68 58 37 80 00       	push   $0x803758
  802952:	68 c5 00 00 00       	push   $0xc5
  802957:	68 1f 37 80 00       	push   $0x80371f
  80295c:	e8 1f df ff ff       	call   800880 <_panic>
  802961:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802964:	c1 e0 04             	shl    $0x4,%eax
  802967:	05 64 40 80 00       	add    $0x804064,%eax
  80296c:	8b 10                	mov    (%eax),%edx
  80296e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802971:	89 50 06             	mov    %edx,0x6(%eax)
  802974:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802977:	8b 40 06             	mov    0x6(%eax),%eax
  80297a:	85 c0                	test   %eax,%eax
  80297c:	74 15                	je     802993 <free_block+0x333>
  80297e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802981:	c1 e0 04             	shl    $0x4,%eax
  802984:	05 64 40 80 00       	add    $0x804064,%eax
  802989:	8b 00                	mov    (%eax),%eax
  80298b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80298e:	89 50 02             	mov    %edx,0x2(%eax)
  802991:	eb 11                	jmp    8029a4 <free_block+0x344>
  802993:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802996:	c1 e0 04             	shl    $0x4,%eax
  802999:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80299f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a2:	89 02                	mov    %eax,(%edx)
  8029a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a7:	c1 e0 04             	shl    $0x4,%eax
  8029aa:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8029b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b3:	89 02                	mov    %eax,(%edx)
  8029b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c2:	c1 e0 04             	shl    $0x4,%eax
  8029c5:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029ca:	8b 00                	mov    (%eax),%eax
  8029cc:	8d 50 01             	lea    0x1(%eax),%edx
  8029cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d2:	c1 e0 04             	shl    $0x4,%eax
  8029d5:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029da:	89 10                	mov    %edx,(%eax)
  8029dc:	eb 04                	jmp    8029e2 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8029de:	90                   	nop
  8029df:	eb 01                	jmp    8029e2 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8029e1:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8029e2:	c9                   	leave  
  8029e3:	c3                   	ret    

008029e4 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029e4:	55                   	push   %ebp
  8029e5:	89 e5                	mov    %esp,%ebp
  8029e7:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029ea:	83 ec 04             	sub    $0x4,%esp
  8029ed:	68 7c 37 80 00       	push   $0x80377c
  8029f2:	68 d6 00 00 00       	push   $0xd6
  8029f7:	68 1f 37 80 00       	push   $0x80371f
  8029fc:	e8 7f de ff ff       	call   800880 <_panic>
  802a01:	66 90                	xchg   %ax,%ax
  802a03:	90                   	nop

00802a04 <__udivdi3>:
  802a04:	55                   	push   %ebp
  802a05:	57                   	push   %edi
  802a06:	56                   	push   %esi
  802a07:	53                   	push   %ebx
  802a08:	83 ec 1c             	sub    $0x1c,%esp
  802a0b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802a0f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802a13:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a17:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802a1b:	89 ca                	mov    %ecx,%edx
  802a1d:	89 f8                	mov    %edi,%eax
  802a1f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802a23:	85 f6                	test   %esi,%esi
  802a25:	75 2d                	jne    802a54 <__udivdi3+0x50>
  802a27:	39 cf                	cmp    %ecx,%edi
  802a29:	77 65                	ja     802a90 <__udivdi3+0x8c>
  802a2b:	89 fd                	mov    %edi,%ebp
  802a2d:	85 ff                	test   %edi,%edi
  802a2f:	75 0b                	jne    802a3c <__udivdi3+0x38>
  802a31:	b8 01 00 00 00       	mov    $0x1,%eax
  802a36:	31 d2                	xor    %edx,%edx
  802a38:	f7 f7                	div    %edi
  802a3a:	89 c5                	mov    %eax,%ebp
  802a3c:	31 d2                	xor    %edx,%edx
  802a3e:	89 c8                	mov    %ecx,%eax
  802a40:	f7 f5                	div    %ebp
  802a42:	89 c1                	mov    %eax,%ecx
  802a44:	89 d8                	mov    %ebx,%eax
  802a46:	f7 f5                	div    %ebp
  802a48:	89 cf                	mov    %ecx,%edi
  802a4a:	89 fa                	mov    %edi,%edx
  802a4c:	83 c4 1c             	add    $0x1c,%esp
  802a4f:	5b                   	pop    %ebx
  802a50:	5e                   	pop    %esi
  802a51:	5f                   	pop    %edi
  802a52:	5d                   	pop    %ebp
  802a53:	c3                   	ret    
  802a54:	39 ce                	cmp    %ecx,%esi
  802a56:	77 28                	ja     802a80 <__udivdi3+0x7c>
  802a58:	0f bd fe             	bsr    %esi,%edi
  802a5b:	83 f7 1f             	xor    $0x1f,%edi
  802a5e:	75 40                	jne    802aa0 <__udivdi3+0x9c>
  802a60:	39 ce                	cmp    %ecx,%esi
  802a62:	72 0a                	jb     802a6e <__udivdi3+0x6a>
  802a64:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802a68:	0f 87 9e 00 00 00    	ja     802b0c <__udivdi3+0x108>
  802a6e:	b8 01 00 00 00       	mov    $0x1,%eax
  802a73:	89 fa                	mov    %edi,%edx
  802a75:	83 c4 1c             	add    $0x1c,%esp
  802a78:	5b                   	pop    %ebx
  802a79:	5e                   	pop    %esi
  802a7a:	5f                   	pop    %edi
  802a7b:	5d                   	pop    %ebp
  802a7c:	c3                   	ret    
  802a7d:	8d 76 00             	lea    0x0(%esi),%esi
  802a80:	31 ff                	xor    %edi,%edi
  802a82:	31 c0                	xor    %eax,%eax
  802a84:	89 fa                	mov    %edi,%edx
  802a86:	83 c4 1c             	add    $0x1c,%esp
  802a89:	5b                   	pop    %ebx
  802a8a:	5e                   	pop    %esi
  802a8b:	5f                   	pop    %edi
  802a8c:	5d                   	pop    %ebp
  802a8d:	c3                   	ret    
  802a8e:	66 90                	xchg   %ax,%ax
  802a90:	89 d8                	mov    %ebx,%eax
  802a92:	f7 f7                	div    %edi
  802a94:	31 ff                	xor    %edi,%edi
  802a96:	89 fa                	mov    %edi,%edx
  802a98:	83 c4 1c             	add    $0x1c,%esp
  802a9b:	5b                   	pop    %ebx
  802a9c:	5e                   	pop    %esi
  802a9d:	5f                   	pop    %edi
  802a9e:	5d                   	pop    %ebp
  802a9f:	c3                   	ret    
  802aa0:	bd 20 00 00 00       	mov    $0x20,%ebp
  802aa5:	89 eb                	mov    %ebp,%ebx
  802aa7:	29 fb                	sub    %edi,%ebx
  802aa9:	89 f9                	mov    %edi,%ecx
  802aab:	d3 e6                	shl    %cl,%esi
  802aad:	89 c5                	mov    %eax,%ebp
  802aaf:	88 d9                	mov    %bl,%cl
  802ab1:	d3 ed                	shr    %cl,%ebp
  802ab3:	89 e9                	mov    %ebp,%ecx
  802ab5:	09 f1                	or     %esi,%ecx
  802ab7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802abb:	89 f9                	mov    %edi,%ecx
  802abd:	d3 e0                	shl    %cl,%eax
  802abf:	89 c5                	mov    %eax,%ebp
  802ac1:	89 d6                	mov    %edx,%esi
  802ac3:	88 d9                	mov    %bl,%cl
  802ac5:	d3 ee                	shr    %cl,%esi
  802ac7:	89 f9                	mov    %edi,%ecx
  802ac9:	d3 e2                	shl    %cl,%edx
  802acb:	8b 44 24 08          	mov    0x8(%esp),%eax
  802acf:	88 d9                	mov    %bl,%cl
  802ad1:	d3 e8                	shr    %cl,%eax
  802ad3:	09 c2                	or     %eax,%edx
  802ad5:	89 d0                	mov    %edx,%eax
  802ad7:	89 f2                	mov    %esi,%edx
  802ad9:	f7 74 24 0c          	divl   0xc(%esp)
  802add:	89 d6                	mov    %edx,%esi
  802adf:	89 c3                	mov    %eax,%ebx
  802ae1:	f7 e5                	mul    %ebp
  802ae3:	39 d6                	cmp    %edx,%esi
  802ae5:	72 19                	jb     802b00 <__udivdi3+0xfc>
  802ae7:	74 0b                	je     802af4 <__udivdi3+0xf0>
  802ae9:	89 d8                	mov    %ebx,%eax
  802aeb:	31 ff                	xor    %edi,%edi
  802aed:	e9 58 ff ff ff       	jmp    802a4a <__udivdi3+0x46>
  802af2:	66 90                	xchg   %ax,%ax
  802af4:	8b 54 24 08          	mov    0x8(%esp),%edx
  802af8:	89 f9                	mov    %edi,%ecx
  802afa:	d3 e2                	shl    %cl,%edx
  802afc:	39 c2                	cmp    %eax,%edx
  802afe:	73 e9                	jae    802ae9 <__udivdi3+0xe5>
  802b00:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802b03:	31 ff                	xor    %edi,%edi
  802b05:	e9 40 ff ff ff       	jmp    802a4a <__udivdi3+0x46>
  802b0a:	66 90                	xchg   %ax,%ax
  802b0c:	31 c0                	xor    %eax,%eax
  802b0e:	e9 37 ff ff ff       	jmp    802a4a <__udivdi3+0x46>
  802b13:	90                   	nop

00802b14 <__umoddi3>:
  802b14:	55                   	push   %ebp
  802b15:	57                   	push   %edi
  802b16:	56                   	push   %esi
  802b17:	53                   	push   %ebx
  802b18:	83 ec 1c             	sub    $0x1c,%esp
  802b1b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802b1f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802b23:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802b27:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802b2b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802b2f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802b33:	89 f3                	mov    %esi,%ebx
  802b35:	89 fa                	mov    %edi,%edx
  802b37:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802b3b:	89 34 24             	mov    %esi,(%esp)
  802b3e:	85 c0                	test   %eax,%eax
  802b40:	75 1a                	jne    802b5c <__umoddi3+0x48>
  802b42:	39 f7                	cmp    %esi,%edi
  802b44:	0f 86 a2 00 00 00    	jbe    802bec <__umoddi3+0xd8>
  802b4a:	89 c8                	mov    %ecx,%eax
  802b4c:	89 f2                	mov    %esi,%edx
  802b4e:	f7 f7                	div    %edi
  802b50:	89 d0                	mov    %edx,%eax
  802b52:	31 d2                	xor    %edx,%edx
  802b54:	83 c4 1c             	add    $0x1c,%esp
  802b57:	5b                   	pop    %ebx
  802b58:	5e                   	pop    %esi
  802b59:	5f                   	pop    %edi
  802b5a:	5d                   	pop    %ebp
  802b5b:	c3                   	ret    
  802b5c:	39 f0                	cmp    %esi,%eax
  802b5e:	0f 87 ac 00 00 00    	ja     802c10 <__umoddi3+0xfc>
  802b64:	0f bd e8             	bsr    %eax,%ebp
  802b67:	83 f5 1f             	xor    $0x1f,%ebp
  802b6a:	0f 84 ac 00 00 00    	je     802c1c <__umoddi3+0x108>
  802b70:	bf 20 00 00 00       	mov    $0x20,%edi
  802b75:	29 ef                	sub    %ebp,%edi
  802b77:	89 fe                	mov    %edi,%esi
  802b79:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802b7d:	89 e9                	mov    %ebp,%ecx
  802b7f:	d3 e0                	shl    %cl,%eax
  802b81:	89 d7                	mov    %edx,%edi
  802b83:	89 f1                	mov    %esi,%ecx
  802b85:	d3 ef                	shr    %cl,%edi
  802b87:	09 c7                	or     %eax,%edi
  802b89:	89 e9                	mov    %ebp,%ecx
  802b8b:	d3 e2                	shl    %cl,%edx
  802b8d:	89 14 24             	mov    %edx,(%esp)
  802b90:	89 d8                	mov    %ebx,%eax
  802b92:	d3 e0                	shl    %cl,%eax
  802b94:	89 c2                	mov    %eax,%edx
  802b96:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b9a:	d3 e0                	shl    %cl,%eax
  802b9c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802ba0:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ba4:	89 f1                	mov    %esi,%ecx
  802ba6:	d3 e8                	shr    %cl,%eax
  802ba8:	09 d0                	or     %edx,%eax
  802baa:	d3 eb                	shr    %cl,%ebx
  802bac:	89 da                	mov    %ebx,%edx
  802bae:	f7 f7                	div    %edi
  802bb0:	89 d3                	mov    %edx,%ebx
  802bb2:	f7 24 24             	mull   (%esp)
  802bb5:	89 c6                	mov    %eax,%esi
  802bb7:	89 d1                	mov    %edx,%ecx
  802bb9:	39 d3                	cmp    %edx,%ebx
  802bbb:	0f 82 87 00 00 00    	jb     802c48 <__umoddi3+0x134>
  802bc1:	0f 84 91 00 00 00    	je     802c58 <__umoddi3+0x144>
  802bc7:	8b 54 24 04          	mov    0x4(%esp),%edx
  802bcb:	29 f2                	sub    %esi,%edx
  802bcd:	19 cb                	sbb    %ecx,%ebx
  802bcf:	89 d8                	mov    %ebx,%eax
  802bd1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802bd5:	d3 e0                	shl    %cl,%eax
  802bd7:	89 e9                	mov    %ebp,%ecx
  802bd9:	d3 ea                	shr    %cl,%edx
  802bdb:	09 d0                	or     %edx,%eax
  802bdd:	89 e9                	mov    %ebp,%ecx
  802bdf:	d3 eb                	shr    %cl,%ebx
  802be1:	89 da                	mov    %ebx,%edx
  802be3:	83 c4 1c             	add    $0x1c,%esp
  802be6:	5b                   	pop    %ebx
  802be7:	5e                   	pop    %esi
  802be8:	5f                   	pop    %edi
  802be9:	5d                   	pop    %ebp
  802bea:	c3                   	ret    
  802beb:	90                   	nop
  802bec:	89 fd                	mov    %edi,%ebp
  802bee:	85 ff                	test   %edi,%edi
  802bf0:	75 0b                	jne    802bfd <__umoddi3+0xe9>
  802bf2:	b8 01 00 00 00       	mov    $0x1,%eax
  802bf7:	31 d2                	xor    %edx,%edx
  802bf9:	f7 f7                	div    %edi
  802bfb:	89 c5                	mov    %eax,%ebp
  802bfd:	89 f0                	mov    %esi,%eax
  802bff:	31 d2                	xor    %edx,%edx
  802c01:	f7 f5                	div    %ebp
  802c03:	89 c8                	mov    %ecx,%eax
  802c05:	f7 f5                	div    %ebp
  802c07:	89 d0                	mov    %edx,%eax
  802c09:	e9 44 ff ff ff       	jmp    802b52 <__umoddi3+0x3e>
  802c0e:	66 90                	xchg   %ax,%ax
  802c10:	89 c8                	mov    %ecx,%eax
  802c12:	89 f2                	mov    %esi,%edx
  802c14:	83 c4 1c             	add    $0x1c,%esp
  802c17:	5b                   	pop    %ebx
  802c18:	5e                   	pop    %esi
  802c19:	5f                   	pop    %edi
  802c1a:	5d                   	pop    %ebp
  802c1b:	c3                   	ret    
  802c1c:	3b 04 24             	cmp    (%esp),%eax
  802c1f:	72 06                	jb     802c27 <__umoddi3+0x113>
  802c21:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802c25:	77 0f                	ja     802c36 <__umoddi3+0x122>
  802c27:	89 f2                	mov    %esi,%edx
  802c29:	29 f9                	sub    %edi,%ecx
  802c2b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802c2f:	89 14 24             	mov    %edx,(%esp)
  802c32:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802c36:	8b 44 24 04          	mov    0x4(%esp),%eax
  802c3a:	8b 14 24             	mov    (%esp),%edx
  802c3d:	83 c4 1c             	add    $0x1c,%esp
  802c40:	5b                   	pop    %ebx
  802c41:	5e                   	pop    %esi
  802c42:	5f                   	pop    %edi
  802c43:	5d                   	pop    %ebp
  802c44:	c3                   	ret    
  802c45:	8d 76 00             	lea    0x0(%esi),%esi
  802c48:	2b 04 24             	sub    (%esp),%eax
  802c4b:	19 fa                	sbb    %edi,%edx
  802c4d:	89 d1                	mov    %edx,%ecx
  802c4f:	89 c6                	mov    %eax,%esi
  802c51:	e9 71 ff ff ff       	jmp    802bc7 <__umoddi3+0xb3>
  802c56:	66 90                	xchg   %ax,%ax
  802c58:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802c5c:	72 ea                	jb     802c48 <__umoddi3+0x134>
  802c5e:	89 d9                	mov    %ebx,%ecx
  802c60:	e9 62 ff ff ff       	jmp    802bc7 <__umoddi3+0xb3>
