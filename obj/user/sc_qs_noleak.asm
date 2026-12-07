
obj/user/sc_qs_noleak:     file format elf32-i386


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
  800031:	e8 b1 05 00 00       	call   8005e7 <libmain>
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
	char Line[255] ;
	char Chose ;
	do
	{
		int NumOfElements = 200000 ;
  800041:	c7 45 f4 40 0d 03 00 	movl   $0x30d40,-0xc(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  800048:	e8 c1 21 00 00       	call   80220e <sys_lock_cons>
		{
			cprintf("\n");
  80004d:	83 ec 0c             	sub    $0xc,%esp
  800050:	68 c0 30 80 00       	push   $0x8030c0
  800055:	e8 d7 0a 00 00       	call   800b31 <cprintf>
  80005a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80005d:	83 ec 0c             	sub    $0xc,%esp
  800060:	68 c2 30 80 00       	push   $0x8030c2
  800065:	e8 c7 0a 00 00       	call   800b31 <cprintf>
  80006a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  80006d:	83 ec 0c             	sub    $0xc,%esp
  800070:	68 db 30 80 00       	push   $0x8030db
  800075:	e8 b7 0a 00 00       	call   800b31 <cprintf>
  80007a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007d:	83 ec 0c             	sub    $0xc,%esp
  800080:	68 c2 30 80 00       	push   $0x8030c2
  800085:	e8 a7 0a 00 00       	call   800b31 <cprintf>
  80008a:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  80008d:	83 ec 0c             	sub    $0xc,%esp
  800090:	68 c0 30 80 00       	push   $0x8030c0
  800095:	e8 97 0a 00 00       	call   800b31 <cprintf>
  80009a:	83 c4 10             	add    $0x10,%esp

			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 f4 30 80 00       	push   $0x8030f4
  8000a8:	e8 84 0a 00 00       	call   800b31 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 18 31 80 00       	push   $0x803118
  8000b8:	e8 74 0a 00 00       	call   800b31 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 3a 31 80 00       	push   $0x80313a
  8000c8:	e8 64 0a 00 00       	call   800b31 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 48 31 80 00       	push   $0x803148
  8000d8:	e8 54 0a 00 00       	call   800b31 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 57 31 80 00       	push   $0x803157
  8000e8:	e8 44 0a 00 00       	call   800b31 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 67 31 80 00       	push   $0x803167
  8000f8:	e8 34 0a 00 00       	call   800b31 <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
				Chose = 'c' ;
  800100:	c6 45 f3 63          	movb   $0x63,-0xd(%ebp)
				cputchar(Chose);
  800104:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 94 04 00 00       	call   8005a5 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 87 04 00 00       	call   8005a5 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f3 61          	cmpb   $0x61,-0xd(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f3 62          	cmpb   $0x62,-0xd(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f3 63          	cmpb   $0x63,-0xd(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		}
		sys_unlock_cons();
  800133:	e8 f0 20 00 00       	call   802228 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 73 1a 00 00       	call   801bba <malloc>
  800147:	83 c4 10             	add    $0x10,%esp
  80014a:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  80014d:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800151:	83 f8 62             	cmp    $0x62,%eax
  800154:	74 1d                	je     800173 <_main+0x13b>
  800156:	83 f8 63             	cmp    $0x63,%eax
  800159:	74 2b                	je     800186 <_main+0x14e>
  80015b:	83 f8 61             	cmp    $0x61,%eax
  80015e:	75 39                	jne    800199 <_main+0x161>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800160:	83 ec 08             	sub    $0x8,%esp
  800163:	ff 75 f4             	pushl  -0xc(%ebp)
  800166:	ff 75 ec             	pushl  -0x14(%ebp)
  800169:	e8 f2 02 00 00       	call   800460 <InitializeAscending>
  80016e:	83 c4 10             	add    $0x10,%esp
			break ;
  800171:	eb 37                	jmp    8001aa <_main+0x172>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 f4             	pushl  -0xc(%ebp)
  800179:	ff 75 ec             	pushl  -0x14(%ebp)
  80017c:	e8 10 03 00 00       	call   800491 <InitializeIdentical>
  800181:	83 c4 10             	add    $0x10,%esp
			break ;
  800184:	eb 24                	jmp    8001aa <_main+0x172>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	ff 75 f4             	pushl  -0xc(%ebp)
  80018c:	ff 75 ec             	pushl  -0x14(%ebp)
  80018f:	e8 32 03 00 00       	call   8004c6 <InitializeSemiRandom>
  800194:	83 c4 10             	add    $0x10,%esp
			break ;
  800197:	eb 11                	jmp    8001aa <_main+0x172>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	ff 75 f4             	pushl  -0xc(%ebp)
  80019f:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a2:	e8 1f 03 00 00       	call   8004c6 <InitializeSemiRandom>
  8001a7:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001aa:	83 ec 08             	sub    $0x8,%esp
  8001ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8001b0:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b3:	e8 ed 00 00 00       	call   8002a5 <QuickSort>
  8001b8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001bb:	e8 4e 20 00 00       	call   80220e <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 70 31 80 00       	push   $0x803170
  8001c8:	e8 64 09 00 00       	call   800b31 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001d0:	e8 53 20 00 00       	call   802228 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8001db:	ff 75 ec             	pushl  -0x14(%ebp)
  8001de:	e8 d3 01 00 00       	call   8003b6 <CheckSorted>
  8001e3:	83 c4 10             	add    $0x10,%esp
  8001e6:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001e9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ed:	75 14                	jne    800203 <_main+0x1cb>
  8001ef:	83 ec 04             	sub    $0x4,%esp
  8001f2:	68 a4 31 80 00       	push   $0x8031a4
  8001f7:	6a 4c                	push   $0x4c
  8001f9:	68 c6 31 80 00       	push   $0x8031c6
  8001fe:	e8 60 06 00 00       	call   800863 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 06 20 00 00       	call   80220e <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 dc 31 80 00       	push   $0x8031dc
  800210:	e8 1c 09 00 00       	call   800b31 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 10 32 80 00       	push   $0x803210
  800220:	e8 0c 09 00 00       	call   800b31 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 44 32 80 00       	push   $0x803244
  800230:	e8 fc 08 00 00       	call   800b31 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800238:	e8 eb 1f 00 00       	call   802228 <sys_unlock_cons>

		}

		free(Elements) ;
  80023d:	83 ec 0c             	sub    $0xc,%esp
  800240:	ff 75 ec             	pushl  -0x14(%ebp)
  800243:	e8 fa 1b 00 00       	call   801e42 <free>
  800248:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024b:	e8 be 1f 00 00       	call   80220e <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 76 32 80 00       	push   $0x803276
  800258:	e8 d4 08 00 00       	call   800b31 <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800260:	c6 45 f3 6e          	movb   $0x6e,-0xd(%ebp)
			cputchar(Chose);
  800264:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800268:	83 ec 0c             	sub    $0xc,%esp
  80026b:	50                   	push   %eax
  80026c:	e8 34 03 00 00       	call   8005a5 <cputchar>
  800271:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800274:	83 ec 0c             	sub    $0xc,%esp
  800277:	6a 0a                	push   $0xa
  800279:	e8 27 03 00 00       	call   8005a5 <cputchar>
  80027e:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800281:	83 ec 0c             	sub    $0xc,%esp
  800284:	6a 0a                	push   $0xa
  800286:	e8 1a 03 00 00       	call   8005a5 <cputchar>
  80028b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80028e:	e8 95 1f 00 00       	call   802228 <sys_unlock_cons>

	} while (Chose == 'y');
  800293:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800297:	0f 84 a4 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80029d:	e8 ec 22 00 00       	call   80258e <inctst>
}
  8002a2:	90                   	nop
  8002a3:	c9                   	leave  
  8002a4:	c3                   	ret    

008002a5 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  8002a5:	55                   	push   %ebp
  8002a6:	89 e5                	mov    %esp,%ebp
  8002a8:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  8002ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002ae:	48                   	dec    %eax
  8002af:	50                   	push   %eax
  8002b0:	6a 00                	push   $0x0
  8002b2:	ff 75 0c             	pushl  0xc(%ebp)
  8002b5:	ff 75 08             	pushl  0x8(%ebp)
  8002b8:	e8 06 00 00 00       	call   8002c3 <QSort>
  8002bd:	83 c4 10             	add    $0x10,%esp
}
  8002c0:	90                   	nop
  8002c1:	c9                   	leave  
  8002c2:	c3                   	ret    

008002c3 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002c3:	55                   	push   %ebp
  8002c4:	89 e5                	mov    %esp,%ebp
  8002c6:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8002cc:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002cf:	0f 8d de 00 00 00    	jge    8003b3 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8002d8:	40                   	inc    %eax
  8002d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8002df:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002e2:	e9 80 00 00 00       	jmp    800367 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  8002e7:	ff 45 f4             	incl   -0xc(%ebp)
  8002ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002ed:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002f0:	7f 2b                	jg     80031d <QSort+0x5a>
  8002f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8002f5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ff:	01 d0                	add    %edx,%eax
  800301:	8b 10                	mov    (%eax),%edx
  800303:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800306:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80030d:	8b 45 08             	mov    0x8(%ebp),%eax
  800310:	01 c8                	add    %ecx,%eax
  800312:	8b 00                	mov    (%eax),%eax
  800314:	39 c2                	cmp    %eax,%edx
  800316:	7d cf                	jge    8002e7 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  800318:	eb 03                	jmp    80031d <QSort+0x5a>
  80031a:	ff 4d f0             	decl   -0x10(%ebp)
  80031d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800320:	3b 45 10             	cmp    0x10(%ebp),%eax
  800323:	7e 26                	jle    80034b <QSort+0x88>
  800325:	8b 45 10             	mov    0x10(%ebp),%eax
  800328:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80032f:	8b 45 08             	mov    0x8(%ebp),%eax
  800332:	01 d0                	add    %edx,%eax
  800334:	8b 10                	mov    (%eax),%edx
  800336:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800339:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800340:	8b 45 08             	mov    0x8(%ebp),%eax
  800343:	01 c8                	add    %ecx,%eax
  800345:	8b 00                	mov    (%eax),%eax
  800347:	39 c2                	cmp    %eax,%edx
  800349:	7e cf                	jle    80031a <QSort+0x57>

		if (i <= j)
  80034b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80034e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800351:	7f 14                	jg     800367 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800353:	83 ec 04             	sub    $0x4,%esp
  800356:	ff 75 f0             	pushl  -0x10(%ebp)
  800359:	ff 75 f4             	pushl  -0xc(%ebp)
  80035c:	ff 75 08             	pushl  0x8(%ebp)
  80035f:	e8 a9 00 00 00       	call   80040d <Swap>
  800364:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800367:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80036a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80036d:	0f 8e 77 ff ff ff    	jle    8002ea <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800373:	83 ec 04             	sub    $0x4,%esp
  800376:	ff 75 f0             	pushl  -0x10(%ebp)
  800379:	ff 75 10             	pushl  0x10(%ebp)
  80037c:	ff 75 08             	pushl  0x8(%ebp)
  80037f:	e8 89 00 00 00       	call   80040d <Swap>
  800384:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  800387:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80038a:	48                   	dec    %eax
  80038b:	50                   	push   %eax
  80038c:	ff 75 10             	pushl  0x10(%ebp)
  80038f:	ff 75 0c             	pushl  0xc(%ebp)
  800392:	ff 75 08             	pushl  0x8(%ebp)
  800395:	e8 29 ff ff ff       	call   8002c3 <QSort>
  80039a:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  80039d:	ff 75 14             	pushl  0x14(%ebp)
  8003a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8003a3:	ff 75 0c             	pushl  0xc(%ebp)
  8003a6:	ff 75 08             	pushl  0x8(%ebp)
  8003a9:	e8 15 ff ff ff       	call   8002c3 <QSort>
  8003ae:	83 c4 10             	add    $0x10,%esp
  8003b1:	eb 01                	jmp    8003b4 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003b3:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003b4:	c9                   	leave  
  8003b5:	c3                   	ret    

008003b6 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003b6:	55                   	push   %ebp
  8003b7:	89 e5                	mov    %esp,%ebp
  8003b9:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003bc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003c3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003ca:	eb 33                	jmp    8003ff <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003cf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d9:	01 d0                	add    %edx,%eax
  8003db:	8b 10                	mov    (%eax),%edx
  8003dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003e0:	40                   	inc    %eax
  8003e1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003eb:	01 c8                	add    %ecx,%eax
  8003ed:	8b 00                	mov    (%eax),%eax
  8003ef:	39 c2                	cmp    %eax,%edx
  8003f1:	7e 09                	jle    8003fc <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8003f3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8003fa:	eb 0c                	jmp    800408 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003fc:	ff 45 f8             	incl   -0x8(%ebp)
  8003ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800402:	48                   	dec    %eax
  800403:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800406:	7f c4                	jg     8003cc <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800408:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80040b:	c9                   	leave  
  80040c:	c3                   	ret    

0080040d <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80040d:	55                   	push   %ebp
  80040e:	89 e5                	mov    %esp,%ebp
  800410:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800413:	8b 45 0c             	mov    0xc(%ebp),%eax
  800416:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041d:	8b 45 08             	mov    0x8(%ebp),%eax
  800420:	01 d0                	add    %edx,%eax
  800422:	8b 00                	mov    (%eax),%eax
  800424:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800427:	8b 45 0c             	mov    0xc(%ebp),%eax
  80042a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800431:	8b 45 08             	mov    0x8(%ebp),%eax
  800434:	01 c2                	add    %eax,%edx
  800436:	8b 45 10             	mov    0x10(%ebp),%eax
  800439:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800440:	8b 45 08             	mov    0x8(%ebp),%eax
  800443:	01 c8                	add    %ecx,%eax
  800445:	8b 00                	mov    (%eax),%eax
  800447:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800449:	8b 45 10             	mov    0x10(%ebp),%eax
  80044c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800453:	8b 45 08             	mov    0x8(%ebp),%eax
  800456:	01 c2                	add    %eax,%edx
  800458:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80045b:	89 02                	mov    %eax,(%edx)
}
  80045d:	90                   	nop
  80045e:	c9                   	leave  
  80045f:	c3                   	ret    

00800460 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800460:	55                   	push   %ebp
  800461:	89 e5                	mov    %esp,%ebp
  800463:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800466:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80046d:	eb 17                	jmp    800486 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80046f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800472:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800479:	8b 45 08             	mov    0x8(%ebp),%eax
  80047c:	01 c2                	add    %eax,%edx
  80047e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800481:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800483:	ff 45 fc             	incl   -0x4(%ebp)
  800486:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800489:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80048c:	7c e1                	jl     80046f <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80048e:	90                   	nop
  80048f:	c9                   	leave  
  800490:	c3                   	ret    

00800491 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800491:	55                   	push   %ebp
  800492:	89 e5                	mov    %esp,%ebp
  800494:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800497:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80049e:	eb 1b                	jmp    8004bb <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8004a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ad:	01 c2                	add    %eax,%edx
  8004af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b2:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004b5:	48                   	dec    %eax
  8004b6:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004b8:	ff 45 fc             	incl   -0x4(%ebp)
  8004bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004be:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004c1:	7c dd                	jl     8004a0 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004c3:	90                   	nop
  8004c4:	c9                   	leave  
  8004c5:	c3                   	ret    

008004c6 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004c6:	55                   	push   %ebp
  8004c7:	89 e5                	mov    %esp,%ebp
  8004c9:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004cc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004cf:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004d4:	f7 e9                	imul   %ecx
  8004d6:	c1 f9 1f             	sar    $0x1f,%ecx
  8004d9:	89 d0                	mov    %edx,%eax
  8004db:	29 c8                	sub    %ecx,%eax
  8004dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004e0:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8004e4:	75 07                	jne    8004ed <InitializeSemiRandom+0x27>
		Repetition = 3;
  8004e6:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8004ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004f4:	eb 1e                	jmp    800514 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8004f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004f9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800500:	8b 45 08             	mov    0x8(%ebp),%eax
  800503:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800506:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800509:	99                   	cltd   
  80050a:	f7 7d f8             	idivl  -0x8(%ebp)
  80050d:	89 d0                	mov    %edx,%eax
  80050f:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800511:	ff 45 fc             	incl   -0x4(%ebp)
  800514:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800517:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80051a:	7c da                	jl     8004f6 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80051c:	90                   	nop
  80051d:	c9                   	leave  
  80051e:	c3                   	ret    

0080051f <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80051f:	55                   	push   %ebp
  800520:	89 e5                	mov    %esp,%ebp
  800522:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800525:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80052c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800533:	eb 42                	jmp    800577 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800535:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800538:	99                   	cltd   
  800539:	f7 7d f0             	idivl  -0x10(%ebp)
  80053c:	89 d0                	mov    %edx,%eax
  80053e:	85 c0                	test   %eax,%eax
  800540:	75 10                	jne    800552 <PrintElements+0x33>
			cprintf("\n");
  800542:	83 ec 0c             	sub    $0xc,%esp
  800545:	68 c0 30 80 00       	push   $0x8030c0
  80054a:	e8 e2 05 00 00       	call   800b31 <cprintf>
  80054f:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800552:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800555:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80055c:	8b 45 08             	mov    0x8(%ebp),%eax
  80055f:	01 d0                	add    %edx,%eax
  800561:	8b 00                	mov    (%eax),%eax
  800563:	83 ec 08             	sub    $0x8,%esp
  800566:	50                   	push   %eax
  800567:	68 94 32 80 00       	push   $0x803294
  80056c:	e8 c0 05 00 00       	call   800b31 <cprintf>
  800571:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800574:	ff 45 f4             	incl   -0xc(%ebp)
  800577:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057a:	48                   	dec    %eax
  80057b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80057e:	7f b5                	jg     800535 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800580:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800583:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	01 d0                	add    %edx,%eax
  80058f:	8b 00                	mov    (%eax),%eax
  800591:	83 ec 08             	sub    $0x8,%esp
  800594:	50                   	push   %eax
  800595:	68 99 32 80 00       	push   $0x803299
  80059a:	e8 92 05 00 00       	call   800b31 <cprintf>
  80059f:	83 c4 10             	add    $0x10,%esp

}
  8005a2:	90                   	nop
  8005a3:	c9                   	leave  
  8005a4:	c3                   	ret    

008005a5 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8005a5:	55                   	push   %ebp
  8005a6:	89 e5                	mov    %esp,%ebp
  8005a8:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8005ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ae:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005b1:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005b5:	83 ec 0c             	sub    $0xc,%esp
  8005b8:	50                   	push   %eax
  8005b9:	e8 98 1d 00 00       	call   802356 <sys_cputc>
  8005be:	83 c4 10             	add    $0x10,%esp
}
  8005c1:	90                   	nop
  8005c2:	c9                   	leave  
  8005c3:	c3                   	ret    

008005c4 <getchar>:


int
getchar(void)
{
  8005c4:	55                   	push   %ebp
  8005c5:	89 e5                	mov    %esp,%ebp
  8005c7:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005ca:	e8 26 1c 00 00       	call   8021f5 <sys_cgetc>
  8005cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005d2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005d6:	74 f2                	je     8005ca <getchar+0x6>
	return c;
  8005d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005db:	c9                   	leave  
  8005dc:	c3                   	ret    

008005dd <iscons>:

int iscons(int fdnum)
{
  8005dd:	55                   	push   %ebp
  8005de:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005e0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8005e5:	5d                   	pop    %ebp
  8005e6:	c3                   	ret    

008005e7 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8005e7:	55                   	push   %ebp
  8005e8:	89 e5                	mov    %esp,%ebp
  8005ea:	57                   	push   %edi
  8005eb:	56                   	push   %esi
  8005ec:	53                   	push   %ebx
  8005ed:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8005f3:	e8 8e 1e 00 00       	call   802486 <sys_getenvindex>
  8005f8:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8005fb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005fe:	89 d0                	mov    %edx,%eax
  800600:	c1 e0 03             	shl    $0x3,%eax
  800603:	01 d0                	add    %edx,%eax
  800605:	c1 e0 06             	shl    $0x6,%eax
  800608:	01 d0                	add    %edx,%eax
  80060a:	c1 e0 03             	shl    $0x3,%eax
  80060d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800612:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800617:	a1 24 40 80 00       	mov    0x804024,%eax
  80061c:	8a 40 10             	mov    0x10(%eax),%al
  80061f:	84 c0                	test   %al,%al
  800621:	74 0d                	je     800630 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800623:	a1 24 40 80 00       	mov    0x804024,%eax
  800628:	83 c0 10             	add    $0x10,%eax
  80062b:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800630:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800634:	7e 0a                	jle    800640 <libmain+0x59>
		binaryname = argv[0];
  800636:	8b 45 0c             	mov    0xc(%ebp),%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800640:	83 ec 08             	sub    $0x8,%esp
  800643:	ff 75 0c             	pushl  0xc(%ebp)
  800646:	ff 75 08             	pushl  0x8(%ebp)
  800649:	e8 ea f9 ff ff       	call   800038 <_main>
  80064e:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800651:	a1 00 40 80 00       	mov    0x804000,%eax
  800656:	85 c0                	test   %eax,%eax
  800658:	0f 84 d3 01 00 00    	je     800831 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80065e:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800664:	bb 1b 34 80 00       	mov    $0x80341b,%ebx
  800669:	ba 0e 00 00 00       	mov    $0xe,%edx
  80066e:	89 c7                	mov    %eax,%edi
  800670:	89 de                	mov    %ebx,%esi
  800672:	89 d1                	mov    %edx,%ecx
  800674:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800676:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80067c:	b9 56 00 00 00       	mov    $0x56,%ecx
  800681:	b0 00                	mov    $0x0,%al
  800683:	89 d7                	mov    %edx,%edi
  800685:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800687:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80068e:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800691:	83 ec 08             	sub    $0x8,%esp
  800694:	50                   	push   %eax
  800695:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80069b:	50                   	push   %eax
  80069c:	e8 e5 1f 00 00       	call   802686 <sys_utilities>
  8006a1:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006a4:	e8 65 1b 00 00       	call   80220e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006a9:	83 ec 0c             	sub    $0xc,%esp
  8006ac:	68 b8 32 80 00       	push   $0x8032b8
  8006b1:	e8 7b 04 00 00       	call   800b31 <cprintf>
  8006b6:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006b9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006bc:	85 c0                	test   %eax,%eax
  8006be:	74 58                	je     800718 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006c0:	e8 df 1f 00 00       	call   8026a4 <sys_get_optimal_num_faults>
  8006c5:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006c8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006ce:	bb 7f 34 80 00       	mov    $0x80347f,%ebx
  8006d3:	ba 11 00 00 00       	mov    $0x11,%edx
  8006d8:	89 c7                	mov    %eax,%edi
  8006da:	89 de                	mov    %ebx,%esi
  8006dc:	89 d1                	mov    %edx,%ecx
  8006de:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006e0:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8006e3:	b9 53 00 00 00       	mov    $0x53,%ecx
  8006e8:	b0 00                	mov    $0x0,%al
  8006ea:	89 d7                	mov    %edx,%edi
  8006ec:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8006ee:	83 ec 08             	sub    $0x8,%esp
  8006f1:	ff 75 dc             	pushl  -0x24(%ebp)
  8006f4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006fa:	50                   	push   %eax
  8006fb:	e8 86 1f 00 00       	call   802686 <sys_utilities>
  800700:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800703:	83 ec 08             	sub    $0x8,%esp
  800706:	ff 75 dc             	pushl  -0x24(%ebp)
  800709:	68 e0 32 80 00       	push   $0x8032e0
  80070e:	e8 1e 04 00 00       	call   800b31 <cprintf>
  800713:	83 c4 10             	add    $0x10,%esp
  800716:	eb 59                	jmp    800771 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800718:	a1 24 40 80 00       	mov    0x804024,%eax
  80071d:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800723:	a1 24 40 80 00       	mov    0x804024,%eax
  800728:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80072e:	83 ec 04             	sub    $0x4,%esp
  800731:	52                   	push   %edx
  800732:	50                   	push   %eax
  800733:	68 04 33 80 00       	push   $0x803304
  800738:	e8 f4 03 00 00       	call   800b31 <cprintf>
  80073d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800740:	a1 24 40 80 00       	mov    0x804024,%eax
  800745:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80074b:	a1 24 40 80 00       	mov    0x804024,%eax
  800750:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800756:	a1 24 40 80 00       	mov    0x804024,%eax
  80075b:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800761:	51                   	push   %ecx
  800762:	52                   	push   %edx
  800763:	50                   	push   %eax
  800764:	68 30 33 80 00       	push   $0x803330
  800769:	e8 c3 03 00 00       	call   800b31 <cprintf>
  80076e:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800771:	a1 24 40 80 00       	mov    0x804024,%eax
  800776:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	50                   	push   %eax
  800780:	68 8d 33 80 00       	push   $0x80338d
  800785:	e8 a7 03 00 00       	call   800b31 <cprintf>
  80078a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80078d:	83 ec 0c             	sub    $0xc,%esp
  800790:	68 a6 33 80 00       	push   $0x8033a6
  800795:	e8 97 03 00 00       	call   800b31 <cprintf>
  80079a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80079d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007a4:	eb 28                	jmp    8007ce <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007a6:	a1 24 40 80 00       	mov    0x804024,%eax
  8007ab:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007ae:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007b4:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007b7:	83 ec 04             	sub    $0x4,%esp
  8007ba:	50                   	push   %eax
  8007bb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007be:	68 c2 33 80 00       	push   $0x8033c2
  8007c3:	e8 69 03 00 00       	call   800b31 <cprintf>
  8007c8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007cb:	ff 45 e4             	incl   -0x1c(%ebp)
  8007ce:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8007d2:	7e d2                	jle    8007a6 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007d4:	83 ec 0c             	sub    $0xc,%esp
  8007d7:	68 d1 33 80 00       	push   $0x8033d1
  8007dc:	e8 50 03 00 00       	call   800b31 <cprintf>
  8007e1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8007e4:	a1 24 40 80 00       	mov    0x804024,%eax
  8007e9:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8007ef:	83 ec 08             	sub    $0x8,%esp
  8007f2:	50                   	push   %eax
  8007f3:	68 d8 33 80 00       	push   $0x8033d8
  8007f8:	e8 34 03 00 00       	call   800b31 <cprintf>
  8007fd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800800:	a1 24 40 80 00       	mov    0x804024,%eax
  800805:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80080b:	83 ec 08             	sub    $0x8,%esp
  80080e:	50                   	push   %eax
  80080f:	68 f8 33 80 00       	push   $0x8033f8
  800814:	e8 18 03 00 00       	call   800b31 <cprintf>
  800819:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80081c:	83 ec 0c             	sub    $0xc,%esp
  80081f:	68 b8 32 80 00       	push   $0x8032b8
  800824:	e8 08 03 00 00       	call   800b31 <cprintf>
  800829:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80082c:	e8 f7 19 00 00       	call   802228 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800831:	e8 1f 00 00 00       	call   800855 <exit>
}
  800836:	90                   	nop
  800837:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80083a:	5b                   	pop    %ebx
  80083b:	5e                   	pop    %esi
  80083c:	5f                   	pop    %edi
  80083d:	5d                   	pop    %ebp
  80083e:	c3                   	ret    

0080083f <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80083f:	55                   	push   %ebp
  800840:	89 e5                	mov    %esp,%ebp
  800842:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800845:	83 ec 0c             	sub    $0xc,%esp
  800848:	6a 00                	push   $0x0
  80084a:	e8 03 1c 00 00       	call   802452 <sys_destroy_env>
  80084f:	83 c4 10             	add    $0x10,%esp
}
  800852:	90                   	nop
  800853:	c9                   	leave  
  800854:	c3                   	ret    

00800855 <exit>:

void
exit(void)
{
  800855:	55                   	push   %ebp
  800856:	89 e5                	mov    %esp,%ebp
  800858:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80085b:	e8 58 1c 00 00       	call   8024b8 <sys_exit_env>
}
  800860:	90                   	nop
  800861:	c9                   	leave  
  800862:	c3                   	ret    

00800863 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800863:	55                   	push   %ebp
  800864:	89 e5                	mov    %esp,%ebp
  800866:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800869:	8d 45 10             	lea    0x10(%ebp),%eax
  80086c:	83 c0 04             	add    $0x4,%eax
  80086f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800872:	a1 28 41 80 00       	mov    0x804128,%eax
  800877:	85 c0                	test   %eax,%eax
  800879:	74 16                	je     800891 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80087b:	a1 28 41 80 00       	mov    0x804128,%eax
  800880:	83 ec 08             	sub    $0x8,%esp
  800883:	50                   	push   %eax
  800884:	68 e4 34 80 00       	push   $0x8034e4
  800889:	e8 a3 02 00 00       	call   800b31 <cprintf>
  80088e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800891:	a1 04 40 80 00       	mov    0x804004,%eax
  800896:	83 ec 0c             	sub    $0xc,%esp
  800899:	ff 75 0c             	pushl  0xc(%ebp)
  80089c:	ff 75 08             	pushl  0x8(%ebp)
  80089f:	50                   	push   %eax
  8008a0:	68 ec 34 80 00       	push   $0x8034ec
  8008a5:	6a 74                	push   $0x74
  8008a7:	e8 b2 02 00 00       	call   800b5e <cprintf_colored>
  8008ac:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008af:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b2:	83 ec 08             	sub    $0x8,%esp
  8008b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8008b8:	50                   	push   %eax
  8008b9:	e8 04 02 00 00       	call   800ac2 <vcprintf>
  8008be:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008c1:	83 ec 08             	sub    $0x8,%esp
  8008c4:	6a 00                	push   $0x0
  8008c6:	68 14 35 80 00       	push   $0x803514
  8008cb:	e8 f2 01 00 00       	call   800ac2 <vcprintf>
  8008d0:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008d3:	e8 7d ff ff ff       	call   800855 <exit>

	// should not return here
	while (1) ;
  8008d8:	eb fe                	jmp    8008d8 <_panic+0x75>

008008da <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008da:	55                   	push   %ebp
  8008db:	89 e5                	mov    %esp,%ebp
  8008dd:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008e0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008e5:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8008eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008ee:	39 c2                	cmp    %eax,%edx
  8008f0:	74 14                	je     800906 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008f2:	83 ec 04             	sub    $0x4,%esp
  8008f5:	68 18 35 80 00       	push   $0x803518
  8008fa:	6a 26                	push   $0x26
  8008fc:	68 64 35 80 00       	push   $0x803564
  800901:	e8 5d ff ff ff       	call   800863 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800906:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80090d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800914:	e9 c5 00 00 00       	jmp    8009de <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800919:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80091c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800923:	8b 45 08             	mov    0x8(%ebp),%eax
  800926:	01 d0                	add    %edx,%eax
  800928:	8b 00                	mov    (%eax),%eax
  80092a:	85 c0                	test   %eax,%eax
  80092c:	75 08                	jne    800936 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80092e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800931:	e9 a5 00 00 00       	jmp    8009db <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800936:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80093d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800944:	eb 69                	jmp    8009af <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800946:	a1 24 40 80 00       	mov    0x804024,%eax
  80094b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800951:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800954:	89 d0                	mov    %edx,%eax
  800956:	01 c0                	add    %eax,%eax
  800958:	01 d0                	add    %edx,%eax
  80095a:	c1 e0 03             	shl    $0x3,%eax
  80095d:	01 c8                	add    %ecx,%eax
  80095f:	8a 40 04             	mov    0x4(%eax),%al
  800962:	84 c0                	test   %al,%al
  800964:	75 46                	jne    8009ac <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800966:	a1 24 40 80 00       	mov    0x804024,%eax
  80096b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800971:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800974:	89 d0                	mov    %edx,%eax
  800976:	01 c0                	add    %eax,%eax
  800978:	01 d0                	add    %edx,%eax
  80097a:	c1 e0 03             	shl    $0x3,%eax
  80097d:	01 c8                	add    %ecx,%eax
  80097f:	8b 00                	mov    (%eax),%eax
  800981:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800984:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800987:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80098c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80098e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800991:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800998:	8b 45 08             	mov    0x8(%ebp),%eax
  80099b:	01 c8                	add    %ecx,%eax
  80099d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80099f:	39 c2                	cmp    %eax,%edx
  8009a1:	75 09                	jne    8009ac <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009a3:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009aa:	eb 15                	jmp    8009c1 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009ac:	ff 45 e8             	incl   -0x18(%ebp)
  8009af:	a1 24 40 80 00       	mov    0x804024,%eax
  8009b4:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009ba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009bd:	39 c2                	cmp    %eax,%edx
  8009bf:	77 85                	ja     800946 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009c1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009c5:	75 14                	jne    8009db <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009c7:	83 ec 04             	sub    $0x4,%esp
  8009ca:	68 70 35 80 00       	push   $0x803570
  8009cf:	6a 3a                	push   $0x3a
  8009d1:	68 64 35 80 00       	push   $0x803564
  8009d6:	e8 88 fe ff ff       	call   800863 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009db:	ff 45 f0             	incl   -0x10(%ebp)
  8009de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009e1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009e4:	0f 8c 2f ff ff ff    	jl     800919 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009ea:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009f1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009f8:	eb 26                	jmp    800a20 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009fa:	a1 24 40 80 00       	mov    0x804024,%eax
  8009ff:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a05:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a08:	89 d0                	mov    %edx,%eax
  800a0a:	01 c0                	add    %eax,%eax
  800a0c:	01 d0                	add    %edx,%eax
  800a0e:	c1 e0 03             	shl    $0x3,%eax
  800a11:	01 c8                	add    %ecx,%eax
  800a13:	8a 40 04             	mov    0x4(%eax),%al
  800a16:	3c 01                	cmp    $0x1,%al
  800a18:	75 03                	jne    800a1d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a1a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a1d:	ff 45 e0             	incl   -0x20(%ebp)
  800a20:	a1 24 40 80 00       	mov    0x804024,%eax
  800a25:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a2b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a2e:	39 c2                	cmp    %eax,%edx
  800a30:	77 c8                	ja     8009fa <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a35:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a38:	74 14                	je     800a4e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a3a:	83 ec 04             	sub    $0x4,%esp
  800a3d:	68 c4 35 80 00       	push   $0x8035c4
  800a42:	6a 44                	push   $0x44
  800a44:	68 64 35 80 00       	push   $0x803564
  800a49:	e8 15 fe ff ff       	call   800863 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a4e:	90                   	nop
  800a4f:	c9                   	leave  
  800a50:	c3                   	ret    

00800a51 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a51:	55                   	push   %ebp
  800a52:	89 e5                	mov    %esp,%ebp
  800a54:	53                   	push   %ebx
  800a55:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5b:	8b 00                	mov    (%eax),%eax
  800a5d:	8d 48 01             	lea    0x1(%eax),%ecx
  800a60:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a63:	89 0a                	mov    %ecx,(%edx)
  800a65:	8b 55 08             	mov    0x8(%ebp),%edx
  800a68:	88 d1                	mov    %dl,%cl
  800a6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a6d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a74:	8b 00                	mov    (%eax),%eax
  800a76:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a7b:	75 30                	jne    800aad <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a7d:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800a83:	a0 40 40 80 00       	mov    0x804040,%al
  800a88:	0f b6 c0             	movzbl %al,%eax
  800a8b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a8e:	8b 09                	mov    (%ecx),%ecx
  800a90:	89 cb                	mov    %ecx,%ebx
  800a92:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a95:	83 c1 08             	add    $0x8,%ecx
  800a98:	52                   	push   %edx
  800a99:	50                   	push   %eax
  800a9a:	53                   	push   %ebx
  800a9b:	51                   	push   %ecx
  800a9c:	e8 29 17 00 00       	call   8021ca <sys_cputs>
  800aa1:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800aa4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800aad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab0:	8b 40 04             	mov    0x4(%eax),%eax
  800ab3:	8d 50 01             	lea    0x1(%eax),%edx
  800ab6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab9:	89 50 04             	mov    %edx,0x4(%eax)
}
  800abc:	90                   	nop
  800abd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ac0:	c9                   	leave  
  800ac1:	c3                   	ret    

00800ac2 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ac2:	55                   	push   %ebp
  800ac3:	89 e5                	mov    %esp,%ebp
  800ac5:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800acb:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ad2:	00 00 00 
	b.cnt = 0;
  800ad5:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800adc:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800adf:	ff 75 0c             	pushl  0xc(%ebp)
  800ae2:	ff 75 08             	pushl  0x8(%ebp)
  800ae5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800aeb:	50                   	push   %eax
  800aec:	68 51 0a 80 00       	push   $0x800a51
  800af1:	e8 5a 02 00 00       	call   800d50 <vprintfmt>
  800af6:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800af9:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800aff:	a0 40 40 80 00       	mov    0x804040,%al
  800b04:	0f b6 c0             	movzbl %al,%eax
  800b07:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b0d:	52                   	push   %edx
  800b0e:	50                   	push   %eax
  800b0f:	51                   	push   %ecx
  800b10:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b16:	83 c0 08             	add    $0x8,%eax
  800b19:	50                   	push   %eax
  800b1a:	e8 ab 16 00 00       	call   8021ca <sys_cputs>
  800b1f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b22:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b29:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b2f:	c9                   	leave  
  800b30:	c3                   	ret    

00800b31 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b31:	55                   	push   %ebp
  800b32:	89 e5                	mov    %esp,%ebp
  800b34:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b37:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b3e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b41:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b44:	8b 45 08             	mov    0x8(%ebp),%eax
  800b47:	83 ec 08             	sub    $0x8,%esp
  800b4a:	ff 75 f4             	pushl  -0xc(%ebp)
  800b4d:	50                   	push   %eax
  800b4e:	e8 6f ff ff ff       	call   800ac2 <vcprintf>
  800b53:	83 c4 10             	add    $0x10,%esp
  800b56:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b59:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b5c:	c9                   	leave  
  800b5d:	c3                   	ret    

00800b5e <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b5e:	55                   	push   %ebp
  800b5f:	89 e5                	mov    %esp,%ebp
  800b61:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b64:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6e:	c1 e0 08             	shl    $0x8,%eax
  800b71:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800b76:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b79:	83 c0 04             	add    $0x4,%eax
  800b7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b82:	83 ec 08             	sub    $0x8,%esp
  800b85:	ff 75 f4             	pushl  -0xc(%ebp)
  800b88:	50                   	push   %eax
  800b89:	e8 34 ff ff ff       	call   800ac2 <vcprintf>
  800b8e:	83 c4 10             	add    $0x10,%esp
  800b91:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b94:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800b9b:	07 00 00 

	return cnt;
  800b9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ba1:	c9                   	leave  
  800ba2:	c3                   	ret    

00800ba3 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ba3:	55                   	push   %ebp
  800ba4:	89 e5                	mov    %esp,%ebp
  800ba6:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800ba9:	e8 60 16 00 00       	call   80220e <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bae:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bb1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb7:	83 ec 08             	sub    $0x8,%esp
  800bba:	ff 75 f4             	pushl  -0xc(%ebp)
  800bbd:	50                   	push   %eax
  800bbe:	e8 ff fe ff ff       	call   800ac2 <vcprintf>
  800bc3:	83 c4 10             	add    $0x10,%esp
  800bc6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bc9:	e8 5a 16 00 00       	call   802228 <sys_unlock_cons>
	return cnt;
  800bce:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bd1:	c9                   	leave  
  800bd2:	c3                   	ret    

00800bd3 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bd3:	55                   	push   %ebp
  800bd4:	89 e5                	mov    %esp,%ebp
  800bd6:	53                   	push   %ebx
  800bd7:	83 ec 14             	sub    $0x14,%esp
  800bda:	8b 45 10             	mov    0x10(%ebp),%eax
  800bdd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800be0:	8b 45 14             	mov    0x14(%ebp),%eax
  800be3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800be6:	8b 45 18             	mov    0x18(%ebp),%eax
  800be9:	ba 00 00 00 00       	mov    $0x0,%edx
  800bee:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bf1:	77 55                	ja     800c48 <printnum+0x75>
  800bf3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bf6:	72 05                	jb     800bfd <printnum+0x2a>
  800bf8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bfb:	77 4b                	ja     800c48 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800bfd:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c00:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c03:	8b 45 18             	mov    0x18(%ebp),%eax
  800c06:	ba 00 00 00 00       	mov    $0x0,%edx
  800c0b:	52                   	push   %edx
  800c0c:	50                   	push   %eax
  800c0d:	ff 75 f4             	pushl  -0xc(%ebp)
  800c10:	ff 75 f0             	pushl  -0x10(%ebp)
  800c13:	e8 28 22 00 00       	call   802e40 <__udivdi3>
  800c18:	83 c4 10             	add    $0x10,%esp
  800c1b:	83 ec 04             	sub    $0x4,%esp
  800c1e:	ff 75 20             	pushl  0x20(%ebp)
  800c21:	53                   	push   %ebx
  800c22:	ff 75 18             	pushl  0x18(%ebp)
  800c25:	52                   	push   %edx
  800c26:	50                   	push   %eax
  800c27:	ff 75 0c             	pushl  0xc(%ebp)
  800c2a:	ff 75 08             	pushl  0x8(%ebp)
  800c2d:	e8 a1 ff ff ff       	call   800bd3 <printnum>
  800c32:	83 c4 20             	add    $0x20,%esp
  800c35:	eb 1a                	jmp    800c51 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c37:	83 ec 08             	sub    $0x8,%esp
  800c3a:	ff 75 0c             	pushl  0xc(%ebp)
  800c3d:	ff 75 20             	pushl  0x20(%ebp)
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	ff d0                	call   *%eax
  800c45:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c48:	ff 4d 1c             	decl   0x1c(%ebp)
  800c4b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c4f:	7f e6                	jg     800c37 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c51:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c54:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c5c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c5f:	53                   	push   %ebx
  800c60:	51                   	push   %ecx
  800c61:	52                   	push   %edx
  800c62:	50                   	push   %eax
  800c63:	e8 e8 22 00 00       	call   802f50 <__umoddi3>
  800c68:	83 c4 10             	add    $0x10,%esp
  800c6b:	05 34 38 80 00       	add    $0x803834,%eax
  800c70:	8a 00                	mov    (%eax),%al
  800c72:	0f be c0             	movsbl %al,%eax
  800c75:	83 ec 08             	sub    $0x8,%esp
  800c78:	ff 75 0c             	pushl  0xc(%ebp)
  800c7b:	50                   	push   %eax
  800c7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7f:	ff d0                	call   *%eax
  800c81:	83 c4 10             	add    $0x10,%esp
}
  800c84:	90                   	nop
  800c85:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c88:	c9                   	leave  
  800c89:	c3                   	ret    

00800c8a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c8a:	55                   	push   %ebp
  800c8b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c8d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c91:	7e 1c                	jle    800caf <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c93:	8b 45 08             	mov    0x8(%ebp),%eax
  800c96:	8b 00                	mov    (%eax),%eax
  800c98:	8d 50 08             	lea    0x8(%eax),%edx
  800c9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9e:	89 10                	mov    %edx,(%eax)
  800ca0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca3:	8b 00                	mov    (%eax),%eax
  800ca5:	83 e8 08             	sub    $0x8,%eax
  800ca8:	8b 50 04             	mov    0x4(%eax),%edx
  800cab:	8b 00                	mov    (%eax),%eax
  800cad:	eb 40                	jmp    800cef <getuint+0x65>
	else if (lflag)
  800caf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cb3:	74 1e                	je     800cd3 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800cb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb8:	8b 00                	mov    (%eax),%eax
  800cba:	8d 50 04             	lea    0x4(%eax),%edx
  800cbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc0:	89 10                	mov    %edx,(%eax)
  800cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc5:	8b 00                	mov    (%eax),%eax
  800cc7:	83 e8 04             	sub    $0x4,%eax
  800cca:	8b 00                	mov    (%eax),%eax
  800ccc:	ba 00 00 00 00       	mov    $0x0,%edx
  800cd1:	eb 1c                	jmp    800cef <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	8b 00                	mov    (%eax),%eax
  800cd8:	8d 50 04             	lea    0x4(%eax),%edx
  800cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cde:	89 10                	mov    %edx,(%eax)
  800ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce3:	8b 00                	mov    (%eax),%eax
  800ce5:	83 e8 04             	sub    $0x4,%eax
  800ce8:	8b 00                	mov    (%eax),%eax
  800cea:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cef:	5d                   	pop    %ebp
  800cf0:	c3                   	ret    

00800cf1 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800cf1:	55                   	push   %ebp
  800cf2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cf4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cf8:	7e 1c                	jle    800d16 <getint+0x25>
		return va_arg(*ap, long long);
  800cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfd:	8b 00                	mov    (%eax),%eax
  800cff:	8d 50 08             	lea    0x8(%eax),%edx
  800d02:	8b 45 08             	mov    0x8(%ebp),%eax
  800d05:	89 10                	mov    %edx,(%eax)
  800d07:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0a:	8b 00                	mov    (%eax),%eax
  800d0c:	83 e8 08             	sub    $0x8,%eax
  800d0f:	8b 50 04             	mov    0x4(%eax),%edx
  800d12:	8b 00                	mov    (%eax),%eax
  800d14:	eb 38                	jmp    800d4e <getint+0x5d>
	else if (lflag)
  800d16:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d1a:	74 1a                	je     800d36 <getint+0x45>
		return va_arg(*ap, long);
  800d1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1f:	8b 00                	mov    (%eax),%eax
  800d21:	8d 50 04             	lea    0x4(%eax),%edx
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	89 10                	mov    %edx,(%eax)
  800d29:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2c:	8b 00                	mov    (%eax),%eax
  800d2e:	83 e8 04             	sub    $0x4,%eax
  800d31:	8b 00                	mov    (%eax),%eax
  800d33:	99                   	cltd   
  800d34:	eb 18                	jmp    800d4e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d36:	8b 45 08             	mov    0x8(%ebp),%eax
  800d39:	8b 00                	mov    (%eax),%eax
  800d3b:	8d 50 04             	lea    0x4(%eax),%edx
  800d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d41:	89 10                	mov    %edx,(%eax)
  800d43:	8b 45 08             	mov    0x8(%ebp),%eax
  800d46:	8b 00                	mov    (%eax),%eax
  800d48:	83 e8 04             	sub    $0x4,%eax
  800d4b:	8b 00                	mov    (%eax),%eax
  800d4d:	99                   	cltd   
}
  800d4e:	5d                   	pop    %ebp
  800d4f:	c3                   	ret    

00800d50 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d50:	55                   	push   %ebp
  800d51:	89 e5                	mov    %esp,%ebp
  800d53:	56                   	push   %esi
  800d54:	53                   	push   %ebx
  800d55:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d58:	eb 17                	jmp    800d71 <vprintfmt+0x21>
			if (ch == '\0')
  800d5a:	85 db                	test   %ebx,%ebx
  800d5c:	0f 84 c1 03 00 00    	je     801123 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d62:	83 ec 08             	sub    $0x8,%esp
  800d65:	ff 75 0c             	pushl  0xc(%ebp)
  800d68:	53                   	push   %ebx
  800d69:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6c:	ff d0                	call   *%eax
  800d6e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d71:	8b 45 10             	mov    0x10(%ebp),%eax
  800d74:	8d 50 01             	lea    0x1(%eax),%edx
  800d77:	89 55 10             	mov    %edx,0x10(%ebp)
  800d7a:	8a 00                	mov    (%eax),%al
  800d7c:	0f b6 d8             	movzbl %al,%ebx
  800d7f:	83 fb 25             	cmp    $0x25,%ebx
  800d82:	75 d6                	jne    800d5a <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d84:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d88:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d8f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d96:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d9d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800da4:	8b 45 10             	mov    0x10(%ebp),%eax
  800da7:	8d 50 01             	lea    0x1(%eax),%edx
  800daa:	89 55 10             	mov    %edx,0x10(%ebp)
  800dad:	8a 00                	mov    (%eax),%al
  800daf:	0f b6 d8             	movzbl %al,%ebx
  800db2:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800db5:	83 f8 5b             	cmp    $0x5b,%eax
  800db8:	0f 87 3d 03 00 00    	ja     8010fb <vprintfmt+0x3ab>
  800dbe:	8b 04 85 58 38 80 00 	mov    0x803858(,%eax,4),%eax
  800dc5:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dc7:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dcb:	eb d7                	jmp    800da4 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dcd:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dd1:	eb d1                	jmp    800da4 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dd3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800dda:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ddd:	89 d0                	mov    %edx,%eax
  800ddf:	c1 e0 02             	shl    $0x2,%eax
  800de2:	01 d0                	add    %edx,%eax
  800de4:	01 c0                	add    %eax,%eax
  800de6:	01 d8                	add    %ebx,%eax
  800de8:	83 e8 30             	sub    $0x30,%eax
  800deb:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800dee:	8b 45 10             	mov    0x10(%ebp),%eax
  800df1:	8a 00                	mov    (%eax),%al
  800df3:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800df6:	83 fb 2f             	cmp    $0x2f,%ebx
  800df9:	7e 3e                	jle    800e39 <vprintfmt+0xe9>
  800dfb:	83 fb 39             	cmp    $0x39,%ebx
  800dfe:	7f 39                	jg     800e39 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e00:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e03:	eb d5                	jmp    800dda <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e05:	8b 45 14             	mov    0x14(%ebp),%eax
  800e08:	83 c0 04             	add    $0x4,%eax
  800e0b:	89 45 14             	mov    %eax,0x14(%ebp)
  800e0e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e11:	83 e8 04             	sub    $0x4,%eax
  800e14:	8b 00                	mov    (%eax),%eax
  800e16:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e19:	eb 1f                	jmp    800e3a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e1b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e1f:	79 83                	jns    800da4 <vprintfmt+0x54>
				width = 0;
  800e21:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e28:	e9 77 ff ff ff       	jmp    800da4 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e2d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e34:	e9 6b ff ff ff       	jmp    800da4 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e39:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e3a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e3e:	0f 89 60 ff ff ff    	jns    800da4 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e44:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e47:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e4a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e51:	e9 4e ff ff ff       	jmp    800da4 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e56:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e59:	e9 46 ff ff ff       	jmp    800da4 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e5e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e61:	83 c0 04             	add    $0x4,%eax
  800e64:	89 45 14             	mov    %eax,0x14(%ebp)
  800e67:	8b 45 14             	mov    0x14(%ebp),%eax
  800e6a:	83 e8 04             	sub    $0x4,%eax
  800e6d:	8b 00                	mov    (%eax),%eax
  800e6f:	83 ec 08             	sub    $0x8,%esp
  800e72:	ff 75 0c             	pushl  0xc(%ebp)
  800e75:	50                   	push   %eax
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	ff d0                	call   *%eax
  800e7b:	83 c4 10             	add    $0x10,%esp
			break;
  800e7e:	e9 9b 02 00 00       	jmp    80111e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e83:	8b 45 14             	mov    0x14(%ebp),%eax
  800e86:	83 c0 04             	add    $0x4,%eax
  800e89:	89 45 14             	mov    %eax,0x14(%ebp)
  800e8c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e8f:	83 e8 04             	sub    $0x4,%eax
  800e92:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e94:	85 db                	test   %ebx,%ebx
  800e96:	79 02                	jns    800e9a <vprintfmt+0x14a>
				err = -err;
  800e98:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e9a:	83 fb 64             	cmp    $0x64,%ebx
  800e9d:	7f 0b                	jg     800eaa <vprintfmt+0x15a>
  800e9f:	8b 34 9d a0 36 80 00 	mov    0x8036a0(,%ebx,4),%esi
  800ea6:	85 f6                	test   %esi,%esi
  800ea8:	75 19                	jne    800ec3 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800eaa:	53                   	push   %ebx
  800eab:	68 45 38 80 00       	push   $0x803845
  800eb0:	ff 75 0c             	pushl  0xc(%ebp)
  800eb3:	ff 75 08             	pushl  0x8(%ebp)
  800eb6:	e8 70 02 00 00       	call   80112b <printfmt>
  800ebb:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ebe:	e9 5b 02 00 00       	jmp    80111e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ec3:	56                   	push   %esi
  800ec4:	68 4e 38 80 00       	push   $0x80384e
  800ec9:	ff 75 0c             	pushl  0xc(%ebp)
  800ecc:	ff 75 08             	pushl  0x8(%ebp)
  800ecf:	e8 57 02 00 00       	call   80112b <printfmt>
  800ed4:	83 c4 10             	add    $0x10,%esp
			break;
  800ed7:	e9 42 02 00 00       	jmp    80111e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800edc:	8b 45 14             	mov    0x14(%ebp),%eax
  800edf:	83 c0 04             	add    $0x4,%eax
  800ee2:	89 45 14             	mov    %eax,0x14(%ebp)
  800ee5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ee8:	83 e8 04             	sub    $0x4,%eax
  800eeb:	8b 30                	mov    (%eax),%esi
  800eed:	85 f6                	test   %esi,%esi
  800eef:	75 05                	jne    800ef6 <vprintfmt+0x1a6>
				p = "(null)";
  800ef1:	be 51 38 80 00       	mov    $0x803851,%esi
			if (width > 0 && padc != '-')
  800ef6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800efa:	7e 6d                	jle    800f69 <vprintfmt+0x219>
  800efc:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f00:	74 67                	je     800f69 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f05:	83 ec 08             	sub    $0x8,%esp
  800f08:	50                   	push   %eax
  800f09:	56                   	push   %esi
  800f0a:	e8 1e 03 00 00       	call   80122d <strnlen>
  800f0f:	83 c4 10             	add    $0x10,%esp
  800f12:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f15:	eb 16                	jmp    800f2d <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f17:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f1b:	83 ec 08             	sub    $0x8,%esp
  800f1e:	ff 75 0c             	pushl  0xc(%ebp)
  800f21:	50                   	push   %eax
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	ff d0                	call   *%eax
  800f27:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f2a:	ff 4d e4             	decl   -0x1c(%ebp)
  800f2d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f31:	7f e4                	jg     800f17 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f33:	eb 34                	jmp    800f69 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f35:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f39:	74 1c                	je     800f57 <vprintfmt+0x207>
  800f3b:	83 fb 1f             	cmp    $0x1f,%ebx
  800f3e:	7e 05                	jle    800f45 <vprintfmt+0x1f5>
  800f40:	83 fb 7e             	cmp    $0x7e,%ebx
  800f43:	7e 12                	jle    800f57 <vprintfmt+0x207>
					putch('?', putdat);
  800f45:	83 ec 08             	sub    $0x8,%esp
  800f48:	ff 75 0c             	pushl  0xc(%ebp)
  800f4b:	6a 3f                	push   $0x3f
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	ff d0                	call   *%eax
  800f52:	83 c4 10             	add    $0x10,%esp
  800f55:	eb 0f                	jmp    800f66 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f57:	83 ec 08             	sub    $0x8,%esp
  800f5a:	ff 75 0c             	pushl  0xc(%ebp)
  800f5d:	53                   	push   %ebx
  800f5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f61:	ff d0                	call   *%eax
  800f63:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f66:	ff 4d e4             	decl   -0x1c(%ebp)
  800f69:	89 f0                	mov    %esi,%eax
  800f6b:	8d 70 01             	lea    0x1(%eax),%esi
  800f6e:	8a 00                	mov    (%eax),%al
  800f70:	0f be d8             	movsbl %al,%ebx
  800f73:	85 db                	test   %ebx,%ebx
  800f75:	74 24                	je     800f9b <vprintfmt+0x24b>
  800f77:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f7b:	78 b8                	js     800f35 <vprintfmt+0x1e5>
  800f7d:	ff 4d e0             	decl   -0x20(%ebp)
  800f80:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f84:	79 af                	jns    800f35 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f86:	eb 13                	jmp    800f9b <vprintfmt+0x24b>
				putch(' ', putdat);
  800f88:	83 ec 08             	sub    $0x8,%esp
  800f8b:	ff 75 0c             	pushl  0xc(%ebp)
  800f8e:	6a 20                	push   $0x20
  800f90:	8b 45 08             	mov    0x8(%ebp),%eax
  800f93:	ff d0                	call   *%eax
  800f95:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f98:	ff 4d e4             	decl   -0x1c(%ebp)
  800f9b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f9f:	7f e7                	jg     800f88 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fa1:	e9 78 01 00 00       	jmp    80111e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fa6:	83 ec 08             	sub    $0x8,%esp
  800fa9:	ff 75 e8             	pushl  -0x18(%ebp)
  800fac:	8d 45 14             	lea    0x14(%ebp),%eax
  800faf:	50                   	push   %eax
  800fb0:	e8 3c fd ff ff       	call   800cf1 <getint>
  800fb5:	83 c4 10             	add    $0x10,%esp
  800fb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fbb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc4:	85 d2                	test   %edx,%edx
  800fc6:	79 23                	jns    800feb <vprintfmt+0x29b>
				putch('-', putdat);
  800fc8:	83 ec 08             	sub    $0x8,%esp
  800fcb:	ff 75 0c             	pushl  0xc(%ebp)
  800fce:	6a 2d                	push   $0x2d
  800fd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd3:	ff d0                	call   *%eax
  800fd5:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fdb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fde:	f7 d8                	neg    %eax
  800fe0:	83 d2 00             	adc    $0x0,%edx
  800fe3:	f7 da                	neg    %edx
  800fe5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fe8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800feb:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ff2:	e9 bc 00 00 00       	jmp    8010b3 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ff7:	83 ec 08             	sub    $0x8,%esp
  800ffa:	ff 75 e8             	pushl  -0x18(%ebp)
  800ffd:	8d 45 14             	lea    0x14(%ebp),%eax
  801000:	50                   	push   %eax
  801001:	e8 84 fc ff ff       	call   800c8a <getuint>
  801006:	83 c4 10             	add    $0x10,%esp
  801009:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80100c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80100f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801016:	e9 98 00 00 00       	jmp    8010b3 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80101b:	83 ec 08             	sub    $0x8,%esp
  80101e:	ff 75 0c             	pushl  0xc(%ebp)
  801021:	6a 58                	push   $0x58
  801023:	8b 45 08             	mov    0x8(%ebp),%eax
  801026:	ff d0                	call   *%eax
  801028:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80102b:	83 ec 08             	sub    $0x8,%esp
  80102e:	ff 75 0c             	pushl  0xc(%ebp)
  801031:	6a 58                	push   $0x58
  801033:	8b 45 08             	mov    0x8(%ebp),%eax
  801036:	ff d0                	call   *%eax
  801038:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80103b:	83 ec 08             	sub    $0x8,%esp
  80103e:	ff 75 0c             	pushl  0xc(%ebp)
  801041:	6a 58                	push   $0x58
  801043:	8b 45 08             	mov    0x8(%ebp),%eax
  801046:	ff d0                	call   *%eax
  801048:	83 c4 10             	add    $0x10,%esp
			break;
  80104b:	e9 ce 00 00 00       	jmp    80111e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801050:	83 ec 08             	sub    $0x8,%esp
  801053:	ff 75 0c             	pushl  0xc(%ebp)
  801056:	6a 30                	push   $0x30
  801058:	8b 45 08             	mov    0x8(%ebp),%eax
  80105b:	ff d0                	call   *%eax
  80105d:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801060:	83 ec 08             	sub    $0x8,%esp
  801063:	ff 75 0c             	pushl  0xc(%ebp)
  801066:	6a 78                	push   $0x78
  801068:	8b 45 08             	mov    0x8(%ebp),%eax
  80106b:	ff d0                	call   *%eax
  80106d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801070:	8b 45 14             	mov    0x14(%ebp),%eax
  801073:	83 c0 04             	add    $0x4,%eax
  801076:	89 45 14             	mov    %eax,0x14(%ebp)
  801079:	8b 45 14             	mov    0x14(%ebp),%eax
  80107c:	83 e8 04             	sub    $0x4,%eax
  80107f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801081:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801084:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80108b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801092:	eb 1f                	jmp    8010b3 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801094:	83 ec 08             	sub    $0x8,%esp
  801097:	ff 75 e8             	pushl  -0x18(%ebp)
  80109a:	8d 45 14             	lea    0x14(%ebp),%eax
  80109d:	50                   	push   %eax
  80109e:	e8 e7 fb ff ff       	call   800c8a <getuint>
  8010a3:	83 c4 10             	add    $0x10,%esp
  8010a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010a9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010ac:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010b3:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010ba:	83 ec 04             	sub    $0x4,%esp
  8010bd:	52                   	push   %edx
  8010be:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010c1:	50                   	push   %eax
  8010c2:	ff 75 f4             	pushl  -0xc(%ebp)
  8010c5:	ff 75 f0             	pushl  -0x10(%ebp)
  8010c8:	ff 75 0c             	pushl  0xc(%ebp)
  8010cb:	ff 75 08             	pushl  0x8(%ebp)
  8010ce:	e8 00 fb ff ff       	call   800bd3 <printnum>
  8010d3:	83 c4 20             	add    $0x20,%esp
			break;
  8010d6:	eb 46                	jmp    80111e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010d8:	83 ec 08             	sub    $0x8,%esp
  8010db:	ff 75 0c             	pushl  0xc(%ebp)
  8010de:	53                   	push   %ebx
  8010df:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e2:	ff d0                	call   *%eax
  8010e4:	83 c4 10             	add    $0x10,%esp
			break;
  8010e7:	eb 35                	jmp    80111e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010e9:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8010f0:	eb 2c                	jmp    80111e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010f2:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8010f9:	eb 23                	jmp    80111e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010fb:	83 ec 08             	sub    $0x8,%esp
  8010fe:	ff 75 0c             	pushl  0xc(%ebp)
  801101:	6a 25                	push   $0x25
  801103:	8b 45 08             	mov    0x8(%ebp),%eax
  801106:	ff d0                	call   *%eax
  801108:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80110b:	ff 4d 10             	decl   0x10(%ebp)
  80110e:	eb 03                	jmp    801113 <vprintfmt+0x3c3>
  801110:	ff 4d 10             	decl   0x10(%ebp)
  801113:	8b 45 10             	mov    0x10(%ebp),%eax
  801116:	48                   	dec    %eax
  801117:	8a 00                	mov    (%eax),%al
  801119:	3c 25                	cmp    $0x25,%al
  80111b:	75 f3                	jne    801110 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80111d:	90                   	nop
		}
	}
  80111e:	e9 35 fc ff ff       	jmp    800d58 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801123:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801124:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801127:	5b                   	pop    %ebx
  801128:	5e                   	pop    %esi
  801129:	5d                   	pop    %ebp
  80112a:	c3                   	ret    

0080112b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80112b:	55                   	push   %ebp
  80112c:	89 e5                	mov    %esp,%ebp
  80112e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801131:	8d 45 10             	lea    0x10(%ebp),%eax
  801134:	83 c0 04             	add    $0x4,%eax
  801137:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80113a:	8b 45 10             	mov    0x10(%ebp),%eax
  80113d:	ff 75 f4             	pushl  -0xc(%ebp)
  801140:	50                   	push   %eax
  801141:	ff 75 0c             	pushl  0xc(%ebp)
  801144:	ff 75 08             	pushl  0x8(%ebp)
  801147:	e8 04 fc ff ff       	call   800d50 <vprintfmt>
  80114c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80114f:	90                   	nop
  801150:	c9                   	leave  
  801151:	c3                   	ret    

00801152 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801152:	55                   	push   %ebp
  801153:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801155:	8b 45 0c             	mov    0xc(%ebp),%eax
  801158:	8b 40 08             	mov    0x8(%eax),%eax
  80115b:	8d 50 01             	lea    0x1(%eax),%edx
  80115e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801161:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801164:	8b 45 0c             	mov    0xc(%ebp),%eax
  801167:	8b 10                	mov    (%eax),%edx
  801169:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116c:	8b 40 04             	mov    0x4(%eax),%eax
  80116f:	39 c2                	cmp    %eax,%edx
  801171:	73 12                	jae    801185 <sprintputch+0x33>
		*b->buf++ = ch;
  801173:	8b 45 0c             	mov    0xc(%ebp),%eax
  801176:	8b 00                	mov    (%eax),%eax
  801178:	8d 48 01             	lea    0x1(%eax),%ecx
  80117b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80117e:	89 0a                	mov    %ecx,(%edx)
  801180:	8b 55 08             	mov    0x8(%ebp),%edx
  801183:	88 10                	mov    %dl,(%eax)
}
  801185:	90                   	nop
  801186:	5d                   	pop    %ebp
  801187:	c3                   	ret    

00801188 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801188:	55                   	push   %ebp
  801189:	89 e5                	mov    %esp,%ebp
  80118b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80118e:	8b 45 08             	mov    0x8(%ebp),%eax
  801191:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801194:	8b 45 0c             	mov    0xc(%ebp),%eax
  801197:	8d 50 ff             	lea    -0x1(%eax),%edx
  80119a:	8b 45 08             	mov    0x8(%ebp),%eax
  80119d:	01 d0                	add    %edx,%eax
  80119f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011a2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011a9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011ad:	74 06                	je     8011b5 <vsnprintf+0x2d>
  8011af:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011b3:	7f 07                	jg     8011bc <vsnprintf+0x34>
		return -E_INVAL;
  8011b5:	b8 03 00 00 00       	mov    $0x3,%eax
  8011ba:	eb 20                	jmp    8011dc <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011bc:	ff 75 14             	pushl  0x14(%ebp)
  8011bf:	ff 75 10             	pushl  0x10(%ebp)
  8011c2:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011c5:	50                   	push   %eax
  8011c6:	68 52 11 80 00       	push   $0x801152
  8011cb:	e8 80 fb ff ff       	call   800d50 <vprintfmt>
  8011d0:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011d6:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011dc:	c9                   	leave  
  8011dd:	c3                   	ret    

008011de <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011de:	55                   	push   %ebp
  8011df:	89 e5                	mov    %esp,%ebp
  8011e1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011e4:	8d 45 10             	lea    0x10(%ebp),%eax
  8011e7:	83 c0 04             	add    $0x4,%eax
  8011ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8011f3:	50                   	push   %eax
  8011f4:	ff 75 0c             	pushl  0xc(%ebp)
  8011f7:	ff 75 08             	pushl  0x8(%ebp)
  8011fa:	e8 89 ff ff ff       	call   801188 <vsnprintf>
  8011ff:	83 c4 10             	add    $0x10,%esp
  801202:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801205:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801208:	c9                   	leave  
  801209:	c3                   	ret    

0080120a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80120a:	55                   	push   %ebp
  80120b:	89 e5                	mov    %esp,%ebp
  80120d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801210:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801217:	eb 06                	jmp    80121f <strlen+0x15>
		n++;
  801219:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80121c:	ff 45 08             	incl   0x8(%ebp)
  80121f:	8b 45 08             	mov    0x8(%ebp),%eax
  801222:	8a 00                	mov    (%eax),%al
  801224:	84 c0                	test   %al,%al
  801226:	75 f1                	jne    801219 <strlen+0xf>
		n++;
	return n;
  801228:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80122b:	c9                   	leave  
  80122c:	c3                   	ret    

0080122d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80122d:	55                   	push   %ebp
  80122e:	89 e5                	mov    %esp,%ebp
  801230:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801233:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80123a:	eb 09                	jmp    801245 <strnlen+0x18>
		n++;
  80123c:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80123f:	ff 45 08             	incl   0x8(%ebp)
  801242:	ff 4d 0c             	decl   0xc(%ebp)
  801245:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801249:	74 09                	je     801254 <strnlen+0x27>
  80124b:	8b 45 08             	mov    0x8(%ebp),%eax
  80124e:	8a 00                	mov    (%eax),%al
  801250:	84 c0                	test   %al,%al
  801252:	75 e8                	jne    80123c <strnlen+0xf>
		n++;
	return n;
  801254:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801257:	c9                   	leave  
  801258:	c3                   	ret    

00801259 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801259:	55                   	push   %ebp
  80125a:	89 e5                	mov    %esp,%ebp
  80125c:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80125f:	8b 45 08             	mov    0x8(%ebp),%eax
  801262:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801265:	90                   	nop
  801266:	8b 45 08             	mov    0x8(%ebp),%eax
  801269:	8d 50 01             	lea    0x1(%eax),%edx
  80126c:	89 55 08             	mov    %edx,0x8(%ebp)
  80126f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801272:	8d 4a 01             	lea    0x1(%edx),%ecx
  801275:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801278:	8a 12                	mov    (%edx),%dl
  80127a:	88 10                	mov    %dl,(%eax)
  80127c:	8a 00                	mov    (%eax),%al
  80127e:	84 c0                	test   %al,%al
  801280:	75 e4                	jne    801266 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801282:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801285:	c9                   	leave  
  801286:	c3                   	ret    

00801287 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801287:	55                   	push   %ebp
  801288:	89 e5                	mov    %esp,%ebp
  80128a:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
  801290:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801293:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80129a:	eb 1f                	jmp    8012bb <strncpy+0x34>
		*dst++ = *src;
  80129c:	8b 45 08             	mov    0x8(%ebp),%eax
  80129f:	8d 50 01             	lea    0x1(%eax),%edx
  8012a2:	89 55 08             	mov    %edx,0x8(%ebp)
  8012a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a8:	8a 12                	mov    (%edx),%dl
  8012aa:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8012ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012af:	8a 00                	mov    (%eax),%al
  8012b1:	84 c0                	test   %al,%al
  8012b3:	74 03                	je     8012b8 <strncpy+0x31>
			src++;
  8012b5:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8012b8:	ff 45 fc             	incl   -0x4(%ebp)
  8012bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012be:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012c1:	72 d9                	jb     80129c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012c6:	c9                   	leave  
  8012c7:	c3                   	ret    

008012c8 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012c8:	55                   	push   %ebp
  8012c9:	89 e5                	mov    %esp,%ebp
  8012cb:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012d4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012d8:	74 30                	je     80130a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012da:	eb 16                	jmp    8012f2 <strlcpy+0x2a>
			*dst++ = *src++;
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	8d 50 01             	lea    0x1(%eax),%edx
  8012e2:	89 55 08             	mov    %edx,0x8(%ebp)
  8012e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012e8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012eb:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012ee:	8a 12                	mov    (%edx),%dl
  8012f0:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012f2:	ff 4d 10             	decl   0x10(%ebp)
  8012f5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f9:	74 09                	je     801304 <strlcpy+0x3c>
  8012fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fe:	8a 00                	mov    (%eax),%al
  801300:	84 c0                	test   %al,%al
  801302:	75 d8                	jne    8012dc <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801304:	8b 45 08             	mov    0x8(%ebp),%eax
  801307:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80130a:	8b 55 08             	mov    0x8(%ebp),%edx
  80130d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801310:	29 c2                	sub    %eax,%edx
  801312:	89 d0                	mov    %edx,%eax
}
  801314:	c9                   	leave  
  801315:	c3                   	ret    

00801316 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801316:	55                   	push   %ebp
  801317:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801319:	eb 06                	jmp    801321 <strcmp+0xb>
		p++, q++;
  80131b:	ff 45 08             	incl   0x8(%ebp)
  80131e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801321:	8b 45 08             	mov    0x8(%ebp),%eax
  801324:	8a 00                	mov    (%eax),%al
  801326:	84 c0                	test   %al,%al
  801328:	74 0e                	je     801338 <strcmp+0x22>
  80132a:	8b 45 08             	mov    0x8(%ebp),%eax
  80132d:	8a 10                	mov    (%eax),%dl
  80132f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801332:	8a 00                	mov    (%eax),%al
  801334:	38 c2                	cmp    %al,%dl
  801336:	74 e3                	je     80131b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801338:	8b 45 08             	mov    0x8(%ebp),%eax
  80133b:	8a 00                	mov    (%eax),%al
  80133d:	0f b6 d0             	movzbl %al,%edx
  801340:	8b 45 0c             	mov    0xc(%ebp),%eax
  801343:	8a 00                	mov    (%eax),%al
  801345:	0f b6 c0             	movzbl %al,%eax
  801348:	29 c2                	sub    %eax,%edx
  80134a:	89 d0                	mov    %edx,%eax
}
  80134c:	5d                   	pop    %ebp
  80134d:	c3                   	ret    

0080134e <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80134e:	55                   	push   %ebp
  80134f:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801351:	eb 09                	jmp    80135c <strncmp+0xe>
		n--, p++, q++;
  801353:	ff 4d 10             	decl   0x10(%ebp)
  801356:	ff 45 08             	incl   0x8(%ebp)
  801359:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80135c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801360:	74 17                	je     801379 <strncmp+0x2b>
  801362:	8b 45 08             	mov    0x8(%ebp),%eax
  801365:	8a 00                	mov    (%eax),%al
  801367:	84 c0                	test   %al,%al
  801369:	74 0e                	je     801379 <strncmp+0x2b>
  80136b:	8b 45 08             	mov    0x8(%ebp),%eax
  80136e:	8a 10                	mov    (%eax),%dl
  801370:	8b 45 0c             	mov    0xc(%ebp),%eax
  801373:	8a 00                	mov    (%eax),%al
  801375:	38 c2                	cmp    %al,%dl
  801377:	74 da                	je     801353 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801379:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80137d:	75 07                	jne    801386 <strncmp+0x38>
		return 0;
  80137f:	b8 00 00 00 00       	mov    $0x0,%eax
  801384:	eb 14                	jmp    80139a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801386:	8b 45 08             	mov    0x8(%ebp),%eax
  801389:	8a 00                	mov    (%eax),%al
  80138b:	0f b6 d0             	movzbl %al,%edx
  80138e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801391:	8a 00                	mov    (%eax),%al
  801393:	0f b6 c0             	movzbl %al,%eax
  801396:	29 c2                	sub    %eax,%edx
  801398:	89 d0                	mov    %edx,%eax
}
  80139a:	5d                   	pop    %ebp
  80139b:	c3                   	ret    

0080139c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
  80139f:	83 ec 04             	sub    $0x4,%esp
  8013a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013a8:	eb 12                	jmp    8013bc <strchr+0x20>
		if (*s == c)
  8013aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ad:	8a 00                	mov    (%eax),%al
  8013af:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013b2:	75 05                	jne    8013b9 <strchr+0x1d>
			return (char *) s;
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	eb 11                	jmp    8013ca <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8013b9:	ff 45 08             	incl   0x8(%ebp)
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	84 c0                	test   %al,%al
  8013c3:	75 e5                	jne    8013aa <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013c5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013ca:	c9                   	leave  
  8013cb:	c3                   	ret    

008013cc <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013cc:	55                   	push   %ebp
  8013cd:	89 e5                	mov    %esp,%ebp
  8013cf:	83 ec 04             	sub    $0x4,%esp
  8013d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013d8:	eb 0d                	jmp    8013e7 <strfind+0x1b>
		if (*s == c)
  8013da:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dd:	8a 00                	mov    (%eax),%al
  8013df:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013e2:	74 0e                	je     8013f2 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013e4:	ff 45 08             	incl   0x8(%ebp)
  8013e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ea:	8a 00                	mov    (%eax),%al
  8013ec:	84 c0                	test   %al,%al
  8013ee:	75 ea                	jne    8013da <strfind+0xe>
  8013f0:	eb 01                	jmp    8013f3 <strfind+0x27>
		if (*s == c)
			break;
  8013f2:	90                   	nop
	return (char *) s;
  8013f3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013f6:	c9                   	leave  
  8013f7:	c3                   	ret    

008013f8 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013f8:	55                   	push   %ebp
  8013f9:	89 e5                	mov    %esp,%ebp
  8013fb:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801401:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801404:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801408:	76 63                	jbe    80146d <memset+0x75>
		uint64 data_block = c;
  80140a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140d:	99                   	cltd   
  80140e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801411:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801414:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801417:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80141a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80141e:	c1 e0 08             	shl    $0x8,%eax
  801421:	09 45 f0             	or     %eax,-0x10(%ebp)
  801424:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801427:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80142a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80142d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801431:	c1 e0 10             	shl    $0x10,%eax
  801434:	09 45 f0             	or     %eax,-0x10(%ebp)
  801437:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80143a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80143d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801440:	89 c2                	mov    %eax,%edx
  801442:	b8 00 00 00 00       	mov    $0x0,%eax
  801447:	09 45 f0             	or     %eax,-0x10(%ebp)
  80144a:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80144d:	eb 18                	jmp    801467 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80144f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801452:	8d 41 08             	lea    0x8(%ecx),%eax
  801455:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801458:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80145b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80145e:	89 01                	mov    %eax,(%ecx)
  801460:	89 51 04             	mov    %edx,0x4(%ecx)
  801463:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801467:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80146b:	77 e2                	ja     80144f <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80146d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801471:	74 23                	je     801496 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801473:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801476:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801479:	eb 0e                	jmp    801489 <memset+0x91>
			*p8++ = (uint8)c;
  80147b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80147e:	8d 50 01             	lea    0x1(%eax),%edx
  801481:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801484:	8b 55 0c             	mov    0xc(%ebp),%edx
  801487:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801489:	8b 45 10             	mov    0x10(%ebp),%eax
  80148c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80148f:	89 55 10             	mov    %edx,0x10(%ebp)
  801492:	85 c0                	test   %eax,%eax
  801494:	75 e5                	jne    80147b <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801496:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801499:	c9                   	leave  
  80149a:	c3                   	ret    

0080149b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80149b:	55                   	push   %ebp
  80149c:	89 e5                	mov    %esp,%ebp
  80149e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8014a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8014a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014aa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8014ad:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014b1:	76 24                	jbe    8014d7 <memcpy+0x3c>
		while(n >= 8){
  8014b3:	eb 1c                	jmp    8014d1 <memcpy+0x36>
			*d64 = *s64;
  8014b5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014b8:	8b 50 04             	mov    0x4(%eax),%edx
  8014bb:	8b 00                	mov    (%eax),%eax
  8014bd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014c0:	89 01                	mov    %eax,(%ecx)
  8014c2:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014c5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014c9:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014cd:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014d1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014d5:	77 de                	ja     8014b5 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014d7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014db:	74 31                	je     80150e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014dd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014e9:	eb 16                	jmp    801501 <memcpy+0x66>
			*d8++ = *s8++;
  8014eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014ee:	8d 50 01             	lea    0x1(%eax),%edx
  8014f1:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014f4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014f7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014fa:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014fd:	8a 12                	mov    (%edx),%dl
  8014ff:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801501:	8b 45 10             	mov    0x10(%ebp),%eax
  801504:	8d 50 ff             	lea    -0x1(%eax),%edx
  801507:	89 55 10             	mov    %edx,0x10(%ebp)
  80150a:	85 c0                	test   %eax,%eax
  80150c:	75 dd                	jne    8014eb <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80150e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801511:	c9                   	leave  
  801512:	c3                   	ret    

00801513 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801513:	55                   	push   %ebp
  801514:	89 e5                	mov    %esp,%ebp
  801516:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801519:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80151f:	8b 45 08             	mov    0x8(%ebp),%eax
  801522:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801525:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801528:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80152b:	73 50                	jae    80157d <memmove+0x6a>
  80152d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801530:	8b 45 10             	mov    0x10(%ebp),%eax
  801533:	01 d0                	add    %edx,%eax
  801535:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801538:	76 43                	jbe    80157d <memmove+0x6a>
		s += n;
  80153a:	8b 45 10             	mov    0x10(%ebp),%eax
  80153d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801540:	8b 45 10             	mov    0x10(%ebp),%eax
  801543:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801546:	eb 10                	jmp    801558 <memmove+0x45>
			*--d = *--s;
  801548:	ff 4d f8             	decl   -0x8(%ebp)
  80154b:	ff 4d fc             	decl   -0x4(%ebp)
  80154e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801551:	8a 10                	mov    (%eax),%dl
  801553:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801556:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801558:	8b 45 10             	mov    0x10(%ebp),%eax
  80155b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80155e:	89 55 10             	mov    %edx,0x10(%ebp)
  801561:	85 c0                	test   %eax,%eax
  801563:	75 e3                	jne    801548 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801565:	eb 23                	jmp    80158a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801567:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80156a:	8d 50 01             	lea    0x1(%eax),%edx
  80156d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801570:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801573:	8d 4a 01             	lea    0x1(%edx),%ecx
  801576:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801579:	8a 12                	mov    (%edx),%dl
  80157b:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80157d:	8b 45 10             	mov    0x10(%ebp),%eax
  801580:	8d 50 ff             	lea    -0x1(%eax),%edx
  801583:	89 55 10             	mov    %edx,0x10(%ebp)
  801586:	85 c0                	test   %eax,%eax
  801588:	75 dd                	jne    801567 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80158a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80158d:	c9                   	leave  
  80158e:	c3                   	ret    

0080158f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80158f:	55                   	push   %ebp
  801590:	89 e5                	mov    %esp,%ebp
  801592:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801595:	8b 45 08             	mov    0x8(%ebp),%eax
  801598:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80159b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8015a1:	eb 2a                	jmp    8015cd <memcmp+0x3e>
		if (*s1 != *s2)
  8015a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a6:	8a 10                	mov    (%eax),%dl
  8015a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ab:	8a 00                	mov    (%eax),%al
  8015ad:	38 c2                	cmp    %al,%dl
  8015af:	74 16                	je     8015c7 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8015b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015b4:	8a 00                	mov    (%eax),%al
  8015b6:	0f b6 d0             	movzbl %al,%edx
  8015b9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015bc:	8a 00                	mov    (%eax),%al
  8015be:	0f b6 c0             	movzbl %al,%eax
  8015c1:	29 c2                	sub    %eax,%edx
  8015c3:	89 d0                	mov    %edx,%eax
  8015c5:	eb 18                	jmp    8015df <memcmp+0x50>
		s1++, s2++;
  8015c7:	ff 45 fc             	incl   -0x4(%ebp)
  8015ca:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015d3:	89 55 10             	mov    %edx,0x10(%ebp)
  8015d6:	85 c0                	test   %eax,%eax
  8015d8:	75 c9                	jne    8015a3 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015da:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015df:	c9                   	leave  
  8015e0:	c3                   	ret    

008015e1 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015e1:	55                   	push   %ebp
  8015e2:	89 e5                	mov    %esp,%ebp
  8015e4:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015e7:	8b 55 08             	mov    0x8(%ebp),%edx
  8015ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ed:	01 d0                	add    %edx,%eax
  8015ef:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015f2:	eb 15                	jmp    801609 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f7:	8a 00                	mov    (%eax),%al
  8015f9:	0f b6 d0             	movzbl %al,%edx
  8015fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ff:	0f b6 c0             	movzbl %al,%eax
  801602:	39 c2                	cmp    %eax,%edx
  801604:	74 0d                	je     801613 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801606:	ff 45 08             	incl   0x8(%ebp)
  801609:	8b 45 08             	mov    0x8(%ebp),%eax
  80160c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80160f:	72 e3                	jb     8015f4 <memfind+0x13>
  801611:	eb 01                	jmp    801614 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801613:	90                   	nop
	return (void *) s;
  801614:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801617:	c9                   	leave  
  801618:	c3                   	ret    

00801619 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801619:	55                   	push   %ebp
  80161a:	89 e5                	mov    %esp,%ebp
  80161c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80161f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801626:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80162d:	eb 03                	jmp    801632 <strtol+0x19>
		s++;
  80162f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	8a 00                	mov    (%eax),%al
  801637:	3c 20                	cmp    $0x20,%al
  801639:	74 f4                	je     80162f <strtol+0x16>
  80163b:	8b 45 08             	mov    0x8(%ebp),%eax
  80163e:	8a 00                	mov    (%eax),%al
  801640:	3c 09                	cmp    $0x9,%al
  801642:	74 eb                	je     80162f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	8a 00                	mov    (%eax),%al
  801649:	3c 2b                	cmp    $0x2b,%al
  80164b:	75 05                	jne    801652 <strtol+0x39>
		s++;
  80164d:	ff 45 08             	incl   0x8(%ebp)
  801650:	eb 13                	jmp    801665 <strtol+0x4c>
	else if (*s == '-')
  801652:	8b 45 08             	mov    0x8(%ebp),%eax
  801655:	8a 00                	mov    (%eax),%al
  801657:	3c 2d                	cmp    $0x2d,%al
  801659:	75 0a                	jne    801665 <strtol+0x4c>
		s++, neg = 1;
  80165b:	ff 45 08             	incl   0x8(%ebp)
  80165e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801665:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801669:	74 06                	je     801671 <strtol+0x58>
  80166b:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80166f:	75 20                	jne    801691 <strtol+0x78>
  801671:	8b 45 08             	mov    0x8(%ebp),%eax
  801674:	8a 00                	mov    (%eax),%al
  801676:	3c 30                	cmp    $0x30,%al
  801678:	75 17                	jne    801691 <strtol+0x78>
  80167a:	8b 45 08             	mov    0x8(%ebp),%eax
  80167d:	40                   	inc    %eax
  80167e:	8a 00                	mov    (%eax),%al
  801680:	3c 78                	cmp    $0x78,%al
  801682:	75 0d                	jne    801691 <strtol+0x78>
		s += 2, base = 16;
  801684:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801688:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80168f:	eb 28                	jmp    8016b9 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801691:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801695:	75 15                	jne    8016ac <strtol+0x93>
  801697:	8b 45 08             	mov    0x8(%ebp),%eax
  80169a:	8a 00                	mov    (%eax),%al
  80169c:	3c 30                	cmp    $0x30,%al
  80169e:	75 0c                	jne    8016ac <strtol+0x93>
		s++, base = 8;
  8016a0:	ff 45 08             	incl   0x8(%ebp)
  8016a3:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8016aa:	eb 0d                	jmp    8016b9 <strtol+0xa0>
	else if (base == 0)
  8016ac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016b0:	75 07                	jne    8016b9 <strtol+0xa0>
		base = 10;
  8016b2:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8016b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bc:	8a 00                	mov    (%eax),%al
  8016be:	3c 2f                	cmp    $0x2f,%al
  8016c0:	7e 19                	jle    8016db <strtol+0xc2>
  8016c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c5:	8a 00                	mov    (%eax),%al
  8016c7:	3c 39                	cmp    $0x39,%al
  8016c9:	7f 10                	jg     8016db <strtol+0xc2>
			dig = *s - '0';
  8016cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ce:	8a 00                	mov    (%eax),%al
  8016d0:	0f be c0             	movsbl %al,%eax
  8016d3:	83 e8 30             	sub    $0x30,%eax
  8016d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016d9:	eb 42                	jmp    80171d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	8a 00                	mov    (%eax),%al
  8016e0:	3c 60                	cmp    $0x60,%al
  8016e2:	7e 19                	jle    8016fd <strtol+0xe4>
  8016e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e7:	8a 00                	mov    (%eax),%al
  8016e9:	3c 7a                	cmp    $0x7a,%al
  8016eb:	7f 10                	jg     8016fd <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f0:	8a 00                	mov    (%eax),%al
  8016f2:	0f be c0             	movsbl %al,%eax
  8016f5:	83 e8 57             	sub    $0x57,%eax
  8016f8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016fb:	eb 20                	jmp    80171d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801700:	8a 00                	mov    (%eax),%al
  801702:	3c 40                	cmp    $0x40,%al
  801704:	7e 39                	jle    80173f <strtol+0x126>
  801706:	8b 45 08             	mov    0x8(%ebp),%eax
  801709:	8a 00                	mov    (%eax),%al
  80170b:	3c 5a                	cmp    $0x5a,%al
  80170d:	7f 30                	jg     80173f <strtol+0x126>
			dig = *s - 'A' + 10;
  80170f:	8b 45 08             	mov    0x8(%ebp),%eax
  801712:	8a 00                	mov    (%eax),%al
  801714:	0f be c0             	movsbl %al,%eax
  801717:	83 e8 37             	sub    $0x37,%eax
  80171a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80171d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801720:	3b 45 10             	cmp    0x10(%ebp),%eax
  801723:	7d 19                	jge    80173e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801725:	ff 45 08             	incl   0x8(%ebp)
  801728:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80172b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80172f:	89 c2                	mov    %eax,%edx
  801731:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801734:	01 d0                	add    %edx,%eax
  801736:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801739:	e9 7b ff ff ff       	jmp    8016b9 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80173e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80173f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801743:	74 08                	je     80174d <strtol+0x134>
		*endptr = (char *) s;
  801745:	8b 45 0c             	mov    0xc(%ebp),%eax
  801748:	8b 55 08             	mov    0x8(%ebp),%edx
  80174b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80174d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801751:	74 07                	je     80175a <strtol+0x141>
  801753:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801756:	f7 d8                	neg    %eax
  801758:	eb 03                	jmp    80175d <strtol+0x144>
  80175a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80175d:	c9                   	leave  
  80175e:	c3                   	ret    

0080175f <ltostr>:

void
ltostr(long value, char *str)
{
  80175f:	55                   	push   %ebp
  801760:	89 e5                	mov    %esp,%ebp
  801762:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801765:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80176c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801773:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801777:	79 13                	jns    80178c <ltostr+0x2d>
	{
		neg = 1;
  801779:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801780:	8b 45 0c             	mov    0xc(%ebp),%eax
  801783:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801786:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801789:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80178c:	8b 45 08             	mov    0x8(%ebp),%eax
  80178f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801794:	99                   	cltd   
  801795:	f7 f9                	idiv   %ecx
  801797:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80179a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80179d:	8d 50 01             	lea    0x1(%eax),%edx
  8017a0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017a3:	89 c2                	mov    %eax,%edx
  8017a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a8:	01 d0                	add    %edx,%eax
  8017aa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017ad:	83 c2 30             	add    $0x30,%edx
  8017b0:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8017b2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8017b5:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8017ba:	f7 e9                	imul   %ecx
  8017bc:	c1 fa 02             	sar    $0x2,%edx
  8017bf:	89 c8                	mov    %ecx,%eax
  8017c1:	c1 f8 1f             	sar    $0x1f,%eax
  8017c4:	29 c2                	sub    %eax,%edx
  8017c6:	89 d0                	mov    %edx,%eax
  8017c8:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017cb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017cf:	75 bb                	jne    80178c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017d1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017db:	48                   	dec    %eax
  8017dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017df:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017e3:	74 3d                	je     801822 <ltostr+0xc3>
		start = 1 ;
  8017e5:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017ec:	eb 34                	jmp    801822 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f4:	01 d0                	add    %edx,%eax
  8017f6:	8a 00                	mov    (%eax),%al
  8017f8:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801801:	01 c2                	add    %eax,%edx
  801803:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801806:	8b 45 0c             	mov    0xc(%ebp),%eax
  801809:	01 c8                	add    %ecx,%eax
  80180b:	8a 00                	mov    (%eax),%al
  80180d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80180f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801812:	8b 45 0c             	mov    0xc(%ebp),%eax
  801815:	01 c2                	add    %eax,%edx
  801817:	8a 45 eb             	mov    -0x15(%ebp),%al
  80181a:	88 02                	mov    %al,(%edx)
		start++ ;
  80181c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80181f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801822:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801825:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801828:	7c c4                	jl     8017ee <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80182a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80182d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801830:	01 d0                	add    %edx,%eax
  801832:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801835:	90                   	nop
  801836:	c9                   	leave  
  801837:	c3                   	ret    

00801838 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801838:	55                   	push   %ebp
  801839:	89 e5                	mov    %esp,%ebp
  80183b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80183e:	ff 75 08             	pushl  0x8(%ebp)
  801841:	e8 c4 f9 ff ff       	call   80120a <strlen>
  801846:	83 c4 04             	add    $0x4,%esp
  801849:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80184c:	ff 75 0c             	pushl  0xc(%ebp)
  80184f:	e8 b6 f9 ff ff       	call   80120a <strlen>
  801854:	83 c4 04             	add    $0x4,%esp
  801857:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80185a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801861:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801868:	eb 17                	jmp    801881 <strcconcat+0x49>
		final[s] = str1[s] ;
  80186a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80186d:	8b 45 10             	mov    0x10(%ebp),%eax
  801870:	01 c2                	add    %eax,%edx
  801872:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801875:	8b 45 08             	mov    0x8(%ebp),%eax
  801878:	01 c8                	add    %ecx,%eax
  80187a:	8a 00                	mov    (%eax),%al
  80187c:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80187e:	ff 45 fc             	incl   -0x4(%ebp)
  801881:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801884:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801887:	7c e1                	jl     80186a <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801889:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801890:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801897:	eb 1f                	jmp    8018b8 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801899:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80189c:	8d 50 01             	lea    0x1(%eax),%edx
  80189f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8018a2:	89 c2                	mov    %eax,%edx
  8018a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8018a7:	01 c2                	add    %eax,%edx
  8018a9:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018af:	01 c8                	add    %ecx,%eax
  8018b1:	8a 00                	mov    (%eax),%al
  8018b3:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8018b5:	ff 45 f8             	incl   -0x8(%ebp)
  8018b8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018bb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018be:	7c d9                	jl     801899 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018c0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8018c6:	01 d0                	add    %edx,%eax
  8018c8:	c6 00 00             	movb   $0x0,(%eax)
}
  8018cb:	90                   	nop
  8018cc:	c9                   	leave  
  8018cd:	c3                   	ret    

008018ce <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018ce:	55                   	push   %ebp
  8018cf:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8018d4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018da:	8b 45 14             	mov    0x14(%ebp),%eax
  8018dd:	8b 00                	mov    (%eax),%eax
  8018df:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e9:	01 d0                	add    %edx,%eax
  8018eb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018f1:	eb 0c                	jmp    8018ff <strsplit+0x31>
			*string++ = 0;
  8018f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f6:	8d 50 01             	lea    0x1(%eax),%edx
  8018f9:	89 55 08             	mov    %edx,0x8(%ebp)
  8018fc:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801902:	8a 00                	mov    (%eax),%al
  801904:	84 c0                	test   %al,%al
  801906:	74 18                	je     801920 <strsplit+0x52>
  801908:	8b 45 08             	mov    0x8(%ebp),%eax
  80190b:	8a 00                	mov    (%eax),%al
  80190d:	0f be c0             	movsbl %al,%eax
  801910:	50                   	push   %eax
  801911:	ff 75 0c             	pushl  0xc(%ebp)
  801914:	e8 83 fa ff ff       	call   80139c <strchr>
  801919:	83 c4 08             	add    $0x8,%esp
  80191c:	85 c0                	test   %eax,%eax
  80191e:	75 d3                	jne    8018f3 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801920:	8b 45 08             	mov    0x8(%ebp),%eax
  801923:	8a 00                	mov    (%eax),%al
  801925:	84 c0                	test   %al,%al
  801927:	74 5a                	je     801983 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801929:	8b 45 14             	mov    0x14(%ebp),%eax
  80192c:	8b 00                	mov    (%eax),%eax
  80192e:	83 f8 0f             	cmp    $0xf,%eax
  801931:	75 07                	jne    80193a <strsplit+0x6c>
		{
			return 0;
  801933:	b8 00 00 00 00       	mov    $0x0,%eax
  801938:	eb 66                	jmp    8019a0 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80193a:	8b 45 14             	mov    0x14(%ebp),%eax
  80193d:	8b 00                	mov    (%eax),%eax
  80193f:	8d 48 01             	lea    0x1(%eax),%ecx
  801942:	8b 55 14             	mov    0x14(%ebp),%edx
  801945:	89 0a                	mov    %ecx,(%edx)
  801947:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80194e:	8b 45 10             	mov    0x10(%ebp),%eax
  801951:	01 c2                	add    %eax,%edx
  801953:	8b 45 08             	mov    0x8(%ebp),%eax
  801956:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801958:	eb 03                	jmp    80195d <strsplit+0x8f>
			string++;
  80195a:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80195d:	8b 45 08             	mov    0x8(%ebp),%eax
  801960:	8a 00                	mov    (%eax),%al
  801962:	84 c0                	test   %al,%al
  801964:	74 8b                	je     8018f1 <strsplit+0x23>
  801966:	8b 45 08             	mov    0x8(%ebp),%eax
  801969:	8a 00                	mov    (%eax),%al
  80196b:	0f be c0             	movsbl %al,%eax
  80196e:	50                   	push   %eax
  80196f:	ff 75 0c             	pushl  0xc(%ebp)
  801972:	e8 25 fa ff ff       	call   80139c <strchr>
  801977:	83 c4 08             	add    $0x8,%esp
  80197a:	85 c0                	test   %eax,%eax
  80197c:	74 dc                	je     80195a <strsplit+0x8c>
			string++;
	}
  80197e:	e9 6e ff ff ff       	jmp    8018f1 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801983:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801984:	8b 45 14             	mov    0x14(%ebp),%eax
  801987:	8b 00                	mov    (%eax),%eax
  801989:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801990:	8b 45 10             	mov    0x10(%ebp),%eax
  801993:	01 d0                	add    %edx,%eax
  801995:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80199b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8019a0:	c9                   	leave  
  8019a1:	c3                   	ret    

008019a2 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8019a2:	55                   	push   %ebp
  8019a3:	89 e5                	mov    %esp,%ebp
  8019a5:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8019a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ab:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8019ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019b5:	eb 4a                	jmp    801a01 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8019b7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bd:	01 c2                	add    %eax,%edx
  8019bf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c5:	01 c8                	add    %ecx,%eax
  8019c7:	8a 00                	mov    (%eax),%al
  8019c9:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d1:	01 d0                	add    %edx,%eax
  8019d3:	8a 00                	mov    (%eax),%al
  8019d5:	3c 40                	cmp    $0x40,%al
  8019d7:	7e 25                	jle    8019fe <str2lower+0x5c>
  8019d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019df:	01 d0                	add    %edx,%eax
  8019e1:	8a 00                	mov    (%eax),%al
  8019e3:	3c 5a                	cmp    $0x5a,%al
  8019e5:	7f 17                	jg     8019fe <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019e7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ed:	01 d0                	add    %edx,%eax
  8019ef:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8019f5:	01 ca                	add    %ecx,%edx
  8019f7:	8a 12                	mov    (%edx),%dl
  8019f9:	83 c2 20             	add    $0x20,%edx
  8019fc:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019fe:	ff 45 fc             	incl   -0x4(%ebp)
  801a01:	ff 75 0c             	pushl  0xc(%ebp)
  801a04:	e8 01 f8 ff ff       	call   80120a <strlen>
  801a09:	83 c4 04             	add    $0x4,%esp
  801a0c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a0f:	7f a6                	jg     8019b7 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801a11:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a14:	c9                   	leave  
  801a15:	c3                   	ret    

00801a16 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801a16:	55                   	push   %ebp
  801a17:	89 e5                	mov    %esp,%ebp
  801a19:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801a1c:	a1 08 40 80 00       	mov    0x804008,%eax
  801a21:	85 c0                	test   %eax,%eax
  801a23:	74 2d                	je     801a52 <uheap_init+0x3c>
	{
		buddy_init();
  801a25:	e8 e8 0c 00 00       	call   802712 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a2a:	e8 92 0b 00 00       	call   8025c1 <sys_get_uheap_strategy>
  801a2f:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801a34:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801a3b:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801a3e:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801a45:	00 00 80 
		__firstTimeFlag = 0;
  801a48:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801a4f:	00 00 00 
	}
}
  801a52:	90                   	nop
  801a53:	c9                   	leave  
  801a54:	c3                   	ret    

00801a55 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801a55:	55                   	push   %ebp
  801a56:	89 e5                	mov    %esp,%ebp
  801a58:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801a5b:	83 ec 0c             	sub    $0xc,%esp
  801a5e:	68 00 10 00 00       	push   $0x1000
  801a63:	e8 52 01 00 00       	call   801bba <malloc>
  801a68:	83 c4 10             	add    $0x10,%esp
  801a6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801a6e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801a72:	75 0a                	jne    801a7e <create_buddy_space+0x29>
			return NULL;
  801a74:	b8 00 00 00 00       	mov    $0x0,%eax
  801a79:	e9 9f 00 00 00       	jmp    801b1d <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801a7e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a81:	a1 20 41 80 00       	mov    0x804120,%eax
  801a86:	29 c2                	sub    %eax,%edx
  801a88:	89 d0                	mov    %edx,%eax
  801a8a:	c1 e8 0c             	shr    $0xc,%eax
  801a8d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801a90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a93:	01 c0                	add    %eax,%eax
  801a95:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801a9c:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801aa0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aa3:	05 00 08 00 00       	add    $0x800,%eax
  801aa8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801aab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801aae:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801ab1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ab4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801ab8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801abc:	75 14                	jne    801ad2 <create_buddy_space+0x7d>
  801abe:	83 ec 04             	sub    $0x4,%esp
  801ac1:	68 c8 39 80 00       	push   $0x8039c8
  801ac6:	6a 2f                	push   $0x2f
  801ac8:	68 eb 39 80 00       	push   $0x8039eb
  801acd:	e8 91 ed ff ff       	call   800863 <_panic>
  801ad2:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801ad8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801adb:	89 50 02             	mov    %edx,0x2(%eax)
  801ade:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ae1:	8b 40 02             	mov    0x2(%eax),%eax
  801ae4:	85 c0                	test   %eax,%eax
  801ae6:	74 0d                	je     801af5 <create_buddy_space+0xa0>
  801ae8:	a1 10 41 80 00       	mov    0x804110,%eax
  801aed:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801af0:	89 50 06             	mov    %edx,0x6(%eax)
  801af3:	eb 08                	jmp    801afd <create_buddy_space+0xa8>
  801af5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801af8:	a3 14 41 80 00       	mov    %eax,0x804114
  801afd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b00:	a3 10 41 80 00       	mov    %eax,0x804110
  801b05:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b08:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801b0f:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801b14:	40                   	inc    %eax
  801b15:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801b1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801b1d:	c9                   	leave  
  801b1e:	c3                   	ret    

00801b1f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801b1f:	55                   	push   %ebp
  801b20:	89 e5                	mov    %esp,%ebp
  801b22:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801b25:	8b 45 08             	mov    0x8(%ebp),%eax
  801b28:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801b2b:	a1 20 41 80 00       	mov    0x804120,%eax
  801b30:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801b33:	72 16                	jb     801b4b <delete_buddy_space+0x2c>
  801b35:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b3a:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801b3d:	73 0c                	jae    801b4b <delete_buddy_space+0x2c>
  801b3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b42:	25 ff 0f 00 00       	and    $0xfff,%eax
  801b47:	85 c0                	test   %eax,%eax
  801b49:	74 14                	je     801b5f <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801b4b:	ff 75 f4             	pushl  -0xc(%ebp)
  801b4e:	68 f8 39 80 00       	push   $0x8039f8
  801b53:	6a 3e                	push   $0x3e
  801b55:	68 eb 39 80 00       	push   $0x8039eb
  801b5a:	e8 04 ed ff ff       	call   800863 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801b5f:	a1 20 41 80 00       	mov    0x804120,%eax
  801b64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b67:	29 c2                	sub    %eax,%edx
  801b69:	89 d0                	mov    %edx,%eax
  801b6b:	c1 e8 0c             	shr    $0xc,%eax
  801b6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801b71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b74:	01 c0                	add    %eax,%eax
  801b76:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b7d:	c1 e8 1c             	shr    $0x1c,%eax
  801b80:	83 f8 02             	cmp    $0x2,%eax
  801b83:	74 14                	je     801b99 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801b85:	ff 75 f4             	pushl  -0xc(%ebp)
  801b88:	68 24 3a 80 00       	push   $0x803a24
  801b8d:	6a 41                	push   $0x41
  801b8f:	68 eb 39 80 00       	push   $0x8039eb
  801b94:	e8 ca ec ff ff       	call   800863 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801b99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b9c:	01 c0                	add    %eax,%eax
  801b9e:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801ba5:	01 00 00 10 
		free(va);
  801ba9:	83 ec 0c             	sub    $0xc,%esp
  801bac:	ff 75 08             	pushl  0x8(%ebp)
  801baf:	e8 8e 02 00 00       	call   801e42 <free>
  801bb4:	83 c4 10             	add    $0x10,%esp
}
  801bb7:	90                   	nop
  801bb8:	c9                   	leave  
  801bb9:	c3                   	ret    

00801bba <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801bba:	55                   	push   %ebp
  801bbb:	89 e5                	mov    %esp,%ebp
  801bbd:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801bc0:	e8 51 fe ff ff       	call   801a16 <uheap_init>
	if (size == 0) return NULL ;
  801bc5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bc9:	75 0a                	jne    801bd5 <malloc+0x1b>
  801bcb:	b8 00 00 00 00       	mov    $0x0,%eax
  801bd0:	e9 6b 02 00 00       	jmp    801e40 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801bd5:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801bdc:	77 13                	ja     801bf1 <malloc+0x37>
			return alloc_block(size);
  801bde:	83 ec 0c             	sub    $0xc,%esp
  801be1:	ff 75 08             	pushl  0x8(%ebp)
  801be4:	e8 e4 0b 00 00       	call   8027cd <alloc_block>
  801be9:	83 c4 10             	add    $0x10,%esp
  801bec:	e9 4f 02 00 00       	jmp    801e40 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801bf1:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801bf8:	76 0a                	jbe    801c04 <malloc+0x4a>
			return NULL;
  801bfa:	b8 00 00 00 00       	mov    $0x0,%eax
  801bff:	e9 3c 02 00 00       	jmp    801e40 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801c04:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801c0b:	8b 55 08             	mov    0x8(%ebp),%edx
  801c0e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c11:	01 d0                	add    %edx,%eax
  801c13:	48                   	dec    %eax
  801c14:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c17:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c1a:	ba 00 00 00 00       	mov    $0x0,%edx
  801c1f:	f7 75 d4             	divl   -0x2c(%ebp)
  801c22:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c25:	29 d0                	sub    %edx,%eax
  801c27:	c1 e8 0c             	shr    $0xc,%eax
  801c2a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801c2d:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801c34:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801c37:	01 c0                	add    %eax,%eax
  801c39:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801c3c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801c3f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c46:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801c49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801c50:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801c57:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801c5e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801c65:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c6c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801c73:	eb 64                	jmp    801cd9 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801c75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c78:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801c7d:	01 c0                	add    %eax,%eax
  801c7f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c86:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801c8b:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801c8e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c91:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c94:	75 0e                	jne    801ca4 <malloc+0xea>
			{
				exLink = cur;
  801c96:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c99:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801c9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c9f:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801ca2:	eb 3b                	jmp    801cdf <malloc+0x125>
			}
			if (len > wLen)
  801ca4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801ca7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801caa:	76 12                	jbe    801cbe <malloc+0x104>
			{
				wLen = len;
  801cac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801caf:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801cb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801cb8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cbb:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801cbe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc1:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801cc4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc7:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ccc:	01 c0                	add    %eax,%eax
  801cce:	40                   	inc    %eax
  801ccf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cd6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  801cd9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cdd:	75 96                	jne    801c75 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801cdf:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ce3:	74 4f                	je     801d34 <malloc+0x17a>
		{
			idx = exLink - 1;
  801ce5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ce8:	48                   	dec    %eax
  801ce9:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  801cec:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cf0:	75 1c                	jne    801d0e <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801cf2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cf5:	01 c0                	add    %eax,%eax
  801cf7:	40                   	inc    %eax
  801cf8:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801cff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801d02:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801d09:	e9 e2 00 00 00       	jmp    801df0 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  801d0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d11:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801d16:	01 c0                	add    %eax,%eax
  801d18:	8d 50 01             	lea    0x1(%eax),%edx
  801d1b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d1e:	01 c0                	add    %eax,%eax
  801d20:	40                   	inc    %eax
  801d21:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d28:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801d2f:	e9 bc 00 00 00       	jmp    801df0 <malloc+0x236>
		}
		else if (wLen > need)
  801d34:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d37:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801d3a:	76 77                	jbe    801db3 <malloc+0x1f9>
		{
			idx = wLink - 1;
  801d3c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d3f:	48                   	dec    %eax
  801d40:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801d43:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801d46:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801d49:	01 d0                	add    %edx,%eax
  801d4b:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  801d4e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d51:	01 c0                	add    %eax,%eax
  801d53:	89 c2                	mov    %eax,%edx
  801d55:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d58:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801d5b:	0d 00 00 00 30       	or     $0x30000000,%eax
  801d60:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801d67:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d6a:	01 c0                	add    %eax,%eax
  801d6c:	8d 50 01             	lea    0x1(%eax),%edx
  801d6f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d72:	01 c0                	add    %eax,%eax
  801d74:	40                   	inc    %eax
  801d75:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d7c:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801d83:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801d87:	75 12                	jne    801d9b <malloc+0x1e1>
				__uhm[head] = r + 1;
  801d89:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d8c:	8d 50 01             	lea    0x1(%eax),%edx
  801d8f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801d92:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801d99:	eb 55                	jmp    801df0 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801d9b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d9e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801da3:	01 c0                	add    %eax,%eax
  801da5:	40                   	inc    %eax
  801da6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801da9:	42                   	inc    %edx
  801daa:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801db1:	eb 3d                	jmp    801df0 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801db3:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801db9:	a1 20 41 80 00       	mov    0x804120,%eax
  801dbe:	29 c2                	sub    %eax,%edx
  801dc0:	89 d0                	mov    %edx,%eax
  801dc2:	c1 e8 0c             	shr    $0xc,%eax
  801dc5:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801dc8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801dcb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801dce:	01 d0                	add    %edx,%eax
  801dd0:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801dd3:	76 07                	jbe    801ddc <malloc+0x222>
				return NULL;
  801dd5:	b8 00 00 00 00       	mov    $0x0,%eax
  801dda:	eb 64                	jmp    801e40 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  801ddc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ddf:	c1 e0 0c             	shl    $0xc,%eax
  801de2:	89 c2                	mov    %eax,%edx
  801de4:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801de9:	01 d0                	add    %edx,%eax
  801deb:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801df0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801df3:	01 c0                	add    %eax,%eax
  801df5:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801df8:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801dfe:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801e05:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e08:	01 c0                	add    %eax,%eax
  801e0a:	40                   	inc    %eax
  801e0b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801e12:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801e16:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e19:	c1 e0 0c             	shl    $0xc,%eax
  801e1c:	89 c2                	mov    %eax,%edx
  801e1e:	a1 20 41 80 00       	mov    0x804120,%eax
  801e23:	01 d0                	add    %edx,%eax
  801e25:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  801e28:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e2b:	c1 e0 0c             	shl    $0xc,%eax
  801e2e:	83 ec 08             	sub    $0x8,%esp
  801e31:	50                   	push   %eax
  801e32:	ff 75 b8             	pushl  -0x48(%ebp)
  801e35:	e8 bc 08 00 00       	call   8026f6 <sys_allocate_user_mem>
  801e3a:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  801e3d:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  801e40:	c9                   	leave  
  801e41:	c3                   	ret    

00801e42 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801e42:	55                   	push   %ebp
  801e43:	89 e5                	mov    %esp,%ebp
  801e45:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801e48:	8b 45 08             	mov    0x8(%ebp),%eax
  801e4b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  801e4e:	a1 20 41 80 00       	mov    0x804120,%eax
  801e53:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801e56:	72 0a                	jb     801e62 <free+0x20>
  801e58:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e5d:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801e60:	72 17                	jb     801e79 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801e62:	ff 75 d4             	pushl  -0x2c(%ebp)
  801e65:	68 58 3a 80 00       	push   $0x803a58
  801e6a:	68 a8 00 00 00       	push   $0xa8
  801e6f:	68 eb 39 80 00       	push   $0x8039eb
  801e74:	e8 ea e9 ff ff       	call   800863 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801e79:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e7c:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801e7f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e82:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e87:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801e8a:	a1 20 41 80 00       	mov    0x804120,%eax
  801e8f:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801e92:	29 c2                	sub    %eax,%edx
  801e94:	89 d0                	mov    %edx,%eax
  801e96:	c1 e8 0c             	shr    $0xc,%eax
  801e99:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801e9c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801e9f:	01 c0                	add    %eax,%eax
  801ea1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ea8:	c1 e8 1c             	shr    $0x1c,%eax
  801eab:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  801eae:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  801eb2:	75 1b                	jne    801ecf <free+0x8d>
  801eb4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801eb7:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801eba:	74 13                	je     801ecf <free+0x8d>
		{
			free_block(virtual_address);
  801ebc:	83 ec 0c             	sub    $0xc,%esp
  801ebf:	ff 75 08             	pushl  0x8(%ebp)
  801ec2:	e8 d5 0b 00 00       	call   802a9c <free_block>
  801ec7:	83 c4 10             	add    $0x10,%esp
			return;
  801eca:	e9 58 02 00 00       	jmp    802127 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  801ecf:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  801ed3:	75 08                	jne    801edd <free+0x9b>
  801ed5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ed8:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801edb:	74 17                	je     801ef4 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  801edd:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ee0:	68 58 3a 80 00       	push   $0x803a58
  801ee5:	68 b4 00 00 00       	push   $0xb4
  801eea:	68 eb 39 80 00       	push   $0x8039eb
  801eef:	e8 6f e9 ff ff       	call   800863 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  801ef4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ef7:	01 c0                	add    %eax,%eax
  801ef9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f00:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801f05:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  801f08:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801f0b:	c1 e0 0c             	shl    $0xc,%eax
  801f0e:	83 ec 08             	sub    $0x8,%esp
  801f11:	50                   	push   %eax
  801f12:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f15:	e8 c0 07 00 00       	call   8026da <sys_free_user_mem>
  801f1a:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801f1d:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  801f24:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801f27:	01 c0                	add    %eax,%eax
  801f29:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801f2c:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801f32:	a1 20 41 80 00       	mov    0x804120,%eax
  801f37:	29 c2                	sub    %eax,%edx
  801f39:	89 d0                	mov    %edx,%eax
  801f3b:	c1 e8 0c             	shr    $0xc,%eax
  801f3e:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  801f41:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801f48:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801f4f:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f52:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f59:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  801f5c:	eb 21                	jmp    801f7f <free+0x13d>
		{
			pp = prv;
  801f5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f61:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  801f64:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f67:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801f6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f6d:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801f72:	01 c0                	add    %eax,%eax
  801f74:	40                   	inc    %eax
  801f75:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f7c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  801f7f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f83:	74 09                	je     801f8e <free+0x14c>
  801f85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f88:	48                   	dec    %eax
  801f89:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f8c:	72 d0                	jb     801f5e <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  801f8e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801f91:	01 c0                	add    %eax,%eax
  801f93:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801f9a:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  801f9e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801fa1:	01 c0                	add    %eax,%eax
  801fa3:	40                   	inc    %eax
  801fa4:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801fab:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  801faf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801fb2:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801fb5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801fb8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801fbb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fbe:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc4:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  801fc7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801fcb:	74 6b                	je     802038 <free+0x1f6>
  801fcd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fd0:	8d 48 ff             	lea    -0x1(%eax),%ecx
  801fd3:	8b 55 c8             	mov    -0x38(%ebp),%edx
  801fd6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801fd9:	01 d0                	add    %edx,%eax
  801fdb:	39 c1                	cmp    %eax,%ecx
  801fdd:	75 59                	jne    802038 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801fdf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fe2:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801fe7:	01 c0                	add    %eax,%eax
  801fe9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ff0:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801ff5:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  801ff8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ffb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802000:	01 c0                	add    %eax,%eax
  802002:	40                   	inc    %eax
  802003:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80200a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  80200d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802010:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802015:	01 c0                	add    %eax,%eax
  802017:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80201e:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  802022:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802025:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80202a:	01 c0                	add    %eax,%eax
  80202c:	40                   	inc    %eax
  80202d:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802034:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  802038:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80203c:	74 44                	je     802082 <free+0x240>
  80203e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802041:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802046:	01 c0                	add    %eax,%eax
  802048:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80204f:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802054:	89 c2                	mov    %eax,%edx
  802056:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802059:	01 d0                	add    %edx,%eax
  80205b:	48                   	dec    %eax
  80205c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80205f:	75 21                	jne    802082 <free+0x240>
		{
			start = prv - 1;
  802061:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802064:	48                   	dec    %eax
  802065:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  802068:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80206b:	01 c0                	add    %eax,%eax
  80206d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802074:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802079:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  80207c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80207f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  802082:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802085:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802088:	01 d0                	add    %edx,%eax
  80208a:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  80208d:	75 3e                	jne    8020cd <free+0x28b>
		{
			__uhm[2 * start] = 0;
  80208f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802092:	01 c0                	add    %eax,%eax
  802094:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80209b:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  80209f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020a2:	01 c0                	add    %eax,%eax
  8020a4:	40                   	inc    %eax
  8020a5:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8020ac:	00 00 00 00 
			link = 0;
  8020b0:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  8020b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020ba:	c1 e0 0c             	shl    $0xc,%eax
  8020bd:	89 c2                	mov    %eax,%edx
  8020bf:	a1 20 41 80 00       	mov    0x804120,%eax
  8020c4:	01 d0                	add    %edx,%eax
  8020c6:	a3 4c 40 80 00       	mov    %eax,0x80404c
  8020cb:	eb 2e                	jmp    8020fb <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  8020cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020d0:	01 c0                	add    %eax,%eax
  8020d2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8020d5:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  8020db:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  8020e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e5:	01 c0                	add    %eax,%eax
  8020e7:	8d 50 01             	lea    0x1(%eax),%edx
  8020ea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020ed:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  8020f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020f7:	40                   	inc    %eax
  8020f8:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  8020fb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8020ff:	75 0f                	jne    802110 <free+0x2ce>
			__uhm[head] = link;
  802101:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802104:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802107:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80210e:	eb 17                	jmp    802127 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  802110:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802113:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802118:	01 c0                	add    %eax,%eax
  80211a:	8d 50 01             	lea    0x1(%eax),%edx
  80211d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802120:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  802127:	c9                   	leave  
  802128:	c3                   	ret    

00802129 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802129:	55                   	push   %ebp
  80212a:	89 e5                	mov    %esp,%ebp
  80212c:	83 ec 18             	sub    $0x18,%esp
  80212f:	8b 45 10             	mov    0x10(%ebp),%eax
  802132:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802135:	e8 dc f8 ff ff       	call   801a16 <uheap_init>
	if (size == 0) return NULL ;
  80213a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80213e:	75 07                	jne    802147 <smalloc+0x1e>
  802140:	b8 00 00 00 00       	mov    $0x0,%eax
  802145:	eb 17                	jmp    80215e <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  802147:	83 ec 04             	sub    $0x4,%esp
  80214a:	68 7c 3a 80 00       	push   $0x803a7c
  80214f:	68 fa 00 00 00       	push   $0xfa
  802154:	68 eb 39 80 00       	push   $0x8039eb
  802159:	e8 05 e7 ff ff       	call   800863 <_panic>
}
  80215e:	c9                   	leave  
  80215f:	c3                   	ret    

00802160 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802160:	55                   	push   %ebp
  802161:	89 e5                	mov    %esp,%ebp
  802163:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802166:	e8 ab f8 ff ff       	call   801a16 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  80216b:	83 ec 04             	sub    $0x4,%esp
  80216e:	68 a4 3a 80 00       	push   $0x803aa4
  802173:	68 0a 01 00 00       	push   $0x10a
  802178:	68 eb 39 80 00       	push   $0x8039eb
  80217d:	e8 e1 e6 ff ff       	call   800863 <_panic>

00802182 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802182:	55                   	push   %ebp
  802183:	89 e5                	mov    %esp,%ebp
  802185:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802188:	83 ec 04             	sub    $0x4,%esp
  80218b:	68 c8 3a 80 00       	push   $0x803ac8
  802190:	68 19 01 00 00       	push   $0x119
  802195:	68 eb 39 80 00       	push   $0x8039eb
  80219a:	e8 c4 e6 ff ff       	call   800863 <_panic>

0080219f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80219f:	55                   	push   %ebp
  8021a0:	89 e5                	mov    %esp,%ebp
  8021a2:	57                   	push   %edi
  8021a3:	56                   	push   %esi
  8021a4:	53                   	push   %ebx
  8021a5:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8021a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ab:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021ae:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021b1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021b4:	8b 7d 18             	mov    0x18(%ebp),%edi
  8021b7:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8021ba:	cd 30                	int    $0x30
  8021bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8021bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8021c2:	83 c4 10             	add    $0x10,%esp
  8021c5:	5b                   	pop    %ebx
  8021c6:	5e                   	pop    %esi
  8021c7:	5f                   	pop    %edi
  8021c8:	5d                   	pop    %ebp
  8021c9:	c3                   	ret    

008021ca <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8021ca:	55                   	push   %ebp
  8021cb:	89 e5                	mov    %esp,%ebp
  8021cd:	83 ec 04             	sub    $0x4,%esp
  8021d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8021d3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8021d6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8021d9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8021dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e0:	6a 00                	push   $0x0
  8021e2:	51                   	push   %ecx
  8021e3:	52                   	push   %edx
  8021e4:	ff 75 0c             	pushl  0xc(%ebp)
  8021e7:	50                   	push   %eax
  8021e8:	6a 00                	push   $0x0
  8021ea:	e8 b0 ff ff ff       	call   80219f <syscall>
  8021ef:	83 c4 18             	add    $0x18,%esp
}
  8021f2:	90                   	nop
  8021f3:	c9                   	leave  
  8021f4:	c3                   	ret    

008021f5 <sys_cgetc>:

int
sys_cgetc(void)
{
  8021f5:	55                   	push   %ebp
  8021f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8021f8:	6a 00                	push   $0x0
  8021fa:	6a 00                	push   $0x0
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 00                	push   $0x0
  802200:	6a 00                	push   $0x0
  802202:	6a 02                	push   $0x2
  802204:	e8 96 ff ff ff       	call   80219f <syscall>
  802209:	83 c4 18             	add    $0x18,%esp
}
  80220c:	c9                   	leave  
  80220d:	c3                   	ret    

0080220e <sys_lock_cons>:

void sys_lock_cons(void)
{
  80220e:	55                   	push   %ebp
  80220f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802211:	6a 00                	push   $0x0
  802213:	6a 00                	push   $0x0
  802215:	6a 00                	push   $0x0
  802217:	6a 00                	push   $0x0
  802219:	6a 00                	push   $0x0
  80221b:	6a 03                	push   $0x3
  80221d:	e8 7d ff ff ff       	call   80219f <syscall>
  802222:	83 c4 18             	add    $0x18,%esp
}
  802225:	90                   	nop
  802226:	c9                   	leave  
  802227:	c3                   	ret    

00802228 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802228:	55                   	push   %ebp
  802229:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80222b:	6a 00                	push   $0x0
  80222d:	6a 00                	push   $0x0
  80222f:	6a 00                	push   $0x0
  802231:	6a 00                	push   $0x0
  802233:	6a 00                	push   $0x0
  802235:	6a 04                	push   $0x4
  802237:	e8 63 ff ff ff       	call   80219f <syscall>
  80223c:	83 c4 18             	add    $0x18,%esp
}
  80223f:	90                   	nop
  802240:	c9                   	leave  
  802241:	c3                   	ret    

00802242 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802242:	55                   	push   %ebp
  802243:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802245:	8b 55 0c             	mov    0xc(%ebp),%edx
  802248:	8b 45 08             	mov    0x8(%ebp),%eax
  80224b:	6a 00                	push   $0x0
  80224d:	6a 00                	push   $0x0
  80224f:	6a 00                	push   $0x0
  802251:	52                   	push   %edx
  802252:	50                   	push   %eax
  802253:	6a 08                	push   $0x8
  802255:	e8 45 ff ff ff       	call   80219f <syscall>
  80225a:	83 c4 18             	add    $0x18,%esp
}
  80225d:	c9                   	leave  
  80225e:	c3                   	ret    

0080225f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80225f:	55                   	push   %ebp
  802260:	89 e5                	mov    %esp,%ebp
  802262:	56                   	push   %esi
  802263:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802264:	8b 75 18             	mov    0x18(%ebp),%esi
  802267:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80226a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80226d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802270:	8b 45 08             	mov    0x8(%ebp),%eax
  802273:	56                   	push   %esi
  802274:	53                   	push   %ebx
  802275:	51                   	push   %ecx
  802276:	52                   	push   %edx
  802277:	50                   	push   %eax
  802278:	6a 09                	push   $0x9
  80227a:	e8 20 ff ff ff       	call   80219f <syscall>
  80227f:	83 c4 18             	add    $0x18,%esp
}
  802282:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802285:	5b                   	pop    %ebx
  802286:	5e                   	pop    %esi
  802287:	5d                   	pop    %ebp
  802288:	c3                   	ret    

00802289 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802289:	55                   	push   %ebp
  80228a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80228c:	6a 00                	push   $0x0
  80228e:	6a 00                	push   $0x0
  802290:	6a 00                	push   $0x0
  802292:	6a 00                	push   $0x0
  802294:	ff 75 08             	pushl  0x8(%ebp)
  802297:	6a 0a                	push   $0xa
  802299:	e8 01 ff ff ff       	call   80219f <syscall>
  80229e:	83 c4 18             	add    $0x18,%esp
}
  8022a1:	c9                   	leave  
  8022a2:	c3                   	ret    

008022a3 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022a3:	55                   	push   %ebp
  8022a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8022a6:	6a 00                	push   $0x0
  8022a8:	6a 00                	push   $0x0
  8022aa:	6a 00                	push   $0x0
  8022ac:	ff 75 0c             	pushl  0xc(%ebp)
  8022af:	ff 75 08             	pushl  0x8(%ebp)
  8022b2:	6a 0b                	push   $0xb
  8022b4:	e8 e6 fe ff ff       	call   80219f <syscall>
  8022b9:	83 c4 18             	add    $0x18,%esp
}
  8022bc:	c9                   	leave  
  8022bd:	c3                   	ret    

008022be <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8022be:	55                   	push   %ebp
  8022bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8022c1:	6a 00                	push   $0x0
  8022c3:	6a 00                	push   $0x0
  8022c5:	6a 00                	push   $0x0
  8022c7:	6a 00                	push   $0x0
  8022c9:	6a 00                	push   $0x0
  8022cb:	6a 0c                	push   $0xc
  8022cd:	e8 cd fe ff ff       	call   80219f <syscall>
  8022d2:	83 c4 18             	add    $0x18,%esp
}
  8022d5:	c9                   	leave  
  8022d6:	c3                   	ret    

008022d7 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8022d7:	55                   	push   %ebp
  8022d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8022da:	6a 00                	push   $0x0
  8022dc:	6a 00                	push   $0x0
  8022de:	6a 00                	push   $0x0
  8022e0:	6a 00                	push   $0x0
  8022e2:	6a 00                	push   $0x0
  8022e4:	6a 0d                	push   $0xd
  8022e6:	e8 b4 fe ff ff       	call   80219f <syscall>
  8022eb:	83 c4 18             	add    $0x18,%esp
}
  8022ee:	c9                   	leave  
  8022ef:	c3                   	ret    

008022f0 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8022f0:	55                   	push   %ebp
  8022f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8022f3:	6a 00                	push   $0x0
  8022f5:	6a 00                	push   $0x0
  8022f7:	6a 00                	push   $0x0
  8022f9:	6a 00                	push   $0x0
  8022fb:	6a 00                	push   $0x0
  8022fd:	6a 0e                	push   $0xe
  8022ff:	e8 9b fe ff ff       	call   80219f <syscall>
  802304:	83 c4 18             	add    $0x18,%esp
}
  802307:	c9                   	leave  
  802308:	c3                   	ret    

00802309 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802309:	55                   	push   %ebp
  80230a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80230c:	6a 00                	push   $0x0
  80230e:	6a 00                	push   $0x0
  802310:	6a 00                	push   $0x0
  802312:	6a 00                	push   $0x0
  802314:	6a 00                	push   $0x0
  802316:	6a 0f                	push   $0xf
  802318:	e8 82 fe ff ff       	call   80219f <syscall>
  80231d:	83 c4 18             	add    $0x18,%esp
}
  802320:	c9                   	leave  
  802321:	c3                   	ret    

00802322 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802322:	55                   	push   %ebp
  802323:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802325:	6a 00                	push   $0x0
  802327:	6a 00                	push   $0x0
  802329:	6a 00                	push   $0x0
  80232b:	6a 00                	push   $0x0
  80232d:	ff 75 08             	pushl  0x8(%ebp)
  802330:	6a 10                	push   $0x10
  802332:	e8 68 fe ff ff       	call   80219f <syscall>
  802337:	83 c4 18             	add    $0x18,%esp
}
  80233a:	c9                   	leave  
  80233b:	c3                   	ret    

0080233c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80233c:	55                   	push   %ebp
  80233d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80233f:	6a 00                	push   $0x0
  802341:	6a 00                	push   $0x0
  802343:	6a 00                	push   $0x0
  802345:	6a 00                	push   $0x0
  802347:	6a 00                	push   $0x0
  802349:	6a 11                	push   $0x11
  80234b:	e8 4f fe ff ff       	call   80219f <syscall>
  802350:	83 c4 18             	add    $0x18,%esp
}
  802353:	90                   	nop
  802354:	c9                   	leave  
  802355:	c3                   	ret    

00802356 <sys_cputc>:

void
sys_cputc(const char c)
{
  802356:	55                   	push   %ebp
  802357:	89 e5                	mov    %esp,%ebp
  802359:	83 ec 04             	sub    $0x4,%esp
  80235c:	8b 45 08             	mov    0x8(%ebp),%eax
  80235f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802362:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802366:	6a 00                	push   $0x0
  802368:	6a 00                	push   $0x0
  80236a:	6a 00                	push   $0x0
  80236c:	6a 00                	push   $0x0
  80236e:	50                   	push   %eax
  80236f:	6a 01                	push   $0x1
  802371:	e8 29 fe ff ff       	call   80219f <syscall>
  802376:	83 c4 18             	add    $0x18,%esp
}
  802379:	90                   	nop
  80237a:	c9                   	leave  
  80237b:	c3                   	ret    

0080237c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80237c:	55                   	push   %ebp
  80237d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80237f:	6a 00                	push   $0x0
  802381:	6a 00                	push   $0x0
  802383:	6a 00                	push   $0x0
  802385:	6a 00                	push   $0x0
  802387:	6a 00                	push   $0x0
  802389:	6a 14                	push   $0x14
  80238b:	e8 0f fe ff ff       	call   80219f <syscall>
  802390:	83 c4 18             	add    $0x18,%esp
}
  802393:	90                   	nop
  802394:	c9                   	leave  
  802395:	c3                   	ret    

00802396 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802396:	55                   	push   %ebp
  802397:	89 e5                	mov    %esp,%ebp
  802399:	83 ec 04             	sub    $0x4,%esp
  80239c:	8b 45 10             	mov    0x10(%ebp),%eax
  80239f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023a2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023a5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ac:	6a 00                	push   $0x0
  8023ae:	51                   	push   %ecx
  8023af:	52                   	push   %edx
  8023b0:	ff 75 0c             	pushl  0xc(%ebp)
  8023b3:	50                   	push   %eax
  8023b4:	6a 15                	push   $0x15
  8023b6:	e8 e4 fd ff ff       	call   80219f <syscall>
  8023bb:	83 c4 18             	add    $0x18,%esp
}
  8023be:	c9                   	leave  
  8023bf:	c3                   	ret    

008023c0 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8023c0:	55                   	push   %ebp
  8023c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8023c3:	8b 55 10             	mov    0x10(%ebp),%edx
  8023c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023c9:	6a 00                	push   $0x0
  8023cb:	6a 00                	push   $0x0
  8023cd:	52                   	push   %edx
  8023ce:	50                   	push   %eax
  8023cf:	ff 75 08             	pushl  0x8(%ebp)
  8023d2:	6a 16                	push   $0x16
  8023d4:	e8 c6 fd ff ff       	call   80219f <syscall>
  8023d9:	83 c4 18             	add    $0x18,%esp
}
  8023dc:	c9                   	leave  
  8023dd:	c3                   	ret    

008023de <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8023de:	55                   	push   %ebp
  8023df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8023e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e7:	6a 00                	push   $0x0
  8023e9:	6a 00                	push   $0x0
  8023eb:	6a 00                	push   $0x0
  8023ed:	52                   	push   %edx
  8023ee:	50                   	push   %eax
  8023ef:	6a 17                	push   $0x17
  8023f1:	e8 a9 fd ff ff       	call   80219f <syscall>
  8023f6:	83 c4 18             	add    $0x18,%esp
}
  8023f9:	c9                   	leave  
  8023fa:	c3                   	ret    

008023fb <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8023fb:	55                   	push   %ebp
  8023fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8023fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  802401:	8b 45 08             	mov    0x8(%ebp),%eax
  802404:	6a 00                	push   $0x0
  802406:	6a 00                	push   $0x0
  802408:	6a 00                	push   $0x0
  80240a:	52                   	push   %edx
  80240b:	50                   	push   %eax
  80240c:	6a 18                	push   $0x18
  80240e:	e8 8c fd ff ff       	call   80219f <syscall>
  802413:	83 c4 18             	add    $0x18,%esp
}
  802416:	c9                   	leave  
  802417:	c3                   	ret    

00802418 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802418:	55                   	push   %ebp
  802419:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80241b:	8b 45 08             	mov    0x8(%ebp),%eax
  80241e:	6a 00                	push   $0x0
  802420:	ff 75 14             	pushl  0x14(%ebp)
  802423:	ff 75 10             	pushl  0x10(%ebp)
  802426:	ff 75 0c             	pushl  0xc(%ebp)
  802429:	50                   	push   %eax
  80242a:	6a 19                	push   $0x19
  80242c:	e8 6e fd ff ff       	call   80219f <syscall>
  802431:	83 c4 18             	add    $0x18,%esp
}
  802434:	c9                   	leave  
  802435:	c3                   	ret    

00802436 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802436:	55                   	push   %ebp
  802437:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802439:	8b 45 08             	mov    0x8(%ebp),%eax
  80243c:	6a 00                	push   $0x0
  80243e:	6a 00                	push   $0x0
  802440:	6a 00                	push   $0x0
  802442:	6a 00                	push   $0x0
  802444:	50                   	push   %eax
  802445:	6a 1a                	push   $0x1a
  802447:	e8 53 fd ff ff       	call   80219f <syscall>
  80244c:	83 c4 18             	add    $0x18,%esp
}
  80244f:	90                   	nop
  802450:	c9                   	leave  
  802451:	c3                   	ret    

00802452 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802452:	55                   	push   %ebp
  802453:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802455:	8b 45 08             	mov    0x8(%ebp),%eax
  802458:	6a 00                	push   $0x0
  80245a:	6a 00                	push   $0x0
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	50                   	push   %eax
  802461:	6a 1b                	push   $0x1b
  802463:	e8 37 fd ff ff       	call   80219f <syscall>
  802468:	83 c4 18             	add    $0x18,%esp
}
  80246b:	c9                   	leave  
  80246c:	c3                   	ret    

0080246d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80246d:	55                   	push   %ebp
  80246e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802470:	6a 00                	push   $0x0
  802472:	6a 00                	push   $0x0
  802474:	6a 00                	push   $0x0
  802476:	6a 00                	push   $0x0
  802478:	6a 00                	push   $0x0
  80247a:	6a 05                	push   $0x5
  80247c:	e8 1e fd ff ff       	call   80219f <syscall>
  802481:	83 c4 18             	add    $0x18,%esp
}
  802484:	c9                   	leave  
  802485:	c3                   	ret    

00802486 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802486:	55                   	push   %ebp
  802487:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802489:	6a 00                	push   $0x0
  80248b:	6a 00                	push   $0x0
  80248d:	6a 00                	push   $0x0
  80248f:	6a 00                	push   $0x0
  802491:	6a 00                	push   $0x0
  802493:	6a 06                	push   $0x6
  802495:	e8 05 fd ff ff       	call   80219f <syscall>
  80249a:	83 c4 18             	add    $0x18,%esp
}
  80249d:	c9                   	leave  
  80249e:	c3                   	ret    

0080249f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80249f:	55                   	push   %ebp
  8024a0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024a2:	6a 00                	push   $0x0
  8024a4:	6a 00                	push   $0x0
  8024a6:	6a 00                	push   $0x0
  8024a8:	6a 00                	push   $0x0
  8024aa:	6a 00                	push   $0x0
  8024ac:	6a 07                	push   $0x7
  8024ae:	e8 ec fc ff ff       	call   80219f <syscall>
  8024b3:	83 c4 18             	add    $0x18,%esp
}
  8024b6:	c9                   	leave  
  8024b7:	c3                   	ret    

008024b8 <sys_exit_env>:


void sys_exit_env(void)
{
  8024b8:	55                   	push   %ebp
  8024b9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8024bb:	6a 00                	push   $0x0
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 00                	push   $0x0
  8024c1:	6a 00                	push   $0x0
  8024c3:	6a 00                	push   $0x0
  8024c5:	6a 1c                	push   $0x1c
  8024c7:	e8 d3 fc ff ff       	call   80219f <syscall>
  8024cc:	83 c4 18             	add    $0x18,%esp
}
  8024cf:	90                   	nop
  8024d0:	c9                   	leave  
  8024d1:	c3                   	ret    

008024d2 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8024d2:	55                   	push   %ebp
  8024d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8024d5:	6a 00                	push   $0x0
  8024d7:	6a 00                	push   $0x0
  8024d9:	ff 75 10             	pushl  0x10(%ebp)
  8024dc:	ff 75 0c             	pushl  0xc(%ebp)
  8024df:	ff 75 08             	pushl  0x8(%ebp)
  8024e2:	6a 13                	push   $0x13
  8024e4:	e8 b6 fc ff ff       	call   80219f <syscall>
  8024e9:	83 c4 18             	add    $0x18,%esp
	return ;
  8024ec:	90                   	nop
}
  8024ed:	c9                   	leave  
  8024ee:	c3                   	ret    

008024ef <sys_rcr2>:
uint32 sys_rcr2()
{
  8024ef:	55                   	push   %ebp
  8024f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8024f2:	6a 00                	push   $0x0
  8024f4:	6a 00                	push   $0x0
  8024f6:	6a 00                	push   $0x0
  8024f8:	6a 00                	push   $0x0
  8024fa:	6a 00                	push   $0x0
  8024fc:	6a 1e                	push   $0x1e
  8024fe:	e8 9c fc ff ff       	call   80219f <syscall>
  802503:	83 c4 18             	add    $0x18,%esp
}
  802506:	c9                   	leave  
  802507:	c3                   	ret    

00802508 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802508:	55                   	push   %ebp
  802509:	89 e5                	mov    %esp,%ebp
  80250b:	83 ec 04             	sub    $0x4,%esp
  80250e:	8b 45 08             	mov    0x8(%ebp),%eax
  802511:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802514:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802518:	6a 00                	push   $0x0
  80251a:	6a 00                	push   $0x0
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	50                   	push   %eax
  802521:	6a 1f                	push   $0x1f
  802523:	e8 77 fc ff ff       	call   80219f <syscall>
  802528:	83 c4 18             	add    $0x18,%esp
	return ;
  80252b:	90                   	nop
}
  80252c:	c9                   	leave  
  80252d:	c3                   	ret    

0080252e <rsttst>:
void rsttst()
{
  80252e:	55                   	push   %ebp
  80252f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802531:	6a 00                	push   $0x0
  802533:	6a 00                	push   $0x0
  802535:	6a 00                	push   $0x0
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	6a 21                	push   $0x21
  80253d:	e8 5d fc ff ff       	call   80219f <syscall>
  802542:	83 c4 18             	add    $0x18,%esp
	return ;
  802545:	90                   	nop
}
  802546:	c9                   	leave  
  802547:	c3                   	ret    

00802548 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802548:	55                   	push   %ebp
  802549:	89 e5                	mov    %esp,%ebp
  80254b:	83 ec 04             	sub    $0x4,%esp
  80254e:	8b 45 14             	mov    0x14(%ebp),%eax
  802551:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802554:	8b 55 18             	mov    0x18(%ebp),%edx
  802557:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80255b:	52                   	push   %edx
  80255c:	50                   	push   %eax
  80255d:	ff 75 10             	pushl  0x10(%ebp)
  802560:	ff 75 0c             	pushl  0xc(%ebp)
  802563:	ff 75 08             	pushl  0x8(%ebp)
  802566:	6a 20                	push   $0x20
  802568:	e8 32 fc ff ff       	call   80219f <syscall>
  80256d:	83 c4 18             	add    $0x18,%esp
	return ;
  802570:	90                   	nop
}
  802571:	c9                   	leave  
  802572:	c3                   	ret    

00802573 <chktst>:
void chktst(uint32 n)
{
  802573:	55                   	push   %ebp
  802574:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802576:	6a 00                	push   $0x0
  802578:	6a 00                	push   $0x0
  80257a:	6a 00                	push   $0x0
  80257c:	6a 00                	push   $0x0
  80257e:	ff 75 08             	pushl  0x8(%ebp)
  802581:	6a 22                	push   $0x22
  802583:	e8 17 fc ff ff       	call   80219f <syscall>
  802588:	83 c4 18             	add    $0x18,%esp
	return ;
  80258b:	90                   	nop
}
  80258c:	c9                   	leave  
  80258d:	c3                   	ret    

0080258e <inctst>:

void inctst()
{
  80258e:	55                   	push   %ebp
  80258f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	6a 00                	push   $0x0
  802597:	6a 00                	push   $0x0
  802599:	6a 00                	push   $0x0
  80259b:	6a 23                	push   $0x23
  80259d:	e8 fd fb ff ff       	call   80219f <syscall>
  8025a2:	83 c4 18             	add    $0x18,%esp
	return ;
  8025a5:	90                   	nop
}
  8025a6:	c9                   	leave  
  8025a7:	c3                   	ret    

008025a8 <gettst>:
uint32 gettst()
{
  8025a8:	55                   	push   %ebp
  8025a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 00                	push   $0x0
  8025b3:	6a 00                	push   $0x0
  8025b5:	6a 24                	push   $0x24
  8025b7:	e8 e3 fb ff ff       	call   80219f <syscall>
  8025bc:	83 c4 18             	add    $0x18,%esp
}
  8025bf:	c9                   	leave  
  8025c0:	c3                   	ret    

008025c1 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8025c1:	55                   	push   %ebp
  8025c2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 00                	push   $0x0
  8025ca:	6a 00                	push   $0x0
  8025cc:	6a 00                	push   $0x0
  8025ce:	6a 25                	push   $0x25
  8025d0:	e8 ca fb ff ff       	call   80219f <syscall>
  8025d5:	83 c4 18             	add    $0x18,%esp
  8025d8:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8025dd:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8025e2:	c9                   	leave  
  8025e3:	c3                   	ret    

008025e4 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8025e4:	55                   	push   %ebp
  8025e5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8025e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ea:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8025ef:	6a 00                	push   $0x0
  8025f1:	6a 00                	push   $0x0
  8025f3:	6a 00                	push   $0x0
  8025f5:	6a 00                	push   $0x0
  8025f7:	ff 75 08             	pushl  0x8(%ebp)
  8025fa:	6a 26                	push   $0x26
  8025fc:	e8 9e fb ff ff       	call   80219f <syscall>
  802601:	83 c4 18             	add    $0x18,%esp
	return ;
  802604:	90                   	nop
}
  802605:	c9                   	leave  
  802606:	c3                   	ret    

00802607 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802607:	55                   	push   %ebp
  802608:	89 e5                	mov    %esp,%ebp
  80260a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80260b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80260e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802611:	8b 55 0c             	mov    0xc(%ebp),%edx
  802614:	8b 45 08             	mov    0x8(%ebp),%eax
  802617:	6a 00                	push   $0x0
  802619:	53                   	push   %ebx
  80261a:	51                   	push   %ecx
  80261b:	52                   	push   %edx
  80261c:	50                   	push   %eax
  80261d:	6a 27                	push   $0x27
  80261f:	e8 7b fb ff ff       	call   80219f <syscall>
  802624:	83 c4 18             	add    $0x18,%esp
}
  802627:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80262a:	c9                   	leave  
  80262b:	c3                   	ret    

0080262c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80262c:	55                   	push   %ebp
  80262d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80262f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802632:	8b 45 08             	mov    0x8(%ebp),%eax
  802635:	6a 00                	push   $0x0
  802637:	6a 00                	push   $0x0
  802639:	6a 00                	push   $0x0
  80263b:	52                   	push   %edx
  80263c:	50                   	push   %eax
  80263d:	6a 28                	push   $0x28
  80263f:	e8 5b fb ff ff       	call   80219f <syscall>
  802644:	83 c4 18             	add    $0x18,%esp
}
  802647:	c9                   	leave  
  802648:	c3                   	ret    

00802649 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802649:	55                   	push   %ebp
  80264a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80264c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80264f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802652:	8b 45 08             	mov    0x8(%ebp),%eax
  802655:	6a 00                	push   $0x0
  802657:	51                   	push   %ecx
  802658:	ff 75 10             	pushl  0x10(%ebp)
  80265b:	52                   	push   %edx
  80265c:	50                   	push   %eax
  80265d:	6a 29                	push   $0x29
  80265f:	e8 3b fb ff ff       	call   80219f <syscall>
  802664:	83 c4 18             	add    $0x18,%esp
}
  802667:	c9                   	leave  
  802668:	c3                   	ret    

00802669 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802669:	55                   	push   %ebp
  80266a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	ff 75 10             	pushl  0x10(%ebp)
  802673:	ff 75 0c             	pushl  0xc(%ebp)
  802676:	ff 75 08             	pushl  0x8(%ebp)
  802679:	6a 12                	push   $0x12
  80267b:	e8 1f fb ff ff       	call   80219f <syscall>
  802680:	83 c4 18             	add    $0x18,%esp
	return ;
  802683:	90                   	nop
}
  802684:	c9                   	leave  
  802685:	c3                   	ret    

00802686 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802686:	55                   	push   %ebp
  802687:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802689:	8b 55 0c             	mov    0xc(%ebp),%edx
  80268c:	8b 45 08             	mov    0x8(%ebp),%eax
  80268f:	6a 00                	push   $0x0
  802691:	6a 00                	push   $0x0
  802693:	6a 00                	push   $0x0
  802695:	52                   	push   %edx
  802696:	50                   	push   %eax
  802697:	6a 2a                	push   $0x2a
  802699:	e8 01 fb ff ff       	call   80219f <syscall>
  80269e:	83 c4 18             	add    $0x18,%esp
	return;
  8026a1:	90                   	nop
}
  8026a2:	c9                   	leave  
  8026a3:	c3                   	ret    

008026a4 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026a4:	55                   	push   %ebp
  8026a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 00                	push   $0x0
  8026ab:	6a 00                	push   $0x0
  8026ad:	6a 00                	push   $0x0
  8026af:	6a 00                	push   $0x0
  8026b1:	6a 2b                	push   $0x2b
  8026b3:	e8 e7 fa ff ff       	call   80219f <syscall>
  8026b8:	83 c4 18             	add    $0x18,%esp
}
  8026bb:	c9                   	leave  
  8026bc:	c3                   	ret    

008026bd <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8026bd:	55                   	push   %ebp
  8026be:	89 e5                	mov    %esp,%ebp
  8026c0:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8026c3:	83 ec 04             	sub    $0x4,%esp
  8026c6:	68 ec 3a 80 00       	push   $0x803aec
  8026cb:	68 0a 01 00 00       	push   $0x10a
  8026d0:	68 fc 3a 80 00       	push   $0x803afc
  8026d5:	e8 89 e1 ff ff       	call   800863 <_panic>

008026da <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8026da:	55                   	push   %ebp
  8026db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 00                	push   $0x0
  8026e1:	6a 00                	push   $0x0
  8026e3:	ff 75 0c             	pushl  0xc(%ebp)
  8026e6:	ff 75 08             	pushl  0x8(%ebp)
  8026e9:	6a 33                	push   $0x33
  8026eb:	e8 af fa ff ff       	call   80219f <syscall>
  8026f0:	83 c4 18             	add    $0x18,%esp
	return;
  8026f3:	90                   	nop
}
  8026f4:	c9                   	leave  
  8026f5:	c3                   	ret    

008026f6 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8026f6:	55                   	push   %ebp
  8026f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8026f9:	6a 00                	push   $0x0
  8026fb:	6a 00                	push   $0x0
  8026fd:	6a 00                	push   $0x0
  8026ff:	ff 75 0c             	pushl  0xc(%ebp)
  802702:	ff 75 08             	pushl  0x8(%ebp)
  802705:	6a 34                	push   $0x34
  802707:	e8 93 fa ff ff       	call   80219f <syscall>
  80270c:	83 c4 18             	add    $0x18,%esp
	return ;
  80270f:	90                   	nop
}
  802710:	c9                   	leave  
  802711:	c3                   	ret    

00802712 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802712:	55                   	push   %ebp
  802713:	89 e5                	mov    %esp,%ebp
  802715:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802718:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80271f:	eb 36                	jmp    802757 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802721:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802724:	c1 e0 04             	shl    $0x4,%eax
  802727:	05 60 40 80 00       	add    $0x804060,%eax
  80272c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802732:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802735:	c1 e0 04             	shl    $0x4,%eax
  802738:	05 64 40 80 00       	add    $0x804064,%eax
  80273d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802743:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802746:	c1 e0 04             	shl    $0x4,%eax
  802749:	05 6c 40 80 00       	add    $0x80406c,%eax
  80274e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802754:	ff 45 fc             	incl   -0x4(%ebp)
  802757:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80275b:	7e c4                	jle    802721 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80275d:	90                   	nop
  80275e:	c9                   	leave  
  80275f:	c3                   	ret    

00802760 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802760:	55                   	push   %ebp
  802761:	89 e5                	mov    %esp,%ebp
  802763:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802766:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80276d:	eb 24                	jmp    802793 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80276f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802772:	c1 e0 04             	shl    $0x4,%eax
  802775:	05 6c 40 80 00       	add    $0x80406c,%eax
  80277a:	8b 00                	mov    (%eax),%eax
  80277c:	83 ec 04             	sub    $0x4,%esp
  80277f:	50                   	push   %eax
  802780:	ff 75 f4             	pushl  -0xc(%ebp)
  802783:	68 0c 3b 80 00       	push   $0x803b0c
  802788:	e8 a4 e3 ff ff       	call   800b31 <cprintf>
  80278d:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802790:	ff 45 f4             	incl   -0xc(%ebp)
  802793:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802797:	7e d6                	jle    80276f <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802799:	90                   	nop
  80279a:	c9                   	leave  
  80279b:	c3                   	ret    

0080279c <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80279c:	55                   	push   %ebp
  80279d:	89 e5                	mov    %esp,%ebp
  80279f:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8027a2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8027a6:	75 07                	jne    8027af <get_block_size+0x13>
			return 0;
  8027a8:	b8 00 00 00 00       	mov    $0x0,%eax
  8027ad:	eb 1c                	jmp    8027cb <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8027af:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b2:	83 e8 0a             	sub    $0xa,%eax
  8027b5:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8027b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027bb:	8a 00                	mov    (%eax),%al
  8027bd:	0f b6 c0             	movzbl %al,%eax
  8027c0:	ba 01 00 00 00       	mov    $0x1,%edx
  8027c5:	88 c1                	mov    %al,%cl
  8027c7:	d3 e2                	shl    %cl,%edx
  8027c9:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  8027cb:	c9                   	leave  
  8027cc:	c3                   	ret    

008027cd <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8027cd:	55                   	push   %ebp
  8027ce:	89 e5                	mov    %esp,%ebp
  8027d0:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8027d3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8027d7:	75 0a                	jne    8027e3 <alloc_block+0x16>
			return NULL;
  8027d9:	b8 00 00 00 00       	mov    $0x0,%eax
  8027de:	e9 b7 02 00 00       	jmp    802a9a <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8027e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e6:	83 c0 0a             	add    $0xa,%eax
  8027e9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8027ec:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8027f3:	eb 03                	jmp    8027f8 <alloc_block+0x2b>
		{
			target_level++;
  8027f5:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8027f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027fb:	ba 01 00 00 00       	mov    $0x1,%edx
  802800:	88 c1                	mov    %al,%cl
  802802:	d3 e2                	shl    %cl,%edx
  802804:	89 d0                	mov    %edx,%eax
  802806:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802809:	72 ea                	jb     8027f5 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80280b:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80280f:	7e 0a                	jle    80281b <alloc_block+0x4e>
			return NULL;
  802811:	b8 00 00 00 00       	mov    $0x0,%eax
  802816:	e9 7f 02 00 00       	jmp    802a9a <alloc_block+0x2cd>

		int current_level = target_level;
  80281b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80281e:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802821:	eb 03                	jmp    802826 <alloc_block+0x59>
		{
			current_level++;
  802823:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802826:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80282a:	7f 11                	jg     80283d <alloc_block+0x70>
  80282c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80282f:	c1 e0 04             	shl    $0x4,%eax
  802832:	05 60 40 80 00       	add    $0x804060,%eax
  802837:	8b 00                	mov    (%eax),%eax
  802839:	85 c0                	test   %eax,%eax
  80283b:	74 e6                	je     802823 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  80283d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802841:	0f 8e 94 00 00 00    	jle    8028db <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802847:	e8 09 f2 ff ff       	call   801a55 <create_buddy_space>
  80284c:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  80284f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802853:	75 0a                	jne    80285f <alloc_block+0x92>
				return NULL;
  802855:	b8 00 00 00 00       	mov    $0x0,%eax
  80285a:	e9 3b 02 00 00       	jmp    802a9a <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  80285f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802862:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802865:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802868:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  80286b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80286e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802872:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802876:	75 14                	jne    80288c <alloc_block+0xbf>
  802878:	83 ec 04             	sub    $0x4,%esp
  80287b:	68 1c 3b 80 00       	push   $0x803b1c
  802880:	6a 5b                	push   $0x5b
  802882:	68 3f 3b 80 00       	push   $0x803b3f
  802887:	e8 d7 df ff ff       	call   800863 <_panic>
  80288c:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802892:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802895:	89 50 02             	mov    %edx,0x2(%eax)
  802898:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80289b:	8b 40 02             	mov    0x2(%eax),%eax
  80289e:	85 c0                	test   %eax,%eax
  8028a0:	74 0d                	je     8028af <alloc_block+0xe2>
  8028a2:	a1 10 41 80 00       	mov    0x804110,%eax
  8028a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028aa:	89 50 06             	mov    %edx,0x6(%eax)
  8028ad:	eb 08                	jmp    8028b7 <alloc_block+0xea>
  8028af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028b2:	a3 14 41 80 00       	mov    %eax,0x804114
  8028b7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ba:	a3 10 41 80 00       	mov    %eax,0x804110
  8028bf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028c2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028c9:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028ce:	40                   	inc    %eax
  8028cf:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8028d4:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8028db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028de:	c1 e0 04             	shl    $0x4,%eax
  8028e1:	05 60 40 80 00       	add    $0x804060,%eax
  8028e6:	8b 00                	mov    (%eax),%eax
  8028e8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8028eb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8028ef:	75 14                	jne    802905 <alloc_block+0x138>
  8028f1:	83 ec 04             	sub    $0x4,%esp
  8028f4:	68 57 3b 80 00       	push   $0x803b57
  8028f9:	6a 60                	push   $0x60
  8028fb:	68 3f 3b 80 00       	push   $0x803b3f
  802900:	e8 5e df ff ff       	call   800863 <_panic>
  802905:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802908:	8b 40 02             	mov    0x2(%eax),%eax
  80290b:	85 c0                	test   %eax,%eax
  80290d:	74 11                	je     802920 <alloc_block+0x153>
  80290f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802912:	8b 40 02             	mov    0x2(%eax),%eax
  802915:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802918:	8b 52 06             	mov    0x6(%edx),%edx
  80291b:	89 50 06             	mov    %edx,0x6(%eax)
  80291e:	eb 14                	jmp    802934 <alloc_block+0x167>
  802920:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802923:	8b 40 06             	mov    0x6(%eax),%eax
  802926:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802929:	c1 e2 04             	shl    $0x4,%edx
  80292c:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802932:	89 02                	mov    %eax,(%edx)
  802934:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802937:	8b 40 06             	mov    0x6(%eax),%eax
  80293a:	85 c0                	test   %eax,%eax
  80293c:	74 11                	je     80294f <alloc_block+0x182>
  80293e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802941:	8b 40 06             	mov    0x6(%eax),%eax
  802944:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802947:	8b 52 02             	mov    0x2(%edx),%edx
  80294a:	89 50 02             	mov    %edx,0x2(%eax)
  80294d:	eb 14                	jmp    802963 <alloc_block+0x196>
  80294f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802952:	8b 40 02             	mov    0x2(%eax),%eax
  802955:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802958:	c1 e2 04             	shl    $0x4,%edx
  80295b:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802961:	89 02                	mov    %eax,(%edx)
  802963:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802966:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80296d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802970:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802977:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297a:	c1 e0 04             	shl    $0x4,%eax
  80297d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802982:	8b 00                	mov    (%eax),%eax
  802984:	8d 50 ff             	lea    -0x1(%eax),%edx
  802987:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80298a:	c1 e0 04             	shl    $0x4,%eax
  80298d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802992:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802994:	e9 de 00 00 00       	jmp    802a77 <alloc_block+0x2aa>
		{
			current_level--;
  802999:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  80299c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80299f:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  8029a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a5:	ba 01 00 00 00       	mov    $0x1,%edx
  8029aa:	88 c1                	mov    %al,%cl
  8029ac:	d3 e2                	shl    %cl,%edx
  8029ae:	89 d0                	mov    %edx,%eax
  8029b0:	89 c2                	mov    %eax,%edx
  8029b2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029b5:	01 d0                	add    %edx,%eax
  8029b7:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8029ba:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8029bd:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8029c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c3:	88 c2                	mov    %al,%dl
  8029c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029c8:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  8029ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029cd:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  8029d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d4:	88 c2                	mov    %al,%dl
  8029d6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029d9:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8029db:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029de:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8029e2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8029e6:	75 14                	jne    8029fc <alloc_block+0x22f>
  8029e8:	83 ec 04             	sub    $0x4,%esp
  8029eb:	68 1c 3b 80 00       	push   $0x803b1c
  8029f0:	6a 70                	push   $0x70
  8029f2:	68 3f 3b 80 00       	push   $0x803b3f
  8029f7:	e8 67 de ff ff       	call   800863 <_panic>
  8029fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ff:	c1 e0 04             	shl    $0x4,%eax
  802a02:	05 60 40 80 00       	add    $0x804060,%eax
  802a07:	8b 10                	mov    (%eax),%edx
  802a09:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a0c:	89 50 02             	mov    %edx,0x2(%eax)
  802a0f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a12:	8b 40 02             	mov    0x2(%eax),%eax
  802a15:	85 c0                	test   %eax,%eax
  802a17:	74 15                	je     802a2e <alloc_block+0x261>
  802a19:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1c:	c1 e0 04             	shl    $0x4,%eax
  802a1f:	05 60 40 80 00       	add    $0x804060,%eax
  802a24:	8b 00                	mov    (%eax),%eax
  802a26:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a29:	89 50 06             	mov    %edx,0x6(%eax)
  802a2c:	eb 11                	jmp    802a3f <alloc_block+0x272>
  802a2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a31:	c1 e0 04             	shl    $0x4,%eax
  802a34:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a3a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a3d:	89 02                	mov    %eax,(%edx)
  802a3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a42:	c1 e0 04             	shl    $0x4,%eax
  802a45:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a4b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a4e:	89 02                	mov    %eax,(%edx)
  802a50:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a53:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5d:	c1 e0 04             	shl    $0x4,%eax
  802a60:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a65:	8b 00                	mov    (%eax),%eax
  802a67:	8d 50 01             	lea    0x1(%eax),%edx
  802a6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6d:	c1 e0 04             	shl    $0x4,%eax
  802a70:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a75:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802a77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a7d:	0f 8f 16 ff ff ff    	jg     802999 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802a83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a86:	88 c2                	mov    %al,%dl
  802a88:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a8b:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802a8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a90:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802a94:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a97:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802a9a:	c9                   	leave  
  802a9b:	c3                   	ret    

00802a9c <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802a9c:	55                   	push   %ebp
  802a9d:	89 e5                	mov    %esp,%ebp
  802a9f:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802aa2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802aa6:	0f 84 6e 03 00 00    	je     802e1a <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802aac:	8b 45 08             	mov    0x8(%ebp),%eax
  802aaf:	83 e8 0a             	sub    $0xa,%eax
  802ab2:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802ab5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ab8:	8a 40 01             	mov    0x1(%eax),%al
  802abb:	84 c0                	test   %al,%al
  802abd:	0f 85 5a 03 00 00    	jne    802e1d <free_block+0x381>
			return;

		int current_level = block->level;
  802ac3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ac6:	8a 00                	mov    (%eax),%al
  802ac8:	0f b6 c0             	movzbl %al,%eax
  802acb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802ace:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ad1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802ad5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ad8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802adb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ade:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802ae1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ae4:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802ae9:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802aec:	e9 34 01 00 00       	jmp    802c25 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802af1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802af4:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802af7:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802afa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802afd:	ba 01 00 00 00       	mov    $0x1,%edx
  802b02:	88 c1                	mov    %al,%cl
  802b04:	d3 e2                	shl    %cl,%edx
  802b06:	89 d0                	mov    %edx,%eax
  802b08:	33 45 e0             	xor    -0x20(%ebp),%eax
  802b0b:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802b0e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802b11:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b14:	01 d0                	add    %edx,%eax
  802b16:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802b19:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b1c:	05 00 10 00 00       	add    $0x1000,%eax
  802b21:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802b24:	0f 86 07 01 00 00    	jbe    802c31 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802b2a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b2d:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802b30:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b33:	8a 40 01             	mov    0x1(%eax),%al
  802b36:	84 c0                	test   %al,%al
  802b38:	0f 84 f4 00 00 00    	je     802c32 <free_block+0x196>
  802b3e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b41:	8a 00                	mov    (%eax),%al
  802b43:	0f b6 c0             	movzbl %al,%eax
  802b46:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b49:	0f 85 e3 00 00 00    	jne    802c32 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802b4f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b53:	75 17                	jne    802b6c <free_block+0xd0>
  802b55:	83 ec 04             	sub    $0x4,%esp
  802b58:	68 57 3b 80 00       	push   $0x803b57
  802b5d:	68 9f 00 00 00       	push   $0x9f
  802b62:	68 3f 3b 80 00       	push   $0x803b3f
  802b67:	e8 f7 dc ff ff       	call   800863 <_panic>
  802b6c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b6f:	8b 40 02             	mov    0x2(%eax),%eax
  802b72:	85 c0                	test   %eax,%eax
  802b74:	74 11                	je     802b87 <free_block+0xeb>
  802b76:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b79:	8b 40 02             	mov    0x2(%eax),%eax
  802b7c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b7f:	8b 52 06             	mov    0x6(%edx),%edx
  802b82:	89 50 06             	mov    %edx,0x6(%eax)
  802b85:	eb 14                	jmp    802b9b <free_block+0xff>
  802b87:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b8a:	8b 40 06             	mov    0x6(%eax),%eax
  802b8d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b90:	c1 e2 04             	shl    $0x4,%edx
  802b93:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802b99:	89 02                	mov    %eax,(%edx)
  802b9b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b9e:	8b 40 06             	mov    0x6(%eax),%eax
  802ba1:	85 c0                	test   %eax,%eax
  802ba3:	74 11                	je     802bb6 <free_block+0x11a>
  802ba5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba8:	8b 40 06             	mov    0x6(%eax),%eax
  802bab:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bae:	8b 52 02             	mov    0x2(%edx),%edx
  802bb1:	89 50 02             	mov    %edx,0x2(%eax)
  802bb4:	eb 14                	jmp    802bca <free_block+0x12e>
  802bb6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb9:	8b 40 02             	mov    0x2(%eax),%eax
  802bbc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802bbf:	c1 e2 04             	shl    $0x4,%edx
  802bc2:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802bc8:	89 02                	mov    %eax,(%edx)
  802bca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bcd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bd4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be1:	c1 e0 04             	shl    $0x4,%eax
  802be4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802be9:	8b 00                	mov    (%eax),%eax
  802beb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bf1:	c1 e0 04             	shl    $0x4,%eax
  802bf4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bf9:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802bfb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bfe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c01:	39 c2                	cmp    %eax,%edx
  802c03:	73 06                	jae    802c0b <free_block+0x16f>
				{
					block = buddy;
  802c05:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c08:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802c0b:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802c0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c11:	88 c2                	mov    %al,%dl
  802c13:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c16:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802c18:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c1b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802c1f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c22:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802c25:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802c29:	0f 8e c2 fe ff ff    	jle    802af1 <free_block+0x55>
  802c2f:	eb 01                	jmp    802c32 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802c31:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802c32:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c36:	0f 85 44 01 00 00    	jne    802d80 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802c3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3f:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802c42:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802c45:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c48:	80 f4 08             	xor    $0x8,%ah
  802c4b:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802c4e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802c51:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c54:	01 d0                	add    %edx,%eax
  802c56:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802c59:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5c:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802c5f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c62:	8a 40 01             	mov    0x1(%eax),%al
  802c65:	84 c0                	test   %al,%al
  802c67:	0f 84 a9 00 00 00    	je     802d16 <free_block+0x27a>
  802c6d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c70:	8a 00                	mov    (%eax),%al
  802c72:	3c 0b                	cmp    $0xb,%al
  802c74:	0f 85 9c 00 00 00    	jne    802d16 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802c7a:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802c7e:	75 17                	jne    802c97 <free_block+0x1fb>
  802c80:	83 ec 04             	sub    $0x4,%esp
  802c83:	68 57 3b 80 00       	push   $0x803b57
  802c88:	68 bb 00 00 00       	push   $0xbb
  802c8d:	68 3f 3b 80 00       	push   $0x803b3f
  802c92:	e8 cc db ff ff       	call   800863 <_panic>
  802c97:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c9a:	8b 40 02             	mov    0x2(%eax),%eax
  802c9d:	85 c0                	test   %eax,%eax
  802c9f:	74 11                	je     802cb2 <free_block+0x216>
  802ca1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ca4:	8b 40 02             	mov    0x2(%eax),%eax
  802ca7:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802caa:	8b 52 06             	mov    0x6(%edx),%edx
  802cad:	89 50 06             	mov    %edx,0x6(%eax)
  802cb0:	eb 0b                	jmp    802cbd <free_block+0x221>
  802cb2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cb5:	8b 40 06             	mov    0x6(%eax),%eax
  802cb8:	a3 14 41 80 00       	mov    %eax,0x804114
  802cbd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cc0:	8b 40 06             	mov    0x6(%eax),%eax
  802cc3:	85 c0                	test   %eax,%eax
  802cc5:	74 11                	je     802cd8 <free_block+0x23c>
  802cc7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cca:	8b 40 06             	mov    0x6(%eax),%eax
  802ccd:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802cd0:	8b 52 02             	mov    0x2(%edx),%edx
  802cd3:	89 50 02             	mov    %edx,0x2(%eax)
  802cd6:	eb 0b                	jmp    802ce3 <free_block+0x247>
  802cd8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cdb:	8b 40 02             	mov    0x2(%eax),%eax
  802cde:	a3 10 41 80 00       	mov    %eax,0x804110
  802ce3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ce6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ced:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cf0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cf7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802cfc:	48                   	dec    %eax
  802cfd:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802d02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d05:	83 ec 0c             	sub    $0xc,%esp
  802d08:	50                   	push   %eax
  802d09:	e8 11 ee ff ff       	call   801b1f <delete_buddy_space>
  802d0e:	83 c4 10             	add    $0x10,%esp
  802d11:	e9 08 01 00 00       	jmp    802e1e <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802d16:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802d1a:	75 17                	jne    802d33 <free_block+0x297>
  802d1c:	83 ec 04             	sub    $0x4,%esp
  802d1f:	68 78 3b 80 00       	push   $0x803b78
  802d24:	68 c0 00 00 00       	push   $0xc0
  802d29:	68 3f 3b 80 00       	push   $0x803b3f
  802d2e:	e8 30 db ff ff       	call   800863 <_panic>
  802d33:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802d39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d3c:	89 50 06             	mov    %edx,0x6(%eax)
  802d3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d42:	8b 40 06             	mov    0x6(%eax),%eax
  802d45:	85 c0                	test   %eax,%eax
  802d47:	74 0d                	je     802d56 <free_block+0x2ba>
  802d49:	a1 14 41 80 00       	mov    0x804114,%eax
  802d4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d51:	89 50 02             	mov    %edx,0x2(%eax)
  802d54:	eb 08                	jmp    802d5e <free_block+0x2c2>
  802d56:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d59:	a3 10 41 80 00       	mov    %eax,0x804110
  802d5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d61:	a3 14 41 80 00       	mov    %eax,0x804114
  802d66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d69:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d70:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802d75:	40                   	inc    %eax
  802d76:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802d7b:	e9 9e 00 00 00       	jmp    802e1e <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802d80:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802d84:	75 17                	jne    802d9d <free_block+0x301>
  802d86:	83 ec 04             	sub    $0x4,%esp
  802d89:	68 78 3b 80 00       	push   $0x803b78
  802d8e:	68 c5 00 00 00       	push   $0xc5
  802d93:	68 3f 3b 80 00       	push   $0x803b3f
  802d98:	e8 c6 da ff ff       	call   800863 <_panic>
  802d9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802da0:	c1 e0 04             	shl    $0x4,%eax
  802da3:	05 64 40 80 00       	add    $0x804064,%eax
  802da8:	8b 10                	mov    (%eax),%edx
  802daa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dad:	89 50 06             	mov    %edx,0x6(%eax)
  802db0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802db3:	8b 40 06             	mov    0x6(%eax),%eax
  802db6:	85 c0                	test   %eax,%eax
  802db8:	74 15                	je     802dcf <free_block+0x333>
  802dba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dbd:	c1 e0 04             	shl    $0x4,%eax
  802dc0:	05 64 40 80 00       	add    $0x804064,%eax
  802dc5:	8b 00                	mov    (%eax),%eax
  802dc7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dca:	89 50 02             	mov    %edx,0x2(%eax)
  802dcd:	eb 11                	jmp    802de0 <free_block+0x344>
  802dcf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dd2:	c1 e0 04             	shl    $0x4,%eax
  802dd5:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802ddb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dde:	89 02                	mov    %eax,(%edx)
  802de0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802de3:	c1 e0 04             	shl    $0x4,%eax
  802de6:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802dec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802def:	89 02                	mov    %eax,(%edx)
  802df1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802df4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dfb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dfe:	c1 e0 04             	shl    $0x4,%eax
  802e01:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e06:	8b 00                	mov    (%eax),%eax
  802e08:	8d 50 01             	lea    0x1(%eax),%edx
  802e0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e0e:	c1 e0 04             	shl    $0x4,%eax
  802e11:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e16:	89 10                	mov    %edx,(%eax)
  802e18:	eb 04                	jmp    802e1e <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802e1a:	90                   	nop
  802e1b:	eb 01                	jmp    802e1e <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802e1d:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802e1e:	c9                   	leave  
  802e1f:	c3                   	ret    

00802e20 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802e20:	55                   	push   %ebp
  802e21:	89 e5                	mov    %esp,%ebp
  802e23:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802e26:	83 ec 04             	sub    $0x4,%esp
  802e29:	68 9c 3b 80 00       	push   $0x803b9c
  802e2e:	68 d6 00 00 00       	push   $0xd6
  802e33:	68 3f 3b 80 00       	push   $0x803b3f
  802e38:	e8 26 da ff ff       	call   800863 <_panic>
  802e3d:	66 90                	xchg   %ax,%ax
  802e3f:	90                   	nop

00802e40 <__udivdi3>:
  802e40:	55                   	push   %ebp
  802e41:	57                   	push   %edi
  802e42:	56                   	push   %esi
  802e43:	53                   	push   %ebx
  802e44:	83 ec 1c             	sub    $0x1c,%esp
  802e47:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802e4b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802e4f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e53:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802e57:	89 ca                	mov    %ecx,%edx
  802e59:	89 f8                	mov    %edi,%eax
  802e5b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802e5f:	85 f6                	test   %esi,%esi
  802e61:	75 2d                	jne    802e90 <__udivdi3+0x50>
  802e63:	39 cf                	cmp    %ecx,%edi
  802e65:	77 65                	ja     802ecc <__udivdi3+0x8c>
  802e67:	89 fd                	mov    %edi,%ebp
  802e69:	85 ff                	test   %edi,%edi
  802e6b:	75 0b                	jne    802e78 <__udivdi3+0x38>
  802e6d:	b8 01 00 00 00       	mov    $0x1,%eax
  802e72:	31 d2                	xor    %edx,%edx
  802e74:	f7 f7                	div    %edi
  802e76:	89 c5                	mov    %eax,%ebp
  802e78:	31 d2                	xor    %edx,%edx
  802e7a:	89 c8                	mov    %ecx,%eax
  802e7c:	f7 f5                	div    %ebp
  802e7e:	89 c1                	mov    %eax,%ecx
  802e80:	89 d8                	mov    %ebx,%eax
  802e82:	f7 f5                	div    %ebp
  802e84:	89 cf                	mov    %ecx,%edi
  802e86:	89 fa                	mov    %edi,%edx
  802e88:	83 c4 1c             	add    $0x1c,%esp
  802e8b:	5b                   	pop    %ebx
  802e8c:	5e                   	pop    %esi
  802e8d:	5f                   	pop    %edi
  802e8e:	5d                   	pop    %ebp
  802e8f:	c3                   	ret    
  802e90:	39 ce                	cmp    %ecx,%esi
  802e92:	77 28                	ja     802ebc <__udivdi3+0x7c>
  802e94:	0f bd fe             	bsr    %esi,%edi
  802e97:	83 f7 1f             	xor    $0x1f,%edi
  802e9a:	75 40                	jne    802edc <__udivdi3+0x9c>
  802e9c:	39 ce                	cmp    %ecx,%esi
  802e9e:	72 0a                	jb     802eaa <__udivdi3+0x6a>
  802ea0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802ea4:	0f 87 9e 00 00 00    	ja     802f48 <__udivdi3+0x108>
  802eaa:	b8 01 00 00 00       	mov    $0x1,%eax
  802eaf:	89 fa                	mov    %edi,%edx
  802eb1:	83 c4 1c             	add    $0x1c,%esp
  802eb4:	5b                   	pop    %ebx
  802eb5:	5e                   	pop    %esi
  802eb6:	5f                   	pop    %edi
  802eb7:	5d                   	pop    %ebp
  802eb8:	c3                   	ret    
  802eb9:	8d 76 00             	lea    0x0(%esi),%esi
  802ebc:	31 ff                	xor    %edi,%edi
  802ebe:	31 c0                	xor    %eax,%eax
  802ec0:	89 fa                	mov    %edi,%edx
  802ec2:	83 c4 1c             	add    $0x1c,%esp
  802ec5:	5b                   	pop    %ebx
  802ec6:	5e                   	pop    %esi
  802ec7:	5f                   	pop    %edi
  802ec8:	5d                   	pop    %ebp
  802ec9:	c3                   	ret    
  802eca:	66 90                	xchg   %ax,%ax
  802ecc:	89 d8                	mov    %ebx,%eax
  802ece:	f7 f7                	div    %edi
  802ed0:	31 ff                	xor    %edi,%edi
  802ed2:	89 fa                	mov    %edi,%edx
  802ed4:	83 c4 1c             	add    $0x1c,%esp
  802ed7:	5b                   	pop    %ebx
  802ed8:	5e                   	pop    %esi
  802ed9:	5f                   	pop    %edi
  802eda:	5d                   	pop    %ebp
  802edb:	c3                   	ret    
  802edc:	bd 20 00 00 00       	mov    $0x20,%ebp
  802ee1:	89 eb                	mov    %ebp,%ebx
  802ee3:	29 fb                	sub    %edi,%ebx
  802ee5:	89 f9                	mov    %edi,%ecx
  802ee7:	d3 e6                	shl    %cl,%esi
  802ee9:	89 c5                	mov    %eax,%ebp
  802eeb:	88 d9                	mov    %bl,%cl
  802eed:	d3 ed                	shr    %cl,%ebp
  802eef:	89 e9                	mov    %ebp,%ecx
  802ef1:	09 f1                	or     %esi,%ecx
  802ef3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802ef7:	89 f9                	mov    %edi,%ecx
  802ef9:	d3 e0                	shl    %cl,%eax
  802efb:	89 c5                	mov    %eax,%ebp
  802efd:	89 d6                	mov    %edx,%esi
  802eff:	88 d9                	mov    %bl,%cl
  802f01:	d3 ee                	shr    %cl,%esi
  802f03:	89 f9                	mov    %edi,%ecx
  802f05:	d3 e2                	shl    %cl,%edx
  802f07:	8b 44 24 08          	mov    0x8(%esp),%eax
  802f0b:	88 d9                	mov    %bl,%cl
  802f0d:	d3 e8                	shr    %cl,%eax
  802f0f:	09 c2                	or     %eax,%edx
  802f11:	89 d0                	mov    %edx,%eax
  802f13:	89 f2                	mov    %esi,%edx
  802f15:	f7 74 24 0c          	divl   0xc(%esp)
  802f19:	89 d6                	mov    %edx,%esi
  802f1b:	89 c3                	mov    %eax,%ebx
  802f1d:	f7 e5                	mul    %ebp
  802f1f:	39 d6                	cmp    %edx,%esi
  802f21:	72 19                	jb     802f3c <__udivdi3+0xfc>
  802f23:	74 0b                	je     802f30 <__udivdi3+0xf0>
  802f25:	89 d8                	mov    %ebx,%eax
  802f27:	31 ff                	xor    %edi,%edi
  802f29:	e9 58 ff ff ff       	jmp    802e86 <__udivdi3+0x46>
  802f2e:	66 90                	xchg   %ax,%ax
  802f30:	8b 54 24 08          	mov    0x8(%esp),%edx
  802f34:	89 f9                	mov    %edi,%ecx
  802f36:	d3 e2                	shl    %cl,%edx
  802f38:	39 c2                	cmp    %eax,%edx
  802f3a:	73 e9                	jae    802f25 <__udivdi3+0xe5>
  802f3c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802f3f:	31 ff                	xor    %edi,%edi
  802f41:	e9 40 ff ff ff       	jmp    802e86 <__udivdi3+0x46>
  802f46:	66 90                	xchg   %ax,%ax
  802f48:	31 c0                	xor    %eax,%eax
  802f4a:	e9 37 ff ff ff       	jmp    802e86 <__udivdi3+0x46>
  802f4f:	90                   	nop

00802f50 <__umoddi3>:
  802f50:	55                   	push   %ebp
  802f51:	57                   	push   %edi
  802f52:	56                   	push   %esi
  802f53:	53                   	push   %ebx
  802f54:	83 ec 1c             	sub    $0x1c,%esp
  802f57:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802f5b:	8b 74 24 34          	mov    0x34(%esp),%esi
  802f5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f63:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802f67:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802f6b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802f6f:	89 f3                	mov    %esi,%ebx
  802f71:	89 fa                	mov    %edi,%edx
  802f73:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f77:	89 34 24             	mov    %esi,(%esp)
  802f7a:	85 c0                	test   %eax,%eax
  802f7c:	75 1a                	jne    802f98 <__umoddi3+0x48>
  802f7e:	39 f7                	cmp    %esi,%edi
  802f80:	0f 86 a2 00 00 00    	jbe    803028 <__umoddi3+0xd8>
  802f86:	89 c8                	mov    %ecx,%eax
  802f88:	89 f2                	mov    %esi,%edx
  802f8a:	f7 f7                	div    %edi
  802f8c:	89 d0                	mov    %edx,%eax
  802f8e:	31 d2                	xor    %edx,%edx
  802f90:	83 c4 1c             	add    $0x1c,%esp
  802f93:	5b                   	pop    %ebx
  802f94:	5e                   	pop    %esi
  802f95:	5f                   	pop    %edi
  802f96:	5d                   	pop    %ebp
  802f97:	c3                   	ret    
  802f98:	39 f0                	cmp    %esi,%eax
  802f9a:	0f 87 ac 00 00 00    	ja     80304c <__umoddi3+0xfc>
  802fa0:	0f bd e8             	bsr    %eax,%ebp
  802fa3:	83 f5 1f             	xor    $0x1f,%ebp
  802fa6:	0f 84 ac 00 00 00    	je     803058 <__umoddi3+0x108>
  802fac:	bf 20 00 00 00       	mov    $0x20,%edi
  802fb1:	29 ef                	sub    %ebp,%edi
  802fb3:	89 fe                	mov    %edi,%esi
  802fb5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802fb9:	89 e9                	mov    %ebp,%ecx
  802fbb:	d3 e0                	shl    %cl,%eax
  802fbd:	89 d7                	mov    %edx,%edi
  802fbf:	89 f1                	mov    %esi,%ecx
  802fc1:	d3 ef                	shr    %cl,%edi
  802fc3:	09 c7                	or     %eax,%edi
  802fc5:	89 e9                	mov    %ebp,%ecx
  802fc7:	d3 e2                	shl    %cl,%edx
  802fc9:	89 14 24             	mov    %edx,(%esp)
  802fcc:	89 d8                	mov    %ebx,%eax
  802fce:	d3 e0                	shl    %cl,%eax
  802fd0:	89 c2                	mov    %eax,%edx
  802fd2:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fd6:	d3 e0                	shl    %cl,%eax
  802fd8:	89 44 24 04          	mov    %eax,0x4(%esp)
  802fdc:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fe0:	89 f1                	mov    %esi,%ecx
  802fe2:	d3 e8                	shr    %cl,%eax
  802fe4:	09 d0                	or     %edx,%eax
  802fe6:	d3 eb                	shr    %cl,%ebx
  802fe8:	89 da                	mov    %ebx,%edx
  802fea:	f7 f7                	div    %edi
  802fec:	89 d3                	mov    %edx,%ebx
  802fee:	f7 24 24             	mull   (%esp)
  802ff1:	89 c6                	mov    %eax,%esi
  802ff3:	89 d1                	mov    %edx,%ecx
  802ff5:	39 d3                	cmp    %edx,%ebx
  802ff7:	0f 82 87 00 00 00    	jb     803084 <__umoddi3+0x134>
  802ffd:	0f 84 91 00 00 00    	je     803094 <__umoddi3+0x144>
  803003:	8b 54 24 04          	mov    0x4(%esp),%edx
  803007:	29 f2                	sub    %esi,%edx
  803009:	19 cb                	sbb    %ecx,%ebx
  80300b:	89 d8                	mov    %ebx,%eax
  80300d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803011:	d3 e0                	shl    %cl,%eax
  803013:	89 e9                	mov    %ebp,%ecx
  803015:	d3 ea                	shr    %cl,%edx
  803017:	09 d0                	or     %edx,%eax
  803019:	89 e9                	mov    %ebp,%ecx
  80301b:	d3 eb                	shr    %cl,%ebx
  80301d:	89 da                	mov    %ebx,%edx
  80301f:	83 c4 1c             	add    $0x1c,%esp
  803022:	5b                   	pop    %ebx
  803023:	5e                   	pop    %esi
  803024:	5f                   	pop    %edi
  803025:	5d                   	pop    %ebp
  803026:	c3                   	ret    
  803027:	90                   	nop
  803028:	89 fd                	mov    %edi,%ebp
  80302a:	85 ff                	test   %edi,%edi
  80302c:	75 0b                	jne    803039 <__umoddi3+0xe9>
  80302e:	b8 01 00 00 00       	mov    $0x1,%eax
  803033:	31 d2                	xor    %edx,%edx
  803035:	f7 f7                	div    %edi
  803037:	89 c5                	mov    %eax,%ebp
  803039:	89 f0                	mov    %esi,%eax
  80303b:	31 d2                	xor    %edx,%edx
  80303d:	f7 f5                	div    %ebp
  80303f:	89 c8                	mov    %ecx,%eax
  803041:	f7 f5                	div    %ebp
  803043:	89 d0                	mov    %edx,%eax
  803045:	e9 44 ff ff ff       	jmp    802f8e <__umoddi3+0x3e>
  80304a:	66 90                	xchg   %ax,%ax
  80304c:	89 c8                	mov    %ecx,%eax
  80304e:	89 f2                	mov    %esi,%edx
  803050:	83 c4 1c             	add    $0x1c,%esp
  803053:	5b                   	pop    %ebx
  803054:	5e                   	pop    %esi
  803055:	5f                   	pop    %edi
  803056:	5d                   	pop    %ebp
  803057:	c3                   	ret    
  803058:	3b 04 24             	cmp    (%esp),%eax
  80305b:	72 06                	jb     803063 <__umoddi3+0x113>
  80305d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803061:	77 0f                	ja     803072 <__umoddi3+0x122>
  803063:	89 f2                	mov    %esi,%edx
  803065:	29 f9                	sub    %edi,%ecx
  803067:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80306b:	89 14 24             	mov    %edx,(%esp)
  80306e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803072:	8b 44 24 04          	mov    0x4(%esp),%eax
  803076:	8b 14 24             	mov    (%esp),%edx
  803079:	83 c4 1c             	add    $0x1c,%esp
  80307c:	5b                   	pop    %ebx
  80307d:	5e                   	pop    %esi
  80307e:	5f                   	pop    %edi
  80307f:	5d                   	pop    %ebp
  803080:	c3                   	ret    
  803081:	8d 76 00             	lea    0x0(%esi),%esi
  803084:	2b 04 24             	sub    (%esp),%eax
  803087:	19 fa                	sbb    %edi,%edx
  803089:	89 d1                	mov    %edx,%ecx
  80308b:	89 c6                	mov    %eax,%esi
  80308d:	e9 71 ff ff ff       	jmp    803003 <__umoddi3+0xb3>
  803092:	66 90                	xchg   %ax,%ax
  803094:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803098:	72 ea                	jb     803084 <__umoddi3+0x134>
  80309a:	89 d9                	mov    %ebx,%ecx
  80309c:	e9 62 ff ff ff       	jmp    803003 <__umoddi3+0xb3>
