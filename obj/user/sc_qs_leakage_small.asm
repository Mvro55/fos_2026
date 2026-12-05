
obj/user/sc_qs_leakage_small:     file format elf32-i386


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
  800031:	e8 a3 05 00 00       	call   8005d9 <libmain>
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
		//2012: lock the interrupt
		sys_lock_cons();
  800041:	e8 59 1b 00 00       	call   801b9f <sys_lock_cons>
		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 40 2a 80 00       	push   $0x802a40
  80004e:	e8 d0 0a 00 00       	call   800b23 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 42 2a 80 00       	push   $0x802a42
  80005e:	e8 c0 0a 00 00       	call   800b23 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 5b 2a 80 00       	push   $0x802a5b
  80006e:	e8 b0 0a 00 00       	call   800b23 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 42 2a 80 00       	push   $0x802a42
  80007e:	e8 a0 0a 00 00       	call   800b23 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 40 2a 80 00       	push   $0x802a40
  80008e:	e8 90 0a 00 00       	call   800b23 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

		int NumOfElements = 20000 ;
  800096:	c7 45 f4 20 4e 00 00 	movl   $0x4e20,-0xc(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 74 2a 80 00       	push   $0x802a74
  8000a8:	e8 76 0a 00 00       	call   800b23 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 98 2a 80 00       	push   $0x802a98
  8000b8:	e8 66 0a 00 00       	call   800b23 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 ba 2a 80 00       	push   $0x802aba
  8000c8:	e8 56 0a 00 00       	call   800b23 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 c8 2a 80 00       	push   $0x802ac8
  8000d8:	e8 46 0a 00 00       	call   800b23 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 d7 2a 80 00       	push   $0x802ad7
  8000e8:	e8 36 0a 00 00       	call   800b23 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 e7 2a 80 00       	push   $0x802ae7
  8000f8:	e8 26 0a 00 00       	call   800b23 <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
			Chose = 'c' ;
  800100:	c6 45 f3 63          	movb   $0x63,-0xd(%ebp)
			cputchar(Chose);
  800104:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 86 04 00 00       	call   800597 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 79 04 00 00       	call   800597 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f3 61          	cmpb   $0x61,-0xd(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f3 62          	cmpb   $0x62,-0xd(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f3 63          	cmpb   $0x63,-0xd(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		//2012: lock the interrupt
		sys_unlock_cons();
  800133:	e8 81 1a 00 00       	call   801bb9 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 34 19 00 00       	call   801a7b <malloc>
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
  800169:	e8 e4 02 00 00       	call   800452 <InitializeAscending>
  80016e:	83 c4 10             	add    $0x10,%esp
			break ;
  800171:	eb 37                	jmp    8001aa <_main+0x172>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 f4             	pushl  -0xc(%ebp)
  800179:	ff 75 ec             	pushl  -0x14(%ebp)
  80017c:	e8 02 03 00 00       	call   800483 <InitializeIdentical>
  800181:	83 c4 10             	add    $0x10,%esp
			break ;
  800184:	eb 24                	jmp    8001aa <_main+0x172>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	ff 75 f4             	pushl  -0xc(%ebp)
  80018c:	ff 75 ec             	pushl  -0x14(%ebp)
  80018f:	e8 24 03 00 00       	call   8004b8 <InitializeSemiRandom>
  800194:	83 c4 10             	add    $0x10,%esp
			break ;
  800197:	eb 11                	jmp    8001aa <_main+0x172>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	ff 75 f4             	pushl  -0xc(%ebp)
  80019f:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a2:	e8 11 03 00 00       	call   8004b8 <InitializeSemiRandom>
  8001a7:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001aa:	83 ec 08             	sub    $0x8,%esp
  8001ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8001b0:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b3:	e8 df 00 00 00       	call   800297 <QuickSort>
  8001b8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001bb:	e8 df 19 00 00       	call   801b9f <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 f0 2a 80 00       	push   $0x802af0
  8001c8:	e8 56 09 00 00       	call   800b23 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		//		PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d0:	e8 e4 19 00 00       	call   801bb9 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8001db:	ff 75 ec             	pushl  -0x14(%ebp)
  8001de:	e8 c5 01 00 00       	call   8003a8 <CheckSorted>
  8001e3:	83 c4 10             	add    $0x10,%esp
  8001e6:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001e9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ed:	75 14                	jne    800203 <_main+0x1cb>
  8001ef:	83 ec 04             	sub    $0x4,%esp
  8001f2:	68 24 2b 80 00       	push   $0x802b24
  8001f7:	6a 4a                	push   $0x4a
  8001f9:	68 46 2b 80 00       	push   $0x802b46
  8001fe:	e8 52 06 00 00       	call   800855 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 97 19 00 00       	call   801b9f <sys_lock_cons>
			cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 64 2b 80 00       	push   $0x802b64
  800210:	e8 0e 09 00 00       	call   800b23 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 98 2b 80 00       	push   $0x802b98
  800220:	e8 fe 08 00 00       	call   800b23 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 cc 2b 80 00       	push   $0x802bcc
  800230:	e8 ee 08 00 00       	call   800b23 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800238:	e8 7c 19 00 00       	call   801bb9 <sys_unlock_cons>

		}

		//free(Elements) ;

		sys_lock_cons();
  80023d:	e8 5d 19 00 00       	call   801b9f <sys_lock_cons>

		cprintf("Do you want to repeat (y/n): ") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 fe 2b 80 00       	push   $0x802bfe
  80024a:	e8 d4 08 00 00       	call   800b23 <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
		Chose = 'n' ;
  800252:	c6 45 f3 6e          	movb   $0x6e,-0xd(%ebp)
		cputchar(Chose);
  800256:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  80025a:	83 ec 0c             	sub    $0xc,%esp
  80025d:	50                   	push   %eax
  80025e:	e8 34 03 00 00       	call   800597 <cputchar>
  800263:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  800266:	83 ec 0c             	sub    $0xc,%esp
  800269:	6a 0a                	push   $0xa
  80026b:	e8 27 03 00 00       	call   800597 <cputchar>
  800270:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  800273:	83 ec 0c             	sub    $0xc,%esp
  800276:	6a 0a                	push   $0xa
  800278:	e8 1a 03 00 00       	call   800597 <cputchar>
  80027d:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  800280:	e8 34 19 00 00       	call   801bb9 <sys_unlock_cons>

	} while (Chose == 'y');
  800285:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800289:	0f 84 b2 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80028f:	e8 8b 1c 00 00       	call   801f1f <inctst>
}
  800294:	90                   	nop
  800295:	c9                   	leave  
  800296:	c3                   	ret    

00800297 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  800297:	55                   	push   %ebp
  800298:	89 e5                	mov    %esp,%ebp
  80029a:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  80029d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002a0:	48                   	dec    %eax
  8002a1:	50                   	push   %eax
  8002a2:	6a 00                	push   $0x0
  8002a4:	ff 75 0c             	pushl  0xc(%ebp)
  8002a7:	ff 75 08             	pushl  0x8(%ebp)
  8002aa:	e8 06 00 00 00       	call   8002b5 <QSort>
  8002af:	83 c4 10             	add    $0x10,%esp
}
  8002b2:	90                   	nop
  8002b3:	c9                   	leave  
  8002b4:	c3                   	ret    

008002b5 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002b5:	55                   	push   %ebp
  8002b6:	89 e5                	mov    %esp,%ebp
  8002b8:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8002be:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002c1:	0f 8d de 00 00 00    	jge    8003a5 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8002ca:	40                   	inc    %eax
  8002cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8002d1:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002d4:	e9 80 00 00 00       	jmp    800359 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  8002d9:	ff 45 f4             	incl   -0xc(%ebp)
  8002dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002df:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002e2:	7f 2b                	jg     80030f <QSort+0x5a>
  8002e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8002e7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8002f1:	01 d0                	add    %edx,%eax
  8002f3:	8b 10                	mov    (%eax),%edx
  8002f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002f8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800302:	01 c8                	add    %ecx,%eax
  800304:	8b 00                	mov    (%eax),%eax
  800306:	39 c2                	cmp    %eax,%edx
  800308:	7d cf                	jge    8002d9 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  80030a:	eb 03                	jmp    80030f <QSort+0x5a>
  80030c:	ff 4d f0             	decl   -0x10(%ebp)
  80030f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800312:	3b 45 10             	cmp    0x10(%ebp),%eax
  800315:	7e 26                	jle    80033d <QSort+0x88>
  800317:	8b 45 10             	mov    0x10(%ebp),%eax
  80031a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800321:	8b 45 08             	mov    0x8(%ebp),%eax
  800324:	01 d0                	add    %edx,%eax
  800326:	8b 10                	mov    (%eax),%edx
  800328:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80032b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800332:	8b 45 08             	mov    0x8(%ebp),%eax
  800335:	01 c8                	add    %ecx,%eax
  800337:	8b 00                	mov    (%eax),%eax
  800339:	39 c2                	cmp    %eax,%edx
  80033b:	7e cf                	jle    80030c <QSort+0x57>

		if (i <= j)
  80033d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800340:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800343:	7f 14                	jg     800359 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800345:	83 ec 04             	sub    $0x4,%esp
  800348:	ff 75 f0             	pushl  -0x10(%ebp)
  80034b:	ff 75 f4             	pushl  -0xc(%ebp)
  80034e:	ff 75 08             	pushl  0x8(%ebp)
  800351:	e8 a9 00 00 00       	call   8003ff <Swap>
  800356:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800359:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80035c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80035f:	0f 8e 77 ff ff ff    	jle    8002dc <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800365:	83 ec 04             	sub    $0x4,%esp
  800368:	ff 75 f0             	pushl  -0x10(%ebp)
  80036b:	ff 75 10             	pushl  0x10(%ebp)
  80036e:	ff 75 08             	pushl  0x8(%ebp)
  800371:	e8 89 00 00 00       	call   8003ff <Swap>
  800376:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  800379:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80037c:	48                   	dec    %eax
  80037d:	50                   	push   %eax
  80037e:	ff 75 10             	pushl  0x10(%ebp)
  800381:	ff 75 0c             	pushl  0xc(%ebp)
  800384:	ff 75 08             	pushl  0x8(%ebp)
  800387:	e8 29 ff ff ff       	call   8002b5 <QSort>
  80038c:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  80038f:	ff 75 14             	pushl  0x14(%ebp)
  800392:	ff 75 f4             	pushl  -0xc(%ebp)
  800395:	ff 75 0c             	pushl  0xc(%ebp)
  800398:	ff 75 08             	pushl  0x8(%ebp)
  80039b:	e8 15 ff ff ff       	call   8002b5 <QSort>
  8003a0:	83 c4 10             	add    $0x10,%esp
  8003a3:	eb 01                	jmp    8003a6 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003a5:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003a6:	c9                   	leave  
  8003a7:	c3                   	ret    

008003a8 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003a8:	55                   	push   %ebp
  8003a9:	89 e5                	mov    %esp,%ebp
  8003ab:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003ae:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003b5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003bc:	eb 33                	jmp    8003f1 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003c1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cb:	01 d0                	add    %edx,%eax
  8003cd:	8b 10                	mov    (%eax),%edx
  8003cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003d2:	40                   	inc    %eax
  8003d3:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003da:	8b 45 08             	mov    0x8(%ebp),%eax
  8003dd:	01 c8                	add    %ecx,%eax
  8003df:	8b 00                	mov    (%eax),%eax
  8003e1:	39 c2                	cmp    %eax,%edx
  8003e3:	7e 09                	jle    8003ee <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8003e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8003ec:	eb 0c                	jmp    8003fa <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003ee:	ff 45 f8             	incl   -0x8(%ebp)
  8003f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003f4:	48                   	dec    %eax
  8003f5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8003f8:	7f c4                	jg     8003be <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8003fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8003fd:	c9                   	leave  
  8003fe:	c3                   	ret    

008003ff <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  8003ff:	55                   	push   %ebp
  800400:	89 e5                	mov    %esp,%ebp
  800402:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800405:	8b 45 0c             	mov    0xc(%ebp),%eax
  800408:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80040f:	8b 45 08             	mov    0x8(%ebp),%eax
  800412:	01 d0                	add    %edx,%eax
  800414:	8b 00                	mov    (%eax),%eax
  800416:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800423:	8b 45 08             	mov    0x8(%ebp),%eax
  800426:	01 c2                	add    %eax,%edx
  800428:	8b 45 10             	mov    0x10(%ebp),%eax
  80042b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800432:	8b 45 08             	mov    0x8(%ebp),%eax
  800435:	01 c8                	add    %ecx,%eax
  800437:	8b 00                	mov    (%eax),%eax
  800439:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80043b:	8b 45 10             	mov    0x10(%ebp),%eax
  80043e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800445:	8b 45 08             	mov    0x8(%ebp),%eax
  800448:	01 c2                	add    %eax,%edx
  80044a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80044d:	89 02                	mov    %eax,(%edx)
}
  80044f:	90                   	nop
  800450:	c9                   	leave  
  800451:	c3                   	ret    

00800452 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800452:	55                   	push   %ebp
  800453:	89 e5                	mov    %esp,%ebp
  800455:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800458:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80045f:	eb 17                	jmp    800478 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800461:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800464:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80046b:	8b 45 08             	mov    0x8(%ebp),%eax
  80046e:	01 c2                	add    %eax,%edx
  800470:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800473:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800475:	ff 45 fc             	incl   -0x4(%ebp)
  800478:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80047b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80047e:	7c e1                	jl     800461 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800480:	90                   	nop
  800481:	c9                   	leave  
  800482:	c3                   	ret    

00800483 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800483:	55                   	push   %ebp
  800484:	89 e5                	mov    %esp,%ebp
  800486:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800489:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800490:	eb 1b                	jmp    8004ad <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800492:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800495:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80049c:	8b 45 08             	mov    0x8(%ebp),%eax
  80049f:	01 c2                	add    %eax,%edx
  8004a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004a4:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004a7:	48                   	dec    %eax
  8004a8:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004aa:	ff 45 fc             	incl   -0x4(%ebp)
  8004ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004b0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004b3:	7c dd                	jl     800492 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004b5:	90                   	nop
  8004b6:	c9                   	leave  
  8004b7:	c3                   	ret    

008004b8 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004b8:	55                   	push   %ebp
  8004b9:	89 e5                	mov    %esp,%ebp
  8004bb:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004be:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004c1:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004c6:	f7 e9                	imul   %ecx
  8004c8:	c1 f9 1f             	sar    $0x1f,%ecx
  8004cb:	89 d0                	mov    %edx,%eax
  8004cd:	29 c8                	sub    %ecx,%eax
  8004cf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004d2:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8004d6:	75 07                	jne    8004df <InitializeSemiRandom+0x27>
			Repetition = 3;
  8004d8:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8004df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004e6:	eb 1e                	jmp    800506 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8004e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f5:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8004f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004fb:	99                   	cltd   
  8004fc:	f7 7d f8             	idivl  -0x8(%ebp)
  8004ff:	89 d0                	mov    %edx,%eax
  800501:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800503:	ff 45 fc             	incl   -0x4(%ebp)
  800506:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800509:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80050c:	7c da                	jl     8004e8 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80050e:	90                   	nop
  80050f:	c9                   	leave  
  800510:	c3                   	ret    

00800511 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800511:	55                   	push   %ebp
  800512:	89 e5                	mov    %esp,%ebp
  800514:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800517:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80051e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800525:	eb 42                	jmp    800569 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800527:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80052a:	99                   	cltd   
  80052b:	f7 7d f0             	idivl  -0x10(%ebp)
  80052e:	89 d0                	mov    %edx,%eax
  800530:	85 c0                	test   %eax,%eax
  800532:	75 10                	jne    800544 <PrintElements+0x33>
			cprintf("\n");
  800534:	83 ec 0c             	sub    $0xc,%esp
  800537:	68 40 2a 80 00       	push   $0x802a40
  80053c:	e8 e2 05 00 00       	call   800b23 <cprintf>
  800541:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800544:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800547:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80054e:	8b 45 08             	mov    0x8(%ebp),%eax
  800551:	01 d0                	add    %edx,%eax
  800553:	8b 00                	mov    (%eax),%eax
  800555:	83 ec 08             	sub    $0x8,%esp
  800558:	50                   	push   %eax
  800559:	68 1c 2c 80 00       	push   $0x802c1c
  80055e:	e8 c0 05 00 00       	call   800b23 <cprintf>
  800563:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800566:	ff 45 f4             	incl   -0xc(%ebp)
  800569:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056c:	48                   	dec    %eax
  80056d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800570:	7f b5                	jg     800527 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800572:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800575:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80057c:	8b 45 08             	mov    0x8(%ebp),%eax
  80057f:	01 d0                	add    %edx,%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	83 ec 08             	sub    $0x8,%esp
  800586:	50                   	push   %eax
  800587:	68 21 2c 80 00       	push   $0x802c21
  80058c:	e8 92 05 00 00       	call   800b23 <cprintf>
  800591:	83 c4 10             	add    $0x10,%esp

}
  800594:	90                   	nop
  800595:	c9                   	leave  
  800596:	c3                   	ret    

00800597 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800597:	55                   	push   %ebp
  800598:	89 e5                	mov    %esp,%ebp
  80059a:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80059d:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a0:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005a3:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005a7:	83 ec 0c             	sub    $0xc,%esp
  8005aa:	50                   	push   %eax
  8005ab:	e8 37 17 00 00       	call   801ce7 <sys_cputc>
  8005b0:	83 c4 10             	add    $0x10,%esp
}
  8005b3:	90                   	nop
  8005b4:	c9                   	leave  
  8005b5:	c3                   	ret    

008005b6 <getchar>:


int
getchar(void)
{
  8005b6:	55                   	push   %ebp
  8005b7:	89 e5                	mov    %esp,%ebp
  8005b9:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005bc:	e8 c5 15 00 00       	call   801b86 <sys_cgetc>
  8005c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005c4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005c8:	74 f2                	je     8005bc <getchar+0x6>
	return c;
  8005ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005cd:	c9                   	leave  
  8005ce:	c3                   	ret    

008005cf <iscons>:

int iscons(int fdnum)
{
  8005cf:	55                   	push   %ebp
  8005d0:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005d2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8005d7:	5d                   	pop    %ebp
  8005d8:	c3                   	ret    

008005d9 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8005d9:	55                   	push   %ebp
  8005da:	89 e5                	mov    %esp,%ebp
  8005dc:	57                   	push   %edi
  8005dd:	56                   	push   %esi
  8005de:	53                   	push   %ebx
  8005df:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8005e5:	e8 2d 18 00 00       	call   801e17 <sys_getenvindex>
  8005ea:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8005ed:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005f0:	89 d0                	mov    %edx,%eax
  8005f2:	c1 e0 03             	shl    $0x3,%eax
  8005f5:	01 d0                	add    %edx,%eax
  8005f7:	c1 e0 06             	shl    $0x6,%eax
  8005fa:	01 d0                	add    %edx,%eax
  8005fc:	c1 e0 03             	shl    $0x3,%eax
  8005ff:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800604:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800609:	a1 24 40 80 00       	mov    0x804024,%eax
  80060e:	8a 40 10             	mov    0x10(%eax),%al
  800611:	84 c0                	test   %al,%al
  800613:	74 0d                	je     800622 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800615:	a1 24 40 80 00       	mov    0x804024,%eax
  80061a:	83 c0 10             	add    $0x10,%eax
  80061d:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800622:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800626:	7e 0a                	jle    800632 <libmain+0x59>
		binaryname = argv[0];
  800628:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062b:	8b 00                	mov    (%eax),%eax
  80062d:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800632:	83 ec 08             	sub    $0x8,%esp
  800635:	ff 75 0c             	pushl  0xc(%ebp)
  800638:	ff 75 08             	pushl  0x8(%ebp)
  80063b:	e8 f8 f9 ff ff       	call   800038 <_main>
  800640:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800643:	a1 00 40 80 00       	mov    0x804000,%eax
  800648:	85 c0                	test   %eax,%eax
  80064a:	0f 84 d3 01 00 00    	je     800823 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800650:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800656:	bb a3 2d 80 00       	mov    $0x802da3,%ebx
  80065b:	ba 0e 00 00 00       	mov    $0xe,%edx
  800660:	89 c7                	mov    %eax,%edi
  800662:	89 de                	mov    %ebx,%esi
  800664:	89 d1                	mov    %edx,%ecx
  800666:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800668:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80066e:	b9 56 00 00 00       	mov    $0x56,%ecx
  800673:	b0 00                	mov    $0x0,%al
  800675:	89 d7                	mov    %edx,%edi
  800677:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800679:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800680:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800683:	83 ec 08             	sub    $0x8,%esp
  800686:	50                   	push   %eax
  800687:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80068d:	50                   	push   %eax
  80068e:	e8 84 19 00 00       	call   802017 <sys_utilities>
  800693:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800696:	e8 04 15 00 00       	call   801b9f <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80069b:	83 ec 0c             	sub    $0xc,%esp
  80069e:	68 40 2c 80 00       	push   $0x802c40
  8006a3:	e8 7b 04 00 00       	call   800b23 <cprintf>
  8006a8:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006ae:	85 c0                	test   %eax,%eax
  8006b0:	74 58                	je     80070a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006b2:	e8 7e 19 00 00       	call   802035 <sys_get_optimal_num_faults>
  8006b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006ba:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006c0:	bb 07 2e 80 00       	mov    $0x802e07,%ebx
  8006c5:	ba 11 00 00 00       	mov    $0x11,%edx
  8006ca:	89 c7                	mov    %eax,%edi
  8006cc:	89 de                	mov    %ebx,%esi
  8006ce:	89 d1                	mov    %edx,%ecx
  8006d0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006d2:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8006d5:	b9 53 00 00 00       	mov    $0x53,%ecx
  8006da:	b0 00                	mov    $0x0,%al
  8006dc:	89 d7                	mov    %edx,%edi
  8006de:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8006e0:	83 ec 08             	sub    $0x8,%esp
  8006e3:	ff 75 dc             	pushl  -0x24(%ebp)
  8006e6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006ec:	50                   	push   %eax
  8006ed:	e8 25 19 00 00       	call   802017 <sys_utilities>
  8006f2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8006f5:	83 ec 08             	sub    $0x8,%esp
  8006f8:	ff 75 dc             	pushl  -0x24(%ebp)
  8006fb:	68 68 2c 80 00       	push   $0x802c68
  800700:	e8 1e 04 00 00       	call   800b23 <cprintf>
  800705:	83 c4 10             	add    $0x10,%esp
  800708:	eb 59                	jmp    800763 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80070a:	a1 24 40 80 00       	mov    0x804024,%eax
  80070f:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800715:	a1 24 40 80 00       	mov    0x804024,%eax
  80071a:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800720:	83 ec 04             	sub    $0x4,%esp
  800723:	52                   	push   %edx
  800724:	50                   	push   %eax
  800725:	68 8c 2c 80 00       	push   $0x802c8c
  80072a:	e8 f4 03 00 00       	call   800b23 <cprintf>
  80072f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800732:	a1 24 40 80 00       	mov    0x804024,%eax
  800737:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80073d:	a1 24 40 80 00       	mov    0x804024,%eax
  800742:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800748:	a1 24 40 80 00       	mov    0x804024,%eax
  80074d:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800753:	51                   	push   %ecx
  800754:	52                   	push   %edx
  800755:	50                   	push   %eax
  800756:	68 b8 2c 80 00       	push   $0x802cb8
  80075b:	e8 c3 03 00 00       	call   800b23 <cprintf>
  800760:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800763:	a1 24 40 80 00       	mov    0x804024,%eax
  800768:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80076e:	83 ec 08             	sub    $0x8,%esp
  800771:	50                   	push   %eax
  800772:	68 15 2d 80 00       	push   $0x802d15
  800777:	e8 a7 03 00 00       	call   800b23 <cprintf>
  80077c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80077f:	83 ec 0c             	sub    $0xc,%esp
  800782:	68 2e 2d 80 00       	push   $0x802d2e
  800787:	e8 97 03 00 00       	call   800b23 <cprintf>
  80078c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80078f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800796:	eb 28                	jmp    8007c0 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800798:	a1 24 40 80 00       	mov    0x804024,%eax
  80079d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007a0:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007a6:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007a9:	83 ec 04             	sub    $0x4,%esp
  8007ac:	50                   	push   %eax
  8007ad:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007b0:	68 4a 2d 80 00       	push   $0x802d4a
  8007b5:	e8 69 03 00 00       	call   800b23 <cprintf>
  8007ba:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007bd:	ff 45 e4             	incl   -0x1c(%ebp)
  8007c0:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8007c4:	7e d2                	jle    800798 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007c6:	83 ec 0c             	sub    $0xc,%esp
  8007c9:	68 59 2d 80 00       	push   $0x802d59
  8007ce:	e8 50 03 00 00       	call   800b23 <cprintf>
  8007d3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8007d6:	a1 24 40 80 00       	mov    0x804024,%eax
  8007db:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8007e1:	83 ec 08             	sub    $0x8,%esp
  8007e4:	50                   	push   %eax
  8007e5:	68 60 2d 80 00       	push   $0x802d60
  8007ea:	e8 34 03 00 00       	call   800b23 <cprintf>
  8007ef:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8007f2:	a1 24 40 80 00       	mov    0x804024,%eax
  8007f7:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8007fd:	83 ec 08             	sub    $0x8,%esp
  800800:	50                   	push   %eax
  800801:	68 80 2d 80 00       	push   $0x802d80
  800806:	e8 18 03 00 00       	call   800b23 <cprintf>
  80080b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80080e:	83 ec 0c             	sub    $0xc,%esp
  800811:	68 40 2c 80 00       	push   $0x802c40
  800816:	e8 08 03 00 00       	call   800b23 <cprintf>
  80081b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80081e:	e8 96 13 00 00       	call   801bb9 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800823:	e8 1f 00 00 00       	call   800847 <exit>
}
  800828:	90                   	nop
  800829:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80082c:	5b                   	pop    %ebx
  80082d:	5e                   	pop    %esi
  80082e:	5f                   	pop    %edi
  80082f:	5d                   	pop    %ebp
  800830:	c3                   	ret    

00800831 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800831:	55                   	push   %ebp
  800832:	89 e5                	mov    %esp,%ebp
  800834:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800837:	83 ec 0c             	sub    $0xc,%esp
  80083a:	6a 00                	push   $0x0
  80083c:	e8 a2 15 00 00       	call   801de3 <sys_destroy_env>
  800841:	83 c4 10             	add    $0x10,%esp
}
  800844:	90                   	nop
  800845:	c9                   	leave  
  800846:	c3                   	ret    

00800847 <exit>:

void
exit(void)
{
  800847:	55                   	push   %ebp
  800848:	89 e5                	mov    %esp,%ebp
  80084a:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80084d:	e8 f7 15 00 00       	call   801e49 <sys_exit_env>
}
  800852:	90                   	nop
  800853:	c9                   	leave  
  800854:	c3                   	ret    

00800855 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800855:	55                   	push   %ebp
  800856:	89 e5                	mov    %esp,%ebp
  800858:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80085b:	8d 45 10             	lea    0x10(%ebp),%eax
  80085e:	83 c0 04             	add    $0x4,%eax
  800861:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800864:	a1 28 41 80 00       	mov    0x804128,%eax
  800869:	85 c0                	test   %eax,%eax
  80086b:	74 16                	je     800883 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80086d:	a1 28 41 80 00       	mov    0x804128,%eax
  800872:	83 ec 08             	sub    $0x8,%esp
  800875:	50                   	push   %eax
  800876:	68 6c 2e 80 00       	push   $0x802e6c
  80087b:	e8 a3 02 00 00       	call   800b23 <cprintf>
  800880:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800883:	a1 04 40 80 00       	mov    0x804004,%eax
  800888:	83 ec 0c             	sub    $0xc,%esp
  80088b:	ff 75 0c             	pushl  0xc(%ebp)
  80088e:	ff 75 08             	pushl  0x8(%ebp)
  800891:	50                   	push   %eax
  800892:	68 74 2e 80 00       	push   $0x802e74
  800897:	6a 74                	push   $0x74
  800899:	e8 b2 02 00 00       	call   800b50 <cprintf_colored>
  80089e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a4:	83 ec 08             	sub    $0x8,%esp
  8008a7:	ff 75 f4             	pushl  -0xc(%ebp)
  8008aa:	50                   	push   %eax
  8008ab:	e8 04 02 00 00       	call   800ab4 <vcprintf>
  8008b0:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008b3:	83 ec 08             	sub    $0x8,%esp
  8008b6:	6a 00                	push   $0x0
  8008b8:	68 9c 2e 80 00       	push   $0x802e9c
  8008bd:	e8 f2 01 00 00       	call   800ab4 <vcprintf>
  8008c2:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008c5:	e8 7d ff ff ff       	call   800847 <exit>

	// should not return here
	while (1) ;
  8008ca:	eb fe                	jmp    8008ca <_panic+0x75>

008008cc <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008cc:	55                   	push   %ebp
  8008cd:	89 e5                	mov    %esp,%ebp
  8008cf:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008d2:	a1 24 40 80 00       	mov    0x804024,%eax
  8008d7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8008dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008e0:	39 c2                	cmp    %eax,%edx
  8008e2:	74 14                	je     8008f8 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008e4:	83 ec 04             	sub    $0x4,%esp
  8008e7:	68 a0 2e 80 00       	push   $0x802ea0
  8008ec:	6a 26                	push   $0x26
  8008ee:	68 ec 2e 80 00       	push   $0x802eec
  8008f3:	e8 5d ff ff ff       	call   800855 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8008f8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8008ff:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800906:	e9 c5 00 00 00       	jmp    8009d0 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80090b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80090e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800915:	8b 45 08             	mov    0x8(%ebp),%eax
  800918:	01 d0                	add    %edx,%eax
  80091a:	8b 00                	mov    (%eax),%eax
  80091c:	85 c0                	test   %eax,%eax
  80091e:	75 08                	jne    800928 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800920:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800923:	e9 a5 00 00 00       	jmp    8009cd <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800928:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80092f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800936:	eb 69                	jmp    8009a1 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800938:	a1 24 40 80 00       	mov    0x804024,%eax
  80093d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800943:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800946:	89 d0                	mov    %edx,%eax
  800948:	01 c0                	add    %eax,%eax
  80094a:	01 d0                	add    %edx,%eax
  80094c:	c1 e0 03             	shl    $0x3,%eax
  80094f:	01 c8                	add    %ecx,%eax
  800951:	8a 40 04             	mov    0x4(%eax),%al
  800954:	84 c0                	test   %al,%al
  800956:	75 46                	jne    80099e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800958:	a1 24 40 80 00       	mov    0x804024,%eax
  80095d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800963:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800966:	89 d0                	mov    %edx,%eax
  800968:	01 c0                	add    %eax,%eax
  80096a:	01 d0                	add    %edx,%eax
  80096c:	c1 e0 03             	shl    $0x3,%eax
  80096f:	01 c8                	add    %ecx,%eax
  800971:	8b 00                	mov    (%eax),%eax
  800973:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800976:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800979:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80097e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800980:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800983:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80098a:	8b 45 08             	mov    0x8(%ebp),%eax
  80098d:	01 c8                	add    %ecx,%eax
  80098f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800991:	39 c2                	cmp    %eax,%edx
  800993:	75 09                	jne    80099e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800995:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80099c:	eb 15                	jmp    8009b3 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80099e:	ff 45 e8             	incl   -0x18(%ebp)
  8009a1:	a1 24 40 80 00       	mov    0x804024,%eax
  8009a6:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009af:	39 c2                	cmp    %eax,%edx
  8009b1:	77 85                	ja     800938 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009b3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009b7:	75 14                	jne    8009cd <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009b9:	83 ec 04             	sub    $0x4,%esp
  8009bc:	68 f8 2e 80 00       	push   $0x802ef8
  8009c1:	6a 3a                	push   $0x3a
  8009c3:	68 ec 2e 80 00       	push   $0x802eec
  8009c8:	e8 88 fe ff ff       	call   800855 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009cd:	ff 45 f0             	incl   -0x10(%ebp)
  8009d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009d3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d6:	0f 8c 2f ff ff ff    	jl     80090b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009dc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009e3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009ea:	eb 26                	jmp    800a12 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009ec:	a1 24 40 80 00       	mov    0x804024,%eax
  8009f1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8009f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009fa:	89 d0                	mov    %edx,%eax
  8009fc:	01 c0                	add    %eax,%eax
  8009fe:	01 d0                	add    %edx,%eax
  800a00:	c1 e0 03             	shl    $0x3,%eax
  800a03:	01 c8                	add    %ecx,%eax
  800a05:	8a 40 04             	mov    0x4(%eax),%al
  800a08:	3c 01                	cmp    $0x1,%al
  800a0a:	75 03                	jne    800a0f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a0c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a0f:	ff 45 e0             	incl   -0x20(%ebp)
  800a12:	a1 24 40 80 00       	mov    0x804024,%eax
  800a17:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a1d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a20:	39 c2                	cmp    %eax,%edx
  800a22:	77 c8                	ja     8009ec <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a27:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a2a:	74 14                	je     800a40 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a2c:	83 ec 04             	sub    $0x4,%esp
  800a2f:	68 4c 2f 80 00       	push   $0x802f4c
  800a34:	6a 44                	push   $0x44
  800a36:	68 ec 2e 80 00       	push   $0x802eec
  800a3b:	e8 15 fe ff ff       	call   800855 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a40:	90                   	nop
  800a41:	c9                   	leave  
  800a42:	c3                   	ret    

00800a43 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a43:	55                   	push   %ebp
  800a44:	89 e5                	mov    %esp,%ebp
  800a46:	53                   	push   %ebx
  800a47:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4d:	8b 00                	mov    (%eax),%eax
  800a4f:	8d 48 01             	lea    0x1(%eax),%ecx
  800a52:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a55:	89 0a                	mov    %ecx,(%edx)
  800a57:	8b 55 08             	mov    0x8(%ebp),%edx
  800a5a:	88 d1                	mov    %dl,%cl
  800a5c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a5f:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a66:	8b 00                	mov    (%eax),%eax
  800a68:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a6d:	75 30                	jne    800a9f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a6f:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800a75:	a0 40 40 80 00       	mov    0x804040,%al
  800a7a:	0f b6 c0             	movzbl %al,%eax
  800a7d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a80:	8b 09                	mov    (%ecx),%ecx
  800a82:	89 cb                	mov    %ecx,%ebx
  800a84:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a87:	83 c1 08             	add    $0x8,%ecx
  800a8a:	52                   	push   %edx
  800a8b:	50                   	push   %eax
  800a8c:	53                   	push   %ebx
  800a8d:	51                   	push   %ecx
  800a8e:	e8 c8 10 00 00       	call   801b5b <sys_cputs>
  800a93:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a96:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a99:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800a9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa2:	8b 40 04             	mov    0x4(%eax),%eax
  800aa5:	8d 50 01             	lea    0x1(%eax),%edx
  800aa8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aab:	89 50 04             	mov    %edx,0x4(%eax)
}
  800aae:	90                   	nop
  800aaf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ab2:	c9                   	leave  
  800ab3:	c3                   	ret    

00800ab4 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ab4:	55                   	push   %ebp
  800ab5:	89 e5                	mov    %esp,%ebp
  800ab7:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800abd:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ac4:	00 00 00 
	b.cnt = 0;
  800ac7:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ace:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ad1:	ff 75 0c             	pushl  0xc(%ebp)
  800ad4:	ff 75 08             	pushl  0x8(%ebp)
  800ad7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800add:	50                   	push   %eax
  800ade:	68 43 0a 80 00       	push   $0x800a43
  800ae3:	e8 5a 02 00 00       	call   800d42 <vprintfmt>
  800ae8:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800aeb:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800af1:	a0 40 40 80 00       	mov    0x804040,%al
  800af6:	0f b6 c0             	movzbl %al,%eax
  800af9:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800aff:	52                   	push   %edx
  800b00:	50                   	push   %eax
  800b01:	51                   	push   %ecx
  800b02:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b08:	83 c0 08             	add    $0x8,%eax
  800b0b:	50                   	push   %eax
  800b0c:	e8 4a 10 00 00       	call   801b5b <sys_cputs>
  800b11:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b14:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b1b:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b21:	c9                   	leave  
  800b22:	c3                   	ret    

00800b23 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b23:	55                   	push   %ebp
  800b24:	89 e5                	mov    %esp,%ebp
  800b26:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b29:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b30:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b33:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b36:	8b 45 08             	mov    0x8(%ebp),%eax
  800b39:	83 ec 08             	sub    $0x8,%esp
  800b3c:	ff 75 f4             	pushl  -0xc(%ebp)
  800b3f:	50                   	push   %eax
  800b40:	e8 6f ff ff ff       	call   800ab4 <vcprintf>
  800b45:	83 c4 10             	add    $0x10,%esp
  800b48:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b4e:	c9                   	leave  
  800b4f:	c3                   	ret    

00800b50 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b50:	55                   	push   %ebp
  800b51:	89 e5                	mov    %esp,%ebp
  800b53:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b56:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b60:	c1 e0 08             	shl    $0x8,%eax
  800b63:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800b68:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b6b:	83 c0 04             	add    $0x4,%eax
  800b6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b74:	83 ec 08             	sub    $0x8,%esp
  800b77:	ff 75 f4             	pushl  -0xc(%ebp)
  800b7a:	50                   	push   %eax
  800b7b:	e8 34 ff ff ff       	call   800ab4 <vcprintf>
  800b80:	83 c4 10             	add    $0x10,%esp
  800b83:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b86:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800b8d:	07 00 00 

	return cnt;
  800b90:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b93:	c9                   	leave  
  800b94:	c3                   	ret    

00800b95 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b95:	55                   	push   %ebp
  800b96:	89 e5                	mov    %esp,%ebp
  800b98:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b9b:	e8 ff 0f 00 00       	call   801b9f <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800ba0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ba3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba9:	83 ec 08             	sub    $0x8,%esp
  800bac:	ff 75 f4             	pushl  -0xc(%ebp)
  800baf:	50                   	push   %eax
  800bb0:	e8 ff fe ff ff       	call   800ab4 <vcprintf>
  800bb5:	83 c4 10             	add    $0x10,%esp
  800bb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bbb:	e8 f9 0f 00 00       	call   801bb9 <sys_unlock_cons>
	return cnt;
  800bc0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bc3:	c9                   	leave  
  800bc4:	c3                   	ret    

00800bc5 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bc5:	55                   	push   %ebp
  800bc6:	89 e5                	mov    %esp,%ebp
  800bc8:	53                   	push   %ebx
  800bc9:	83 ec 14             	sub    $0x14,%esp
  800bcc:	8b 45 10             	mov    0x10(%ebp),%eax
  800bcf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd2:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bd8:	8b 45 18             	mov    0x18(%ebp),%eax
  800bdb:	ba 00 00 00 00       	mov    $0x0,%edx
  800be0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800be3:	77 55                	ja     800c3a <printnum+0x75>
  800be5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800be8:	72 05                	jb     800bef <printnum+0x2a>
  800bea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bed:	77 4b                	ja     800c3a <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800bef:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800bf2:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800bf5:	8b 45 18             	mov    0x18(%ebp),%eax
  800bf8:	ba 00 00 00 00       	mov    $0x0,%edx
  800bfd:	52                   	push   %edx
  800bfe:	50                   	push   %eax
  800bff:	ff 75 f4             	pushl  -0xc(%ebp)
  800c02:	ff 75 f0             	pushl  -0x10(%ebp)
  800c05:	e8 c6 1b 00 00       	call   8027d0 <__udivdi3>
  800c0a:	83 c4 10             	add    $0x10,%esp
  800c0d:	83 ec 04             	sub    $0x4,%esp
  800c10:	ff 75 20             	pushl  0x20(%ebp)
  800c13:	53                   	push   %ebx
  800c14:	ff 75 18             	pushl  0x18(%ebp)
  800c17:	52                   	push   %edx
  800c18:	50                   	push   %eax
  800c19:	ff 75 0c             	pushl  0xc(%ebp)
  800c1c:	ff 75 08             	pushl  0x8(%ebp)
  800c1f:	e8 a1 ff ff ff       	call   800bc5 <printnum>
  800c24:	83 c4 20             	add    $0x20,%esp
  800c27:	eb 1a                	jmp    800c43 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c29:	83 ec 08             	sub    $0x8,%esp
  800c2c:	ff 75 0c             	pushl  0xc(%ebp)
  800c2f:	ff 75 20             	pushl  0x20(%ebp)
  800c32:	8b 45 08             	mov    0x8(%ebp),%eax
  800c35:	ff d0                	call   *%eax
  800c37:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c3a:	ff 4d 1c             	decl   0x1c(%ebp)
  800c3d:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c41:	7f e6                	jg     800c29 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c43:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c46:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c51:	53                   	push   %ebx
  800c52:	51                   	push   %ecx
  800c53:	52                   	push   %edx
  800c54:	50                   	push   %eax
  800c55:	e8 86 1c 00 00       	call   8028e0 <__umoddi3>
  800c5a:	83 c4 10             	add    $0x10,%esp
  800c5d:	05 b4 31 80 00       	add    $0x8031b4,%eax
  800c62:	8a 00                	mov    (%eax),%al
  800c64:	0f be c0             	movsbl %al,%eax
  800c67:	83 ec 08             	sub    $0x8,%esp
  800c6a:	ff 75 0c             	pushl  0xc(%ebp)
  800c6d:	50                   	push   %eax
  800c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c71:	ff d0                	call   *%eax
  800c73:	83 c4 10             	add    $0x10,%esp
}
  800c76:	90                   	nop
  800c77:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c7a:	c9                   	leave  
  800c7b:	c3                   	ret    

00800c7c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c7c:	55                   	push   %ebp
  800c7d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c7f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c83:	7e 1c                	jle    800ca1 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c85:	8b 45 08             	mov    0x8(%ebp),%eax
  800c88:	8b 00                	mov    (%eax),%eax
  800c8a:	8d 50 08             	lea    0x8(%eax),%edx
  800c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c90:	89 10                	mov    %edx,(%eax)
  800c92:	8b 45 08             	mov    0x8(%ebp),%eax
  800c95:	8b 00                	mov    (%eax),%eax
  800c97:	83 e8 08             	sub    $0x8,%eax
  800c9a:	8b 50 04             	mov    0x4(%eax),%edx
  800c9d:	8b 00                	mov    (%eax),%eax
  800c9f:	eb 40                	jmp    800ce1 <getuint+0x65>
	else if (lflag)
  800ca1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ca5:	74 1e                	je     800cc5 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  800caa:	8b 00                	mov    (%eax),%eax
  800cac:	8d 50 04             	lea    0x4(%eax),%edx
  800caf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb2:	89 10                	mov    %edx,(%eax)
  800cb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb7:	8b 00                	mov    (%eax),%eax
  800cb9:	83 e8 04             	sub    $0x4,%eax
  800cbc:	8b 00                	mov    (%eax),%eax
  800cbe:	ba 00 00 00 00       	mov    $0x0,%edx
  800cc3:	eb 1c                	jmp    800ce1 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	8b 00                	mov    (%eax),%eax
  800cca:	8d 50 04             	lea    0x4(%eax),%edx
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	89 10                	mov    %edx,(%eax)
  800cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd5:	8b 00                	mov    (%eax),%eax
  800cd7:	83 e8 04             	sub    $0x4,%eax
  800cda:	8b 00                	mov    (%eax),%eax
  800cdc:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800ce1:	5d                   	pop    %ebp
  800ce2:	c3                   	ret    

00800ce3 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800ce3:	55                   	push   %ebp
  800ce4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ce6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cea:	7e 1c                	jle    800d08 <getint+0x25>
		return va_arg(*ap, long long);
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	8b 00                	mov    (%eax),%eax
  800cf1:	8d 50 08             	lea    0x8(%eax),%edx
  800cf4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf7:	89 10                	mov    %edx,(%eax)
  800cf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfc:	8b 00                	mov    (%eax),%eax
  800cfe:	83 e8 08             	sub    $0x8,%eax
  800d01:	8b 50 04             	mov    0x4(%eax),%edx
  800d04:	8b 00                	mov    (%eax),%eax
  800d06:	eb 38                	jmp    800d40 <getint+0x5d>
	else if (lflag)
  800d08:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d0c:	74 1a                	je     800d28 <getint+0x45>
		return va_arg(*ap, long);
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	8b 00                	mov    (%eax),%eax
  800d13:	8d 50 04             	lea    0x4(%eax),%edx
  800d16:	8b 45 08             	mov    0x8(%ebp),%eax
  800d19:	89 10                	mov    %edx,(%eax)
  800d1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1e:	8b 00                	mov    (%eax),%eax
  800d20:	83 e8 04             	sub    $0x4,%eax
  800d23:	8b 00                	mov    (%eax),%eax
  800d25:	99                   	cltd   
  800d26:	eb 18                	jmp    800d40 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2b:	8b 00                	mov    (%eax),%eax
  800d2d:	8d 50 04             	lea    0x4(%eax),%edx
  800d30:	8b 45 08             	mov    0x8(%ebp),%eax
  800d33:	89 10                	mov    %edx,(%eax)
  800d35:	8b 45 08             	mov    0x8(%ebp),%eax
  800d38:	8b 00                	mov    (%eax),%eax
  800d3a:	83 e8 04             	sub    $0x4,%eax
  800d3d:	8b 00                	mov    (%eax),%eax
  800d3f:	99                   	cltd   
}
  800d40:	5d                   	pop    %ebp
  800d41:	c3                   	ret    

00800d42 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d42:	55                   	push   %ebp
  800d43:	89 e5                	mov    %esp,%ebp
  800d45:	56                   	push   %esi
  800d46:	53                   	push   %ebx
  800d47:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d4a:	eb 17                	jmp    800d63 <vprintfmt+0x21>
			if (ch == '\0')
  800d4c:	85 db                	test   %ebx,%ebx
  800d4e:	0f 84 c1 03 00 00    	je     801115 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d54:	83 ec 08             	sub    $0x8,%esp
  800d57:	ff 75 0c             	pushl  0xc(%ebp)
  800d5a:	53                   	push   %ebx
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	ff d0                	call   *%eax
  800d60:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d63:	8b 45 10             	mov    0x10(%ebp),%eax
  800d66:	8d 50 01             	lea    0x1(%eax),%edx
  800d69:	89 55 10             	mov    %edx,0x10(%ebp)
  800d6c:	8a 00                	mov    (%eax),%al
  800d6e:	0f b6 d8             	movzbl %al,%ebx
  800d71:	83 fb 25             	cmp    $0x25,%ebx
  800d74:	75 d6                	jne    800d4c <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d76:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d7a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d81:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d88:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d8f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d96:	8b 45 10             	mov    0x10(%ebp),%eax
  800d99:	8d 50 01             	lea    0x1(%eax),%edx
  800d9c:	89 55 10             	mov    %edx,0x10(%ebp)
  800d9f:	8a 00                	mov    (%eax),%al
  800da1:	0f b6 d8             	movzbl %al,%ebx
  800da4:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800da7:	83 f8 5b             	cmp    $0x5b,%eax
  800daa:	0f 87 3d 03 00 00    	ja     8010ed <vprintfmt+0x3ab>
  800db0:	8b 04 85 d8 31 80 00 	mov    0x8031d8(,%eax,4),%eax
  800db7:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800db9:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dbd:	eb d7                	jmp    800d96 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dbf:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dc3:	eb d1                	jmp    800d96 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dc5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800dcc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dcf:	89 d0                	mov    %edx,%eax
  800dd1:	c1 e0 02             	shl    $0x2,%eax
  800dd4:	01 d0                	add    %edx,%eax
  800dd6:	01 c0                	add    %eax,%eax
  800dd8:	01 d8                	add    %ebx,%eax
  800dda:	83 e8 30             	sub    $0x30,%eax
  800ddd:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800de0:	8b 45 10             	mov    0x10(%ebp),%eax
  800de3:	8a 00                	mov    (%eax),%al
  800de5:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800de8:	83 fb 2f             	cmp    $0x2f,%ebx
  800deb:	7e 3e                	jle    800e2b <vprintfmt+0xe9>
  800ded:	83 fb 39             	cmp    $0x39,%ebx
  800df0:	7f 39                	jg     800e2b <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800df2:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800df5:	eb d5                	jmp    800dcc <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800df7:	8b 45 14             	mov    0x14(%ebp),%eax
  800dfa:	83 c0 04             	add    $0x4,%eax
  800dfd:	89 45 14             	mov    %eax,0x14(%ebp)
  800e00:	8b 45 14             	mov    0x14(%ebp),%eax
  800e03:	83 e8 04             	sub    $0x4,%eax
  800e06:	8b 00                	mov    (%eax),%eax
  800e08:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e0b:	eb 1f                	jmp    800e2c <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e0d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e11:	79 83                	jns    800d96 <vprintfmt+0x54>
				width = 0;
  800e13:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e1a:	e9 77 ff ff ff       	jmp    800d96 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e1f:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e26:	e9 6b ff ff ff       	jmp    800d96 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e2b:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e2c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e30:	0f 89 60 ff ff ff    	jns    800d96 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e39:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e3c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e43:	e9 4e ff ff ff       	jmp    800d96 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e48:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e4b:	e9 46 ff ff ff       	jmp    800d96 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e50:	8b 45 14             	mov    0x14(%ebp),%eax
  800e53:	83 c0 04             	add    $0x4,%eax
  800e56:	89 45 14             	mov    %eax,0x14(%ebp)
  800e59:	8b 45 14             	mov    0x14(%ebp),%eax
  800e5c:	83 e8 04             	sub    $0x4,%eax
  800e5f:	8b 00                	mov    (%eax),%eax
  800e61:	83 ec 08             	sub    $0x8,%esp
  800e64:	ff 75 0c             	pushl  0xc(%ebp)
  800e67:	50                   	push   %eax
  800e68:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6b:	ff d0                	call   *%eax
  800e6d:	83 c4 10             	add    $0x10,%esp
			break;
  800e70:	e9 9b 02 00 00       	jmp    801110 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e75:	8b 45 14             	mov    0x14(%ebp),%eax
  800e78:	83 c0 04             	add    $0x4,%eax
  800e7b:	89 45 14             	mov    %eax,0x14(%ebp)
  800e7e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e81:	83 e8 04             	sub    $0x4,%eax
  800e84:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e86:	85 db                	test   %ebx,%ebx
  800e88:	79 02                	jns    800e8c <vprintfmt+0x14a>
				err = -err;
  800e8a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e8c:	83 fb 64             	cmp    $0x64,%ebx
  800e8f:	7f 0b                	jg     800e9c <vprintfmt+0x15a>
  800e91:	8b 34 9d 20 30 80 00 	mov    0x803020(,%ebx,4),%esi
  800e98:	85 f6                	test   %esi,%esi
  800e9a:	75 19                	jne    800eb5 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e9c:	53                   	push   %ebx
  800e9d:	68 c5 31 80 00       	push   $0x8031c5
  800ea2:	ff 75 0c             	pushl  0xc(%ebp)
  800ea5:	ff 75 08             	pushl  0x8(%ebp)
  800ea8:	e8 70 02 00 00       	call   80111d <printfmt>
  800ead:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800eb0:	e9 5b 02 00 00       	jmp    801110 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800eb5:	56                   	push   %esi
  800eb6:	68 ce 31 80 00       	push   $0x8031ce
  800ebb:	ff 75 0c             	pushl  0xc(%ebp)
  800ebe:	ff 75 08             	pushl  0x8(%ebp)
  800ec1:	e8 57 02 00 00       	call   80111d <printfmt>
  800ec6:	83 c4 10             	add    $0x10,%esp
			break;
  800ec9:	e9 42 02 00 00       	jmp    801110 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ece:	8b 45 14             	mov    0x14(%ebp),%eax
  800ed1:	83 c0 04             	add    $0x4,%eax
  800ed4:	89 45 14             	mov    %eax,0x14(%ebp)
  800ed7:	8b 45 14             	mov    0x14(%ebp),%eax
  800eda:	83 e8 04             	sub    $0x4,%eax
  800edd:	8b 30                	mov    (%eax),%esi
  800edf:	85 f6                	test   %esi,%esi
  800ee1:	75 05                	jne    800ee8 <vprintfmt+0x1a6>
				p = "(null)";
  800ee3:	be d1 31 80 00       	mov    $0x8031d1,%esi
			if (width > 0 && padc != '-')
  800ee8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800eec:	7e 6d                	jle    800f5b <vprintfmt+0x219>
  800eee:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ef2:	74 67                	je     800f5b <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ef4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ef7:	83 ec 08             	sub    $0x8,%esp
  800efa:	50                   	push   %eax
  800efb:	56                   	push   %esi
  800efc:	e8 1e 03 00 00       	call   80121f <strnlen>
  800f01:	83 c4 10             	add    $0x10,%esp
  800f04:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f07:	eb 16                	jmp    800f1f <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f09:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f0d:	83 ec 08             	sub    $0x8,%esp
  800f10:	ff 75 0c             	pushl  0xc(%ebp)
  800f13:	50                   	push   %eax
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	ff d0                	call   *%eax
  800f19:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f1c:	ff 4d e4             	decl   -0x1c(%ebp)
  800f1f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f23:	7f e4                	jg     800f09 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f25:	eb 34                	jmp    800f5b <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f27:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f2b:	74 1c                	je     800f49 <vprintfmt+0x207>
  800f2d:	83 fb 1f             	cmp    $0x1f,%ebx
  800f30:	7e 05                	jle    800f37 <vprintfmt+0x1f5>
  800f32:	83 fb 7e             	cmp    $0x7e,%ebx
  800f35:	7e 12                	jle    800f49 <vprintfmt+0x207>
					putch('?', putdat);
  800f37:	83 ec 08             	sub    $0x8,%esp
  800f3a:	ff 75 0c             	pushl  0xc(%ebp)
  800f3d:	6a 3f                	push   $0x3f
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	ff d0                	call   *%eax
  800f44:	83 c4 10             	add    $0x10,%esp
  800f47:	eb 0f                	jmp    800f58 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f49:	83 ec 08             	sub    $0x8,%esp
  800f4c:	ff 75 0c             	pushl  0xc(%ebp)
  800f4f:	53                   	push   %ebx
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	ff d0                	call   *%eax
  800f55:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f58:	ff 4d e4             	decl   -0x1c(%ebp)
  800f5b:	89 f0                	mov    %esi,%eax
  800f5d:	8d 70 01             	lea    0x1(%eax),%esi
  800f60:	8a 00                	mov    (%eax),%al
  800f62:	0f be d8             	movsbl %al,%ebx
  800f65:	85 db                	test   %ebx,%ebx
  800f67:	74 24                	je     800f8d <vprintfmt+0x24b>
  800f69:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f6d:	78 b8                	js     800f27 <vprintfmt+0x1e5>
  800f6f:	ff 4d e0             	decl   -0x20(%ebp)
  800f72:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f76:	79 af                	jns    800f27 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f78:	eb 13                	jmp    800f8d <vprintfmt+0x24b>
				putch(' ', putdat);
  800f7a:	83 ec 08             	sub    $0x8,%esp
  800f7d:	ff 75 0c             	pushl  0xc(%ebp)
  800f80:	6a 20                	push   $0x20
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	ff d0                	call   *%eax
  800f87:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f8a:	ff 4d e4             	decl   -0x1c(%ebp)
  800f8d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f91:	7f e7                	jg     800f7a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f93:	e9 78 01 00 00       	jmp    801110 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f98:	83 ec 08             	sub    $0x8,%esp
  800f9b:	ff 75 e8             	pushl  -0x18(%ebp)
  800f9e:	8d 45 14             	lea    0x14(%ebp),%eax
  800fa1:	50                   	push   %eax
  800fa2:	e8 3c fd ff ff       	call   800ce3 <getint>
  800fa7:	83 c4 10             	add    $0x10,%esp
  800faa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fad:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fb0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb6:	85 d2                	test   %edx,%edx
  800fb8:	79 23                	jns    800fdd <vprintfmt+0x29b>
				putch('-', putdat);
  800fba:	83 ec 08             	sub    $0x8,%esp
  800fbd:	ff 75 0c             	pushl  0xc(%ebp)
  800fc0:	6a 2d                	push   $0x2d
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	ff d0                	call   *%eax
  800fc7:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fcd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd0:	f7 d8                	neg    %eax
  800fd2:	83 d2 00             	adc    $0x0,%edx
  800fd5:	f7 da                	neg    %edx
  800fd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fda:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fdd:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fe4:	e9 bc 00 00 00       	jmp    8010a5 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800fe9:	83 ec 08             	sub    $0x8,%esp
  800fec:	ff 75 e8             	pushl  -0x18(%ebp)
  800fef:	8d 45 14             	lea    0x14(%ebp),%eax
  800ff2:	50                   	push   %eax
  800ff3:	e8 84 fc ff ff       	call   800c7c <getuint>
  800ff8:	83 c4 10             	add    $0x10,%esp
  800ffb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ffe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801001:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801008:	e9 98 00 00 00       	jmp    8010a5 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80100d:	83 ec 08             	sub    $0x8,%esp
  801010:	ff 75 0c             	pushl  0xc(%ebp)
  801013:	6a 58                	push   $0x58
  801015:	8b 45 08             	mov    0x8(%ebp),%eax
  801018:	ff d0                	call   *%eax
  80101a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80101d:	83 ec 08             	sub    $0x8,%esp
  801020:	ff 75 0c             	pushl  0xc(%ebp)
  801023:	6a 58                	push   $0x58
  801025:	8b 45 08             	mov    0x8(%ebp),%eax
  801028:	ff d0                	call   *%eax
  80102a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80102d:	83 ec 08             	sub    $0x8,%esp
  801030:	ff 75 0c             	pushl  0xc(%ebp)
  801033:	6a 58                	push   $0x58
  801035:	8b 45 08             	mov    0x8(%ebp),%eax
  801038:	ff d0                	call   *%eax
  80103a:	83 c4 10             	add    $0x10,%esp
			break;
  80103d:	e9 ce 00 00 00       	jmp    801110 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801042:	83 ec 08             	sub    $0x8,%esp
  801045:	ff 75 0c             	pushl  0xc(%ebp)
  801048:	6a 30                	push   $0x30
  80104a:	8b 45 08             	mov    0x8(%ebp),%eax
  80104d:	ff d0                	call   *%eax
  80104f:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801052:	83 ec 08             	sub    $0x8,%esp
  801055:	ff 75 0c             	pushl  0xc(%ebp)
  801058:	6a 78                	push   $0x78
  80105a:	8b 45 08             	mov    0x8(%ebp),%eax
  80105d:	ff d0                	call   *%eax
  80105f:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801062:	8b 45 14             	mov    0x14(%ebp),%eax
  801065:	83 c0 04             	add    $0x4,%eax
  801068:	89 45 14             	mov    %eax,0x14(%ebp)
  80106b:	8b 45 14             	mov    0x14(%ebp),%eax
  80106e:	83 e8 04             	sub    $0x4,%eax
  801071:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801073:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801076:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80107d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801084:	eb 1f                	jmp    8010a5 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801086:	83 ec 08             	sub    $0x8,%esp
  801089:	ff 75 e8             	pushl  -0x18(%ebp)
  80108c:	8d 45 14             	lea    0x14(%ebp),%eax
  80108f:	50                   	push   %eax
  801090:	e8 e7 fb ff ff       	call   800c7c <getuint>
  801095:	83 c4 10             	add    $0x10,%esp
  801098:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80109b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80109e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010a5:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010ac:	83 ec 04             	sub    $0x4,%esp
  8010af:	52                   	push   %edx
  8010b0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010b3:	50                   	push   %eax
  8010b4:	ff 75 f4             	pushl  -0xc(%ebp)
  8010b7:	ff 75 f0             	pushl  -0x10(%ebp)
  8010ba:	ff 75 0c             	pushl  0xc(%ebp)
  8010bd:	ff 75 08             	pushl  0x8(%ebp)
  8010c0:	e8 00 fb ff ff       	call   800bc5 <printnum>
  8010c5:	83 c4 20             	add    $0x20,%esp
			break;
  8010c8:	eb 46                	jmp    801110 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010ca:	83 ec 08             	sub    $0x8,%esp
  8010cd:	ff 75 0c             	pushl  0xc(%ebp)
  8010d0:	53                   	push   %ebx
  8010d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d4:	ff d0                	call   *%eax
  8010d6:	83 c4 10             	add    $0x10,%esp
			break;
  8010d9:	eb 35                	jmp    801110 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010db:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8010e2:	eb 2c                	jmp    801110 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010e4:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8010eb:	eb 23                	jmp    801110 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010ed:	83 ec 08             	sub    $0x8,%esp
  8010f0:	ff 75 0c             	pushl  0xc(%ebp)
  8010f3:	6a 25                	push   $0x25
  8010f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f8:	ff d0                	call   *%eax
  8010fa:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010fd:	ff 4d 10             	decl   0x10(%ebp)
  801100:	eb 03                	jmp    801105 <vprintfmt+0x3c3>
  801102:	ff 4d 10             	decl   0x10(%ebp)
  801105:	8b 45 10             	mov    0x10(%ebp),%eax
  801108:	48                   	dec    %eax
  801109:	8a 00                	mov    (%eax),%al
  80110b:	3c 25                	cmp    $0x25,%al
  80110d:	75 f3                	jne    801102 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80110f:	90                   	nop
		}
	}
  801110:	e9 35 fc ff ff       	jmp    800d4a <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801115:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801116:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801119:	5b                   	pop    %ebx
  80111a:	5e                   	pop    %esi
  80111b:	5d                   	pop    %ebp
  80111c:	c3                   	ret    

0080111d <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80111d:	55                   	push   %ebp
  80111e:	89 e5                	mov    %esp,%ebp
  801120:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801123:	8d 45 10             	lea    0x10(%ebp),%eax
  801126:	83 c0 04             	add    $0x4,%eax
  801129:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80112c:	8b 45 10             	mov    0x10(%ebp),%eax
  80112f:	ff 75 f4             	pushl  -0xc(%ebp)
  801132:	50                   	push   %eax
  801133:	ff 75 0c             	pushl  0xc(%ebp)
  801136:	ff 75 08             	pushl  0x8(%ebp)
  801139:	e8 04 fc ff ff       	call   800d42 <vprintfmt>
  80113e:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801141:	90                   	nop
  801142:	c9                   	leave  
  801143:	c3                   	ret    

00801144 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801144:	55                   	push   %ebp
  801145:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801147:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114a:	8b 40 08             	mov    0x8(%eax),%eax
  80114d:	8d 50 01             	lea    0x1(%eax),%edx
  801150:	8b 45 0c             	mov    0xc(%ebp),%eax
  801153:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801156:	8b 45 0c             	mov    0xc(%ebp),%eax
  801159:	8b 10                	mov    (%eax),%edx
  80115b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115e:	8b 40 04             	mov    0x4(%eax),%eax
  801161:	39 c2                	cmp    %eax,%edx
  801163:	73 12                	jae    801177 <sprintputch+0x33>
		*b->buf++ = ch;
  801165:	8b 45 0c             	mov    0xc(%ebp),%eax
  801168:	8b 00                	mov    (%eax),%eax
  80116a:	8d 48 01             	lea    0x1(%eax),%ecx
  80116d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801170:	89 0a                	mov    %ecx,(%edx)
  801172:	8b 55 08             	mov    0x8(%ebp),%edx
  801175:	88 10                	mov    %dl,(%eax)
}
  801177:	90                   	nop
  801178:	5d                   	pop    %ebp
  801179:	c3                   	ret    

0080117a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80117a:	55                   	push   %ebp
  80117b:	89 e5                	mov    %esp,%ebp
  80117d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801180:	8b 45 08             	mov    0x8(%ebp),%eax
  801183:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801186:	8b 45 0c             	mov    0xc(%ebp),%eax
  801189:	8d 50 ff             	lea    -0x1(%eax),%edx
  80118c:	8b 45 08             	mov    0x8(%ebp),%eax
  80118f:	01 d0                	add    %edx,%eax
  801191:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801194:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80119b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80119f:	74 06                	je     8011a7 <vsnprintf+0x2d>
  8011a1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011a5:	7f 07                	jg     8011ae <vsnprintf+0x34>
		return -E_INVAL;
  8011a7:	b8 03 00 00 00       	mov    $0x3,%eax
  8011ac:	eb 20                	jmp    8011ce <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011ae:	ff 75 14             	pushl  0x14(%ebp)
  8011b1:	ff 75 10             	pushl  0x10(%ebp)
  8011b4:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011b7:	50                   	push   %eax
  8011b8:	68 44 11 80 00       	push   $0x801144
  8011bd:	e8 80 fb ff ff       	call   800d42 <vprintfmt>
  8011c2:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011c8:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011ce:	c9                   	leave  
  8011cf:	c3                   	ret    

008011d0 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011d0:	55                   	push   %ebp
  8011d1:	89 e5                	mov    %esp,%ebp
  8011d3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011d6:	8d 45 10             	lea    0x10(%ebp),%eax
  8011d9:	83 c0 04             	add    $0x4,%eax
  8011dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011df:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e2:	ff 75 f4             	pushl  -0xc(%ebp)
  8011e5:	50                   	push   %eax
  8011e6:	ff 75 0c             	pushl  0xc(%ebp)
  8011e9:	ff 75 08             	pushl  0x8(%ebp)
  8011ec:	e8 89 ff ff ff       	call   80117a <vsnprintf>
  8011f1:	83 c4 10             	add    $0x10,%esp
  8011f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8011f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011fa:	c9                   	leave  
  8011fb:	c3                   	ret    

008011fc <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8011fc:	55                   	push   %ebp
  8011fd:	89 e5                	mov    %esp,%ebp
  8011ff:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801202:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801209:	eb 06                	jmp    801211 <strlen+0x15>
		n++;
  80120b:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80120e:	ff 45 08             	incl   0x8(%ebp)
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	84 c0                	test   %al,%al
  801218:	75 f1                	jne    80120b <strlen+0xf>
		n++;
	return n;
  80121a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80121d:	c9                   	leave  
  80121e:	c3                   	ret    

0080121f <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80121f:	55                   	push   %ebp
  801220:	89 e5                	mov    %esp,%ebp
  801222:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801225:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80122c:	eb 09                	jmp    801237 <strnlen+0x18>
		n++;
  80122e:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801231:	ff 45 08             	incl   0x8(%ebp)
  801234:	ff 4d 0c             	decl   0xc(%ebp)
  801237:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80123b:	74 09                	je     801246 <strnlen+0x27>
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	84 c0                	test   %al,%al
  801244:	75 e8                	jne    80122e <strnlen+0xf>
		n++;
	return n;
  801246:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801249:	c9                   	leave  
  80124a:	c3                   	ret    

0080124b <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80124b:	55                   	push   %ebp
  80124c:	89 e5                	mov    %esp,%ebp
  80124e:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801251:	8b 45 08             	mov    0x8(%ebp),%eax
  801254:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801257:	90                   	nop
  801258:	8b 45 08             	mov    0x8(%ebp),%eax
  80125b:	8d 50 01             	lea    0x1(%eax),%edx
  80125e:	89 55 08             	mov    %edx,0x8(%ebp)
  801261:	8b 55 0c             	mov    0xc(%ebp),%edx
  801264:	8d 4a 01             	lea    0x1(%edx),%ecx
  801267:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80126a:	8a 12                	mov    (%edx),%dl
  80126c:	88 10                	mov    %dl,(%eax)
  80126e:	8a 00                	mov    (%eax),%al
  801270:	84 c0                	test   %al,%al
  801272:	75 e4                	jne    801258 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801274:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801277:	c9                   	leave  
  801278:	c3                   	ret    

00801279 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801279:	55                   	push   %ebp
  80127a:	89 e5                	mov    %esp,%ebp
  80127c:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
  801282:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801285:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80128c:	eb 1f                	jmp    8012ad <strncpy+0x34>
		*dst++ = *src;
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	8d 50 01             	lea    0x1(%eax),%edx
  801294:	89 55 08             	mov    %edx,0x8(%ebp)
  801297:	8b 55 0c             	mov    0xc(%ebp),%edx
  80129a:	8a 12                	mov    (%edx),%dl
  80129c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80129e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a1:	8a 00                	mov    (%eax),%al
  8012a3:	84 c0                	test   %al,%al
  8012a5:	74 03                	je     8012aa <strncpy+0x31>
			src++;
  8012a7:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8012aa:	ff 45 fc             	incl   -0x4(%ebp)
  8012ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012b0:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012b3:	72 d9                	jb     80128e <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012b5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012b8:	c9                   	leave  
  8012b9:	c3                   	ret    

008012ba <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012ba:	55                   	push   %ebp
  8012bb:	89 e5                	mov    %esp,%ebp
  8012bd:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012c6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012ca:	74 30                	je     8012fc <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012cc:	eb 16                	jmp    8012e4 <strlcpy+0x2a>
			*dst++ = *src++;
  8012ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d1:	8d 50 01             	lea    0x1(%eax),%edx
  8012d4:	89 55 08             	mov    %edx,0x8(%ebp)
  8012d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012da:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012dd:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012e0:	8a 12                	mov    (%edx),%dl
  8012e2:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012e4:	ff 4d 10             	decl   0x10(%ebp)
  8012e7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012eb:	74 09                	je     8012f6 <strlcpy+0x3c>
  8012ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f0:	8a 00                	mov    (%eax),%al
  8012f2:	84 c0                	test   %al,%al
  8012f4:	75 d8                	jne    8012ce <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8012f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f9:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8012fc:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801302:	29 c2                	sub    %eax,%edx
  801304:	89 d0                	mov    %edx,%eax
}
  801306:	c9                   	leave  
  801307:	c3                   	ret    

00801308 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801308:	55                   	push   %ebp
  801309:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80130b:	eb 06                	jmp    801313 <strcmp+0xb>
		p++, q++;
  80130d:	ff 45 08             	incl   0x8(%ebp)
  801310:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801313:	8b 45 08             	mov    0x8(%ebp),%eax
  801316:	8a 00                	mov    (%eax),%al
  801318:	84 c0                	test   %al,%al
  80131a:	74 0e                	je     80132a <strcmp+0x22>
  80131c:	8b 45 08             	mov    0x8(%ebp),%eax
  80131f:	8a 10                	mov    (%eax),%dl
  801321:	8b 45 0c             	mov    0xc(%ebp),%eax
  801324:	8a 00                	mov    (%eax),%al
  801326:	38 c2                	cmp    %al,%dl
  801328:	74 e3                	je     80130d <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80132a:	8b 45 08             	mov    0x8(%ebp),%eax
  80132d:	8a 00                	mov    (%eax),%al
  80132f:	0f b6 d0             	movzbl %al,%edx
  801332:	8b 45 0c             	mov    0xc(%ebp),%eax
  801335:	8a 00                	mov    (%eax),%al
  801337:	0f b6 c0             	movzbl %al,%eax
  80133a:	29 c2                	sub    %eax,%edx
  80133c:	89 d0                	mov    %edx,%eax
}
  80133e:	5d                   	pop    %ebp
  80133f:	c3                   	ret    

00801340 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801340:	55                   	push   %ebp
  801341:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801343:	eb 09                	jmp    80134e <strncmp+0xe>
		n--, p++, q++;
  801345:	ff 4d 10             	decl   0x10(%ebp)
  801348:	ff 45 08             	incl   0x8(%ebp)
  80134b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80134e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801352:	74 17                	je     80136b <strncmp+0x2b>
  801354:	8b 45 08             	mov    0x8(%ebp),%eax
  801357:	8a 00                	mov    (%eax),%al
  801359:	84 c0                	test   %al,%al
  80135b:	74 0e                	je     80136b <strncmp+0x2b>
  80135d:	8b 45 08             	mov    0x8(%ebp),%eax
  801360:	8a 10                	mov    (%eax),%dl
  801362:	8b 45 0c             	mov    0xc(%ebp),%eax
  801365:	8a 00                	mov    (%eax),%al
  801367:	38 c2                	cmp    %al,%dl
  801369:	74 da                	je     801345 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80136b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136f:	75 07                	jne    801378 <strncmp+0x38>
		return 0;
  801371:	b8 00 00 00 00       	mov    $0x0,%eax
  801376:	eb 14                	jmp    80138c <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801378:	8b 45 08             	mov    0x8(%ebp),%eax
  80137b:	8a 00                	mov    (%eax),%al
  80137d:	0f b6 d0             	movzbl %al,%edx
  801380:	8b 45 0c             	mov    0xc(%ebp),%eax
  801383:	8a 00                	mov    (%eax),%al
  801385:	0f b6 c0             	movzbl %al,%eax
  801388:	29 c2                	sub    %eax,%edx
  80138a:	89 d0                	mov    %edx,%eax
}
  80138c:	5d                   	pop    %ebp
  80138d:	c3                   	ret    

0080138e <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80138e:	55                   	push   %ebp
  80138f:	89 e5                	mov    %esp,%ebp
  801391:	83 ec 04             	sub    $0x4,%esp
  801394:	8b 45 0c             	mov    0xc(%ebp),%eax
  801397:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80139a:	eb 12                	jmp    8013ae <strchr+0x20>
		if (*s == c)
  80139c:	8b 45 08             	mov    0x8(%ebp),%eax
  80139f:	8a 00                	mov    (%eax),%al
  8013a1:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013a4:	75 05                	jne    8013ab <strchr+0x1d>
			return (char *) s;
  8013a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a9:	eb 11                	jmp    8013bc <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8013ab:	ff 45 08             	incl   0x8(%ebp)
  8013ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b1:	8a 00                	mov    (%eax),%al
  8013b3:	84 c0                	test   %al,%al
  8013b5:	75 e5                	jne    80139c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013b7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013bc:	c9                   	leave  
  8013bd:	c3                   	ret    

008013be <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013be:	55                   	push   %ebp
  8013bf:	89 e5                	mov    %esp,%ebp
  8013c1:	83 ec 04             	sub    $0x4,%esp
  8013c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013ca:	eb 0d                	jmp    8013d9 <strfind+0x1b>
		if (*s == c)
  8013cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013d4:	74 0e                	je     8013e4 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013d6:	ff 45 08             	incl   0x8(%ebp)
  8013d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dc:	8a 00                	mov    (%eax),%al
  8013de:	84 c0                	test   %al,%al
  8013e0:	75 ea                	jne    8013cc <strfind+0xe>
  8013e2:	eb 01                	jmp    8013e5 <strfind+0x27>
		if (*s == c)
			break;
  8013e4:	90                   	nop
	return (char *) s;
  8013e5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013e8:	c9                   	leave  
  8013e9:	c3                   	ret    

008013ea <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013ea:	55                   	push   %ebp
  8013eb:	89 e5                	mov    %esp,%ebp
  8013ed:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8013f6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8013fa:	76 63                	jbe    80145f <memset+0x75>
		uint64 data_block = c;
  8013fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ff:	99                   	cltd   
  801400:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801403:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801406:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801409:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80140c:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801410:	c1 e0 08             	shl    $0x8,%eax
  801413:	09 45 f0             	or     %eax,-0x10(%ebp)
  801416:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801419:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80141c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80141f:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801423:	c1 e0 10             	shl    $0x10,%eax
  801426:	09 45 f0             	or     %eax,-0x10(%ebp)
  801429:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80142c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80142f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801432:	89 c2                	mov    %eax,%edx
  801434:	b8 00 00 00 00       	mov    $0x0,%eax
  801439:	09 45 f0             	or     %eax,-0x10(%ebp)
  80143c:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80143f:	eb 18                	jmp    801459 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801441:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801444:	8d 41 08             	lea    0x8(%ecx),%eax
  801447:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80144a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80144d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801450:	89 01                	mov    %eax,(%ecx)
  801452:	89 51 04             	mov    %edx,0x4(%ecx)
  801455:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801459:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80145d:	77 e2                	ja     801441 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80145f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801463:	74 23                	je     801488 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801465:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801468:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80146b:	eb 0e                	jmp    80147b <memset+0x91>
			*p8++ = (uint8)c;
  80146d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801470:	8d 50 01             	lea    0x1(%eax),%edx
  801473:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801476:	8b 55 0c             	mov    0xc(%ebp),%edx
  801479:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80147b:	8b 45 10             	mov    0x10(%ebp),%eax
  80147e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801481:	89 55 10             	mov    %edx,0x10(%ebp)
  801484:	85 c0                	test   %eax,%eax
  801486:	75 e5                	jne    80146d <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801488:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80148b:	c9                   	leave  
  80148c:	c3                   	ret    

0080148d <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80148d:	55                   	push   %ebp
  80148e:	89 e5                	mov    %esp,%ebp
  801490:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801493:	8b 45 0c             	mov    0xc(%ebp),%eax
  801496:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801499:	8b 45 08             	mov    0x8(%ebp),%eax
  80149c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80149f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014a3:	76 24                	jbe    8014c9 <memcpy+0x3c>
		while(n >= 8){
  8014a5:	eb 1c                	jmp    8014c3 <memcpy+0x36>
			*d64 = *s64;
  8014a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014aa:	8b 50 04             	mov    0x4(%eax),%edx
  8014ad:	8b 00                	mov    (%eax),%eax
  8014af:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014b2:	89 01                	mov    %eax,(%ecx)
  8014b4:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014b7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014bb:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014bf:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014c3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014c7:	77 de                	ja     8014a7 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014c9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014cd:	74 31                	je     801500 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014d5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014db:	eb 16                	jmp    8014f3 <memcpy+0x66>
			*d8++ = *s8++;
  8014dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014e0:	8d 50 01             	lea    0x1(%eax),%edx
  8014e3:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014e9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014ec:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014ef:	8a 12                	mov    (%edx),%dl
  8014f1:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8014f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8014f6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8014fc:	85 c0                	test   %eax,%eax
  8014fe:	75 dd                	jne    8014dd <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801500:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801503:	c9                   	leave  
  801504:	c3                   	ret    

00801505 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801505:	55                   	push   %ebp
  801506:	89 e5                	mov    %esp,%ebp
  801508:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80150b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801517:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80151a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80151d:	73 50                	jae    80156f <memmove+0x6a>
  80151f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801522:	8b 45 10             	mov    0x10(%ebp),%eax
  801525:	01 d0                	add    %edx,%eax
  801527:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80152a:	76 43                	jbe    80156f <memmove+0x6a>
		s += n;
  80152c:	8b 45 10             	mov    0x10(%ebp),%eax
  80152f:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801532:	8b 45 10             	mov    0x10(%ebp),%eax
  801535:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801538:	eb 10                	jmp    80154a <memmove+0x45>
			*--d = *--s;
  80153a:	ff 4d f8             	decl   -0x8(%ebp)
  80153d:	ff 4d fc             	decl   -0x4(%ebp)
  801540:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801543:	8a 10                	mov    (%eax),%dl
  801545:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801548:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80154a:	8b 45 10             	mov    0x10(%ebp),%eax
  80154d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801550:	89 55 10             	mov    %edx,0x10(%ebp)
  801553:	85 c0                	test   %eax,%eax
  801555:	75 e3                	jne    80153a <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801557:	eb 23                	jmp    80157c <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801559:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80155c:	8d 50 01             	lea    0x1(%eax),%edx
  80155f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801562:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801565:	8d 4a 01             	lea    0x1(%edx),%ecx
  801568:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80156b:	8a 12                	mov    (%edx),%dl
  80156d:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80156f:	8b 45 10             	mov    0x10(%ebp),%eax
  801572:	8d 50 ff             	lea    -0x1(%eax),%edx
  801575:	89 55 10             	mov    %edx,0x10(%ebp)
  801578:	85 c0                	test   %eax,%eax
  80157a:	75 dd                	jne    801559 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80157c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80157f:	c9                   	leave  
  801580:	c3                   	ret    

00801581 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801581:	55                   	push   %ebp
  801582:	89 e5                	mov    %esp,%ebp
  801584:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80158d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801590:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801593:	eb 2a                	jmp    8015bf <memcmp+0x3e>
		if (*s1 != *s2)
  801595:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801598:	8a 10                	mov    (%eax),%dl
  80159a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80159d:	8a 00                	mov    (%eax),%al
  80159f:	38 c2                	cmp    %al,%dl
  8015a1:	74 16                	je     8015b9 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8015a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a6:	8a 00                	mov    (%eax),%al
  8015a8:	0f b6 d0             	movzbl %al,%edx
  8015ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ae:	8a 00                	mov    (%eax),%al
  8015b0:	0f b6 c0             	movzbl %al,%eax
  8015b3:	29 c2                	sub    %eax,%edx
  8015b5:	89 d0                	mov    %edx,%eax
  8015b7:	eb 18                	jmp    8015d1 <memcmp+0x50>
		s1++, s2++;
  8015b9:	ff 45 fc             	incl   -0x4(%ebp)
  8015bc:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015c5:	89 55 10             	mov    %edx,0x10(%ebp)
  8015c8:	85 c0                	test   %eax,%eax
  8015ca:	75 c9                	jne    801595 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015cc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015d1:	c9                   	leave  
  8015d2:	c3                   	ret    

008015d3 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015d3:	55                   	push   %ebp
  8015d4:	89 e5                	mov    %esp,%ebp
  8015d6:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015d9:	8b 55 08             	mov    0x8(%ebp),%edx
  8015dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8015df:	01 d0                	add    %edx,%eax
  8015e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015e4:	eb 15                	jmp    8015fb <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e9:	8a 00                	mov    (%eax),%al
  8015eb:	0f b6 d0             	movzbl %al,%edx
  8015ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f1:	0f b6 c0             	movzbl %al,%eax
  8015f4:	39 c2                	cmp    %eax,%edx
  8015f6:	74 0d                	je     801605 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8015f8:	ff 45 08             	incl   0x8(%ebp)
  8015fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fe:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801601:	72 e3                	jb     8015e6 <memfind+0x13>
  801603:	eb 01                	jmp    801606 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801605:	90                   	nop
	return (void *) s;
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
  80160e:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801611:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801618:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80161f:	eb 03                	jmp    801624 <strtol+0x19>
		s++;
  801621:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801624:	8b 45 08             	mov    0x8(%ebp),%eax
  801627:	8a 00                	mov    (%eax),%al
  801629:	3c 20                	cmp    $0x20,%al
  80162b:	74 f4                	je     801621 <strtol+0x16>
  80162d:	8b 45 08             	mov    0x8(%ebp),%eax
  801630:	8a 00                	mov    (%eax),%al
  801632:	3c 09                	cmp    $0x9,%al
  801634:	74 eb                	je     801621 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801636:	8b 45 08             	mov    0x8(%ebp),%eax
  801639:	8a 00                	mov    (%eax),%al
  80163b:	3c 2b                	cmp    $0x2b,%al
  80163d:	75 05                	jne    801644 <strtol+0x39>
		s++;
  80163f:	ff 45 08             	incl   0x8(%ebp)
  801642:	eb 13                	jmp    801657 <strtol+0x4c>
	else if (*s == '-')
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	8a 00                	mov    (%eax),%al
  801649:	3c 2d                	cmp    $0x2d,%al
  80164b:	75 0a                	jne    801657 <strtol+0x4c>
		s++, neg = 1;
  80164d:	ff 45 08             	incl   0x8(%ebp)
  801650:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801657:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80165b:	74 06                	je     801663 <strtol+0x58>
  80165d:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801661:	75 20                	jne    801683 <strtol+0x78>
  801663:	8b 45 08             	mov    0x8(%ebp),%eax
  801666:	8a 00                	mov    (%eax),%al
  801668:	3c 30                	cmp    $0x30,%al
  80166a:	75 17                	jne    801683 <strtol+0x78>
  80166c:	8b 45 08             	mov    0x8(%ebp),%eax
  80166f:	40                   	inc    %eax
  801670:	8a 00                	mov    (%eax),%al
  801672:	3c 78                	cmp    $0x78,%al
  801674:	75 0d                	jne    801683 <strtol+0x78>
		s += 2, base = 16;
  801676:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80167a:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801681:	eb 28                	jmp    8016ab <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801683:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801687:	75 15                	jne    80169e <strtol+0x93>
  801689:	8b 45 08             	mov    0x8(%ebp),%eax
  80168c:	8a 00                	mov    (%eax),%al
  80168e:	3c 30                	cmp    $0x30,%al
  801690:	75 0c                	jne    80169e <strtol+0x93>
		s++, base = 8;
  801692:	ff 45 08             	incl   0x8(%ebp)
  801695:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80169c:	eb 0d                	jmp    8016ab <strtol+0xa0>
	else if (base == 0)
  80169e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a2:	75 07                	jne    8016ab <strtol+0xa0>
		base = 10;
  8016a4:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8016ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ae:	8a 00                	mov    (%eax),%al
  8016b0:	3c 2f                	cmp    $0x2f,%al
  8016b2:	7e 19                	jle    8016cd <strtol+0xc2>
  8016b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b7:	8a 00                	mov    (%eax),%al
  8016b9:	3c 39                	cmp    $0x39,%al
  8016bb:	7f 10                	jg     8016cd <strtol+0xc2>
			dig = *s - '0';
  8016bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c0:	8a 00                	mov    (%eax),%al
  8016c2:	0f be c0             	movsbl %al,%eax
  8016c5:	83 e8 30             	sub    $0x30,%eax
  8016c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016cb:	eb 42                	jmp    80170f <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d0:	8a 00                	mov    (%eax),%al
  8016d2:	3c 60                	cmp    $0x60,%al
  8016d4:	7e 19                	jle    8016ef <strtol+0xe4>
  8016d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d9:	8a 00                	mov    (%eax),%al
  8016db:	3c 7a                	cmp    $0x7a,%al
  8016dd:	7f 10                	jg     8016ef <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e2:	8a 00                	mov    (%eax),%al
  8016e4:	0f be c0             	movsbl %al,%eax
  8016e7:	83 e8 57             	sub    $0x57,%eax
  8016ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016ed:	eb 20                	jmp    80170f <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f2:	8a 00                	mov    (%eax),%al
  8016f4:	3c 40                	cmp    $0x40,%al
  8016f6:	7e 39                	jle    801731 <strtol+0x126>
  8016f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fb:	8a 00                	mov    (%eax),%al
  8016fd:	3c 5a                	cmp    $0x5a,%al
  8016ff:	7f 30                	jg     801731 <strtol+0x126>
			dig = *s - 'A' + 10;
  801701:	8b 45 08             	mov    0x8(%ebp),%eax
  801704:	8a 00                	mov    (%eax),%al
  801706:	0f be c0             	movsbl %al,%eax
  801709:	83 e8 37             	sub    $0x37,%eax
  80170c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80170f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801712:	3b 45 10             	cmp    0x10(%ebp),%eax
  801715:	7d 19                	jge    801730 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801717:	ff 45 08             	incl   0x8(%ebp)
  80171a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80171d:	0f af 45 10          	imul   0x10(%ebp),%eax
  801721:	89 c2                	mov    %eax,%edx
  801723:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801726:	01 d0                	add    %edx,%eax
  801728:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80172b:	e9 7b ff ff ff       	jmp    8016ab <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801730:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801731:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801735:	74 08                	je     80173f <strtol+0x134>
		*endptr = (char *) s;
  801737:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173a:	8b 55 08             	mov    0x8(%ebp),%edx
  80173d:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80173f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801743:	74 07                	je     80174c <strtol+0x141>
  801745:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801748:	f7 d8                	neg    %eax
  80174a:	eb 03                	jmp    80174f <strtol+0x144>
  80174c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80174f:	c9                   	leave  
  801750:	c3                   	ret    

00801751 <ltostr>:

void
ltostr(long value, char *str)
{
  801751:	55                   	push   %ebp
  801752:	89 e5                	mov    %esp,%ebp
  801754:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801757:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80175e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801765:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801769:	79 13                	jns    80177e <ltostr+0x2d>
	{
		neg = 1;
  80176b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801772:	8b 45 0c             	mov    0xc(%ebp),%eax
  801775:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801778:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80177b:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80177e:	8b 45 08             	mov    0x8(%ebp),%eax
  801781:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801786:	99                   	cltd   
  801787:	f7 f9                	idiv   %ecx
  801789:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80178c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80178f:	8d 50 01             	lea    0x1(%eax),%edx
  801792:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801795:	89 c2                	mov    %eax,%edx
  801797:	8b 45 0c             	mov    0xc(%ebp),%eax
  80179a:	01 d0                	add    %edx,%eax
  80179c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80179f:	83 c2 30             	add    $0x30,%edx
  8017a2:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8017a4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8017a7:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8017ac:	f7 e9                	imul   %ecx
  8017ae:	c1 fa 02             	sar    $0x2,%edx
  8017b1:	89 c8                	mov    %ecx,%eax
  8017b3:	c1 f8 1f             	sar    $0x1f,%eax
  8017b6:	29 c2                	sub    %eax,%edx
  8017b8:	89 d0                	mov    %edx,%eax
  8017ba:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017bd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017c1:	75 bb                	jne    80177e <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017c3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017ca:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017cd:	48                   	dec    %eax
  8017ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017d1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017d5:	74 3d                	je     801814 <ltostr+0xc3>
		start = 1 ;
  8017d7:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017de:	eb 34                	jmp    801814 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e6:	01 d0                	add    %edx,%eax
  8017e8:	8a 00                	mov    (%eax),%al
  8017ea:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f3:	01 c2                	add    %eax,%edx
  8017f5:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8017f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017fb:	01 c8                	add    %ecx,%eax
  8017fd:	8a 00                	mov    (%eax),%al
  8017ff:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801801:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801804:	8b 45 0c             	mov    0xc(%ebp),%eax
  801807:	01 c2                	add    %eax,%edx
  801809:	8a 45 eb             	mov    -0x15(%ebp),%al
  80180c:	88 02                	mov    %al,(%edx)
		start++ ;
  80180e:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801811:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801814:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801817:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80181a:	7c c4                	jl     8017e0 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80181c:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80181f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801822:	01 d0                	add    %edx,%eax
  801824:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801827:	90                   	nop
  801828:	c9                   	leave  
  801829:	c3                   	ret    

0080182a <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80182a:	55                   	push   %ebp
  80182b:	89 e5                	mov    %esp,%ebp
  80182d:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801830:	ff 75 08             	pushl  0x8(%ebp)
  801833:	e8 c4 f9 ff ff       	call   8011fc <strlen>
  801838:	83 c4 04             	add    $0x4,%esp
  80183b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80183e:	ff 75 0c             	pushl  0xc(%ebp)
  801841:	e8 b6 f9 ff ff       	call   8011fc <strlen>
  801846:	83 c4 04             	add    $0x4,%esp
  801849:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80184c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801853:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80185a:	eb 17                	jmp    801873 <strcconcat+0x49>
		final[s] = str1[s] ;
  80185c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80185f:	8b 45 10             	mov    0x10(%ebp),%eax
  801862:	01 c2                	add    %eax,%edx
  801864:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801867:	8b 45 08             	mov    0x8(%ebp),%eax
  80186a:	01 c8                	add    %ecx,%eax
  80186c:	8a 00                	mov    (%eax),%al
  80186e:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801870:	ff 45 fc             	incl   -0x4(%ebp)
  801873:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801876:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801879:	7c e1                	jl     80185c <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80187b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801882:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801889:	eb 1f                	jmp    8018aa <strcconcat+0x80>
		final[s++] = str2[i] ;
  80188b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80188e:	8d 50 01             	lea    0x1(%eax),%edx
  801891:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801894:	89 c2                	mov    %eax,%edx
  801896:	8b 45 10             	mov    0x10(%ebp),%eax
  801899:	01 c2                	add    %eax,%edx
  80189b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80189e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a1:	01 c8                	add    %ecx,%eax
  8018a3:	8a 00                	mov    (%eax),%al
  8018a5:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8018a7:	ff 45 f8             	incl   -0x8(%ebp)
  8018aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ad:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018b0:	7c d9                	jl     80188b <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018b2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b8:	01 d0                	add    %edx,%eax
  8018ba:	c6 00 00             	movb   $0x0,(%eax)
}
  8018bd:	90                   	nop
  8018be:	c9                   	leave  
  8018bf:	c3                   	ret    

008018c0 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018c0:	55                   	push   %ebp
  8018c1:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8018c6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8018cf:	8b 00                	mov    (%eax),%eax
  8018d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8018db:	01 d0                	add    %edx,%eax
  8018dd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018e3:	eb 0c                	jmp    8018f1 <strsplit+0x31>
			*string++ = 0;
  8018e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e8:	8d 50 01             	lea    0x1(%eax),%edx
  8018eb:	89 55 08             	mov    %edx,0x8(%ebp)
  8018ee:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f4:	8a 00                	mov    (%eax),%al
  8018f6:	84 c0                	test   %al,%al
  8018f8:	74 18                	je     801912 <strsplit+0x52>
  8018fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fd:	8a 00                	mov    (%eax),%al
  8018ff:	0f be c0             	movsbl %al,%eax
  801902:	50                   	push   %eax
  801903:	ff 75 0c             	pushl  0xc(%ebp)
  801906:	e8 83 fa ff ff       	call   80138e <strchr>
  80190b:	83 c4 08             	add    $0x8,%esp
  80190e:	85 c0                	test   %eax,%eax
  801910:	75 d3                	jne    8018e5 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801912:	8b 45 08             	mov    0x8(%ebp),%eax
  801915:	8a 00                	mov    (%eax),%al
  801917:	84 c0                	test   %al,%al
  801919:	74 5a                	je     801975 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80191b:	8b 45 14             	mov    0x14(%ebp),%eax
  80191e:	8b 00                	mov    (%eax),%eax
  801920:	83 f8 0f             	cmp    $0xf,%eax
  801923:	75 07                	jne    80192c <strsplit+0x6c>
		{
			return 0;
  801925:	b8 00 00 00 00       	mov    $0x0,%eax
  80192a:	eb 66                	jmp    801992 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80192c:	8b 45 14             	mov    0x14(%ebp),%eax
  80192f:	8b 00                	mov    (%eax),%eax
  801931:	8d 48 01             	lea    0x1(%eax),%ecx
  801934:	8b 55 14             	mov    0x14(%ebp),%edx
  801937:	89 0a                	mov    %ecx,(%edx)
  801939:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801940:	8b 45 10             	mov    0x10(%ebp),%eax
  801943:	01 c2                	add    %eax,%edx
  801945:	8b 45 08             	mov    0x8(%ebp),%eax
  801948:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80194a:	eb 03                	jmp    80194f <strsplit+0x8f>
			string++;
  80194c:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80194f:	8b 45 08             	mov    0x8(%ebp),%eax
  801952:	8a 00                	mov    (%eax),%al
  801954:	84 c0                	test   %al,%al
  801956:	74 8b                	je     8018e3 <strsplit+0x23>
  801958:	8b 45 08             	mov    0x8(%ebp),%eax
  80195b:	8a 00                	mov    (%eax),%al
  80195d:	0f be c0             	movsbl %al,%eax
  801960:	50                   	push   %eax
  801961:	ff 75 0c             	pushl  0xc(%ebp)
  801964:	e8 25 fa ff ff       	call   80138e <strchr>
  801969:	83 c4 08             	add    $0x8,%esp
  80196c:	85 c0                	test   %eax,%eax
  80196e:	74 dc                	je     80194c <strsplit+0x8c>
			string++;
	}
  801970:	e9 6e ff ff ff       	jmp    8018e3 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801975:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801976:	8b 45 14             	mov    0x14(%ebp),%eax
  801979:	8b 00                	mov    (%eax),%eax
  80197b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801982:	8b 45 10             	mov    0x10(%ebp),%eax
  801985:	01 d0                	add    %edx,%eax
  801987:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80198d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801992:	c9                   	leave  
  801993:	c3                   	ret    

00801994 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801994:	55                   	push   %ebp
  801995:	89 e5                	mov    %esp,%ebp
  801997:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80199a:	8b 45 08             	mov    0x8(%ebp),%eax
  80199d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8019a0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019a7:	eb 4a                	jmp    8019f3 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8019a9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8019af:	01 c2                	add    %eax,%edx
  8019b1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b7:	01 c8                	add    %ecx,%eax
  8019b9:	8a 00                	mov    (%eax),%al
  8019bb:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c3:	01 d0                	add    %edx,%eax
  8019c5:	8a 00                	mov    (%eax),%al
  8019c7:	3c 40                	cmp    $0x40,%al
  8019c9:	7e 25                	jle    8019f0 <str2lower+0x5c>
  8019cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d1:	01 d0                	add    %edx,%eax
  8019d3:	8a 00                	mov    (%eax),%al
  8019d5:	3c 5a                	cmp    $0x5a,%al
  8019d7:	7f 17                	jg     8019f0 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8019df:	01 d0                	add    %edx,%eax
  8019e1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019e4:	8b 55 08             	mov    0x8(%ebp),%edx
  8019e7:	01 ca                	add    %ecx,%edx
  8019e9:	8a 12                	mov    (%edx),%dl
  8019eb:	83 c2 20             	add    $0x20,%edx
  8019ee:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019f0:	ff 45 fc             	incl   -0x4(%ebp)
  8019f3:	ff 75 0c             	pushl  0xc(%ebp)
  8019f6:	e8 01 f8 ff ff       	call   8011fc <strlen>
  8019fb:	83 c4 04             	add    $0x4,%esp
  8019fe:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a01:	7f a6                	jg     8019a9 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801a03:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a06:	c9                   	leave  
  801a07:	c3                   	ret    

00801a08 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801a08:	55                   	push   %ebp
  801a09:	89 e5                	mov    %esp,%ebp
  801a0b:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801a0e:	a1 08 40 80 00       	mov    0x804008,%eax
  801a13:	85 c0                	test   %eax,%eax
  801a15:	74 2d                	je     801a44 <uheap_init+0x3c>
	{
		buddy_init();
  801a17:	e8 87 06 00 00       	call   8020a3 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a1c:	e8 31 05 00 00       	call   801f52 <sys_get_uheap_strategy>
  801a21:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801a26:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801a2d:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801a30:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801a37:	00 00 80 
		__firstTimeFlag = 0;
  801a3a:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801a41:	00 00 00 
	}
}
  801a44:	90                   	nop
  801a45:	c9                   	leave  
  801a46:	c3                   	ret    

00801a47 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801a47:	55                   	push   %ebp
  801a48:	89 e5                	mov    %esp,%ebp
  801a4a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801a4d:	83 ec 04             	sub    $0x4,%esp
  801a50:	68 48 33 80 00       	push   $0x803348
  801a55:	6a 25                	push   $0x25
  801a57:	68 79 33 80 00       	push   $0x803379
  801a5c:	e8 f4 ed ff ff       	call   800855 <_panic>

00801a61 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801a61:	55                   	push   %ebp
  801a62:	89 e5                	mov    %esp,%ebp
  801a64:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801a67:	83 ec 04             	sub    $0x4,%esp
  801a6a:	68 88 33 80 00       	push   $0x803388
  801a6f:	6a 2f                	push   $0x2f
  801a71:	68 79 33 80 00       	push   $0x803379
  801a76:	e8 da ed ff ff       	call   800855 <_panic>

00801a7b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801a7b:	55                   	push   %ebp
  801a7c:	89 e5                	mov    %esp,%ebp
  801a7e:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a81:	e8 82 ff ff ff       	call   801a08 <uheap_init>
	if (size == 0) return NULL ;
  801a86:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a8a:	75 07                	jne    801a93 <malloc+0x18>
  801a8c:	b8 00 00 00 00       	mov    $0x0,%eax
  801a91:	eb 14                	jmp    801aa7 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801a93:	83 ec 04             	sub    $0x4,%esp
  801a96:	68 bc 33 80 00       	push   $0x8033bc
  801a9b:	6a 43                	push   $0x43
  801a9d:	68 79 33 80 00       	push   $0x803379
  801aa2:	e8 ae ed ff ff       	call   800855 <_panic>
}
  801aa7:	c9                   	leave  
  801aa8:	c3                   	ret    

00801aa9 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801aa9:	55                   	push   %ebp
  801aaa:	89 e5                	mov    %esp,%ebp
  801aac:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801aaf:	83 ec 04             	sub    $0x4,%esp
  801ab2:	68 e4 33 80 00       	push   $0x8033e4
  801ab7:	6a 4e                	push   $0x4e
  801ab9:	68 79 33 80 00       	push   $0x803379
  801abe:	e8 92 ed ff ff       	call   800855 <_panic>

00801ac3 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801ac3:	55                   	push   %ebp
  801ac4:	89 e5                	mov    %esp,%ebp
  801ac6:	83 ec 18             	sub    $0x18,%esp
  801ac9:	8b 45 10             	mov    0x10(%ebp),%eax
  801acc:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801acf:	e8 34 ff ff ff       	call   801a08 <uheap_init>
	if (size == 0) return NULL ;
  801ad4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801ad8:	75 07                	jne    801ae1 <smalloc+0x1e>
  801ada:	b8 00 00 00 00       	mov    $0x0,%eax
  801adf:	eb 14                	jmp    801af5 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801ae1:	83 ec 04             	sub    $0x4,%esp
  801ae4:	68 08 34 80 00       	push   $0x803408
  801ae9:	6a 5f                	push   $0x5f
  801aeb:	68 79 33 80 00       	push   $0x803379
  801af0:	e8 60 ed ff ff       	call   800855 <_panic>
}
  801af5:	c9                   	leave  
  801af6:	c3                   	ret    

00801af7 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801af7:	55                   	push   %ebp
  801af8:	89 e5                	mov    %esp,%ebp
  801afa:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801afd:	e8 06 ff ff ff       	call   801a08 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801b02:	83 ec 04             	sub    $0x4,%esp
  801b05:	68 30 34 80 00       	push   $0x803430
  801b0a:	6a 6f                	push   $0x6f
  801b0c:	68 79 33 80 00       	push   $0x803379
  801b11:	e8 3f ed ff ff       	call   800855 <_panic>

00801b16 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801b16:	55                   	push   %ebp
  801b17:	89 e5                	mov    %esp,%ebp
  801b19:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801b1c:	83 ec 04             	sub    $0x4,%esp
  801b1f:	68 54 34 80 00       	push   $0x803454
  801b24:	6a 7e                	push   $0x7e
  801b26:	68 79 33 80 00       	push   $0x803379
  801b2b:	e8 25 ed ff ff       	call   800855 <_panic>

00801b30 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801b30:	55                   	push   %ebp
  801b31:	89 e5                	mov    %esp,%ebp
  801b33:	57                   	push   %edi
  801b34:	56                   	push   %esi
  801b35:	53                   	push   %ebx
  801b36:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801b39:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b3f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b42:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b45:	8b 7d 18             	mov    0x18(%ebp),%edi
  801b48:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801b4b:	cd 30                	int    $0x30
  801b4d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801b50:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801b53:	83 c4 10             	add    $0x10,%esp
  801b56:	5b                   	pop    %ebx
  801b57:	5e                   	pop    %esi
  801b58:	5f                   	pop    %edi
  801b59:	5d                   	pop    %ebp
  801b5a:	c3                   	ret    

00801b5b <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801b5b:	55                   	push   %ebp
  801b5c:	89 e5                	mov    %esp,%ebp
  801b5e:	83 ec 04             	sub    $0x4,%esp
  801b61:	8b 45 10             	mov    0x10(%ebp),%eax
  801b64:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801b67:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b6a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b71:	6a 00                	push   $0x0
  801b73:	51                   	push   %ecx
  801b74:	52                   	push   %edx
  801b75:	ff 75 0c             	pushl  0xc(%ebp)
  801b78:	50                   	push   %eax
  801b79:	6a 00                	push   $0x0
  801b7b:	e8 b0 ff ff ff       	call   801b30 <syscall>
  801b80:	83 c4 18             	add    $0x18,%esp
}
  801b83:	90                   	nop
  801b84:	c9                   	leave  
  801b85:	c3                   	ret    

00801b86 <sys_cgetc>:

int
sys_cgetc(void)
{
  801b86:	55                   	push   %ebp
  801b87:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801b89:	6a 00                	push   $0x0
  801b8b:	6a 00                	push   $0x0
  801b8d:	6a 00                	push   $0x0
  801b8f:	6a 00                	push   $0x0
  801b91:	6a 00                	push   $0x0
  801b93:	6a 02                	push   $0x2
  801b95:	e8 96 ff ff ff       	call   801b30 <syscall>
  801b9a:	83 c4 18             	add    $0x18,%esp
}
  801b9d:	c9                   	leave  
  801b9e:	c3                   	ret    

00801b9f <sys_lock_cons>:

void sys_lock_cons(void)
{
  801b9f:	55                   	push   %ebp
  801ba0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ba2:	6a 00                	push   $0x0
  801ba4:	6a 00                	push   $0x0
  801ba6:	6a 00                	push   $0x0
  801ba8:	6a 00                	push   $0x0
  801baa:	6a 00                	push   $0x0
  801bac:	6a 03                	push   $0x3
  801bae:	e8 7d ff ff ff       	call   801b30 <syscall>
  801bb3:	83 c4 18             	add    $0x18,%esp
}
  801bb6:	90                   	nop
  801bb7:	c9                   	leave  
  801bb8:	c3                   	ret    

00801bb9 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801bb9:	55                   	push   %ebp
  801bba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801bbc:	6a 00                	push   $0x0
  801bbe:	6a 00                	push   $0x0
  801bc0:	6a 00                	push   $0x0
  801bc2:	6a 00                	push   $0x0
  801bc4:	6a 00                	push   $0x0
  801bc6:	6a 04                	push   $0x4
  801bc8:	e8 63 ff ff ff       	call   801b30 <syscall>
  801bcd:	83 c4 18             	add    $0x18,%esp
}
  801bd0:	90                   	nop
  801bd1:	c9                   	leave  
  801bd2:	c3                   	ret    

00801bd3 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801bd3:	55                   	push   %ebp
  801bd4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801bd6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdc:	6a 00                	push   $0x0
  801bde:	6a 00                	push   $0x0
  801be0:	6a 00                	push   $0x0
  801be2:	52                   	push   %edx
  801be3:	50                   	push   %eax
  801be4:	6a 08                	push   $0x8
  801be6:	e8 45 ff ff ff       	call   801b30 <syscall>
  801beb:	83 c4 18             	add    $0x18,%esp
}
  801bee:	c9                   	leave  
  801bef:	c3                   	ret    

00801bf0 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801bf0:	55                   	push   %ebp
  801bf1:	89 e5                	mov    %esp,%ebp
  801bf3:	56                   	push   %esi
  801bf4:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801bf5:	8b 75 18             	mov    0x18(%ebp),%esi
  801bf8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801bfb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801bfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c01:	8b 45 08             	mov    0x8(%ebp),%eax
  801c04:	56                   	push   %esi
  801c05:	53                   	push   %ebx
  801c06:	51                   	push   %ecx
  801c07:	52                   	push   %edx
  801c08:	50                   	push   %eax
  801c09:	6a 09                	push   $0x9
  801c0b:	e8 20 ff ff ff       	call   801b30 <syscall>
  801c10:	83 c4 18             	add    $0x18,%esp
}
  801c13:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801c16:	5b                   	pop    %ebx
  801c17:	5e                   	pop    %esi
  801c18:	5d                   	pop    %ebp
  801c19:	c3                   	ret    

00801c1a <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801c1a:	55                   	push   %ebp
  801c1b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801c1d:	6a 00                	push   $0x0
  801c1f:	6a 00                	push   $0x0
  801c21:	6a 00                	push   $0x0
  801c23:	6a 00                	push   $0x0
  801c25:	ff 75 08             	pushl  0x8(%ebp)
  801c28:	6a 0a                	push   $0xa
  801c2a:	e8 01 ff ff ff       	call   801b30 <syscall>
  801c2f:	83 c4 18             	add    $0x18,%esp
}
  801c32:	c9                   	leave  
  801c33:	c3                   	ret    

00801c34 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801c34:	55                   	push   %ebp
  801c35:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801c37:	6a 00                	push   $0x0
  801c39:	6a 00                	push   $0x0
  801c3b:	6a 00                	push   $0x0
  801c3d:	ff 75 0c             	pushl  0xc(%ebp)
  801c40:	ff 75 08             	pushl  0x8(%ebp)
  801c43:	6a 0b                	push   $0xb
  801c45:	e8 e6 fe ff ff       	call   801b30 <syscall>
  801c4a:	83 c4 18             	add    $0x18,%esp
}
  801c4d:	c9                   	leave  
  801c4e:	c3                   	ret    

00801c4f <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801c4f:	55                   	push   %ebp
  801c50:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801c52:	6a 00                	push   $0x0
  801c54:	6a 00                	push   $0x0
  801c56:	6a 00                	push   $0x0
  801c58:	6a 00                	push   $0x0
  801c5a:	6a 00                	push   $0x0
  801c5c:	6a 0c                	push   $0xc
  801c5e:	e8 cd fe ff ff       	call   801b30 <syscall>
  801c63:	83 c4 18             	add    $0x18,%esp
}
  801c66:	c9                   	leave  
  801c67:	c3                   	ret    

00801c68 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801c68:	55                   	push   %ebp
  801c69:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801c6b:	6a 00                	push   $0x0
  801c6d:	6a 00                	push   $0x0
  801c6f:	6a 00                	push   $0x0
  801c71:	6a 00                	push   $0x0
  801c73:	6a 00                	push   $0x0
  801c75:	6a 0d                	push   $0xd
  801c77:	e8 b4 fe ff ff       	call   801b30 <syscall>
  801c7c:	83 c4 18             	add    $0x18,%esp
}
  801c7f:	c9                   	leave  
  801c80:	c3                   	ret    

00801c81 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801c81:	55                   	push   %ebp
  801c82:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801c84:	6a 00                	push   $0x0
  801c86:	6a 00                	push   $0x0
  801c88:	6a 00                	push   $0x0
  801c8a:	6a 00                	push   $0x0
  801c8c:	6a 00                	push   $0x0
  801c8e:	6a 0e                	push   $0xe
  801c90:	e8 9b fe ff ff       	call   801b30 <syscall>
  801c95:	83 c4 18             	add    $0x18,%esp
}
  801c98:	c9                   	leave  
  801c99:	c3                   	ret    

00801c9a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801c9a:	55                   	push   %ebp
  801c9b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801c9d:	6a 00                	push   $0x0
  801c9f:	6a 00                	push   $0x0
  801ca1:	6a 00                	push   $0x0
  801ca3:	6a 00                	push   $0x0
  801ca5:	6a 00                	push   $0x0
  801ca7:	6a 0f                	push   $0xf
  801ca9:	e8 82 fe ff ff       	call   801b30 <syscall>
  801cae:	83 c4 18             	add    $0x18,%esp
}
  801cb1:	c9                   	leave  
  801cb2:	c3                   	ret    

00801cb3 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801cb3:	55                   	push   %ebp
  801cb4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801cb6:	6a 00                	push   $0x0
  801cb8:	6a 00                	push   $0x0
  801cba:	6a 00                	push   $0x0
  801cbc:	6a 00                	push   $0x0
  801cbe:	ff 75 08             	pushl  0x8(%ebp)
  801cc1:	6a 10                	push   $0x10
  801cc3:	e8 68 fe ff ff       	call   801b30 <syscall>
  801cc8:	83 c4 18             	add    $0x18,%esp
}
  801ccb:	c9                   	leave  
  801ccc:	c3                   	ret    

00801ccd <sys_scarce_memory>:

void sys_scarce_memory()
{
  801ccd:	55                   	push   %ebp
  801cce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801cd0:	6a 00                	push   $0x0
  801cd2:	6a 00                	push   $0x0
  801cd4:	6a 00                	push   $0x0
  801cd6:	6a 00                	push   $0x0
  801cd8:	6a 00                	push   $0x0
  801cda:	6a 11                	push   $0x11
  801cdc:	e8 4f fe ff ff       	call   801b30 <syscall>
  801ce1:	83 c4 18             	add    $0x18,%esp
}
  801ce4:	90                   	nop
  801ce5:	c9                   	leave  
  801ce6:	c3                   	ret    

00801ce7 <sys_cputc>:

void
sys_cputc(const char c)
{
  801ce7:	55                   	push   %ebp
  801ce8:	89 e5                	mov    %esp,%ebp
  801cea:	83 ec 04             	sub    $0x4,%esp
  801ced:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801cf3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801cf7:	6a 00                	push   $0x0
  801cf9:	6a 00                	push   $0x0
  801cfb:	6a 00                	push   $0x0
  801cfd:	6a 00                	push   $0x0
  801cff:	50                   	push   %eax
  801d00:	6a 01                	push   $0x1
  801d02:	e8 29 fe ff ff       	call   801b30 <syscall>
  801d07:	83 c4 18             	add    $0x18,%esp
}
  801d0a:	90                   	nop
  801d0b:	c9                   	leave  
  801d0c:	c3                   	ret    

00801d0d <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801d0d:	55                   	push   %ebp
  801d0e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801d10:	6a 00                	push   $0x0
  801d12:	6a 00                	push   $0x0
  801d14:	6a 00                	push   $0x0
  801d16:	6a 00                	push   $0x0
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 14                	push   $0x14
  801d1c:	e8 0f fe ff ff       	call   801b30 <syscall>
  801d21:	83 c4 18             	add    $0x18,%esp
}
  801d24:	90                   	nop
  801d25:	c9                   	leave  
  801d26:	c3                   	ret    

00801d27 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801d27:	55                   	push   %ebp
  801d28:	89 e5                	mov    %esp,%ebp
  801d2a:	83 ec 04             	sub    $0x4,%esp
  801d2d:	8b 45 10             	mov    0x10(%ebp),%eax
  801d30:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801d33:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d36:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3d:	6a 00                	push   $0x0
  801d3f:	51                   	push   %ecx
  801d40:	52                   	push   %edx
  801d41:	ff 75 0c             	pushl  0xc(%ebp)
  801d44:	50                   	push   %eax
  801d45:	6a 15                	push   $0x15
  801d47:	e8 e4 fd ff ff       	call   801b30 <syscall>
  801d4c:	83 c4 18             	add    $0x18,%esp
}
  801d4f:	c9                   	leave  
  801d50:	c3                   	ret    

00801d51 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801d51:	55                   	push   %ebp
  801d52:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801d54:	8b 55 10             	mov    0x10(%ebp),%edx
  801d57:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d5a:	6a 00                	push   $0x0
  801d5c:	6a 00                	push   $0x0
  801d5e:	52                   	push   %edx
  801d5f:	50                   	push   %eax
  801d60:	ff 75 08             	pushl  0x8(%ebp)
  801d63:	6a 16                	push   $0x16
  801d65:	e8 c6 fd ff ff       	call   801b30 <syscall>
  801d6a:	83 c4 18             	add    $0x18,%esp
}
  801d6d:	c9                   	leave  
  801d6e:	c3                   	ret    

00801d6f <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801d6f:	55                   	push   %ebp
  801d70:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d72:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d75:	8b 45 08             	mov    0x8(%ebp),%eax
  801d78:	6a 00                	push   $0x0
  801d7a:	6a 00                	push   $0x0
  801d7c:	6a 00                	push   $0x0
  801d7e:	52                   	push   %edx
  801d7f:	50                   	push   %eax
  801d80:	6a 17                	push   $0x17
  801d82:	e8 a9 fd ff ff       	call   801b30 <syscall>
  801d87:	83 c4 18             	add    $0x18,%esp
}
  801d8a:	c9                   	leave  
  801d8b:	c3                   	ret    

00801d8c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801d8c:	55                   	push   %ebp
  801d8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d92:	8b 45 08             	mov    0x8(%ebp),%eax
  801d95:	6a 00                	push   $0x0
  801d97:	6a 00                	push   $0x0
  801d99:	6a 00                	push   $0x0
  801d9b:	52                   	push   %edx
  801d9c:	50                   	push   %eax
  801d9d:	6a 18                	push   $0x18
  801d9f:	e8 8c fd ff ff       	call   801b30 <syscall>
  801da4:	83 c4 18             	add    $0x18,%esp
}
  801da7:	c9                   	leave  
  801da8:	c3                   	ret    

00801da9 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801da9:	55                   	push   %ebp
  801daa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801dac:	8b 45 08             	mov    0x8(%ebp),%eax
  801daf:	6a 00                	push   $0x0
  801db1:	ff 75 14             	pushl  0x14(%ebp)
  801db4:	ff 75 10             	pushl  0x10(%ebp)
  801db7:	ff 75 0c             	pushl  0xc(%ebp)
  801dba:	50                   	push   %eax
  801dbb:	6a 19                	push   $0x19
  801dbd:	e8 6e fd ff ff       	call   801b30 <syscall>
  801dc2:	83 c4 18             	add    $0x18,%esp
}
  801dc5:	c9                   	leave  
  801dc6:	c3                   	ret    

00801dc7 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801dc7:	55                   	push   %ebp
  801dc8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801dca:	8b 45 08             	mov    0x8(%ebp),%eax
  801dcd:	6a 00                	push   $0x0
  801dcf:	6a 00                	push   $0x0
  801dd1:	6a 00                	push   $0x0
  801dd3:	6a 00                	push   $0x0
  801dd5:	50                   	push   %eax
  801dd6:	6a 1a                	push   $0x1a
  801dd8:	e8 53 fd ff ff       	call   801b30 <syscall>
  801ddd:	83 c4 18             	add    $0x18,%esp
}
  801de0:	90                   	nop
  801de1:	c9                   	leave  
  801de2:	c3                   	ret    

00801de3 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801de3:	55                   	push   %ebp
  801de4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801de6:	8b 45 08             	mov    0x8(%ebp),%eax
  801de9:	6a 00                	push   $0x0
  801deb:	6a 00                	push   $0x0
  801ded:	6a 00                	push   $0x0
  801def:	6a 00                	push   $0x0
  801df1:	50                   	push   %eax
  801df2:	6a 1b                	push   $0x1b
  801df4:	e8 37 fd ff ff       	call   801b30 <syscall>
  801df9:	83 c4 18             	add    $0x18,%esp
}
  801dfc:	c9                   	leave  
  801dfd:	c3                   	ret    

00801dfe <sys_getenvid>:

int32 sys_getenvid(void)
{
  801dfe:	55                   	push   %ebp
  801dff:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801e01:	6a 00                	push   $0x0
  801e03:	6a 00                	push   $0x0
  801e05:	6a 00                	push   $0x0
  801e07:	6a 00                	push   $0x0
  801e09:	6a 00                	push   $0x0
  801e0b:	6a 05                	push   $0x5
  801e0d:	e8 1e fd ff ff       	call   801b30 <syscall>
  801e12:	83 c4 18             	add    $0x18,%esp
}
  801e15:	c9                   	leave  
  801e16:	c3                   	ret    

00801e17 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801e17:	55                   	push   %ebp
  801e18:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801e1a:	6a 00                	push   $0x0
  801e1c:	6a 00                	push   $0x0
  801e1e:	6a 00                	push   $0x0
  801e20:	6a 00                	push   $0x0
  801e22:	6a 00                	push   $0x0
  801e24:	6a 06                	push   $0x6
  801e26:	e8 05 fd ff ff       	call   801b30 <syscall>
  801e2b:	83 c4 18             	add    $0x18,%esp
}
  801e2e:	c9                   	leave  
  801e2f:	c3                   	ret    

00801e30 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801e30:	55                   	push   %ebp
  801e31:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801e33:	6a 00                	push   $0x0
  801e35:	6a 00                	push   $0x0
  801e37:	6a 00                	push   $0x0
  801e39:	6a 00                	push   $0x0
  801e3b:	6a 00                	push   $0x0
  801e3d:	6a 07                	push   $0x7
  801e3f:	e8 ec fc ff ff       	call   801b30 <syscall>
  801e44:	83 c4 18             	add    $0x18,%esp
}
  801e47:	c9                   	leave  
  801e48:	c3                   	ret    

00801e49 <sys_exit_env>:


void sys_exit_env(void)
{
  801e49:	55                   	push   %ebp
  801e4a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	6a 1c                	push   $0x1c
  801e58:	e8 d3 fc ff ff       	call   801b30 <syscall>
  801e5d:	83 c4 18             	add    $0x18,%esp
}
  801e60:	90                   	nop
  801e61:	c9                   	leave  
  801e62:	c3                   	ret    

00801e63 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801e63:	55                   	push   %ebp
  801e64:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801e66:	6a 00                	push   $0x0
  801e68:	6a 00                	push   $0x0
  801e6a:	ff 75 10             	pushl  0x10(%ebp)
  801e6d:	ff 75 0c             	pushl  0xc(%ebp)
  801e70:	ff 75 08             	pushl  0x8(%ebp)
  801e73:	6a 13                	push   $0x13
  801e75:	e8 b6 fc ff ff       	call   801b30 <syscall>
  801e7a:	83 c4 18             	add    $0x18,%esp
	return ;
  801e7d:	90                   	nop
}
  801e7e:	c9                   	leave  
  801e7f:	c3                   	ret    

00801e80 <sys_rcr2>:
uint32 sys_rcr2()
{
  801e80:	55                   	push   %ebp
  801e81:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801e83:	6a 00                	push   $0x0
  801e85:	6a 00                	push   $0x0
  801e87:	6a 00                	push   $0x0
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 00                	push   $0x0
  801e8d:	6a 1e                	push   $0x1e
  801e8f:	e8 9c fc ff ff       	call   801b30 <syscall>
  801e94:	83 c4 18             	add    $0x18,%esp
}
  801e97:	c9                   	leave  
  801e98:	c3                   	ret    

00801e99 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801e99:	55                   	push   %ebp
  801e9a:	89 e5                	mov    %esp,%ebp
  801e9c:	83 ec 04             	sub    $0x4,%esp
  801e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801ea5:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801ea9:	6a 00                	push   $0x0
  801eab:	6a 00                	push   $0x0
  801ead:	6a 00                	push   $0x0
  801eaf:	6a 00                	push   $0x0
  801eb1:	50                   	push   %eax
  801eb2:	6a 1f                	push   $0x1f
  801eb4:	e8 77 fc ff ff       	call   801b30 <syscall>
  801eb9:	83 c4 18             	add    $0x18,%esp
	return ;
  801ebc:	90                   	nop
}
  801ebd:	c9                   	leave  
  801ebe:	c3                   	ret    

00801ebf <rsttst>:
void rsttst()
{
  801ebf:	55                   	push   %ebp
  801ec0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ec2:	6a 00                	push   $0x0
  801ec4:	6a 00                	push   $0x0
  801ec6:	6a 00                	push   $0x0
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 21                	push   $0x21
  801ece:	e8 5d fc ff ff       	call   801b30 <syscall>
  801ed3:	83 c4 18             	add    $0x18,%esp
	return ;
  801ed6:	90                   	nop
}
  801ed7:	c9                   	leave  
  801ed8:	c3                   	ret    

00801ed9 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ed9:	55                   	push   %ebp
  801eda:	89 e5                	mov    %esp,%ebp
  801edc:	83 ec 04             	sub    $0x4,%esp
  801edf:	8b 45 14             	mov    0x14(%ebp),%eax
  801ee2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801ee5:	8b 55 18             	mov    0x18(%ebp),%edx
  801ee8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801eec:	52                   	push   %edx
  801eed:	50                   	push   %eax
  801eee:	ff 75 10             	pushl  0x10(%ebp)
  801ef1:	ff 75 0c             	pushl  0xc(%ebp)
  801ef4:	ff 75 08             	pushl  0x8(%ebp)
  801ef7:	6a 20                	push   $0x20
  801ef9:	e8 32 fc ff ff       	call   801b30 <syscall>
  801efe:	83 c4 18             	add    $0x18,%esp
	return ;
  801f01:	90                   	nop
}
  801f02:	c9                   	leave  
  801f03:	c3                   	ret    

00801f04 <chktst>:
void chktst(uint32 n)
{
  801f04:	55                   	push   %ebp
  801f05:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	6a 00                	push   $0x0
  801f0f:	ff 75 08             	pushl  0x8(%ebp)
  801f12:	6a 22                	push   $0x22
  801f14:	e8 17 fc ff ff       	call   801b30 <syscall>
  801f19:	83 c4 18             	add    $0x18,%esp
	return ;
  801f1c:	90                   	nop
}
  801f1d:	c9                   	leave  
  801f1e:	c3                   	ret    

00801f1f <inctst>:

void inctst()
{
  801f1f:	55                   	push   %ebp
  801f20:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	6a 23                	push   $0x23
  801f2e:	e8 fd fb ff ff       	call   801b30 <syscall>
  801f33:	83 c4 18             	add    $0x18,%esp
	return ;
  801f36:	90                   	nop
}
  801f37:	c9                   	leave  
  801f38:	c3                   	ret    

00801f39 <gettst>:
uint32 gettst()
{
  801f39:	55                   	push   %ebp
  801f3a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 24                	push   $0x24
  801f48:	e8 e3 fb ff ff       	call   801b30 <syscall>
  801f4d:	83 c4 18             	add    $0x18,%esp
}
  801f50:	c9                   	leave  
  801f51:	c3                   	ret    

00801f52 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801f52:	55                   	push   %ebp
  801f53:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801f55:	6a 00                	push   $0x0
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 25                	push   $0x25
  801f61:	e8 ca fb ff ff       	call   801b30 <syscall>
  801f66:	83 c4 18             	add    $0x18,%esp
  801f69:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  801f6e:	a1 48 40 80 00       	mov    0x804048,%eax
}
  801f73:	c9                   	leave  
  801f74:	c3                   	ret    

00801f75 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801f75:	55                   	push   %ebp
  801f76:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801f78:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7b:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801f80:	6a 00                	push   $0x0
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 00                	push   $0x0
  801f88:	ff 75 08             	pushl  0x8(%ebp)
  801f8b:	6a 26                	push   $0x26
  801f8d:	e8 9e fb ff ff       	call   801b30 <syscall>
  801f92:	83 c4 18             	add    $0x18,%esp
	return ;
  801f95:	90                   	nop
}
  801f96:	c9                   	leave  
  801f97:	c3                   	ret    

00801f98 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801f98:	55                   	push   %ebp
  801f99:	89 e5                	mov    %esp,%ebp
  801f9b:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801f9c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f9f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801fa2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fa5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa8:	6a 00                	push   $0x0
  801faa:	53                   	push   %ebx
  801fab:	51                   	push   %ecx
  801fac:	52                   	push   %edx
  801fad:	50                   	push   %eax
  801fae:	6a 27                	push   $0x27
  801fb0:	e8 7b fb ff ff       	call   801b30 <syscall>
  801fb5:	83 c4 18             	add    $0x18,%esp
}
  801fb8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fbb:	c9                   	leave  
  801fbc:	c3                   	ret    

00801fbd <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801fbd:	55                   	push   %ebp
  801fbe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801fc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc6:	6a 00                	push   $0x0
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 00                	push   $0x0
  801fcc:	52                   	push   %edx
  801fcd:	50                   	push   %eax
  801fce:	6a 28                	push   $0x28
  801fd0:	e8 5b fb ff ff       	call   801b30 <syscall>
  801fd5:	83 c4 18             	add    $0x18,%esp
}
  801fd8:	c9                   	leave  
  801fd9:	c3                   	ret    

00801fda <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801fda:	55                   	push   %ebp
  801fdb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801fdd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fe0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe6:	6a 00                	push   $0x0
  801fe8:	51                   	push   %ecx
  801fe9:	ff 75 10             	pushl  0x10(%ebp)
  801fec:	52                   	push   %edx
  801fed:	50                   	push   %eax
  801fee:	6a 29                	push   $0x29
  801ff0:	e8 3b fb ff ff       	call   801b30 <syscall>
  801ff5:	83 c4 18             	add    $0x18,%esp
}
  801ff8:	c9                   	leave  
  801ff9:	c3                   	ret    

00801ffa <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ffa:	55                   	push   %ebp
  801ffb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	ff 75 10             	pushl  0x10(%ebp)
  802004:	ff 75 0c             	pushl  0xc(%ebp)
  802007:	ff 75 08             	pushl  0x8(%ebp)
  80200a:	6a 12                	push   $0x12
  80200c:	e8 1f fb ff ff       	call   801b30 <syscall>
  802011:	83 c4 18             	add    $0x18,%esp
	return ;
  802014:	90                   	nop
}
  802015:	c9                   	leave  
  802016:	c3                   	ret    

00802017 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802017:	55                   	push   %ebp
  802018:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80201a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80201d:	8b 45 08             	mov    0x8(%ebp),%eax
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	6a 00                	push   $0x0
  802026:	52                   	push   %edx
  802027:	50                   	push   %eax
  802028:	6a 2a                	push   $0x2a
  80202a:	e8 01 fb ff ff       	call   801b30 <syscall>
  80202f:	83 c4 18             	add    $0x18,%esp
	return;
  802032:	90                   	nop
}
  802033:	c9                   	leave  
  802034:	c3                   	ret    

00802035 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802035:	55                   	push   %ebp
  802036:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	6a 00                	push   $0x0
  80203e:	6a 00                	push   $0x0
  802040:	6a 00                	push   $0x0
  802042:	6a 2b                	push   $0x2b
  802044:	e8 e7 fa ff ff       	call   801b30 <syscall>
  802049:	83 c4 18             	add    $0x18,%esp
}
  80204c:	c9                   	leave  
  80204d:	c3                   	ret    

0080204e <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80204e:	55                   	push   %ebp
  80204f:	89 e5                	mov    %esp,%ebp
  802051:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802054:	83 ec 04             	sub    $0x4,%esp
  802057:	68 78 34 80 00       	push   $0x803478
  80205c:	68 0a 01 00 00       	push   $0x10a
  802061:	68 88 34 80 00       	push   $0x803488
  802066:	e8 ea e7 ff ff       	call   800855 <_panic>

0080206b <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80206b:	55                   	push   %ebp
  80206c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80206e:	6a 00                	push   $0x0
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	ff 75 0c             	pushl  0xc(%ebp)
  802077:	ff 75 08             	pushl  0x8(%ebp)
  80207a:	6a 33                	push   $0x33
  80207c:	e8 af fa ff ff       	call   801b30 <syscall>
  802081:	83 c4 18             	add    $0x18,%esp
	return;
  802084:	90                   	nop
}
  802085:	c9                   	leave  
  802086:	c3                   	ret    

00802087 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802087:	55                   	push   %ebp
  802088:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	ff 75 0c             	pushl  0xc(%ebp)
  802093:	ff 75 08             	pushl  0x8(%ebp)
  802096:	6a 34                	push   $0x34
  802098:	e8 93 fa ff ff       	call   801b30 <syscall>
  80209d:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a0:	90                   	nop
}
  8020a1:	c9                   	leave  
  8020a2:	c3                   	ret    

008020a3 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8020a3:	55                   	push   %ebp
  8020a4:	89 e5                	mov    %esp,%ebp
  8020a6:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8020a9:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8020b0:	eb 36                	jmp    8020e8 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8020b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020b5:	c1 e0 04             	shl    $0x4,%eax
  8020b8:	05 60 40 80 00       	add    $0x804060,%eax
  8020bd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8020c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020c6:	c1 e0 04             	shl    $0x4,%eax
  8020c9:	05 64 40 80 00       	add    $0x804064,%eax
  8020ce:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8020d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8020d7:	c1 e0 04             	shl    $0x4,%eax
  8020da:	05 6c 40 80 00       	add    $0x80406c,%eax
  8020df:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8020e5:	ff 45 fc             	incl   -0x4(%ebp)
  8020e8:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8020ec:	7e c4                	jle    8020b2 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8020ee:	90                   	nop
  8020ef:	c9                   	leave  
  8020f0:	c3                   	ret    

008020f1 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8020f1:	55                   	push   %ebp
  8020f2:	89 e5                	mov    %esp,%ebp
  8020f4:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8020f7:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8020fe:	eb 24                	jmp    802124 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802100:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802103:	c1 e0 04             	shl    $0x4,%eax
  802106:	05 6c 40 80 00       	add    $0x80406c,%eax
  80210b:	8b 00                	mov    (%eax),%eax
  80210d:	83 ec 04             	sub    $0x4,%esp
  802110:	50                   	push   %eax
  802111:	ff 75 f4             	pushl  -0xc(%ebp)
  802114:	68 98 34 80 00       	push   $0x803498
  802119:	e8 05 ea ff ff       	call   800b23 <cprintf>
  80211e:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802121:	ff 45 f4             	incl   -0xc(%ebp)
  802124:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802128:	7e d6                	jle    802100 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80212a:	90                   	nop
  80212b:	c9                   	leave  
  80212c:	c3                   	ret    

0080212d <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80212d:	55                   	push   %ebp
  80212e:	89 e5                	mov    %esp,%ebp
  802130:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802133:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802137:	75 07                	jne    802140 <get_block_size+0x13>
			return 0;
  802139:	b8 00 00 00 00       	mov    $0x0,%eax
  80213e:	eb 1c                	jmp    80215c <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802140:	8b 45 08             	mov    0x8(%ebp),%eax
  802143:	83 e8 0a             	sub    $0xa,%eax
  802146:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802149:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80214c:	8a 00                	mov    (%eax),%al
  80214e:	0f b6 c0             	movzbl %al,%eax
  802151:	ba 01 00 00 00       	mov    $0x1,%edx
  802156:	88 c1                	mov    %al,%cl
  802158:	d3 e2                	shl    %cl,%edx
  80215a:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80215c:	c9                   	leave  
  80215d:	c3                   	ret    

0080215e <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80215e:	55                   	push   %ebp
  80215f:	89 e5                	mov    %esp,%ebp
  802161:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802164:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802168:	75 0a                	jne    802174 <alloc_block+0x16>
			return NULL;
  80216a:	b8 00 00 00 00       	mov    $0x0,%eax
  80216f:	e9 b7 02 00 00       	jmp    80242b <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802174:	8b 45 08             	mov    0x8(%ebp),%eax
  802177:	83 c0 0a             	add    $0xa,%eax
  80217a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  80217d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802184:	eb 03                	jmp    802189 <alloc_block+0x2b>
		{
			target_level++;
  802186:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802189:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80218c:	ba 01 00 00 00       	mov    $0x1,%edx
  802191:	88 c1                	mov    %al,%cl
  802193:	d3 e2                	shl    %cl,%edx
  802195:	89 d0                	mov    %edx,%eax
  802197:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80219a:	72 ea                	jb     802186 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80219c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8021a0:	7e 0a                	jle    8021ac <alloc_block+0x4e>
			return NULL;
  8021a2:	b8 00 00 00 00       	mov    $0x0,%eax
  8021a7:	e9 7f 02 00 00       	jmp    80242b <alloc_block+0x2cd>

		int current_level = target_level;
  8021ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021af:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8021b2:	eb 03                	jmp    8021b7 <alloc_block+0x59>
		{
			current_level++;
  8021b4:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8021b7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8021bb:	7f 11                	jg     8021ce <alloc_block+0x70>
  8021bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021c0:	c1 e0 04             	shl    $0x4,%eax
  8021c3:	05 60 40 80 00       	add    $0x804060,%eax
  8021c8:	8b 00                	mov    (%eax),%eax
  8021ca:	85 c0                	test   %eax,%eax
  8021cc:	74 e6                	je     8021b4 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8021ce:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8021d2:	0f 8e 94 00 00 00    	jle    80226c <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8021d8:	e8 6a f8 ff ff       	call   801a47 <create_buddy_space>
  8021dd:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8021e0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8021e4:	75 0a                	jne    8021f0 <alloc_block+0x92>
				return NULL;
  8021e6:	b8 00 00 00 00       	mov    $0x0,%eax
  8021eb:	e9 3b 02 00 00       	jmp    80242b <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8021f0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021f3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8021f6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021f9:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8021fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021ff:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802203:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802207:	75 14                	jne    80221d <alloc_block+0xbf>
  802209:	83 ec 04             	sub    $0x4,%esp
  80220c:	68 a8 34 80 00       	push   $0x8034a8
  802211:	6a 5b                	push   $0x5b
  802213:	68 cb 34 80 00       	push   $0x8034cb
  802218:	e8 38 e6 ff ff       	call   800855 <_panic>
  80221d:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802223:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802226:	89 50 02             	mov    %edx,0x2(%eax)
  802229:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80222c:	8b 40 02             	mov    0x2(%eax),%eax
  80222f:	85 c0                	test   %eax,%eax
  802231:	74 0d                	je     802240 <alloc_block+0xe2>
  802233:	a1 10 41 80 00       	mov    0x804110,%eax
  802238:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80223b:	89 50 06             	mov    %edx,0x6(%eax)
  80223e:	eb 08                	jmp    802248 <alloc_block+0xea>
  802240:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802243:	a3 14 41 80 00       	mov    %eax,0x804114
  802248:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80224b:	a3 10 41 80 00       	mov    %eax,0x804110
  802250:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802253:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80225a:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80225f:	40                   	inc    %eax
  802260:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802265:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  80226c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80226f:	c1 e0 04             	shl    $0x4,%eax
  802272:	05 60 40 80 00       	add    $0x804060,%eax
  802277:	8b 00                	mov    (%eax),%eax
  802279:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  80227c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802280:	75 14                	jne    802296 <alloc_block+0x138>
  802282:	83 ec 04             	sub    $0x4,%esp
  802285:	68 e3 34 80 00       	push   $0x8034e3
  80228a:	6a 60                	push   $0x60
  80228c:	68 cb 34 80 00       	push   $0x8034cb
  802291:	e8 bf e5 ff ff       	call   800855 <_panic>
  802296:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802299:	8b 40 02             	mov    0x2(%eax),%eax
  80229c:	85 c0                	test   %eax,%eax
  80229e:	74 11                	je     8022b1 <alloc_block+0x153>
  8022a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022a3:	8b 40 02             	mov    0x2(%eax),%eax
  8022a6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8022a9:	8b 52 06             	mov    0x6(%edx),%edx
  8022ac:	89 50 06             	mov    %edx,0x6(%eax)
  8022af:	eb 14                	jmp    8022c5 <alloc_block+0x167>
  8022b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022b4:	8b 40 06             	mov    0x6(%eax),%eax
  8022b7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8022ba:	c1 e2 04             	shl    $0x4,%edx
  8022bd:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8022c3:	89 02                	mov    %eax,(%edx)
  8022c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022c8:	8b 40 06             	mov    0x6(%eax),%eax
  8022cb:	85 c0                	test   %eax,%eax
  8022cd:	74 11                	je     8022e0 <alloc_block+0x182>
  8022cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022d2:	8b 40 06             	mov    0x6(%eax),%eax
  8022d5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8022d8:	8b 52 02             	mov    0x2(%edx),%edx
  8022db:	89 50 02             	mov    %edx,0x2(%eax)
  8022de:	eb 14                	jmp    8022f4 <alloc_block+0x196>
  8022e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022e3:	8b 40 02             	mov    0x2(%eax),%eax
  8022e6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8022e9:	c1 e2 04             	shl    $0x4,%edx
  8022ec:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8022f2:	89 02                	mov    %eax,(%edx)
  8022f4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022f7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8022fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802301:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802308:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80230b:	c1 e0 04             	shl    $0x4,%eax
  80230e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802313:	8b 00                	mov    (%eax),%eax
  802315:	8d 50 ff             	lea    -0x1(%eax),%edx
  802318:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80231b:	c1 e0 04             	shl    $0x4,%eax
  80231e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802323:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802325:	e9 de 00 00 00       	jmp    802408 <alloc_block+0x2aa>
		{
			current_level--;
  80232a:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  80232d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802330:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802333:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802336:	ba 01 00 00 00       	mov    $0x1,%edx
  80233b:	88 c1                	mov    %al,%cl
  80233d:	d3 e2                	shl    %cl,%edx
  80233f:	89 d0                	mov    %edx,%eax
  802341:	89 c2                	mov    %eax,%edx
  802343:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802346:	01 d0                	add    %edx,%eax
  802348:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80234b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80234e:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802351:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802354:	88 c2                	mov    %al,%dl
  802356:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802359:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  80235b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80235e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802362:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802365:	88 c2                	mov    %al,%dl
  802367:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80236a:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  80236c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80236f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802373:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802377:	75 14                	jne    80238d <alloc_block+0x22f>
  802379:	83 ec 04             	sub    $0x4,%esp
  80237c:	68 a8 34 80 00       	push   $0x8034a8
  802381:	6a 70                	push   $0x70
  802383:	68 cb 34 80 00       	push   $0x8034cb
  802388:	e8 c8 e4 ff ff       	call   800855 <_panic>
  80238d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802390:	c1 e0 04             	shl    $0x4,%eax
  802393:	05 60 40 80 00       	add    $0x804060,%eax
  802398:	8b 10                	mov    (%eax),%edx
  80239a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80239d:	89 50 02             	mov    %edx,0x2(%eax)
  8023a0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023a3:	8b 40 02             	mov    0x2(%eax),%eax
  8023a6:	85 c0                	test   %eax,%eax
  8023a8:	74 15                	je     8023bf <alloc_block+0x261>
  8023aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ad:	c1 e0 04             	shl    $0x4,%eax
  8023b0:	05 60 40 80 00       	add    $0x804060,%eax
  8023b5:	8b 00                	mov    (%eax),%eax
  8023b7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8023ba:	89 50 06             	mov    %edx,0x6(%eax)
  8023bd:	eb 11                	jmp    8023d0 <alloc_block+0x272>
  8023bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c2:	c1 e0 04             	shl    $0x4,%eax
  8023c5:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8023cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023ce:	89 02                	mov    %eax,(%edx)
  8023d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d3:	c1 e0 04             	shl    $0x4,%eax
  8023d6:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8023dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023df:	89 02                	mov    %eax,(%edx)
  8023e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023e4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ee:	c1 e0 04             	shl    $0x4,%eax
  8023f1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023f6:	8b 00                	mov    (%eax),%eax
  8023f8:	8d 50 01             	lea    0x1(%eax),%edx
  8023fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023fe:	c1 e0 04             	shl    $0x4,%eax
  802401:	05 6c 40 80 00       	add    $0x80406c,%eax
  802406:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802408:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80240b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80240e:	0f 8f 16 ff ff ff    	jg     80232a <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802414:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802417:	88 c2                	mov    %al,%dl
  802419:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80241c:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  80241e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802421:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802425:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802428:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  80242b:	c9                   	leave  
  80242c:	c3                   	ret    

0080242d <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80242d:	55                   	push   %ebp
  80242e:	89 e5                	mov    %esp,%ebp
  802430:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802433:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802437:	0f 84 6e 03 00 00    	je     8027ab <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80243d:	8b 45 08             	mov    0x8(%ebp),%eax
  802440:	83 e8 0a             	sub    $0xa,%eax
  802443:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802446:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802449:	8a 40 01             	mov    0x1(%eax),%al
  80244c:	84 c0                	test   %al,%al
  80244e:	0f 85 5a 03 00 00    	jne    8027ae <free_block+0x381>
			return;

		int current_level = block->level;
  802454:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802457:	8a 00                	mov    (%eax),%al
  802459:	0f b6 c0             	movzbl %al,%eax
  80245c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  80245f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802462:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802466:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802469:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  80246c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80246f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802472:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802475:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80247a:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  80247d:	e9 34 01 00 00       	jmp    8025b6 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802482:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802485:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802488:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  80248b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80248e:	ba 01 00 00 00       	mov    $0x1,%edx
  802493:	88 c1                	mov    %al,%cl
  802495:	d3 e2                	shl    %cl,%edx
  802497:	89 d0                	mov    %edx,%eax
  802499:	33 45 e0             	xor    -0x20(%ebp),%eax
  80249c:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80249f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8024a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024a5:	01 d0                	add    %edx,%eax
  8024a7:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8024aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024ad:	05 00 10 00 00       	add    $0x1000,%eax
  8024b2:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8024b5:	0f 86 07 01 00 00    	jbe    8025c2 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8024bb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024be:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8024c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024c4:	8a 40 01             	mov    0x1(%eax),%al
  8024c7:	84 c0                	test   %al,%al
  8024c9:	0f 84 f4 00 00 00    	je     8025c3 <free_block+0x196>
  8024cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024d2:	8a 00                	mov    (%eax),%al
  8024d4:	0f b6 c0             	movzbl %al,%eax
  8024d7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8024da:	0f 85 e3 00 00 00    	jne    8025c3 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8024e0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024e4:	75 17                	jne    8024fd <free_block+0xd0>
  8024e6:	83 ec 04             	sub    $0x4,%esp
  8024e9:	68 e3 34 80 00       	push   $0x8034e3
  8024ee:	68 9f 00 00 00       	push   $0x9f
  8024f3:	68 cb 34 80 00       	push   $0x8034cb
  8024f8:	e8 58 e3 ff ff       	call   800855 <_panic>
  8024fd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802500:	8b 40 02             	mov    0x2(%eax),%eax
  802503:	85 c0                	test   %eax,%eax
  802505:	74 11                	je     802518 <free_block+0xeb>
  802507:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250a:	8b 40 02             	mov    0x2(%eax),%eax
  80250d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802510:	8b 52 06             	mov    0x6(%edx),%edx
  802513:	89 50 06             	mov    %edx,0x6(%eax)
  802516:	eb 14                	jmp    80252c <free_block+0xff>
  802518:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80251b:	8b 40 06             	mov    0x6(%eax),%eax
  80251e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802521:	c1 e2 04             	shl    $0x4,%edx
  802524:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80252a:	89 02                	mov    %eax,(%edx)
  80252c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80252f:	8b 40 06             	mov    0x6(%eax),%eax
  802532:	85 c0                	test   %eax,%eax
  802534:	74 11                	je     802547 <free_block+0x11a>
  802536:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802539:	8b 40 06             	mov    0x6(%eax),%eax
  80253c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80253f:	8b 52 02             	mov    0x2(%edx),%edx
  802542:	89 50 02             	mov    %edx,0x2(%eax)
  802545:	eb 14                	jmp    80255b <free_block+0x12e>
  802547:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254a:	8b 40 02             	mov    0x2(%eax),%eax
  80254d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802550:	c1 e2 04             	shl    $0x4,%edx
  802553:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802559:	89 02                	mov    %eax,(%edx)
  80255b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80255e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802565:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802568:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80256f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802572:	c1 e0 04             	shl    $0x4,%eax
  802575:	05 6c 40 80 00       	add    $0x80406c,%eax
  80257a:	8b 00                	mov    (%eax),%eax
  80257c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80257f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802582:	c1 e0 04             	shl    $0x4,%eax
  802585:	05 6c 40 80 00       	add    $0x80406c,%eax
  80258a:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80258c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80258f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802592:	39 c2                	cmp    %eax,%edx
  802594:	73 06                	jae    80259c <free_block+0x16f>
				{
					block = buddy;
  802596:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802599:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80259c:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  80259f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025a2:	88 c2                	mov    %al,%dl
  8025a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a7:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8025a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025ac:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8025b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025b3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8025b6:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8025ba:	0f 8e c2 fe ff ff    	jle    802482 <free_block+0x55>
  8025c0:	eb 01                	jmp    8025c3 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8025c2:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8025c3:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8025c7:	0f 85 44 01 00 00    	jne    802711 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8025cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025d0:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8025d3:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8025d6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8025d9:	80 f4 08             	xor    $0x8,%ah
  8025dc:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8025df:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025e2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025e5:	01 d0                	add    %edx,%eax
  8025e7:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8025ea:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ed:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8025f0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8025f3:	8a 40 01             	mov    0x1(%eax),%al
  8025f6:	84 c0                	test   %al,%al
  8025f8:	0f 84 a9 00 00 00    	je     8026a7 <free_block+0x27a>
  8025fe:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802601:	8a 00                	mov    (%eax),%al
  802603:	3c 0b                	cmp    $0xb,%al
  802605:	0f 85 9c 00 00 00    	jne    8026a7 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  80260b:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80260f:	75 17                	jne    802628 <free_block+0x1fb>
  802611:	83 ec 04             	sub    $0x4,%esp
  802614:	68 e3 34 80 00       	push   $0x8034e3
  802619:	68 bb 00 00 00       	push   $0xbb
  80261e:	68 cb 34 80 00       	push   $0x8034cb
  802623:	e8 2d e2 ff ff       	call   800855 <_panic>
  802628:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80262b:	8b 40 02             	mov    0x2(%eax),%eax
  80262e:	85 c0                	test   %eax,%eax
  802630:	74 11                	je     802643 <free_block+0x216>
  802632:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802635:	8b 40 02             	mov    0x2(%eax),%eax
  802638:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80263b:	8b 52 06             	mov    0x6(%edx),%edx
  80263e:	89 50 06             	mov    %edx,0x6(%eax)
  802641:	eb 0b                	jmp    80264e <free_block+0x221>
  802643:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802646:	8b 40 06             	mov    0x6(%eax),%eax
  802649:	a3 14 41 80 00       	mov    %eax,0x804114
  80264e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802651:	8b 40 06             	mov    0x6(%eax),%eax
  802654:	85 c0                	test   %eax,%eax
  802656:	74 11                	je     802669 <free_block+0x23c>
  802658:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80265b:	8b 40 06             	mov    0x6(%eax),%eax
  80265e:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802661:	8b 52 02             	mov    0x2(%edx),%edx
  802664:	89 50 02             	mov    %edx,0x2(%eax)
  802667:	eb 0b                	jmp    802674 <free_block+0x247>
  802669:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80266c:	8b 40 02             	mov    0x2(%eax),%eax
  80266f:	a3 10 41 80 00       	mov    %eax,0x804110
  802674:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802677:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80267e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802681:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802688:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80268d:	48                   	dec    %eax
  80268e:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802693:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802696:	83 ec 0c             	sub    $0xc,%esp
  802699:	50                   	push   %eax
  80269a:	e8 c2 f3 ff ff       	call   801a61 <delete_buddy_space>
  80269f:	83 c4 10             	add    $0x10,%esp
  8026a2:	e9 08 01 00 00       	jmp    8027af <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8026a7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8026ab:	75 17                	jne    8026c4 <free_block+0x297>
  8026ad:	83 ec 04             	sub    $0x4,%esp
  8026b0:	68 04 35 80 00       	push   $0x803504
  8026b5:	68 c0 00 00 00       	push   $0xc0
  8026ba:	68 cb 34 80 00       	push   $0x8034cb
  8026bf:	e8 91 e1 ff ff       	call   800855 <_panic>
  8026c4:	8b 15 14 41 80 00    	mov    0x804114,%edx
  8026ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026cd:	89 50 06             	mov    %edx,0x6(%eax)
  8026d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026d3:	8b 40 06             	mov    0x6(%eax),%eax
  8026d6:	85 c0                	test   %eax,%eax
  8026d8:	74 0d                	je     8026e7 <free_block+0x2ba>
  8026da:	a1 14 41 80 00       	mov    0x804114,%eax
  8026df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026e2:	89 50 02             	mov    %edx,0x2(%eax)
  8026e5:	eb 08                	jmp    8026ef <free_block+0x2c2>
  8026e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026ea:	a3 10 41 80 00       	mov    %eax,0x804110
  8026ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026f2:	a3 14 41 80 00       	mov    %eax,0x804114
  8026f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026fa:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802701:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802706:	40                   	inc    %eax
  802707:	a3 1c 41 80 00       	mov    %eax,0x80411c
  80270c:	e9 9e 00 00 00       	jmp    8027af <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802711:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802715:	75 17                	jne    80272e <free_block+0x301>
  802717:	83 ec 04             	sub    $0x4,%esp
  80271a:	68 04 35 80 00       	push   $0x803504
  80271f:	68 c5 00 00 00       	push   $0xc5
  802724:	68 cb 34 80 00       	push   $0x8034cb
  802729:	e8 27 e1 ff ff       	call   800855 <_panic>
  80272e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802731:	c1 e0 04             	shl    $0x4,%eax
  802734:	05 64 40 80 00       	add    $0x804064,%eax
  802739:	8b 10                	mov    (%eax),%edx
  80273b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80273e:	89 50 06             	mov    %edx,0x6(%eax)
  802741:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802744:	8b 40 06             	mov    0x6(%eax),%eax
  802747:	85 c0                	test   %eax,%eax
  802749:	74 15                	je     802760 <free_block+0x333>
  80274b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80274e:	c1 e0 04             	shl    $0x4,%eax
  802751:	05 64 40 80 00       	add    $0x804064,%eax
  802756:	8b 00                	mov    (%eax),%eax
  802758:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80275b:	89 50 02             	mov    %edx,0x2(%eax)
  80275e:	eb 11                	jmp    802771 <free_block+0x344>
  802760:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802763:	c1 e0 04             	shl    $0x4,%eax
  802766:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80276c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80276f:	89 02                	mov    %eax,(%edx)
  802771:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802774:	c1 e0 04             	shl    $0x4,%eax
  802777:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80277d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802780:	89 02                	mov    %eax,(%edx)
  802782:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802785:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80278c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80278f:	c1 e0 04             	shl    $0x4,%eax
  802792:	05 6c 40 80 00       	add    $0x80406c,%eax
  802797:	8b 00                	mov    (%eax),%eax
  802799:	8d 50 01             	lea    0x1(%eax),%edx
  80279c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80279f:	c1 e0 04             	shl    $0x4,%eax
  8027a2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027a7:	89 10                	mov    %edx,(%eax)
  8027a9:	eb 04                	jmp    8027af <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8027ab:	90                   	nop
  8027ac:	eb 01                	jmp    8027af <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8027ae:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8027af:	c9                   	leave  
  8027b0:	c3                   	ret    

008027b1 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8027b1:	55                   	push   %ebp
  8027b2:	89 e5                	mov    %esp,%ebp
  8027b4:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8027b7:	83 ec 04             	sub    $0x4,%esp
  8027ba:	68 28 35 80 00       	push   $0x803528
  8027bf:	68 d6 00 00 00       	push   $0xd6
  8027c4:	68 cb 34 80 00       	push   $0x8034cb
  8027c9:	e8 87 e0 ff ff       	call   800855 <_panic>
  8027ce:	66 90                	xchg   %ax,%ax

008027d0 <__udivdi3>:
  8027d0:	55                   	push   %ebp
  8027d1:	57                   	push   %edi
  8027d2:	56                   	push   %esi
  8027d3:	53                   	push   %ebx
  8027d4:	83 ec 1c             	sub    $0x1c,%esp
  8027d7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8027db:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8027df:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8027e3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8027e7:	89 ca                	mov    %ecx,%edx
  8027e9:	89 f8                	mov    %edi,%eax
  8027eb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8027ef:	85 f6                	test   %esi,%esi
  8027f1:	75 2d                	jne    802820 <__udivdi3+0x50>
  8027f3:	39 cf                	cmp    %ecx,%edi
  8027f5:	77 65                	ja     80285c <__udivdi3+0x8c>
  8027f7:	89 fd                	mov    %edi,%ebp
  8027f9:	85 ff                	test   %edi,%edi
  8027fb:	75 0b                	jne    802808 <__udivdi3+0x38>
  8027fd:	b8 01 00 00 00       	mov    $0x1,%eax
  802802:	31 d2                	xor    %edx,%edx
  802804:	f7 f7                	div    %edi
  802806:	89 c5                	mov    %eax,%ebp
  802808:	31 d2                	xor    %edx,%edx
  80280a:	89 c8                	mov    %ecx,%eax
  80280c:	f7 f5                	div    %ebp
  80280e:	89 c1                	mov    %eax,%ecx
  802810:	89 d8                	mov    %ebx,%eax
  802812:	f7 f5                	div    %ebp
  802814:	89 cf                	mov    %ecx,%edi
  802816:	89 fa                	mov    %edi,%edx
  802818:	83 c4 1c             	add    $0x1c,%esp
  80281b:	5b                   	pop    %ebx
  80281c:	5e                   	pop    %esi
  80281d:	5f                   	pop    %edi
  80281e:	5d                   	pop    %ebp
  80281f:	c3                   	ret    
  802820:	39 ce                	cmp    %ecx,%esi
  802822:	77 28                	ja     80284c <__udivdi3+0x7c>
  802824:	0f bd fe             	bsr    %esi,%edi
  802827:	83 f7 1f             	xor    $0x1f,%edi
  80282a:	75 40                	jne    80286c <__udivdi3+0x9c>
  80282c:	39 ce                	cmp    %ecx,%esi
  80282e:	72 0a                	jb     80283a <__udivdi3+0x6a>
  802830:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802834:	0f 87 9e 00 00 00    	ja     8028d8 <__udivdi3+0x108>
  80283a:	b8 01 00 00 00       	mov    $0x1,%eax
  80283f:	89 fa                	mov    %edi,%edx
  802841:	83 c4 1c             	add    $0x1c,%esp
  802844:	5b                   	pop    %ebx
  802845:	5e                   	pop    %esi
  802846:	5f                   	pop    %edi
  802847:	5d                   	pop    %ebp
  802848:	c3                   	ret    
  802849:	8d 76 00             	lea    0x0(%esi),%esi
  80284c:	31 ff                	xor    %edi,%edi
  80284e:	31 c0                	xor    %eax,%eax
  802850:	89 fa                	mov    %edi,%edx
  802852:	83 c4 1c             	add    $0x1c,%esp
  802855:	5b                   	pop    %ebx
  802856:	5e                   	pop    %esi
  802857:	5f                   	pop    %edi
  802858:	5d                   	pop    %ebp
  802859:	c3                   	ret    
  80285a:	66 90                	xchg   %ax,%ax
  80285c:	89 d8                	mov    %ebx,%eax
  80285e:	f7 f7                	div    %edi
  802860:	31 ff                	xor    %edi,%edi
  802862:	89 fa                	mov    %edi,%edx
  802864:	83 c4 1c             	add    $0x1c,%esp
  802867:	5b                   	pop    %ebx
  802868:	5e                   	pop    %esi
  802869:	5f                   	pop    %edi
  80286a:	5d                   	pop    %ebp
  80286b:	c3                   	ret    
  80286c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802871:	89 eb                	mov    %ebp,%ebx
  802873:	29 fb                	sub    %edi,%ebx
  802875:	89 f9                	mov    %edi,%ecx
  802877:	d3 e6                	shl    %cl,%esi
  802879:	89 c5                	mov    %eax,%ebp
  80287b:	88 d9                	mov    %bl,%cl
  80287d:	d3 ed                	shr    %cl,%ebp
  80287f:	89 e9                	mov    %ebp,%ecx
  802881:	09 f1                	or     %esi,%ecx
  802883:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802887:	89 f9                	mov    %edi,%ecx
  802889:	d3 e0                	shl    %cl,%eax
  80288b:	89 c5                	mov    %eax,%ebp
  80288d:	89 d6                	mov    %edx,%esi
  80288f:	88 d9                	mov    %bl,%cl
  802891:	d3 ee                	shr    %cl,%esi
  802893:	89 f9                	mov    %edi,%ecx
  802895:	d3 e2                	shl    %cl,%edx
  802897:	8b 44 24 08          	mov    0x8(%esp),%eax
  80289b:	88 d9                	mov    %bl,%cl
  80289d:	d3 e8                	shr    %cl,%eax
  80289f:	09 c2                	or     %eax,%edx
  8028a1:	89 d0                	mov    %edx,%eax
  8028a3:	89 f2                	mov    %esi,%edx
  8028a5:	f7 74 24 0c          	divl   0xc(%esp)
  8028a9:	89 d6                	mov    %edx,%esi
  8028ab:	89 c3                	mov    %eax,%ebx
  8028ad:	f7 e5                	mul    %ebp
  8028af:	39 d6                	cmp    %edx,%esi
  8028b1:	72 19                	jb     8028cc <__udivdi3+0xfc>
  8028b3:	74 0b                	je     8028c0 <__udivdi3+0xf0>
  8028b5:	89 d8                	mov    %ebx,%eax
  8028b7:	31 ff                	xor    %edi,%edi
  8028b9:	e9 58 ff ff ff       	jmp    802816 <__udivdi3+0x46>
  8028be:	66 90                	xchg   %ax,%ax
  8028c0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8028c4:	89 f9                	mov    %edi,%ecx
  8028c6:	d3 e2                	shl    %cl,%edx
  8028c8:	39 c2                	cmp    %eax,%edx
  8028ca:	73 e9                	jae    8028b5 <__udivdi3+0xe5>
  8028cc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8028cf:	31 ff                	xor    %edi,%edi
  8028d1:	e9 40 ff ff ff       	jmp    802816 <__udivdi3+0x46>
  8028d6:	66 90                	xchg   %ax,%ax
  8028d8:	31 c0                	xor    %eax,%eax
  8028da:	e9 37 ff ff ff       	jmp    802816 <__udivdi3+0x46>
  8028df:	90                   	nop

008028e0 <__umoddi3>:
  8028e0:	55                   	push   %ebp
  8028e1:	57                   	push   %edi
  8028e2:	56                   	push   %esi
  8028e3:	53                   	push   %ebx
  8028e4:	83 ec 1c             	sub    $0x1c,%esp
  8028e7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8028eb:	8b 74 24 34          	mov    0x34(%esp),%esi
  8028ef:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8028f3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8028f7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8028fb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8028ff:	89 f3                	mov    %esi,%ebx
  802901:	89 fa                	mov    %edi,%edx
  802903:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802907:	89 34 24             	mov    %esi,(%esp)
  80290a:	85 c0                	test   %eax,%eax
  80290c:	75 1a                	jne    802928 <__umoddi3+0x48>
  80290e:	39 f7                	cmp    %esi,%edi
  802910:	0f 86 a2 00 00 00    	jbe    8029b8 <__umoddi3+0xd8>
  802916:	89 c8                	mov    %ecx,%eax
  802918:	89 f2                	mov    %esi,%edx
  80291a:	f7 f7                	div    %edi
  80291c:	89 d0                	mov    %edx,%eax
  80291e:	31 d2                	xor    %edx,%edx
  802920:	83 c4 1c             	add    $0x1c,%esp
  802923:	5b                   	pop    %ebx
  802924:	5e                   	pop    %esi
  802925:	5f                   	pop    %edi
  802926:	5d                   	pop    %ebp
  802927:	c3                   	ret    
  802928:	39 f0                	cmp    %esi,%eax
  80292a:	0f 87 ac 00 00 00    	ja     8029dc <__umoddi3+0xfc>
  802930:	0f bd e8             	bsr    %eax,%ebp
  802933:	83 f5 1f             	xor    $0x1f,%ebp
  802936:	0f 84 ac 00 00 00    	je     8029e8 <__umoddi3+0x108>
  80293c:	bf 20 00 00 00       	mov    $0x20,%edi
  802941:	29 ef                	sub    %ebp,%edi
  802943:	89 fe                	mov    %edi,%esi
  802945:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802949:	89 e9                	mov    %ebp,%ecx
  80294b:	d3 e0                	shl    %cl,%eax
  80294d:	89 d7                	mov    %edx,%edi
  80294f:	89 f1                	mov    %esi,%ecx
  802951:	d3 ef                	shr    %cl,%edi
  802953:	09 c7                	or     %eax,%edi
  802955:	89 e9                	mov    %ebp,%ecx
  802957:	d3 e2                	shl    %cl,%edx
  802959:	89 14 24             	mov    %edx,(%esp)
  80295c:	89 d8                	mov    %ebx,%eax
  80295e:	d3 e0                	shl    %cl,%eax
  802960:	89 c2                	mov    %eax,%edx
  802962:	8b 44 24 08          	mov    0x8(%esp),%eax
  802966:	d3 e0                	shl    %cl,%eax
  802968:	89 44 24 04          	mov    %eax,0x4(%esp)
  80296c:	8b 44 24 08          	mov    0x8(%esp),%eax
  802970:	89 f1                	mov    %esi,%ecx
  802972:	d3 e8                	shr    %cl,%eax
  802974:	09 d0                	or     %edx,%eax
  802976:	d3 eb                	shr    %cl,%ebx
  802978:	89 da                	mov    %ebx,%edx
  80297a:	f7 f7                	div    %edi
  80297c:	89 d3                	mov    %edx,%ebx
  80297e:	f7 24 24             	mull   (%esp)
  802981:	89 c6                	mov    %eax,%esi
  802983:	89 d1                	mov    %edx,%ecx
  802985:	39 d3                	cmp    %edx,%ebx
  802987:	0f 82 87 00 00 00    	jb     802a14 <__umoddi3+0x134>
  80298d:	0f 84 91 00 00 00    	je     802a24 <__umoddi3+0x144>
  802993:	8b 54 24 04          	mov    0x4(%esp),%edx
  802997:	29 f2                	sub    %esi,%edx
  802999:	19 cb                	sbb    %ecx,%ebx
  80299b:	89 d8                	mov    %ebx,%eax
  80299d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8029a1:	d3 e0                	shl    %cl,%eax
  8029a3:	89 e9                	mov    %ebp,%ecx
  8029a5:	d3 ea                	shr    %cl,%edx
  8029a7:	09 d0                	or     %edx,%eax
  8029a9:	89 e9                	mov    %ebp,%ecx
  8029ab:	d3 eb                	shr    %cl,%ebx
  8029ad:	89 da                	mov    %ebx,%edx
  8029af:	83 c4 1c             	add    $0x1c,%esp
  8029b2:	5b                   	pop    %ebx
  8029b3:	5e                   	pop    %esi
  8029b4:	5f                   	pop    %edi
  8029b5:	5d                   	pop    %ebp
  8029b6:	c3                   	ret    
  8029b7:	90                   	nop
  8029b8:	89 fd                	mov    %edi,%ebp
  8029ba:	85 ff                	test   %edi,%edi
  8029bc:	75 0b                	jne    8029c9 <__umoddi3+0xe9>
  8029be:	b8 01 00 00 00       	mov    $0x1,%eax
  8029c3:	31 d2                	xor    %edx,%edx
  8029c5:	f7 f7                	div    %edi
  8029c7:	89 c5                	mov    %eax,%ebp
  8029c9:	89 f0                	mov    %esi,%eax
  8029cb:	31 d2                	xor    %edx,%edx
  8029cd:	f7 f5                	div    %ebp
  8029cf:	89 c8                	mov    %ecx,%eax
  8029d1:	f7 f5                	div    %ebp
  8029d3:	89 d0                	mov    %edx,%eax
  8029d5:	e9 44 ff ff ff       	jmp    80291e <__umoddi3+0x3e>
  8029da:	66 90                	xchg   %ax,%ax
  8029dc:	89 c8                	mov    %ecx,%eax
  8029de:	89 f2                	mov    %esi,%edx
  8029e0:	83 c4 1c             	add    $0x1c,%esp
  8029e3:	5b                   	pop    %ebx
  8029e4:	5e                   	pop    %esi
  8029e5:	5f                   	pop    %edi
  8029e6:	5d                   	pop    %ebp
  8029e7:	c3                   	ret    
  8029e8:	3b 04 24             	cmp    (%esp),%eax
  8029eb:	72 06                	jb     8029f3 <__umoddi3+0x113>
  8029ed:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8029f1:	77 0f                	ja     802a02 <__umoddi3+0x122>
  8029f3:	89 f2                	mov    %esi,%edx
  8029f5:	29 f9                	sub    %edi,%ecx
  8029f7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8029fb:	89 14 24             	mov    %edx,(%esp)
  8029fe:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802a02:	8b 44 24 04          	mov    0x4(%esp),%eax
  802a06:	8b 14 24             	mov    (%esp),%edx
  802a09:	83 c4 1c             	add    $0x1c,%esp
  802a0c:	5b                   	pop    %ebx
  802a0d:	5e                   	pop    %esi
  802a0e:	5f                   	pop    %edi
  802a0f:	5d                   	pop    %ebp
  802a10:	c3                   	ret    
  802a11:	8d 76 00             	lea    0x0(%esi),%esi
  802a14:	2b 04 24             	sub    (%esp),%eax
  802a17:	19 fa                	sbb    %edi,%edx
  802a19:	89 d1                	mov    %edx,%ecx
  802a1b:	89 c6                	mov    %eax,%esi
  802a1d:	e9 71 ff ff ff       	jmp    802993 <__umoddi3+0xb3>
  802a22:	66 90                	xchg   %ax,%ax
  802a24:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802a28:	72 ea                	jb     802a14 <__umoddi3+0x134>
  802a2a:	89 d9                	mov    %ebx,%ecx
  802a2c:	e9 62 ff ff ff       	jmp    802993 <__umoddi3+0xb3>
