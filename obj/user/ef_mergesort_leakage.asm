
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
  80004b:	e8 fa 1c 00 00       	call   801d4a <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 e0 2b 80 00       	push   $0x802be0
  800058:	e8 71 0c 00 00       	call   800cce <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 e2 2b 80 00       	push   $0x802be2
  800068:	e8 61 0c 00 00       	call   800cce <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 f8 2b 80 00       	push   $0x802bf8
  800078:	e8 51 0c 00 00       	call   800cce <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 e2 2b 80 00       	push   $0x802be2
  800088:	e8 41 0c 00 00       	call   800cce <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 e0 2b 80 00       	push   $0x802be0
  800098:	e8 31 0c 00 00       	call   800cce <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		cprintf("Enter the number of elements: ");
  8000a0:	83 ec 0c             	sub    $0xc,%esp
  8000a3:	68 10 2c 80 00       	push   $0x802c10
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
  8000d2:	68 2f 2c 80 00       	push   $0x802c2f
  8000d7:	e8 f2 0b 00 00       	call   800cce <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000e2:	c1 e0 02             	shl    $0x2,%eax
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	50                   	push   %eax
  8000e9:	e8 38 1b 00 00       	call   801c26 <malloc>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	68 34 2c 80 00       	push   $0x802c34
  8000fc:	e8 cd 0b 00 00       	call   800cce <cprintf>
  800101:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  800104:	83 ec 0c             	sub    $0xc,%esp
  800107:	68 56 2c 80 00       	push   $0x802c56
  80010c:	e8 bd 0b 00 00       	call   800cce <cprintf>
  800111:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	68 64 2c 80 00       	push   $0x802c64
  80011c:	e8 ad 0b 00 00       	call   800cce <cprintf>
  800121:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800124:	83 ec 0c             	sub    $0xc,%esp
  800127:	68 73 2c 80 00       	push   $0x802c73
  80012c:	e8 9d 0b 00 00       	call   800cce <cprintf>
  800131:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800134:	83 ec 0c             	sub    $0xc,%esp
  800137:	68 83 2c 80 00       	push   $0x802c83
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
  800189:	e8 d6 1b 00 00       	call   801d64 <sys_unlock_cons>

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
  8001fe:	e8 47 1b 00 00       	call   801d4a <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  800203:	83 ec 0c             	sub    $0xc,%esp
  800206:	68 8c 2c 80 00       	push   $0x802c8c
  80020b:	e8 be 0a 00 00       	call   800cce <cprintf>
  800210:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  800213:	e8 4c 1b 00 00       	call   801d64 <sys_unlock_cons>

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
  800235:	68 c0 2c 80 00       	push   $0x802cc0
  80023a:	6a 58                	push   $0x58
  80023c:	68 e2 2c 80 00       	push   $0x802ce2
  800241:	e8 ba 07 00 00       	call   800a00 <_panic>
		else
		{
			sys_lock_cons();
  800246:	e8 ff 1a 00 00       	call   801d4a <sys_lock_cons>
			cprintf("===============================================\n") ;
  80024b:	83 ec 0c             	sub    $0xc,%esp
  80024e:	68 00 2d 80 00       	push   $0x802d00
  800253:	e8 76 0a 00 00       	call   800cce <cprintf>
  800258:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80025b:	83 ec 0c             	sub    $0xc,%esp
  80025e:	68 34 2d 80 00       	push   $0x802d34
  800263:	e8 66 0a 00 00       	call   800cce <cprintf>
  800268:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80026b:	83 ec 0c             	sub    $0xc,%esp
  80026e:	68 68 2d 80 00       	push   $0x802d68
  800273:	e8 56 0a 00 00       	call   800cce <cprintf>
  800278:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80027b:	e8 e4 1a 00 00       	call   801d64 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800280:	e8 c5 1a 00 00       	call   801d4a <sys_lock_cons>
		Chose = 0 ;
  800285:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800289:	eb 50                	jmp    8002db <_main+0x2a3>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80028b:	83 ec 0c             	sub    $0xc,%esp
  80028e:	68 9a 2d 80 00       	push   $0x802d9a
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
  8002e7:	e8 78 1a 00 00       	call   801d64 <sys_unlock_cons>

	} while (Chose == 'y');
  8002ec:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002f0:	0f 84 52 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002f6:	e8 cf 1d 00 00       	call   8020ca <inctst>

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
  80048d:	68 e0 2b 80 00       	push   $0x802be0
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
  8004af:	68 b8 2d 80 00       	push   $0x802db8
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
  8004dd:	68 2f 2c 80 00       	push   $0x802c2f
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
  800583:	e8 9e 16 00 00       	call   801c26 <malloc>
  800588:	83 c4 10             	add    $0x10,%esp
  80058b:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80058e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800591:	c1 e0 02             	shl    $0x2,%eax
  800594:	83 ec 0c             	sub    $0xc,%esp
  800597:	50                   	push   %eax
  800598:	e8 89 16 00 00       	call   801c26 <malloc>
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
  800756:	e8 37 17 00 00       	call   801e92 <sys_cputc>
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
  800767:	e8 c5 15 00 00       	call   801d31 <sys_cgetc>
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
  800790:	e8 2d 18 00 00       	call   801fc2 <sys_getenvindex>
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
  800801:	bb 3b 2f 80 00       	mov    $0x802f3b,%ebx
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
  800839:	e8 84 19 00 00       	call   8021c2 <sys_utilities>
  80083e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800841:	e8 04 15 00 00       	call   801d4a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800846:	83 ec 0c             	sub    $0xc,%esp
  800849:	68 d8 2d 80 00       	push   $0x802dd8
  80084e:	e8 7b 04 00 00       	call   800cce <cprintf>
  800853:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800856:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800859:	85 c0                	test   %eax,%eax
  80085b:	74 58                	je     8008b5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80085d:	e8 7e 19 00 00       	call   8021e0 <sys_get_optimal_num_faults>
  800862:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800865:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80086b:	bb 9f 2f 80 00       	mov    $0x802f9f,%ebx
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
  800898:	e8 25 19 00 00       	call   8021c2 <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008a0:	83 ec 08             	sub    $0x8,%esp
  8008a3:	ff 75 dc             	pushl  -0x24(%ebp)
  8008a6:	68 00 2e 80 00       	push   $0x802e00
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
  8008d0:	68 24 2e 80 00       	push   $0x802e24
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
  800901:	68 50 2e 80 00       	push   $0x802e50
  800906:	e8 c3 03 00 00       	call   800cce <cprintf>
  80090b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80090e:	a1 24 40 80 00       	mov    0x804024,%eax
  800913:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	50                   	push   %eax
  80091d:	68 ad 2e 80 00       	push   $0x802ead
  800922:	e8 a7 03 00 00       	call   800cce <cprintf>
  800927:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80092a:	83 ec 0c             	sub    $0xc,%esp
  80092d:	68 c6 2e 80 00       	push   $0x802ec6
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
  80095b:	68 e2 2e 80 00       	push   $0x802ee2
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
  800974:	68 f1 2e 80 00       	push   $0x802ef1
  800979:	e8 50 03 00 00       	call   800cce <cprintf>
  80097e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800981:	a1 24 40 80 00       	mov    0x804024,%eax
  800986:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80098c:	83 ec 08             	sub    $0x8,%esp
  80098f:	50                   	push   %eax
  800990:	68 f8 2e 80 00       	push   $0x802ef8
  800995:	e8 34 03 00 00       	call   800cce <cprintf>
  80099a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80099d:	a1 24 40 80 00       	mov    0x804024,%eax
  8009a2:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8009a8:	83 ec 08             	sub    $0x8,%esp
  8009ab:	50                   	push   %eax
  8009ac:	68 18 2f 80 00       	push   $0x802f18
  8009b1:	e8 18 03 00 00       	call   800cce <cprintf>
  8009b6:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009b9:	83 ec 0c             	sub    $0xc,%esp
  8009bc:	68 d8 2d 80 00       	push   $0x802dd8
  8009c1:	e8 08 03 00 00       	call   800cce <cprintf>
  8009c6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009c9:	e8 96 13 00 00       	call   801d64 <sys_unlock_cons>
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
  8009e7:	e8 a2 15 00 00       	call   801f8e <sys_destroy_env>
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
  8009f8:	e8 f7 15 00 00       	call   801ff4 <sys_exit_env>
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
  800a21:	68 04 30 80 00       	push   $0x803004
  800a26:	e8 a3 02 00 00       	call   800cce <cprintf>
  800a2b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a2e:	a1 04 40 80 00       	mov    0x804004,%eax
  800a33:	83 ec 0c             	sub    $0xc,%esp
  800a36:	ff 75 0c             	pushl  0xc(%ebp)
  800a39:	ff 75 08             	pushl  0x8(%ebp)
  800a3c:	50                   	push   %eax
  800a3d:	68 0c 30 80 00       	push   $0x80300c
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
  800a63:	68 34 30 80 00       	push   $0x803034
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
  800a92:	68 38 30 80 00       	push   $0x803038
  800a97:	6a 26                	push   $0x26
  800a99:	68 84 30 80 00       	push   $0x803084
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
  800b67:	68 90 30 80 00       	push   $0x803090
  800b6c:	6a 3a                	push   $0x3a
  800b6e:	68 84 30 80 00       	push   $0x803084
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
  800bda:	68 e4 30 80 00       	push   $0x8030e4
  800bdf:	6a 44                	push   $0x44
  800be1:	68 84 30 80 00       	push   $0x803084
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
  800c39:	e8 c8 10 00 00       	call   801d06 <sys_cputs>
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
  800cb7:	e8 4a 10 00 00       	call   801d06 <sys_cputs>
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
  800d46:	e8 ff 0f 00 00       	call   801d4a <sys_lock_cons>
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
  800d66:	e8 f9 0f 00 00       	call   801d64 <sys_unlock_cons>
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
  800db0:	e8 c7 1b 00 00       	call   80297c <__udivdi3>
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
  800e00:	e8 87 1c 00 00       	call   802a8c <__umoddi3>
  800e05:	83 c4 10             	add    $0x10,%esp
  800e08:	05 54 33 80 00       	add    $0x803354,%eax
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
  800f5b:	8b 04 85 78 33 80 00 	mov    0x803378(,%eax,4),%eax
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
  80103c:	8b 34 9d c0 31 80 00 	mov    0x8031c0(,%ebx,4),%esi
  801043:	85 f6                	test   %esi,%esi
  801045:	75 19                	jne    801060 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801047:	53                   	push   %ebx
  801048:	68 65 33 80 00       	push   $0x803365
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
  801061:	68 6e 33 80 00       	push   $0x80336e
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
  80108e:	be 71 33 80 00       	mov    $0x803371,%esi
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
  801bc2:	e8 87 06 00 00       	call   80224e <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bc7:	e8 31 05 00 00       	call   8020fd <sys_get_uheap_strategy>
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
  801bf5:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801bf8:	83 ec 04             	sub    $0x4,%esp
  801bfb:	68 e8 34 80 00       	push   $0x8034e8
  801c00:	6a 25                	push   $0x25
  801c02:	68 19 35 80 00       	push   $0x803519
  801c07:	e8 f4 ed ff ff       	call   800a00 <_panic>

00801c0c <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801c0c:	55                   	push   %ebp
  801c0d:	89 e5                	mov    %esp,%ebp
  801c0f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801c12:	83 ec 04             	sub    $0x4,%esp
  801c15:	68 28 35 80 00       	push   $0x803528
  801c1a:	6a 2f                	push   $0x2f
  801c1c:	68 19 35 80 00       	push   $0x803519
  801c21:	e8 da ed ff ff       	call   800a00 <_panic>

00801c26 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801c26:	55                   	push   %ebp
  801c27:	89 e5                	mov    %esp,%ebp
  801c29:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c2c:	e8 82 ff ff ff       	call   801bb3 <uheap_init>
	if (size == 0) return NULL ;
  801c31:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c35:	75 07                	jne    801c3e <malloc+0x18>
  801c37:	b8 00 00 00 00       	mov    $0x0,%eax
  801c3c:	eb 14                	jmp    801c52 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801c3e:	83 ec 04             	sub    $0x4,%esp
  801c41:	68 5c 35 80 00       	push   $0x80355c
  801c46:	6a 43                	push   $0x43
  801c48:	68 19 35 80 00       	push   $0x803519
  801c4d:	e8 ae ed ff ff       	call   800a00 <_panic>
}
  801c52:	c9                   	leave  
  801c53:	c3                   	ret    

00801c54 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801c54:	55                   	push   %ebp
  801c55:	89 e5                	mov    %esp,%ebp
  801c57:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801c5a:	83 ec 04             	sub    $0x4,%esp
  801c5d:	68 84 35 80 00       	push   $0x803584
  801c62:	6a 4e                	push   $0x4e
  801c64:	68 19 35 80 00       	push   $0x803519
  801c69:	e8 92 ed ff ff       	call   800a00 <_panic>

00801c6e <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c6e:	55                   	push   %ebp
  801c6f:	89 e5                	mov    %esp,%ebp
  801c71:	83 ec 18             	sub    $0x18,%esp
  801c74:	8b 45 10             	mov    0x10(%ebp),%eax
  801c77:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c7a:	e8 34 ff ff ff       	call   801bb3 <uheap_init>
	if (size == 0) return NULL ;
  801c7f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c83:	75 07                	jne    801c8c <smalloc+0x1e>
  801c85:	b8 00 00 00 00       	mov    $0x0,%eax
  801c8a:	eb 14                	jmp    801ca0 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801c8c:	83 ec 04             	sub    $0x4,%esp
  801c8f:	68 a8 35 80 00       	push   $0x8035a8
  801c94:	6a 5f                	push   $0x5f
  801c96:	68 19 35 80 00       	push   $0x803519
  801c9b:	e8 60 ed ff ff       	call   800a00 <_panic>
}
  801ca0:	c9                   	leave  
  801ca1:	c3                   	ret    

00801ca2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801ca2:	55                   	push   %ebp
  801ca3:	89 e5                	mov    %esp,%ebp
  801ca5:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ca8:	e8 06 ff ff ff       	call   801bb3 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801cad:	83 ec 04             	sub    $0x4,%esp
  801cb0:	68 d0 35 80 00       	push   $0x8035d0
  801cb5:	6a 6f                	push   $0x6f
  801cb7:	68 19 35 80 00       	push   $0x803519
  801cbc:	e8 3f ed ff ff       	call   800a00 <_panic>

00801cc1 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801cc1:	55                   	push   %ebp
  801cc2:	89 e5                	mov    %esp,%ebp
  801cc4:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801cc7:	83 ec 04             	sub    $0x4,%esp
  801cca:	68 f4 35 80 00       	push   $0x8035f4
  801ccf:	6a 7e                	push   $0x7e
  801cd1:	68 19 35 80 00       	push   $0x803519
  801cd6:	e8 25 ed ff ff       	call   800a00 <_panic>

00801cdb <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801cdb:	55                   	push   %ebp
  801cdc:	89 e5                	mov    %esp,%ebp
  801cde:	57                   	push   %edi
  801cdf:	56                   	push   %esi
  801ce0:	53                   	push   %ebx
  801ce1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cea:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ced:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801cf0:	8b 7d 18             	mov    0x18(%ebp),%edi
  801cf3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801cf6:	cd 30                	int    $0x30
  801cf8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cfb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801cfe:	83 c4 10             	add    $0x10,%esp
  801d01:	5b                   	pop    %ebx
  801d02:	5e                   	pop    %esi
  801d03:	5f                   	pop    %edi
  801d04:	5d                   	pop    %ebp
  801d05:	c3                   	ret    

00801d06 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d06:	55                   	push   %ebp
  801d07:	89 e5                	mov    %esp,%ebp
  801d09:	83 ec 04             	sub    $0x4,%esp
  801d0c:	8b 45 10             	mov    0x10(%ebp),%eax
  801d0f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d12:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d15:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d19:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1c:	6a 00                	push   $0x0
  801d1e:	51                   	push   %ecx
  801d1f:	52                   	push   %edx
  801d20:	ff 75 0c             	pushl  0xc(%ebp)
  801d23:	50                   	push   %eax
  801d24:	6a 00                	push   $0x0
  801d26:	e8 b0 ff ff ff       	call   801cdb <syscall>
  801d2b:	83 c4 18             	add    $0x18,%esp
}
  801d2e:	90                   	nop
  801d2f:	c9                   	leave  
  801d30:	c3                   	ret    

00801d31 <sys_cgetc>:

int
sys_cgetc(void)
{
  801d31:	55                   	push   %ebp
  801d32:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801d34:	6a 00                	push   $0x0
  801d36:	6a 00                	push   $0x0
  801d38:	6a 00                	push   $0x0
  801d3a:	6a 00                	push   $0x0
  801d3c:	6a 00                	push   $0x0
  801d3e:	6a 02                	push   $0x2
  801d40:	e8 96 ff ff ff       	call   801cdb <syscall>
  801d45:	83 c4 18             	add    $0x18,%esp
}
  801d48:	c9                   	leave  
  801d49:	c3                   	ret    

00801d4a <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d4a:	55                   	push   %ebp
  801d4b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d4d:	6a 00                	push   $0x0
  801d4f:	6a 00                	push   $0x0
  801d51:	6a 00                	push   $0x0
  801d53:	6a 00                	push   $0x0
  801d55:	6a 00                	push   $0x0
  801d57:	6a 03                	push   $0x3
  801d59:	e8 7d ff ff ff       	call   801cdb <syscall>
  801d5e:	83 c4 18             	add    $0x18,%esp
}
  801d61:	90                   	nop
  801d62:	c9                   	leave  
  801d63:	c3                   	ret    

00801d64 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d64:	55                   	push   %ebp
  801d65:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d67:	6a 00                	push   $0x0
  801d69:	6a 00                	push   $0x0
  801d6b:	6a 00                	push   $0x0
  801d6d:	6a 00                	push   $0x0
  801d6f:	6a 00                	push   $0x0
  801d71:	6a 04                	push   $0x4
  801d73:	e8 63 ff ff ff       	call   801cdb <syscall>
  801d78:	83 c4 18             	add    $0x18,%esp
}
  801d7b:	90                   	nop
  801d7c:	c9                   	leave  
  801d7d:	c3                   	ret    

00801d7e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d7e:	55                   	push   %ebp
  801d7f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d81:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d84:	8b 45 08             	mov    0x8(%ebp),%eax
  801d87:	6a 00                	push   $0x0
  801d89:	6a 00                	push   $0x0
  801d8b:	6a 00                	push   $0x0
  801d8d:	52                   	push   %edx
  801d8e:	50                   	push   %eax
  801d8f:	6a 08                	push   $0x8
  801d91:	e8 45 ff ff ff       	call   801cdb <syscall>
  801d96:	83 c4 18             	add    $0x18,%esp
}
  801d99:	c9                   	leave  
  801d9a:	c3                   	ret    

00801d9b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d9b:	55                   	push   %ebp
  801d9c:	89 e5                	mov    %esp,%ebp
  801d9e:	56                   	push   %esi
  801d9f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801da0:	8b 75 18             	mov    0x18(%ebp),%esi
  801da3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801da6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801da9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dac:	8b 45 08             	mov    0x8(%ebp),%eax
  801daf:	56                   	push   %esi
  801db0:	53                   	push   %ebx
  801db1:	51                   	push   %ecx
  801db2:	52                   	push   %edx
  801db3:	50                   	push   %eax
  801db4:	6a 09                	push   $0x9
  801db6:	e8 20 ff ff ff       	call   801cdb <syscall>
  801dbb:	83 c4 18             	add    $0x18,%esp
}
  801dbe:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801dc1:	5b                   	pop    %ebx
  801dc2:	5e                   	pop    %esi
  801dc3:	5d                   	pop    %ebp
  801dc4:	c3                   	ret    

00801dc5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801dc5:	55                   	push   %ebp
  801dc6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801dc8:	6a 00                	push   $0x0
  801dca:	6a 00                	push   $0x0
  801dcc:	6a 00                	push   $0x0
  801dce:	6a 00                	push   $0x0
  801dd0:	ff 75 08             	pushl  0x8(%ebp)
  801dd3:	6a 0a                	push   $0xa
  801dd5:	e8 01 ff ff ff       	call   801cdb <syscall>
  801dda:	83 c4 18             	add    $0x18,%esp
}
  801ddd:	c9                   	leave  
  801dde:	c3                   	ret    

00801ddf <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801ddf:	55                   	push   %ebp
  801de0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801de2:	6a 00                	push   $0x0
  801de4:	6a 00                	push   $0x0
  801de6:	6a 00                	push   $0x0
  801de8:	ff 75 0c             	pushl  0xc(%ebp)
  801deb:	ff 75 08             	pushl  0x8(%ebp)
  801dee:	6a 0b                	push   $0xb
  801df0:	e8 e6 fe ff ff       	call   801cdb <syscall>
  801df5:	83 c4 18             	add    $0x18,%esp
}
  801df8:	c9                   	leave  
  801df9:	c3                   	ret    

00801dfa <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 00                	push   $0x0
  801e01:	6a 00                	push   $0x0
  801e03:	6a 00                	push   $0x0
  801e05:	6a 00                	push   $0x0
  801e07:	6a 0c                	push   $0xc
  801e09:	e8 cd fe ff ff       	call   801cdb <syscall>
  801e0e:	83 c4 18             	add    $0x18,%esp
}
  801e11:	c9                   	leave  
  801e12:	c3                   	ret    

00801e13 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e13:	55                   	push   %ebp
  801e14:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e16:	6a 00                	push   $0x0
  801e18:	6a 00                	push   $0x0
  801e1a:	6a 00                	push   $0x0
  801e1c:	6a 00                	push   $0x0
  801e1e:	6a 00                	push   $0x0
  801e20:	6a 0d                	push   $0xd
  801e22:	e8 b4 fe ff ff       	call   801cdb <syscall>
  801e27:	83 c4 18             	add    $0x18,%esp
}
  801e2a:	c9                   	leave  
  801e2b:	c3                   	ret    

00801e2c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801e2c:	55                   	push   %ebp
  801e2d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801e2f:	6a 00                	push   $0x0
  801e31:	6a 00                	push   $0x0
  801e33:	6a 00                	push   $0x0
  801e35:	6a 00                	push   $0x0
  801e37:	6a 00                	push   $0x0
  801e39:	6a 0e                	push   $0xe
  801e3b:	e8 9b fe ff ff       	call   801cdb <syscall>
  801e40:	83 c4 18             	add    $0x18,%esp
}
  801e43:	c9                   	leave  
  801e44:	c3                   	ret    

00801e45 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e45:	55                   	push   %ebp
  801e46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	6a 0f                	push   $0xf
  801e54:	e8 82 fe ff ff       	call   801cdb <syscall>
  801e59:	83 c4 18             	add    $0x18,%esp
}
  801e5c:	c9                   	leave  
  801e5d:	c3                   	ret    

00801e5e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e5e:	55                   	push   %ebp
  801e5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e61:	6a 00                	push   $0x0
  801e63:	6a 00                	push   $0x0
  801e65:	6a 00                	push   $0x0
  801e67:	6a 00                	push   $0x0
  801e69:	ff 75 08             	pushl  0x8(%ebp)
  801e6c:	6a 10                	push   $0x10
  801e6e:	e8 68 fe ff ff       	call   801cdb <syscall>
  801e73:	83 c4 18             	add    $0x18,%esp
}
  801e76:	c9                   	leave  
  801e77:	c3                   	ret    

00801e78 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e78:	55                   	push   %ebp
  801e79:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e7b:	6a 00                	push   $0x0
  801e7d:	6a 00                	push   $0x0
  801e7f:	6a 00                	push   $0x0
  801e81:	6a 00                	push   $0x0
  801e83:	6a 00                	push   $0x0
  801e85:	6a 11                	push   $0x11
  801e87:	e8 4f fe ff ff       	call   801cdb <syscall>
  801e8c:	83 c4 18             	add    $0x18,%esp
}
  801e8f:	90                   	nop
  801e90:	c9                   	leave  
  801e91:	c3                   	ret    

00801e92 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e92:	55                   	push   %ebp
  801e93:	89 e5                	mov    %esp,%ebp
  801e95:	83 ec 04             	sub    $0x4,%esp
  801e98:	8b 45 08             	mov    0x8(%ebp),%eax
  801e9b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e9e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 00                	push   $0x0
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 00                	push   $0x0
  801eaa:	50                   	push   %eax
  801eab:	6a 01                	push   $0x1
  801ead:	e8 29 fe ff ff       	call   801cdb <syscall>
  801eb2:	83 c4 18             	add    $0x18,%esp
}
  801eb5:	90                   	nop
  801eb6:	c9                   	leave  
  801eb7:	c3                   	ret    

00801eb8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801eb8:	55                   	push   %ebp
  801eb9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 00                	push   $0x0
  801ec5:	6a 14                	push   $0x14
  801ec7:	e8 0f fe ff ff       	call   801cdb <syscall>
  801ecc:	83 c4 18             	add    $0x18,%esp
}
  801ecf:	90                   	nop
  801ed0:	c9                   	leave  
  801ed1:	c3                   	ret    

00801ed2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801ed2:	55                   	push   %ebp
  801ed3:	89 e5                	mov    %esp,%ebp
  801ed5:	83 ec 04             	sub    $0x4,%esp
  801ed8:	8b 45 10             	mov    0x10(%ebp),%eax
  801edb:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ede:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ee1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee8:	6a 00                	push   $0x0
  801eea:	51                   	push   %ecx
  801eeb:	52                   	push   %edx
  801eec:	ff 75 0c             	pushl  0xc(%ebp)
  801eef:	50                   	push   %eax
  801ef0:	6a 15                	push   $0x15
  801ef2:	e8 e4 fd ff ff       	call   801cdb <syscall>
  801ef7:	83 c4 18             	add    $0x18,%esp
}
  801efa:	c9                   	leave  
  801efb:	c3                   	ret    

00801efc <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801efc:	55                   	push   %ebp
  801efd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801eff:	8b 55 10             	mov    0x10(%ebp),%edx
  801f02:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	52                   	push   %edx
  801f0a:	50                   	push   %eax
  801f0b:	ff 75 08             	pushl  0x8(%ebp)
  801f0e:	6a 16                	push   $0x16
  801f10:	e8 c6 fd ff ff       	call   801cdb <syscall>
  801f15:	83 c4 18             	add    $0x18,%esp
}
  801f18:	c9                   	leave  
  801f19:	c3                   	ret    

00801f1a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f1a:	55                   	push   %ebp
  801f1b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f1d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f20:	8b 45 08             	mov    0x8(%ebp),%eax
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	6a 00                	push   $0x0
  801f29:	52                   	push   %edx
  801f2a:	50                   	push   %eax
  801f2b:	6a 17                	push   $0x17
  801f2d:	e8 a9 fd ff ff       	call   801cdb <syscall>
  801f32:	83 c4 18             	add    $0x18,%esp
}
  801f35:	c9                   	leave  
  801f36:	c3                   	ret    

00801f37 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801f37:	55                   	push   %ebp
  801f38:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f3a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f40:	6a 00                	push   $0x0
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	52                   	push   %edx
  801f47:	50                   	push   %eax
  801f48:	6a 18                	push   $0x18
  801f4a:	e8 8c fd ff ff       	call   801cdb <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f57:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5a:	6a 00                	push   $0x0
  801f5c:	ff 75 14             	pushl  0x14(%ebp)
  801f5f:	ff 75 10             	pushl  0x10(%ebp)
  801f62:	ff 75 0c             	pushl  0xc(%ebp)
  801f65:	50                   	push   %eax
  801f66:	6a 19                	push   $0x19
  801f68:	e8 6e fd ff ff       	call   801cdb <syscall>
  801f6d:	83 c4 18             	add    $0x18,%esp
}
  801f70:	c9                   	leave  
  801f71:	c3                   	ret    

00801f72 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f72:	55                   	push   %ebp
  801f73:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f75:	8b 45 08             	mov    0x8(%ebp),%eax
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	50                   	push   %eax
  801f81:	6a 1a                	push   $0x1a
  801f83:	e8 53 fd ff ff       	call   801cdb <syscall>
  801f88:	83 c4 18             	add    $0x18,%esp
}
  801f8b:	90                   	nop
  801f8c:	c9                   	leave  
  801f8d:	c3                   	ret    

00801f8e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f8e:	55                   	push   %ebp
  801f8f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f91:	8b 45 08             	mov    0x8(%ebp),%eax
  801f94:	6a 00                	push   $0x0
  801f96:	6a 00                	push   $0x0
  801f98:	6a 00                	push   $0x0
  801f9a:	6a 00                	push   $0x0
  801f9c:	50                   	push   %eax
  801f9d:	6a 1b                	push   $0x1b
  801f9f:	e8 37 fd ff ff       	call   801cdb <syscall>
  801fa4:	83 c4 18             	add    $0x18,%esp
}
  801fa7:	c9                   	leave  
  801fa8:	c3                   	ret    

00801fa9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801fa9:	55                   	push   %ebp
  801faa:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801fac:	6a 00                	push   $0x0
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	6a 00                	push   $0x0
  801fb6:	6a 05                	push   $0x5
  801fb8:	e8 1e fd ff ff       	call   801cdb <syscall>
  801fbd:	83 c4 18             	add    $0x18,%esp
}
  801fc0:	c9                   	leave  
  801fc1:	c3                   	ret    

00801fc2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801fc2:	55                   	push   %ebp
  801fc3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	6a 00                	push   $0x0
  801fcb:	6a 00                	push   $0x0
  801fcd:	6a 00                	push   $0x0
  801fcf:	6a 06                	push   $0x6
  801fd1:	e8 05 fd ff ff       	call   801cdb <syscall>
  801fd6:	83 c4 18             	add    $0x18,%esp
}
  801fd9:	c9                   	leave  
  801fda:	c3                   	ret    

00801fdb <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801fdb:	55                   	push   %ebp
  801fdc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801fde:	6a 00                	push   $0x0
  801fe0:	6a 00                	push   $0x0
  801fe2:	6a 00                	push   $0x0
  801fe4:	6a 00                	push   $0x0
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 07                	push   $0x7
  801fea:	e8 ec fc ff ff       	call   801cdb <syscall>
  801fef:	83 c4 18             	add    $0x18,%esp
}
  801ff2:	c9                   	leave  
  801ff3:	c3                   	ret    

00801ff4 <sys_exit_env>:


void sys_exit_env(void)
{
  801ff4:	55                   	push   %ebp
  801ff5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 1c                	push   $0x1c
  802003:	e8 d3 fc ff ff       	call   801cdb <syscall>
  802008:	83 c4 18             	add    $0x18,%esp
}
  80200b:	90                   	nop
  80200c:	c9                   	leave  
  80200d:	c3                   	ret    

0080200e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80200e:	55                   	push   %ebp
  80200f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802011:	6a 00                	push   $0x0
  802013:	6a 00                	push   $0x0
  802015:	ff 75 10             	pushl  0x10(%ebp)
  802018:	ff 75 0c             	pushl  0xc(%ebp)
  80201b:	ff 75 08             	pushl  0x8(%ebp)
  80201e:	6a 13                	push   $0x13
  802020:	e8 b6 fc ff ff       	call   801cdb <syscall>
  802025:	83 c4 18             	add    $0x18,%esp
	return ;
  802028:	90                   	nop
}
  802029:	c9                   	leave  
  80202a:	c3                   	ret    

0080202b <sys_rcr2>:
uint32 sys_rcr2()
{
  80202b:	55                   	push   %ebp
  80202c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80202e:	6a 00                	push   $0x0
  802030:	6a 00                	push   $0x0
  802032:	6a 00                	push   $0x0
  802034:	6a 00                	push   $0x0
  802036:	6a 00                	push   $0x0
  802038:	6a 1e                	push   $0x1e
  80203a:	e8 9c fc ff ff       	call   801cdb <syscall>
  80203f:	83 c4 18             	add    $0x18,%esp
}
  802042:	c9                   	leave  
  802043:	c3                   	ret    

00802044 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802044:	55                   	push   %ebp
  802045:	89 e5                	mov    %esp,%ebp
  802047:	83 ec 04             	sub    $0x4,%esp
  80204a:	8b 45 08             	mov    0x8(%ebp),%eax
  80204d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802050:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	6a 00                	push   $0x0
  80205a:	6a 00                	push   $0x0
  80205c:	50                   	push   %eax
  80205d:	6a 1f                	push   $0x1f
  80205f:	e8 77 fc ff ff       	call   801cdb <syscall>
  802064:	83 c4 18             	add    $0x18,%esp
	return ;
  802067:	90                   	nop
}
  802068:	c9                   	leave  
  802069:	c3                   	ret    

0080206a <rsttst>:
void rsttst()
{
  80206a:	55                   	push   %ebp
  80206b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80206d:	6a 00                	push   $0x0
  80206f:	6a 00                	push   $0x0
  802071:	6a 00                	push   $0x0
  802073:	6a 00                	push   $0x0
  802075:	6a 00                	push   $0x0
  802077:	6a 21                	push   $0x21
  802079:	e8 5d fc ff ff       	call   801cdb <syscall>
  80207e:	83 c4 18             	add    $0x18,%esp
	return ;
  802081:	90                   	nop
}
  802082:	c9                   	leave  
  802083:	c3                   	ret    

00802084 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802084:	55                   	push   %ebp
  802085:	89 e5                	mov    %esp,%ebp
  802087:	83 ec 04             	sub    $0x4,%esp
  80208a:	8b 45 14             	mov    0x14(%ebp),%eax
  80208d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802090:	8b 55 18             	mov    0x18(%ebp),%edx
  802093:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802097:	52                   	push   %edx
  802098:	50                   	push   %eax
  802099:	ff 75 10             	pushl  0x10(%ebp)
  80209c:	ff 75 0c             	pushl  0xc(%ebp)
  80209f:	ff 75 08             	pushl  0x8(%ebp)
  8020a2:	6a 20                	push   $0x20
  8020a4:	e8 32 fc ff ff       	call   801cdb <syscall>
  8020a9:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ac:	90                   	nop
}
  8020ad:	c9                   	leave  
  8020ae:	c3                   	ret    

008020af <chktst>:
void chktst(uint32 n)
{
  8020af:	55                   	push   %ebp
  8020b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 00                	push   $0x0
  8020ba:	ff 75 08             	pushl  0x8(%ebp)
  8020bd:	6a 22                	push   $0x22
  8020bf:	e8 17 fc ff ff       	call   801cdb <syscall>
  8020c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8020c7:	90                   	nop
}
  8020c8:	c9                   	leave  
  8020c9:	c3                   	ret    

008020ca <inctst>:

void inctst()
{
  8020ca:	55                   	push   %ebp
  8020cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	6a 23                	push   $0x23
  8020d9:	e8 fd fb ff ff       	call   801cdb <syscall>
  8020de:	83 c4 18             	add    $0x18,%esp
	return ;
  8020e1:	90                   	nop
}
  8020e2:	c9                   	leave  
  8020e3:	c3                   	ret    

008020e4 <gettst>:
uint32 gettst()
{
  8020e4:	55                   	push   %ebp
  8020e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8020e7:	6a 00                	push   $0x0
  8020e9:	6a 00                	push   $0x0
  8020eb:	6a 00                	push   $0x0
  8020ed:	6a 00                	push   $0x0
  8020ef:	6a 00                	push   $0x0
  8020f1:	6a 24                	push   $0x24
  8020f3:	e8 e3 fb ff ff       	call   801cdb <syscall>
  8020f8:	83 c4 18             	add    $0x18,%esp
}
  8020fb:	c9                   	leave  
  8020fc:	c3                   	ret    

008020fd <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020fd:	55                   	push   %ebp
  8020fe:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802100:	6a 00                	push   $0x0
  802102:	6a 00                	push   $0x0
  802104:	6a 00                	push   $0x0
  802106:	6a 00                	push   $0x0
  802108:	6a 00                	push   $0x0
  80210a:	6a 25                	push   $0x25
  80210c:	e8 ca fb ff ff       	call   801cdb <syscall>
  802111:	83 c4 18             	add    $0x18,%esp
  802114:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802119:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80211e:	c9                   	leave  
  80211f:	c3                   	ret    

00802120 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802120:	55                   	push   %ebp
  802121:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802123:	8b 45 08             	mov    0x8(%ebp),%eax
  802126:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80212b:	6a 00                	push   $0x0
  80212d:	6a 00                	push   $0x0
  80212f:	6a 00                	push   $0x0
  802131:	6a 00                	push   $0x0
  802133:	ff 75 08             	pushl  0x8(%ebp)
  802136:	6a 26                	push   $0x26
  802138:	e8 9e fb ff ff       	call   801cdb <syscall>
  80213d:	83 c4 18             	add    $0x18,%esp
	return ;
  802140:	90                   	nop
}
  802141:	c9                   	leave  
  802142:	c3                   	ret    

00802143 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802143:	55                   	push   %ebp
  802144:	89 e5                	mov    %esp,%ebp
  802146:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802147:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80214a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80214d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802150:	8b 45 08             	mov    0x8(%ebp),%eax
  802153:	6a 00                	push   $0x0
  802155:	53                   	push   %ebx
  802156:	51                   	push   %ecx
  802157:	52                   	push   %edx
  802158:	50                   	push   %eax
  802159:	6a 27                	push   $0x27
  80215b:	e8 7b fb ff ff       	call   801cdb <syscall>
  802160:	83 c4 18             	add    $0x18,%esp
}
  802163:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802166:	c9                   	leave  
  802167:	c3                   	ret    

00802168 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802168:	55                   	push   %ebp
  802169:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80216b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80216e:	8b 45 08             	mov    0x8(%ebp),%eax
  802171:	6a 00                	push   $0x0
  802173:	6a 00                	push   $0x0
  802175:	6a 00                	push   $0x0
  802177:	52                   	push   %edx
  802178:	50                   	push   %eax
  802179:	6a 28                	push   $0x28
  80217b:	e8 5b fb ff ff       	call   801cdb <syscall>
  802180:	83 c4 18             	add    $0x18,%esp
}
  802183:	c9                   	leave  
  802184:	c3                   	ret    

00802185 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802185:	55                   	push   %ebp
  802186:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802188:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80218b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80218e:	8b 45 08             	mov    0x8(%ebp),%eax
  802191:	6a 00                	push   $0x0
  802193:	51                   	push   %ecx
  802194:	ff 75 10             	pushl  0x10(%ebp)
  802197:	52                   	push   %edx
  802198:	50                   	push   %eax
  802199:	6a 29                	push   $0x29
  80219b:	e8 3b fb ff ff       	call   801cdb <syscall>
  8021a0:	83 c4 18             	add    $0x18,%esp
}
  8021a3:	c9                   	leave  
  8021a4:	c3                   	ret    

008021a5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8021a5:	55                   	push   %ebp
  8021a6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8021a8:	6a 00                	push   $0x0
  8021aa:	6a 00                	push   $0x0
  8021ac:	ff 75 10             	pushl  0x10(%ebp)
  8021af:	ff 75 0c             	pushl  0xc(%ebp)
  8021b2:	ff 75 08             	pushl  0x8(%ebp)
  8021b5:	6a 12                	push   $0x12
  8021b7:	e8 1f fb ff ff       	call   801cdb <syscall>
  8021bc:	83 c4 18             	add    $0x18,%esp
	return ;
  8021bf:	90                   	nop
}
  8021c0:	c9                   	leave  
  8021c1:	c3                   	ret    

008021c2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8021c2:	55                   	push   %ebp
  8021c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8021c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021cb:	6a 00                	push   $0x0
  8021cd:	6a 00                	push   $0x0
  8021cf:	6a 00                	push   $0x0
  8021d1:	52                   	push   %edx
  8021d2:	50                   	push   %eax
  8021d3:	6a 2a                	push   $0x2a
  8021d5:	e8 01 fb ff ff       	call   801cdb <syscall>
  8021da:	83 c4 18             	add    $0x18,%esp
	return;
  8021dd:	90                   	nop
}
  8021de:	c9                   	leave  
  8021df:	c3                   	ret    

008021e0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8021e0:	55                   	push   %ebp
  8021e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8021e3:	6a 00                	push   $0x0
  8021e5:	6a 00                	push   $0x0
  8021e7:	6a 00                	push   $0x0
  8021e9:	6a 00                	push   $0x0
  8021eb:	6a 00                	push   $0x0
  8021ed:	6a 2b                	push   $0x2b
  8021ef:	e8 e7 fa ff ff       	call   801cdb <syscall>
  8021f4:	83 c4 18             	add    $0x18,%esp
}
  8021f7:	c9                   	leave  
  8021f8:	c3                   	ret    

008021f9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021f9:	55                   	push   %ebp
  8021fa:	89 e5                	mov    %esp,%ebp
  8021fc:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021ff:	83 ec 04             	sub    $0x4,%esp
  802202:	68 18 36 80 00       	push   $0x803618
  802207:	68 0a 01 00 00       	push   $0x10a
  80220c:	68 28 36 80 00       	push   $0x803628
  802211:	e8 ea e7 ff ff       	call   800a00 <_panic>

00802216 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802216:	55                   	push   %ebp
  802217:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802219:	6a 00                	push   $0x0
  80221b:	6a 00                	push   $0x0
  80221d:	6a 00                	push   $0x0
  80221f:	ff 75 0c             	pushl  0xc(%ebp)
  802222:	ff 75 08             	pushl  0x8(%ebp)
  802225:	6a 33                	push   $0x33
  802227:	e8 af fa ff ff       	call   801cdb <syscall>
  80222c:	83 c4 18             	add    $0x18,%esp
	return;
  80222f:	90                   	nop
}
  802230:	c9                   	leave  
  802231:	c3                   	ret    

00802232 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802232:	55                   	push   %ebp
  802233:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802235:	6a 00                	push   $0x0
  802237:	6a 00                	push   $0x0
  802239:	6a 00                	push   $0x0
  80223b:	ff 75 0c             	pushl  0xc(%ebp)
  80223e:	ff 75 08             	pushl  0x8(%ebp)
  802241:	6a 34                	push   $0x34
  802243:	e8 93 fa ff ff       	call   801cdb <syscall>
  802248:	83 c4 18             	add    $0x18,%esp
	return ;
  80224b:	90                   	nop
}
  80224c:	c9                   	leave  
  80224d:	c3                   	ret    

0080224e <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80224e:	55                   	push   %ebp
  80224f:	89 e5                	mov    %esp,%ebp
  802251:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802254:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80225b:	eb 36                	jmp    802293 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80225d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802260:	c1 e0 04             	shl    $0x4,%eax
  802263:	05 60 40 80 00       	add    $0x804060,%eax
  802268:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80226e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802271:	c1 e0 04             	shl    $0x4,%eax
  802274:	05 64 40 80 00       	add    $0x804064,%eax
  802279:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80227f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802282:	c1 e0 04             	shl    $0x4,%eax
  802285:	05 6c 40 80 00       	add    $0x80406c,%eax
  80228a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802290:	ff 45 fc             	incl   -0x4(%ebp)
  802293:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802297:	7e c4                	jle    80225d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802299:	90                   	nop
  80229a:	c9                   	leave  
  80229b:	c3                   	ret    

0080229c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80229c:	55                   	push   %ebp
  80229d:	89 e5                	mov    %esp,%ebp
  80229f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022a2:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8022a9:	eb 24                	jmp    8022cf <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8022ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ae:	c1 e0 04             	shl    $0x4,%eax
  8022b1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8022b6:	8b 00                	mov    (%eax),%eax
  8022b8:	83 ec 04             	sub    $0x4,%esp
  8022bb:	50                   	push   %eax
  8022bc:	ff 75 f4             	pushl  -0xc(%ebp)
  8022bf:	68 38 36 80 00       	push   $0x803638
  8022c4:	e8 05 ea ff ff       	call   800cce <cprintf>
  8022c9:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022cc:	ff 45 f4             	incl   -0xc(%ebp)
  8022cf:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8022d3:	7e d6                	jle    8022ab <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8022d5:	90                   	nop
  8022d6:	c9                   	leave  
  8022d7:	c3                   	ret    

008022d8 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8022d8:	55                   	push   %ebp
  8022d9:	89 e5                	mov    %esp,%ebp
  8022db:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8022de:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022e2:	75 07                	jne    8022eb <get_block_size+0x13>
			return 0;
  8022e4:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e9:	eb 1c                	jmp    802307 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8022eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ee:	83 e8 0a             	sub    $0xa,%eax
  8022f1:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8022f4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022f7:	8a 00                	mov    (%eax),%al
  8022f9:	0f b6 c0             	movzbl %al,%eax
  8022fc:	ba 01 00 00 00       	mov    $0x1,%edx
  802301:	88 c1                	mov    %al,%cl
  802303:	d3 e2                	shl    %cl,%edx
  802305:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802307:	c9                   	leave  
  802308:	c3                   	ret    

00802309 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802309:	55                   	push   %ebp
  80230a:	89 e5                	mov    %esp,%ebp
  80230c:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  80230f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802313:	75 0a                	jne    80231f <alloc_block+0x16>
			return NULL;
  802315:	b8 00 00 00 00       	mov    $0x0,%eax
  80231a:	e9 b7 02 00 00       	jmp    8025d6 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  80231f:	8b 45 08             	mov    0x8(%ebp),%eax
  802322:	83 c0 0a             	add    $0xa,%eax
  802325:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802328:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  80232f:	eb 03                	jmp    802334 <alloc_block+0x2b>
		{
			target_level++;
  802331:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802334:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802337:	ba 01 00 00 00       	mov    $0x1,%edx
  80233c:	88 c1                	mov    %al,%cl
  80233e:	d3 e2                	shl    %cl,%edx
  802340:	89 d0                	mov    %edx,%eax
  802342:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802345:	72 ea                	jb     802331 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  802347:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80234b:	7e 0a                	jle    802357 <alloc_block+0x4e>
			return NULL;
  80234d:	b8 00 00 00 00       	mov    $0x0,%eax
  802352:	e9 7f 02 00 00       	jmp    8025d6 <alloc_block+0x2cd>

		int current_level = target_level;
  802357:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80235a:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80235d:	eb 03                	jmp    802362 <alloc_block+0x59>
		{
			current_level++;
  80235f:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802362:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802366:	7f 11                	jg     802379 <alloc_block+0x70>
  802368:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80236b:	c1 e0 04             	shl    $0x4,%eax
  80236e:	05 60 40 80 00       	add    $0x804060,%eax
  802373:	8b 00                	mov    (%eax),%eax
  802375:	85 c0                	test   %eax,%eax
  802377:	74 e6                	je     80235f <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802379:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80237d:	0f 8e 94 00 00 00    	jle    802417 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802383:	e8 6a f8 ff ff       	call   801bf2 <create_buddy_space>
  802388:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  80238b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80238f:	75 0a                	jne    80239b <alloc_block+0x92>
				return NULL;
  802391:	b8 00 00 00 00       	mov    $0x0,%eax
  802396:	e9 3b 02 00 00       	jmp    8025d6 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  80239b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80239e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8023a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023a4:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8023a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023aa:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8023ae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023b2:	75 14                	jne    8023c8 <alloc_block+0xbf>
  8023b4:	83 ec 04             	sub    $0x4,%esp
  8023b7:	68 48 36 80 00       	push   $0x803648
  8023bc:	6a 5b                	push   $0x5b
  8023be:	68 6b 36 80 00       	push   $0x80366b
  8023c3:	e8 38 e6 ff ff       	call   800a00 <_panic>
  8023c8:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8023ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023d1:	89 50 02             	mov    %edx,0x2(%eax)
  8023d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023d7:	8b 40 02             	mov    0x2(%eax),%eax
  8023da:	85 c0                	test   %eax,%eax
  8023dc:	74 0d                	je     8023eb <alloc_block+0xe2>
  8023de:	a1 10 41 80 00       	mov    0x804110,%eax
  8023e3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8023e6:	89 50 06             	mov    %edx,0x6(%eax)
  8023e9:	eb 08                	jmp    8023f3 <alloc_block+0xea>
  8023eb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023ee:	a3 14 41 80 00       	mov    %eax,0x804114
  8023f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023f6:	a3 10 41 80 00       	mov    %eax,0x804110
  8023fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023fe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802405:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80240a:	40                   	inc    %eax
  80240b:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802410:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802417:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80241a:	c1 e0 04             	shl    $0x4,%eax
  80241d:	05 60 40 80 00       	add    $0x804060,%eax
  802422:	8b 00                	mov    (%eax),%eax
  802424:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802427:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80242b:	75 14                	jne    802441 <alloc_block+0x138>
  80242d:	83 ec 04             	sub    $0x4,%esp
  802430:	68 83 36 80 00       	push   $0x803683
  802435:	6a 60                	push   $0x60
  802437:	68 6b 36 80 00       	push   $0x80366b
  80243c:	e8 bf e5 ff ff       	call   800a00 <_panic>
  802441:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802444:	8b 40 02             	mov    0x2(%eax),%eax
  802447:	85 c0                	test   %eax,%eax
  802449:	74 11                	je     80245c <alloc_block+0x153>
  80244b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80244e:	8b 40 02             	mov    0x2(%eax),%eax
  802451:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802454:	8b 52 06             	mov    0x6(%edx),%edx
  802457:	89 50 06             	mov    %edx,0x6(%eax)
  80245a:	eb 14                	jmp    802470 <alloc_block+0x167>
  80245c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80245f:	8b 40 06             	mov    0x6(%eax),%eax
  802462:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802465:	c1 e2 04             	shl    $0x4,%edx
  802468:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80246e:	89 02                	mov    %eax,(%edx)
  802470:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802473:	8b 40 06             	mov    0x6(%eax),%eax
  802476:	85 c0                	test   %eax,%eax
  802478:	74 11                	je     80248b <alloc_block+0x182>
  80247a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80247d:	8b 40 06             	mov    0x6(%eax),%eax
  802480:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802483:	8b 52 02             	mov    0x2(%edx),%edx
  802486:	89 50 02             	mov    %edx,0x2(%eax)
  802489:	eb 14                	jmp    80249f <alloc_block+0x196>
  80248b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80248e:	8b 40 02             	mov    0x2(%eax),%eax
  802491:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802494:	c1 e2 04             	shl    $0x4,%edx
  802497:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80249d:	89 02                	mov    %eax,(%edx)
  80249f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024a2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8024a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024ac:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b6:	c1 e0 04             	shl    $0x4,%eax
  8024b9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024be:	8b 00                	mov    (%eax),%eax
  8024c0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024c6:	c1 e0 04             	shl    $0x4,%eax
  8024c9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024ce:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  8024d0:	e9 de 00 00 00       	jmp    8025b3 <alloc_block+0x2aa>
		{
			current_level--;
  8024d5:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  8024d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024db:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  8024de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024e1:	ba 01 00 00 00       	mov    $0x1,%edx
  8024e6:	88 c1                	mov    %al,%cl
  8024e8:	d3 e2                	shl    %cl,%edx
  8024ea:	89 d0                	mov    %edx,%eax
  8024ec:	89 c2                	mov    %eax,%edx
  8024ee:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024f1:	01 d0                	add    %edx,%eax
  8024f3:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8024f6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024f9:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8024fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ff:	88 c2                	mov    %al,%dl
  802501:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802504:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802506:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802509:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  80250d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802510:	88 c2                	mov    %al,%dl
  802512:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802515:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802517:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80251a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  80251e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802522:	75 14                	jne    802538 <alloc_block+0x22f>
  802524:	83 ec 04             	sub    $0x4,%esp
  802527:	68 48 36 80 00       	push   $0x803648
  80252c:	6a 70                	push   $0x70
  80252e:	68 6b 36 80 00       	push   $0x80366b
  802533:	e8 c8 e4 ff ff       	call   800a00 <_panic>
  802538:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80253b:	c1 e0 04             	shl    $0x4,%eax
  80253e:	05 60 40 80 00       	add    $0x804060,%eax
  802543:	8b 10                	mov    (%eax),%edx
  802545:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802548:	89 50 02             	mov    %edx,0x2(%eax)
  80254b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254e:	8b 40 02             	mov    0x2(%eax),%eax
  802551:	85 c0                	test   %eax,%eax
  802553:	74 15                	je     80256a <alloc_block+0x261>
  802555:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802558:	c1 e0 04             	shl    $0x4,%eax
  80255b:	05 60 40 80 00       	add    $0x804060,%eax
  802560:	8b 00                	mov    (%eax),%eax
  802562:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802565:	89 50 06             	mov    %edx,0x6(%eax)
  802568:	eb 11                	jmp    80257b <alloc_block+0x272>
  80256a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80256d:	c1 e0 04             	shl    $0x4,%eax
  802570:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802576:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802579:	89 02                	mov    %eax,(%edx)
  80257b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80257e:	c1 e0 04             	shl    $0x4,%eax
  802581:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802587:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80258a:	89 02                	mov    %eax,(%edx)
  80258c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80258f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802596:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802599:	c1 e0 04             	shl    $0x4,%eax
  80259c:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025a1:	8b 00                	mov    (%eax),%eax
  8025a3:	8d 50 01             	lea    0x1(%eax),%edx
  8025a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025a9:	c1 e0 04             	shl    $0x4,%eax
  8025ac:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025b1:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8025b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025b6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8025b9:	0f 8f 16 ff ff ff    	jg     8024d5 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  8025bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c2:	88 c2                	mov    %al,%dl
  8025c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025c7:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  8025c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025cc:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  8025d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025d3:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  8025d6:	c9                   	leave  
  8025d7:	c3                   	ret    

008025d8 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8025d8:	55                   	push   %ebp
  8025d9:	89 e5                	mov    %esp,%ebp
  8025db:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8025de:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8025e2:	0f 84 6e 03 00 00    	je     802956 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8025e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025eb:	83 e8 0a             	sub    $0xa,%eax
  8025ee:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  8025f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025f4:	8a 40 01             	mov    0x1(%eax),%al
  8025f7:	84 c0                	test   %al,%al
  8025f9:	0f 85 5a 03 00 00    	jne    802959 <free_block+0x381>
			return;

		int current_level = block->level;
  8025ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802602:	8a 00                	mov    (%eax),%al
  802604:	0f b6 c0             	movzbl %al,%eax
  802607:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  80260a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80260d:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802611:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802614:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802617:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80261a:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80261d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802620:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802625:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802628:	e9 34 01 00 00       	jmp    802761 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  80262d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802630:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802633:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802636:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802639:	ba 01 00 00 00       	mov    $0x1,%edx
  80263e:	88 c1                	mov    %al,%cl
  802640:	d3 e2                	shl    %cl,%edx
  802642:	89 d0                	mov    %edx,%eax
  802644:	33 45 e0             	xor    -0x20(%ebp),%eax
  802647:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80264a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80264d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802650:	01 d0                	add    %edx,%eax
  802652:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802655:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802658:	05 00 10 00 00       	add    $0x1000,%eax
  80265d:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802660:	0f 86 07 01 00 00    	jbe    80276d <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802666:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802669:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  80266c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80266f:	8a 40 01             	mov    0x1(%eax),%al
  802672:	84 c0                	test   %al,%al
  802674:	0f 84 f4 00 00 00    	je     80276e <free_block+0x196>
  80267a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80267d:	8a 00                	mov    (%eax),%al
  80267f:	0f b6 c0             	movzbl %al,%eax
  802682:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802685:	0f 85 e3 00 00 00    	jne    80276e <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  80268b:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80268f:	75 17                	jne    8026a8 <free_block+0xd0>
  802691:	83 ec 04             	sub    $0x4,%esp
  802694:	68 83 36 80 00       	push   $0x803683
  802699:	68 9f 00 00 00       	push   $0x9f
  80269e:	68 6b 36 80 00       	push   $0x80366b
  8026a3:	e8 58 e3 ff ff       	call   800a00 <_panic>
  8026a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026ab:	8b 40 02             	mov    0x2(%eax),%eax
  8026ae:	85 c0                	test   %eax,%eax
  8026b0:	74 11                	je     8026c3 <free_block+0xeb>
  8026b2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026b5:	8b 40 02             	mov    0x2(%eax),%eax
  8026b8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026bb:	8b 52 06             	mov    0x6(%edx),%edx
  8026be:	89 50 06             	mov    %edx,0x6(%eax)
  8026c1:	eb 14                	jmp    8026d7 <free_block+0xff>
  8026c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026c6:	8b 40 06             	mov    0x6(%eax),%eax
  8026c9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8026cc:	c1 e2 04             	shl    $0x4,%edx
  8026cf:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8026d5:	89 02                	mov    %eax,(%edx)
  8026d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026da:	8b 40 06             	mov    0x6(%eax),%eax
  8026dd:	85 c0                	test   %eax,%eax
  8026df:	74 11                	je     8026f2 <free_block+0x11a>
  8026e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026e4:	8b 40 06             	mov    0x6(%eax),%eax
  8026e7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026ea:	8b 52 02             	mov    0x2(%edx),%edx
  8026ed:	89 50 02             	mov    %edx,0x2(%eax)
  8026f0:	eb 14                	jmp    802706 <free_block+0x12e>
  8026f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026f5:	8b 40 02             	mov    0x2(%eax),%eax
  8026f8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8026fb:	c1 e2 04             	shl    $0x4,%edx
  8026fe:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802704:	89 02                	mov    %eax,(%edx)
  802706:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802709:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802710:	8b 45 d4             	mov    -0x2c(%ebp),%eax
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

				if ((uint32)buddy < (uint32)block)
  802737:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80273a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80273d:	39 c2                	cmp    %eax,%edx
  80273f:	73 06                	jae    802747 <free_block+0x16f>
				{
					block = buddy;
  802741:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802744:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802747:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  80274a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80274d:	88 c2                	mov    %al,%dl
  80274f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802752:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802754:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802757:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  80275b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80275e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802761:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802765:	0f 8e c2 fe ff ff    	jle    80262d <free_block+0x55>
  80276b:	eb 01                	jmp    80276e <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80276d:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  80276e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802772:	0f 85 44 01 00 00    	jne    8028bc <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802778:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277b:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80277e:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802781:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802784:	80 f4 08             	xor    $0x8,%ah
  802787:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80278a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80278d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802790:	01 d0                	add    %edx,%eax
  802792:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802795:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802798:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  80279b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80279e:	8a 40 01             	mov    0x1(%eax),%al
  8027a1:	84 c0                	test   %al,%al
  8027a3:	0f 84 a9 00 00 00    	je     802852 <free_block+0x27a>
  8027a9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027ac:	8a 00                	mov    (%eax),%al
  8027ae:	3c 0b                	cmp    $0xb,%al
  8027b0:	0f 85 9c 00 00 00    	jne    802852 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8027b6:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8027ba:	75 17                	jne    8027d3 <free_block+0x1fb>
  8027bc:	83 ec 04             	sub    $0x4,%esp
  8027bf:	68 83 36 80 00       	push   $0x803683
  8027c4:	68 bb 00 00 00       	push   $0xbb
  8027c9:	68 6b 36 80 00       	push   $0x80366b
  8027ce:	e8 2d e2 ff ff       	call   800a00 <_panic>
  8027d3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027d6:	8b 40 02             	mov    0x2(%eax),%eax
  8027d9:	85 c0                	test   %eax,%eax
  8027db:	74 11                	je     8027ee <free_block+0x216>
  8027dd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027e0:	8b 40 02             	mov    0x2(%eax),%eax
  8027e3:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8027e6:	8b 52 06             	mov    0x6(%edx),%edx
  8027e9:	89 50 06             	mov    %edx,0x6(%eax)
  8027ec:	eb 0b                	jmp    8027f9 <free_block+0x221>
  8027ee:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027f1:	8b 40 06             	mov    0x6(%eax),%eax
  8027f4:	a3 14 41 80 00       	mov    %eax,0x804114
  8027f9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027fc:	8b 40 06             	mov    0x6(%eax),%eax
  8027ff:	85 c0                	test   %eax,%eax
  802801:	74 11                	je     802814 <free_block+0x23c>
  802803:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802806:	8b 40 06             	mov    0x6(%eax),%eax
  802809:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80280c:	8b 52 02             	mov    0x2(%edx),%edx
  80280f:	89 50 02             	mov    %edx,0x2(%eax)
  802812:	eb 0b                	jmp    80281f <free_block+0x247>
  802814:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802817:	8b 40 02             	mov    0x2(%eax),%eax
  80281a:	a3 10 41 80 00       	mov    %eax,0x804110
  80281f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802822:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802829:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80282c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802833:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802838:	48                   	dec    %eax
  802839:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  80283e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802841:	83 ec 0c             	sub    $0xc,%esp
  802844:	50                   	push   %eax
  802845:	e8 c2 f3 ff ff       	call   801c0c <delete_buddy_space>
  80284a:	83 c4 10             	add    $0x10,%esp
  80284d:	e9 08 01 00 00       	jmp    80295a <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802852:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802856:	75 17                	jne    80286f <free_block+0x297>
  802858:	83 ec 04             	sub    $0x4,%esp
  80285b:	68 a4 36 80 00       	push   $0x8036a4
  802860:	68 c0 00 00 00       	push   $0xc0
  802865:	68 6b 36 80 00       	push   $0x80366b
  80286a:	e8 91 e1 ff ff       	call   800a00 <_panic>
  80286f:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802875:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802878:	89 50 06             	mov    %edx,0x6(%eax)
  80287b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287e:	8b 40 06             	mov    0x6(%eax),%eax
  802881:	85 c0                	test   %eax,%eax
  802883:	74 0d                	je     802892 <free_block+0x2ba>
  802885:	a1 14 41 80 00       	mov    0x804114,%eax
  80288a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80288d:	89 50 02             	mov    %edx,0x2(%eax)
  802890:	eb 08                	jmp    80289a <free_block+0x2c2>
  802892:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802895:	a3 10 41 80 00       	mov    %eax,0x804110
  80289a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80289d:	a3 14 41 80 00       	mov    %eax,0x804114
  8028a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028ac:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8028b1:	40                   	inc    %eax
  8028b2:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8028b7:	e9 9e 00 00 00       	jmp    80295a <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8028bc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8028c0:	75 17                	jne    8028d9 <free_block+0x301>
  8028c2:	83 ec 04             	sub    $0x4,%esp
  8028c5:	68 a4 36 80 00       	push   $0x8036a4
  8028ca:	68 c5 00 00 00       	push   $0xc5
  8028cf:	68 6b 36 80 00       	push   $0x80366b
  8028d4:	e8 27 e1 ff ff       	call   800a00 <_panic>
  8028d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028dc:	c1 e0 04             	shl    $0x4,%eax
  8028df:	05 64 40 80 00       	add    $0x804064,%eax
  8028e4:	8b 10                	mov    (%eax),%edx
  8028e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e9:	89 50 06             	mov    %edx,0x6(%eax)
  8028ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ef:	8b 40 06             	mov    0x6(%eax),%eax
  8028f2:	85 c0                	test   %eax,%eax
  8028f4:	74 15                	je     80290b <free_block+0x333>
  8028f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f9:	c1 e0 04             	shl    $0x4,%eax
  8028fc:	05 64 40 80 00       	add    $0x804064,%eax
  802901:	8b 00                	mov    (%eax),%eax
  802903:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802906:	89 50 02             	mov    %edx,0x2(%eax)
  802909:	eb 11                	jmp    80291c <free_block+0x344>
  80290b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80290e:	c1 e0 04             	shl    $0x4,%eax
  802911:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291a:	89 02                	mov    %eax,(%edx)
  80291c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80291f:	c1 e0 04             	shl    $0x4,%eax
  802922:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802928:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292b:	89 02                	mov    %eax,(%edx)
  80292d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802930:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802937:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80293a:	c1 e0 04             	shl    $0x4,%eax
  80293d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802942:	8b 00                	mov    (%eax),%eax
  802944:	8d 50 01             	lea    0x1(%eax),%edx
  802947:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294a:	c1 e0 04             	shl    $0x4,%eax
  80294d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802952:	89 10                	mov    %edx,(%eax)
  802954:	eb 04                	jmp    80295a <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802956:	90                   	nop
  802957:	eb 01                	jmp    80295a <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802959:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  80295a:	c9                   	leave  
  80295b:	c3                   	ret    

0080295c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80295c:	55                   	push   %ebp
  80295d:	89 e5                	mov    %esp,%ebp
  80295f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802962:	83 ec 04             	sub    $0x4,%esp
  802965:	68 c8 36 80 00       	push   $0x8036c8
  80296a:	68 d6 00 00 00       	push   $0xd6
  80296f:	68 6b 36 80 00       	push   $0x80366b
  802974:	e8 87 e0 ff ff       	call   800a00 <_panic>
  802979:	66 90                	xchg   %ax,%ax
  80297b:	90                   	nop

0080297c <__udivdi3>:
  80297c:	55                   	push   %ebp
  80297d:	57                   	push   %edi
  80297e:	56                   	push   %esi
  80297f:	53                   	push   %ebx
  802980:	83 ec 1c             	sub    $0x1c,%esp
  802983:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802987:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80298b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80298f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802993:	89 ca                	mov    %ecx,%edx
  802995:	89 f8                	mov    %edi,%eax
  802997:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80299b:	85 f6                	test   %esi,%esi
  80299d:	75 2d                	jne    8029cc <__udivdi3+0x50>
  80299f:	39 cf                	cmp    %ecx,%edi
  8029a1:	77 65                	ja     802a08 <__udivdi3+0x8c>
  8029a3:	89 fd                	mov    %edi,%ebp
  8029a5:	85 ff                	test   %edi,%edi
  8029a7:	75 0b                	jne    8029b4 <__udivdi3+0x38>
  8029a9:	b8 01 00 00 00       	mov    $0x1,%eax
  8029ae:	31 d2                	xor    %edx,%edx
  8029b0:	f7 f7                	div    %edi
  8029b2:	89 c5                	mov    %eax,%ebp
  8029b4:	31 d2                	xor    %edx,%edx
  8029b6:	89 c8                	mov    %ecx,%eax
  8029b8:	f7 f5                	div    %ebp
  8029ba:	89 c1                	mov    %eax,%ecx
  8029bc:	89 d8                	mov    %ebx,%eax
  8029be:	f7 f5                	div    %ebp
  8029c0:	89 cf                	mov    %ecx,%edi
  8029c2:	89 fa                	mov    %edi,%edx
  8029c4:	83 c4 1c             	add    $0x1c,%esp
  8029c7:	5b                   	pop    %ebx
  8029c8:	5e                   	pop    %esi
  8029c9:	5f                   	pop    %edi
  8029ca:	5d                   	pop    %ebp
  8029cb:	c3                   	ret    
  8029cc:	39 ce                	cmp    %ecx,%esi
  8029ce:	77 28                	ja     8029f8 <__udivdi3+0x7c>
  8029d0:	0f bd fe             	bsr    %esi,%edi
  8029d3:	83 f7 1f             	xor    $0x1f,%edi
  8029d6:	75 40                	jne    802a18 <__udivdi3+0x9c>
  8029d8:	39 ce                	cmp    %ecx,%esi
  8029da:	72 0a                	jb     8029e6 <__udivdi3+0x6a>
  8029dc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8029e0:	0f 87 9e 00 00 00    	ja     802a84 <__udivdi3+0x108>
  8029e6:	b8 01 00 00 00       	mov    $0x1,%eax
  8029eb:	89 fa                	mov    %edi,%edx
  8029ed:	83 c4 1c             	add    $0x1c,%esp
  8029f0:	5b                   	pop    %ebx
  8029f1:	5e                   	pop    %esi
  8029f2:	5f                   	pop    %edi
  8029f3:	5d                   	pop    %ebp
  8029f4:	c3                   	ret    
  8029f5:	8d 76 00             	lea    0x0(%esi),%esi
  8029f8:	31 ff                	xor    %edi,%edi
  8029fa:	31 c0                	xor    %eax,%eax
  8029fc:	89 fa                	mov    %edi,%edx
  8029fe:	83 c4 1c             	add    $0x1c,%esp
  802a01:	5b                   	pop    %ebx
  802a02:	5e                   	pop    %esi
  802a03:	5f                   	pop    %edi
  802a04:	5d                   	pop    %ebp
  802a05:	c3                   	ret    
  802a06:	66 90                	xchg   %ax,%ax
  802a08:	89 d8                	mov    %ebx,%eax
  802a0a:	f7 f7                	div    %edi
  802a0c:	31 ff                	xor    %edi,%edi
  802a0e:	89 fa                	mov    %edi,%edx
  802a10:	83 c4 1c             	add    $0x1c,%esp
  802a13:	5b                   	pop    %ebx
  802a14:	5e                   	pop    %esi
  802a15:	5f                   	pop    %edi
  802a16:	5d                   	pop    %ebp
  802a17:	c3                   	ret    
  802a18:	bd 20 00 00 00       	mov    $0x20,%ebp
  802a1d:	89 eb                	mov    %ebp,%ebx
  802a1f:	29 fb                	sub    %edi,%ebx
  802a21:	89 f9                	mov    %edi,%ecx
  802a23:	d3 e6                	shl    %cl,%esi
  802a25:	89 c5                	mov    %eax,%ebp
  802a27:	88 d9                	mov    %bl,%cl
  802a29:	d3 ed                	shr    %cl,%ebp
  802a2b:	89 e9                	mov    %ebp,%ecx
  802a2d:	09 f1                	or     %esi,%ecx
  802a2f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802a33:	89 f9                	mov    %edi,%ecx
  802a35:	d3 e0                	shl    %cl,%eax
  802a37:	89 c5                	mov    %eax,%ebp
  802a39:	89 d6                	mov    %edx,%esi
  802a3b:	88 d9                	mov    %bl,%cl
  802a3d:	d3 ee                	shr    %cl,%esi
  802a3f:	89 f9                	mov    %edi,%ecx
  802a41:	d3 e2                	shl    %cl,%edx
  802a43:	8b 44 24 08          	mov    0x8(%esp),%eax
  802a47:	88 d9                	mov    %bl,%cl
  802a49:	d3 e8                	shr    %cl,%eax
  802a4b:	09 c2                	or     %eax,%edx
  802a4d:	89 d0                	mov    %edx,%eax
  802a4f:	89 f2                	mov    %esi,%edx
  802a51:	f7 74 24 0c          	divl   0xc(%esp)
  802a55:	89 d6                	mov    %edx,%esi
  802a57:	89 c3                	mov    %eax,%ebx
  802a59:	f7 e5                	mul    %ebp
  802a5b:	39 d6                	cmp    %edx,%esi
  802a5d:	72 19                	jb     802a78 <__udivdi3+0xfc>
  802a5f:	74 0b                	je     802a6c <__udivdi3+0xf0>
  802a61:	89 d8                	mov    %ebx,%eax
  802a63:	31 ff                	xor    %edi,%edi
  802a65:	e9 58 ff ff ff       	jmp    8029c2 <__udivdi3+0x46>
  802a6a:	66 90                	xchg   %ax,%ax
  802a6c:	8b 54 24 08          	mov    0x8(%esp),%edx
  802a70:	89 f9                	mov    %edi,%ecx
  802a72:	d3 e2                	shl    %cl,%edx
  802a74:	39 c2                	cmp    %eax,%edx
  802a76:	73 e9                	jae    802a61 <__udivdi3+0xe5>
  802a78:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802a7b:	31 ff                	xor    %edi,%edi
  802a7d:	e9 40 ff ff ff       	jmp    8029c2 <__udivdi3+0x46>
  802a82:	66 90                	xchg   %ax,%ax
  802a84:	31 c0                	xor    %eax,%eax
  802a86:	e9 37 ff ff ff       	jmp    8029c2 <__udivdi3+0x46>
  802a8b:	90                   	nop

00802a8c <__umoddi3>:
  802a8c:	55                   	push   %ebp
  802a8d:	57                   	push   %edi
  802a8e:	56                   	push   %esi
  802a8f:	53                   	push   %ebx
  802a90:	83 ec 1c             	sub    $0x1c,%esp
  802a93:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802a97:	8b 74 24 34          	mov    0x34(%esp),%esi
  802a9b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a9f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802aa3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802aa7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802aab:	89 f3                	mov    %esi,%ebx
  802aad:	89 fa                	mov    %edi,%edx
  802aaf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802ab3:	89 34 24             	mov    %esi,(%esp)
  802ab6:	85 c0                	test   %eax,%eax
  802ab8:	75 1a                	jne    802ad4 <__umoddi3+0x48>
  802aba:	39 f7                	cmp    %esi,%edi
  802abc:	0f 86 a2 00 00 00    	jbe    802b64 <__umoddi3+0xd8>
  802ac2:	89 c8                	mov    %ecx,%eax
  802ac4:	89 f2                	mov    %esi,%edx
  802ac6:	f7 f7                	div    %edi
  802ac8:	89 d0                	mov    %edx,%eax
  802aca:	31 d2                	xor    %edx,%edx
  802acc:	83 c4 1c             	add    $0x1c,%esp
  802acf:	5b                   	pop    %ebx
  802ad0:	5e                   	pop    %esi
  802ad1:	5f                   	pop    %edi
  802ad2:	5d                   	pop    %ebp
  802ad3:	c3                   	ret    
  802ad4:	39 f0                	cmp    %esi,%eax
  802ad6:	0f 87 ac 00 00 00    	ja     802b88 <__umoddi3+0xfc>
  802adc:	0f bd e8             	bsr    %eax,%ebp
  802adf:	83 f5 1f             	xor    $0x1f,%ebp
  802ae2:	0f 84 ac 00 00 00    	je     802b94 <__umoddi3+0x108>
  802ae8:	bf 20 00 00 00       	mov    $0x20,%edi
  802aed:	29 ef                	sub    %ebp,%edi
  802aef:	89 fe                	mov    %edi,%esi
  802af1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802af5:	89 e9                	mov    %ebp,%ecx
  802af7:	d3 e0                	shl    %cl,%eax
  802af9:	89 d7                	mov    %edx,%edi
  802afb:	89 f1                	mov    %esi,%ecx
  802afd:	d3 ef                	shr    %cl,%edi
  802aff:	09 c7                	or     %eax,%edi
  802b01:	89 e9                	mov    %ebp,%ecx
  802b03:	d3 e2                	shl    %cl,%edx
  802b05:	89 14 24             	mov    %edx,(%esp)
  802b08:	89 d8                	mov    %ebx,%eax
  802b0a:	d3 e0                	shl    %cl,%eax
  802b0c:	89 c2                	mov    %eax,%edx
  802b0e:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b12:	d3 e0                	shl    %cl,%eax
  802b14:	89 44 24 04          	mov    %eax,0x4(%esp)
  802b18:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b1c:	89 f1                	mov    %esi,%ecx
  802b1e:	d3 e8                	shr    %cl,%eax
  802b20:	09 d0                	or     %edx,%eax
  802b22:	d3 eb                	shr    %cl,%ebx
  802b24:	89 da                	mov    %ebx,%edx
  802b26:	f7 f7                	div    %edi
  802b28:	89 d3                	mov    %edx,%ebx
  802b2a:	f7 24 24             	mull   (%esp)
  802b2d:	89 c6                	mov    %eax,%esi
  802b2f:	89 d1                	mov    %edx,%ecx
  802b31:	39 d3                	cmp    %edx,%ebx
  802b33:	0f 82 87 00 00 00    	jb     802bc0 <__umoddi3+0x134>
  802b39:	0f 84 91 00 00 00    	je     802bd0 <__umoddi3+0x144>
  802b3f:	8b 54 24 04          	mov    0x4(%esp),%edx
  802b43:	29 f2                	sub    %esi,%edx
  802b45:	19 cb                	sbb    %ecx,%ebx
  802b47:	89 d8                	mov    %ebx,%eax
  802b49:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802b4d:	d3 e0                	shl    %cl,%eax
  802b4f:	89 e9                	mov    %ebp,%ecx
  802b51:	d3 ea                	shr    %cl,%edx
  802b53:	09 d0                	or     %edx,%eax
  802b55:	89 e9                	mov    %ebp,%ecx
  802b57:	d3 eb                	shr    %cl,%ebx
  802b59:	89 da                	mov    %ebx,%edx
  802b5b:	83 c4 1c             	add    $0x1c,%esp
  802b5e:	5b                   	pop    %ebx
  802b5f:	5e                   	pop    %esi
  802b60:	5f                   	pop    %edi
  802b61:	5d                   	pop    %ebp
  802b62:	c3                   	ret    
  802b63:	90                   	nop
  802b64:	89 fd                	mov    %edi,%ebp
  802b66:	85 ff                	test   %edi,%edi
  802b68:	75 0b                	jne    802b75 <__umoddi3+0xe9>
  802b6a:	b8 01 00 00 00       	mov    $0x1,%eax
  802b6f:	31 d2                	xor    %edx,%edx
  802b71:	f7 f7                	div    %edi
  802b73:	89 c5                	mov    %eax,%ebp
  802b75:	89 f0                	mov    %esi,%eax
  802b77:	31 d2                	xor    %edx,%edx
  802b79:	f7 f5                	div    %ebp
  802b7b:	89 c8                	mov    %ecx,%eax
  802b7d:	f7 f5                	div    %ebp
  802b7f:	89 d0                	mov    %edx,%eax
  802b81:	e9 44 ff ff ff       	jmp    802aca <__umoddi3+0x3e>
  802b86:	66 90                	xchg   %ax,%ax
  802b88:	89 c8                	mov    %ecx,%eax
  802b8a:	89 f2                	mov    %esi,%edx
  802b8c:	83 c4 1c             	add    $0x1c,%esp
  802b8f:	5b                   	pop    %ebx
  802b90:	5e                   	pop    %esi
  802b91:	5f                   	pop    %edi
  802b92:	5d                   	pop    %ebp
  802b93:	c3                   	ret    
  802b94:	3b 04 24             	cmp    (%esp),%eax
  802b97:	72 06                	jb     802b9f <__umoddi3+0x113>
  802b99:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802b9d:	77 0f                	ja     802bae <__umoddi3+0x122>
  802b9f:	89 f2                	mov    %esi,%edx
  802ba1:	29 f9                	sub    %edi,%ecx
  802ba3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802ba7:	89 14 24             	mov    %edx,(%esp)
  802baa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802bae:	8b 44 24 04          	mov    0x4(%esp),%eax
  802bb2:	8b 14 24             	mov    (%esp),%edx
  802bb5:	83 c4 1c             	add    $0x1c,%esp
  802bb8:	5b                   	pop    %ebx
  802bb9:	5e                   	pop    %esi
  802bba:	5f                   	pop    %edi
  802bbb:	5d                   	pop    %ebp
  802bbc:	c3                   	ret    
  802bbd:	8d 76 00             	lea    0x0(%esi),%esi
  802bc0:	2b 04 24             	sub    (%esp),%eax
  802bc3:	19 fa                	sbb    %edi,%edx
  802bc5:	89 d1                	mov    %edx,%ecx
  802bc7:	89 c6                	mov    %eax,%esi
  802bc9:	e9 71 ff ff ff       	jmp    802b3f <__umoddi3+0xb3>
  802bce:	66 90                	xchg   %ax,%ax
  802bd0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802bd4:	72 ea                	jb     802bc0 <__umoddi3+0x134>
  802bd6:	89 d9                	mov    %ebx,%ecx
  802bd8:	e9 62 ff ff ff       	jmp    802b3f <__umoddi3+0xb3>
