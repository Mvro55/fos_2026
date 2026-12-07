
obj/user/ef_mergesort_leakage:     file format elf32-i386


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
  800031:	e8 4e 07 00 00       	call   800784 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void Merge(int* A, int p, int q, int r);

uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 28 01 00 00    	sub    $0x128,%esp
	char Line[255] ;
	char Chose ;
	int numOfRep = 0;
  800041:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	do
	{
		numOfRep++ ;
  800048:	ff 45 f0             	incl   -0x10(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  80004b:	e8 5b 23 00 00       	call   8023ab <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 40 32 80 00       	push   $0x803240
  800058:	e8 71 0c 00 00       	call   800cce <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 42 32 80 00       	push   $0x803242
  800068:	e8 61 0c 00 00       	call   800cce <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 58 32 80 00       	push   $0x803258
  800078:	e8 51 0c 00 00       	call   800cce <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 42 32 80 00       	push   $0x803242
  800088:	e8 41 0c 00 00       	call   800cce <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 40 32 80 00       	push   $0x803240
  800098:	e8 31 0c 00 00       	call   800cce <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		cprintf("Enter the number of elements: ");
  8000a0:	83 ec 0c             	sub    $0xc,%esp
  8000a3:	68 70 32 80 00       	push   $0x803270
  8000a8:	e8 21 0c 00 00       	call   800cce <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp

		int NumOfElements ;

		if (numOfRep == 1)
  8000b0:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000b4:	75 09                	jne    8000bf <_main+0x87>
			NumOfElements = 32;
  8000b6:	c7 45 ec 20 00 00 00 	movl   $0x20,-0x14(%ebp)
  8000bd:	eb 0d                	jmp    8000cc <_main+0x94>
		else if (numOfRep == 2)
  8000bf:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8000c3:	75 07                	jne    8000cc <_main+0x94>
			NumOfElements = 32;
  8000c5:	c7 45 ec 20 00 00 00 	movl   $0x20,-0x14(%ebp)

		cprintf("%d\n", NumOfElements) ;
  8000cc:	83 ec 08             	sub    $0x8,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	68 8f 32 80 00       	push   $0x80328f
  8000d7:	e8 f2 0b 00 00       	call   800cce <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000e2:	c1 e0 02             	shl    $0x2,%eax
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	50                   	push   %eax
  8000e9:	e8 69 1c 00 00       	call   801d57 <malloc>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	68 94 32 80 00       	push   $0x803294
  8000fc:	e8 cd 0b 00 00       	call   800cce <cprintf>
  800101:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  800104:	83 ec 0c             	sub    $0xc,%esp
  800107:	68 b6 32 80 00       	push   $0x8032b6
  80010c:	e8 bd 0b 00 00       	call   800cce <cprintf>
  800111:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	68 c4 32 80 00       	push   $0x8032c4
  80011c:	e8 ad 0b 00 00       	call   800cce <cprintf>
  800121:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800124:	83 ec 0c             	sub    $0xc,%esp
  800127:	68 d3 32 80 00       	push   $0x8032d3
  80012c:	e8 9d 0b 00 00       	call   800cce <cprintf>
  800131:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800134:	83 ec 0c             	sub    $0xc,%esp
  800137:	68 e3 32 80 00       	push   $0x8032e3
  80013c:	e8 8d 0b 00 00       	call   800cce <cprintf>
  800141:	83 c4 10             	add    $0x10,%esp
			if (numOfRep == 1)
  800144:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  800148:	75 06                	jne    800150 <_main+0x118>
				Chose = 'a' ;
  80014a:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  80014e:	eb 0a                	jmp    80015a <_main+0x122>
			else if (numOfRep == 2)
  800150:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  800154:	75 04                	jne    80015a <_main+0x122>
				Chose = 'c' ;
  800156:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  80015a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80015e:	83 ec 0c             	sub    $0xc,%esp
  800161:	50                   	push   %eax
  800162:	e8 db 05 00 00       	call   800742 <cputchar>
  800167:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80016a:	83 ec 0c             	sub    $0xc,%esp
  80016d:	6a 0a                	push   $0xa
  80016f:	e8 ce 05 00 00       	call   800742 <cputchar>
  800174:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800177:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80017b:	74 0c                	je     800189 <_main+0x151>
  80017d:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800181:	74 06                	je     800189 <_main+0x151>
  800183:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800187:	75 ab                	jne    800134 <_main+0xfc>

		//2012: lock the interrupt
		sys_unlock_cons();
  800189:	e8 37 22 00 00       	call   8023c5 <sys_unlock_cons>

		int  i ;
		switch (Chose)
  80018e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800192:	83 f8 62             	cmp    $0x62,%eax
  800195:	74 1d                	je     8001b4 <_main+0x17c>
  800197:	83 f8 63             	cmp    $0x63,%eax
  80019a:	74 2b                	je     8001c7 <_main+0x18f>
  80019c:	83 f8 61             	cmp    $0x61,%eax
  80019f:	75 39                	jne    8001da <_main+0x1a2>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  8001a1:	83 ec 08             	sub    $0x8,%esp
  8001a4:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a7:	ff 75 e8             	pushl  -0x18(%ebp)
  8001aa:	e8 f9 01 00 00       	call   8003a8 <InitializeAscending>
  8001af:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b2:	eb 37                	jmp    8001eb <_main+0x1b3>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  8001b4:	83 ec 08             	sub    $0x8,%esp
  8001b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8001ba:	ff 75 e8             	pushl  -0x18(%ebp)
  8001bd:	e8 17 02 00 00       	call   8003d9 <InitializeIdentical>
  8001c2:	83 c4 10             	add    $0x10,%esp
			break ;
  8001c5:	eb 24                	jmp    8001eb <_main+0x1b3>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cd:	ff 75 e8             	pushl  -0x18(%ebp)
  8001d0:	e8 39 02 00 00       	call   80040e <InitializeSemiRandom>
  8001d5:	83 c4 10             	add    $0x10,%esp
			break ;
  8001d8:	eb 11                	jmp    8001eb <_main+0x1b3>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001da:	83 ec 08             	sub    $0x8,%esp
  8001dd:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e0:	ff 75 e8             	pushl  -0x18(%ebp)
  8001e3:	e8 26 02 00 00       	call   80040e <InitializeSemiRandom>
  8001e8:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001eb:	83 ec 04             	sub    $0x4,%esp
  8001ee:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f1:	6a 01                	push   $0x1
  8001f3:	ff 75 e8             	pushl  -0x18(%ebp)
  8001f6:	e8 f2 02 00 00       	call   8004ed <MSort>
  8001fb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001fe:	e8 a8 21 00 00       	call   8023ab <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  800203:	83 ec 0c             	sub    $0xc,%esp
  800206:	68 ec 32 80 00       	push   $0x8032ec
  80020b:	e8 be 0a 00 00       	call   800cce <cprintf>
  800210:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  800213:	e8 ad 21 00 00       	call   8023c5 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  800218:	83 ec 08             	sub    $0x8,%esp
  80021b:	ff 75 ec             	pushl  -0x14(%ebp)
  80021e:	ff 75 e8             	pushl  -0x18(%ebp)
  800221:	e8 d8 00 00 00       	call   8002fe <CheckSorted>
  800226:	83 c4 10             	add    $0x10,%esp
  800229:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  80022c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800230:	75 14                	jne    800246 <_main+0x20e>
  800232:	83 ec 04             	sub    $0x4,%esp
  800235:	68 20 33 80 00       	push   $0x803320
  80023a:	6a 58                	push   $0x58
  80023c:	68 42 33 80 00       	push   $0x803342
  800241:	e8 ba 07 00 00       	call   800a00 <_panic>
		else
		{
			sys_lock_cons();
  800246:	e8 60 21 00 00       	call   8023ab <sys_lock_cons>
			cprintf("===============================================\n") ;
  80024b:	83 ec 0c             	sub    $0xc,%esp
  80024e:	68 60 33 80 00       	push   $0x803360
  800253:	e8 76 0a 00 00       	call   800cce <cprintf>
  800258:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80025b:	83 ec 0c             	sub    $0xc,%esp
  80025e:	68 94 33 80 00       	push   $0x803394
  800263:	e8 66 0a 00 00       	call   800cce <cprintf>
  800268:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80026b:	83 ec 0c             	sub    $0xc,%esp
  80026e:	68 c8 33 80 00       	push   $0x8033c8
  800273:	e8 56 0a 00 00       	call   800cce <cprintf>
  800278:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80027b:	e8 45 21 00 00       	call   8023c5 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800280:	e8 26 21 00 00       	call   8023ab <sys_lock_cons>
		Chose = 0 ;
  800285:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800289:	eb 50                	jmp    8002db <_main+0x2a3>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80028b:	83 ec 0c             	sub    $0xc,%esp
  80028e:	68 fa 33 80 00       	push   $0x8033fa
  800293:	e8 36 0a 00 00       	call   800cce <cprintf>
  800298:	83 c4 10             	add    $0x10,%esp
			if (numOfRep == 1)
  80029b:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  80029f:	75 06                	jne    8002a7 <_main+0x26f>
				Chose = 'y' ;
  8002a1:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
  8002a5:	eb 0a                	jmp    8002b1 <_main+0x279>
			else if (numOfRep == 2)
  8002a7:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8002ab:	75 04                	jne    8002b1 <_main+0x279>
				Chose = 'n' ;
  8002ad:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
			cputchar(Chose);
  8002b1:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8002b5:	83 ec 0c             	sub    $0xc,%esp
  8002b8:	50                   	push   %eax
  8002b9:	e8 84 04 00 00       	call   800742 <cputchar>
  8002be:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8002c1:	83 ec 0c             	sub    $0xc,%esp
  8002c4:	6a 0a                	push   $0xa
  8002c6:	e8 77 04 00 00       	call   800742 <cputchar>
  8002cb:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8002ce:	83 ec 0c             	sub    $0xc,%esp
  8002d1:	6a 0a                	push   $0xa
  8002d3:	e8 6a 04 00 00       	call   800742 <cputchar>
  8002d8:	83 c4 10             	add    $0x10,%esp

		//free(Elements) ;

		sys_lock_cons();
		Chose = 0 ;
		while (Chose != 'y' && Chose != 'n')
  8002db:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002df:	74 06                	je     8002e7 <_main+0x2af>
  8002e1:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002e5:	75 a4                	jne    80028b <_main+0x253>
				Chose = 'n' ;
			cputchar(Chose);
			cputchar('\n');
			cputchar('\n');
		}
		sys_unlock_cons();
  8002e7:	e8 d9 20 00 00       	call   8023c5 <sys_unlock_cons>

	} while (Chose == 'y');
  8002ec:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002f0:	0f 84 52 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002f6:	e8 30 24 00 00       	call   80272b <inctst>

}
  8002fb:	90                   	nop
  8002fc:	c9                   	leave  
  8002fd:	c3                   	ret    

008002fe <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002fe:	55                   	push   %ebp
  8002ff:	89 e5                	mov    %esp,%ebp
  800301:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  800304:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80030b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800312:	eb 33                	jmp    800347 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  800314:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800317:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80031e:	8b 45 08             	mov    0x8(%ebp),%eax
  800321:	01 d0                	add    %edx,%eax
  800323:	8b 10                	mov    (%eax),%edx
  800325:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800328:	40                   	inc    %eax
  800329:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800330:	8b 45 08             	mov    0x8(%ebp),%eax
  800333:	01 c8                	add    %ecx,%eax
  800335:	8b 00                	mov    (%eax),%eax
  800337:	39 c2                	cmp    %eax,%edx
  800339:	7e 09                	jle    800344 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  80033b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800342:	eb 0c                	jmp    800350 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800344:	ff 45 f8             	incl   -0x8(%ebp)
  800347:	8b 45 0c             	mov    0xc(%ebp),%eax
  80034a:	48                   	dec    %eax
  80034b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80034e:	7f c4                	jg     800314 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800350:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800353:	c9                   	leave  
  800354:	c3                   	ret    

00800355 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800355:	55                   	push   %ebp
  800356:	89 e5                	mov    %esp,%ebp
  800358:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  80035b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80035e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800365:	8b 45 08             	mov    0x8(%ebp),%eax
  800368:	01 d0                	add    %edx,%eax
  80036a:	8b 00                	mov    (%eax),%eax
  80036c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80036f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800372:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800379:	8b 45 08             	mov    0x8(%ebp),%eax
  80037c:	01 c2                	add    %eax,%edx
  80037e:	8b 45 10             	mov    0x10(%ebp),%eax
  800381:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800388:	8b 45 08             	mov    0x8(%ebp),%eax
  80038b:	01 c8                	add    %ecx,%eax
  80038d:	8b 00                	mov    (%eax),%eax
  80038f:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800391:	8b 45 10             	mov    0x10(%ebp),%eax
  800394:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80039b:	8b 45 08             	mov    0x8(%ebp),%eax
  80039e:	01 c2                	add    %eax,%edx
  8003a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003a3:	89 02                	mov    %eax,(%edx)
}
  8003a5:	90                   	nop
  8003a6:	c9                   	leave  
  8003a7:	c3                   	ret    

008003a8 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  8003a8:	55                   	push   %ebp
  8003a9:	89 e5                	mov    %esp,%ebp
  8003ab:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003b5:	eb 17                	jmp    8003ce <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  8003b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c4:	01 c2                	add    %eax,%edx
  8003c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003c9:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003cb:	ff 45 fc             	incl   -0x4(%ebp)
  8003ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003d1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003d4:	7c e1                	jl     8003b7 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8003d6:	90                   	nop
  8003d7:	c9                   	leave  
  8003d8:	c3                   	ret    

008003d9 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  8003d9:	55                   	push   %ebp
  8003da:	89 e5                	mov    %esp,%ebp
  8003dc:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003e6:	eb 1b                	jmp    800403 <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f5:	01 c2                	add    %eax,%edx
  8003f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fa:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003fd:	48                   	dec    %eax
  8003fe:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800400:	ff 45 fc             	incl   -0x4(%ebp)
  800403:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800406:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800409:	7c dd                	jl     8003e8 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  80040b:	90                   	nop
  80040c:	c9                   	leave  
  80040d:	c3                   	ret    

0080040e <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  80040e:	55                   	push   %ebp
  80040f:	89 e5                	mov    %esp,%ebp
  800411:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  800414:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800417:	b8 56 55 55 55       	mov    $0x55555556,%eax
  80041c:	f7 e9                	imul   %ecx
  80041e:	c1 f9 1f             	sar    $0x1f,%ecx
  800421:	89 d0                	mov    %edx,%eax
  800423:	29 c8                	sub    %ecx,%eax
  800425:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  800428:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  80042c:	75 07                	jne    800435 <InitializeSemiRandom+0x27>
			Repetition = 3;
  80042e:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800435:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80043c:	eb 1e                	jmp    80045c <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  80043e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800441:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800448:	8b 45 08             	mov    0x8(%ebp),%eax
  80044b:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80044e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800451:	99                   	cltd   
  800452:	f7 7d f8             	idivl  -0x8(%ebp)
  800455:	89 d0                	mov    %edx,%eax
  800457:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800459:	ff 45 fc             	incl   -0x4(%ebp)
  80045c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80045f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800462:	7c da                	jl     80043e <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800464:	90                   	nop
  800465:	c9                   	leave  
  800466:	c3                   	ret    

00800467 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800467:	55                   	push   %ebp
  800468:	89 e5                	mov    %esp,%ebp
  80046a:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  80046d:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800474:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80047b:	eb 42                	jmp    8004bf <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  80047d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800480:	99                   	cltd   
  800481:	f7 7d f0             	idivl  -0x10(%ebp)
  800484:	89 d0                	mov    %edx,%eax
  800486:	85 c0                	test   %eax,%eax
  800488:	75 10                	jne    80049a <PrintElements+0x33>
			cprintf("\n");
  80048a:	83 ec 0c             	sub    $0xc,%esp
  80048d:	68 40 32 80 00       	push   $0x803240
  800492:	e8 37 08 00 00       	call   800cce <cprintf>
  800497:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80049a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80049d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	01 d0                	add    %edx,%eax
  8004a9:	8b 00                	mov    (%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 18 34 80 00       	push   $0x803418
  8004b4:	e8 15 08 00 00       	call   800cce <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  8004bc:	ff 45 f4             	incl   -0xc(%ebp)
  8004bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c2:	48                   	dec    %eax
  8004c3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8004c6:	7f b5                	jg     80047d <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  8004c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004cb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d5:	01 d0                	add    %edx,%eax
  8004d7:	8b 00                	mov    (%eax),%eax
  8004d9:	83 ec 08             	sub    $0x8,%esp
  8004dc:	50                   	push   %eax
  8004dd:	68 8f 32 80 00       	push   $0x80328f
  8004e2:	e8 e7 07 00 00       	call   800cce <cprintf>
  8004e7:	83 c4 10             	add    $0x10,%esp

}
  8004ea:	90                   	nop
  8004eb:	c9                   	leave  
  8004ec:	c3                   	ret    

008004ed <MSort>:


void MSort(int* A, int p, int r)
{
  8004ed:	55                   	push   %ebp
  8004ee:	89 e5                	mov    %esp,%ebp
  8004f0:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004f9:	7d 54                	jge    80054f <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004fe:	8b 45 10             	mov    0x10(%ebp),%eax
  800501:	01 d0                	add    %edx,%eax
  800503:	89 c2                	mov    %eax,%edx
  800505:	c1 ea 1f             	shr    $0x1f,%edx
  800508:	01 d0                	add    %edx,%eax
  80050a:	d1 f8                	sar    %eax
  80050c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  80050f:	83 ec 04             	sub    $0x4,%esp
  800512:	ff 75 f4             	pushl  -0xc(%ebp)
  800515:	ff 75 0c             	pushl  0xc(%ebp)
  800518:	ff 75 08             	pushl  0x8(%ebp)
  80051b:	e8 cd ff ff ff       	call   8004ed <MSort>
  800520:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  800523:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800526:	40                   	inc    %eax
  800527:	83 ec 04             	sub    $0x4,%esp
  80052a:	ff 75 10             	pushl  0x10(%ebp)
  80052d:	50                   	push   %eax
  80052e:	ff 75 08             	pushl  0x8(%ebp)
  800531:	e8 b7 ff ff ff       	call   8004ed <MSort>
  800536:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  800539:	ff 75 10             	pushl  0x10(%ebp)
  80053c:	ff 75 f4             	pushl  -0xc(%ebp)
  80053f:	ff 75 0c             	pushl  0xc(%ebp)
  800542:	ff 75 08             	pushl  0x8(%ebp)
  800545:	e8 08 00 00 00       	call   800552 <Merge>
  80054a:	83 c4 10             	add    $0x10,%esp
  80054d:	eb 01                	jmp    800550 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80054f:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800550:	c9                   	leave  
  800551:	c3                   	ret    

00800552 <Merge>:

void Merge(int* A, int p, int q, int r)
{
  800552:	55                   	push   %ebp
  800553:	89 e5                	mov    %esp,%ebp
  800555:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800558:	8b 45 10             	mov    0x10(%ebp),%eax
  80055b:	2b 45 0c             	sub    0xc(%ebp),%eax
  80055e:	40                   	inc    %eax
  80055f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  800562:	8b 45 14             	mov    0x14(%ebp),%eax
  800565:	2b 45 10             	sub    0x10(%ebp),%eax
  800568:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  80056b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  800572:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800579:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057c:	c1 e0 02             	shl    $0x2,%eax
  80057f:	83 ec 0c             	sub    $0xc,%esp
  800582:	50                   	push   %eax
  800583:	e8 cf 17 00 00       	call   801d57 <malloc>
  800588:	83 c4 10             	add    $0x10,%esp
  80058b:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80058e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800591:	c1 e0 02             	shl    $0x2,%eax
  800594:	83 ec 0c             	sub    $0xc,%esp
  800597:	50                   	push   %eax
  800598:	e8 ba 17 00 00       	call   801d57 <malloc>
  80059d:	83 c4 10             	add    $0x10,%esp
  8005a0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005a3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8005aa:	eb 2f                	jmp    8005db <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  8005ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005af:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005b9:	01 c2                	add    %eax,%edx
  8005bb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005c1:	01 c8                	add    %ecx,%eax
  8005c3:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8005c8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d2:	01 c8                	add    %ecx,%eax
  8005d4:	8b 00                	mov    (%eax),%eax
  8005d6:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005d8:	ff 45 ec             	incl   -0x14(%ebp)
  8005db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005de:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005e1:	7c c9                	jl     8005ac <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005e3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005ea:	eb 2a                	jmp    800616 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ef:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005f9:	01 c2                	add    %eax,%edx
  8005fb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800601:	01 c8                	add    %ecx,%eax
  800603:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80060a:	8b 45 08             	mov    0x8(%ebp),%eax
  80060d:	01 c8                	add    %ecx,%eax
  80060f:	8b 00                	mov    (%eax),%eax
  800611:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800613:	ff 45 e8             	incl   -0x18(%ebp)
  800616:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800619:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80061c:	7c ce                	jl     8005ec <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  80061e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800621:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800624:	e9 0a 01 00 00       	jmp    800733 <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  800629:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80062c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80062f:	0f 8d 95 00 00 00    	jge    8006ca <Merge+0x178>
  800635:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800638:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80063b:	0f 8d 89 00 00 00    	jge    8006ca <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800641:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800644:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80064b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80064e:	01 d0                	add    %edx,%eax
  800650:	8b 10                	mov    (%eax),%edx
  800652:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800655:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80065c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80065f:	01 c8                	add    %ecx,%eax
  800661:	8b 00                	mov    (%eax),%eax
  800663:	39 c2                	cmp    %eax,%edx
  800665:	7d 33                	jge    80069a <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800667:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80066a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80066f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800676:	8b 45 08             	mov    0x8(%ebp),%eax
  800679:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80067c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067f:	8d 50 01             	lea    0x1(%eax),%edx
  800682:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800685:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80068f:	01 d0                	add    %edx,%eax
  800691:	8b 00                	mov    (%eax),%eax
  800693:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800695:	e9 96 00 00 00       	jmp    800730 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  80069a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80069d:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006a2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ac:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b2:	8d 50 01             	lea    0x1(%eax),%edx
  8006b5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006c2:	01 d0                	add    %edx,%eax
  8006c4:	8b 00                	mov    (%eax),%eax
  8006c6:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8006c8:	eb 66                	jmp    800730 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  8006ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006cd:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8006d0:	7d 30                	jge    800702 <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  8006d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006d5:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006da:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e4:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006ea:	8d 50 01             	lea    0x1(%eax),%edx
  8006ed:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006f0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006fa:	01 d0                	add    %edx,%eax
  8006fc:	8b 00                	mov    (%eax),%eax
  8006fe:	89 01                	mov    %eax,(%ecx)
  800700:	eb 2e                	jmp    800730 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  800702:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800705:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80070a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800711:	8b 45 08             	mov    0x8(%ebp),%eax
  800714:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800717:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80071a:	8d 50 01             	lea    0x1(%eax),%edx
  80071d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800720:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800727:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80072a:	01 d0                	add    %edx,%eax
  80072c:	8b 00                	mov    (%eax),%eax
  80072e:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  800730:	ff 45 e4             	incl   -0x1c(%ebp)
  800733:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800736:	3b 45 14             	cmp    0x14(%ebp),%eax
  800739:	0f 8e ea fe ff ff    	jle    800629 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  80073f:	90                   	nop
  800740:	c9                   	leave  
  800741:	c3                   	ret    

00800742 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800742:	55                   	push   %ebp
  800743:	89 e5                	mov    %esp,%ebp
  800745:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  800748:	8b 45 08             	mov    0x8(%ebp),%eax
  80074b:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  80074e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800752:	83 ec 0c             	sub    $0xc,%esp
  800755:	50                   	push   %eax
  800756:	e8 98 1d 00 00       	call   8024f3 <sys_cputc>
  80075b:	83 c4 10             	add    $0x10,%esp
}
  80075e:	90                   	nop
  80075f:	c9                   	leave  
  800760:	c3                   	ret    

00800761 <getchar>:


int
getchar(void)
{
  800761:	55                   	push   %ebp
  800762:	89 e5                	mov    %esp,%ebp
  800764:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800767:	e8 26 1c 00 00       	call   802392 <sys_cgetc>
  80076c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80076f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800773:	74 f2                	je     800767 <getchar+0x6>
	return c;
  800775:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800778:	c9                   	leave  
  800779:	c3                   	ret    

0080077a <iscons>:

int iscons(int fdnum)
{
  80077a:	55                   	push   %ebp
  80077b:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80077d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800782:	5d                   	pop    %ebp
  800783:	c3                   	ret    

00800784 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800784:	55                   	push   %ebp
  800785:	89 e5                	mov    %esp,%ebp
  800787:	57                   	push   %edi
  800788:	56                   	push   %esi
  800789:	53                   	push   %ebx
  80078a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800790:	e8 8e 1e 00 00       	call   802623 <sys_getenvindex>
  800795:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800798:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80079b:	89 d0                	mov    %edx,%eax
  80079d:	c1 e0 03             	shl    $0x3,%eax
  8007a0:	01 d0                	add    %edx,%eax
  8007a2:	c1 e0 06             	shl    $0x6,%eax
  8007a5:	01 d0                	add    %edx,%eax
  8007a7:	c1 e0 03             	shl    $0x3,%eax
  8007aa:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8007af:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8007b4:	a1 24 40 80 00       	mov    0x804024,%eax
  8007b9:	8a 40 10             	mov    0x10(%eax),%al
  8007bc:	84 c0                	test   %al,%al
  8007be:	74 0d                	je     8007cd <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007c0:	a1 24 40 80 00       	mov    0x804024,%eax
  8007c5:	83 c0 10             	add    $0x10,%eax
  8007c8:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007cd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007d1:	7e 0a                	jle    8007dd <libmain+0x59>
		binaryname = argv[0];
  8007d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007d6:	8b 00                	mov    (%eax),%eax
  8007d8:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8007dd:	83 ec 08             	sub    $0x8,%esp
  8007e0:	ff 75 0c             	pushl  0xc(%ebp)
  8007e3:	ff 75 08             	pushl  0x8(%ebp)
  8007e6:	e8 4d f8 ff ff       	call   800038 <_main>
  8007eb:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007ee:	a1 00 40 80 00       	mov    0x804000,%eax
  8007f3:	85 c0                	test   %eax,%eax
  8007f5:	0f 84 d3 01 00 00    	je     8009ce <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007fb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800801:	bb 9b 35 80 00       	mov    $0x80359b,%ebx
  800806:	ba 0e 00 00 00       	mov    $0xe,%edx
  80080b:	89 c7                	mov    %eax,%edi
  80080d:	89 de                	mov    %ebx,%esi
  80080f:	89 d1                	mov    %edx,%ecx
  800811:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800813:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800819:	b9 56 00 00 00       	mov    $0x56,%ecx
  80081e:	b0 00                	mov    $0x0,%al
  800820:	89 d7                	mov    %edx,%edi
  800822:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800824:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80082b:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80082e:	83 ec 08             	sub    $0x8,%esp
  800831:	50                   	push   %eax
  800832:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800838:	50                   	push   %eax
  800839:	e8 e5 1f 00 00       	call   802823 <sys_utilities>
  80083e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800841:	e8 65 1b 00 00       	call   8023ab <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800846:	83 ec 0c             	sub    $0xc,%esp
  800849:	68 38 34 80 00       	push   $0x803438
  80084e:	e8 7b 04 00 00       	call   800cce <cprintf>
  800853:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800856:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800859:	85 c0                	test   %eax,%eax
  80085b:	74 58                	je     8008b5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80085d:	e8 df 1f 00 00       	call   802841 <sys_get_optimal_num_faults>
  800862:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800865:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80086b:	bb ff 35 80 00       	mov    $0x8035ff,%ebx
  800870:	ba 11 00 00 00       	mov    $0x11,%edx
  800875:	89 c7                	mov    %eax,%edi
  800877:	89 de                	mov    %ebx,%esi
  800879:	89 d1                	mov    %edx,%ecx
  80087b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80087d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800880:	b9 53 00 00 00       	mov    $0x53,%ecx
  800885:	b0 00                	mov    $0x0,%al
  800887:	89 d7                	mov    %edx,%edi
  800889:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80088b:	83 ec 08             	sub    $0x8,%esp
  80088e:	ff 75 dc             	pushl  -0x24(%ebp)
  800891:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800897:	50                   	push   %eax
  800898:	e8 86 1f 00 00       	call   802823 <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008a0:	83 ec 08             	sub    $0x8,%esp
  8008a3:	ff 75 dc             	pushl  -0x24(%ebp)
  8008a6:	68 60 34 80 00       	push   $0x803460
  8008ab:	e8 1e 04 00 00       	call   800cce <cprintf>
  8008b0:	83 c4 10             	add    $0x10,%esp
  8008b3:	eb 59                	jmp    80090e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8008b5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ba:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8008c0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c5:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008cb:	83 ec 04             	sub    $0x4,%esp
  8008ce:	52                   	push   %edx
  8008cf:	50                   	push   %eax
  8008d0:	68 84 34 80 00       	push   $0x803484
  8008d5:	e8 f4 03 00 00       	call   800cce <cprintf>
  8008da:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008dd:	a1 24 40 80 00       	mov    0x804024,%eax
  8008e2:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8008e8:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ed:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008f3:	a1 24 40 80 00       	mov    0x804024,%eax
  8008f8:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008fe:	51                   	push   %ecx
  8008ff:	52                   	push   %edx
  800900:	50                   	push   %eax
  800901:	68 b0 34 80 00       	push   $0x8034b0
  800906:	e8 c3 03 00 00       	call   800cce <cprintf>
  80090b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80090e:	a1 24 40 80 00       	mov    0x804024,%eax
  800913:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	50                   	push   %eax
  80091d:	68 0d 35 80 00       	push   $0x80350d
  800922:	e8 a7 03 00 00       	call   800cce <cprintf>
  800927:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80092a:	83 ec 0c             	sub    $0xc,%esp
  80092d:	68 26 35 80 00       	push   $0x803526
  800932:	e8 97 03 00 00       	call   800cce <cprintf>
  800937:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80093a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800941:	eb 28                	jmp    80096b <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800943:	a1 24 40 80 00       	mov    0x804024,%eax
  800948:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80094b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800951:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800954:	83 ec 04             	sub    $0x4,%esp
  800957:	50                   	push   %eax
  800958:	ff 75 e4             	pushl  -0x1c(%ebp)
  80095b:	68 42 35 80 00       	push   $0x803542
  800960:	e8 69 03 00 00       	call   800cce <cprintf>
  800965:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800968:	ff 45 e4             	incl   -0x1c(%ebp)
  80096b:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80096f:	7e d2                	jle    800943 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800971:	83 ec 0c             	sub    $0xc,%esp
  800974:	68 51 35 80 00       	push   $0x803551
  800979:	e8 50 03 00 00       	call   800cce <cprintf>
  80097e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800981:	a1 24 40 80 00       	mov    0x804024,%eax
  800986:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80098c:	83 ec 08             	sub    $0x8,%esp
  80098f:	50                   	push   %eax
  800990:	68 58 35 80 00       	push   $0x803558
  800995:	e8 34 03 00 00       	call   800cce <cprintf>
  80099a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80099d:	a1 24 40 80 00       	mov    0x804024,%eax
  8009a2:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8009a8:	83 ec 08             	sub    $0x8,%esp
  8009ab:	50                   	push   %eax
  8009ac:	68 78 35 80 00       	push   $0x803578
  8009b1:	e8 18 03 00 00       	call   800cce <cprintf>
  8009b6:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009b9:	83 ec 0c             	sub    $0xc,%esp
  8009bc:	68 38 34 80 00       	push   $0x803438
  8009c1:	e8 08 03 00 00       	call   800cce <cprintf>
  8009c6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009c9:	e8 f7 19 00 00       	call   8023c5 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009ce:	e8 1f 00 00 00       	call   8009f2 <exit>
}
  8009d3:	90                   	nop
  8009d4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009d7:	5b                   	pop    %ebx
  8009d8:	5e                   	pop    %esi
  8009d9:	5f                   	pop    %edi
  8009da:	5d                   	pop    %ebp
  8009db:	c3                   	ret    

008009dc <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009dc:	55                   	push   %ebp
  8009dd:	89 e5                	mov    %esp,%ebp
  8009df:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009e2:	83 ec 0c             	sub    $0xc,%esp
  8009e5:	6a 00                	push   $0x0
  8009e7:	e8 03 1c 00 00       	call   8025ef <sys_destroy_env>
  8009ec:	83 c4 10             	add    $0x10,%esp
}
  8009ef:	90                   	nop
  8009f0:	c9                   	leave  
  8009f1:	c3                   	ret    

008009f2 <exit>:

void
exit(void)
{
  8009f2:	55                   	push   %ebp
  8009f3:	89 e5                	mov    %esp,%ebp
  8009f5:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009f8:	e8 58 1c 00 00       	call   802655 <sys_exit_env>
}
  8009fd:	90                   	nop
  8009fe:	c9                   	leave  
  8009ff:	c3                   	ret    

00800a00 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800a00:	55                   	push   %ebp
  800a01:	89 e5                	mov    %esp,%ebp
  800a03:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800a06:	8d 45 10             	lea    0x10(%ebp),%eax
  800a09:	83 c0 04             	add    $0x4,%eax
  800a0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800a0f:	a1 28 41 80 00       	mov    0x804128,%eax
  800a14:	85 c0                	test   %eax,%eax
  800a16:	74 16                	je     800a2e <_panic+0x2e>
		cprintf("%s: ", argv0);
  800a18:	a1 28 41 80 00       	mov    0x804128,%eax
  800a1d:	83 ec 08             	sub    $0x8,%esp
  800a20:	50                   	push   %eax
  800a21:	68 64 36 80 00       	push   $0x803664
  800a26:	e8 a3 02 00 00       	call   800cce <cprintf>
  800a2b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a2e:	a1 04 40 80 00       	mov    0x804004,%eax
  800a33:	83 ec 0c             	sub    $0xc,%esp
  800a36:	ff 75 0c             	pushl  0xc(%ebp)
  800a39:	ff 75 08             	pushl  0x8(%ebp)
  800a3c:	50                   	push   %eax
  800a3d:	68 6c 36 80 00       	push   $0x80366c
  800a42:	6a 74                	push   $0x74
  800a44:	e8 b2 02 00 00       	call   800cfb <cprintf_colored>
  800a49:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a4c:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4f:	83 ec 08             	sub    $0x8,%esp
  800a52:	ff 75 f4             	pushl  -0xc(%ebp)
  800a55:	50                   	push   %eax
  800a56:	e8 04 02 00 00       	call   800c5f <vcprintf>
  800a5b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a5e:	83 ec 08             	sub    $0x8,%esp
  800a61:	6a 00                	push   $0x0
  800a63:	68 94 36 80 00       	push   $0x803694
  800a68:	e8 f2 01 00 00       	call   800c5f <vcprintf>
  800a6d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a70:	e8 7d ff ff ff       	call   8009f2 <exit>

	// should not return here
	while (1) ;
  800a75:	eb fe                	jmp    800a75 <_panic+0x75>

00800a77 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a77:	55                   	push   %ebp
  800a78:	89 e5                	mov    %esp,%ebp
  800a7a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a7d:	a1 24 40 80 00       	mov    0x804024,%eax
  800a82:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8b:	39 c2                	cmp    %eax,%edx
  800a8d:	74 14                	je     800aa3 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a8f:	83 ec 04             	sub    $0x4,%esp
  800a92:	68 98 36 80 00       	push   $0x803698
  800a97:	6a 26                	push   $0x26
  800a99:	68 e4 36 80 00       	push   $0x8036e4
  800a9e:	e8 5d ff ff ff       	call   800a00 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800aa3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800aaa:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800ab1:	e9 c5 00 00 00       	jmp    800b7b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800ab6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ab9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800ac0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac3:	01 d0                	add    %edx,%eax
  800ac5:	8b 00                	mov    (%eax),%eax
  800ac7:	85 c0                	test   %eax,%eax
  800ac9:	75 08                	jne    800ad3 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800acb:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800ace:	e9 a5 00 00 00       	jmp    800b78 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800ad3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ada:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ae1:	eb 69                	jmp    800b4c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800ae3:	a1 24 40 80 00       	mov    0x804024,%eax
  800ae8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800aee:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800af1:	89 d0                	mov    %edx,%eax
  800af3:	01 c0                	add    %eax,%eax
  800af5:	01 d0                	add    %edx,%eax
  800af7:	c1 e0 03             	shl    $0x3,%eax
  800afa:	01 c8                	add    %ecx,%eax
  800afc:	8a 40 04             	mov    0x4(%eax),%al
  800aff:	84 c0                	test   %al,%al
  800b01:	75 46                	jne    800b49 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b03:	a1 24 40 80 00       	mov    0x804024,%eax
  800b08:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b0e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b11:	89 d0                	mov    %edx,%eax
  800b13:	01 c0                	add    %eax,%eax
  800b15:	01 d0                	add    %edx,%eax
  800b17:	c1 e0 03             	shl    $0x3,%eax
  800b1a:	01 c8                	add    %ecx,%eax
  800b1c:	8b 00                	mov    (%eax),%eax
  800b1e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b21:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b24:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b29:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b35:	8b 45 08             	mov    0x8(%ebp),%eax
  800b38:	01 c8                	add    %ecx,%eax
  800b3a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b3c:	39 c2                	cmp    %eax,%edx
  800b3e:	75 09                	jne    800b49 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b40:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b47:	eb 15                	jmp    800b5e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b49:	ff 45 e8             	incl   -0x18(%ebp)
  800b4c:	a1 24 40 80 00       	mov    0x804024,%eax
  800b51:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b57:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b5a:	39 c2                	cmp    %eax,%edx
  800b5c:	77 85                	ja     800ae3 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b5e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b62:	75 14                	jne    800b78 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b64:	83 ec 04             	sub    $0x4,%esp
  800b67:	68 f0 36 80 00       	push   $0x8036f0
  800b6c:	6a 3a                	push   $0x3a
  800b6e:	68 e4 36 80 00       	push   $0x8036e4
  800b73:	e8 88 fe ff ff       	call   800a00 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b78:	ff 45 f0             	incl   -0x10(%ebp)
  800b7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b7e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b81:	0f 8c 2f ff ff ff    	jl     800ab6 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b87:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b8e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b95:	eb 26                	jmp    800bbd <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b97:	a1 24 40 80 00       	mov    0x804024,%eax
  800b9c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ba2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ba5:	89 d0                	mov    %edx,%eax
  800ba7:	01 c0                	add    %eax,%eax
  800ba9:	01 d0                	add    %edx,%eax
  800bab:	c1 e0 03             	shl    $0x3,%eax
  800bae:	01 c8                	add    %ecx,%eax
  800bb0:	8a 40 04             	mov    0x4(%eax),%al
  800bb3:	3c 01                	cmp    $0x1,%al
  800bb5:	75 03                	jne    800bba <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800bb7:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bba:	ff 45 e0             	incl   -0x20(%ebp)
  800bbd:	a1 24 40 80 00       	mov    0x804024,%eax
  800bc2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800bc8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bcb:	39 c2                	cmp    %eax,%edx
  800bcd:	77 c8                	ja     800b97 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800bcf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bd2:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bd5:	74 14                	je     800beb <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bd7:	83 ec 04             	sub    $0x4,%esp
  800bda:	68 44 37 80 00       	push   $0x803744
  800bdf:	6a 44                	push   $0x44
  800be1:	68 e4 36 80 00       	push   $0x8036e4
  800be6:	e8 15 fe ff ff       	call   800a00 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800beb:	90                   	nop
  800bec:	c9                   	leave  
  800bed:	c3                   	ret    

00800bee <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bee:	55                   	push   %ebp
  800bef:	89 e5                	mov    %esp,%ebp
  800bf1:	53                   	push   %ebx
  800bf2:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf8:	8b 00                	mov    (%eax),%eax
  800bfa:	8d 48 01             	lea    0x1(%eax),%ecx
  800bfd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c00:	89 0a                	mov    %ecx,(%edx)
  800c02:	8b 55 08             	mov    0x8(%ebp),%edx
  800c05:	88 d1                	mov    %dl,%cl
  800c07:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c0a:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c11:	8b 00                	mov    (%eax),%eax
  800c13:	3d ff 00 00 00       	cmp    $0xff,%eax
  800c18:	75 30                	jne    800c4a <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c1a:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c20:	a0 40 40 80 00       	mov    0x804040,%al
  800c25:	0f b6 c0             	movzbl %al,%eax
  800c28:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c2b:	8b 09                	mov    (%ecx),%ecx
  800c2d:	89 cb                	mov    %ecx,%ebx
  800c2f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c32:	83 c1 08             	add    $0x8,%ecx
  800c35:	52                   	push   %edx
  800c36:	50                   	push   %eax
  800c37:	53                   	push   %ebx
  800c38:	51                   	push   %ecx
  800c39:	e8 29 17 00 00       	call   802367 <sys_cputs>
  800c3e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c44:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4d:	8b 40 04             	mov    0x4(%eax),%eax
  800c50:	8d 50 01             	lea    0x1(%eax),%edx
  800c53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c56:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c59:	90                   	nop
  800c5a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c5d:	c9                   	leave  
  800c5e:	c3                   	ret    

00800c5f <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c5f:	55                   	push   %ebp
  800c60:	89 e5                	mov    %esp,%ebp
  800c62:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c68:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c6f:	00 00 00 
	b.cnt = 0;
  800c72:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c79:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c7c:	ff 75 0c             	pushl  0xc(%ebp)
  800c7f:	ff 75 08             	pushl  0x8(%ebp)
  800c82:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c88:	50                   	push   %eax
  800c89:	68 ee 0b 80 00       	push   $0x800bee
  800c8e:	e8 5a 02 00 00       	call   800eed <vprintfmt>
  800c93:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c96:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c9c:	a0 40 40 80 00       	mov    0x804040,%al
  800ca1:	0f b6 c0             	movzbl %al,%eax
  800ca4:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800caa:	52                   	push   %edx
  800cab:	50                   	push   %eax
  800cac:	51                   	push   %ecx
  800cad:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800cb3:	83 c0 08             	add    $0x8,%eax
  800cb6:	50                   	push   %eax
  800cb7:	e8 ab 16 00 00       	call   802367 <sys_cputs>
  800cbc:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800cbf:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800cc6:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800ccc:	c9                   	leave  
  800ccd:	c3                   	ret    

00800cce <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800cce:	55                   	push   %ebp
  800ccf:	89 e5                	mov    %esp,%ebp
  800cd1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cd4:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800cdb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cde:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce4:	83 ec 08             	sub    $0x8,%esp
  800ce7:	ff 75 f4             	pushl  -0xc(%ebp)
  800cea:	50                   	push   %eax
  800ceb:	e8 6f ff ff ff       	call   800c5f <vcprintf>
  800cf0:	83 c4 10             	add    $0x10,%esp
  800cf3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cf6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf9:	c9                   	leave  
  800cfa:	c3                   	ret    

00800cfb <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cfb:	55                   	push   %ebp
  800cfc:	89 e5                	mov    %esp,%ebp
  800cfe:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d01:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	c1 e0 08             	shl    $0x8,%eax
  800d0e:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800d13:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d16:	83 c0 04             	add    $0x4,%eax
  800d19:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1f:	83 ec 08             	sub    $0x8,%esp
  800d22:	ff 75 f4             	pushl  -0xc(%ebp)
  800d25:	50                   	push   %eax
  800d26:	e8 34 ff ff ff       	call   800c5f <vcprintf>
  800d2b:	83 c4 10             	add    $0x10,%esp
  800d2e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d31:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800d38:	07 00 00 

	return cnt;
  800d3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d3e:	c9                   	leave  
  800d3f:	c3                   	ret    

00800d40 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d40:	55                   	push   %ebp
  800d41:	89 e5                	mov    %esp,%ebp
  800d43:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d46:	e8 60 16 00 00       	call   8023ab <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d4b:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d51:	8b 45 08             	mov    0x8(%ebp),%eax
  800d54:	83 ec 08             	sub    $0x8,%esp
  800d57:	ff 75 f4             	pushl  -0xc(%ebp)
  800d5a:	50                   	push   %eax
  800d5b:	e8 ff fe ff ff       	call   800c5f <vcprintf>
  800d60:	83 c4 10             	add    $0x10,%esp
  800d63:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d66:	e8 5a 16 00 00       	call   8023c5 <sys_unlock_cons>
	return cnt;
  800d6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d6e:	c9                   	leave  
  800d6f:	c3                   	ret    

00800d70 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d70:	55                   	push   %ebp
  800d71:	89 e5                	mov    %esp,%ebp
  800d73:	53                   	push   %ebx
  800d74:	83 ec 14             	sub    $0x14,%esp
  800d77:	8b 45 10             	mov    0x10(%ebp),%eax
  800d7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d7d:	8b 45 14             	mov    0x14(%ebp),%eax
  800d80:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d83:	8b 45 18             	mov    0x18(%ebp),%eax
  800d86:	ba 00 00 00 00       	mov    $0x0,%edx
  800d8b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d8e:	77 55                	ja     800de5 <printnum+0x75>
  800d90:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d93:	72 05                	jb     800d9a <printnum+0x2a>
  800d95:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d98:	77 4b                	ja     800de5 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d9a:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d9d:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800da0:	8b 45 18             	mov    0x18(%ebp),%eax
  800da3:	ba 00 00 00 00       	mov    $0x0,%edx
  800da8:	52                   	push   %edx
  800da9:	50                   	push   %eax
  800daa:	ff 75 f4             	pushl  -0xc(%ebp)
  800dad:	ff 75 f0             	pushl  -0x10(%ebp)
  800db0:	e8 27 22 00 00       	call   802fdc <__udivdi3>
  800db5:	83 c4 10             	add    $0x10,%esp
  800db8:	83 ec 04             	sub    $0x4,%esp
  800dbb:	ff 75 20             	pushl  0x20(%ebp)
  800dbe:	53                   	push   %ebx
  800dbf:	ff 75 18             	pushl  0x18(%ebp)
  800dc2:	52                   	push   %edx
  800dc3:	50                   	push   %eax
  800dc4:	ff 75 0c             	pushl  0xc(%ebp)
  800dc7:	ff 75 08             	pushl  0x8(%ebp)
  800dca:	e8 a1 ff ff ff       	call   800d70 <printnum>
  800dcf:	83 c4 20             	add    $0x20,%esp
  800dd2:	eb 1a                	jmp    800dee <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dd4:	83 ec 08             	sub    $0x8,%esp
  800dd7:	ff 75 0c             	pushl  0xc(%ebp)
  800dda:	ff 75 20             	pushl  0x20(%ebp)
  800ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  800de0:	ff d0                	call   *%eax
  800de2:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800de5:	ff 4d 1c             	decl   0x1c(%ebp)
  800de8:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dec:	7f e6                	jg     800dd4 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dee:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800df1:	bb 00 00 00 00       	mov    $0x0,%ebx
  800df6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800df9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dfc:	53                   	push   %ebx
  800dfd:	51                   	push   %ecx
  800dfe:	52                   	push   %edx
  800dff:	50                   	push   %eax
  800e00:	e8 e7 22 00 00       	call   8030ec <__umoddi3>
  800e05:	83 c4 10             	add    $0x10,%esp
  800e08:	05 b4 39 80 00       	add    $0x8039b4,%eax
  800e0d:	8a 00                	mov    (%eax),%al
  800e0f:	0f be c0             	movsbl %al,%eax
  800e12:	83 ec 08             	sub    $0x8,%esp
  800e15:	ff 75 0c             	pushl  0xc(%ebp)
  800e18:	50                   	push   %eax
  800e19:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1c:	ff d0                	call   *%eax
  800e1e:	83 c4 10             	add    $0x10,%esp
}
  800e21:	90                   	nop
  800e22:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e25:	c9                   	leave  
  800e26:	c3                   	ret    

00800e27 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e27:	55                   	push   %ebp
  800e28:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e2a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e2e:	7e 1c                	jle    800e4c <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	8b 00                	mov    (%eax),%eax
  800e35:	8d 50 08             	lea    0x8(%eax),%edx
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	89 10                	mov    %edx,(%eax)
  800e3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e40:	8b 00                	mov    (%eax),%eax
  800e42:	83 e8 08             	sub    $0x8,%eax
  800e45:	8b 50 04             	mov    0x4(%eax),%edx
  800e48:	8b 00                	mov    (%eax),%eax
  800e4a:	eb 40                	jmp    800e8c <getuint+0x65>
	else if (lflag)
  800e4c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e50:	74 1e                	je     800e70 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8b 00                	mov    (%eax),%eax
  800e57:	8d 50 04             	lea    0x4(%eax),%edx
  800e5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5d:	89 10                	mov    %edx,(%eax)
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	8b 00                	mov    (%eax),%eax
  800e64:	83 e8 04             	sub    $0x4,%eax
  800e67:	8b 00                	mov    (%eax),%eax
  800e69:	ba 00 00 00 00       	mov    $0x0,%edx
  800e6e:	eb 1c                	jmp    800e8c <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	8b 00                	mov    (%eax),%eax
  800e75:	8d 50 04             	lea    0x4(%eax),%edx
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	89 10                	mov    %edx,(%eax)
  800e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e80:	8b 00                	mov    (%eax),%eax
  800e82:	83 e8 04             	sub    $0x4,%eax
  800e85:	8b 00                	mov    (%eax),%eax
  800e87:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e8c:	5d                   	pop    %ebp
  800e8d:	c3                   	ret    

00800e8e <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e8e:	55                   	push   %ebp
  800e8f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e91:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e95:	7e 1c                	jle    800eb3 <getint+0x25>
		return va_arg(*ap, long long);
  800e97:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9a:	8b 00                	mov    (%eax),%eax
  800e9c:	8d 50 08             	lea    0x8(%eax),%edx
  800e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea2:	89 10                	mov    %edx,(%eax)
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	8b 00                	mov    (%eax),%eax
  800ea9:	83 e8 08             	sub    $0x8,%eax
  800eac:	8b 50 04             	mov    0x4(%eax),%edx
  800eaf:	8b 00                	mov    (%eax),%eax
  800eb1:	eb 38                	jmp    800eeb <getint+0x5d>
	else if (lflag)
  800eb3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eb7:	74 1a                	je     800ed3 <getint+0x45>
		return va_arg(*ap, long);
  800eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebc:	8b 00                	mov    (%eax),%eax
  800ebe:	8d 50 04             	lea    0x4(%eax),%edx
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	89 10                	mov    %edx,(%eax)
  800ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec9:	8b 00                	mov    (%eax),%eax
  800ecb:	83 e8 04             	sub    $0x4,%eax
  800ece:	8b 00                	mov    (%eax),%eax
  800ed0:	99                   	cltd   
  800ed1:	eb 18                	jmp    800eeb <getint+0x5d>
	else
		return va_arg(*ap, int);
  800ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed6:	8b 00                	mov    (%eax),%eax
  800ed8:	8d 50 04             	lea    0x4(%eax),%edx
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ede:	89 10                	mov    %edx,(%eax)
  800ee0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee3:	8b 00                	mov    (%eax),%eax
  800ee5:	83 e8 04             	sub    $0x4,%eax
  800ee8:	8b 00                	mov    (%eax),%eax
  800eea:	99                   	cltd   
}
  800eeb:	5d                   	pop    %ebp
  800eec:	c3                   	ret    

00800eed <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800eed:	55                   	push   %ebp
  800eee:	89 e5                	mov    %esp,%ebp
  800ef0:	56                   	push   %esi
  800ef1:	53                   	push   %ebx
  800ef2:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ef5:	eb 17                	jmp    800f0e <vprintfmt+0x21>
			if (ch == '\0')
  800ef7:	85 db                	test   %ebx,%ebx
  800ef9:	0f 84 c1 03 00 00    	je     8012c0 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eff:	83 ec 08             	sub    $0x8,%esp
  800f02:	ff 75 0c             	pushl  0xc(%ebp)
  800f05:	53                   	push   %ebx
  800f06:	8b 45 08             	mov    0x8(%ebp),%eax
  800f09:	ff d0                	call   *%eax
  800f0b:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f0e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f11:	8d 50 01             	lea    0x1(%eax),%edx
  800f14:	89 55 10             	mov    %edx,0x10(%ebp)
  800f17:	8a 00                	mov    (%eax),%al
  800f19:	0f b6 d8             	movzbl %al,%ebx
  800f1c:	83 fb 25             	cmp    $0x25,%ebx
  800f1f:	75 d6                	jne    800ef7 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f21:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f25:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f2c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f33:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f3a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f41:	8b 45 10             	mov    0x10(%ebp),%eax
  800f44:	8d 50 01             	lea    0x1(%eax),%edx
  800f47:	89 55 10             	mov    %edx,0x10(%ebp)
  800f4a:	8a 00                	mov    (%eax),%al
  800f4c:	0f b6 d8             	movzbl %al,%ebx
  800f4f:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f52:	83 f8 5b             	cmp    $0x5b,%eax
  800f55:	0f 87 3d 03 00 00    	ja     801298 <vprintfmt+0x3ab>
  800f5b:	8b 04 85 d8 39 80 00 	mov    0x8039d8(,%eax,4),%eax
  800f62:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f64:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f68:	eb d7                	jmp    800f41 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f6a:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f6e:	eb d1                	jmp    800f41 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f70:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f77:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f7a:	89 d0                	mov    %edx,%eax
  800f7c:	c1 e0 02             	shl    $0x2,%eax
  800f7f:	01 d0                	add    %edx,%eax
  800f81:	01 c0                	add    %eax,%eax
  800f83:	01 d8                	add    %ebx,%eax
  800f85:	83 e8 30             	sub    $0x30,%eax
  800f88:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f8b:	8b 45 10             	mov    0x10(%ebp),%eax
  800f8e:	8a 00                	mov    (%eax),%al
  800f90:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f93:	83 fb 2f             	cmp    $0x2f,%ebx
  800f96:	7e 3e                	jle    800fd6 <vprintfmt+0xe9>
  800f98:	83 fb 39             	cmp    $0x39,%ebx
  800f9b:	7f 39                	jg     800fd6 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f9d:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800fa0:	eb d5                	jmp    800f77 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800fa2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fa5:	83 c0 04             	add    $0x4,%eax
  800fa8:	89 45 14             	mov    %eax,0x14(%ebp)
  800fab:	8b 45 14             	mov    0x14(%ebp),%eax
  800fae:	83 e8 04             	sub    $0x4,%eax
  800fb1:	8b 00                	mov    (%eax),%eax
  800fb3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800fb6:	eb 1f                	jmp    800fd7 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800fb8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fbc:	79 83                	jns    800f41 <vprintfmt+0x54>
				width = 0;
  800fbe:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800fc5:	e9 77 ff ff ff       	jmp    800f41 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fca:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fd1:	e9 6b ff ff ff       	jmp    800f41 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fd6:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fd7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fdb:	0f 89 60 ff ff ff    	jns    800f41 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fe1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fe4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fe7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fee:	e9 4e ff ff ff       	jmp    800f41 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ff3:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800ff6:	e9 46 ff ff ff       	jmp    800f41 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800ffb:	8b 45 14             	mov    0x14(%ebp),%eax
  800ffe:	83 c0 04             	add    $0x4,%eax
  801001:	89 45 14             	mov    %eax,0x14(%ebp)
  801004:	8b 45 14             	mov    0x14(%ebp),%eax
  801007:	83 e8 04             	sub    $0x4,%eax
  80100a:	8b 00                	mov    (%eax),%eax
  80100c:	83 ec 08             	sub    $0x8,%esp
  80100f:	ff 75 0c             	pushl  0xc(%ebp)
  801012:	50                   	push   %eax
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
  801016:	ff d0                	call   *%eax
  801018:	83 c4 10             	add    $0x10,%esp
			break;
  80101b:	e9 9b 02 00 00       	jmp    8012bb <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801020:	8b 45 14             	mov    0x14(%ebp),%eax
  801023:	83 c0 04             	add    $0x4,%eax
  801026:	89 45 14             	mov    %eax,0x14(%ebp)
  801029:	8b 45 14             	mov    0x14(%ebp),%eax
  80102c:	83 e8 04             	sub    $0x4,%eax
  80102f:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801031:	85 db                	test   %ebx,%ebx
  801033:	79 02                	jns    801037 <vprintfmt+0x14a>
				err = -err;
  801035:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801037:	83 fb 64             	cmp    $0x64,%ebx
  80103a:	7f 0b                	jg     801047 <vprintfmt+0x15a>
  80103c:	8b 34 9d 20 38 80 00 	mov    0x803820(,%ebx,4),%esi
  801043:	85 f6                	test   %esi,%esi
  801045:	75 19                	jne    801060 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801047:	53                   	push   %ebx
  801048:	68 c5 39 80 00       	push   $0x8039c5
  80104d:	ff 75 0c             	pushl  0xc(%ebp)
  801050:	ff 75 08             	pushl  0x8(%ebp)
  801053:	e8 70 02 00 00       	call   8012c8 <printfmt>
  801058:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80105b:	e9 5b 02 00 00       	jmp    8012bb <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801060:	56                   	push   %esi
  801061:	68 ce 39 80 00       	push   $0x8039ce
  801066:	ff 75 0c             	pushl  0xc(%ebp)
  801069:	ff 75 08             	pushl  0x8(%ebp)
  80106c:	e8 57 02 00 00       	call   8012c8 <printfmt>
  801071:	83 c4 10             	add    $0x10,%esp
			break;
  801074:	e9 42 02 00 00       	jmp    8012bb <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801079:	8b 45 14             	mov    0x14(%ebp),%eax
  80107c:	83 c0 04             	add    $0x4,%eax
  80107f:	89 45 14             	mov    %eax,0x14(%ebp)
  801082:	8b 45 14             	mov    0x14(%ebp),%eax
  801085:	83 e8 04             	sub    $0x4,%eax
  801088:	8b 30                	mov    (%eax),%esi
  80108a:	85 f6                	test   %esi,%esi
  80108c:	75 05                	jne    801093 <vprintfmt+0x1a6>
				p = "(null)";
  80108e:	be d1 39 80 00       	mov    $0x8039d1,%esi
			if (width > 0 && padc != '-')
  801093:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801097:	7e 6d                	jle    801106 <vprintfmt+0x219>
  801099:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80109d:	74 67                	je     801106 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80109f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8010a2:	83 ec 08             	sub    $0x8,%esp
  8010a5:	50                   	push   %eax
  8010a6:	56                   	push   %esi
  8010a7:	e8 1e 03 00 00       	call   8013ca <strnlen>
  8010ac:	83 c4 10             	add    $0x10,%esp
  8010af:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8010b2:	eb 16                	jmp    8010ca <vprintfmt+0x1dd>
					putch(padc, putdat);
  8010b4:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8010b8:	83 ec 08             	sub    $0x8,%esp
  8010bb:	ff 75 0c             	pushl  0xc(%ebp)
  8010be:	50                   	push   %eax
  8010bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c2:	ff d0                	call   *%eax
  8010c4:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8010c7:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010ce:	7f e4                	jg     8010b4 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010d0:	eb 34                	jmp    801106 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010d2:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010d6:	74 1c                	je     8010f4 <vprintfmt+0x207>
  8010d8:	83 fb 1f             	cmp    $0x1f,%ebx
  8010db:	7e 05                	jle    8010e2 <vprintfmt+0x1f5>
  8010dd:	83 fb 7e             	cmp    $0x7e,%ebx
  8010e0:	7e 12                	jle    8010f4 <vprintfmt+0x207>
					putch('?', putdat);
  8010e2:	83 ec 08             	sub    $0x8,%esp
  8010e5:	ff 75 0c             	pushl  0xc(%ebp)
  8010e8:	6a 3f                	push   $0x3f
  8010ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ed:	ff d0                	call   *%eax
  8010ef:	83 c4 10             	add    $0x10,%esp
  8010f2:	eb 0f                	jmp    801103 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010f4:	83 ec 08             	sub    $0x8,%esp
  8010f7:	ff 75 0c             	pushl  0xc(%ebp)
  8010fa:	53                   	push   %ebx
  8010fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fe:	ff d0                	call   *%eax
  801100:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801103:	ff 4d e4             	decl   -0x1c(%ebp)
  801106:	89 f0                	mov    %esi,%eax
  801108:	8d 70 01             	lea    0x1(%eax),%esi
  80110b:	8a 00                	mov    (%eax),%al
  80110d:	0f be d8             	movsbl %al,%ebx
  801110:	85 db                	test   %ebx,%ebx
  801112:	74 24                	je     801138 <vprintfmt+0x24b>
  801114:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801118:	78 b8                	js     8010d2 <vprintfmt+0x1e5>
  80111a:	ff 4d e0             	decl   -0x20(%ebp)
  80111d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801121:	79 af                	jns    8010d2 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801123:	eb 13                	jmp    801138 <vprintfmt+0x24b>
				putch(' ', putdat);
  801125:	83 ec 08             	sub    $0x8,%esp
  801128:	ff 75 0c             	pushl  0xc(%ebp)
  80112b:	6a 20                	push   $0x20
  80112d:	8b 45 08             	mov    0x8(%ebp),%eax
  801130:	ff d0                	call   *%eax
  801132:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801135:	ff 4d e4             	decl   -0x1c(%ebp)
  801138:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80113c:	7f e7                	jg     801125 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80113e:	e9 78 01 00 00       	jmp    8012bb <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801143:	83 ec 08             	sub    $0x8,%esp
  801146:	ff 75 e8             	pushl  -0x18(%ebp)
  801149:	8d 45 14             	lea    0x14(%ebp),%eax
  80114c:	50                   	push   %eax
  80114d:	e8 3c fd ff ff       	call   800e8e <getint>
  801152:	83 c4 10             	add    $0x10,%esp
  801155:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801158:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80115b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801161:	85 d2                	test   %edx,%edx
  801163:	79 23                	jns    801188 <vprintfmt+0x29b>
				putch('-', putdat);
  801165:	83 ec 08             	sub    $0x8,%esp
  801168:	ff 75 0c             	pushl  0xc(%ebp)
  80116b:	6a 2d                	push   $0x2d
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	ff d0                	call   *%eax
  801172:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801175:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801178:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80117b:	f7 d8                	neg    %eax
  80117d:	83 d2 00             	adc    $0x0,%edx
  801180:	f7 da                	neg    %edx
  801182:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801185:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801188:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80118f:	e9 bc 00 00 00       	jmp    801250 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801194:	83 ec 08             	sub    $0x8,%esp
  801197:	ff 75 e8             	pushl  -0x18(%ebp)
  80119a:	8d 45 14             	lea    0x14(%ebp),%eax
  80119d:	50                   	push   %eax
  80119e:	e8 84 fc ff ff       	call   800e27 <getuint>
  8011a3:	83 c4 10             	add    $0x10,%esp
  8011a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011a9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8011ac:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011b3:	e9 98 00 00 00       	jmp    801250 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8011b8:	83 ec 08             	sub    $0x8,%esp
  8011bb:	ff 75 0c             	pushl  0xc(%ebp)
  8011be:	6a 58                	push   $0x58
  8011c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c3:	ff d0                	call   *%eax
  8011c5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011c8:	83 ec 08             	sub    $0x8,%esp
  8011cb:	ff 75 0c             	pushl  0xc(%ebp)
  8011ce:	6a 58                	push   $0x58
  8011d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d3:	ff d0                	call   *%eax
  8011d5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011d8:	83 ec 08             	sub    $0x8,%esp
  8011db:	ff 75 0c             	pushl  0xc(%ebp)
  8011de:	6a 58                	push   $0x58
  8011e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e3:	ff d0                	call   *%eax
  8011e5:	83 c4 10             	add    $0x10,%esp
			break;
  8011e8:	e9 ce 00 00 00       	jmp    8012bb <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011ed:	83 ec 08             	sub    $0x8,%esp
  8011f0:	ff 75 0c             	pushl  0xc(%ebp)
  8011f3:	6a 30                	push   $0x30
  8011f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f8:	ff d0                	call   *%eax
  8011fa:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011fd:	83 ec 08             	sub    $0x8,%esp
  801200:	ff 75 0c             	pushl  0xc(%ebp)
  801203:	6a 78                	push   $0x78
  801205:	8b 45 08             	mov    0x8(%ebp),%eax
  801208:	ff d0                	call   *%eax
  80120a:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80120d:	8b 45 14             	mov    0x14(%ebp),%eax
  801210:	83 c0 04             	add    $0x4,%eax
  801213:	89 45 14             	mov    %eax,0x14(%ebp)
  801216:	8b 45 14             	mov    0x14(%ebp),%eax
  801219:	83 e8 04             	sub    $0x4,%eax
  80121c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80121e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801221:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801228:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80122f:	eb 1f                	jmp    801250 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801231:	83 ec 08             	sub    $0x8,%esp
  801234:	ff 75 e8             	pushl  -0x18(%ebp)
  801237:	8d 45 14             	lea    0x14(%ebp),%eax
  80123a:	50                   	push   %eax
  80123b:	e8 e7 fb ff ff       	call   800e27 <getuint>
  801240:	83 c4 10             	add    $0x10,%esp
  801243:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801246:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801249:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801250:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801254:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801257:	83 ec 04             	sub    $0x4,%esp
  80125a:	52                   	push   %edx
  80125b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80125e:	50                   	push   %eax
  80125f:	ff 75 f4             	pushl  -0xc(%ebp)
  801262:	ff 75 f0             	pushl  -0x10(%ebp)
  801265:	ff 75 0c             	pushl  0xc(%ebp)
  801268:	ff 75 08             	pushl  0x8(%ebp)
  80126b:	e8 00 fb ff ff       	call   800d70 <printnum>
  801270:	83 c4 20             	add    $0x20,%esp
			break;
  801273:	eb 46                	jmp    8012bb <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801275:	83 ec 08             	sub    $0x8,%esp
  801278:	ff 75 0c             	pushl  0xc(%ebp)
  80127b:	53                   	push   %ebx
  80127c:	8b 45 08             	mov    0x8(%ebp),%eax
  80127f:	ff d0                	call   *%eax
  801281:	83 c4 10             	add    $0x10,%esp
			break;
  801284:	eb 35                	jmp    8012bb <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801286:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80128d:	eb 2c                	jmp    8012bb <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80128f:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801296:	eb 23                	jmp    8012bb <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801298:	83 ec 08             	sub    $0x8,%esp
  80129b:	ff 75 0c             	pushl  0xc(%ebp)
  80129e:	6a 25                	push   $0x25
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a3:	ff d0                	call   *%eax
  8012a5:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8012a8:	ff 4d 10             	decl   0x10(%ebp)
  8012ab:	eb 03                	jmp    8012b0 <vprintfmt+0x3c3>
  8012ad:	ff 4d 10             	decl   0x10(%ebp)
  8012b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b3:	48                   	dec    %eax
  8012b4:	8a 00                	mov    (%eax),%al
  8012b6:	3c 25                	cmp    $0x25,%al
  8012b8:	75 f3                	jne    8012ad <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8012ba:	90                   	nop
		}
	}
  8012bb:	e9 35 fc ff ff       	jmp    800ef5 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8012c0:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8012c1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8012c4:	5b                   	pop    %ebx
  8012c5:	5e                   	pop    %esi
  8012c6:	5d                   	pop    %ebp
  8012c7:	c3                   	ret    

008012c8 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012c8:	55                   	push   %ebp
  8012c9:	89 e5                	mov    %esp,%ebp
  8012cb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012ce:	8d 45 10             	lea    0x10(%ebp),%eax
  8012d1:	83 c0 04             	add    $0x4,%eax
  8012d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8012da:	ff 75 f4             	pushl  -0xc(%ebp)
  8012dd:	50                   	push   %eax
  8012de:	ff 75 0c             	pushl  0xc(%ebp)
  8012e1:	ff 75 08             	pushl  0x8(%ebp)
  8012e4:	e8 04 fc ff ff       	call   800eed <vprintfmt>
  8012e9:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012ec:	90                   	nop
  8012ed:	c9                   	leave  
  8012ee:	c3                   	ret    

008012ef <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012ef:	55                   	push   %ebp
  8012f0:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f5:	8b 40 08             	mov    0x8(%eax),%eax
  8012f8:	8d 50 01             	lea    0x1(%eax),%edx
  8012fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fe:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801301:	8b 45 0c             	mov    0xc(%ebp),%eax
  801304:	8b 10                	mov    (%eax),%edx
  801306:	8b 45 0c             	mov    0xc(%ebp),%eax
  801309:	8b 40 04             	mov    0x4(%eax),%eax
  80130c:	39 c2                	cmp    %eax,%edx
  80130e:	73 12                	jae    801322 <sprintputch+0x33>
		*b->buf++ = ch;
  801310:	8b 45 0c             	mov    0xc(%ebp),%eax
  801313:	8b 00                	mov    (%eax),%eax
  801315:	8d 48 01             	lea    0x1(%eax),%ecx
  801318:	8b 55 0c             	mov    0xc(%ebp),%edx
  80131b:	89 0a                	mov    %ecx,(%edx)
  80131d:	8b 55 08             	mov    0x8(%ebp),%edx
  801320:	88 10                	mov    %dl,(%eax)
}
  801322:	90                   	nop
  801323:	5d                   	pop    %ebp
  801324:	c3                   	ret    

00801325 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801325:	55                   	push   %ebp
  801326:	89 e5                	mov    %esp,%ebp
  801328:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80132b:	8b 45 08             	mov    0x8(%ebp),%eax
  80132e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801331:	8b 45 0c             	mov    0xc(%ebp),%eax
  801334:	8d 50 ff             	lea    -0x1(%eax),%edx
  801337:	8b 45 08             	mov    0x8(%ebp),%eax
  80133a:	01 d0                	add    %edx,%eax
  80133c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80133f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801346:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80134a:	74 06                	je     801352 <vsnprintf+0x2d>
  80134c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801350:	7f 07                	jg     801359 <vsnprintf+0x34>
		return -E_INVAL;
  801352:	b8 03 00 00 00       	mov    $0x3,%eax
  801357:	eb 20                	jmp    801379 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801359:	ff 75 14             	pushl  0x14(%ebp)
  80135c:	ff 75 10             	pushl  0x10(%ebp)
  80135f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801362:	50                   	push   %eax
  801363:	68 ef 12 80 00       	push   $0x8012ef
  801368:	e8 80 fb ff ff       	call   800eed <vprintfmt>
  80136d:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801370:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801373:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801376:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801379:	c9                   	leave  
  80137a:	c3                   	ret    

0080137b <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80137b:	55                   	push   %ebp
  80137c:	89 e5                	mov    %esp,%ebp
  80137e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801381:	8d 45 10             	lea    0x10(%ebp),%eax
  801384:	83 c0 04             	add    $0x4,%eax
  801387:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80138a:	8b 45 10             	mov    0x10(%ebp),%eax
  80138d:	ff 75 f4             	pushl  -0xc(%ebp)
  801390:	50                   	push   %eax
  801391:	ff 75 0c             	pushl  0xc(%ebp)
  801394:	ff 75 08             	pushl  0x8(%ebp)
  801397:	e8 89 ff ff ff       	call   801325 <vsnprintf>
  80139c:	83 c4 10             	add    $0x10,%esp
  80139f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8013a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8013a5:	c9                   	leave  
  8013a6:	c3                   	ret    

008013a7 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8013a7:	55                   	push   %ebp
  8013a8:	89 e5                	mov    %esp,%ebp
  8013aa:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8013ad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013b4:	eb 06                	jmp    8013bc <strlen+0x15>
		n++;
  8013b6:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8013b9:	ff 45 08             	incl   0x8(%ebp)
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	84 c0                	test   %al,%al
  8013c3:	75 f1                	jne    8013b6 <strlen+0xf>
		n++;
	return n;
  8013c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013c8:	c9                   	leave  
  8013c9:	c3                   	ret    

008013ca <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013ca:	55                   	push   %ebp
  8013cb:	89 e5                	mov    %esp,%ebp
  8013cd:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013d0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013d7:	eb 09                	jmp    8013e2 <strnlen+0x18>
		n++;
  8013d9:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013dc:	ff 45 08             	incl   0x8(%ebp)
  8013df:	ff 4d 0c             	decl   0xc(%ebp)
  8013e2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013e6:	74 09                	je     8013f1 <strnlen+0x27>
  8013e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013eb:	8a 00                	mov    (%eax),%al
  8013ed:	84 c0                	test   %al,%al
  8013ef:	75 e8                	jne    8013d9 <strnlen+0xf>
		n++;
	return n;
  8013f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013f4:	c9                   	leave  
  8013f5:	c3                   	ret    

008013f6 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013f6:	55                   	push   %ebp
  8013f7:	89 e5                	mov    %esp,%ebp
  8013f9:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801402:	90                   	nop
  801403:	8b 45 08             	mov    0x8(%ebp),%eax
  801406:	8d 50 01             	lea    0x1(%eax),%edx
  801409:	89 55 08             	mov    %edx,0x8(%ebp)
  80140c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80140f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801412:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801415:	8a 12                	mov    (%edx),%dl
  801417:	88 10                	mov    %dl,(%eax)
  801419:	8a 00                	mov    (%eax),%al
  80141b:	84 c0                	test   %al,%al
  80141d:	75 e4                	jne    801403 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80141f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801422:	c9                   	leave  
  801423:	c3                   	ret    

00801424 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801424:	55                   	push   %ebp
  801425:	89 e5                	mov    %esp,%ebp
  801427:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80142a:	8b 45 08             	mov    0x8(%ebp),%eax
  80142d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801430:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801437:	eb 1f                	jmp    801458 <strncpy+0x34>
		*dst++ = *src;
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	8d 50 01             	lea    0x1(%eax),%edx
  80143f:	89 55 08             	mov    %edx,0x8(%ebp)
  801442:	8b 55 0c             	mov    0xc(%ebp),%edx
  801445:	8a 12                	mov    (%edx),%dl
  801447:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801449:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144c:	8a 00                	mov    (%eax),%al
  80144e:	84 c0                	test   %al,%al
  801450:	74 03                	je     801455 <strncpy+0x31>
			src++;
  801452:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801455:	ff 45 fc             	incl   -0x4(%ebp)
  801458:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80145b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80145e:	72 d9                	jb     801439 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801460:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801463:	c9                   	leave  
  801464:	c3                   	ret    

00801465 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801465:	55                   	push   %ebp
  801466:	89 e5                	mov    %esp,%ebp
  801468:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801471:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801475:	74 30                	je     8014a7 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801477:	eb 16                	jmp    80148f <strlcpy+0x2a>
			*dst++ = *src++;
  801479:	8b 45 08             	mov    0x8(%ebp),%eax
  80147c:	8d 50 01             	lea    0x1(%eax),%edx
  80147f:	89 55 08             	mov    %edx,0x8(%ebp)
  801482:	8b 55 0c             	mov    0xc(%ebp),%edx
  801485:	8d 4a 01             	lea    0x1(%edx),%ecx
  801488:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80148b:	8a 12                	mov    (%edx),%dl
  80148d:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80148f:	ff 4d 10             	decl   0x10(%ebp)
  801492:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801496:	74 09                	je     8014a1 <strlcpy+0x3c>
  801498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149b:	8a 00                	mov    (%eax),%al
  80149d:	84 c0                	test   %al,%al
  80149f:	75 d8                	jne    801479 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8014a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a4:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8014a7:	8b 55 08             	mov    0x8(%ebp),%edx
  8014aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014ad:	29 c2                	sub    %eax,%edx
  8014af:	89 d0                	mov    %edx,%eax
}
  8014b1:	c9                   	leave  
  8014b2:	c3                   	ret    

008014b3 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8014b3:	55                   	push   %ebp
  8014b4:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8014b6:	eb 06                	jmp    8014be <strcmp+0xb>
		p++, q++;
  8014b8:	ff 45 08             	incl   0x8(%ebp)
  8014bb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8014be:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c1:	8a 00                	mov    (%eax),%al
  8014c3:	84 c0                	test   %al,%al
  8014c5:	74 0e                	je     8014d5 <strcmp+0x22>
  8014c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ca:	8a 10                	mov    (%eax),%dl
  8014cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cf:	8a 00                	mov    (%eax),%al
  8014d1:	38 c2                	cmp    %al,%dl
  8014d3:	74 e3                	je     8014b8 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d8:	8a 00                	mov    (%eax),%al
  8014da:	0f b6 d0             	movzbl %al,%edx
  8014dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e0:	8a 00                	mov    (%eax),%al
  8014e2:	0f b6 c0             	movzbl %al,%eax
  8014e5:	29 c2                	sub    %eax,%edx
  8014e7:	89 d0                	mov    %edx,%eax
}
  8014e9:	5d                   	pop    %ebp
  8014ea:	c3                   	ret    

008014eb <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014eb:	55                   	push   %ebp
  8014ec:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014ee:	eb 09                	jmp    8014f9 <strncmp+0xe>
		n--, p++, q++;
  8014f0:	ff 4d 10             	decl   0x10(%ebp)
  8014f3:	ff 45 08             	incl   0x8(%ebp)
  8014f6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014f9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014fd:	74 17                	je     801516 <strncmp+0x2b>
  8014ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801502:	8a 00                	mov    (%eax),%al
  801504:	84 c0                	test   %al,%al
  801506:	74 0e                	je     801516 <strncmp+0x2b>
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	8a 10                	mov    (%eax),%dl
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	8a 00                	mov    (%eax),%al
  801512:	38 c2                	cmp    %al,%dl
  801514:	74 da                	je     8014f0 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801516:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80151a:	75 07                	jne    801523 <strncmp+0x38>
		return 0;
  80151c:	b8 00 00 00 00       	mov    $0x0,%eax
  801521:	eb 14                	jmp    801537 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801523:	8b 45 08             	mov    0x8(%ebp),%eax
  801526:	8a 00                	mov    (%eax),%al
  801528:	0f b6 d0             	movzbl %al,%edx
  80152b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152e:	8a 00                	mov    (%eax),%al
  801530:	0f b6 c0             	movzbl %al,%eax
  801533:	29 c2                	sub    %eax,%edx
  801535:	89 d0                	mov    %edx,%eax
}
  801537:	5d                   	pop    %ebp
  801538:	c3                   	ret    

00801539 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801539:	55                   	push   %ebp
  80153a:	89 e5                	mov    %esp,%ebp
  80153c:	83 ec 04             	sub    $0x4,%esp
  80153f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801542:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801545:	eb 12                	jmp    801559 <strchr+0x20>
		if (*s == c)
  801547:	8b 45 08             	mov    0x8(%ebp),%eax
  80154a:	8a 00                	mov    (%eax),%al
  80154c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80154f:	75 05                	jne    801556 <strchr+0x1d>
			return (char *) s;
  801551:	8b 45 08             	mov    0x8(%ebp),%eax
  801554:	eb 11                	jmp    801567 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801556:	ff 45 08             	incl   0x8(%ebp)
  801559:	8b 45 08             	mov    0x8(%ebp),%eax
  80155c:	8a 00                	mov    (%eax),%al
  80155e:	84 c0                	test   %al,%al
  801560:	75 e5                	jne    801547 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801562:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801567:	c9                   	leave  
  801568:	c3                   	ret    

00801569 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801569:	55                   	push   %ebp
  80156a:	89 e5                	mov    %esp,%ebp
  80156c:	83 ec 04             	sub    $0x4,%esp
  80156f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801572:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801575:	eb 0d                	jmp    801584 <strfind+0x1b>
		if (*s == c)
  801577:	8b 45 08             	mov    0x8(%ebp),%eax
  80157a:	8a 00                	mov    (%eax),%al
  80157c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80157f:	74 0e                	je     80158f <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801581:	ff 45 08             	incl   0x8(%ebp)
  801584:	8b 45 08             	mov    0x8(%ebp),%eax
  801587:	8a 00                	mov    (%eax),%al
  801589:	84 c0                	test   %al,%al
  80158b:	75 ea                	jne    801577 <strfind+0xe>
  80158d:	eb 01                	jmp    801590 <strfind+0x27>
		if (*s == c)
			break;
  80158f:	90                   	nop
	return (char *) s;
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801593:	c9                   	leave  
  801594:	c3                   	ret    

00801595 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801595:	55                   	push   %ebp
  801596:	89 e5                	mov    %esp,%ebp
  801598:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80159b:	8b 45 08             	mov    0x8(%ebp),%eax
  80159e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8015a1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015a5:	76 63                	jbe    80160a <memset+0x75>
		uint64 data_block = c;
  8015a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015aa:	99                   	cltd   
  8015ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015ae:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8015b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b7:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8015bb:	c1 e0 08             	shl    $0x8,%eax
  8015be:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015c1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8015c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015c7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015ca:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015ce:	c1 e0 10             	shl    $0x10,%eax
  8015d1:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015d4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015da:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015dd:	89 c2                	mov    %eax,%edx
  8015df:	b8 00 00 00 00       	mov    $0x0,%eax
  8015e4:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015e7:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015ea:	eb 18                	jmp    801604 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015ec:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015ef:	8d 41 08             	lea    0x8(%ecx),%eax
  8015f2:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015fb:	89 01                	mov    %eax,(%ecx)
  8015fd:	89 51 04             	mov    %edx,0x4(%ecx)
  801600:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801604:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801608:	77 e2                	ja     8015ec <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80160a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80160e:	74 23                	je     801633 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801610:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801613:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801616:	eb 0e                	jmp    801626 <memset+0x91>
			*p8++ = (uint8)c;
  801618:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80161b:	8d 50 01             	lea    0x1(%eax),%edx
  80161e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801621:	8b 55 0c             	mov    0xc(%ebp),%edx
  801624:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801626:	8b 45 10             	mov    0x10(%ebp),%eax
  801629:	8d 50 ff             	lea    -0x1(%eax),%edx
  80162c:	89 55 10             	mov    %edx,0x10(%ebp)
  80162f:	85 c0                	test   %eax,%eax
  801631:	75 e5                	jne    801618 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801636:	c9                   	leave  
  801637:	c3                   	ret    

00801638 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801638:	55                   	push   %ebp
  801639:	89 e5                	mov    %esp,%ebp
  80163b:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80163e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801641:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80164a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80164e:	76 24                	jbe    801674 <memcpy+0x3c>
		while(n >= 8){
  801650:	eb 1c                	jmp    80166e <memcpy+0x36>
			*d64 = *s64;
  801652:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801655:	8b 50 04             	mov    0x4(%eax),%edx
  801658:	8b 00                	mov    (%eax),%eax
  80165a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80165d:	89 01                	mov    %eax,(%ecx)
  80165f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801662:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801666:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80166a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80166e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801672:	77 de                	ja     801652 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801674:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801678:	74 31                	je     8016ab <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80167a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801680:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801683:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801686:	eb 16                	jmp    80169e <memcpy+0x66>
			*d8++ = *s8++;
  801688:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168b:	8d 50 01             	lea    0x1(%eax),%edx
  80168e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801691:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801694:	8d 4a 01             	lea    0x1(%edx),%ecx
  801697:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80169a:	8a 12                	mov    (%edx),%dl
  80169c:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80169e:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016a4:	89 55 10             	mov    %edx,0x10(%ebp)
  8016a7:	85 c0                	test   %eax,%eax
  8016a9:	75 dd                	jne    801688 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8016ab:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016ae:	c9                   	leave  
  8016af:	c3                   	ret    

008016b0 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8016b0:	55                   	push   %ebp
  8016b1:	89 e5                	mov    %esp,%ebp
  8016b3:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8016b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8016bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8016c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016c8:	73 50                	jae    80171a <memmove+0x6a>
  8016ca:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d0:	01 d0                	add    %edx,%eax
  8016d2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016d5:	76 43                	jbe    80171a <memmove+0x6a>
		s += n;
  8016d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016da:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8016e0:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016e3:	eb 10                	jmp    8016f5 <memmove+0x45>
			*--d = *--s;
  8016e5:	ff 4d f8             	decl   -0x8(%ebp)
  8016e8:	ff 4d fc             	decl   -0x4(%ebp)
  8016eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ee:	8a 10                	mov    (%eax),%dl
  8016f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f3:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016fb:	89 55 10             	mov    %edx,0x10(%ebp)
  8016fe:	85 c0                	test   %eax,%eax
  801700:	75 e3                	jne    8016e5 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801702:	eb 23                	jmp    801727 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801704:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801707:	8d 50 01             	lea    0x1(%eax),%edx
  80170a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80170d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801710:	8d 4a 01             	lea    0x1(%edx),%ecx
  801713:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801716:	8a 12                	mov    (%edx),%dl
  801718:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80171a:	8b 45 10             	mov    0x10(%ebp),%eax
  80171d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801720:	89 55 10             	mov    %edx,0x10(%ebp)
  801723:	85 c0                	test   %eax,%eax
  801725:	75 dd                	jne    801704 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801727:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80172a:	c9                   	leave  
  80172b:	c3                   	ret    

0080172c <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80172c:	55                   	push   %ebp
  80172d:	89 e5                	mov    %esp,%ebp
  80172f:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801732:	8b 45 08             	mov    0x8(%ebp),%eax
  801735:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801738:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173b:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80173e:	eb 2a                	jmp    80176a <memcmp+0x3e>
		if (*s1 != *s2)
  801740:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801743:	8a 10                	mov    (%eax),%dl
  801745:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801748:	8a 00                	mov    (%eax),%al
  80174a:	38 c2                	cmp    %al,%dl
  80174c:	74 16                	je     801764 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80174e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801751:	8a 00                	mov    (%eax),%al
  801753:	0f b6 d0             	movzbl %al,%edx
  801756:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801759:	8a 00                	mov    (%eax),%al
  80175b:	0f b6 c0             	movzbl %al,%eax
  80175e:	29 c2                	sub    %eax,%edx
  801760:	89 d0                	mov    %edx,%eax
  801762:	eb 18                	jmp    80177c <memcmp+0x50>
		s1++, s2++;
  801764:	ff 45 fc             	incl   -0x4(%ebp)
  801767:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80176a:	8b 45 10             	mov    0x10(%ebp),%eax
  80176d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801770:	89 55 10             	mov    %edx,0x10(%ebp)
  801773:	85 c0                	test   %eax,%eax
  801775:	75 c9                	jne    801740 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801777:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80177c:	c9                   	leave  
  80177d:	c3                   	ret    

0080177e <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80177e:	55                   	push   %ebp
  80177f:	89 e5                	mov    %esp,%ebp
  801781:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801784:	8b 55 08             	mov    0x8(%ebp),%edx
  801787:	8b 45 10             	mov    0x10(%ebp),%eax
  80178a:	01 d0                	add    %edx,%eax
  80178c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80178f:	eb 15                	jmp    8017a6 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801791:	8b 45 08             	mov    0x8(%ebp),%eax
  801794:	8a 00                	mov    (%eax),%al
  801796:	0f b6 d0             	movzbl %al,%edx
  801799:	8b 45 0c             	mov    0xc(%ebp),%eax
  80179c:	0f b6 c0             	movzbl %al,%eax
  80179f:	39 c2                	cmp    %eax,%edx
  8017a1:	74 0d                	je     8017b0 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8017a3:	ff 45 08             	incl   0x8(%ebp)
  8017a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8017ac:	72 e3                	jb     801791 <memfind+0x13>
  8017ae:	eb 01                	jmp    8017b1 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8017b0:	90                   	nop
	return (void *) s;
  8017b1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
  8017b9:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8017bc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8017c3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017ca:	eb 03                	jmp    8017cf <strtol+0x19>
		s++;
  8017cc:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d2:	8a 00                	mov    (%eax),%al
  8017d4:	3c 20                	cmp    $0x20,%al
  8017d6:	74 f4                	je     8017cc <strtol+0x16>
  8017d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017db:	8a 00                	mov    (%eax),%al
  8017dd:	3c 09                	cmp    $0x9,%al
  8017df:	74 eb                	je     8017cc <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e4:	8a 00                	mov    (%eax),%al
  8017e6:	3c 2b                	cmp    $0x2b,%al
  8017e8:	75 05                	jne    8017ef <strtol+0x39>
		s++;
  8017ea:	ff 45 08             	incl   0x8(%ebp)
  8017ed:	eb 13                	jmp    801802 <strtol+0x4c>
	else if (*s == '-')
  8017ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f2:	8a 00                	mov    (%eax),%al
  8017f4:	3c 2d                	cmp    $0x2d,%al
  8017f6:	75 0a                	jne    801802 <strtol+0x4c>
		s++, neg = 1;
  8017f8:	ff 45 08             	incl   0x8(%ebp)
  8017fb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801802:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801806:	74 06                	je     80180e <strtol+0x58>
  801808:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80180c:	75 20                	jne    80182e <strtol+0x78>
  80180e:	8b 45 08             	mov    0x8(%ebp),%eax
  801811:	8a 00                	mov    (%eax),%al
  801813:	3c 30                	cmp    $0x30,%al
  801815:	75 17                	jne    80182e <strtol+0x78>
  801817:	8b 45 08             	mov    0x8(%ebp),%eax
  80181a:	40                   	inc    %eax
  80181b:	8a 00                	mov    (%eax),%al
  80181d:	3c 78                	cmp    $0x78,%al
  80181f:	75 0d                	jne    80182e <strtol+0x78>
		s += 2, base = 16;
  801821:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801825:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80182c:	eb 28                	jmp    801856 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80182e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801832:	75 15                	jne    801849 <strtol+0x93>
  801834:	8b 45 08             	mov    0x8(%ebp),%eax
  801837:	8a 00                	mov    (%eax),%al
  801839:	3c 30                	cmp    $0x30,%al
  80183b:	75 0c                	jne    801849 <strtol+0x93>
		s++, base = 8;
  80183d:	ff 45 08             	incl   0x8(%ebp)
  801840:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801847:	eb 0d                	jmp    801856 <strtol+0xa0>
	else if (base == 0)
  801849:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80184d:	75 07                	jne    801856 <strtol+0xa0>
		base = 10;
  80184f:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801856:	8b 45 08             	mov    0x8(%ebp),%eax
  801859:	8a 00                	mov    (%eax),%al
  80185b:	3c 2f                	cmp    $0x2f,%al
  80185d:	7e 19                	jle    801878 <strtol+0xc2>
  80185f:	8b 45 08             	mov    0x8(%ebp),%eax
  801862:	8a 00                	mov    (%eax),%al
  801864:	3c 39                	cmp    $0x39,%al
  801866:	7f 10                	jg     801878 <strtol+0xc2>
			dig = *s - '0';
  801868:	8b 45 08             	mov    0x8(%ebp),%eax
  80186b:	8a 00                	mov    (%eax),%al
  80186d:	0f be c0             	movsbl %al,%eax
  801870:	83 e8 30             	sub    $0x30,%eax
  801873:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801876:	eb 42                	jmp    8018ba <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801878:	8b 45 08             	mov    0x8(%ebp),%eax
  80187b:	8a 00                	mov    (%eax),%al
  80187d:	3c 60                	cmp    $0x60,%al
  80187f:	7e 19                	jle    80189a <strtol+0xe4>
  801881:	8b 45 08             	mov    0x8(%ebp),%eax
  801884:	8a 00                	mov    (%eax),%al
  801886:	3c 7a                	cmp    $0x7a,%al
  801888:	7f 10                	jg     80189a <strtol+0xe4>
			dig = *s - 'a' + 10;
  80188a:	8b 45 08             	mov    0x8(%ebp),%eax
  80188d:	8a 00                	mov    (%eax),%al
  80188f:	0f be c0             	movsbl %al,%eax
  801892:	83 e8 57             	sub    $0x57,%eax
  801895:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801898:	eb 20                	jmp    8018ba <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80189a:	8b 45 08             	mov    0x8(%ebp),%eax
  80189d:	8a 00                	mov    (%eax),%al
  80189f:	3c 40                	cmp    $0x40,%al
  8018a1:	7e 39                	jle    8018dc <strtol+0x126>
  8018a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a6:	8a 00                	mov    (%eax),%al
  8018a8:	3c 5a                	cmp    $0x5a,%al
  8018aa:	7f 30                	jg     8018dc <strtol+0x126>
			dig = *s - 'A' + 10;
  8018ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8018af:	8a 00                	mov    (%eax),%al
  8018b1:	0f be c0             	movsbl %al,%eax
  8018b4:	83 e8 37             	sub    $0x37,%eax
  8018b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8018ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018bd:	3b 45 10             	cmp    0x10(%ebp),%eax
  8018c0:	7d 19                	jge    8018db <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8018c2:	ff 45 08             	incl   0x8(%ebp)
  8018c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018c8:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018cc:	89 c2                	mov    %eax,%edx
  8018ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018d1:	01 d0                	add    %edx,%eax
  8018d3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018d6:	e9 7b ff ff ff       	jmp    801856 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018db:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018dc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018e0:	74 08                	je     8018ea <strtol+0x134>
		*endptr = (char *) s;
  8018e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e5:	8b 55 08             	mov    0x8(%ebp),%edx
  8018e8:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018ea:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018ee:	74 07                	je     8018f7 <strtol+0x141>
  8018f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018f3:	f7 d8                	neg    %eax
  8018f5:	eb 03                	jmp    8018fa <strtol+0x144>
  8018f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018fa:	c9                   	leave  
  8018fb:	c3                   	ret    

008018fc <ltostr>:

void
ltostr(long value, char *str)
{
  8018fc:	55                   	push   %ebp
  8018fd:	89 e5                	mov    %esp,%ebp
  8018ff:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801902:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801909:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801910:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801914:	79 13                	jns    801929 <ltostr+0x2d>
	{
		neg = 1;
  801916:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80191d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801920:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801923:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801926:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801929:	8b 45 08             	mov    0x8(%ebp),%eax
  80192c:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801931:	99                   	cltd   
  801932:	f7 f9                	idiv   %ecx
  801934:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801937:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80193a:	8d 50 01             	lea    0x1(%eax),%edx
  80193d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801940:	89 c2                	mov    %eax,%edx
  801942:	8b 45 0c             	mov    0xc(%ebp),%eax
  801945:	01 d0                	add    %edx,%eax
  801947:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80194a:	83 c2 30             	add    $0x30,%edx
  80194d:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80194f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801952:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801957:	f7 e9                	imul   %ecx
  801959:	c1 fa 02             	sar    $0x2,%edx
  80195c:	89 c8                	mov    %ecx,%eax
  80195e:	c1 f8 1f             	sar    $0x1f,%eax
  801961:	29 c2                	sub    %eax,%edx
  801963:	89 d0                	mov    %edx,%eax
  801965:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801968:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80196c:	75 bb                	jne    801929 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80196e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801975:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801978:	48                   	dec    %eax
  801979:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80197c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801980:	74 3d                	je     8019bf <ltostr+0xc3>
		start = 1 ;
  801982:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801989:	eb 34                	jmp    8019bf <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80198b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80198e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801991:	01 d0                	add    %edx,%eax
  801993:	8a 00                	mov    (%eax),%al
  801995:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801998:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80199b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80199e:	01 c2                	add    %eax,%edx
  8019a0:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8019a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a6:	01 c8                	add    %ecx,%eax
  8019a8:	8a 00                	mov    (%eax),%al
  8019aa:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8019ac:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8019af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b2:	01 c2                	add    %eax,%edx
  8019b4:	8a 45 eb             	mov    -0x15(%ebp),%al
  8019b7:	88 02                	mov    %al,(%edx)
		start++ ;
  8019b9:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8019bc:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8019bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019c5:	7c c4                	jl     80198b <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8019c7:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019cd:	01 d0                	add    %edx,%eax
  8019cf:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019d2:	90                   	nop
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
  8019d8:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019db:	ff 75 08             	pushl  0x8(%ebp)
  8019de:	e8 c4 f9 ff ff       	call   8013a7 <strlen>
  8019e3:	83 c4 04             	add    $0x4,%esp
  8019e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019e9:	ff 75 0c             	pushl  0xc(%ebp)
  8019ec:	e8 b6 f9 ff ff       	call   8013a7 <strlen>
  8019f1:	83 c4 04             	add    $0x4,%esp
  8019f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019f7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019fe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a05:	eb 17                	jmp    801a1e <strcconcat+0x49>
		final[s] = str1[s] ;
  801a07:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a0a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a0d:	01 c2                	add    %eax,%edx
  801a0f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a12:	8b 45 08             	mov    0x8(%ebp),%eax
  801a15:	01 c8                	add    %ecx,%eax
  801a17:	8a 00                	mov    (%eax),%al
  801a19:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a1b:	ff 45 fc             	incl   -0x4(%ebp)
  801a1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a21:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a24:	7c e1                	jl     801a07 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a26:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a2d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a34:	eb 1f                	jmp    801a55 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a36:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a39:	8d 50 01             	lea    0x1(%eax),%edx
  801a3c:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a3f:	89 c2                	mov    %eax,%edx
  801a41:	8b 45 10             	mov    0x10(%ebp),%eax
  801a44:	01 c2                	add    %eax,%edx
  801a46:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4c:	01 c8                	add    %ecx,%eax
  801a4e:	8a 00                	mov    (%eax),%al
  801a50:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a52:	ff 45 f8             	incl   -0x8(%ebp)
  801a55:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a58:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a5b:	7c d9                	jl     801a36 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a5d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a60:	8b 45 10             	mov    0x10(%ebp),%eax
  801a63:	01 d0                	add    %edx,%eax
  801a65:	c6 00 00             	movb   $0x0,(%eax)
}
  801a68:	90                   	nop
  801a69:	c9                   	leave  
  801a6a:	c3                   	ret    

00801a6b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a6b:	55                   	push   %ebp
  801a6c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a6e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a71:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a77:	8b 45 14             	mov    0x14(%ebp),%eax
  801a7a:	8b 00                	mov    (%eax),%eax
  801a7c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a83:	8b 45 10             	mov    0x10(%ebp),%eax
  801a86:	01 d0                	add    %edx,%eax
  801a88:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a8e:	eb 0c                	jmp    801a9c <strsplit+0x31>
			*string++ = 0;
  801a90:	8b 45 08             	mov    0x8(%ebp),%eax
  801a93:	8d 50 01             	lea    0x1(%eax),%edx
  801a96:	89 55 08             	mov    %edx,0x8(%ebp)
  801a99:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9f:	8a 00                	mov    (%eax),%al
  801aa1:	84 c0                	test   %al,%al
  801aa3:	74 18                	je     801abd <strsplit+0x52>
  801aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa8:	8a 00                	mov    (%eax),%al
  801aaa:	0f be c0             	movsbl %al,%eax
  801aad:	50                   	push   %eax
  801aae:	ff 75 0c             	pushl  0xc(%ebp)
  801ab1:	e8 83 fa ff ff       	call   801539 <strchr>
  801ab6:	83 c4 08             	add    $0x8,%esp
  801ab9:	85 c0                	test   %eax,%eax
  801abb:	75 d3                	jne    801a90 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801abd:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac0:	8a 00                	mov    (%eax),%al
  801ac2:	84 c0                	test   %al,%al
  801ac4:	74 5a                	je     801b20 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801ac6:	8b 45 14             	mov    0x14(%ebp),%eax
  801ac9:	8b 00                	mov    (%eax),%eax
  801acb:	83 f8 0f             	cmp    $0xf,%eax
  801ace:	75 07                	jne    801ad7 <strsplit+0x6c>
		{
			return 0;
  801ad0:	b8 00 00 00 00       	mov    $0x0,%eax
  801ad5:	eb 66                	jmp    801b3d <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801ad7:	8b 45 14             	mov    0x14(%ebp),%eax
  801ada:	8b 00                	mov    (%eax),%eax
  801adc:	8d 48 01             	lea    0x1(%eax),%ecx
  801adf:	8b 55 14             	mov    0x14(%ebp),%edx
  801ae2:	89 0a                	mov    %ecx,(%edx)
  801ae4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aeb:	8b 45 10             	mov    0x10(%ebp),%eax
  801aee:	01 c2                	add    %eax,%edx
  801af0:	8b 45 08             	mov    0x8(%ebp),%eax
  801af3:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801af5:	eb 03                	jmp    801afa <strsplit+0x8f>
			string++;
  801af7:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801afa:	8b 45 08             	mov    0x8(%ebp),%eax
  801afd:	8a 00                	mov    (%eax),%al
  801aff:	84 c0                	test   %al,%al
  801b01:	74 8b                	je     801a8e <strsplit+0x23>
  801b03:	8b 45 08             	mov    0x8(%ebp),%eax
  801b06:	8a 00                	mov    (%eax),%al
  801b08:	0f be c0             	movsbl %al,%eax
  801b0b:	50                   	push   %eax
  801b0c:	ff 75 0c             	pushl  0xc(%ebp)
  801b0f:	e8 25 fa ff ff       	call   801539 <strchr>
  801b14:	83 c4 08             	add    $0x8,%esp
  801b17:	85 c0                	test   %eax,%eax
  801b19:	74 dc                	je     801af7 <strsplit+0x8c>
			string++;
	}
  801b1b:	e9 6e ff ff ff       	jmp    801a8e <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b20:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b21:	8b 45 14             	mov    0x14(%ebp),%eax
  801b24:	8b 00                	mov    (%eax),%eax
  801b26:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b2d:	8b 45 10             	mov    0x10(%ebp),%eax
  801b30:	01 d0                	add    %edx,%eax
  801b32:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b38:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b3d:	c9                   	leave  
  801b3e:	c3                   	ret    

00801b3f <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b3f:	55                   	push   %ebp
  801b40:	89 e5                	mov    %esp,%ebp
  801b42:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b45:	8b 45 08             	mov    0x8(%ebp),%eax
  801b48:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b4b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b52:	eb 4a                	jmp    801b9e <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b54:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b57:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5a:	01 c2                	add    %eax,%edx
  801b5c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b62:	01 c8                	add    %ecx,%eax
  801b64:	8a 00                	mov    (%eax),%al
  801b66:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b68:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6e:	01 d0                	add    %edx,%eax
  801b70:	8a 00                	mov    (%eax),%al
  801b72:	3c 40                	cmp    $0x40,%al
  801b74:	7e 25                	jle    801b9b <str2lower+0x5c>
  801b76:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b79:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b7c:	01 d0                	add    %edx,%eax
  801b7e:	8a 00                	mov    (%eax),%al
  801b80:	3c 5a                	cmp    $0x5a,%al
  801b82:	7f 17                	jg     801b9b <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b84:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b87:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8a:	01 d0                	add    %edx,%eax
  801b8c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b8f:	8b 55 08             	mov    0x8(%ebp),%edx
  801b92:	01 ca                	add    %ecx,%edx
  801b94:	8a 12                	mov    (%edx),%dl
  801b96:	83 c2 20             	add    $0x20,%edx
  801b99:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b9b:	ff 45 fc             	incl   -0x4(%ebp)
  801b9e:	ff 75 0c             	pushl  0xc(%ebp)
  801ba1:	e8 01 f8 ff ff       	call   8013a7 <strlen>
  801ba6:	83 c4 04             	add    $0x4,%esp
  801ba9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801bac:	7f a6                	jg     801b54 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801bae:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bb1:	c9                   	leave  
  801bb2:	c3                   	ret    

00801bb3 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801bb3:	55                   	push   %ebp
  801bb4:	89 e5                	mov    %esp,%ebp
  801bb6:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801bb9:	a1 08 40 80 00       	mov    0x804008,%eax
  801bbe:	85 c0                	test   %eax,%eax
  801bc0:	74 2d                	je     801bef <uheap_init+0x3c>
	{
		buddy_init();
  801bc2:	e8 e8 0c 00 00       	call   8028af <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bc7:	e8 92 0b 00 00       	call   80275e <sys_get_uheap_strategy>
  801bcc:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801bd1:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801bd8:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bdb:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801be2:	00 00 80 
		__firstTimeFlag = 0;
  801be5:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801bec:	00 00 00 
	}
}
  801bef:	90                   	nop
  801bf0:	c9                   	leave  
  801bf1:	c3                   	ret    

00801bf2 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801bf2:	55                   	push   %ebp
  801bf3:	89 e5                	mov    %esp,%ebp
  801bf5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801bf8:	83 ec 0c             	sub    $0xc,%esp
  801bfb:	68 00 10 00 00       	push   $0x1000
  801c00:	e8 52 01 00 00       	call   801d57 <malloc>
  801c05:	83 c4 10             	add    $0x10,%esp
  801c08:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801c0b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c0f:	75 0a                	jne    801c1b <create_buddy_space+0x29>
			return NULL;
  801c11:	b8 00 00 00 00       	mov    $0x0,%eax
  801c16:	e9 9f 00 00 00       	jmp    801cba <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801c1b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c1e:	a1 20 41 80 00       	mov    0x804120,%eax
  801c23:	29 c2                	sub    %eax,%edx
  801c25:	89 d0                	mov    %edx,%eax
  801c27:	c1 e8 0c             	shr    $0xc,%eax
  801c2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801c2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c30:	01 c0                	add    %eax,%eax
  801c32:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801c39:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801c3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c40:	05 00 08 00 00       	add    $0x800,%eax
  801c45:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801c48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c4b:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801c4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c51:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801c55:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c59:	75 14                	jne    801c6f <create_buddy_space+0x7d>
  801c5b:	83 ec 04             	sub    $0x4,%esp
  801c5e:	68 48 3b 80 00       	push   $0x803b48
  801c63:	6a 2f                	push   $0x2f
  801c65:	68 6b 3b 80 00       	push   $0x803b6b
  801c6a:	e8 91 ed ff ff       	call   800a00 <_panic>
  801c6f:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801c75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c78:	89 50 02             	mov    %edx,0x2(%eax)
  801c7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c7e:	8b 40 02             	mov    0x2(%eax),%eax
  801c81:	85 c0                	test   %eax,%eax
  801c83:	74 0d                	je     801c92 <create_buddy_space+0xa0>
  801c85:	a1 10 41 80 00       	mov    0x804110,%eax
  801c8a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c8d:	89 50 06             	mov    %edx,0x6(%eax)
  801c90:	eb 08                	jmp    801c9a <create_buddy_space+0xa8>
  801c92:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c95:	a3 14 41 80 00       	mov    %eax,0x804114
  801c9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c9d:	a3 10 41 80 00       	mov    %eax,0x804110
  801ca2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ca5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801cac:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801cb1:	40                   	inc    %eax
  801cb2:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801cb7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801cba:	c9                   	leave  
  801cbb:	c3                   	ret    

00801cbc <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801cbc:	55                   	push   %ebp
  801cbd:	89 e5                	mov    %esp,%ebp
  801cbf:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801cc8:	a1 20 41 80 00       	mov    0x804120,%eax
  801ccd:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801cd0:	72 16                	jb     801ce8 <delete_buddy_space+0x2c>
  801cd2:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801cd7:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801cda:	73 0c                	jae    801ce8 <delete_buddy_space+0x2c>
  801cdc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cdf:	25 ff 0f 00 00       	and    $0xfff,%eax
  801ce4:	85 c0                	test   %eax,%eax
  801ce6:	74 14                	je     801cfc <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801ce8:	ff 75 f4             	pushl  -0xc(%ebp)
  801ceb:	68 78 3b 80 00       	push   $0x803b78
  801cf0:	6a 3e                	push   $0x3e
  801cf2:	68 6b 3b 80 00       	push   $0x803b6b
  801cf7:	e8 04 ed ff ff       	call   800a00 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801cfc:	a1 20 41 80 00       	mov    0x804120,%eax
  801d01:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d04:	29 c2                	sub    %eax,%edx
  801d06:	89 d0                	mov    %edx,%eax
  801d08:	c1 e8 0c             	shr    $0xc,%eax
  801d0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801d0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d11:	01 c0                	add    %eax,%eax
  801d13:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d1a:	c1 e8 1c             	shr    $0x1c,%eax
  801d1d:	83 f8 02             	cmp    $0x2,%eax
  801d20:	74 14                	je     801d36 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801d22:	ff 75 f4             	pushl  -0xc(%ebp)
  801d25:	68 a4 3b 80 00       	push   $0x803ba4
  801d2a:	6a 41                	push   $0x41
  801d2c:	68 6b 3b 80 00       	push   $0x803b6b
  801d31:	e8 ca ec ff ff       	call   800a00 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801d36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d39:	01 c0                	add    %eax,%eax
  801d3b:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801d42:	01 00 00 10 
		free(va);
  801d46:	83 ec 0c             	sub    $0xc,%esp
  801d49:	ff 75 08             	pushl  0x8(%ebp)
  801d4c:	e8 8e 02 00 00       	call   801fdf <free>
  801d51:	83 c4 10             	add    $0x10,%esp
}
  801d54:	90                   	nop
  801d55:	c9                   	leave  
  801d56:	c3                   	ret    

00801d57 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d57:	55                   	push   %ebp
  801d58:	89 e5                	mov    %esp,%ebp
  801d5a:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d5d:	e8 51 fe ff ff       	call   801bb3 <uheap_init>
	if (size == 0) return NULL ;
  801d62:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d66:	75 0a                	jne    801d72 <malloc+0x1b>
  801d68:	b8 00 00 00 00       	mov    $0x0,%eax
  801d6d:	e9 6b 02 00 00       	jmp    801fdd <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801d72:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801d79:	77 13                	ja     801d8e <malloc+0x37>
			return alloc_block(size);
  801d7b:	83 ec 0c             	sub    $0xc,%esp
  801d7e:	ff 75 08             	pushl  0x8(%ebp)
  801d81:	e8 e4 0b 00 00       	call   80296a <alloc_block>
  801d86:	83 c4 10             	add    $0x10,%esp
  801d89:	e9 4f 02 00 00       	jmp    801fdd <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801d8e:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d95:	76 0a                	jbe    801da1 <malloc+0x4a>
			return NULL;
  801d97:	b8 00 00 00 00       	mov    $0x0,%eax
  801d9c:	e9 3c 02 00 00       	jmp    801fdd <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801da1:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801da8:	8b 55 08             	mov    0x8(%ebp),%edx
  801dab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801dae:	01 d0                	add    %edx,%eax
  801db0:	48                   	dec    %eax
  801db1:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801db4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801db7:	ba 00 00 00 00       	mov    $0x0,%edx
  801dbc:	f7 75 d4             	divl   -0x2c(%ebp)
  801dbf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801dc2:	29 d0                	sub    %edx,%eax
  801dc4:	c1 e8 0c             	shr    $0xc,%eax
  801dc7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801dca:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801dd1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801dd4:	01 c0                	add    %eax,%eax
  801dd6:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801dd9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801ddc:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801de3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801de6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801ded:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801df4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801dfb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801e02:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801e09:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801e10:	eb 64                	jmp    801e76 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801e12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e15:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801e1a:	01 c0                	add    %eax,%eax
  801e1c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e23:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801e28:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801e2b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e2e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e31:	75 0e                	jne    801e41 <malloc+0xea>
			{
				exLink = cur;
  801e33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e36:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801e39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e3c:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801e3f:	eb 3b                	jmp    801e7c <malloc+0x125>
			}
			if (len > wLen)
  801e41:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e44:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801e47:	76 12                	jbe    801e5b <malloc+0x104>
			{
				wLen = len;
  801e49:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e4c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801e4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e52:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801e55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e58:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801e5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801e61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e64:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801e69:	01 c0                	add    %eax,%eax
  801e6b:	40                   	inc    %eax
  801e6c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e73:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  801e76:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e7a:	75 96                	jne    801e12 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801e7c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e80:	74 4f                	je     801ed1 <malloc+0x17a>
		{
			idx = exLink - 1;
  801e82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e85:	48                   	dec    %eax
  801e86:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  801e89:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801e8d:	75 1c                	jne    801eab <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801e8f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e92:	01 c0                	add    %eax,%eax
  801e94:	40                   	inc    %eax
  801e95:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801e9c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801e9f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801ea6:	e9 e2 00 00 00       	jmp    801f8d <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  801eab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eae:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801eb3:	01 c0                	add    %eax,%eax
  801eb5:	8d 50 01             	lea    0x1(%eax),%edx
  801eb8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ebb:	01 c0                	add    %eax,%eax
  801ebd:	40                   	inc    %eax
  801ebe:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ec5:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801ecc:	e9 bc 00 00 00       	jmp    801f8d <malloc+0x236>
		}
		else if (wLen > need)
  801ed1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ed4:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ed7:	76 77                	jbe    801f50 <malloc+0x1f9>
		{
			idx = wLink - 1;
  801ed9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801edc:	48                   	dec    %eax
  801edd:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801ee0:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801ee3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ee6:	01 d0                	add    %edx,%eax
  801ee8:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  801eeb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801eee:	01 c0                	add    %eax,%eax
  801ef0:	89 c2                	mov    %eax,%edx
  801ef2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ef5:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801ef8:	0d 00 00 00 30       	or     $0x30000000,%eax
  801efd:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801f04:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801f07:	01 c0                	add    %eax,%eax
  801f09:	8d 50 01             	lea    0x1(%eax),%edx
  801f0c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f0f:	01 c0                	add    %eax,%eax
  801f11:	40                   	inc    %eax
  801f12:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f19:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801f20:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801f24:	75 12                	jne    801f38 <malloc+0x1e1>
				__uhm[head] = r + 1;
  801f26:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801f29:	8d 50 01             	lea    0x1(%eax),%edx
  801f2c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801f2f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801f36:	eb 55                	jmp    801f8d <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801f38:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f3b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801f40:	01 c0                	add    %eax,%eax
  801f42:	40                   	inc    %eax
  801f43:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801f46:	42                   	inc    %edx
  801f47:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801f4e:	eb 3d                	jmp    801f8d <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801f50:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801f56:	a1 20 41 80 00       	mov    0x804120,%eax
  801f5b:	29 c2                	sub    %eax,%edx
  801f5d:	89 d0                	mov    %edx,%eax
  801f5f:	c1 e8 0c             	shr    $0xc,%eax
  801f62:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801f65:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801f68:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f6b:	01 d0                	add    %edx,%eax
  801f6d:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f70:	76 07                	jbe    801f79 <malloc+0x222>
				return NULL;
  801f72:	b8 00 00 00 00       	mov    $0x0,%eax
  801f77:	eb 64                	jmp    801fdd <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  801f79:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f7c:	c1 e0 0c             	shl    $0xc,%eax
  801f7f:	89 c2                	mov    %eax,%edx
  801f81:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801f86:	01 d0                	add    %edx,%eax
  801f88:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801f8d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f90:	01 c0                	add    %eax,%eax
  801f92:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801f95:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801f9b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801fa2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fa5:	01 c0                	add    %eax,%eax
  801fa7:	40                   	inc    %eax
  801fa8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801faf:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801fb3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fb6:	c1 e0 0c             	shl    $0xc,%eax
  801fb9:	89 c2                	mov    %eax,%edx
  801fbb:	a1 20 41 80 00       	mov    0x804120,%eax
  801fc0:	01 d0                	add    %edx,%eax
  801fc2:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  801fc5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fc8:	c1 e0 0c             	shl    $0xc,%eax
  801fcb:	83 ec 08             	sub    $0x8,%esp
  801fce:	50                   	push   %eax
  801fcf:	ff 75 b8             	pushl  -0x48(%ebp)
  801fd2:	e8 bc 08 00 00       	call   802893 <sys_allocate_user_mem>
  801fd7:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  801fda:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  801fdd:	c9                   	leave  
  801fde:	c3                   	ret    

00801fdf <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fdf:	55                   	push   %ebp
  801fe0:	89 e5                	mov    %esp,%ebp
  801fe2:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  801feb:	a1 20 41 80 00       	mov    0x804120,%eax
  801ff0:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801ff3:	72 0a                	jb     801fff <free+0x20>
  801ff5:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801ffa:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801ffd:	72 17                	jb     802016 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801fff:	ff 75 d4             	pushl  -0x2c(%ebp)
  802002:	68 d8 3b 80 00       	push   $0x803bd8
  802007:	68 a8 00 00 00       	push   $0xa8
  80200c:	68 6b 3b 80 00       	push   $0x803b6b
  802011:	e8 ea e9 ff ff       	call   800a00 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  802016:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802019:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80201c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80201f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802024:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  802027:	a1 20 41 80 00       	mov    0x804120,%eax
  80202c:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80202f:	29 c2                	sub    %eax,%edx
  802031:	89 d0                	mov    %edx,%eax
  802033:	c1 e8 0c             	shr    $0xc,%eax
  802036:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  802039:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80203c:	01 c0                	add    %eax,%eax
  80203e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802045:	c1 e8 1c             	shr    $0x1c,%eax
  802048:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  80204b:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  80204f:	75 1b                	jne    80206c <free+0x8d>
  802051:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802054:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802057:	74 13                	je     80206c <free+0x8d>
		{
			free_block(virtual_address);
  802059:	83 ec 0c             	sub    $0xc,%esp
  80205c:	ff 75 08             	pushl  0x8(%ebp)
  80205f:	e8 d5 0b 00 00       	call   802c39 <free_block>
  802064:	83 c4 10             	add    $0x10,%esp
			return;
  802067:	e9 58 02 00 00       	jmp    8022c4 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  80206c:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  802070:	75 08                	jne    80207a <free+0x9b>
  802072:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802075:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802078:	74 17                	je     802091 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  80207a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80207d:	68 d8 3b 80 00       	push   $0x803bd8
  802082:	68 b4 00 00 00       	push   $0xb4
  802087:	68 6b 3b 80 00       	push   $0x803b6b
  80208c:	e8 6f e9 ff ff       	call   800a00 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  802091:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802094:	01 c0                	add    %eax,%eax
  802096:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80209d:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8020a2:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  8020a5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8020a8:	c1 e0 0c             	shl    $0xc,%eax
  8020ab:	83 ec 08             	sub    $0x8,%esp
  8020ae:	50                   	push   %eax
  8020af:	ff 75 d4             	pushl  -0x2c(%ebp)
  8020b2:	e8 c0 07 00 00       	call   802877 <sys_free_user_mem>
  8020b7:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8020ba:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  8020c1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8020c4:	01 c0                	add    %eax,%eax
  8020c6:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8020c9:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8020cf:	a1 20 41 80 00       	mov    0x804120,%eax
  8020d4:	29 c2                	sub    %eax,%edx
  8020d6:	89 d0                	mov    %edx,%eax
  8020d8:	c1 e8 0c             	shr    $0xc,%eax
  8020db:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  8020de:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8020e5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8020ec:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8020ef:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020f6:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8020f9:	eb 21                	jmp    80211c <free+0x13d>
		{
			pp = prv;
  8020fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  802101:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802104:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  802107:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80210a:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80210f:	01 c0                	add    %eax,%eax
  802111:	40                   	inc    %eax
  802112:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802119:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  80211c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802120:	74 09                	je     80212b <free+0x14c>
  802122:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802125:	48                   	dec    %eax
  802126:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802129:	72 d0                	jb     8020fb <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  80212b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80212e:	01 c0                	add    %eax,%eax
  802130:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802137:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  80213b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80213e:	01 c0                	add    %eax,%eax
  802140:	40                   	inc    %eax
  802141:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802148:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  80214c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80214f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802152:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802155:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802158:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80215b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80215e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802161:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  802164:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802168:	74 6b                	je     8021d5 <free+0x1f6>
  80216a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80216d:	8d 48 ff             	lea    -0x1(%eax),%ecx
  802170:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802173:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802176:	01 d0                	add    %edx,%eax
  802178:	39 c1                	cmp    %eax,%ecx
  80217a:	75 59                	jne    8021d5 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80217c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80217f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802184:	01 c0                	add    %eax,%eax
  802186:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80218d:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802192:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  802195:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802198:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80219d:	01 c0                	add    %eax,%eax
  80219f:	40                   	inc    %eax
  8021a0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021a7:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  8021aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021ad:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021b2:	01 c0                	add    %eax,%eax
  8021b4:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021bb:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  8021bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021c2:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021c7:	01 c0                	add    %eax,%eax
  8021c9:	40                   	inc    %eax
  8021ca:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021d1:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  8021d5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8021d9:	74 44                	je     80221f <free+0x240>
  8021db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021de:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021e3:	01 c0                	add    %eax,%eax
  8021e5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021ec:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8021f1:	89 c2                	mov    %eax,%edx
  8021f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021f6:	01 d0                	add    %edx,%eax
  8021f8:	48                   	dec    %eax
  8021f9:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8021fc:	75 21                	jne    80221f <free+0x240>
		{
			start = prv - 1;
  8021fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802201:	48                   	dec    %eax
  802202:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  802205:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802208:	01 c0                	add    %eax,%eax
  80220a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802211:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802216:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  802219:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80221c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  80221f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802222:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802225:	01 d0                	add    %edx,%eax
  802227:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  80222a:	75 3e                	jne    80226a <free+0x28b>
		{
			__uhm[2 * start] = 0;
  80222c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80222f:	01 c0                	add    %eax,%eax
  802231:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802238:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  80223c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80223f:	01 c0                	add    %eax,%eax
  802241:	40                   	inc    %eax
  802242:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802249:	00 00 00 00 
			link = 0;
  80224d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  802254:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802257:	c1 e0 0c             	shl    $0xc,%eax
  80225a:	89 c2                	mov    %eax,%edx
  80225c:	a1 20 41 80 00       	mov    0x804120,%eax
  802261:	01 d0                	add    %edx,%eax
  802263:	a3 4c 40 80 00       	mov    %eax,0x80404c
  802268:	eb 2e                	jmp    802298 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  80226a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80226d:	01 c0                	add    %eax,%eax
  80226f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802272:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  802278:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  80227f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802282:	01 c0                	add    %eax,%eax
  802284:	8d 50 01             	lea    0x1(%eax),%edx
  802287:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80228a:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  802291:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802294:	40                   	inc    %eax
  802295:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  802298:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80229c:	75 0f                	jne    8022ad <free+0x2ce>
			__uhm[head] = link;
  80229e:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8022a1:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8022a4:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8022ab:	eb 17                	jmp    8022c4 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  8022ad:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8022b0:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8022b5:	01 c0                	add    %eax,%eax
  8022b7:	8d 50 01             	lea    0x1(%eax),%edx
  8022ba:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8022bd:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  8022c4:	c9                   	leave  
  8022c5:	c3                   	ret    

008022c6 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022c6:	55                   	push   %ebp
  8022c7:	89 e5                	mov    %esp,%ebp
  8022c9:	83 ec 18             	sub    $0x18,%esp
  8022cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8022cf:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022d2:	e8 dc f8 ff ff       	call   801bb3 <uheap_init>
	if (size == 0) return NULL ;
  8022d7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022db:	75 07                	jne    8022e4 <smalloc+0x1e>
  8022dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e2:	eb 17                	jmp    8022fb <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8022e4:	83 ec 04             	sub    $0x4,%esp
  8022e7:	68 fc 3b 80 00       	push   $0x803bfc
  8022ec:	68 fa 00 00 00       	push   $0xfa
  8022f1:	68 6b 3b 80 00       	push   $0x803b6b
  8022f6:	e8 05 e7 ff ff       	call   800a00 <_panic>
}
  8022fb:	c9                   	leave  
  8022fc:	c3                   	ret    

008022fd <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022fd:	55                   	push   %ebp
  8022fe:	89 e5                	mov    %esp,%ebp
  802300:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802303:	e8 ab f8 ff ff       	call   801bb3 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  802308:	83 ec 04             	sub    $0x4,%esp
  80230b:	68 24 3c 80 00       	push   $0x803c24
  802310:	68 0a 01 00 00       	push   $0x10a
  802315:	68 6b 3b 80 00       	push   $0x803b6b
  80231a:	e8 e1 e6 ff ff       	call   800a00 <_panic>

0080231f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80231f:	55                   	push   %ebp
  802320:	89 e5                	mov    %esp,%ebp
  802322:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802325:	83 ec 04             	sub    $0x4,%esp
  802328:	68 48 3c 80 00       	push   $0x803c48
  80232d:	68 19 01 00 00       	push   $0x119
  802332:	68 6b 3b 80 00       	push   $0x803b6b
  802337:	e8 c4 e6 ff ff       	call   800a00 <_panic>

0080233c <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80233c:	55                   	push   %ebp
  80233d:	89 e5                	mov    %esp,%ebp
  80233f:	57                   	push   %edi
  802340:	56                   	push   %esi
  802341:	53                   	push   %ebx
  802342:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802345:	8b 45 08             	mov    0x8(%ebp),%eax
  802348:	8b 55 0c             	mov    0xc(%ebp),%edx
  80234b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80234e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802351:	8b 7d 18             	mov    0x18(%ebp),%edi
  802354:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802357:	cd 30                	int    $0x30
  802359:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80235c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80235f:	83 c4 10             	add    $0x10,%esp
  802362:	5b                   	pop    %ebx
  802363:	5e                   	pop    %esi
  802364:	5f                   	pop    %edi
  802365:	5d                   	pop    %ebp
  802366:	c3                   	ret    

00802367 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802367:	55                   	push   %ebp
  802368:	89 e5                	mov    %esp,%ebp
  80236a:	83 ec 04             	sub    $0x4,%esp
  80236d:	8b 45 10             	mov    0x10(%ebp),%eax
  802370:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802373:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802376:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80237a:	8b 45 08             	mov    0x8(%ebp),%eax
  80237d:	6a 00                	push   $0x0
  80237f:	51                   	push   %ecx
  802380:	52                   	push   %edx
  802381:	ff 75 0c             	pushl  0xc(%ebp)
  802384:	50                   	push   %eax
  802385:	6a 00                	push   $0x0
  802387:	e8 b0 ff ff ff       	call   80233c <syscall>
  80238c:	83 c4 18             	add    $0x18,%esp
}
  80238f:	90                   	nop
  802390:	c9                   	leave  
  802391:	c3                   	ret    

00802392 <sys_cgetc>:

int
sys_cgetc(void)
{
  802392:	55                   	push   %ebp
  802393:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802395:	6a 00                	push   $0x0
  802397:	6a 00                	push   $0x0
  802399:	6a 00                	push   $0x0
  80239b:	6a 00                	push   $0x0
  80239d:	6a 00                	push   $0x0
  80239f:	6a 02                	push   $0x2
  8023a1:	e8 96 ff ff ff       	call   80233c <syscall>
  8023a6:	83 c4 18             	add    $0x18,%esp
}
  8023a9:	c9                   	leave  
  8023aa:	c3                   	ret    

008023ab <sys_lock_cons>:

void sys_lock_cons(void)
{
  8023ab:	55                   	push   %ebp
  8023ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8023ae:	6a 00                	push   $0x0
  8023b0:	6a 00                	push   $0x0
  8023b2:	6a 00                	push   $0x0
  8023b4:	6a 00                	push   $0x0
  8023b6:	6a 00                	push   $0x0
  8023b8:	6a 03                	push   $0x3
  8023ba:	e8 7d ff ff ff       	call   80233c <syscall>
  8023bf:	83 c4 18             	add    $0x18,%esp
}
  8023c2:	90                   	nop
  8023c3:	c9                   	leave  
  8023c4:	c3                   	ret    

008023c5 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023c5:	55                   	push   %ebp
  8023c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023c8:	6a 00                	push   $0x0
  8023ca:	6a 00                	push   $0x0
  8023cc:	6a 00                	push   $0x0
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 00                	push   $0x0
  8023d2:	6a 04                	push   $0x4
  8023d4:	e8 63 ff ff ff       	call   80233c <syscall>
  8023d9:	83 c4 18             	add    $0x18,%esp
}
  8023dc:	90                   	nop
  8023dd:	c9                   	leave  
  8023de:	c3                   	ret    

008023df <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023df:	55                   	push   %ebp
  8023e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e8:	6a 00                	push   $0x0
  8023ea:	6a 00                	push   $0x0
  8023ec:	6a 00                	push   $0x0
  8023ee:	52                   	push   %edx
  8023ef:	50                   	push   %eax
  8023f0:	6a 08                	push   $0x8
  8023f2:	e8 45 ff ff ff       	call   80233c <syscall>
  8023f7:	83 c4 18             	add    $0x18,%esp
}
  8023fa:	c9                   	leave  
  8023fb:	c3                   	ret    

008023fc <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8023fc:	55                   	push   %ebp
  8023fd:	89 e5                	mov    %esp,%ebp
  8023ff:	56                   	push   %esi
  802400:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802401:	8b 75 18             	mov    0x18(%ebp),%esi
  802404:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802407:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80240a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80240d:	8b 45 08             	mov    0x8(%ebp),%eax
  802410:	56                   	push   %esi
  802411:	53                   	push   %ebx
  802412:	51                   	push   %ecx
  802413:	52                   	push   %edx
  802414:	50                   	push   %eax
  802415:	6a 09                	push   $0x9
  802417:	e8 20 ff ff ff       	call   80233c <syscall>
  80241c:	83 c4 18             	add    $0x18,%esp
}
  80241f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802422:	5b                   	pop    %ebx
  802423:	5e                   	pop    %esi
  802424:	5d                   	pop    %ebp
  802425:	c3                   	ret    

00802426 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802426:	55                   	push   %ebp
  802427:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802429:	6a 00                	push   $0x0
  80242b:	6a 00                	push   $0x0
  80242d:	6a 00                	push   $0x0
  80242f:	6a 00                	push   $0x0
  802431:	ff 75 08             	pushl  0x8(%ebp)
  802434:	6a 0a                	push   $0xa
  802436:	e8 01 ff ff ff       	call   80233c <syscall>
  80243b:	83 c4 18             	add    $0x18,%esp
}
  80243e:	c9                   	leave  
  80243f:	c3                   	ret    

00802440 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802440:	55                   	push   %ebp
  802441:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802443:	6a 00                	push   $0x0
  802445:	6a 00                	push   $0x0
  802447:	6a 00                	push   $0x0
  802449:	ff 75 0c             	pushl  0xc(%ebp)
  80244c:	ff 75 08             	pushl  0x8(%ebp)
  80244f:	6a 0b                	push   $0xb
  802451:	e8 e6 fe ff ff       	call   80233c <syscall>
  802456:	83 c4 18             	add    $0x18,%esp
}
  802459:	c9                   	leave  
  80245a:	c3                   	ret    

0080245b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80245b:	55                   	push   %ebp
  80245c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	6a 00                	push   $0x0
  802464:	6a 00                	push   $0x0
  802466:	6a 00                	push   $0x0
  802468:	6a 0c                	push   $0xc
  80246a:	e8 cd fe ff ff       	call   80233c <syscall>
  80246f:	83 c4 18             	add    $0x18,%esp
}
  802472:	c9                   	leave  
  802473:	c3                   	ret    

00802474 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802474:	55                   	push   %ebp
  802475:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 00                	push   $0x0
  802481:	6a 0d                	push   $0xd
  802483:	e8 b4 fe ff ff       	call   80233c <syscall>
  802488:	83 c4 18             	add    $0x18,%esp
}
  80248b:	c9                   	leave  
  80248c:	c3                   	ret    

0080248d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80248d:	55                   	push   %ebp
  80248e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802490:	6a 00                	push   $0x0
  802492:	6a 00                	push   $0x0
  802494:	6a 00                	push   $0x0
  802496:	6a 00                	push   $0x0
  802498:	6a 00                	push   $0x0
  80249a:	6a 0e                	push   $0xe
  80249c:	e8 9b fe ff ff       	call   80233c <syscall>
  8024a1:	83 c4 18             	add    $0x18,%esp
}
  8024a4:	c9                   	leave  
  8024a5:	c3                   	ret    

008024a6 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8024a6:	55                   	push   %ebp
  8024a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8024a9:	6a 00                	push   $0x0
  8024ab:	6a 00                	push   $0x0
  8024ad:	6a 00                	push   $0x0
  8024af:	6a 00                	push   $0x0
  8024b1:	6a 00                	push   $0x0
  8024b3:	6a 0f                	push   $0xf
  8024b5:	e8 82 fe ff ff       	call   80233c <syscall>
  8024ba:	83 c4 18             	add    $0x18,%esp
}
  8024bd:	c9                   	leave  
  8024be:	c3                   	ret    

008024bf <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024bf:	55                   	push   %ebp
  8024c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024c2:	6a 00                	push   $0x0
  8024c4:	6a 00                	push   $0x0
  8024c6:	6a 00                	push   $0x0
  8024c8:	6a 00                	push   $0x0
  8024ca:	ff 75 08             	pushl  0x8(%ebp)
  8024cd:	6a 10                	push   $0x10
  8024cf:	e8 68 fe ff ff       	call   80233c <syscall>
  8024d4:	83 c4 18             	add    $0x18,%esp
}
  8024d7:	c9                   	leave  
  8024d8:	c3                   	ret    

008024d9 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024d9:	55                   	push   %ebp
  8024da:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024dc:	6a 00                	push   $0x0
  8024de:	6a 00                	push   $0x0
  8024e0:	6a 00                	push   $0x0
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 11                	push   $0x11
  8024e8:	e8 4f fe ff ff       	call   80233c <syscall>
  8024ed:	83 c4 18             	add    $0x18,%esp
}
  8024f0:	90                   	nop
  8024f1:	c9                   	leave  
  8024f2:	c3                   	ret    

008024f3 <sys_cputc>:

void
sys_cputc(const char c)
{
  8024f3:	55                   	push   %ebp
  8024f4:	89 e5                	mov    %esp,%ebp
  8024f6:	83 ec 04             	sub    $0x4,%esp
  8024f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8024fc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8024ff:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802503:	6a 00                	push   $0x0
  802505:	6a 00                	push   $0x0
  802507:	6a 00                	push   $0x0
  802509:	6a 00                	push   $0x0
  80250b:	50                   	push   %eax
  80250c:	6a 01                	push   $0x1
  80250e:	e8 29 fe ff ff       	call   80233c <syscall>
  802513:	83 c4 18             	add    $0x18,%esp
}
  802516:	90                   	nop
  802517:	c9                   	leave  
  802518:	c3                   	ret    

00802519 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802519:	55                   	push   %ebp
  80251a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	6a 00                	push   $0x0
  802522:	6a 00                	push   $0x0
  802524:	6a 00                	push   $0x0
  802526:	6a 14                	push   $0x14
  802528:	e8 0f fe ff ff       	call   80233c <syscall>
  80252d:	83 c4 18             	add    $0x18,%esp
}
  802530:	90                   	nop
  802531:	c9                   	leave  
  802532:	c3                   	ret    

00802533 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802533:	55                   	push   %ebp
  802534:	89 e5                	mov    %esp,%ebp
  802536:	83 ec 04             	sub    $0x4,%esp
  802539:	8b 45 10             	mov    0x10(%ebp),%eax
  80253c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80253f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802542:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802546:	8b 45 08             	mov    0x8(%ebp),%eax
  802549:	6a 00                	push   $0x0
  80254b:	51                   	push   %ecx
  80254c:	52                   	push   %edx
  80254d:	ff 75 0c             	pushl  0xc(%ebp)
  802550:	50                   	push   %eax
  802551:	6a 15                	push   $0x15
  802553:	e8 e4 fd ff ff       	call   80233c <syscall>
  802558:	83 c4 18             	add    $0x18,%esp
}
  80255b:	c9                   	leave  
  80255c:	c3                   	ret    

0080255d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80255d:	55                   	push   %ebp
  80255e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802560:	8b 55 10             	mov    0x10(%ebp),%edx
  802563:	8b 45 0c             	mov    0xc(%ebp),%eax
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	52                   	push   %edx
  80256b:	50                   	push   %eax
  80256c:	ff 75 08             	pushl  0x8(%ebp)
  80256f:	6a 16                	push   $0x16
  802571:	e8 c6 fd ff ff       	call   80233c <syscall>
  802576:	83 c4 18             	add    $0x18,%esp
}
  802579:	c9                   	leave  
  80257a:	c3                   	ret    

0080257b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80257b:	55                   	push   %ebp
  80257c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80257e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802581:	8b 45 08             	mov    0x8(%ebp),%eax
  802584:	6a 00                	push   $0x0
  802586:	6a 00                	push   $0x0
  802588:	6a 00                	push   $0x0
  80258a:	52                   	push   %edx
  80258b:	50                   	push   %eax
  80258c:	6a 17                	push   $0x17
  80258e:	e8 a9 fd ff ff       	call   80233c <syscall>
  802593:	83 c4 18             	add    $0x18,%esp
}
  802596:	c9                   	leave  
  802597:	c3                   	ret    

00802598 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802598:	55                   	push   %ebp
  802599:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80259b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80259e:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a1:	6a 00                	push   $0x0
  8025a3:	6a 00                	push   $0x0
  8025a5:	6a 00                	push   $0x0
  8025a7:	52                   	push   %edx
  8025a8:	50                   	push   %eax
  8025a9:	6a 18                	push   $0x18
  8025ab:	e8 8c fd ff ff       	call   80233c <syscall>
  8025b0:	83 c4 18             	add    $0x18,%esp
}
  8025b3:	c9                   	leave  
  8025b4:	c3                   	ret    

008025b5 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8025b5:	55                   	push   %ebp
  8025b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8025b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025bb:	6a 00                	push   $0x0
  8025bd:	ff 75 14             	pushl  0x14(%ebp)
  8025c0:	ff 75 10             	pushl  0x10(%ebp)
  8025c3:	ff 75 0c             	pushl  0xc(%ebp)
  8025c6:	50                   	push   %eax
  8025c7:	6a 19                	push   $0x19
  8025c9:	e8 6e fd ff ff       	call   80233c <syscall>
  8025ce:	83 c4 18             	add    $0x18,%esp
}
  8025d1:	c9                   	leave  
  8025d2:	c3                   	ret    

008025d3 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025d3:	55                   	push   %ebp
  8025d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 00                	push   $0x0
  8025e1:	50                   	push   %eax
  8025e2:	6a 1a                	push   $0x1a
  8025e4:	e8 53 fd ff ff       	call   80233c <syscall>
  8025e9:	83 c4 18             	add    $0x18,%esp
}
  8025ec:	90                   	nop
  8025ed:	c9                   	leave  
  8025ee:	c3                   	ret    

008025ef <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025ef:	55                   	push   %ebp
  8025f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f5:	6a 00                	push   $0x0
  8025f7:	6a 00                	push   $0x0
  8025f9:	6a 00                	push   $0x0
  8025fb:	6a 00                	push   $0x0
  8025fd:	50                   	push   %eax
  8025fe:	6a 1b                	push   $0x1b
  802600:	e8 37 fd ff ff       	call   80233c <syscall>
  802605:	83 c4 18             	add    $0x18,%esp
}
  802608:	c9                   	leave  
  802609:	c3                   	ret    

0080260a <sys_getenvid>:

int32 sys_getenvid(void)
{
  80260a:	55                   	push   %ebp
  80260b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80260d:	6a 00                	push   $0x0
  80260f:	6a 00                	push   $0x0
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 00                	push   $0x0
  802617:	6a 05                	push   $0x5
  802619:	e8 1e fd ff ff       	call   80233c <syscall>
  80261e:	83 c4 18             	add    $0x18,%esp
}
  802621:	c9                   	leave  
  802622:	c3                   	ret    

00802623 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802623:	55                   	push   %ebp
  802624:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802626:	6a 00                	push   $0x0
  802628:	6a 00                	push   $0x0
  80262a:	6a 00                	push   $0x0
  80262c:	6a 00                	push   $0x0
  80262e:	6a 00                	push   $0x0
  802630:	6a 06                	push   $0x6
  802632:	e8 05 fd ff ff       	call   80233c <syscall>
  802637:	83 c4 18             	add    $0x18,%esp
}
  80263a:	c9                   	leave  
  80263b:	c3                   	ret    

0080263c <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80263c:	55                   	push   %ebp
  80263d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	6a 00                	push   $0x0
  802645:	6a 00                	push   $0x0
  802647:	6a 00                	push   $0x0
  802649:	6a 07                	push   $0x7
  80264b:	e8 ec fc ff ff       	call   80233c <syscall>
  802650:	83 c4 18             	add    $0x18,%esp
}
  802653:	c9                   	leave  
  802654:	c3                   	ret    

00802655 <sys_exit_env>:


void sys_exit_env(void)
{
  802655:	55                   	push   %ebp
  802656:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802658:	6a 00                	push   $0x0
  80265a:	6a 00                	push   $0x0
  80265c:	6a 00                	push   $0x0
  80265e:	6a 00                	push   $0x0
  802660:	6a 00                	push   $0x0
  802662:	6a 1c                	push   $0x1c
  802664:	e8 d3 fc ff ff       	call   80233c <syscall>
  802669:	83 c4 18             	add    $0x18,%esp
}
  80266c:	90                   	nop
  80266d:	c9                   	leave  
  80266e:	c3                   	ret    

0080266f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80266f:	55                   	push   %ebp
  802670:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802672:	6a 00                	push   $0x0
  802674:	6a 00                	push   $0x0
  802676:	ff 75 10             	pushl  0x10(%ebp)
  802679:	ff 75 0c             	pushl  0xc(%ebp)
  80267c:	ff 75 08             	pushl  0x8(%ebp)
  80267f:	6a 13                	push   $0x13
  802681:	e8 b6 fc ff ff       	call   80233c <syscall>
  802686:	83 c4 18             	add    $0x18,%esp
	return ;
  802689:	90                   	nop
}
  80268a:	c9                   	leave  
  80268b:	c3                   	ret    

0080268c <sys_rcr2>:
uint32 sys_rcr2()
{
  80268c:	55                   	push   %ebp
  80268d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80268f:	6a 00                	push   $0x0
  802691:	6a 00                	push   $0x0
  802693:	6a 00                	push   $0x0
  802695:	6a 00                	push   $0x0
  802697:	6a 00                	push   $0x0
  802699:	6a 1e                	push   $0x1e
  80269b:	e8 9c fc ff ff       	call   80233c <syscall>
  8026a0:	83 c4 18             	add    $0x18,%esp
}
  8026a3:	c9                   	leave  
  8026a4:	c3                   	ret    

008026a5 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8026a5:	55                   	push   %ebp
  8026a6:	89 e5                	mov    %esp,%ebp
  8026a8:	83 ec 04             	sub    $0x4,%esp
  8026ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ae:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8026b1:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 00                	push   $0x0
  8026b9:	6a 00                	push   $0x0
  8026bb:	6a 00                	push   $0x0
  8026bd:	50                   	push   %eax
  8026be:	6a 1f                	push   $0x1f
  8026c0:	e8 77 fc ff ff       	call   80233c <syscall>
  8026c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c8:	90                   	nop
}
  8026c9:	c9                   	leave  
  8026ca:	c3                   	ret    

008026cb <rsttst>:
void rsttst()
{
  8026cb:	55                   	push   %ebp
  8026cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 00                	push   $0x0
  8026d6:	6a 00                	push   $0x0
  8026d8:	6a 21                	push   $0x21
  8026da:	e8 5d fc ff ff       	call   80233c <syscall>
  8026df:	83 c4 18             	add    $0x18,%esp
	return ;
  8026e2:	90                   	nop
}
  8026e3:	c9                   	leave  
  8026e4:	c3                   	ret    

008026e5 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026e5:	55                   	push   %ebp
  8026e6:	89 e5                	mov    %esp,%ebp
  8026e8:	83 ec 04             	sub    $0x4,%esp
  8026eb:	8b 45 14             	mov    0x14(%ebp),%eax
  8026ee:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026f1:	8b 55 18             	mov    0x18(%ebp),%edx
  8026f4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026f8:	52                   	push   %edx
  8026f9:	50                   	push   %eax
  8026fa:	ff 75 10             	pushl  0x10(%ebp)
  8026fd:	ff 75 0c             	pushl  0xc(%ebp)
  802700:	ff 75 08             	pushl  0x8(%ebp)
  802703:	6a 20                	push   $0x20
  802705:	e8 32 fc ff ff       	call   80233c <syscall>
  80270a:	83 c4 18             	add    $0x18,%esp
	return ;
  80270d:	90                   	nop
}
  80270e:	c9                   	leave  
  80270f:	c3                   	ret    

00802710 <chktst>:
void chktst(uint32 n)
{
  802710:	55                   	push   %ebp
  802711:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802713:	6a 00                	push   $0x0
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	ff 75 08             	pushl  0x8(%ebp)
  80271e:	6a 22                	push   $0x22
  802720:	e8 17 fc ff ff       	call   80233c <syscall>
  802725:	83 c4 18             	add    $0x18,%esp
	return ;
  802728:	90                   	nop
}
  802729:	c9                   	leave  
  80272a:	c3                   	ret    

0080272b <inctst>:

void inctst()
{
  80272b:	55                   	push   %ebp
  80272c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	6a 00                	push   $0x0
  802734:	6a 00                	push   $0x0
  802736:	6a 00                	push   $0x0
  802738:	6a 23                	push   $0x23
  80273a:	e8 fd fb ff ff       	call   80233c <syscall>
  80273f:	83 c4 18             	add    $0x18,%esp
	return ;
  802742:	90                   	nop
}
  802743:	c9                   	leave  
  802744:	c3                   	ret    

00802745 <gettst>:
uint32 gettst()
{
  802745:	55                   	push   %ebp
  802746:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802748:	6a 00                	push   $0x0
  80274a:	6a 00                	push   $0x0
  80274c:	6a 00                	push   $0x0
  80274e:	6a 00                	push   $0x0
  802750:	6a 00                	push   $0x0
  802752:	6a 24                	push   $0x24
  802754:	e8 e3 fb ff ff       	call   80233c <syscall>
  802759:	83 c4 18             	add    $0x18,%esp
}
  80275c:	c9                   	leave  
  80275d:	c3                   	ret    

0080275e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80275e:	55                   	push   %ebp
  80275f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802761:	6a 00                	push   $0x0
  802763:	6a 00                	push   $0x0
  802765:	6a 00                	push   $0x0
  802767:	6a 00                	push   $0x0
  802769:	6a 00                	push   $0x0
  80276b:	6a 25                	push   $0x25
  80276d:	e8 ca fb ff ff       	call   80233c <syscall>
  802772:	83 c4 18             	add    $0x18,%esp
  802775:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  80277a:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80277f:	c9                   	leave  
  802780:	c3                   	ret    

00802781 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802781:	55                   	push   %ebp
  802782:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802784:	8b 45 08             	mov    0x8(%ebp),%eax
  802787:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80278c:	6a 00                	push   $0x0
  80278e:	6a 00                	push   $0x0
  802790:	6a 00                	push   $0x0
  802792:	6a 00                	push   $0x0
  802794:	ff 75 08             	pushl  0x8(%ebp)
  802797:	6a 26                	push   $0x26
  802799:	e8 9e fb ff ff       	call   80233c <syscall>
  80279e:	83 c4 18             	add    $0x18,%esp
	return ;
  8027a1:	90                   	nop
}
  8027a2:	c9                   	leave  
  8027a3:	c3                   	ret    

008027a4 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8027a4:	55                   	push   %ebp
  8027a5:	89 e5                	mov    %esp,%ebp
  8027a7:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8027a8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027ab:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027ae:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b4:	6a 00                	push   $0x0
  8027b6:	53                   	push   %ebx
  8027b7:	51                   	push   %ecx
  8027b8:	52                   	push   %edx
  8027b9:	50                   	push   %eax
  8027ba:	6a 27                	push   $0x27
  8027bc:	e8 7b fb ff ff       	call   80233c <syscall>
  8027c1:	83 c4 18             	add    $0x18,%esp
}
  8027c4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027c7:	c9                   	leave  
  8027c8:	c3                   	ret    

008027c9 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027c9:	55                   	push   %ebp
  8027ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d2:	6a 00                	push   $0x0
  8027d4:	6a 00                	push   $0x0
  8027d6:	6a 00                	push   $0x0
  8027d8:	52                   	push   %edx
  8027d9:	50                   	push   %eax
  8027da:	6a 28                	push   $0x28
  8027dc:	e8 5b fb ff ff       	call   80233c <syscall>
  8027e1:	83 c4 18             	add    $0x18,%esp
}
  8027e4:	c9                   	leave  
  8027e5:	c3                   	ret    

008027e6 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027e6:	55                   	push   %ebp
  8027e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027e9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f2:	6a 00                	push   $0x0
  8027f4:	51                   	push   %ecx
  8027f5:	ff 75 10             	pushl  0x10(%ebp)
  8027f8:	52                   	push   %edx
  8027f9:	50                   	push   %eax
  8027fa:	6a 29                	push   $0x29
  8027fc:	e8 3b fb ff ff       	call   80233c <syscall>
  802801:	83 c4 18             	add    $0x18,%esp
}
  802804:	c9                   	leave  
  802805:	c3                   	ret    

00802806 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802806:	55                   	push   %ebp
  802807:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	ff 75 10             	pushl  0x10(%ebp)
  802810:	ff 75 0c             	pushl  0xc(%ebp)
  802813:	ff 75 08             	pushl  0x8(%ebp)
  802816:	6a 12                	push   $0x12
  802818:	e8 1f fb ff ff       	call   80233c <syscall>
  80281d:	83 c4 18             	add    $0x18,%esp
	return ;
  802820:	90                   	nop
}
  802821:	c9                   	leave  
  802822:	c3                   	ret    

00802823 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802823:	55                   	push   %ebp
  802824:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802826:	8b 55 0c             	mov    0xc(%ebp),%edx
  802829:	8b 45 08             	mov    0x8(%ebp),%eax
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	6a 00                	push   $0x0
  802832:	52                   	push   %edx
  802833:	50                   	push   %eax
  802834:	6a 2a                	push   $0x2a
  802836:	e8 01 fb ff ff       	call   80233c <syscall>
  80283b:	83 c4 18             	add    $0x18,%esp
	return;
  80283e:	90                   	nop
}
  80283f:	c9                   	leave  
  802840:	c3                   	ret    

00802841 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802841:	55                   	push   %ebp
  802842:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802844:	6a 00                	push   $0x0
  802846:	6a 00                	push   $0x0
  802848:	6a 00                	push   $0x0
  80284a:	6a 00                	push   $0x0
  80284c:	6a 00                	push   $0x0
  80284e:	6a 2b                	push   $0x2b
  802850:	e8 e7 fa ff ff       	call   80233c <syscall>
  802855:	83 c4 18             	add    $0x18,%esp
}
  802858:	c9                   	leave  
  802859:	c3                   	ret    

0080285a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80285a:	55                   	push   %ebp
  80285b:	89 e5                	mov    %esp,%ebp
  80285d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802860:	83 ec 04             	sub    $0x4,%esp
  802863:	68 6c 3c 80 00       	push   $0x803c6c
  802868:	68 0a 01 00 00       	push   $0x10a
  80286d:	68 7c 3c 80 00       	push   $0x803c7c
  802872:	e8 89 e1 ff ff       	call   800a00 <_panic>

00802877 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802877:	55                   	push   %ebp
  802878:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80287a:	6a 00                	push   $0x0
  80287c:	6a 00                	push   $0x0
  80287e:	6a 00                	push   $0x0
  802880:	ff 75 0c             	pushl  0xc(%ebp)
  802883:	ff 75 08             	pushl  0x8(%ebp)
  802886:	6a 33                	push   $0x33
  802888:	e8 af fa ff ff       	call   80233c <syscall>
  80288d:	83 c4 18             	add    $0x18,%esp
	return;
  802890:	90                   	nop
}
  802891:	c9                   	leave  
  802892:	c3                   	ret    

00802893 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802893:	55                   	push   %ebp
  802894:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802896:	6a 00                	push   $0x0
  802898:	6a 00                	push   $0x0
  80289a:	6a 00                	push   $0x0
  80289c:	ff 75 0c             	pushl  0xc(%ebp)
  80289f:	ff 75 08             	pushl  0x8(%ebp)
  8028a2:	6a 34                	push   $0x34
  8028a4:	e8 93 fa ff ff       	call   80233c <syscall>
  8028a9:	83 c4 18             	add    $0x18,%esp
	return ;
  8028ac:	90                   	nop
}
  8028ad:	c9                   	leave  
  8028ae:	c3                   	ret    

008028af <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8028af:	55                   	push   %ebp
  8028b0:	89 e5                	mov    %esp,%ebp
  8028b2:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028b5:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028bc:	eb 36                	jmp    8028f4 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028c1:	c1 e0 04             	shl    $0x4,%eax
  8028c4:	05 60 40 80 00       	add    $0x804060,%eax
  8028c9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028d2:	c1 e0 04             	shl    $0x4,%eax
  8028d5:	05 64 40 80 00       	add    $0x804064,%eax
  8028da:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028e3:	c1 e0 04             	shl    $0x4,%eax
  8028e6:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028eb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028f1:	ff 45 fc             	incl   -0x4(%ebp)
  8028f4:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8028f8:	7e c4                	jle    8028be <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8028fa:	90                   	nop
  8028fb:	c9                   	leave  
  8028fc:	c3                   	ret    

008028fd <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8028fd:	55                   	push   %ebp
  8028fe:	89 e5                	mov    %esp,%ebp
  802900:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802903:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80290a:	eb 24                	jmp    802930 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80290c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80290f:	c1 e0 04             	shl    $0x4,%eax
  802912:	05 6c 40 80 00       	add    $0x80406c,%eax
  802917:	8b 00                	mov    (%eax),%eax
  802919:	83 ec 04             	sub    $0x4,%esp
  80291c:	50                   	push   %eax
  80291d:	ff 75 f4             	pushl  -0xc(%ebp)
  802920:	68 8c 3c 80 00       	push   $0x803c8c
  802925:	e8 a4 e3 ff ff       	call   800cce <cprintf>
  80292a:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80292d:	ff 45 f4             	incl   -0xc(%ebp)
  802930:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802934:	7e d6                	jle    80290c <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802936:	90                   	nop
  802937:	c9                   	leave  
  802938:	c3                   	ret    

00802939 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802939:	55                   	push   %ebp
  80293a:	89 e5                	mov    %esp,%ebp
  80293c:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80293f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802943:	75 07                	jne    80294c <get_block_size+0x13>
			return 0;
  802945:	b8 00 00 00 00       	mov    $0x0,%eax
  80294a:	eb 1c                	jmp    802968 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80294c:	8b 45 08             	mov    0x8(%ebp),%eax
  80294f:	83 e8 0a             	sub    $0xa,%eax
  802952:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802955:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802958:	8a 00                	mov    (%eax),%al
  80295a:	0f b6 c0             	movzbl %al,%eax
  80295d:	ba 01 00 00 00       	mov    $0x1,%edx
  802962:	88 c1                	mov    %al,%cl
  802964:	d3 e2                	shl    %cl,%edx
  802966:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802968:	c9                   	leave  
  802969:	c3                   	ret    

0080296a <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80296a:	55                   	push   %ebp
  80296b:	89 e5                	mov    %esp,%ebp
  80296d:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802970:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802974:	75 0a                	jne    802980 <alloc_block+0x16>
			return NULL;
  802976:	b8 00 00 00 00       	mov    $0x0,%eax
  80297b:	e9 b7 02 00 00       	jmp    802c37 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802980:	8b 45 08             	mov    0x8(%ebp),%eax
  802983:	83 c0 0a             	add    $0xa,%eax
  802986:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802989:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802990:	eb 03                	jmp    802995 <alloc_block+0x2b>
		{
			target_level++;
  802992:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802995:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802998:	ba 01 00 00 00       	mov    $0x1,%edx
  80299d:	88 c1                	mov    %al,%cl
  80299f:	d3 e2                	shl    %cl,%edx
  8029a1:	89 d0                	mov    %edx,%eax
  8029a3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8029a6:	72 ea                	jb     802992 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8029a8:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029ac:	7e 0a                	jle    8029b8 <alloc_block+0x4e>
			return NULL;
  8029ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8029b3:	e9 7f 02 00 00       	jmp    802c37 <alloc_block+0x2cd>

		int current_level = target_level;
  8029b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029bb:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8029be:	eb 03                	jmp    8029c3 <alloc_block+0x59>
		{
			current_level++;
  8029c0:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8029c3:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029c7:	7f 11                	jg     8029da <alloc_block+0x70>
  8029c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029cc:	c1 e0 04             	shl    $0x4,%eax
  8029cf:	05 60 40 80 00       	add    $0x804060,%eax
  8029d4:	8b 00                	mov    (%eax),%eax
  8029d6:	85 c0                	test   %eax,%eax
  8029d8:	74 e6                	je     8029c0 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8029da:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029de:	0f 8e 94 00 00 00    	jle    802a78 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8029e4:	e8 09 f2 ff ff       	call   801bf2 <create_buddy_space>
  8029e9:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8029ec:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029f0:	75 0a                	jne    8029fc <alloc_block+0x92>
				return NULL;
  8029f2:	b8 00 00 00 00       	mov    $0x0,%eax
  8029f7:	e9 3b 02 00 00       	jmp    802c37 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8029fc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029ff:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802a02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a05:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802a08:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a0b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802a0f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802a13:	75 14                	jne    802a29 <alloc_block+0xbf>
  802a15:	83 ec 04             	sub    $0x4,%esp
  802a18:	68 9c 3c 80 00       	push   $0x803c9c
  802a1d:	6a 5b                	push   $0x5b
  802a1f:	68 bf 3c 80 00       	push   $0x803cbf
  802a24:	e8 d7 df ff ff       	call   800a00 <_panic>
  802a29:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802a2f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a32:	89 50 02             	mov    %edx,0x2(%eax)
  802a35:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a38:	8b 40 02             	mov    0x2(%eax),%eax
  802a3b:	85 c0                	test   %eax,%eax
  802a3d:	74 0d                	je     802a4c <alloc_block+0xe2>
  802a3f:	a1 10 41 80 00       	mov    0x804110,%eax
  802a44:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a47:	89 50 06             	mov    %edx,0x6(%eax)
  802a4a:	eb 08                	jmp    802a54 <alloc_block+0xea>
  802a4c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a4f:	a3 14 41 80 00       	mov    %eax,0x804114
  802a54:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a57:	a3 10 41 80 00       	mov    %eax,0x804110
  802a5c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a5f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a66:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802a6b:	40                   	inc    %eax
  802a6c:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802a71:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802a78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7b:	c1 e0 04             	shl    $0x4,%eax
  802a7e:	05 60 40 80 00       	add    $0x804060,%eax
  802a83:	8b 00                	mov    (%eax),%eax
  802a85:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802a88:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802a8c:	75 14                	jne    802aa2 <alloc_block+0x138>
  802a8e:	83 ec 04             	sub    $0x4,%esp
  802a91:	68 d7 3c 80 00       	push   $0x803cd7
  802a96:	6a 60                	push   $0x60
  802a98:	68 bf 3c 80 00       	push   $0x803cbf
  802a9d:	e8 5e df ff ff       	call   800a00 <_panic>
  802aa2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aa5:	8b 40 02             	mov    0x2(%eax),%eax
  802aa8:	85 c0                	test   %eax,%eax
  802aaa:	74 11                	je     802abd <alloc_block+0x153>
  802aac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aaf:	8b 40 02             	mov    0x2(%eax),%eax
  802ab2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802ab5:	8b 52 06             	mov    0x6(%edx),%edx
  802ab8:	89 50 06             	mov    %edx,0x6(%eax)
  802abb:	eb 14                	jmp    802ad1 <alloc_block+0x167>
  802abd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ac0:	8b 40 06             	mov    0x6(%eax),%eax
  802ac3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ac6:	c1 e2 04             	shl    $0x4,%edx
  802ac9:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802acf:	89 02                	mov    %eax,(%edx)
  802ad1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ad4:	8b 40 06             	mov    0x6(%eax),%eax
  802ad7:	85 c0                	test   %eax,%eax
  802ad9:	74 11                	je     802aec <alloc_block+0x182>
  802adb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ade:	8b 40 06             	mov    0x6(%eax),%eax
  802ae1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802ae4:	8b 52 02             	mov    0x2(%edx),%edx
  802ae7:	89 50 02             	mov    %edx,0x2(%eax)
  802aea:	eb 14                	jmp    802b00 <alloc_block+0x196>
  802aec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aef:	8b 40 02             	mov    0x2(%eax),%eax
  802af2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802af5:	c1 e2 04             	shl    $0x4,%edx
  802af8:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802afe:	89 02                	mov    %eax,(%edx)
  802b00:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b03:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b0a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b0d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b14:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b17:	c1 e0 04             	shl    $0x4,%eax
  802b1a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b1f:	8b 00                	mov    (%eax),%eax
  802b21:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b27:	c1 e0 04             	shl    $0x4,%eax
  802b2a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b2f:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802b31:	e9 de 00 00 00       	jmp    802c14 <alloc_block+0x2aa>
		{
			current_level--;
  802b36:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802b39:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b3c:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802b3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b42:	ba 01 00 00 00       	mov    $0x1,%edx
  802b47:	88 c1                	mov    %al,%cl
  802b49:	d3 e2                	shl    %cl,%edx
  802b4b:	89 d0                	mov    %edx,%eax
  802b4d:	89 c2                	mov    %eax,%edx
  802b4f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b52:	01 d0                	add    %edx,%eax
  802b54:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802b57:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b5a:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802b5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b60:	88 c2                	mov    %al,%dl
  802b62:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b65:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802b67:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b6a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802b6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b71:	88 c2                	mov    %al,%dl
  802b73:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b76:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802b78:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b7b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802b7f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b83:	75 14                	jne    802b99 <alloc_block+0x22f>
  802b85:	83 ec 04             	sub    $0x4,%esp
  802b88:	68 9c 3c 80 00       	push   $0x803c9c
  802b8d:	6a 70                	push   $0x70
  802b8f:	68 bf 3c 80 00       	push   $0x803cbf
  802b94:	e8 67 de ff ff       	call   800a00 <_panic>
  802b99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b9c:	c1 e0 04             	shl    $0x4,%eax
  802b9f:	05 60 40 80 00       	add    $0x804060,%eax
  802ba4:	8b 10                	mov    (%eax),%edx
  802ba6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba9:	89 50 02             	mov    %edx,0x2(%eax)
  802bac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802baf:	8b 40 02             	mov    0x2(%eax),%eax
  802bb2:	85 c0                	test   %eax,%eax
  802bb4:	74 15                	je     802bcb <alloc_block+0x261>
  802bb6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb9:	c1 e0 04             	shl    $0x4,%eax
  802bbc:	05 60 40 80 00       	add    $0x804060,%eax
  802bc1:	8b 00                	mov    (%eax),%eax
  802bc3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bc6:	89 50 06             	mov    %edx,0x6(%eax)
  802bc9:	eb 11                	jmp    802bdc <alloc_block+0x272>
  802bcb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bce:	c1 e0 04             	shl    $0x4,%eax
  802bd1:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bd7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bda:	89 02                	mov    %eax,(%edx)
  802bdc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bdf:	c1 e0 04             	shl    $0x4,%eax
  802be2:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802be8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802beb:	89 02                	mov    %eax,(%edx)
  802bed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bf0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bf7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bfa:	c1 e0 04             	shl    $0x4,%eax
  802bfd:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c02:	8b 00                	mov    (%eax),%eax
  802c04:	8d 50 01             	lea    0x1(%eax),%edx
  802c07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c0a:	c1 e0 04             	shl    $0x4,%eax
  802c0d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c12:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802c14:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c17:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c1a:	0f 8f 16 ff ff ff    	jg     802b36 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802c20:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c23:	88 c2                	mov    %al,%dl
  802c25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c28:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802c2a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c2d:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802c31:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c34:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802c37:	c9                   	leave  
  802c38:	c3                   	ret    

00802c39 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802c39:	55                   	push   %ebp
  802c3a:	89 e5                	mov    %esp,%ebp
  802c3c:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802c3f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c43:	0f 84 6e 03 00 00    	je     802fb7 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802c49:	8b 45 08             	mov    0x8(%ebp),%eax
  802c4c:	83 e8 0a             	sub    $0xa,%eax
  802c4f:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802c52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c55:	8a 40 01             	mov    0x1(%eax),%al
  802c58:	84 c0                	test   %al,%al
  802c5a:	0f 85 5a 03 00 00    	jne    802fba <free_block+0x381>
			return;

		int current_level = block->level;
  802c60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c63:	8a 00                	mov    (%eax),%al
  802c65:	0f b6 c0             	movzbl %al,%eax
  802c68:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802c6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c6e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802c72:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c75:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802c78:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7b:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802c7e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c81:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c86:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802c89:	e9 34 01 00 00       	jmp    802dc2 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802c8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c91:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802c94:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802c97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c9a:	ba 01 00 00 00       	mov    $0x1,%edx
  802c9f:	88 c1                	mov    %al,%cl
  802ca1:	d3 e2                	shl    %cl,%edx
  802ca3:	89 d0                	mov    %edx,%eax
  802ca5:	33 45 e0             	xor    -0x20(%ebp),%eax
  802ca8:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802cab:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802cae:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cb1:	01 d0                	add    %edx,%eax
  802cb3:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802cb6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cb9:	05 00 10 00 00       	add    $0x1000,%eax
  802cbe:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802cc1:	0f 86 07 01 00 00    	jbe    802dce <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802cc7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802cca:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802ccd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cd0:	8a 40 01             	mov    0x1(%eax),%al
  802cd3:	84 c0                	test   %al,%al
  802cd5:	0f 84 f4 00 00 00    	je     802dcf <free_block+0x196>
  802cdb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cde:	8a 00                	mov    (%eax),%al
  802ce0:	0f b6 c0             	movzbl %al,%eax
  802ce3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ce6:	0f 85 e3 00 00 00    	jne    802dcf <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802cec:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802cf0:	75 17                	jne    802d09 <free_block+0xd0>
  802cf2:	83 ec 04             	sub    $0x4,%esp
  802cf5:	68 d7 3c 80 00       	push   $0x803cd7
  802cfa:	68 9f 00 00 00       	push   $0x9f
  802cff:	68 bf 3c 80 00       	push   $0x803cbf
  802d04:	e8 f7 dc ff ff       	call   800a00 <_panic>
  802d09:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d0c:	8b 40 02             	mov    0x2(%eax),%eax
  802d0f:	85 c0                	test   %eax,%eax
  802d11:	74 11                	je     802d24 <free_block+0xeb>
  802d13:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d16:	8b 40 02             	mov    0x2(%eax),%eax
  802d19:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d1c:	8b 52 06             	mov    0x6(%edx),%edx
  802d1f:	89 50 06             	mov    %edx,0x6(%eax)
  802d22:	eb 14                	jmp    802d38 <free_block+0xff>
  802d24:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d27:	8b 40 06             	mov    0x6(%eax),%eax
  802d2a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d2d:	c1 e2 04             	shl    $0x4,%edx
  802d30:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d36:	89 02                	mov    %eax,(%edx)
  802d38:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d3b:	8b 40 06             	mov    0x6(%eax),%eax
  802d3e:	85 c0                	test   %eax,%eax
  802d40:	74 11                	je     802d53 <free_block+0x11a>
  802d42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d45:	8b 40 06             	mov    0x6(%eax),%eax
  802d48:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d4b:	8b 52 02             	mov    0x2(%edx),%edx
  802d4e:	89 50 02             	mov    %edx,0x2(%eax)
  802d51:	eb 14                	jmp    802d67 <free_block+0x12e>
  802d53:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d56:	8b 40 02             	mov    0x2(%eax),%eax
  802d59:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d5c:	c1 e2 04             	shl    $0x4,%edx
  802d5f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d65:	89 02                	mov    %eax,(%edx)
  802d67:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d6a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d71:	8b 45 d4             	mov    -0x2c(%ebp),%eax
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

				if ((uint32)buddy < (uint32)block)
  802d98:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9e:	39 c2                	cmp    %eax,%edx
  802da0:	73 06                	jae    802da8 <free_block+0x16f>
				{
					block = buddy;
  802da2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802da5:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802da8:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802dab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dae:	88 c2                	mov    %al,%dl
  802db0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802db3:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802db5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802db8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802dbc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dbf:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802dc2:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802dc6:	0f 8e c2 fe ff ff    	jle    802c8e <free_block+0x55>
  802dcc:	eb 01                	jmp    802dcf <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802dce:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802dcf:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802dd3:	0f 85 44 01 00 00    	jne    802f1d <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802dd9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ddc:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802ddf:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802de2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802de5:	80 f4 08             	xor    $0x8,%ah
  802de8:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802deb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802dee:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802df1:	01 d0                	add    %edx,%eax
  802df3:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802df6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df9:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802dfc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dff:	8a 40 01             	mov    0x1(%eax),%al
  802e02:	84 c0                	test   %al,%al
  802e04:	0f 84 a9 00 00 00    	je     802eb3 <free_block+0x27a>
  802e0a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e0d:	8a 00                	mov    (%eax),%al
  802e0f:	3c 0b                	cmp    $0xb,%al
  802e11:	0f 85 9c 00 00 00    	jne    802eb3 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802e17:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802e1b:	75 17                	jne    802e34 <free_block+0x1fb>
  802e1d:	83 ec 04             	sub    $0x4,%esp
  802e20:	68 d7 3c 80 00       	push   $0x803cd7
  802e25:	68 bb 00 00 00       	push   $0xbb
  802e2a:	68 bf 3c 80 00       	push   $0x803cbf
  802e2f:	e8 cc db ff ff       	call   800a00 <_panic>
  802e34:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e37:	8b 40 02             	mov    0x2(%eax),%eax
  802e3a:	85 c0                	test   %eax,%eax
  802e3c:	74 11                	je     802e4f <free_block+0x216>
  802e3e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e41:	8b 40 02             	mov    0x2(%eax),%eax
  802e44:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e47:	8b 52 06             	mov    0x6(%edx),%edx
  802e4a:	89 50 06             	mov    %edx,0x6(%eax)
  802e4d:	eb 0b                	jmp    802e5a <free_block+0x221>
  802e4f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e52:	8b 40 06             	mov    0x6(%eax),%eax
  802e55:	a3 14 41 80 00       	mov    %eax,0x804114
  802e5a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e5d:	8b 40 06             	mov    0x6(%eax),%eax
  802e60:	85 c0                	test   %eax,%eax
  802e62:	74 11                	je     802e75 <free_block+0x23c>
  802e64:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e67:	8b 40 06             	mov    0x6(%eax),%eax
  802e6a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e6d:	8b 52 02             	mov    0x2(%edx),%edx
  802e70:	89 50 02             	mov    %edx,0x2(%eax)
  802e73:	eb 0b                	jmp    802e80 <free_block+0x247>
  802e75:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e78:	8b 40 02             	mov    0x2(%eax),%eax
  802e7b:	a3 10 41 80 00       	mov    %eax,0x804110
  802e80:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e83:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e8a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e8d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e94:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802e99:	48                   	dec    %eax
  802e9a:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802e9f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ea2:	83 ec 0c             	sub    $0xc,%esp
  802ea5:	50                   	push   %eax
  802ea6:	e8 11 ee ff ff       	call   801cbc <delete_buddy_space>
  802eab:	83 c4 10             	add    $0x10,%esp
  802eae:	e9 08 01 00 00       	jmp    802fbb <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802eb3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802eb7:	75 17                	jne    802ed0 <free_block+0x297>
  802eb9:	83 ec 04             	sub    $0x4,%esp
  802ebc:	68 f8 3c 80 00       	push   $0x803cf8
  802ec1:	68 c0 00 00 00       	push   $0xc0
  802ec6:	68 bf 3c 80 00       	push   $0x803cbf
  802ecb:	e8 30 db ff ff       	call   800a00 <_panic>
  802ed0:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802ed6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed9:	89 50 06             	mov    %edx,0x6(%eax)
  802edc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802edf:	8b 40 06             	mov    0x6(%eax),%eax
  802ee2:	85 c0                	test   %eax,%eax
  802ee4:	74 0d                	je     802ef3 <free_block+0x2ba>
  802ee6:	a1 14 41 80 00       	mov    0x804114,%eax
  802eeb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802eee:	89 50 02             	mov    %edx,0x2(%eax)
  802ef1:	eb 08                	jmp    802efb <free_block+0x2c2>
  802ef3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ef6:	a3 10 41 80 00       	mov    %eax,0x804110
  802efb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802efe:	a3 14 41 80 00       	mov    %eax,0x804114
  802f03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f06:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f0d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802f12:	40                   	inc    %eax
  802f13:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802f18:	e9 9e 00 00 00       	jmp    802fbb <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802f1d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f21:	75 17                	jne    802f3a <free_block+0x301>
  802f23:	83 ec 04             	sub    $0x4,%esp
  802f26:	68 f8 3c 80 00       	push   $0x803cf8
  802f2b:	68 c5 00 00 00       	push   $0xc5
  802f30:	68 bf 3c 80 00       	push   $0x803cbf
  802f35:	e8 c6 da ff ff       	call   800a00 <_panic>
  802f3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3d:	c1 e0 04             	shl    $0x4,%eax
  802f40:	05 64 40 80 00       	add    $0x804064,%eax
  802f45:	8b 10                	mov    (%eax),%edx
  802f47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f4a:	89 50 06             	mov    %edx,0x6(%eax)
  802f4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f50:	8b 40 06             	mov    0x6(%eax),%eax
  802f53:	85 c0                	test   %eax,%eax
  802f55:	74 15                	je     802f6c <free_block+0x333>
  802f57:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f5a:	c1 e0 04             	shl    $0x4,%eax
  802f5d:	05 64 40 80 00       	add    $0x804064,%eax
  802f62:	8b 00                	mov    (%eax),%eax
  802f64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f67:	89 50 02             	mov    %edx,0x2(%eax)
  802f6a:	eb 11                	jmp    802f7d <free_block+0x344>
  802f6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f6f:	c1 e0 04             	shl    $0x4,%eax
  802f72:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802f78:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f7b:	89 02                	mov    %eax,(%edx)
  802f7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f80:	c1 e0 04             	shl    $0x4,%eax
  802f83:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802f89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f8c:	89 02                	mov    %eax,(%edx)
  802f8e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f91:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f9b:	c1 e0 04             	shl    $0x4,%eax
  802f9e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802fa3:	8b 00                	mov    (%eax),%eax
  802fa5:	8d 50 01             	lea    0x1(%eax),%edx
  802fa8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fab:	c1 e0 04             	shl    $0x4,%eax
  802fae:	05 6c 40 80 00       	add    $0x80406c,%eax
  802fb3:	89 10                	mov    %edx,(%eax)
  802fb5:	eb 04                	jmp    802fbb <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802fb7:	90                   	nop
  802fb8:	eb 01                	jmp    802fbb <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802fba:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802fbb:	c9                   	leave  
  802fbc:	c3                   	ret    

00802fbd <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802fbd:	55                   	push   %ebp
  802fbe:	89 e5                	mov    %esp,%ebp
  802fc0:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802fc3:	83 ec 04             	sub    $0x4,%esp
  802fc6:	68 1c 3d 80 00       	push   $0x803d1c
  802fcb:	68 d6 00 00 00       	push   $0xd6
  802fd0:	68 bf 3c 80 00       	push   $0x803cbf
  802fd5:	e8 26 da ff ff       	call   800a00 <_panic>
  802fda:	66 90                	xchg   %ax,%ax

00802fdc <__udivdi3>:
  802fdc:	55                   	push   %ebp
  802fdd:	57                   	push   %edi
  802fde:	56                   	push   %esi
  802fdf:	53                   	push   %ebx
  802fe0:	83 ec 1c             	sub    $0x1c,%esp
  802fe3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802fe7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802feb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fef:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802ff3:	89 ca                	mov    %ecx,%edx
  802ff5:	89 f8                	mov    %edi,%eax
  802ff7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802ffb:	85 f6                	test   %esi,%esi
  802ffd:	75 2d                	jne    80302c <__udivdi3+0x50>
  802fff:	39 cf                	cmp    %ecx,%edi
  803001:	77 65                	ja     803068 <__udivdi3+0x8c>
  803003:	89 fd                	mov    %edi,%ebp
  803005:	85 ff                	test   %edi,%edi
  803007:	75 0b                	jne    803014 <__udivdi3+0x38>
  803009:	b8 01 00 00 00       	mov    $0x1,%eax
  80300e:	31 d2                	xor    %edx,%edx
  803010:	f7 f7                	div    %edi
  803012:	89 c5                	mov    %eax,%ebp
  803014:	31 d2                	xor    %edx,%edx
  803016:	89 c8                	mov    %ecx,%eax
  803018:	f7 f5                	div    %ebp
  80301a:	89 c1                	mov    %eax,%ecx
  80301c:	89 d8                	mov    %ebx,%eax
  80301e:	f7 f5                	div    %ebp
  803020:	89 cf                	mov    %ecx,%edi
  803022:	89 fa                	mov    %edi,%edx
  803024:	83 c4 1c             	add    $0x1c,%esp
  803027:	5b                   	pop    %ebx
  803028:	5e                   	pop    %esi
  803029:	5f                   	pop    %edi
  80302a:	5d                   	pop    %ebp
  80302b:	c3                   	ret    
  80302c:	39 ce                	cmp    %ecx,%esi
  80302e:	77 28                	ja     803058 <__udivdi3+0x7c>
  803030:	0f bd fe             	bsr    %esi,%edi
  803033:	83 f7 1f             	xor    $0x1f,%edi
  803036:	75 40                	jne    803078 <__udivdi3+0x9c>
  803038:	39 ce                	cmp    %ecx,%esi
  80303a:	72 0a                	jb     803046 <__udivdi3+0x6a>
  80303c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803040:	0f 87 9e 00 00 00    	ja     8030e4 <__udivdi3+0x108>
  803046:	b8 01 00 00 00       	mov    $0x1,%eax
  80304b:	89 fa                	mov    %edi,%edx
  80304d:	83 c4 1c             	add    $0x1c,%esp
  803050:	5b                   	pop    %ebx
  803051:	5e                   	pop    %esi
  803052:	5f                   	pop    %edi
  803053:	5d                   	pop    %ebp
  803054:	c3                   	ret    
  803055:	8d 76 00             	lea    0x0(%esi),%esi
  803058:	31 ff                	xor    %edi,%edi
  80305a:	31 c0                	xor    %eax,%eax
  80305c:	89 fa                	mov    %edi,%edx
  80305e:	83 c4 1c             	add    $0x1c,%esp
  803061:	5b                   	pop    %ebx
  803062:	5e                   	pop    %esi
  803063:	5f                   	pop    %edi
  803064:	5d                   	pop    %ebp
  803065:	c3                   	ret    
  803066:	66 90                	xchg   %ax,%ax
  803068:	89 d8                	mov    %ebx,%eax
  80306a:	f7 f7                	div    %edi
  80306c:	31 ff                	xor    %edi,%edi
  80306e:	89 fa                	mov    %edi,%edx
  803070:	83 c4 1c             	add    $0x1c,%esp
  803073:	5b                   	pop    %ebx
  803074:	5e                   	pop    %esi
  803075:	5f                   	pop    %edi
  803076:	5d                   	pop    %ebp
  803077:	c3                   	ret    
  803078:	bd 20 00 00 00       	mov    $0x20,%ebp
  80307d:	89 eb                	mov    %ebp,%ebx
  80307f:	29 fb                	sub    %edi,%ebx
  803081:	89 f9                	mov    %edi,%ecx
  803083:	d3 e6                	shl    %cl,%esi
  803085:	89 c5                	mov    %eax,%ebp
  803087:	88 d9                	mov    %bl,%cl
  803089:	d3 ed                	shr    %cl,%ebp
  80308b:	89 e9                	mov    %ebp,%ecx
  80308d:	09 f1                	or     %esi,%ecx
  80308f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803093:	89 f9                	mov    %edi,%ecx
  803095:	d3 e0                	shl    %cl,%eax
  803097:	89 c5                	mov    %eax,%ebp
  803099:	89 d6                	mov    %edx,%esi
  80309b:	88 d9                	mov    %bl,%cl
  80309d:	d3 ee                	shr    %cl,%esi
  80309f:	89 f9                	mov    %edi,%ecx
  8030a1:	d3 e2                	shl    %cl,%edx
  8030a3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8030a7:	88 d9                	mov    %bl,%cl
  8030a9:	d3 e8                	shr    %cl,%eax
  8030ab:	09 c2                	or     %eax,%edx
  8030ad:	89 d0                	mov    %edx,%eax
  8030af:	89 f2                	mov    %esi,%edx
  8030b1:	f7 74 24 0c          	divl   0xc(%esp)
  8030b5:	89 d6                	mov    %edx,%esi
  8030b7:	89 c3                	mov    %eax,%ebx
  8030b9:	f7 e5                	mul    %ebp
  8030bb:	39 d6                	cmp    %edx,%esi
  8030bd:	72 19                	jb     8030d8 <__udivdi3+0xfc>
  8030bf:	74 0b                	je     8030cc <__udivdi3+0xf0>
  8030c1:	89 d8                	mov    %ebx,%eax
  8030c3:	31 ff                	xor    %edi,%edi
  8030c5:	e9 58 ff ff ff       	jmp    803022 <__udivdi3+0x46>
  8030ca:	66 90                	xchg   %ax,%ax
  8030cc:	8b 54 24 08          	mov    0x8(%esp),%edx
  8030d0:	89 f9                	mov    %edi,%ecx
  8030d2:	d3 e2                	shl    %cl,%edx
  8030d4:	39 c2                	cmp    %eax,%edx
  8030d6:	73 e9                	jae    8030c1 <__udivdi3+0xe5>
  8030d8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8030db:	31 ff                	xor    %edi,%edi
  8030dd:	e9 40 ff ff ff       	jmp    803022 <__udivdi3+0x46>
  8030e2:	66 90                	xchg   %ax,%ax
  8030e4:	31 c0                	xor    %eax,%eax
  8030e6:	e9 37 ff ff ff       	jmp    803022 <__udivdi3+0x46>
  8030eb:	90                   	nop

008030ec <__umoddi3>:
  8030ec:	55                   	push   %ebp
  8030ed:	57                   	push   %edi
  8030ee:	56                   	push   %esi
  8030ef:	53                   	push   %ebx
  8030f0:	83 ec 1c             	sub    $0x1c,%esp
  8030f3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8030f7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8030fb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030ff:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803103:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803107:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80310b:	89 f3                	mov    %esi,%ebx
  80310d:	89 fa                	mov    %edi,%edx
  80310f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803113:	89 34 24             	mov    %esi,(%esp)
  803116:	85 c0                	test   %eax,%eax
  803118:	75 1a                	jne    803134 <__umoddi3+0x48>
  80311a:	39 f7                	cmp    %esi,%edi
  80311c:	0f 86 a2 00 00 00    	jbe    8031c4 <__umoddi3+0xd8>
  803122:	89 c8                	mov    %ecx,%eax
  803124:	89 f2                	mov    %esi,%edx
  803126:	f7 f7                	div    %edi
  803128:	89 d0                	mov    %edx,%eax
  80312a:	31 d2                	xor    %edx,%edx
  80312c:	83 c4 1c             	add    $0x1c,%esp
  80312f:	5b                   	pop    %ebx
  803130:	5e                   	pop    %esi
  803131:	5f                   	pop    %edi
  803132:	5d                   	pop    %ebp
  803133:	c3                   	ret    
  803134:	39 f0                	cmp    %esi,%eax
  803136:	0f 87 ac 00 00 00    	ja     8031e8 <__umoddi3+0xfc>
  80313c:	0f bd e8             	bsr    %eax,%ebp
  80313f:	83 f5 1f             	xor    $0x1f,%ebp
  803142:	0f 84 ac 00 00 00    	je     8031f4 <__umoddi3+0x108>
  803148:	bf 20 00 00 00       	mov    $0x20,%edi
  80314d:	29 ef                	sub    %ebp,%edi
  80314f:	89 fe                	mov    %edi,%esi
  803151:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803155:	89 e9                	mov    %ebp,%ecx
  803157:	d3 e0                	shl    %cl,%eax
  803159:	89 d7                	mov    %edx,%edi
  80315b:	89 f1                	mov    %esi,%ecx
  80315d:	d3 ef                	shr    %cl,%edi
  80315f:	09 c7                	or     %eax,%edi
  803161:	89 e9                	mov    %ebp,%ecx
  803163:	d3 e2                	shl    %cl,%edx
  803165:	89 14 24             	mov    %edx,(%esp)
  803168:	89 d8                	mov    %ebx,%eax
  80316a:	d3 e0                	shl    %cl,%eax
  80316c:	89 c2                	mov    %eax,%edx
  80316e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803172:	d3 e0                	shl    %cl,%eax
  803174:	89 44 24 04          	mov    %eax,0x4(%esp)
  803178:	8b 44 24 08          	mov    0x8(%esp),%eax
  80317c:	89 f1                	mov    %esi,%ecx
  80317e:	d3 e8                	shr    %cl,%eax
  803180:	09 d0                	or     %edx,%eax
  803182:	d3 eb                	shr    %cl,%ebx
  803184:	89 da                	mov    %ebx,%edx
  803186:	f7 f7                	div    %edi
  803188:	89 d3                	mov    %edx,%ebx
  80318a:	f7 24 24             	mull   (%esp)
  80318d:	89 c6                	mov    %eax,%esi
  80318f:	89 d1                	mov    %edx,%ecx
  803191:	39 d3                	cmp    %edx,%ebx
  803193:	0f 82 87 00 00 00    	jb     803220 <__umoddi3+0x134>
  803199:	0f 84 91 00 00 00    	je     803230 <__umoddi3+0x144>
  80319f:	8b 54 24 04          	mov    0x4(%esp),%edx
  8031a3:	29 f2                	sub    %esi,%edx
  8031a5:	19 cb                	sbb    %ecx,%ebx
  8031a7:	89 d8                	mov    %ebx,%eax
  8031a9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8031ad:	d3 e0                	shl    %cl,%eax
  8031af:	89 e9                	mov    %ebp,%ecx
  8031b1:	d3 ea                	shr    %cl,%edx
  8031b3:	09 d0                	or     %edx,%eax
  8031b5:	89 e9                	mov    %ebp,%ecx
  8031b7:	d3 eb                	shr    %cl,%ebx
  8031b9:	89 da                	mov    %ebx,%edx
  8031bb:	83 c4 1c             	add    $0x1c,%esp
  8031be:	5b                   	pop    %ebx
  8031bf:	5e                   	pop    %esi
  8031c0:	5f                   	pop    %edi
  8031c1:	5d                   	pop    %ebp
  8031c2:	c3                   	ret    
  8031c3:	90                   	nop
  8031c4:	89 fd                	mov    %edi,%ebp
  8031c6:	85 ff                	test   %edi,%edi
  8031c8:	75 0b                	jne    8031d5 <__umoddi3+0xe9>
  8031ca:	b8 01 00 00 00       	mov    $0x1,%eax
  8031cf:	31 d2                	xor    %edx,%edx
  8031d1:	f7 f7                	div    %edi
  8031d3:	89 c5                	mov    %eax,%ebp
  8031d5:	89 f0                	mov    %esi,%eax
  8031d7:	31 d2                	xor    %edx,%edx
  8031d9:	f7 f5                	div    %ebp
  8031db:	89 c8                	mov    %ecx,%eax
  8031dd:	f7 f5                	div    %ebp
  8031df:	89 d0                	mov    %edx,%eax
  8031e1:	e9 44 ff ff ff       	jmp    80312a <__umoddi3+0x3e>
  8031e6:	66 90                	xchg   %ax,%ax
  8031e8:	89 c8                	mov    %ecx,%eax
  8031ea:	89 f2                	mov    %esi,%edx
  8031ec:	83 c4 1c             	add    $0x1c,%esp
  8031ef:	5b                   	pop    %ebx
  8031f0:	5e                   	pop    %esi
  8031f1:	5f                   	pop    %edi
  8031f2:	5d                   	pop    %ebp
  8031f3:	c3                   	ret    
  8031f4:	3b 04 24             	cmp    (%esp),%eax
  8031f7:	72 06                	jb     8031ff <__umoddi3+0x113>
  8031f9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8031fd:	77 0f                	ja     80320e <__umoddi3+0x122>
  8031ff:	89 f2                	mov    %esi,%edx
  803201:	29 f9                	sub    %edi,%ecx
  803203:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803207:	89 14 24             	mov    %edx,(%esp)
  80320a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80320e:	8b 44 24 04          	mov    0x4(%esp),%eax
  803212:	8b 14 24             	mov    (%esp),%edx
  803215:	83 c4 1c             	add    $0x1c,%esp
  803218:	5b                   	pop    %ebx
  803219:	5e                   	pop    %esi
  80321a:	5f                   	pop    %edi
  80321b:	5d                   	pop    %ebp
  80321c:	c3                   	ret    
  80321d:	8d 76 00             	lea    0x0(%esi),%esi
  803220:	2b 04 24             	sub    (%esp),%eax
  803223:	19 fa                	sbb    %edi,%edx
  803225:	89 d1                	mov    %edx,%ecx
  803227:	89 c6                	mov    %eax,%esi
  803229:	e9 71 ff ff ff       	jmp    80319f <__umoddi3+0xb3>
  80322e:	66 90                	xchg   %ax,%ax
  803230:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803234:	72 ea                	jb     803220 <__umoddi3+0x134>
  803236:	89 d9                	mov    %ebx,%ecx
  803238:	e9 62 ff ff ff       	jmp    80319f <__umoddi3+0xb3>
