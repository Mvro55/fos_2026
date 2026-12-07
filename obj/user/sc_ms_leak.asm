
obj/user/sc_ms_leak:     file format elf32-i386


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
  800031:	e8 05 07 00 00       	call   80073b <libmain>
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
  80004b:	e8 12 23 00 00       	call   802362 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 00 32 80 00       	push   $0x803200
  800058:	e8 28 0c 00 00       	call   800c85 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 02 32 80 00       	push   $0x803202
  800068:	e8 18 0c 00 00       	call   800c85 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 18 32 80 00       	push   $0x803218
  800078:	e8 08 0c 00 00       	call   800c85 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 02 32 80 00       	push   $0x803202
  800088:	e8 f8 0b 00 00       	call   800c85 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 00 32 80 00       	push   $0x803200
  800098:	e8 e8 0b 00 00       	call   800c85 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 100000;
  8000a0:	c7 45 ec a0 86 01 00 	movl   $0x186a0,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 30 32 80 00       	push   $0x803230
  8000b2:	e8 ce 0b 00 00       	call   800c85 <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 54 32 80 00       	push   $0x803254
  8000c2:	e8 be 0b 00 00       	call   800c85 <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 76 32 80 00       	push   $0x803276
  8000d2:	e8 ae 0b 00 00       	call   800c85 <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 84 32 80 00       	push   $0x803284
  8000e2:	e8 9e 0b 00 00       	call   800c85 <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 93 32 80 00       	push   $0x803293
  8000f2:	e8 8e 0b 00 00       	call   800c85 <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 a3 32 80 00       	push   $0x8032a3
  800102:	e8 7e 0b 00 00       	call   800c85 <cprintf>
  800107:	83 c4 10             	add    $0x10,%esp
			Chose = 'c' ;
  80010a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  80010e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800112:	83 ec 0c             	sub    $0xc,%esp
  800115:	50                   	push   %eax
  800116:	e8 de 05 00 00       	call   8006f9 <cputchar>
  80011b:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80011e:	83 ec 0c             	sub    $0xc,%esp
  800121:	6a 0a                	push   $0xa
  800123:	e8 d1 05 00 00       	call   8006f9 <cputchar>
  800128:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80012b:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80012f:	74 0c                	je     80013d <_main+0x105>
  800131:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800135:	74 06                	je     80013d <_main+0x105>
  800137:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80013b:	75 bd                	jne    8000fa <_main+0xc2>

		//2012: lock the interrupt
		sys_unlock_cons();
  80013d:	e8 3a 22 00 00       	call   80237c <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800142:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800145:	c1 e0 02             	shl    $0x2,%eax
  800148:	83 ec 0c             	sub    $0xc,%esp
  80014b:	50                   	push   %eax
  80014c:	e8 bd 1b 00 00       	call   801d0e <malloc>
  800151:	83 c4 10             	add    $0x10,%esp
  800154:	89 45 e8             	mov    %eax,-0x18(%ebp)

		int  i ;
		switch (Chose)
  800157:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80015b:	83 f8 62             	cmp    $0x62,%eax
  80015e:	74 1d                	je     80017d <_main+0x145>
  800160:	83 f8 63             	cmp    $0x63,%eax
  800163:	74 2b                	je     800190 <_main+0x158>
  800165:	83 f8 61             	cmp    $0x61,%eax
  800168:	75 39                	jne    8001a3 <_main+0x16b>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80016a:	83 ec 08             	sub    $0x8,%esp
  80016d:	ff 75 ec             	pushl  -0x14(%ebp)
  800170:	ff 75 e8             	pushl  -0x18(%ebp)
  800173:	e8 e7 01 00 00       	call   80035f <InitializeAscending>
  800178:	83 c4 10             	add    $0x10,%esp
			break ;
  80017b:	eb 37                	jmp    8001b4 <_main+0x17c>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  80017d:	83 ec 08             	sub    $0x8,%esp
  800180:	ff 75 ec             	pushl  -0x14(%ebp)
  800183:	ff 75 e8             	pushl  -0x18(%ebp)
  800186:	e8 05 02 00 00       	call   800390 <InitializeIdentical>
  80018b:	83 c4 10             	add    $0x10,%esp
			break ;
  80018e:	eb 24                	jmp    8001b4 <_main+0x17c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800190:	83 ec 08             	sub    $0x8,%esp
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 27 02 00 00       	call   8003c5 <InitializeSemiRandom>
  80019e:	83 c4 10             	add    $0x10,%esp
			break ;
  8001a1:	eb 11                	jmp    8001b4 <_main+0x17c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001a3:	83 ec 08             	sub    $0x8,%esp
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	ff 75 e8             	pushl  -0x18(%ebp)
  8001ac:	e8 14 02 00 00       	call   8003c5 <InitializeSemiRandom>
  8001b1:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001b4:	83 ec 04             	sub    $0x4,%esp
  8001b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8001ba:	6a 01                	push   $0x1
  8001bc:	ff 75 e8             	pushl  -0x18(%ebp)
  8001bf:	e8 e0 02 00 00       	call   8004a4 <MSort>
  8001c4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001c7:	e8 96 21 00 00       	call   802362 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001cc:	83 ec 0c             	sub    $0xc,%esp
  8001cf:	68 ac 32 80 00       	push   $0x8032ac
  8001d4:	e8 ac 0a 00 00       	call   800c85 <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001dc:	e8 9b 21 00 00       	call   80237c <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001e1:	83 ec 08             	sub    $0x8,%esp
  8001e4:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e7:	ff 75 e8             	pushl  -0x18(%ebp)
  8001ea:	e8 c6 00 00 00       	call   8002b5 <CheckSorted>
  8001ef:	83 c4 10             	add    $0x10,%esp
  8001f2:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001f5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001f9:	75 14                	jne    80020f <_main+0x1d7>
  8001fb:	83 ec 04             	sub    $0x4,%esp
  8001fe:	68 e0 32 80 00       	push   $0x8032e0
  800203:	6a 4e                	push   $0x4e
  800205:	68 02 33 80 00       	push   $0x803302
  80020a:	e8 a8 07 00 00       	call   8009b7 <_panic>
		else
		{
			sys_lock_cons();
  80020f:	e8 4e 21 00 00       	call   802362 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800214:	83 ec 0c             	sub    $0xc,%esp
  800217:	68 14 33 80 00       	push   $0x803314
  80021c:	e8 64 0a 00 00       	call   800c85 <cprintf>
  800221:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 48 33 80 00       	push   $0x803348
  80022c:	e8 54 0a 00 00       	call   800c85 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 7c 33 80 00       	push   $0x80337c
  80023c:	e8 44 0a 00 00       	call   800c85 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800244:	e8 33 21 00 00       	call   80237c <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800249:	e8 14 21 00 00       	call   802362 <sys_lock_cons>
		Chose = 0 ;
  80024e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800252:	eb 3e                	jmp    800292 <_main+0x25a>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800254:	83 ec 0c             	sub    $0xc,%esp
  800257:	68 ae 33 80 00       	push   $0x8033ae
  80025c:	e8 24 0a 00 00       	call   800c85 <cprintf>
  800261:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800264:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
			cputchar(Chose);
  800268:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	50                   	push   %eax
  800270:	e8 84 04 00 00       	call   8006f9 <cputchar>
  800275:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800278:	83 ec 0c             	sub    $0xc,%esp
  80027b:	6a 0a                	push   $0xa
  80027d:	e8 77 04 00 00       	call   8006f9 <cputchar>
  800282:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800285:	83 ec 0c             	sub    $0xc,%esp
  800288:	6a 0a                	push   $0xa
  80028a:	e8 6a 04 00 00       	call   8006f9 <cputchar>
  80028f:	83 c4 10             	add    $0x10,%esp

		//free(Elements) ;

		sys_lock_cons();
		Chose = 0 ;
		while (Chose != 'y' && Chose != 'n')
  800292:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800296:	74 06                	je     80029e <_main+0x266>
  800298:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  80029c:	75 b6                	jne    800254 <_main+0x21c>
			Chose = 'n' ;
			cputchar(Chose);
			cputchar('\n');
			cputchar('\n');
		}
		sys_unlock_cons();
  80029e:	e8 d9 20 00 00       	call   80237c <sys_unlock_cons>

	} while (Chose == 'y');
  8002a3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a7:	0f 84 9b fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002ad:	e8 30 24 00 00       	call   8026e2 <inctst>

}
  8002b2:	90                   	nop
  8002b3:	c9                   	leave  
  8002b4:	c3                   	ret    

008002b5 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002b5:	55                   	push   %ebp
  8002b6:	89 e5                	mov    %esp,%ebp
  8002b8:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002bb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002c2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002c9:	eb 33                	jmp    8002fe <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8002d8:	01 d0                	add    %edx,%eax
  8002da:	8b 10                	mov    (%eax),%edx
  8002dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002df:	40                   	inc    %eax
  8002e0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ea:	01 c8                	add    %ecx,%eax
  8002ec:	8b 00                	mov    (%eax),%eax
  8002ee:	39 c2                	cmp    %eax,%edx
  8002f0:	7e 09                	jle    8002fb <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002f9:	eb 0c                	jmp    800307 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002fb:	ff 45 f8             	incl   -0x8(%ebp)
  8002fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800301:	48                   	dec    %eax
  800302:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800305:	7f c4                	jg     8002cb <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800307:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80030a:	c9                   	leave  
  80030b:	c3                   	ret    

0080030c <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80030c:	55                   	push   %ebp
  80030d:	89 e5                	mov    %esp,%ebp
  80030f:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800312:	8b 45 0c             	mov    0xc(%ebp),%eax
  800315:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80031c:	8b 45 08             	mov    0x8(%ebp),%eax
  80031f:	01 d0                	add    %edx,%eax
  800321:	8b 00                	mov    (%eax),%eax
  800323:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800326:	8b 45 0c             	mov    0xc(%ebp),%eax
  800329:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800330:	8b 45 08             	mov    0x8(%ebp),%eax
  800333:	01 c2                	add    %eax,%edx
  800335:	8b 45 10             	mov    0x10(%ebp),%eax
  800338:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80033f:	8b 45 08             	mov    0x8(%ebp),%eax
  800342:	01 c8                	add    %ecx,%eax
  800344:	8b 00                	mov    (%eax),%eax
  800346:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800348:	8b 45 10             	mov    0x10(%ebp),%eax
  80034b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800352:	8b 45 08             	mov    0x8(%ebp),%eax
  800355:	01 c2                	add    %eax,%edx
  800357:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80035a:	89 02                	mov    %eax,(%edx)
}
  80035c:	90                   	nop
  80035d:	c9                   	leave  
  80035e:	c3                   	ret    

0080035f <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80035f:	55                   	push   %ebp
  800360:	89 e5                	mov    %esp,%ebp
  800362:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800365:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80036c:	eb 17                	jmp    800385 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80036e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800371:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800378:	8b 45 08             	mov    0x8(%ebp),%eax
  80037b:	01 c2                	add    %eax,%edx
  80037d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800380:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800382:	ff 45 fc             	incl   -0x4(%ebp)
  800385:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800388:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80038b:	7c e1                	jl     80036e <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80038d:	90                   	nop
  80038e:	c9                   	leave  
  80038f:	c3                   	ret    

00800390 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800390:	55                   	push   %ebp
  800391:	89 e5                	mov    %esp,%ebp
  800393:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800396:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80039d:	eb 1b                	jmp    8003ba <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  80039f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003a2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ac:	01 c2                	add    %eax,%edx
  8003ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b1:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003b4:	48                   	dec    %eax
  8003b5:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003b7:	ff 45 fc             	incl   -0x4(%ebp)
  8003ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003bd:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003c0:	7c dd                	jl     80039f <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003c2:	90                   	nop
  8003c3:	c9                   	leave  
  8003c4:	c3                   	ret    

008003c5 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003c5:	55                   	push   %ebp
  8003c6:	89 e5                	mov    %esp,%ebp
  8003c8:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003cb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003ce:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003d3:	f7 e9                	imul   %ecx
  8003d5:	c1 f9 1f             	sar    $0x1f,%ecx
  8003d8:	89 d0                	mov    %edx,%eax
  8003da:	29 c8                	sub    %ecx,%eax
  8003dc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003df:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003e3:	75 07                	jne    8003ec <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003e5:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003f3:	eb 1e                	jmp    800413 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003f8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800402:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800405:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800408:	99                   	cltd   
  800409:	f7 7d f8             	idivl  -0x8(%ebp)
  80040c:	89 d0                	mov    %edx,%eax
  80040e:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800410:	ff 45 fc             	incl   -0x4(%ebp)
  800413:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800416:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800419:	7c da                	jl     8003f5 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80041b:	90                   	nop
  80041c:	c9                   	leave  
  80041d:	c3                   	ret    

0080041e <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80041e:	55                   	push   %ebp
  80041f:	89 e5                	mov    %esp,%ebp
  800421:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800424:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80042b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800432:	eb 42                	jmp    800476 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800434:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800437:	99                   	cltd   
  800438:	f7 7d f0             	idivl  -0x10(%ebp)
  80043b:	89 d0                	mov    %edx,%eax
  80043d:	85 c0                	test   %eax,%eax
  80043f:	75 10                	jne    800451 <PrintElements+0x33>
			cprintf("\n");
  800441:	83 ec 0c             	sub    $0xc,%esp
  800444:	68 00 32 80 00       	push   $0x803200
  800449:	e8 37 08 00 00       	call   800c85 <cprintf>
  80044e:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800451:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800454:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045b:	8b 45 08             	mov    0x8(%ebp),%eax
  80045e:	01 d0                	add    %edx,%eax
  800460:	8b 00                	mov    (%eax),%eax
  800462:	83 ec 08             	sub    $0x8,%esp
  800465:	50                   	push   %eax
  800466:	68 cc 33 80 00       	push   $0x8033cc
  80046b:	e8 15 08 00 00       	call   800c85 <cprintf>
  800470:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800473:	ff 45 f4             	incl   -0xc(%ebp)
  800476:	8b 45 0c             	mov    0xc(%ebp),%eax
  800479:	48                   	dec    %eax
  80047a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80047d:	7f b5                	jg     800434 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  80047f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800482:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800489:	8b 45 08             	mov    0x8(%ebp),%eax
  80048c:	01 d0                	add    %edx,%eax
  80048e:	8b 00                	mov    (%eax),%eax
  800490:	83 ec 08             	sub    $0x8,%esp
  800493:	50                   	push   %eax
  800494:	68 d1 33 80 00       	push   $0x8033d1
  800499:	e8 e7 07 00 00       	call   800c85 <cprintf>
  80049e:	83 c4 10             	add    $0x10,%esp

}
  8004a1:	90                   	nop
  8004a2:	c9                   	leave  
  8004a3:	c3                   	ret    

008004a4 <MSort>:


void MSort(int* A, int p, int r)
{
  8004a4:	55                   	push   %ebp
  8004a5:	89 e5                	mov    %esp,%ebp
  8004a7:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004ad:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004b0:	7d 54                	jge    800506 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8004b8:	01 d0                	add    %edx,%eax
  8004ba:	89 c2                	mov    %eax,%edx
  8004bc:	c1 ea 1f             	shr    $0x1f,%edx
  8004bf:	01 d0                	add    %edx,%eax
  8004c1:	d1 f8                	sar    %eax
  8004c3:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004c6:	83 ec 04             	sub    $0x4,%esp
  8004c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004cc:	ff 75 0c             	pushl  0xc(%ebp)
  8004cf:	ff 75 08             	pushl  0x8(%ebp)
  8004d2:	e8 cd ff ff ff       	call   8004a4 <MSort>
  8004d7:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004dd:	40                   	inc    %eax
  8004de:	83 ec 04             	sub    $0x4,%esp
  8004e1:	ff 75 10             	pushl  0x10(%ebp)
  8004e4:	50                   	push   %eax
  8004e5:	ff 75 08             	pushl  0x8(%ebp)
  8004e8:	e8 b7 ff ff ff       	call   8004a4 <MSort>
  8004ed:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004f0:	ff 75 10             	pushl  0x10(%ebp)
  8004f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8004f6:	ff 75 0c             	pushl  0xc(%ebp)
  8004f9:	ff 75 08             	pushl  0x8(%ebp)
  8004fc:	e8 08 00 00 00       	call   800509 <Merge>
  800501:	83 c4 10             	add    $0x10,%esp
  800504:	eb 01                	jmp    800507 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  800506:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800507:	c9                   	leave  
  800508:	c3                   	ret    

00800509 <Merge>:

void Merge(int* A, int p, int q, int r)
{
  800509:	55                   	push   %ebp
  80050a:	89 e5                	mov    %esp,%ebp
  80050c:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  80050f:	8b 45 10             	mov    0x10(%ebp),%eax
  800512:	2b 45 0c             	sub    0xc(%ebp),%eax
  800515:	40                   	inc    %eax
  800516:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  800519:	8b 45 14             	mov    0x14(%ebp),%eax
  80051c:	2b 45 10             	sub    0x10(%ebp),%eax
  80051f:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800522:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  800529:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800530:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800533:	c1 e0 02             	shl    $0x2,%eax
  800536:	83 ec 0c             	sub    $0xc,%esp
  800539:	50                   	push   %eax
  80053a:	e8 cf 17 00 00       	call   801d0e <malloc>
  80053f:	83 c4 10             	add    $0x10,%esp
  800542:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800545:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800548:	c1 e0 02             	shl    $0x2,%eax
  80054b:	83 ec 0c             	sub    $0xc,%esp
  80054e:	50                   	push   %eax
  80054f:	e8 ba 17 00 00       	call   801d0e <malloc>
  800554:	83 c4 10             	add    $0x10,%esp
  800557:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80055a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800561:	eb 2f                	jmp    800592 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800563:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800566:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80056d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800570:	01 c2                	add    %eax,%edx
  800572:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800575:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800578:	01 c8                	add    %ecx,%eax
  80057a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80057f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800586:	8b 45 08             	mov    0x8(%ebp),%eax
  800589:	01 c8                	add    %ecx,%eax
  80058b:	8b 00                	mov    (%eax),%eax
  80058d:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80058f:	ff 45 ec             	incl   -0x14(%ebp)
  800592:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800595:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800598:	7c c9                	jl     800563 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  80059a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a1:	eb 2a                	jmp    8005cd <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005b0:	01 c2                	add    %eax,%edx
  8005b2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005b5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005b8:	01 c8                	add    %ecx,%eax
  8005ba:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	01 c8                	add    %ecx,%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005ca:	ff 45 e8             	incl   -0x18(%ebp)
  8005cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005d0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005d3:	7c ce                	jl     8005a3 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005db:	e9 0a 01 00 00       	jmp    8006ea <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005e6:	0f 8d 95 00 00 00    	jge    800681 <Merge+0x178>
  8005ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005ef:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005f2:	0f 8d 89 00 00 00    	jge    800681 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005fb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800602:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800605:	01 d0                	add    %edx,%eax
  800607:	8b 10                	mov    (%eax),%edx
  800609:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80060c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800613:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800616:	01 c8                	add    %ecx,%eax
  800618:	8b 00                	mov    (%eax),%eax
  80061a:	39 c2                	cmp    %eax,%edx
  80061c:	7d 33                	jge    800651 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  80061e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800621:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800626:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80062d:	8b 45 08             	mov    0x8(%ebp),%eax
  800630:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800633:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800636:	8d 50 01             	lea    0x1(%eax),%edx
  800639:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80063c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800643:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800646:	01 d0                	add    %edx,%eax
  800648:	8b 00                	mov    (%eax),%eax
  80064a:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80064c:	e9 96 00 00 00       	jmp    8006e7 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800651:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800654:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800659:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800660:	8b 45 08             	mov    0x8(%ebp),%eax
  800663:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800666:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800669:	8d 50 01             	lea    0x1(%eax),%edx
  80066c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80066f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800676:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800679:	01 d0                	add    %edx,%eax
  80067b:	8b 00                	mov    (%eax),%eax
  80067d:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80067f:	eb 66                	jmp    8006e7 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800681:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800684:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800687:	7d 30                	jge    8006b9 <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  800689:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80068c:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800691:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800698:	8b 45 08             	mov    0x8(%ebp),%eax
  80069b:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80069e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a1:	8d 50 01             	lea    0x1(%eax),%edx
  8006a4:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006a7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ae:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006b1:	01 d0                	add    %edx,%eax
  8006b3:	8b 00                	mov    (%eax),%eax
  8006b5:	89 01                	mov    %eax,(%ecx)
  8006b7:	eb 2e                	jmp    8006e7 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006bc:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006c1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cb:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d1:	8d 50 01             	lea    0x1(%eax),%edx
  8006d4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006d7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006de:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006e1:	01 d0                	add    %edx,%eax
  8006e3:	8b 00                	mov    (%eax),%eax
  8006e5:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006e7:	ff 45 e4             	incl   -0x1c(%ebp)
  8006ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ed:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006f0:	0f 8e ea fe ff ff    	jle    8005e0 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006f6:	90                   	nop
  8006f7:	c9                   	leave  
  8006f8:	c3                   	ret    

008006f9 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006f9:	55                   	push   %ebp
  8006fa:	89 e5                	mov    %esp,%ebp
  8006fc:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8006ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800702:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800705:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800709:	83 ec 0c             	sub    $0xc,%esp
  80070c:	50                   	push   %eax
  80070d:	e8 98 1d 00 00       	call   8024aa <sys_cputc>
  800712:	83 c4 10             	add    $0x10,%esp
}
  800715:	90                   	nop
  800716:	c9                   	leave  
  800717:	c3                   	ret    

00800718 <getchar>:


int
getchar(void)
{
  800718:	55                   	push   %ebp
  800719:	89 e5                	mov    %esp,%ebp
  80071b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  80071e:	e8 26 1c 00 00       	call   802349 <sys_cgetc>
  800723:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800726:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80072a:	74 f2                	je     80071e <getchar+0x6>
	return c;
  80072c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80072f:	c9                   	leave  
  800730:	c3                   	ret    

00800731 <iscons>:

int iscons(int fdnum)
{
  800731:	55                   	push   %ebp
  800732:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800734:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800739:	5d                   	pop    %ebp
  80073a:	c3                   	ret    

0080073b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80073b:	55                   	push   %ebp
  80073c:	89 e5                	mov    %esp,%ebp
  80073e:	57                   	push   %edi
  80073f:	56                   	push   %esi
  800740:	53                   	push   %ebx
  800741:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800747:	e8 8e 1e 00 00       	call   8025da <sys_getenvindex>
  80074c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80074f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800752:	89 d0                	mov    %edx,%eax
  800754:	c1 e0 03             	shl    $0x3,%eax
  800757:	01 d0                	add    %edx,%eax
  800759:	c1 e0 06             	shl    $0x6,%eax
  80075c:	01 d0                	add    %edx,%eax
  80075e:	c1 e0 03             	shl    $0x3,%eax
  800761:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800766:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80076b:	a1 24 40 80 00       	mov    0x804024,%eax
  800770:	8a 40 10             	mov    0x10(%eax),%al
  800773:	84 c0                	test   %al,%al
  800775:	74 0d                	je     800784 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800777:	a1 24 40 80 00       	mov    0x804024,%eax
  80077c:	83 c0 10             	add    $0x10,%eax
  80077f:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800784:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800788:	7e 0a                	jle    800794 <libmain+0x59>
		binaryname = argv[0];
  80078a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078d:	8b 00                	mov    (%eax),%eax
  80078f:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800794:	83 ec 08             	sub    $0x8,%esp
  800797:	ff 75 0c             	pushl  0xc(%ebp)
  80079a:	ff 75 08             	pushl  0x8(%ebp)
  80079d:	e8 96 f8 ff ff       	call   800038 <_main>
  8007a2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007a5:	a1 00 40 80 00       	mov    0x804000,%eax
  8007aa:	85 c0                	test   %eax,%eax
  8007ac:	0f 84 d3 01 00 00    	je     800985 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007b2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007b8:	bb 53 35 80 00       	mov    $0x803553,%ebx
  8007bd:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007c2:	89 c7                	mov    %eax,%edi
  8007c4:	89 de                	mov    %ebx,%esi
  8007c6:	89 d1                	mov    %edx,%ecx
  8007c8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007ca:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007d0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007d5:	b0 00                	mov    $0x0,%al
  8007d7:	89 d7                	mov    %edx,%edi
  8007d9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007db:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007e2:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007e5:	83 ec 08             	sub    $0x8,%esp
  8007e8:	50                   	push   %eax
  8007e9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ef:	50                   	push   %eax
  8007f0:	e8 e5 1f 00 00       	call   8027da <sys_utilities>
  8007f5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007f8:	e8 65 1b 00 00       	call   802362 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007fd:	83 ec 0c             	sub    $0xc,%esp
  800800:	68 f0 33 80 00       	push   $0x8033f0
  800805:	e8 7b 04 00 00       	call   800c85 <cprintf>
  80080a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800810:	85 c0                	test   %eax,%eax
  800812:	74 58                	je     80086c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800814:	e8 df 1f 00 00       	call   8027f8 <sys_get_optimal_num_faults>
  800819:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800822:	bb b7 35 80 00       	mov    $0x8035b7,%ebx
  800827:	ba 11 00 00 00       	mov    $0x11,%edx
  80082c:	89 c7                	mov    %eax,%edi
  80082e:	89 de                	mov    %ebx,%esi
  800830:	89 d1                	mov    %edx,%ecx
  800832:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800834:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800837:	b9 53 00 00 00       	mov    $0x53,%ecx
  80083c:	b0 00                	mov    $0x0,%al
  80083e:	89 d7                	mov    %edx,%edi
  800840:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800842:	83 ec 08             	sub    $0x8,%esp
  800845:	ff 75 dc             	pushl  -0x24(%ebp)
  800848:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80084e:	50                   	push   %eax
  80084f:	e8 86 1f 00 00       	call   8027da <sys_utilities>
  800854:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800857:	83 ec 08             	sub    $0x8,%esp
  80085a:	ff 75 dc             	pushl  -0x24(%ebp)
  80085d:	68 18 34 80 00       	push   $0x803418
  800862:	e8 1e 04 00 00       	call   800c85 <cprintf>
  800867:	83 c4 10             	add    $0x10,%esp
  80086a:	eb 59                	jmp    8008c5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80086c:	a1 24 40 80 00       	mov    0x804024,%eax
  800871:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800877:	a1 24 40 80 00       	mov    0x804024,%eax
  80087c:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800882:	83 ec 04             	sub    $0x4,%esp
  800885:	52                   	push   %edx
  800886:	50                   	push   %eax
  800887:	68 3c 34 80 00       	push   $0x80343c
  80088c:	e8 f4 03 00 00       	call   800c85 <cprintf>
  800891:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800894:	a1 24 40 80 00       	mov    0x804024,%eax
  800899:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80089f:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a4:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008aa:	a1 24 40 80 00       	mov    0x804024,%eax
  8008af:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008b5:	51                   	push   %ecx
  8008b6:	52                   	push   %edx
  8008b7:	50                   	push   %eax
  8008b8:	68 68 34 80 00       	push   $0x803468
  8008bd:	e8 c3 03 00 00       	call   800c85 <cprintf>
  8008c2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008c5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ca:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	50                   	push   %eax
  8008d4:	68 c5 34 80 00       	push   $0x8034c5
  8008d9:	e8 a7 03 00 00       	call   800c85 <cprintf>
  8008de:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008e1:	83 ec 0c             	sub    $0xc,%esp
  8008e4:	68 de 34 80 00       	push   $0x8034de
  8008e9:	e8 97 03 00 00       	call   800c85 <cprintf>
  8008ee:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008f8:	eb 28                	jmp    800922 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008fa:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800902:	81 c2 74 04 00 00    	add    $0x474,%edx
  800908:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80090b:	83 ec 04             	sub    $0x4,%esp
  80090e:	50                   	push   %eax
  80090f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800912:	68 fa 34 80 00       	push   $0x8034fa
  800917:	e8 69 03 00 00       	call   800c85 <cprintf>
  80091c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80091f:	ff 45 e4             	incl   -0x1c(%ebp)
  800922:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800926:	7e d2                	jle    8008fa <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800928:	83 ec 0c             	sub    $0xc,%esp
  80092b:	68 09 35 80 00       	push   $0x803509
  800930:	e8 50 03 00 00       	call   800c85 <cprintf>
  800935:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800938:	a1 24 40 80 00       	mov    0x804024,%eax
  80093d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800943:	83 ec 08             	sub    $0x8,%esp
  800946:	50                   	push   %eax
  800947:	68 10 35 80 00       	push   $0x803510
  80094c:	e8 34 03 00 00       	call   800c85 <cprintf>
  800951:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800954:	a1 24 40 80 00       	mov    0x804024,%eax
  800959:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80095f:	83 ec 08             	sub    $0x8,%esp
  800962:	50                   	push   %eax
  800963:	68 30 35 80 00       	push   $0x803530
  800968:	e8 18 03 00 00       	call   800c85 <cprintf>
  80096d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800970:	83 ec 0c             	sub    $0xc,%esp
  800973:	68 f0 33 80 00       	push   $0x8033f0
  800978:	e8 08 03 00 00       	call   800c85 <cprintf>
  80097d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800980:	e8 f7 19 00 00       	call   80237c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800985:	e8 1f 00 00 00       	call   8009a9 <exit>
}
  80098a:	90                   	nop
  80098b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80098e:	5b                   	pop    %ebx
  80098f:	5e                   	pop    %esi
  800990:	5f                   	pop    %edi
  800991:	5d                   	pop    %ebp
  800992:	c3                   	ret    

00800993 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800993:	55                   	push   %ebp
  800994:	89 e5                	mov    %esp,%ebp
  800996:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800999:	83 ec 0c             	sub    $0xc,%esp
  80099c:	6a 00                	push   $0x0
  80099e:	e8 03 1c 00 00       	call   8025a6 <sys_destroy_env>
  8009a3:	83 c4 10             	add    $0x10,%esp
}
  8009a6:	90                   	nop
  8009a7:	c9                   	leave  
  8009a8:	c3                   	ret    

008009a9 <exit>:

void
exit(void)
{
  8009a9:	55                   	push   %ebp
  8009aa:	89 e5                	mov    %esp,%ebp
  8009ac:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009af:	e8 58 1c 00 00       	call   80260c <sys_exit_env>
}
  8009b4:	90                   	nop
  8009b5:	c9                   	leave  
  8009b6:	c3                   	ret    

008009b7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009b7:	55                   	push   %ebp
  8009b8:	89 e5                	mov    %esp,%ebp
  8009ba:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009bd:	8d 45 10             	lea    0x10(%ebp),%eax
  8009c0:	83 c0 04             	add    $0x4,%eax
  8009c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009c6:	a1 28 41 80 00       	mov    0x804128,%eax
  8009cb:	85 c0                	test   %eax,%eax
  8009cd:	74 16                	je     8009e5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009cf:	a1 28 41 80 00       	mov    0x804128,%eax
  8009d4:	83 ec 08             	sub    $0x8,%esp
  8009d7:	50                   	push   %eax
  8009d8:	68 1c 36 80 00       	push   $0x80361c
  8009dd:	e8 a3 02 00 00       	call   800c85 <cprintf>
  8009e2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e5:	a1 04 40 80 00       	mov    0x804004,%eax
  8009ea:	83 ec 0c             	sub    $0xc,%esp
  8009ed:	ff 75 0c             	pushl  0xc(%ebp)
  8009f0:	ff 75 08             	pushl  0x8(%ebp)
  8009f3:	50                   	push   %eax
  8009f4:	68 24 36 80 00       	push   $0x803624
  8009f9:	6a 74                	push   $0x74
  8009fb:	e8 b2 02 00 00       	call   800cb2 <cprintf_colored>
  800a00:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a03:	8b 45 10             	mov    0x10(%ebp),%eax
  800a06:	83 ec 08             	sub    $0x8,%esp
  800a09:	ff 75 f4             	pushl  -0xc(%ebp)
  800a0c:	50                   	push   %eax
  800a0d:	e8 04 02 00 00       	call   800c16 <vcprintf>
  800a12:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a15:	83 ec 08             	sub    $0x8,%esp
  800a18:	6a 00                	push   $0x0
  800a1a:	68 4c 36 80 00       	push   $0x80364c
  800a1f:	e8 f2 01 00 00       	call   800c16 <vcprintf>
  800a24:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a27:	e8 7d ff ff ff       	call   8009a9 <exit>

	// should not return here
	while (1) ;
  800a2c:	eb fe                	jmp    800a2c <_panic+0x75>

00800a2e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a2e:	55                   	push   %ebp
  800a2f:	89 e5                	mov    %esp,%ebp
  800a31:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a34:	a1 24 40 80 00       	mov    0x804024,%eax
  800a39:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a42:	39 c2                	cmp    %eax,%edx
  800a44:	74 14                	je     800a5a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a46:	83 ec 04             	sub    $0x4,%esp
  800a49:	68 50 36 80 00       	push   $0x803650
  800a4e:	6a 26                	push   $0x26
  800a50:	68 9c 36 80 00       	push   $0x80369c
  800a55:	e8 5d ff ff ff       	call   8009b7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a5a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a61:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a68:	e9 c5 00 00 00       	jmp    800b32 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a70:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a77:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7a:	01 d0                	add    %edx,%eax
  800a7c:	8b 00                	mov    (%eax),%eax
  800a7e:	85 c0                	test   %eax,%eax
  800a80:	75 08                	jne    800a8a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a82:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a85:	e9 a5 00 00 00       	jmp    800b2f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a8a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a91:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a98:	eb 69                	jmp    800b03 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a9a:	a1 24 40 80 00       	mov    0x804024,%eax
  800a9f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800aa5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aa8:	89 d0                	mov    %edx,%eax
  800aaa:	01 c0                	add    %eax,%eax
  800aac:	01 d0                	add    %edx,%eax
  800aae:	c1 e0 03             	shl    $0x3,%eax
  800ab1:	01 c8                	add    %ecx,%eax
  800ab3:	8a 40 04             	mov    0x4(%eax),%al
  800ab6:	84 c0                	test   %al,%al
  800ab8:	75 46                	jne    800b00 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800aba:	a1 24 40 80 00       	mov    0x804024,%eax
  800abf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ac5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ac8:	89 d0                	mov    %edx,%eax
  800aca:	01 c0                	add    %eax,%eax
  800acc:	01 d0                	add    %edx,%eax
  800ace:	c1 e0 03             	shl    $0x3,%eax
  800ad1:	01 c8                	add    %ecx,%eax
  800ad3:	8b 00                	mov    (%eax),%eax
  800ad5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ad8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800adb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ae0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ae2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800aec:	8b 45 08             	mov    0x8(%ebp),%eax
  800aef:	01 c8                	add    %ecx,%eax
  800af1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800af3:	39 c2                	cmp    %eax,%edx
  800af5:	75 09                	jne    800b00 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800af7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800afe:	eb 15                	jmp    800b15 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b00:	ff 45 e8             	incl   -0x18(%ebp)
  800b03:	a1 24 40 80 00       	mov    0x804024,%eax
  800b08:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b11:	39 c2                	cmp    %eax,%edx
  800b13:	77 85                	ja     800a9a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b15:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b19:	75 14                	jne    800b2f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b1b:	83 ec 04             	sub    $0x4,%esp
  800b1e:	68 a8 36 80 00       	push   $0x8036a8
  800b23:	6a 3a                	push   $0x3a
  800b25:	68 9c 36 80 00       	push   $0x80369c
  800b2a:	e8 88 fe ff ff       	call   8009b7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b2f:	ff 45 f0             	incl   -0x10(%ebp)
  800b32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b35:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b38:	0f 8c 2f ff ff ff    	jl     800a6d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b3e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b45:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b4c:	eb 26                	jmp    800b74 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b4e:	a1 24 40 80 00       	mov    0x804024,%eax
  800b53:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b59:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b5c:	89 d0                	mov    %edx,%eax
  800b5e:	01 c0                	add    %eax,%eax
  800b60:	01 d0                	add    %edx,%eax
  800b62:	c1 e0 03             	shl    $0x3,%eax
  800b65:	01 c8                	add    %ecx,%eax
  800b67:	8a 40 04             	mov    0x4(%eax),%al
  800b6a:	3c 01                	cmp    $0x1,%al
  800b6c:	75 03                	jne    800b71 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b6e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b71:	ff 45 e0             	incl   -0x20(%ebp)
  800b74:	a1 24 40 80 00       	mov    0x804024,%eax
  800b79:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b7f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b82:	39 c2                	cmp    %eax,%edx
  800b84:	77 c8                	ja     800b4e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b89:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b8c:	74 14                	je     800ba2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b8e:	83 ec 04             	sub    $0x4,%esp
  800b91:	68 fc 36 80 00       	push   $0x8036fc
  800b96:	6a 44                	push   $0x44
  800b98:	68 9c 36 80 00       	push   $0x80369c
  800b9d:	e8 15 fe ff ff       	call   8009b7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ba2:	90                   	nop
  800ba3:	c9                   	leave  
  800ba4:	c3                   	ret    

00800ba5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800ba5:	55                   	push   %ebp
  800ba6:	89 e5                	mov    %esp,%ebp
  800ba8:	53                   	push   %ebx
  800ba9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800baf:	8b 00                	mov    (%eax),%eax
  800bb1:	8d 48 01             	lea    0x1(%eax),%ecx
  800bb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb7:	89 0a                	mov    %ecx,(%edx)
  800bb9:	8b 55 08             	mov    0x8(%ebp),%edx
  800bbc:	88 d1                	mov    %dl,%cl
  800bbe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc8:	8b 00                	mov    (%eax),%eax
  800bca:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bcf:	75 30                	jne    800c01 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bd1:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800bd7:	a0 40 40 80 00       	mov    0x804040,%al
  800bdc:	0f b6 c0             	movzbl %al,%eax
  800bdf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be2:	8b 09                	mov    (%ecx),%ecx
  800be4:	89 cb                	mov    %ecx,%ebx
  800be6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be9:	83 c1 08             	add    $0x8,%ecx
  800bec:	52                   	push   %edx
  800bed:	50                   	push   %eax
  800bee:	53                   	push   %ebx
  800bef:	51                   	push   %ecx
  800bf0:	e8 29 17 00 00       	call   80231e <sys_cputs>
  800bf5:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bf8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c04:	8b 40 04             	mov    0x4(%eax),%eax
  800c07:	8d 50 01             	lea    0x1(%eax),%edx
  800c0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c10:	90                   	nop
  800c11:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c14:	c9                   	leave  
  800c15:	c3                   	ret    

00800c16 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c16:	55                   	push   %ebp
  800c17:	89 e5                	mov    %esp,%ebp
  800c19:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c1f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c26:	00 00 00 
	b.cnt = 0;
  800c29:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c30:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c33:	ff 75 0c             	pushl  0xc(%ebp)
  800c36:	ff 75 08             	pushl  0x8(%ebp)
  800c39:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c3f:	50                   	push   %eax
  800c40:	68 a5 0b 80 00       	push   $0x800ba5
  800c45:	e8 5a 02 00 00       	call   800ea4 <vprintfmt>
  800c4a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c4d:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c53:	a0 40 40 80 00       	mov    0x804040,%al
  800c58:	0f b6 c0             	movzbl %al,%eax
  800c5b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c61:	52                   	push   %edx
  800c62:	50                   	push   %eax
  800c63:	51                   	push   %ecx
  800c64:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6a:	83 c0 08             	add    $0x8,%eax
  800c6d:	50                   	push   %eax
  800c6e:	e8 ab 16 00 00       	call   80231e <sys_cputs>
  800c73:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c76:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c7d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c83:	c9                   	leave  
  800c84:	c3                   	ret    

00800c85 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c85:	55                   	push   %ebp
  800c86:	89 e5                	mov    %esp,%ebp
  800c88:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c8b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c92:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c95:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c98:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9b:	83 ec 08             	sub    $0x8,%esp
  800c9e:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca1:	50                   	push   %eax
  800ca2:	e8 6f ff ff ff       	call   800c16 <vcprintf>
  800ca7:	83 c4 10             	add    $0x10,%esp
  800caa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cad:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb0:	c9                   	leave  
  800cb1:	c3                   	ret    

00800cb2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cb2:	55                   	push   %ebp
  800cb3:	89 e5                	mov    %esp,%ebp
  800cb5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cb8:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc2:	c1 e0 08             	shl    $0x8,%eax
  800cc5:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800cca:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ccd:	83 c0 04             	add    $0x4,%eax
  800cd0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd6:	83 ec 08             	sub    $0x8,%esp
  800cd9:	ff 75 f4             	pushl  -0xc(%ebp)
  800cdc:	50                   	push   %eax
  800cdd:	e8 34 ff ff ff       	call   800c16 <vcprintf>
  800ce2:	83 c4 10             	add    $0x10,%esp
  800ce5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ce8:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800cef:	07 00 00 

	return cnt;
  800cf2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf5:	c9                   	leave  
  800cf6:	c3                   	ret    

00800cf7 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cf7:	55                   	push   %ebp
  800cf8:	89 e5                	mov    %esp,%ebp
  800cfa:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cfd:	e8 60 16 00 00       	call   802362 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d02:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d05:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	83 ec 08             	sub    $0x8,%esp
  800d0e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d11:	50                   	push   %eax
  800d12:	e8 ff fe ff ff       	call   800c16 <vcprintf>
  800d17:	83 c4 10             	add    $0x10,%esp
  800d1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d1d:	e8 5a 16 00 00       	call   80237c <sys_unlock_cons>
	return cnt;
  800d22:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d25:	c9                   	leave  
  800d26:	c3                   	ret    

00800d27 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d27:	55                   	push   %ebp
  800d28:	89 e5                	mov    %esp,%ebp
  800d2a:	53                   	push   %ebx
  800d2b:	83 ec 14             	sub    $0x14,%esp
  800d2e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d31:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d34:	8b 45 14             	mov    0x14(%ebp),%eax
  800d37:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d3a:	8b 45 18             	mov    0x18(%ebp),%eax
  800d3d:	ba 00 00 00 00       	mov    $0x0,%edx
  800d42:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d45:	77 55                	ja     800d9c <printnum+0x75>
  800d47:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d4a:	72 05                	jb     800d51 <printnum+0x2a>
  800d4c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d4f:	77 4b                	ja     800d9c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d51:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d54:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d57:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5a:	ba 00 00 00 00       	mov    $0x0,%edx
  800d5f:	52                   	push   %edx
  800d60:	50                   	push   %eax
  800d61:	ff 75 f4             	pushl  -0xc(%ebp)
  800d64:	ff 75 f0             	pushl  -0x10(%ebp)
  800d67:	e8 28 22 00 00       	call   802f94 <__udivdi3>
  800d6c:	83 c4 10             	add    $0x10,%esp
  800d6f:	83 ec 04             	sub    $0x4,%esp
  800d72:	ff 75 20             	pushl  0x20(%ebp)
  800d75:	53                   	push   %ebx
  800d76:	ff 75 18             	pushl  0x18(%ebp)
  800d79:	52                   	push   %edx
  800d7a:	50                   	push   %eax
  800d7b:	ff 75 0c             	pushl  0xc(%ebp)
  800d7e:	ff 75 08             	pushl  0x8(%ebp)
  800d81:	e8 a1 ff ff ff       	call   800d27 <printnum>
  800d86:	83 c4 20             	add    $0x20,%esp
  800d89:	eb 1a                	jmp    800da5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d8b:	83 ec 08             	sub    $0x8,%esp
  800d8e:	ff 75 0c             	pushl  0xc(%ebp)
  800d91:	ff 75 20             	pushl  0x20(%ebp)
  800d94:	8b 45 08             	mov    0x8(%ebp),%eax
  800d97:	ff d0                	call   *%eax
  800d99:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d9c:	ff 4d 1c             	decl   0x1c(%ebp)
  800d9f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800da3:	7f e6                	jg     800d8b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800da5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800da8:	bb 00 00 00 00       	mov    $0x0,%ebx
  800dad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800db3:	53                   	push   %ebx
  800db4:	51                   	push   %ecx
  800db5:	52                   	push   %edx
  800db6:	50                   	push   %eax
  800db7:	e8 e8 22 00 00       	call   8030a4 <__umoddi3>
  800dbc:	83 c4 10             	add    $0x10,%esp
  800dbf:	05 74 39 80 00       	add    $0x803974,%eax
  800dc4:	8a 00                	mov    (%eax),%al
  800dc6:	0f be c0             	movsbl %al,%eax
  800dc9:	83 ec 08             	sub    $0x8,%esp
  800dcc:	ff 75 0c             	pushl  0xc(%ebp)
  800dcf:	50                   	push   %eax
  800dd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd3:	ff d0                	call   *%eax
  800dd5:	83 c4 10             	add    $0x10,%esp
}
  800dd8:	90                   	nop
  800dd9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ddc:	c9                   	leave  
  800ddd:	c3                   	ret    

00800dde <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dde:	55                   	push   %ebp
  800ddf:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800de1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800de5:	7e 1c                	jle    800e03 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800de7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dea:	8b 00                	mov    (%eax),%eax
  800dec:	8d 50 08             	lea    0x8(%eax),%edx
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	89 10                	mov    %edx,(%eax)
  800df4:	8b 45 08             	mov    0x8(%ebp),%eax
  800df7:	8b 00                	mov    (%eax),%eax
  800df9:	83 e8 08             	sub    $0x8,%eax
  800dfc:	8b 50 04             	mov    0x4(%eax),%edx
  800dff:	8b 00                	mov    (%eax),%eax
  800e01:	eb 40                	jmp    800e43 <getuint+0x65>
	else if (lflag)
  800e03:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e07:	74 1e                	je     800e27 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	8b 00                	mov    (%eax),%eax
  800e0e:	8d 50 04             	lea    0x4(%eax),%edx
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	89 10                	mov    %edx,(%eax)
  800e16:	8b 45 08             	mov    0x8(%ebp),%eax
  800e19:	8b 00                	mov    (%eax),%eax
  800e1b:	83 e8 04             	sub    $0x4,%eax
  800e1e:	8b 00                	mov    (%eax),%eax
  800e20:	ba 00 00 00 00       	mov    $0x0,%edx
  800e25:	eb 1c                	jmp    800e43 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e27:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2a:	8b 00                	mov    (%eax),%eax
  800e2c:	8d 50 04             	lea    0x4(%eax),%edx
  800e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e32:	89 10                	mov    %edx,(%eax)
  800e34:	8b 45 08             	mov    0x8(%ebp),%eax
  800e37:	8b 00                	mov    (%eax),%eax
  800e39:	83 e8 04             	sub    $0x4,%eax
  800e3c:	8b 00                	mov    (%eax),%eax
  800e3e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e43:	5d                   	pop    %ebp
  800e44:	c3                   	ret    

00800e45 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e45:	55                   	push   %ebp
  800e46:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e48:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e4c:	7e 1c                	jle    800e6a <getint+0x25>
		return va_arg(*ap, long long);
  800e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e51:	8b 00                	mov    (%eax),%eax
  800e53:	8d 50 08             	lea    0x8(%eax),%edx
  800e56:	8b 45 08             	mov    0x8(%ebp),%eax
  800e59:	89 10                	mov    %edx,(%eax)
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	8b 00                	mov    (%eax),%eax
  800e60:	83 e8 08             	sub    $0x8,%eax
  800e63:	8b 50 04             	mov    0x4(%eax),%edx
  800e66:	8b 00                	mov    (%eax),%eax
  800e68:	eb 38                	jmp    800ea2 <getint+0x5d>
	else if (lflag)
  800e6a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e6e:	74 1a                	je     800e8a <getint+0x45>
		return va_arg(*ap, long);
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	8b 00                	mov    (%eax),%eax
  800e75:	8d 50 04             	lea    0x4(%eax),%edx
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	89 10                	mov    %edx,(%eax)
  800e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e80:	8b 00                	mov    (%eax),%eax
  800e82:	83 e8 04             	sub    $0x4,%eax
  800e85:	8b 00                	mov    (%eax),%eax
  800e87:	99                   	cltd   
  800e88:	eb 18                	jmp    800ea2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8b 00                	mov    (%eax),%eax
  800e8f:	8d 50 04             	lea    0x4(%eax),%edx
  800e92:	8b 45 08             	mov    0x8(%ebp),%eax
  800e95:	89 10                	mov    %edx,(%eax)
  800e97:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9a:	8b 00                	mov    (%eax),%eax
  800e9c:	83 e8 04             	sub    $0x4,%eax
  800e9f:	8b 00                	mov    (%eax),%eax
  800ea1:	99                   	cltd   
}
  800ea2:	5d                   	pop    %ebp
  800ea3:	c3                   	ret    

00800ea4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ea4:	55                   	push   %ebp
  800ea5:	89 e5                	mov    %esp,%ebp
  800ea7:	56                   	push   %esi
  800ea8:	53                   	push   %ebx
  800ea9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eac:	eb 17                	jmp    800ec5 <vprintfmt+0x21>
			if (ch == '\0')
  800eae:	85 db                	test   %ebx,%ebx
  800eb0:	0f 84 c1 03 00 00    	je     801277 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eb6:	83 ec 08             	sub    $0x8,%esp
  800eb9:	ff 75 0c             	pushl  0xc(%ebp)
  800ebc:	53                   	push   %ebx
  800ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec0:	ff d0                	call   *%eax
  800ec2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ec5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec8:	8d 50 01             	lea    0x1(%eax),%edx
  800ecb:	89 55 10             	mov    %edx,0x10(%ebp)
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	0f b6 d8             	movzbl %al,%ebx
  800ed3:	83 fb 25             	cmp    $0x25,%ebx
  800ed6:	75 d6                	jne    800eae <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ed8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800edc:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ee3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800eea:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ef1:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800ef8:	8b 45 10             	mov    0x10(%ebp),%eax
  800efb:	8d 50 01             	lea    0x1(%eax),%edx
  800efe:	89 55 10             	mov    %edx,0x10(%ebp)
  800f01:	8a 00                	mov    (%eax),%al
  800f03:	0f b6 d8             	movzbl %al,%ebx
  800f06:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f09:	83 f8 5b             	cmp    $0x5b,%eax
  800f0c:	0f 87 3d 03 00 00    	ja     80124f <vprintfmt+0x3ab>
  800f12:	8b 04 85 98 39 80 00 	mov    0x803998(,%eax,4),%eax
  800f19:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f1b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f1f:	eb d7                	jmp    800ef8 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f21:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f25:	eb d1                	jmp    800ef8 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f27:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f2e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f31:	89 d0                	mov    %edx,%eax
  800f33:	c1 e0 02             	shl    $0x2,%eax
  800f36:	01 d0                	add    %edx,%eax
  800f38:	01 c0                	add    %eax,%eax
  800f3a:	01 d8                	add    %ebx,%eax
  800f3c:	83 e8 30             	sub    $0x30,%eax
  800f3f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f42:	8b 45 10             	mov    0x10(%ebp),%eax
  800f45:	8a 00                	mov    (%eax),%al
  800f47:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f4a:	83 fb 2f             	cmp    $0x2f,%ebx
  800f4d:	7e 3e                	jle    800f8d <vprintfmt+0xe9>
  800f4f:	83 fb 39             	cmp    $0x39,%ebx
  800f52:	7f 39                	jg     800f8d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f54:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f57:	eb d5                	jmp    800f2e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f59:	8b 45 14             	mov    0x14(%ebp),%eax
  800f5c:	83 c0 04             	add    $0x4,%eax
  800f5f:	89 45 14             	mov    %eax,0x14(%ebp)
  800f62:	8b 45 14             	mov    0x14(%ebp),%eax
  800f65:	83 e8 04             	sub    $0x4,%eax
  800f68:	8b 00                	mov    (%eax),%eax
  800f6a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f6d:	eb 1f                	jmp    800f8e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f6f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f73:	79 83                	jns    800ef8 <vprintfmt+0x54>
				width = 0;
  800f75:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f7c:	e9 77 ff ff ff       	jmp    800ef8 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f81:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f88:	e9 6b ff ff ff       	jmp    800ef8 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f8d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f8e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f92:	0f 89 60 ff ff ff    	jns    800ef8 <vprintfmt+0x54>
				width = precision, precision = -1;
  800f98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f9b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f9e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fa5:	e9 4e ff ff ff       	jmp    800ef8 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800faa:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fad:	e9 46 ff ff ff       	jmp    800ef8 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fb2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb5:	83 c0 04             	add    $0x4,%eax
  800fb8:	89 45 14             	mov    %eax,0x14(%ebp)
  800fbb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fbe:	83 e8 04             	sub    $0x4,%eax
  800fc1:	8b 00                	mov    (%eax),%eax
  800fc3:	83 ec 08             	sub    $0x8,%esp
  800fc6:	ff 75 0c             	pushl  0xc(%ebp)
  800fc9:	50                   	push   %eax
  800fca:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcd:	ff d0                	call   *%eax
  800fcf:	83 c4 10             	add    $0x10,%esp
			break;
  800fd2:	e9 9b 02 00 00       	jmp    801272 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fd7:	8b 45 14             	mov    0x14(%ebp),%eax
  800fda:	83 c0 04             	add    $0x4,%eax
  800fdd:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe0:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe3:	83 e8 04             	sub    $0x4,%eax
  800fe6:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fe8:	85 db                	test   %ebx,%ebx
  800fea:	79 02                	jns    800fee <vprintfmt+0x14a>
				err = -err;
  800fec:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fee:	83 fb 64             	cmp    $0x64,%ebx
  800ff1:	7f 0b                	jg     800ffe <vprintfmt+0x15a>
  800ff3:	8b 34 9d e0 37 80 00 	mov    0x8037e0(,%ebx,4),%esi
  800ffa:	85 f6                	test   %esi,%esi
  800ffc:	75 19                	jne    801017 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ffe:	53                   	push   %ebx
  800fff:	68 85 39 80 00       	push   $0x803985
  801004:	ff 75 0c             	pushl  0xc(%ebp)
  801007:	ff 75 08             	pushl  0x8(%ebp)
  80100a:	e8 70 02 00 00       	call   80127f <printfmt>
  80100f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801012:	e9 5b 02 00 00       	jmp    801272 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801017:	56                   	push   %esi
  801018:	68 8e 39 80 00       	push   $0x80398e
  80101d:	ff 75 0c             	pushl  0xc(%ebp)
  801020:	ff 75 08             	pushl  0x8(%ebp)
  801023:	e8 57 02 00 00       	call   80127f <printfmt>
  801028:	83 c4 10             	add    $0x10,%esp
			break;
  80102b:	e9 42 02 00 00       	jmp    801272 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801030:	8b 45 14             	mov    0x14(%ebp),%eax
  801033:	83 c0 04             	add    $0x4,%eax
  801036:	89 45 14             	mov    %eax,0x14(%ebp)
  801039:	8b 45 14             	mov    0x14(%ebp),%eax
  80103c:	83 e8 04             	sub    $0x4,%eax
  80103f:	8b 30                	mov    (%eax),%esi
  801041:	85 f6                	test   %esi,%esi
  801043:	75 05                	jne    80104a <vprintfmt+0x1a6>
				p = "(null)";
  801045:	be 91 39 80 00       	mov    $0x803991,%esi
			if (width > 0 && padc != '-')
  80104a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80104e:	7e 6d                	jle    8010bd <vprintfmt+0x219>
  801050:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801054:	74 67                	je     8010bd <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801056:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801059:	83 ec 08             	sub    $0x8,%esp
  80105c:	50                   	push   %eax
  80105d:	56                   	push   %esi
  80105e:	e8 1e 03 00 00       	call   801381 <strnlen>
  801063:	83 c4 10             	add    $0x10,%esp
  801066:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801069:	eb 16                	jmp    801081 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80106b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80106f:	83 ec 08             	sub    $0x8,%esp
  801072:	ff 75 0c             	pushl  0xc(%ebp)
  801075:	50                   	push   %eax
  801076:	8b 45 08             	mov    0x8(%ebp),%eax
  801079:	ff d0                	call   *%eax
  80107b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80107e:	ff 4d e4             	decl   -0x1c(%ebp)
  801081:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801085:	7f e4                	jg     80106b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801087:	eb 34                	jmp    8010bd <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801089:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80108d:	74 1c                	je     8010ab <vprintfmt+0x207>
  80108f:	83 fb 1f             	cmp    $0x1f,%ebx
  801092:	7e 05                	jle    801099 <vprintfmt+0x1f5>
  801094:	83 fb 7e             	cmp    $0x7e,%ebx
  801097:	7e 12                	jle    8010ab <vprintfmt+0x207>
					putch('?', putdat);
  801099:	83 ec 08             	sub    $0x8,%esp
  80109c:	ff 75 0c             	pushl  0xc(%ebp)
  80109f:	6a 3f                	push   $0x3f
  8010a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a4:	ff d0                	call   *%eax
  8010a6:	83 c4 10             	add    $0x10,%esp
  8010a9:	eb 0f                	jmp    8010ba <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010ab:	83 ec 08             	sub    $0x8,%esp
  8010ae:	ff 75 0c             	pushl  0xc(%ebp)
  8010b1:	53                   	push   %ebx
  8010b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b5:	ff d0                	call   *%eax
  8010b7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010ba:	ff 4d e4             	decl   -0x1c(%ebp)
  8010bd:	89 f0                	mov    %esi,%eax
  8010bf:	8d 70 01             	lea    0x1(%eax),%esi
  8010c2:	8a 00                	mov    (%eax),%al
  8010c4:	0f be d8             	movsbl %al,%ebx
  8010c7:	85 db                	test   %ebx,%ebx
  8010c9:	74 24                	je     8010ef <vprintfmt+0x24b>
  8010cb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010cf:	78 b8                	js     801089 <vprintfmt+0x1e5>
  8010d1:	ff 4d e0             	decl   -0x20(%ebp)
  8010d4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010d8:	79 af                	jns    801089 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010da:	eb 13                	jmp    8010ef <vprintfmt+0x24b>
				putch(' ', putdat);
  8010dc:	83 ec 08             	sub    $0x8,%esp
  8010df:	ff 75 0c             	pushl  0xc(%ebp)
  8010e2:	6a 20                	push   $0x20
  8010e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e7:	ff d0                	call   *%eax
  8010e9:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010ec:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ef:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f3:	7f e7                	jg     8010dc <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010f5:	e9 78 01 00 00       	jmp    801272 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010fa:	83 ec 08             	sub    $0x8,%esp
  8010fd:	ff 75 e8             	pushl  -0x18(%ebp)
  801100:	8d 45 14             	lea    0x14(%ebp),%eax
  801103:	50                   	push   %eax
  801104:	e8 3c fd ff ff       	call   800e45 <getint>
  801109:	83 c4 10             	add    $0x10,%esp
  80110c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80110f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801112:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801115:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801118:	85 d2                	test   %edx,%edx
  80111a:	79 23                	jns    80113f <vprintfmt+0x29b>
				putch('-', putdat);
  80111c:	83 ec 08             	sub    $0x8,%esp
  80111f:	ff 75 0c             	pushl  0xc(%ebp)
  801122:	6a 2d                	push   $0x2d
  801124:	8b 45 08             	mov    0x8(%ebp),%eax
  801127:	ff d0                	call   *%eax
  801129:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80112c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80112f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801132:	f7 d8                	neg    %eax
  801134:	83 d2 00             	adc    $0x0,%edx
  801137:	f7 da                	neg    %edx
  801139:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80113f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801146:	e9 bc 00 00 00       	jmp    801207 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80114b:	83 ec 08             	sub    $0x8,%esp
  80114e:	ff 75 e8             	pushl  -0x18(%ebp)
  801151:	8d 45 14             	lea    0x14(%ebp),%eax
  801154:	50                   	push   %eax
  801155:	e8 84 fc ff ff       	call   800dde <getuint>
  80115a:	83 c4 10             	add    $0x10,%esp
  80115d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801160:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801163:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80116a:	e9 98 00 00 00       	jmp    801207 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80116f:	83 ec 08             	sub    $0x8,%esp
  801172:	ff 75 0c             	pushl  0xc(%ebp)
  801175:	6a 58                	push   $0x58
  801177:	8b 45 08             	mov    0x8(%ebp),%eax
  80117a:	ff d0                	call   *%eax
  80117c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80117f:	83 ec 08             	sub    $0x8,%esp
  801182:	ff 75 0c             	pushl  0xc(%ebp)
  801185:	6a 58                	push   $0x58
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	ff d0                	call   *%eax
  80118c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80118f:	83 ec 08             	sub    $0x8,%esp
  801192:	ff 75 0c             	pushl  0xc(%ebp)
  801195:	6a 58                	push   $0x58
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	ff d0                	call   *%eax
  80119c:	83 c4 10             	add    $0x10,%esp
			break;
  80119f:	e9 ce 00 00 00       	jmp    801272 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011a4:	83 ec 08             	sub    $0x8,%esp
  8011a7:	ff 75 0c             	pushl  0xc(%ebp)
  8011aa:	6a 30                	push   $0x30
  8011ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8011af:	ff d0                	call   *%eax
  8011b1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011b4:	83 ec 08             	sub    $0x8,%esp
  8011b7:	ff 75 0c             	pushl  0xc(%ebp)
  8011ba:	6a 78                	push   $0x78
  8011bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bf:	ff d0                	call   *%eax
  8011c1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c7:	83 c0 04             	add    $0x4,%eax
  8011ca:	89 45 14             	mov    %eax,0x14(%ebp)
  8011cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d0:	83 e8 04             	sub    $0x4,%eax
  8011d3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011df:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011e6:	eb 1f                	jmp    801207 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011e8:	83 ec 08             	sub    $0x8,%esp
  8011eb:	ff 75 e8             	pushl  -0x18(%ebp)
  8011ee:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f1:	50                   	push   %eax
  8011f2:	e8 e7 fb ff ff       	call   800dde <getuint>
  8011f7:	83 c4 10             	add    $0x10,%esp
  8011fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011fd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801200:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801207:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80120b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80120e:	83 ec 04             	sub    $0x4,%esp
  801211:	52                   	push   %edx
  801212:	ff 75 e4             	pushl  -0x1c(%ebp)
  801215:	50                   	push   %eax
  801216:	ff 75 f4             	pushl  -0xc(%ebp)
  801219:	ff 75 f0             	pushl  -0x10(%ebp)
  80121c:	ff 75 0c             	pushl  0xc(%ebp)
  80121f:	ff 75 08             	pushl  0x8(%ebp)
  801222:	e8 00 fb ff ff       	call   800d27 <printnum>
  801227:	83 c4 20             	add    $0x20,%esp
			break;
  80122a:	eb 46                	jmp    801272 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80122c:	83 ec 08             	sub    $0x8,%esp
  80122f:	ff 75 0c             	pushl  0xc(%ebp)
  801232:	53                   	push   %ebx
  801233:	8b 45 08             	mov    0x8(%ebp),%eax
  801236:	ff d0                	call   *%eax
  801238:	83 c4 10             	add    $0x10,%esp
			break;
  80123b:	eb 35                	jmp    801272 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80123d:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801244:	eb 2c                	jmp    801272 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801246:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  80124d:	eb 23                	jmp    801272 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80124f:	83 ec 08             	sub    $0x8,%esp
  801252:	ff 75 0c             	pushl  0xc(%ebp)
  801255:	6a 25                	push   $0x25
  801257:	8b 45 08             	mov    0x8(%ebp),%eax
  80125a:	ff d0                	call   *%eax
  80125c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80125f:	ff 4d 10             	decl   0x10(%ebp)
  801262:	eb 03                	jmp    801267 <vprintfmt+0x3c3>
  801264:	ff 4d 10             	decl   0x10(%ebp)
  801267:	8b 45 10             	mov    0x10(%ebp),%eax
  80126a:	48                   	dec    %eax
  80126b:	8a 00                	mov    (%eax),%al
  80126d:	3c 25                	cmp    $0x25,%al
  80126f:	75 f3                	jne    801264 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801271:	90                   	nop
		}
	}
  801272:	e9 35 fc ff ff       	jmp    800eac <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801277:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801278:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80127b:	5b                   	pop    %ebx
  80127c:	5e                   	pop    %esi
  80127d:	5d                   	pop    %ebp
  80127e:	c3                   	ret    

0080127f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80127f:	55                   	push   %ebp
  801280:	89 e5                	mov    %esp,%ebp
  801282:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801285:	8d 45 10             	lea    0x10(%ebp),%eax
  801288:	83 c0 04             	add    $0x4,%eax
  80128b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80128e:	8b 45 10             	mov    0x10(%ebp),%eax
  801291:	ff 75 f4             	pushl  -0xc(%ebp)
  801294:	50                   	push   %eax
  801295:	ff 75 0c             	pushl  0xc(%ebp)
  801298:	ff 75 08             	pushl  0x8(%ebp)
  80129b:	e8 04 fc ff ff       	call   800ea4 <vprintfmt>
  8012a0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012a3:	90                   	nop
  8012a4:	c9                   	leave  
  8012a5:	c3                   	ret    

008012a6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012a6:	55                   	push   %ebp
  8012a7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ac:	8b 40 08             	mov    0x8(%eax),%eax
  8012af:	8d 50 01             	lea    0x1(%eax),%edx
  8012b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bb:	8b 10                	mov    (%eax),%edx
  8012bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c0:	8b 40 04             	mov    0x4(%eax),%eax
  8012c3:	39 c2                	cmp    %eax,%edx
  8012c5:	73 12                	jae    8012d9 <sprintputch+0x33>
		*b->buf++ = ch;
  8012c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ca:	8b 00                	mov    (%eax),%eax
  8012cc:	8d 48 01             	lea    0x1(%eax),%ecx
  8012cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d2:	89 0a                	mov    %ecx,(%edx)
  8012d4:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d7:	88 10                	mov    %dl,(%eax)
}
  8012d9:	90                   	nop
  8012da:	5d                   	pop    %ebp
  8012db:	c3                   	ret    

008012dc <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012dc:	55                   	push   %ebp
  8012dd:	89 e5                	mov    %esp,%ebp
  8012df:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012eb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f1:	01 d0                	add    %edx,%eax
  8012f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012f6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012fd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801301:	74 06                	je     801309 <vsnprintf+0x2d>
  801303:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801307:	7f 07                	jg     801310 <vsnprintf+0x34>
		return -E_INVAL;
  801309:	b8 03 00 00 00       	mov    $0x3,%eax
  80130e:	eb 20                	jmp    801330 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801310:	ff 75 14             	pushl  0x14(%ebp)
  801313:	ff 75 10             	pushl  0x10(%ebp)
  801316:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801319:	50                   	push   %eax
  80131a:	68 a6 12 80 00       	push   $0x8012a6
  80131f:	e8 80 fb ff ff       	call   800ea4 <vprintfmt>
  801324:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801327:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80132a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80132d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801330:	c9                   	leave  
  801331:	c3                   	ret    

00801332 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801332:	55                   	push   %ebp
  801333:	89 e5                	mov    %esp,%ebp
  801335:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801338:	8d 45 10             	lea    0x10(%ebp),%eax
  80133b:	83 c0 04             	add    $0x4,%eax
  80133e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801341:	8b 45 10             	mov    0x10(%ebp),%eax
  801344:	ff 75 f4             	pushl  -0xc(%ebp)
  801347:	50                   	push   %eax
  801348:	ff 75 0c             	pushl  0xc(%ebp)
  80134b:	ff 75 08             	pushl  0x8(%ebp)
  80134e:	e8 89 ff ff ff       	call   8012dc <vsnprintf>
  801353:	83 c4 10             	add    $0x10,%esp
  801356:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801359:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80135c:	c9                   	leave  
  80135d:	c3                   	ret    

0080135e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80135e:	55                   	push   %ebp
  80135f:	89 e5                	mov    %esp,%ebp
  801361:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801364:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80136b:	eb 06                	jmp    801373 <strlen+0x15>
		n++;
  80136d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801370:	ff 45 08             	incl   0x8(%ebp)
  801373:	8b 45 08             	mov    0x8(%ebp),%eax
  801376:	8a 00                	mov    (%eax),%al
  801378:	84 c0                	test   %al,%al
  80137a:	75 f1                	jne    80136d <strlen+0xf>
		n++;
	return n;
  80137c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80137f:	c9                   	leave  
  801380:	c3                   	ret    

00801381 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801381:	55                   	push   %ebp
  801382:	89 e5                	mov    %esp,%ebp
  801384:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801387:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80138e:	eb 09                	jmp    801399 <strnlen+0x18>
		n++;
  801390:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801393:	ff 45 08             	incl   0x8(%ebp)
  801396:	ff 4d 0c             	decl   0xc(%ebp)
  801399:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80139d:	74 09                	je     8013a8 <strnlen+0x27>
  80139f:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a2:	8a 00                	mov    (%eax),%al
  8013a4:	84 c0                	test   %al,%al
  8013a6:	75 e8                	jne    801390 <strnlen+0xf>
		n++;
	return n;
  8013a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013ab:	c9                   	leave  
  8013ac:	c3                   	ret    

008013ad <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013ad:	55                   	push   %ebp
  8013ae:	89 e5                	mov    %esp,%ebp
  8013b0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013b9:	90                   	nop
  8013ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bd:	8d 50 01             	lea    0x1(%eax),%edx
  8013c0:	89 55 08             	mov    %edx,0x8(%ebp)
  8013c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013c9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013cc:	8a 12                	mov    (%edx),%dl
  8013ce:	88 10                	mov    %dl,(%eax)
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	84 c0                	test   %al,%al
  8013d4:	75 e4                	jne    8013ba <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013d9:	c9                   	leave  
  8013da:	c3                   	ret    

008013db <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013db:	55                   	push   %ebp
  8013dc:	89 e5                	mov    %esp,%ebp
  8013de:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013e7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ee:	eb 1f                	jmp    80140f <strncpy+0x34>
		*dst++ = *src;
  8013f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f3:	8d 50 01             	lea    0x1(%eax),%edx
  8013f6:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013fc:	8a 12                	mov    (%edx),%dl
  8013fe:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801400:	8b 45 0c             	mov    0xc(%ebp),%eax
  801403:	8a 00                	mov    (%eax),%al
  801405:	84 c0                	test   %al,%al
  801407:	74 03                	je     80140c <strncpy+0x31>
			src++;
  801409:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80140c:	ff 45 fc             	incl   -0x4(%ebp)
  80140f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801412:	3b 45 10             	cmp    0x10(%ebp),%eax
  801415:	72 d9                	jb     8013f0 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801417:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80141a:	c9                   	leave  
  80141b:	c3                   	ret    

0080141c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80141c:	55                   	push   %ebp
  80141d:	89 e5                	mov    %esp,%ebp
  80141f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801422:	8b 45 08             	mov    0x8(%ebp),%eax
  801425:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801428:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80142c:	74 30                	je     80145e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80142e:	eb 16                	jmp    801446 <strlcpy+0x2a>
			*dst++ = *src++;
  801430:	8b 45 08             	mov    0x8(%ebp),%eax
  801433:	8d 50 01             	lea    0x1(%eax),%edx
  801436:	89 55 08             	mov    %edx,0x8(%ebp)
  801439:	8b 55 0c             	mov    0xc(%ebp),%edx
  80143c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80143f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801442:	8a 12                	mov    (%edx),%dl
  801444:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801446:	ff 4d 10             	decl   0x10(%ebp)
  801449:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80144d:	74 09                	je     801458 <strlcpy+0x3c>
  80144f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801452:	8a 00                	mov    (%eax),%al
  801454:	84 c0                	test   %al,%al
  801456:	75 d8                	jne    801430 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801458:	8b 45 08             	mov    0x8(%ebp),%eax
  80145b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80145e:	8b 55 08             	mov    0x8(%ebp),%edx
  801461:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801464:	29 c2                	sub    %eax,%edx
  801466:	89 d0                	mov    %edx,%eax
}
  801468:	c9                   	leave  
  801469:	c3                   	ret    

0080146a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80146a:	55                   	push   %ebp
  80146b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80146d:	eb 06                	jmp    801475 <strcmp+0xb>
		p++, q++;
  80146f:	ff 45 08             	incl   0x8(%ebp)
  801472:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801475:	8b 45 08             	mov    0x8(%ebp),%eax
  801478:	8a 00                	mov    (%eax),%al
  80147a:	84 c0                	test   %al,%al
  80147c:	74 0e                	je     80148c <strcmp+0x22>
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	8a 10                	mov    (%eax),%dl
  801483:	8b 45 0c             	mov    0xc(%ebp),%eax
  801486:	8a 00                	mov    (%eax),%al
  801488:	38 c2                	cmp    %al,%dl
  80148a:	74 e3                	je     80146f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80148c:	8b 45 08             	mov    0x8(%ebp),%eax
  80148f:	8a 00                	mov    (%eax),%al
  801491:	0f b6 d0             	movzbl %al,%edx
  801494:	8b 45 0c             	mov    0xc(%ebp),%eax
  801497:	8a 00                	mov    (%eax),%al
  801499:	0f b6 c0             	movzbl %al,%eax
  80149c:	29 c2                	sub    %eax,%edx
  80149e:	89 d0                	mov    %edx,%eax
}
  8014a0:	5d                   	pop    %ebp
  8014a1:	c3                   	ret    

008014a2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014a2:	55                   	push   %ebp
  8014a3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014a5:	eb 09                	jmp    8014b0 <strncmp+0xe>
		n--, p++, q++;
  8014a7:	ff 4d 10             	decl   0x10(%ebp)
  8014aa:	ff 45 08             	incl   0x8(%ebp)
  8014ad:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014b0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014b4:	74 17                	je     8014cd <strncmp+0x2b>
  8014b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b9:	8a 00                	mov    (%eax),%al
  8014bb:	84 c0                	test   %al,%al
  8014bd:	74 0e                	je     8014cd <strncmp+0x2b>
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	8a 10                	mov    (%eax),%dl
  8014c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	38 c2                	cmp    %al,%dl
  8014cb:	74 da                	je     8014a7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014cd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014d1:	75 07                	jne    8014da <strncmp+0x38>
		return 0;
  8014d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8014d8:	eb 14                	jmp    8014ee <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014da:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dd:	8a 00                	mov    (%eax),%al
  8014df:	0f b6 d0             	movzbl %al,%edx
  8014e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e5:	8a 00                	mov    (%eax),%al
  8014e7:	0f b6 c0             	movzbl %al,%eax
  8014ea:	29 c2                	sub    %eax,%edx
  8014ec:	89 d0                	mov    %edx,%eax
}
  8014ee:	5d                   	pop    %ebp
  8014ef:	c3                   	ret    

008014f0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014f0:	55                   	push   %ebp
  8014f1:	89 e5                	mov    %esp,%ebp
  8014f3:	83 ec 04             	sub    $0x4,%esp
  8014f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014fc:	eb 12                	jmp    801510 <strchr+0x20>
		if (*s == c)
  8014fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801501:	8a 00                	mov    (%eax),%al
  801503:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801506:	75 05                	jne    80150d <strchr+0x1d>
			return (char *) s;
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	eb 11                	jmp    80151e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80150d:	ff 45 08             	incl   0x8(%ebp)
  801510:	8b 45 08             	mov    0x8(%ebp),%eax
  801513:	8a 00                	mov    (%eax),%al
  801515:	84 c0                	test   %al,%al
  801517:	75 e5                	jne    8014fe <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801519:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80151e:	c9                   	leave  
  80151f:	c3                   	ret    

00801520 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801520:	55                   	push   %ebp
  801521:	89 e5                	mov    %esp,%ebp
  801523:	83 ec 04             	sub    $0x4,%esp
  801526:	8b 45 0c             	mov    0xc(%ebp),%eax
  801529:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80152c:	eb 0d                	jmp    80153b <strfind+0x1b>
		if (*s == c)
  80152e:	8b 45 08             	mov    0x8(%ebp),%eax
  801531:	8a 00                	mov    (%eax),%al
  801533:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801536:	74 0e                	je     801546 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801538:	ff 45 08             	incl   0x8(%ebp)
  80153b:	8b 45 08             	mov    0x8(%ebp),%eax
  80153e:	8a 00                	mov    (%eax),%al
  801540:	84 c0                	test   %al,%al
  801542:	75 ea                	jne    80152e <strfind+0xe>
  801544:	eb 01                	jmp    801547 <strfind+0x27>
		if (*s == c)
			break;
  801546:	90                   	nop
	return (char *) s;
  801547:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80154a:	c9                   	leave  
  80154b:	c3                   	ret    

0080154c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80154c:	55                   	push   %ebp
  80154d:	89 e5                	mov    %esp,%ebp
  80154f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801552:	8b 45 08             	mov    0x8(%ebp),%eax
  801555:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801558:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80155c:	76 63                	jbe    8015c1 <memset+0x75>
		uint64 data_block = c;
  80155e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801561:	99                   	cltd   
  801562:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801565:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801568:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80156b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80156e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801572:	c1 e0 08             	shl    $0x8,%eax
  801575:	09 45 f0             	or     %eax,-0x10(%ebp)
  801578:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80157b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80157e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801581:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801585:	c1 e0 10             	shl    $0x10,%eax
  801588:	09 45 f0             	or     %eax,-0x10(%ebp)
  80158b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80158e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801591:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801594:	89 c2                	mov    %eax,%edx
  801596:	b8 00 00 00 00       	mov    $0x0,%eax
  80159b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80159e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015a1:	eb 18                	jmp    8015bb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015a3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015a6:	8d 41 08             	lea    0x8(%ecx),%eax
  8015a9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b2:	89 01                	mov    %eax,(%ecx)
  8015b4:	89 51 04             	mov    %edx,0x4(%ecx)
  8015b7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015bb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015bf:	77 e2                	ja     8015a3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015c1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015c5:	74 23                	je     8015ea <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ca:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015cd:	eb 0e                	jmp    8015dd <memset+0x91>
			*p8++ = (uint8)c;
  8015cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015d2:	8d 50 01             	lea    0x1(%eax),%edx
  8015d5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015db:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8015e6:	85 c0                	test   %eax,%eax
  8015e8:	75 e5                	jne    8015cf <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015ea:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015ed:	c9                   	leave  
  8015ee:	c3                   	ret    

008015ef <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015ef:	55                   	push   %ebp
  8015f0:	89 e5                	mov    %esp,%ebp
  8015f2:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fe:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801601:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801605:	76 24                	jbe    80162b <memcpy+0x3c>
		while(n >= 8){
  801607:	eb 1c                	jmp    801625 <memcpy+0x36>
			*d64 = *s64;
  801609:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160c:	8b 50 04             	mov    0x4(%eax),%edx
  80160f:	8b 00                	mov    (%eax),%eax
  801611:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801614:	89 01                	mov    %eax,(%ecx)
  801616:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801619:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80161d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801621:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801625:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801629:	77 de                	ja     801609 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80162b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80162f:	74 31                	je     801662 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801631:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801634:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801637:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80163a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80163d:	eb 16                	jmp    801655 <memcpy+0x66>
			*d8++ = *s8++;
  80163f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801642:	8d 50 01             	lea    0x1(%eax),%edx
  801645:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801648:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80164b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80164e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801651:	8a 12                	mov    (%edx),%dl
  801653:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801655:	8b 45 10             	mov    0x10(%ebp),%eax
  801658:	8d 50 ff             	lea    -0x1(%eax),%edx
  80165b:	89 55 10             	mov    %edx,0x10(%ebp)
  80165e:	85 c0                	test   %eax,%eax
  801660:	75 dd                	jne    80163f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801662:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801665:	c9                   	leave  
  801666:	c3                   	ret    

00801667 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801667:	55                   	push   %ebp
  801668:	89 e5                	mov    %esp,%ebp
  80166a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80166d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801670:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801673:	8b 45 08             	mov    0x8(%ebp),%eax
  801676:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801679:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80167f:	73 50                	jae    8016d1 <memmove+0x6a>
  801681:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801684:	8b 45 10             	mov    0x10(%ebp),%eax
  801687:	01 d0                	add    %edx,%eax
  801689:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80168c:	76 43                	jbe    8016d1 <memmove+0x6a>
		s += n;
  80168e:	8b 45 10             	mov    0x10(%ebp),%eax
  801691:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801694:	8b 45 10             	mov    0x10(%ebp),%eax
  801697:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80169a:	eb 10                	jmp    8016ac <memmove+0x45>
			*--d = *--s;
  80169c:	ff 4d f8             	decl   -0x8(%ebp)
  80169f:	ff 4d fc             	decl   -0x4(%ebp)
  8016a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a5:	8a 10                	mov    (%eax),%dl
  8016a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016aa:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8016af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b5:	85 c0                	test   %eax,%eax
  8016b7:	75 e3                	jne    80169c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016b9:	eb 23                	jmp    8016de <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016be:	8d 50 01             	lea    0x1(%eax),%edx
  8016c1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016c4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ca:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016cd:	8a 12                	mov    (%edx),%dl
  8016cf:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016d7:	89 55 10             	mov    %edx,0x10(%ebp)
  8016da:	85 c0                	test   %eax,%eax
  8016dc:	75 dd                	jne    8016bb <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016de:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016e1:	c9                   	leave  
  8016e2:	c3                   	ret    

008016e3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016e3:	55                   	push   %ebp
  8016e4:	89 e5                	mov    %esp,%ebp
  8016e6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ec:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f2:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016f5:	eb 2a                	jmp    801721 <memcmp+0x3e>
		if (*s1 != *s2)
  8016f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016fa:	8a 10                	mov    (%eax),%dl
  8016fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ff:	8a 00                	mov    (%eax),%al
  801701:	38 c2                	cmp    %al,%dl
  801703:	74 16                	je     80171b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801705:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801708:	8a 00                	mov    (%eax),%al
  80170a:	0f b6 d0             	movzbl %al,%edx
  80170d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801710:	8a 00                	mov    (%eax),%al
  801712:	0f b6 c0             	movzbl %al,%eax
  801715:	29 c2                	sub    %eax,%edx
  801717:	89 d0                	mov    %edx,%eax
  801719:	eb 18                	jmp    801733 <memcmp+0x50>
		s1++, s2++;
  80171b:	ff 45 fc             	incl   -0x4(%ebp)
  80171e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801721:	8b 45 10             	mov    0x10(%ebp),%eax
  801724:	8d 50 ff             	lea    -0x1(%eax),%edx
  801727:	89 55 10             	mov    %edx,0x10(%ebp)
  80172a:	85 c0                	test   %eax,%eax
  80172c:	75 c9                	jne    8016f7 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80172e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801733:	c9                   	leave  
  801734:	c3                   	ret    

00801735 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801735:	55                   	push   %ebp
  801736:	89 e5                	mov    %esp,%ebp
  801738:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80173b:	8b 55 08             	mov    0x8(%ebp),%edx
  80173e:	8b 45 10             	mov    0x10(%ebp),%eax
  801741:	01 d0                	add    %edx,%eax
  801743:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801746:	eb 15                	jmp    80175d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801748:	8b 45 08             	mov    0x8(%ebp),%eax
  80174b:	8a 00                	mov    (%eax),%al
  80174d:	0f b6 d0             	movzbl %al,%edx
  801750:	8b 45 0c             	mov    0xc(%ebp),%eax
  801753:	0f b6 c0             	movzbl %al,%eax
  801756:	39 c2                	cmp    %eax,%edx
  801758:	74 0d                	je     801767 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80175a:	ff 45 08             	incl   0x8(%ebp)
  80175d:	8b 45 08             	mov    0x8(%ebp),%eax
  801760:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801763:	72 e3                	jb     801748 <memfind+0x13>
  801765:	eb 01                	jmp    801768 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801767:	90                   	nop
	return (void *) s;
  801768:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80176b:	c9                   	leave  
  80176c:	c3                   	ret    

0080176d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80176d:	55                   	push   %ebp
  80176e:	89 e5                	mov    %esp,%ebp
  801770:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801773:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80177a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801781:	eb 03                	jmp    801786 <strtol+0x19>
		s++;
  801783:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	8a 00                	mov    (%eax),%al
  80178b:	3c 20                	cmp    $0x20,%al
  80178d:	74 f4                	je     801783 <strtol+0x16>
  80178f:	8b 45 08             	mov    0x8(%ebp),%eax
  801792:	8a 00                	mov    (%eax),%al
  801794:	3c 09                	cmp    $0x9,%al
  801796:	74 eb                	je     801783 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801798:	8b 45 08             	mov    0x8(%ebp),%eax
  80179b:	8a 00                	mov    (%eax),%al
  80179d:	3c 2b                	cmp    $0x2b,%al
  80179f:	75 05                	jne    8017a6 <strtol+0x39>
		s++;
  8017a1:	ff 45 08             	incl   0x8(%ebp)
  8017a4:	eb 13                	jmp    8017b9 <strtol+0x4c>
	else if (*s == '-')
  8017a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a9:	8a 00                	mov    (%eax),%al
  8017ab:	3c 2d                	cmp    $0x2d,%al
  8017ad:	75 0a                	jne    8017b9 <strtol+0x4c>
		s++, neg = 1;
  8017af:	ff 45 08             	incl   0x8(%ebp)
  8017b2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017b9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017bd:	74 06                	je     8017c5 <strtol+0x58>
  8017bf:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017c3:	75 20                	jne    8017e5 <strtol+0x78>
  8017c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c8:	8a 00                	mov    (%eax),%al
  8017ca:	3c 30                	cmp    $0x30,%al
  8017cc:	75 17                	jne    8017e5 <strtol+0x78>
  8017ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d1:	40                   	inc    %eax
  8017d2:	8a 00                	mov    (%eax),%al
  8017d4:	3c 78                	cmp    $0x78,%al
  8017d6:	75 0d                	jne    8017e5 <strtol+0x78>
		s += 2, base = 16;
  8017d8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017dc:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017e3:	eb 28                	jmp    80180d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017e5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017e9:	75 15                	jne    801800 <strtol+0x93>
  8017eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ee:	8a 00                	mov    (%eax),%al
  8017f0:	3c 30                	cmp    $0x30,%al
  8017f2:	75 0c                	jne    801800 <strtol+0x93>
		s++, base = 8;
  8017f4:	ff 45 08             	incl   0x8(%ebp)
  8017f7:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017fe:	eb 0d                	jmp    80180d <strtol+0xa0>
	else if (base == 0)
  801800:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801804:	75 07                	jne    80180d <strtol+0xa0>
		base = 10;
  801806:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80180d:	8b 45 08             	mov    0x8(%ebp),%eax
  801810:	8a 00                	mov    (%eax),%al
  801812:	3c 2f                	cmp    $0x2f,%al
  801814:	7e 19                	jle    80182f <strtol+0xc2>
  801816:	8b 45 08             	mov    0x8(%ebp),%eax
  801819:	8a 00                	mov    (%eax),%al
  80181b:	3c 39                	cmp    $0x39,%al
  80181d:	7f 10                	jg     80182f <strtol+0xc2>
			dig = *s - '0';
  80181f:	8b 45 08             	mov    0x8(%ebp),%eax
  801822:	8a 00                	mov    (%eax),%al
  801824:	0f be c0             	movsbl %al,%eax
  801827:	83 e8 30             	sub    $0x30,%eax
  80182a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80182d:	eb 42                	jmp    801871 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80182f:	8b 45 08             	mov    0x8(%ebp),%eax
  801832:	8a 00                	mov    (%eax),%al
  801834:	3c 60                	cmp    $0x60,%al
  801836:	7e 19                	jle    801851 <strtol+0xe4>
  801838:	8b 45 08             	mov    0x8(%ebp),%eax
  80183b:	8a 00                	mov    (%eax),%al
  80183d:	3c 7a                	cmp    $0x7a,%al
  80183f:	7f 10                	jg     801851 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801841:	8b 45 08             	mov    0x8(%ebp),%eax
  801844:	8a 00                	mov    (%eax),%al
  801846:	0f be c0             	movsbl %al,%eax
  801849:	83 e8 57             	sub    $0x57,%eax
  80184c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184f:	eb 20                	jmp    801871 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801851:	8b 45 08             	mov    0x8(%ebp),%eax
  801854:	8a 00                	mov    (%eax),%al
  801856:	3c 40                	cmp    $0x40,%al
  801858:	7e 39                	jle    801893 <strtol+0x126>
  80185a:	8b 45 08             	mov    0x8(%ebp),%eax
  80185d:	8a 00                	mov    (%eax),%al
  80185f:	3c 5a                	cmp    $0x5a,%al
  801861:	7f 30                	jg     801893 <strtol+0x126>
			dig = *s - 'A' + 10;
  801863:	8b 45 08             	mov    0x8(%ebp),%eax
  801866:	8a 00                	mov    (%eax),%al
  801868:	0f be c0             	movsbl %al,%eax
  80186b:	83 e8 37             	sub    $0x37,%eax
  80186e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801871:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801874:	3b 45 10             	cmp    0x10(%ebp),%eax
  801877:	7d 19                	jge    801892 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801879:	ff 45 08             	incl   0x8(%ebp)
  80187c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80187f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801883:	89 c2                	mov    %eax,%edx
  801885:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801888:	01 d0                	add    %edx,%eax
  80188a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80188d:	e9 7b ff ff ff       	jmp    80180d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801892:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801893:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801897:	74 08                	je     8018a1 <strtol+0x134>
		*endptr = (char *) s;
  801899:	8b 45 0c             	mov    0xc(%ebp),%eax
  80189c:	8b 55 08             	mov    0x8(%ebp),%edx
  80189f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018a1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018a5:	74 07                	je     8018ae <strtol+0x141>
  8018a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018aa:	f7 d8                	neg    %eax
  8018ac:	eb 03                	jmp    8018b1 <strtol+0x144>
  8018ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018b1:	c9                   	leave  
  8018b2:	c3                   	ret    

008018b3 <ltostr>:

void
ltostr(long value, char *str)
{
  8018b3:	55                   	push   %ebp
  8018b4:	89 e5                	mov    %esp,%ebp
  8018b6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018b9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018c0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018c7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018cb:	79 13                	jns    8018e0 <ltostr+0x2d>
	{
		neg = 1;
  8018cd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018da:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018dd:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018e8:	99                   	cltd   
  8018e9:	f7 f9                	idiv   %ecx
  8018eb:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018f1:	8d 50 01             	lea    0x1(%eax),%edx
  8018f4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018f7:	89 c2                	mov    %eax,%edx
  8018f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fc:	01 d0                	add    %edx,%eax
  8018fe:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801901:	83 c2 30             	add    $0x30,%edx
  801904:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801906:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801909:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80190e:	f7 e9                	imul   %ecx
  801910:	c1 fa 02             	sar    $0x2,%edx
  801913:	89 c8                	mov    %ecx,%eax
  801915:	c1 f8 1f             	sar    $0x1f,%eax
  801918:	29 c2                	sub    %eax,%edx
  80191a:	89 d0                	mov    %edx,%eax
  80191c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80191f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801923:	75 bb                	jne    8018e0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801925:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80192c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80192f:	48                   	dec    %eax
  801930:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801933:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801937:	74 3d                	je     801976 <ltostr+0xc3>
		start = 1 ;
  801939:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801940:	eb 34                	jmp    801976 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801942:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801945:	8b 45 0c             	mov    0xc(%ebp),%eax
  801948:	01 d0                	add    %edx,%eax
  80194a:	8a 00                	mov    (%eax),%al
  80194c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80194f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801952:	8b 45 0c             	mov    0xc(%ebp),%eax
  801955:	01 c2                	add    %eax,%edx
  801957:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80195a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195d:	01 c8                	add    %ecx,%eax
  80195f:	8a 00                	mov    (%eax),%al
  801961:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801963:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801966:	8b 45 0c             	mov    0xc(%ebp),%eax
  801969:	01 c2                	add    %eax,%edx
  80196b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80196e:	88 02                	mov    %al,(%edx)
		start++ ;
  801970:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801973:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801976:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801979:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80197c:	7c c4                	jl     801942 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80197e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801981:	8b 45 0c             	mov    0xc(%ebp),%eax
  801984:	01 d0                	add    %edx,%eax
  801986:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801989:	90                   	nop
  80198a:	c9                   	leave  
  80198b:	c3                   	ret    

0080198c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80198c:	55                   	push   %ebp
  80198d:	89 e5                	mov    %esp,%ebp
  80198f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801992:	ff 75 08             	pushl  0x8(%ebp)
  801995:	e8 c4 f9 ff ff       	call   80135e <strlen>
  80199a:	83 c4 04             	add    $0x4,%esp
  80199d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019a0:	ff 75 0c             	pushl  0xc(%ebp)
  8019a3:	e8 b6 f9 ff ff       	call   80135e <strlen>
  8019a8:	83 c4 04             	add    $0x4,%esp
  8019ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019b5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019bc:	eb 17                	jmp    8019d5 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019c4:	01 c2                	add    %eax,%edx
  8019c6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019cc:	01 c8                	add    %ecx,%eax
  8019ce:	8a 00                	mov    (%eax),%al
  8019d0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019d2:	ff 45 fc             	incl   -0x4(%ebp)
  8019d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019d8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019db:	7c e1                	jl     8019be <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019dd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019e4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019eb:	eb 1f                	jmp    801a0c <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f0:	8d 50 01             	lea    0x1(%eax),%edx
  8019f3:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019f6:	89 c2                	mov    %eax,%edx
  8019f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8019fb:	01 c2                	add    %eax,%edx
  8019fd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a00:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a03:	01 c8                	add    %ecx,%eax
  801a05:	8a 00                	mov    (%eax),%al
  801a07:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a09:	ff 45 f8             	incl   -0x8(%ebp)
  801a0c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a0f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a12:	7c d9                	jl     8019ed <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a14:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a17:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1a:	01 d0                	add    %edx,%eax
  801a1c:	c6 00 00             	movb   $0x0,(%eax)
}
  801a1f:	90                   	nop
  801a20:	c9                   	leave  
  801a21:	c3                   	ret    

00801a22 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a22:	55                   	push   %ebp
  801a23:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a25:	8b 45 14             	mov    0x14(%ebp),%eax
  801a28:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a2e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a31:	8b 00                	mov    (%eax),%eax
  801a33:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a3a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3d:	01 d0                	add    %edx,%eax
  801a3f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a45:	eb 0c                	jmp    801a53 <strsplit+0x31>
			*string++ = 0;
  801a47:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4a:	8d 50 01             	lea    0x1(%eax),%edx
  801a4d:	89 55 08             	mov    %edx,0x8(%ebp)
  801a50:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a53:	8b 45 08             	mov    0x8(%ebp),%eax
  801a56:	8a 00                	mov    (%eax),%al
  801a58:	84 c0                	test   %al,%al
  801a5a:	74 18                	je     801a74 <strsplit+0x52>
  801a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5f:	8a 00                	mov    (%eax),%al
  801a61:	0f be c0             	movsbl %al,%eax
  801a64:	50                   	push   %eax
  801a65:	ff 75 0c             	pushl  0xc(%ebp)
  801a68:	e8 83 fa ff ff       	call   8014f0 <strchr>
  801a6d:	83 c4 08             	add    $0x8,%esp
  801a70:	85 c0                	test   %eax,%eax
  801a72:	75 d3                	jne    801a47 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a74:	8b 45 08             	mov    0x8(%ebp),%eax
  801a77:	8a 00                	mov    (%eax),%al
  801a79:	84 c0                	test   %al,%al
  801a7b:	74 5a                	je     801ad7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a7d:	8b 45 14             	mov    0x14(%ebp),%eax
  801a80:	8b 00                	mov    (%eax),%eax
  801a82:	83 f8 0f             	cmp    $0xf,%eax
  801a85:	75 07                	jne    801a8e <strsplit+0x6c>
		{
			return 0;
  801a87:	b8 00 00 00 00       	mov    $0x0,%eax
  801a8c:	eb 66                	jmp    801af4 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a8e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a91:	8b 00                	mov    (%eax),%eax
  801a93:	8d 48 01             	lea    0x1(%eax),%ecx
  801a96:	8b 55 14             	mov    0x14(%ebp),%edx
  801a99:	89 0a                	mov    %ecx,(%edx)
  801a9b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aa2:	8b 45 10             	mov    0x10(%ebp),%eax
  801aa5:	01 c2                	add    %eax,%edx
  801aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaa:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801aac:	eb 03                	jmp    801ab1 <strsplit+0x8f>
			string++;
  801aae:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ab1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab4:	8a 00                	mov    (%eax),%al
  801ab6:	84 c0                	test   %al,%al
  801ab8:	74 8b                	je     801a45 <strsplit+0x23>
  801aba:	8b 45 08             	mov    0x8(%ebp),%eax
  801abd:	8a 00                	mov    (%eax),%al
  801abf:	0f be c0             	movsbl %al,%eax
  801ac2:	50                   	push   %eax
  801ac3:	ff 75 0c             	pushl  0xc(%ebp)
  801ac6:	e8 25 fa ff ff       	call   8014f0 <strchr>
  801acb:	83 c4 08             	add    $0x8,%esp
  801ace:	85 c0                	test   %eax,%eax
  801ad0:	74 dc                	je     801aae <strsplit+0x8c>
			string++;
	}
  801ad2:	e9 6e ff ff ff       	jmp    801a45 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ad7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ad8:	8b 45 14             	mov    0x14(%ebp),%eax
  801adb:	8b 00                	mov    (%eax),%eax
  801add:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ae4:	8b 45 10             	mov    0x10(%ebp),%eax
  801ae7:	01 d0                	add    %edx,%eax
  801ae9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801aef:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801af4:	c9                   	leave  
  801af5:	c3                   	ret    

00801af6 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801af6:	55                   	push   %ebp
  801af7:	89 e5                	mov    %esp,%ebp
  801af9:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801afc:	8b 45 08             	mov    0x8(%ebp),%eax
  801aff:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b02:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b09:	eb 4a                	jmp    801b55 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b11:	01 c2                	add    %eax,%edx
  801b13:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b19:	01 c8                	add    %ecx,%eax
  801b1b:	8a 00                	mov    (%eax),%al
  801b1d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b1f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b22:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b25:	01 d0                	add    %edx,%eax
  801b27:	8a 00                	mov    (%eax),%al
  801b29:	3c 40                	cmp    $0x40,%al
  801b2b:	7e 25                	jle    801b52 <str2lower+0x5c>
  801b2d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b30:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b33:	01 d0                	add    %edx,%eax
  801b35:	8a 00                	mov    (%eax),%al
  801b37:	3c 5a                	cmp    $0x5a,%al
  801b39:	7f 17                	jg     801b52 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b3b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b41:	01 d0                	add    %edx,%eax
  801b43:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b46:	8b 55 08             	mov    0x8(%ebp),%edx
  801b49:	01 ca                	add    %ecx,%edx
  801b4b:	8a 12                	mov    (%edx),%dl
  801b4d:	83 c2 20             	add    $0x20,%edx
  801b50:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b52:	ff 45 fc             	incl   -0x4(%ebp)
  801b55:	ff 75 0c             	pushl  0xc(%ebp)
  801b58:	e8 01 f8 ff ff       	call   80135e <strlen>
  801b5d:	83 c4 04             	add    $0x4,%esp
  801b60:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b63:	7f a6                	jg     801b0b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b65:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b68:	c9                   	leave  
  801b69:	c3                   	ret    

00801b6a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b6a:	55                   	push   %ebp
  801b6b:	89 e5                	mov    %esp,%ebp
  801b6d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b70:	a1 08 40 80 00       	mov    0x804008,%eax
  801b75:	85 c0                	test   %eax,%eax
  801b77:	74 2d                	je     801ba6 <uheap_init+0x3c>
	{
		buddy_init();
  801b79:	e8 e8 0c 00 00       	call   802866 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b7e:	e8 92 0b 00 00       	call   802715 <sys_get_uheap_strategy>
  801b83:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801b88:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801b8f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b92:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801b99:	00 00 80 
		__firstTimeFlag = 0;
  801b9c:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801ba3:	00 00 00 
	}
}
  801ba6:	90                   	nop
  801ba7:	c9                   	leave  
  801ba8:	c3                   	ret    

00801ba9 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801ba9:	55                   	push   %ebp
  801baa:	89 e5                	mov    %esp,%ebp
  801bac:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801baf:	83 ec 0c             	sub    $0xc,%esp
  801bb2:	68 00 10 00 00       	push   $0x1000
  801bb7:	e8 52 01 00 00       	call   801d0e <malloc>
  801bbc:	83 c4 10             	add    $0x10,%esp
  801bbf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801bc2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bc6:	75 0a                	jne    801bd2 <create_buddy_space+0x29>
			return NULL;
  801bc8:	b8 00 00 00 00       	mov    $0x0,%eax
  801bcd:	e9 9f 00 00 00       	jmp    801c71 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801bd2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bd5:	a1 20 41 80 00       	mov    0x804120,%eax
  801bda:	29 c2                	sub    %eax,%edx
  801bdc:	89 d0                	mov    %edx,%eax
  801bde:	c1 e8 0c             	shr    $0xc,%eax
  801be1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801be4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801be7:	01 c0                	add    %eax,%eax
  801be9:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801bf0:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801bf4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bf7:	05 00 08 00 00       	add    $0x800,%eax
  801bfc:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801bff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c02:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801c05:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c08:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801c0c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c10:	75 14                	jne    801c26 <create_buddy_space+0x7d>
  801c12:	83 ec 04             	sub    $0x4,%esp
  801c15:	68 08 3b 80 00       	push   $0x803b08
  801c1a:	6a 2f                	push   $0x2f
  801c1c:	68 2b 3b 80 00       	push   $0x803b2b
  801c21:	e8 91 ed ff ff       	call   8009b7 <_panic>
  801c26:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801c2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c2f:	89 50 02             	mov    %edx,0x2(%eax)
  801c32:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c35:	8b 40 02             	mov    0x2(%eax),%eax
  801c38:	85 c0                	test   %eax,%eax
  801c3a:	74 0d                	je     801c49 <create_buddy_space+0xa0>
  801c3c:	a1 10 41 80 00       	mov    0x804110,%eax
  801c41:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c44:	89 50 06             	mov    %edx,0x6(%eax)
  801c47:	eb 08                	jmp    801c51 <create_buddy_space+0xa8>
  801c49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c4c:	a3 14 41 80 00       	mov    %eax,0x804114
  801c51:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c54:	a3 10 41 80 00       	mov    %eax,0x804110
  801c59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c5c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801c63:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801c68:	40                   	inc    %eax
  801c69:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801c6e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801c71:	c9                   	leave  
  801c72:	c3                   	ret    

00801c73 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801c73:	55                   	push   %ebp
  801c74:	89 e5                	mov    %esp,%ebp
  801c76:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801c79:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801c7f:	a1 20 41 80 00       	mov    0x804120,%eax
  801c84:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801c87:	72 16                	jb     801c9f <delete_buddy_space+0x2c>
  801c89:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801c8e:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801c91:	73 0c                	jae    801c9f <delete_buddy_space+0x2c>
  801c93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c96:	25 ff 0f 00 00       	and    $0xfff,%eax
  801c9b:	85 c0                	test   %eax,%eax
  801c9d:	74 14                	je     801cb3 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801c9f:	ff 75 f4             	pushl  -0xc(%ebp)
  801ca2:	68 38 3b 80 00       	push   $0x803b38
  801ca7:	6a 3e                	push   $0x3e
  801ca9:	68 2b 3b 80 00       	push   $0x803b2b
  801cae:	e8 04 ed ff ff       	call   8009b7 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801cb3:	a1 20 41 80 00       	mov    0x804120,%eax
  801cb8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801cbb:	29 c2                	sub    %eax,%edx
  801cbd:	89 d0                	mov    %edx,%eax
  801cbf:	c1 e8 0c             	shr    $0xc,%eax
  801cc2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801cc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cc8:	01 c0                	add    %eax,%eax
  801cca:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cd1:	c1 e8 1c             	shr    $0x1c,%eax
  801cd4:	83 f8 02             	cmp    $0x2,%eax
  801cd7:	74 14                	je     801ced <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801cd9:	ff 75 f4             	pushl  -0xc(%ebp)
  801cdc:	68 64 3b 80 00       	push   $0x803b64
  801ce1:	6a 41                	push   $0x41
  801ce3:	68 2b 3b 80 00       	push   $0x803b2b
  801ce8:	e8 ca ec ff ff       	call   8009b7 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801ced:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cf0:	01 c0                	add    %eax,%eax
  801cf2:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801cf9:	01 00 00 10 
		free(va);
  801cfd:	83 ec 0c             	sub    $0xc,%esp
  801d00:	ff 75 08             	pushl  0x8(%ebp)
  801d03:	e8 8e 02 00 00       	call   801f96 <free>
  801d08:	83 c4 10             	add    $0x10,%esp
}
  801d0b:	90                   	nop
  801d0c:	c9                   	leave  
  801d0d:	c3                   	ret    

00801d0e <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d0e:	55                   	push   %ebp
  801d0f:	89 e5                	mov    %esp,%ebp
  801d11:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d14:	e8 51 fe ff ff       	call   801b6a <uheap_init>
	if (size == 0) return NULL ;
  801d19:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d1d:	75 0a                	jne    801d29 <malloc+0x1b>
  801d1f:	b8 00 00 00 00       	mov    $0x0,%eax
  801d24:	e9 6b 02 00 00       	jmp    801f94 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801d29:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801d30:	77 13                	ja     801d45 <malloc+0x37>
			return alloc_block(size);
  801d32:	83 ec 0c             	sub    $0xc,%esp
  801d35:	ff 75 08             	pushl  0x8(%ebp)
  801d38:	e8 e4 0b 00 00       	call   802921 <alloc_block>
  801d3d:	83 c4 10             	add    $0x10,%esp
  801d40:	e9 4f 02 00 00       	jmp    801f94 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801d45:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d4c:	76 0a                	jbe    801d58 <malloc+0x4a>
			return NULL;
  801d4e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d53:	e9 3c 02 00 00       	jmp    801f94 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801d58:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801d5f:	8b 55 08             	mov    0x8(%ebp),%edx
  801d62:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d65:	01 d0                	add    %edx,%eax
  801d67:	48                   	dec    %eax
  801d68:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801d6b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d6e:	ba 00 00 00 00       	mov    $0x0,%edx
  801d73:	f7 75 d4             	divl   -0x2c(%ebp)
  801d76:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d79:	29 d0                	sub    %edx,%eax
  801d7b:	c1 e8 0c             	shr    $0xc,%eax
  801d7e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801d81:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801d88:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801d8b:	01 c0                	add    %eax,%eax
  801d8d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801d90:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801d93:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801d9d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801da4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801dab:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801db2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801db9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801dc0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801dc7:	eb 64                	jmp    801e2d <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801dc9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dcc:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801dd1:	01 c0                	add    %eax,%eax
  801dd3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801dda:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801ddf:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801de2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801de5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801de8:	75 0e                	jne    801df8 <malloc+0xea>
			{
				exLink = cur;
  801dea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ded:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801df0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df3:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801df6:	eb 3b                	jmp    801e33 <malloc+0x125>
			}
			if (len > wLen)
  801df8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801dfb:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801dfe:	76 12                	jbe    801e12 <malloc+0x104>
			{
				wLen = len;
  801e00:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e03:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801e06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e09:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801e0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e0f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801e12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e15:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801e18:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801e20:	01 c0                	add    %eax,%eax
  801e22:	40                   	inc    %eax
  801e23:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e2a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  801e2d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e31:	75 96                	jne    801dc9 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801e33:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e37:	74 4f                	je     801e88 <malloc+0x17a>
		{
			idx = exLink - 1;
  801e39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e3c:	48                   	dec    %eax
  801e3d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  801e40:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801e44:	75 1c                	jne    801e62 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801e46:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e49:	01 c0                	add    %eax,%eax
  801e4b:	40                   	inc    %eax
  801e4c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801e53:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801e56:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801e5d:	e9 e2 00 00 00       	jmp    801f44 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  801e62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e65:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801e6a:	01 c0                	add    %eax,%eax
  801e6c:	8d 50 01             	lea    0x1(%eax),%edx
  801e6f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e72:	01 c0                	add    %eax,%eax
  801e74:	40                   	inc    %eax
  801e75:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e7c:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801e83:	e9 bc 00 00 00       	jmp    801f44 <malloc+0x236>
		}
		else if (wLen > need)
  801e88:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e8b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e8e:	76 77                	jbe    801f07 <malloc+0x1f9>
		{
			idx = wLink - 1;
  801e90:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e93:	48                   	dec    %eax
  801e94:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801e97:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801e9a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e9d:	01 d0                	add    %edx,%eax
  801e9f:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  801ea2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801ea5:	01 c0                	add    %eax,%eax
  801ea7:	89 c2                	mov    %eax,%edx
  801ea9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801eac:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801eaf:	0d 00 00 00 30       	or     $0x30000000,%eax
  801eb4:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801ebb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801ebe:	01 c0                	add    %eax,%eax
  801ec0:	8d 50 01             	lea    0x1(%eax),%edx
  801ec3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ec6:	01 c0                	add    %eax,%eax
  801ec8:	40                   	inc    %eax
  801ec9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ed0:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801ed7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801edb:	75 12                	jne    801eef <malloc+0x1e1>
				__uhm[head] = r + 1;
  801edd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801ee0:	8d 50 01             	lea    0x1(%eax),%edx
  801ee3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801ee6:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801eed:	eb 55                	jmp    801f44 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801eef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef2:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ef7:	01 c0                	add    %eax,%eax
  801ef9:	40                   	inc    %eax
  801efa:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801efd:	42                   	inc    %edx
  801efe:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801f05:	eb 3d                	jmp    801f44 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801f07:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801f0d:	a1 20 41 80 00       	mov    0x804120,%eax
  801f12:	29 c2                	sub    %eax,%edx
  801f14:	89 d0                	mov    %edx,%eax
  801f16:	c1 e8 0c             	shr    $0xc,%eax
  801f19:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801f1c:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801f1f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f22:	01 d0                	add    %edx,%eax
  801f24:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f27:	76 07                	jbe    801f30 <malloc+0x222>
				return NULL;
  801f29:	b8 00 00 00 00       	mov    $0x0,%eax
  801f2e:	eb 64                	jmp    801f94 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  801f30:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f33:	c1 e0 0c             	shl    $0xc,%eax
  801f36:	89 c2                	mov    %eax,%edx
  801f38:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801f3d:	01 d0                	add    %edx,%eax
  801f3f:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801f44:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f47:	01 c0                	add    %eax,%eax
  801f49:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801f4c:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801f52:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801f59:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f5c:	01 c0                	add    %eax,%eax
  801f5e:	40                   	inc    %eax
  801f5f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801f66:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801f6a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f6d:	c1 e0 0c             	shl    $0xc,%eax
  801f70:	89 c2                	mov    %eax,%edx
  801f72:	a1 20 41 80 00       	mov    0x804120,%eax
  801f77:	01 d0                	add    %edx,%eax
  801f79:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  801f7c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f7f:	c1 e0 0c             	shl    $0xc,%eax
  801f82:	83 ec 08             	sub    $0x8,%esp
  801f85:	50                   	push   %eax
  801f86:	ff 75 b8             	pushl  -0x48(%ebp)
  801f89:	e8 bc 08 00 00       	call   80284a <sys_allocate_user_mem>
  801f8e:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  801f91:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  801f94:	c9                   	leave  
  801f95:	c3                   	ret    

00801f96 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801f96:	55                   	push   %ebp
  801f97:	89 e5                	mov    %esp,%ebp
  801f99:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  801fa2:	a1 20 41 80 00       	mov    0x804120,%eax
  801fa7:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801faa:	72 0a                	jb     801fb6 <free+0x20>
  801fac:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801fb1:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801fb4:	72 17                	jb     801fcd <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801fb6:	ff 75 d4             	pushl  -0x2c(%ebp)
  801fb9:	68 98 3b 80 00       	push   $0x803b98
  801fbe:	68 a8 00 00 00       	push   $0xa8
  801fc3:	68 2b 3b 80 00       	push   $0x803b2b
  801fc8:	e8 ea e9 ff ff       	call   8009b7 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801fcd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fd0:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801fd3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fd6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801fdb:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801fde:	a1 20 41 80 00       	mov    0x804120,%eax
  801fe3:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801fe6:	29 c2                	sub    %eax,%edx
  801fe8:	89 d0                	mov    %edx,%eax
  801fea:	c1 e8 0c             	shr    $0xc,%eax
  801fed:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  801ff0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ff3:	01 c0                	add    %eax,%eax
  801ff5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ffc:	c1 e8 1c             	shr    $0x1c,%eax
  801fff:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  802002:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  802006:	75 1b                	jne    802023 <free+0x8d>
  802008:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80200b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80200e:	74 13                	je     802023 <free+0x8d>
		{
			free_block(virtual_address);
  802010:	83 ec 0c             	sub    $0xc,%esp
  802013:	ff 75 08             	pushl  0x8(%ebp)
  802016:	e8 d5 0b 00 00       	call   802bf0 <free_block>
  80201b:	83 c4 10             	add    $0x10,%esp
			return;
  80201e:	e9 58 02 00 00       	jmp    80227b <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  802023:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  802027:	75 08                	jne    802031 <free+0x9b>
  802029:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80202c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80202f:	74 17                	je     802048 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  802031:	ff 75 d4             	pushl  -0x2c(%ebp)
  802034:	68 98 3b 80 00       	push   $0x803b98
  802039:	68 b4 00 00 00       	push   $0xb4
  80203e:	68 2b 3b 80 00       	push   $0x803b2b
  802043:	e8 6f e9 ff ff       	call   8009b7 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  802048:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80204b:	01 c0                	add    %eax,%eax
  80204d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802054:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802059:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  80205c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80205f:	c1 e0 0c             	shl    $0xc,%eax
  802062:	83 ec 08             	sub    $0x8,%esp
  802065:	50                   	push   %eax
  802066:	ff 75 d4             	pushl  -0x2c(%ebp)
  802069:	e8 c0 07 00 00       	call   80282e <sys_free_user_mem>
  80206e:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  802071:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  802078:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80207b:	01 c0                	add    %eax,%eax
  80207d:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  802080:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  802086:	a1 20 41 80 00       	mov    0x804120,%eax
  80208b:	29 c2                	sub    %eax,%edx
  80208d:	89 d0                	mov    %edx,%eax
  80208f:	c1 e8 0c             	shr    $0xc,%eax
  802092:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  802095:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80209c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8020a3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8020a6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020ad:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8020b0:	eb 21                	jmp    8020d3 <free+0x13d>
		{
			pp = prv;
  8020b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8020b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8020be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020c1:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8020c6:	01 c0                	add    %eax,%eax
  8020c8:	40                   	inc    %eax
  8020c9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020d0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8020d3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020d7:	74 09                	je     8020e2 <free+0x14c>
  8020d9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020dc:	48                   	dec    %eax
  8020dd:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8020e0:	72 d0                	jb     8020b2 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8020e2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8020e5:	01 c0                	add    %eax,%eax
  8020e7:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8020ee:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  8020f2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8020f5:	01 c0                	add    %eax,%eax
  8020f7:	40                   	inc    %eax
  8020f8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8020ff:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  802103:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802106:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802109:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80210c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80210f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802112:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802115:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802118:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  80211b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80211f:	74 6b                	je     80218c <free+0x1f6>
  802121:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802124:	8d 48 ff             	lea    -0x1(%eax),%ecx
  802127:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80212a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80212d:	01 d0                	add    %edx,%eax
  80212f:	39 c1                	cmp    %eax,%ecx
  802131:	75 59                	jne    80218c <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  802133:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802136:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80213b:	01 c0                	add    %eax,%eax
  80213d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802144:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802149:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  80214c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80214f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802154:	01 c0                	add    %eax,%eax
  802156:	40                   	inc    %eax
  802157:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80215e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  802161:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802164:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802169:	01 c0                	add    %eax,%eax
  80216b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802172:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  802176:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802179:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80217e:	01 c0                	add    %eax,%eax
  802180:	40                   	inc    %eax
  802181:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802188:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  80218c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802190:	74 44                	je     8021d6 <free+0x240>
  802192:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802195:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80219a:	01 c0                	add    %eax,%eax
  80219c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021a3:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8021a8:	89 c2                	mov    %eax,%edx
  8021aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021ad:	01 d0                	add    %edx,%eax
  8021af:	48                   	dec    %eax
  8021b0:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8021b3:	75 21                	jne    8021d6 <free+0x240>
		{
			start = prv - 1;
  8021b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021b8:	48                   	dec    %eax
  8021b9:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8021bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021bf:	01 c0                	add    %eax,%eax
  8021c1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021c8:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8021cd:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  8021d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021d3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8021d6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8021d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021dc:	01 d0                	add    %edx,%eax
  8021de:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  8021e1:	75 3e                	jne    802221 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  8021e3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021e6:	01 c0                	add    %eax,%eax
  8021e8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021ef:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  8021f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021f6:	01 c0                	add    %eax,%eax
  8021f8:	40                   	inc    %eax
  8021f9:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802200:	00 00 00 00 
			link = 0;
  802204:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  80220b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80220e:	c1 e0 0c             	shl    $0xc,%eax
  802211:	89 c2                	mov    %eax,%edx
  802213:	a1 20 41 80 00       	mov    0x804120,%eax
  802218:	01 d0                	add    %edx,%eax
  80221a:	a3 4c 40 80 00       	mov    %eax,0x80404c
  80221f:	eb 2e                	jmp    80224f <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  802221:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802224:	01 c0                	add    %eax,%eax
  802226:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802229:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  80222f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  802236:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802239:	01 c0                	add    %eax,%eax
  80223b:	8d 50 01             	lea    0x1(%eax),%edx
  80223e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802241:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  802248:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80224b:	40                   	inc    %eax
  80224c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  80224f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802253:	75 0f                	jne    802264 <free+0x2ce>
			__uhm[head] = link;
  802255:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802258:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80225b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  802262:	eb 17                	jmp    80227b <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  802264:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802267:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80226c:	01 c0                	add    %eax,%eax
  80226e:	8d 50 01             	lea    0x1(%eax),%edx
  802271:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802274:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  80227b:	c9                   	leave  
  80227c:	c3                   	ret    

0080227d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80227d:	55                   	push   %ebp
  80227e:	89 e5                	mov    %esp,%ebp
  802280:	83 ec 18             	sub    $0x18,%esp
  802283:	8b 45 10             	mov    0x10(%ebp),%eax
  802286:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802289:	e8 dc f8 ff ff       	call   801b6a <uheap_init>
	if (size == 0) return NULL ;
  80228e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802292:	75 07                	jne    80229b <smalloc+0x1e>
  802294:	b8 00 00 00 00       	mov    $0x0,%eax
  802299:	eb 17                	jmp    8022b2 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  80229b:	83 ec 04             	sub    $0x4,%esp
  80229e:	68 bc 3b 80 00       	push   $0x803bbc
  8022a3:	68 fa 00 00 00       	push   $0xfa
  8022a8:	68 2b 3b 80 00       	push   $0x803b2b
  8022ad:	e8 05 e7 ff ff       	call   8009b7 <_panic>
}
  8022b2:	c9                   	leave  
  8022b3:	c3                   	ret    

008022b4 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022b4:	55                   	push   %ebp
  8022b5:	89 e5                	mov    %esp,%ebp
  8022b7:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022ba:	e8 ab f8 ff ff       	call   801b6a <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8022bf:	83 ec 04             	sub    $0x4,%esp
  8022c2:	68 e4 3b 80 00       	push   $0x803be4
  8022c7:	68 0a 01 00 00       	push   $0x10a
  8022cc:	68 2b 3b 80 00       	push   $0x803b2b
  8022d1:	e8 e1 e6 ff ff       	call   8009b7 <_panic>

008022d6 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8022d6:	55                   	push   %ebp
  8022d7:	89 e5                	mov    %esp,%ebp
  8022d9:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8022dc:	83 ec 04             	sub    $0x4,%esp
  8022df:	68 08 3c 80 00       	push   $0x803c08
  8022e4:	68 19 01 00 00       	push   $0x119
  8022e9:	68 2b 3b 80 00       	push   $0x803b2b
  8022ee:	e8 c4 e6 ff ff       	call   8009b7 <_panic>

008022f3 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8022f3:	55                   	push   %ebp
  8022f4:	89 e5                	mov    %esp,%ebp
  8022f6:	57                   	push   %edi
  8022f7:	56                   	push   %esi
  8022f8:	53                   	push   %ebx
  8022f9:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8022fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802302:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802305:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802308:	8b 7d 18             	mov    0x18(%ebp),%edi
  80230b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80230e:	cd 30                	int    $0x30
  802310:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802313:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802316:	83 c4 10             	add    $0x10,%esp
  802319:	5b                   	pop    %ebx
  80231a:	5e                   	pop    %esi
  80231b:	5f                   	pop    %edi
  80231c:	5d                   	pop    %ebp
  80231d:	c3                   	ret    

0080231e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80231e:	55                   	push   %ebp
  80231f:	89 e5                	mov    %esp,%ebp
  802321:	83 ec 04             	sub    $0x4,%esp
  802324:	8b 45 10             	mov    0x10(%ebp),%eax
  802327:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80232a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80232d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802331:	8b 45 08             	mov    0x8(%ebp),%eax
  802334:	6a 00                	push   $0x0
  802336:	51                   	push   %ecx
  802337:	52                   	push   %edx
  802338:	ff 75 0c             	pushl  0xc(%ebp)
  80233b:	50                   	push   %eax
  80233c:	6a 00                	push   $0x0
  80233e:	e8 b0 ff ff ff       	call   8022f3 <syscall>
  802343:	83 c4 18             	add    $0x18,%esp
}
  802346:	90                   	nop
  802347:	c9                   	leave  
  802348:	c3                   	ret    

00802349 <sys_cgetc>:

int
sys_cgetc(void)
{
  802349:	55                   	push   %ebp
  80234a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80234c:	6a 00                	push   $0x0
  80234e:	6a 00                	push   $0x0
  802350:	6a 00                	push   $0x0
  802352:	6a 00                	push   $0x0
  802354:	6a 00                	push   $0x0
  802356:	6a 02                	push   $0x2
  802358:	e8 96 ff ff ff       	call   8022f3 <syscall>
  80235d:	83 c4 18             	add    $0x18,%esp
}
  802360:	c9                   	leave  
  802361:	c3                   	ret    

00802362 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802362:	55                   	push   %ebp
  802363:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802365:	6a 00                	push   $0x0
  802367:	6a 00                	push   $0x0
  802369:	6a 00                	push   $0x0
  80236b:	6a 00                	push   $0x0
  80236d:	6a 00                	push   $0x0
  80236f:	6a 03                	push   $0x3
  802371:	e8 7d ff ff ff       	call   8022f3 <syscall>
  802376:	83 c4 18             	add    $0x18,%esp
}
  802379:	90                   	nop
  80237a:	c9                   	leave  
  80237b:	c3                   	ret    

0080237c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80237c:	55                   	push   %ebp
  80237d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80237f:	6a 00                	push   $0x0
  802381:	6a 00                	push   $0x0
  802383:	6a 00                	push   $0x0
  802385:	6a 00                	push   $0x0
  802387:	6a 00                	push   $0x0
  802389:	6a 04                	push   $0x4
  80238b:	e8 63 ff ff ff       	call   8022f3 <syscall>
  802390:	83 c4 18             	add    $0x18,%esp
}
  802393:	90                   	nop
  802394:	c9                   	leave  
  802395:	c3                   	ret    

00802396 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802396:	55                   	push   %ebp
  802397:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802399:	8b 55 0c             	mov    0xc(%ebp),%edx
  80239c:	8b 45 08             	mov    0x8(%ebp),%eax
  80239f:	6a 00                	push   $0x0
  8023a1:	6a 00                	push   $0x0
  8023a3:	6a 00                	push   $0x0
  8023a5:	52                   	push   %edx
  8023a6:	50                   	push   %eax
  8023a7:	6a 08                	push   $0x8
  8023a9:	e8 45 ff ff ff       	call   8022f3 <syscall>
  8023ae:	83 c4 18             	add    $0x18,%esp
}
  8023b1:	c9                   	leave  
  8023b2:	c3                   	ret    

008023b3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8023b3:	55                   	push   %ebp
  8023b4:	89 e5                	mov    %esp,%ebp
  8023b6:	56                   	push   %esi
  8023b7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8023b8:	8b 75 18             	mov    0x18(%ebp),%esi
  8023bb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023be:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c7:	56                   	push   %esi
  8023c8:	53                   	push   %ebx
  8023c9:	51                   	push   %ecx
  8023ca:	52                   	push   %edx
  8023cb:	50                   	push   %eax
  8023cc:	6a 09                	push   $0x9
  8023ce:	e8 20 ff ff ff       	call   8022f3 <syscall>
  8023d3:	83 c4 18             	add    $0x18,%esp
}
  8023d6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023d9:	5b                   	pop    %ebx
  8023da:	5e                   	pop    %esi
  8023db:	5d                   	pop    %ebp
  8023dc:	c3                   	ret    

008023dd <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8023dd:	55                   	push   %ebp
  8023de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8023e0:	6a 00                	push   $0x0
  8023e2:	6a 00                	push   $0x0
  8023e4:	6a 00                	push   $0x0
  8023e6:	6a 00                	push   $0x0
  8023e8:	ff 75 08             	pushl  0x8(%ebp)
  8023eb:	6a 0a                	push   $0xa
  8023ed:	e8 01 ff ff ff       	call   8022f3 <syscall>
  8023f2:	83 c4 18             	add    $0x18,%esp
}
  8023f5:	c9                   	leave  
  8023f6:	c3                   	ret    

008023f7 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8023f7:	55                   	push   %ebp
  8023f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8023fa:	6a 00                	push   $0x0
  8023fc:	6a 00                	push   $0x0
  8023fe:	6a 00                	push   $0x0
  802400:	ff 75 0c             	pushl  0xc(%ebp)
  802403:	ff 75 08             	pushl  0x8(%ebp)
  802406:	6a 0b                	push   $0xb
  802408:	e8 e6 fe ff ff       	call   8022f3 <syscall>
  80240d:	83 c4 18             	add    $0x18,%esp
}
  802410:	c9                   	leave  
  802411:	c3                   	ret    

00802412 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802412:	55                   	push   %ebp
  802413:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802415:	6a 00                	push   $0x0
  802417:	6a 00                	push   $0x0
  802419:	6a 00                	push   $0x0
  80241b:	6a 00                	push   $0x0
  80241d:	6a 00                	push   $0x0
  80241f:	6a 0c                	push   $0xc
  802421:	e8 cd fe ff ff       	call   8022f3 <syscall>
  802426:	83 c4 18             	add    $0x18,%esp
}
  802429:	c9                   	leave  
  80242a:	c3                   	ret    

0080242b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80242b:	55                   	push   %ebp
  80242c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80242e:	6a 00                	push   $0x0
  802430:	6a 00                	push   $0x0
  802432:	6a 00                	push   $0x0
  802434:	6a 00                	push   $0x0
  802436:	6a 00                	push   $0x0
  802438:	6a 0d                	push   $0xd
  80243a:	e8 b4 fe ff ff       	call   8022f3 <syscall>
  80243f:	83 c4 18             	add    $0x18,%esp
}
  802442:	c9                   	leave  
  802443:	c3                   	ret    

00802444 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802444:	55                   	push   %ebp
  802445:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802447:	6a 00                	push   $0x0
  802449:	6a 00                	push   $0x0
  80244b:	6a 00                	push   $0x0
  80244d:	6a 00                	push   $0x0
  80244f:	6a 00                	push   $0x0
  802451:	6a 0e                	push   $0xe
  802453:	e8 9b fe ff ff       	call   8022f3 <syscall>
  802458:	83 c4 18             	add    $0x18,%esp
}
  80245b:	c9                   	leave  
  80245c:	c3                   	ret    

0080245d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80245d:	55                   	push   %ebp
  80245e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802460:	6a 00                	push   $0x0
  802462:	6a 00                	push   $0x0
  802464:	6a 00                	push   $0x0
  802466:	6a 00                	push   $0x0
  802468:	6a 00                	push   $0x0
  80246a:	6a 0f                	push   $0xf
  80246c:	e8 82 fe ff ff       	call   8022f3 <syscall>
  802471:	83 c4 18             	add    $0x18,%esp
}
  802474:	c9                   	leave  
  802475:	c3                   	ret    

00802476 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802476:	55                   	push   %ebp
  802477:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 00                	push   $0x0
  802481:	ff 75 08             	pushl  0x8(%ebp)
  802484:	6a 10                	push   $0x10
  802486:	e8 68 fe ff ff       	call   8022f3 <syscall>
  80248b:	83 c4 18             	add    $0x18,%esp
}
  80248e:	c9                   	leave  
  80248f:	c3                   	ret    

00802490 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802490:	55                   	push   %ebp
  802491:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802493:	6a 00                	push   $0x0
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 11                	push   $0x11
  80249f:	e8 4f fe ff ff       	call   8022f3 <syscall>
  8024a4:	83 c4 18             	add    $0x18,%esp
}
  8024a7:	90                   	nop
  8024a8:	c9                   	leave  
  8024a9:	c3                   	ret    

008024aa <sys_cputc>:

void
sys_cputc(const char c)
{
  8024aa:	55                   	push   %ebp
  8024ab:	89 e5                	mov    %esp,%ebp
  8024ad:	83 ec 04             	sub    $0x4,%esp
  8024b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8024b6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8024ba:	6a 00                	push   $0x0
  8024bc:	6a 00                	push   $0x0
  8024be:	6a 00                	push   $0x0
  8024c0:	6a 00                	push   $0x0
  8024c2:	50                   	push   %eax
  8024c3:	6a 01                	push   $0x1
  8024c5:	e8 29 fe ff ff       	call   8022f3 <syscall>
  8024ca:	83 c4 18             	add    $0x18,%esp
}
  8024cd:	90                   	nop
  8024ce:	c9                   	leave  
  8024cf:	c3                   	ret    

008024d0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8024d0:	55                   	push   %ebp
  8024d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8024d3:	6a 00                	push   $0x0
  8024d5:	6a 00                	push   $0x0
  8024d7:	6a 00                	push   $0x0
  8024d9:	6a 00                	push   $0x0
  8024db:	6a 00                	push   $0x0
  8024dd:	6a 14                	push   $0x14
  8024df:	e8 0f fe ff ff       	call   8022f3 <syscall>
  8024e4:	83 c4 18             	add    $0x18,%esp
}
  8024e7:	90                   	nop
  8024e8:	c9                   	leave  
  8024e9:	c3                   	ret    

008024ea <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8024ea:	55                   	push   %ebp
  8024eb:	89 e5                	mov    %esp,%ebp
  8024ed:	83 ec 04             	sub    $0x4,%esp
  8024f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8024f3:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8024f6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8024f9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8024fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802500:	6a 00                	push   $0x0
  802502:	51                   	push   %ecx
  802503:	52                   	push   %edx
  802504:	ff 75 0c             	pushl  0xc(%ebp)
  802507:	50                   	push   %eax
  802508:	6a 15                	push   $0x15
  80250a:	e8 e4 fd ff ff       	call   8022f3 <syscall>
  80250f:	83 c4 18             	add    $0x18,%esp
}
  802512:	c9                   	leave  
  802513:	c3                   	ret    

00802514 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802514:	55                   	push   %ebp
  802515:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802517:	8b 55 10             	mov    0x10(%ebp),%edx
  80251a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80251d:	6a 00                	push   $0x0
  80251f:	6a 00                	push   $0x0
  802521:	52                   	push   %edx
  802522:	50                   	push   %eax
  802523:	ff 75 08             	pushl  0x8(%ebp)
  802526:	6a 16                	push   $0x16
  802528:	e8 c6 fd ff ff       	call   8022f3 <syscall>
  80252d:	83 c4 18             	add    $0x18,%esp
}
  802530:	c9                   	leave  
  802531:	c3                   	ret    

00802532 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802532:	55                   	push   %ebp
  802533:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802535:	8b 55 0c             	mov    0xc(%ebp),%edx
  802538:	8b 45 08             	mov    0x8(%ebp),%eax
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	52                   	push   %edx
  802542:	50                   	push   %eax
  802543:	6a 17                	push   $0x17
  802545:	e8 a9 fd ff ff       	call   8022f3 <syscall>
  80254a:	83 c4 18             	add    $0x18,%esp
}
  80254d:	c9                   	leave  
  80254e:	c3                   	ret    

0080254f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80254f:	55                   	push   %ebp
  802550:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802552:	8b 55 0c             	mov    0xc(%ebp),%edx
  802555:	8b 45 08             	mov    0x8(%ebp),%eax
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	52                   	push   %edx
  80255f:	50                   	push   %eax
  802560:	6a 18                	push   $0x18
  802562:	e8 8c fd ff ff       	call   8022f3 <syscall>
  802567:	83 c4 18             	add    $0x18,%esp
}
  80256a:	c9                   	leave  
  80256b:	c3                   	ret    

0080256c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80256c:	55                   	push   %ebp
  80256d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80256f:	8b 45 08             	mov    0x8(%ebp),%eax
  802572:	6a 00                	push   $0x0
  802574:	ff 75 14             	pushl  0x14(%ebp)
  802577:	ff 75 10             	pushl  0x10(%ebp)
  80257a:	ff 75 0c             	pushl  0xc(%ebp)
  80257d:	50                   	push   %eax
  80257e:	6a 19                	push   $0x19
  802580:	e8 6e fd ff ff       	call   8022f3 <syscall>
  802585:	83 c4 18             	add    $0x18,%esp
}
  802588:	c9                   	leave  
  802589:	c3                   	ret    

0080258a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80258a:	55                   	push   %ebp
  80258b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80258d:	8b 45 08             	mov    0x8(%ebp),%eax
  802590:	6a 00                	push   $0x0
  802592:	6a 00                	push   $0x0
  802594:	6a 00                	push   $0x0
  802596:	6a 00                	push   $0x0
  802598:	50                   	push   %eax
  802599:	6a 1a                	push   $0x1a
  80259b:	e8 53 fd ff ff       	call   8022f3 <syscall>
  8025a0:	83 c4 18             	add    $0x18,%esp
}
  8025a3:	90                   	nop
  8025a4:	c9                   	leave  
  8025a5:	c3                   	ret    

008025a6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025a6:	55                   	push   %ebp
  8025a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ac:	6a 00                	push   $0x0
  8025ae:	6a 00                	push   $0x0
  8025b0:	6a 00                	push   $0x0
  8025b2:	6a 00                	push   $0x0
  8025b4:	50                   	push   %eax
  8025b5:	6a 1b                	push   $0x1b
  8025b7:	e8 37 fd ff ff       	call   8022f3 <syscall>
  8025bc:	83 c4 18             	add    $0x18,%esp
}
  8025bf:	c9                   	leave  
  8025c0:	c3                   	ret    

008025c1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8025c1:	55                   	push   %ebp
  8025c2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 00                	push   $0x0
  8025ca:	6a 00                	push   $0x0
  8025cc:	6a 00                	push   $0x0
  8025ce:	6a 05                	push   $0x5
  8025d0:	e8 1e fd ff ff       	call   8022f3 <syscall>
  8025d5:	83 c4 18             	add    $0x18,%esp
}
  8025d8:	c9                   	leave  
  8025d9:	c3                   	ret    

008025da <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8025da:	55                   	push   %ebp
  8025db:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 00                	push   $0x0
  8025e1:	6a 00                	push   $0x0
  8025e3:	6a 00                	push   $0x0
  8025e5:	6a 00                	push   $0x0
  8025e7:	6a 06                	push   $0x6
  8025e9:	e8 05 fd ff ff       	call   8022f3 <syscall>
  8025ee:	83 c4 18             	add    $0x18,%esp
}
  8025f1:	c9                   	leave  
  8025f2:	c3                   	ret    

008025f3 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8025f3:	55                   	push   %ebp
  8025f4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8025f6:	6a 00                	push   $0x0
  8025f8:	6a 00                	push   $0x0
  8025fa:	6a 00                	push   $0x0
  8025fc:	6a 00                	push   $0x0
  8025fe:	6a 00                	push   $0x0
  802600:	6a 07                	push   $0x7
  802602:	e8 ec fc ff ff       	call   8022f3 <syscall>
  802607:	83 c4 18             	add    $0x18,%esp
}
  80260a:	c9                   	leave  
  80260b:	c3                   	ret    

0080260c <sys_exit_env>:


void sys_exit_env(void)
{
  80260c:	55                   	push   %ebp
  80260d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80260f:	6a 00                	push   $0x0
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 00                	push   $0x0
  802617:	6a 00                	push   $0x0
  802619:	6a 1c                	push   $0x1c
  80261b:	e8 d3 fc ff ff       	call   8022f3 <syscall>
  802620:	83 c4 18             	add    $0x18,%esp
}
  802623:	90                   	nop
  802624:	c9                   	leave  
  802625:	c3                   	ret    

00802626 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802626:	55                   	push   %ebp
  802627:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802629:	6a 00                	push   $0x0
  80262b:	6a 00                	push   $0x0
  80262d:	ff 75 10             	pushl  0x10(%ebp)
  802630:	ff 75 0c             	pushl  0xc(%ebp)
  802633:	ff 75 08             	pushl  0x8(%ebp)
  802636:	6a 13                	push   $0x13
  802638:	e8 b6 fc ff ff       	call   8022f3 <syscall>
  80263d:	83 c4 18             	add    $0x18,%esp
	return ;
  802640:	90                   	nop
}
  802641:	c9                   	leave  
  802642:	c3                   	ret    

00802643 <sys_rcr2>:
uint32 sys_rcr2()
{
  802643:	55                   	push   %ebp
  802644:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802646:	6a 00                	push   $0x0
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 1e                	push   $0x1e
  802652:	e8 9c fc ff ff       	call   8022f3 <syscall>
  802657:	83 c4 18             	add    $0x18,%esp
}
  80265a:	c9                   	leave  
  80265b:	c3                   	ret    

0080265c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80265c:	55                   	push   %ebp
  80265d:	89 e5                	mov    %esp,%ebp
  80265f:	83 ec 04             	sub    $0x4,%esp
  802662:	8b 45 08             	mov    0x8(%ebp),%eax
  802665:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802668:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 00                	push   $0x0
  802672:	6a 00                	push   $0x0
  802674:	50                   	push   %eax
  802675:	6a 1f                	push   $0x1f
  802677:	e8 77 fc ff ff       	call   8022f3 <syscall>
  80267c:	83 c4 18             	add    $0x18,%esp
	return ;
  80267f:	90                   	nop
}
  802680:	c9                   	leave  
  802681:	c3                   	ret    

00802682 <rsttst>:
void rsttst()
{
  802682:	55                   	push   %ebp
  802683:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	6a 00                	push   $0x0
  80268b:	6a 00                	push   $0x0
  80268d:	6a 00                	push   $0x0
  80268f:	6a 21                	push   $0x21
  802691:	e8 5d fc ff ff       	call   8022f3 <syscall>
  802696:	83 c4 18             	add    $0x18,%esp
	return ;
  802699:	90                   	nop
}
  80269a:	c9                   	leave  
  80269b:	c3                   	ret    

0080269c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80269c:	55                   	push   %ebp
  80269d:	89 e5                	mov    %esp,%ebp
  80269f:	83 ec 04             	sub    $0x4,%esp
  8026a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8026a5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026a8:	8b 55 18             	mov    0x18(%ebp),%edx
  8026ab:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026af:	52                   	push   %edx
  8026b0:	50                   	push   %eax
  8026b1:	ff 75 10             	pushl  0x10(%ebp)
  8026b4:	ff 75 0c             	pushl  0xc(%ebp)
  8026b7:	ff 75 08             	pushl  0x8(%ebp)
  8026ba:	6a 20                	push   $0x20
  8026bc:	e8 32 fc ff ff       	call   8022f3 <syscall>
  8026c1:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c4:	90                   	nop
}
  8026c5:	c9                   	leave  
  8026c6:	c3                   	ret    

008026c7 <chktst>:
void chktst(uint32 n)
{
  8026c7:	55                   	push   %ebp
  8026c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8026ca:	6a 00                	push   $0x0
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	ff 75 08             	pushl  0x8(%ebp)
  8026d5:	6a 22                	push   $0x22
  8026d7:	e8 17 fc ff ff       	call   8022f3 <syscall>
  8026dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8026df:	90                   	nop
}
  8026e0:	c9                   	leave  
  8026e1:	c3                   	ret    

008026e2 <inctst>:

void inctst()
{
  8026e2:	55                   	push   %ebp
  8026e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	6a 00                	push   $0x0
  8026ef:	6a 23                	push   $0x23
  8026f1:	e8 fd fb ff ff       	call   8022f3 <syscall>
  8026f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8026f9:	90                   	nop
}
  8026fa:	c9                   	leave  
  8026fb:	c3                   	ret    

008026fc <gettst>:
uint32 gettst()
{
  8026fc:	55                   	push   %ebp
  8026fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8026ff:	6a 00                	push   $0x0
  802701:	6a 00                	push   $0x0
  802703:	6a 00                	push   $0x0
  802705:	6a 00                	push   $0x0
  802707:	6a 00                	push   $0x0
  802709:	6a 24                	push   $0x24
  80270b:	e8 e3 fb ff ff       	call   8022f3 <syscall>
  802710:	83 c4 18             	add    $0x18,%esp
}
  802713:	c9                   	leave  
  802714:	c3                   	ret    

00802715 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802715:	55                   	push   %ebp
  802716:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802718:	6a 00                	push   $0x0
  80271a:	6a 00                	push   $0x0
  80271c:	6a 00                	push   $0x0
  80271e:	6a 00                	push   $0x0
  802720:	6a 00                	push   $0x0
  802722:	6a 25                	push   $0x25
  802724:	e8 ca fb ff ff       	call   8022f3 <syscall>
  802729:	83 c4 18             	add    $0x18,%esp
  80272c:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802731:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802736:	c9                   	leave  
  802737:	c3                   	ret    

00802738 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802738:	55                   	push   %ebp
  802739:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80273b:	8b 45 08             	mov    0x8(%ebp),%eax
  80273e:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802743:	6a 00                	push   $0x0
  802745:	6a 00                	push   $0x0
  802747:	6a 00                	push   $0x0
  802749:	6a 00                	push   $0x0
  80274b:	ff 75 08             	pushl  0x8(%ebp)
  80274e:	6a 26                	push   $0x26
  802750:	e8 9e fb ff ff       	call   8022f3 <syscall>
  802755:	83 c4 18             	add    $0x18,%esp
	return ;
  802758:	90                   	nop
}
  802759:	c9                   	leave  
  80275a:	c3                   	ret    

0080275b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80275b:	55                   	push   %ebp
  80275c:	89 e5                	mov    %esp,%ebp
  80275e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80275f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802762:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802765:	8b 55 0c             	mov    0xc(%ebp),%edx
  802768:	8b 45 08             	mov    0x8(%ebp),%eax
  80276b:	6a 00                	push   $0x0
  80276d:	53                   	push   %ebx
  80276e:	51                   	push   %ecx
  80276f:	52                   	push   %edx
  802770:	50                   	push   %eax
  802771:	6a 27                	push   $0x27
  802773:	e8 7b fb ff ff       	call   8022f3 <syscall>
  802778:	83 c4 18             	add    $0x18,%esp
}
  80277b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80277e:	c9                   	leave  
  80277f:	c3                   	ret    

00802780 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802780:	55                   	push   %ebp
  802781:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802783:	8b 55 0c             	mov    0xc(%ebp),%edx
  802786:	8b 45 08             	mov    0x8(%ebp),%eax
  802789:	6a 00                	push   $0x0
  80278b:	6a 00                	push   $0x0
  80278d:	6a 00                	push   $0x0
  80278f:	52                   	push   %edx
  802790:	50                   	push   %eax
  802791:	6a 28                	push   $0x28
  802793:	e8 5b fb ff ff       	call   8022f3 <syscall>
  802798:	83 c4 18             	add    $0x18,%esp
}
  80279b:	c9                   	leave  
  80279c:	c3                   	ret    

0080279d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80279d:	55                   	push   %ebp
  80279e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027a0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a9:	6a 00                	push   $0x0
  8027ab:	51                   	push   %ecx
  8027ac:	ff 75 10             	pushl  0x10(%ebp)
  8027af:	52                   	push   %edx
  8027b0:	50                   	push   %eax
  8027b1:	6a 29                	push   $0x29
  8027b3:	e8 3b fb ff ff       	call   8022f3 <syscall>
  8027b8:	83 c4 18             	add    $0x18,%esp
}
  8027bb:	c9                   	leave  
  8027bc:	c3                   	ret    

008027bd <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8027bd:	55                   	push   %ebp
  8027be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8027c0:	6a 00                	push   $0x0
  8027c2:	6a 00                	push   $0x0
  8027c4:	ff 75 10             	pushl  0x10(%ebp)
  8027c7:	ff 75 0c             	pushl  0xc(%ebp)
  8027ca:	ff 75 08             	pushl  0x8(%ebp)
  8027cd:	6a 12                	push   $0x12
  8027cf:	e8 1f fb ff ff       	call   8022f3 <syscall>
  8027d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8027d7:	90                   	nop
}
  8027d8:	c9                   	leave  
  8027d9:	c3                   	ret    

008027da <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8027da:	55                   	push   %ebp
  8027db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8027dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 00                	push   $0x0
  8027e7:	6a 00                	push   $0x0
  8027e9:	52                   	push   %edx
  8027ea:	50                   	push   %eax
  8027eb:	6a 2a                	push   $0x2a
  8027ed:	e8 01 fb ff ff       	call   8022f3 <syscall>
  8027f2:	83 c4 18             	add    $0x18,%esp
	return;
  8027f5:	90                   	nop
}
  8027f6:	c9                   	leave  
  8027f7:	c3                   	ret    

008027f8 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8027f8:	55                   	push   %ebp
  8027f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8027fb:	6a 00                	push   $0x0
  8027fd:	6a 00                	push   $0x0
  8027ff:	6a 00                	push   $0x0
  802801:	6a 00                	push   $0x0
  802803:	6a 00                	push   $0x0
  802805:	6a 2b                	push   $0x2b
  802807:	e8 e7 fa ff ff       	call   8022f3 <syscall>
  80280c:	83 c4 18             	add    $0x18,%esp
}
  80280f:	c9                   	leave  
  802810:	c3                   	ret    

00802811 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802811:	55                   	push   %ebp
  802812:	89 e5                	mov    %esp,%ebp
  802814:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802817:	83 ec 04             	sub    $0x4,%esp
  80281a:	68 2c 3c 80 00       	push   $0x803c2c
  80281f:	68 0a 01 00 00       	push   $0x10a
  802824:	68 3c 3c 80 00       	push   $0x803c3c
  802829:	e8 89 e1 ff ff       	call   8009b7 <_panic>

0080282e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80282e:	55                   	push   %ebp
  80282f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802831:	6a 00                	push   $0x0
  802833:	6a 00                	push   $0x0
  802835:	6a 00                	push   $0x0
  802837:	ff 75 0c             	pushl  0xc(%ebp)
  80283a:	ff 75 08             	pushl  0x8(%ebp)
  80283d:	6a 33                	push   $0x33
  80283f:	e8 af fa ff ff       	call   8022f3 <syscall>
  802844:	83 c4 18             	add    $0x18,%esp
	return;
  802847:	90                   	nop
}
  802848:	c9                   	leave  
  802849:	c3                   	ret    

0080284a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80284a:	55                   	push   %ebp
  80284b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80284d:	6a 00                	push   $0x0
  80284f:	6a 00                	push   $0x0
  802851:	6a 00                	push   $0x0
  802853:	ff 75 0c             	pushl  0xc(%ebp)
  802856:	ff 75 08             	pushl  0x8(%ebp)
  802859:	6a 34                	push   $0x34
  80285b:	e8 93 fa ff ff       	call   8022f3 <syscall>
  802860:	83 c4 18             	add    $0x18,%esp
	return ;
  802863:	90                   	nop
}
  802864:	c9                   	leave  
  802865:	c3                   	ret    

00802866 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802866:	55                   	push   %ebp
  802867:	89 e5                	mov    %esp,%ebp
  802869:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80286c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802873:	eb 36                	jmp    8028ab <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802875:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802878:	c1 e0 04             	shl    $0x4,%eax
  80287b:	05 60 40 80 00       	add    $0x804060,%eax
  802880:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802886:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802889:	c1 e0 04             	shl    $0x4,%eax
  80288c:	05 64 40 80 00       	add    $0x804064,%eax
  802891:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802897:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80289a:	c1 e0 04             	shl    $0x4,%eax
  80289d:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028a2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028a8:	ff 45 fc             	incl   -0x4(%ebp)
  8028ab:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8028af:	7e c4                	jle    802875 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8028b1:	90                   	nop
  8028b2:	c9                   	leave  
  8028b3:	c3                   	ret    

008028b4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8028b4:	55                   	push   %ebp
  8028b5:	89 e5                	mov    %esp,%ebp
  8028b7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8028ba:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8028c1:	eb 24                	jmp    8028e7 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8028c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c6:	c1 e0 04             	shl    $0x4,%eax
  8028c9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028ce:	8b 00                	mov    (%eax),%eax
  8028d0:	83 ec 04             	sub    $0x4,%esp
  8028d3:	50                   	push   %eax
  8028d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8028d7:	68 4c 3c 80 00       	push   $0x803c4c
  8028dc:	e8 a4 e3 ff ff       	call   800c85 <cprintf>
  8028e1:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8028e4:	ff 45 f4             	incl   -0xc(%ebp)
  8028e7:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8028eb:	7e d6                	jle    8028c3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8028ed:	90                   	nop
  8028ee:	c9                   	leave  
  8028ef:	c3                   	ret    

008028f0 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8028f0:	55                   	push   %ebp
  8028f1:	89 e5                	mov    %esp,%ebp
  8028f3:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8028f6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8028fa:	75 07                	jne    802903 <get_block_size+0x13>
			return 0;
  8028fc:	b8 00 00 00 00       	mov    $0x0,%eax
  802901:	eb 1c                	jmp    80291f <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802903:	8b 45 08             	mov    0x8(%ebp),%eax
  802906:	83 e8 0a             	sub    $0xa,%eax
  802909:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80290c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80290f:	8a 00                	mov    (%eax),%al
  802911:	0f b6 c0             	movzbl %al,%eax
  802914:	ba 01 00 00 00       	mov    $0x1,%edx
  802919:	88 c1                	mov    %al,%cl
  80291b:	d3 e2                	shl    %cl,%edx
  80291d:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80291f:	c9                   	leave  
  802920:	c3                   	ret    

00802921 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802921:	55                   	push   %ebp
  802922:	89 e5                	mov    %esp,%ebp
  802924:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802927:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80292b:	75 0a                	jne    802937 <alloc_block+0x16>
			return NULL;
  80292d:	b8 00 00 00 00       	mov    $0x0,%eax
  802932:	e9 b7 02 00 00       	jmp    802bee <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802937:	8b 45 08             	mov    0x8(%ebp),%eax
  80293a:	83 c0 0a             	add    $0xa,%eax
  80293d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802940:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802947:	eb 03                	jmp    80294c <alloc_block+0x2b>
		{
			target_level++;
  802949:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  80294c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80294f:	ba 01 00 00 00       	mov    $0x1,%edx
  802954:	88 c1                	mov    %al,%cl
  802956:	d3 e2                	shl    %cl,%edx
  802958:	89 d0                	mov    %edx,%eax
  80295a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80295d:	72 ea                	jb     802949 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80295f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802963:	7e 0a                	jle    80296f <alloc_block+0x4e>
			return NULL;
  802965:	b8 00 00 00 00       	mov    $0x0,%eax
  80296a:	e9 7f 02 00 00       	jmp    802bee <alloc_block+0x2cd>

		int current_level = target_level;
  80296f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802972:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802975:	eb 03                	jmp    80297a <alloc_block+0x59>
		{
			current_level++;
  802977:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80297a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80297e:	7f 11                	jg     802991 <alloc_block+0x70>
  802980:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802983:	c1 e0 04             	shl    $0x4,%eax
  802986:	05 60 40 80 00       	add    $0x804060,%eax
  80298b:	8b 00                	mov    (%eax),%eax
  80298d:	85 c0                	test   %eax,%eax
  80298f:	74 e6                	je     802977 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802991:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802995:	0f 8e 94 00 00 00    	jle    802a2f <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  80299b:	e8 09 f2 ff ff       	call   801ba9 <create_buddy_space>
  8029a0:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8029a3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029a7:	75 0a                	jne    8029b3 <alloc_block+0x92>
				return NULL;
  8029a9:	b8 00 00 00 00       	mov    $0x0,%eax
  8029ae:	e9 3b 02 00 00       	jmp    802bee <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8029b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029b6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8029b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029bc:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8029bf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8029c6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029ca:	75 14                	jne    8029e0 <alloc_block+0xbf>
  8029cc:	83 ec 04             	sub    $0x4,%esp
  8029cf:	68 5c 3c 80 00       	push   $0x803c5c
  8029d4:	6a 5b                	push   $0x5b
  8029d6:	68 7f 3c 80 00       	push   $0x803c7f
  8029db:	e8 d7 df ff ff       	call   8009b7 <_panic>
  8029e0:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8029e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e9:	89 50 02             	mov    %edx,0x2(%eax)
  8029ec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ef:	8b 40 02             	mov    0x2(%eax),%eax
  8029f2:	85 c0                	test   %eax,%eax
  8029f4:	74 0d                	je     802a03 <alloc_block+0xe2>
  8029f6:	a1 10 41 80 00       	mov    0x804110,%eax
  8029fb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029fe:	89 50 06             	mov    %edx,0x6(%eax)
  802a01:	eb 08                	jmp    802a0b <alloc_block+0xea>
  802a03:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a06:	a3 14 41 80 00       	mov    %eax,0x804114
  802a0b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a0e:	a3 10 41 80 00       	mov    %eax,0x804110
  802a13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a16:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a1d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802a22:	40                   	inc    %eax
  802a23:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802a28:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802a2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a32:	c1 e0 04             	shl    $0x4,%eax
  802a35:	05 60 40 80 00       	add    $0x804060,%eax
  802a3a:	8b 00                	mov    (%eax),%eax
  802a3c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802a3f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802a43:	75 14                	jne    802a59 <alloc_block+0x138>
  802a45:	83 ec 04             	sub    $0x4,%esp
  802a48:	68 97 3c 80 00       	push   $0x803c97
  802a4d:	6a 60                	push   $0x60
  802a4f:	68 7f 3c 80 00       	push   $0x803c7f
  802a54:	e8 5e df ff ff       	call   8009b7 <_panic>
  802a59:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a5c:	8b 40 02             	mov    0x2(%eax),%eax
  802a5f:	85 c0                	test   %eax,%eax
  802a61:	74 11                	je     802a74 <alloc_block+0x153>
  802a63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a66:	8b 40 02             	mov    0x2(%eax),%eax
  802a69:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802a6c:	8b 52 06             	mov    0x6(%edx),%edx
  802a6f:	89 50 06             	mov    %edx,0x6(%eax)
  802a72:	eb 14                	jmp    802a88 <alloc_block+0x167>
  802a74:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a77:	8b 40 06             	mov    0x6(%eax),%eax
  802a7a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a7d:	c1 e2 04             	shl    $0x4,%edx
  802a80:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802a86:	89 02                	mov    %eax,(%edx)
  802a88:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a8b:	8b 40 06             	mov    0x6(%eax),%eax
  802a8e:	85 c0                	test   %eax,%eax
  802a90:	74 11                	je     802aa3 <alloc_block+0x182>
  802a92:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a95:	8b 40 06             	mov    0x6(%eax),%eax
  802a98:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802a9b:	8b 52 02             	mov    0x2(%edx),%edx
  802a9e:	89 50 02             	mov    %edx,0x2(%eax)
  802aa1:	eb 14                	jmp    802ab7 <alloc_block+0x196>
  802aa3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aa6:	8b 40 02             	mov    0x2(%eax),%eax
  802aa9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802aac:	c1 e2 04             	shl    $0x4,%edx
  802aaf:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802ab5:	89 02                	mov    %eax,(%edx)
  802ab7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aba:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ac1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ac4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802acb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ace:	c1 e0 04             	shl    $0x4,%eax
  802ad1:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ad6:	8b 00                	mov    (%eax),%eax
  802ad8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802adb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ade:	c1 e0 04             	shl    $0x4,%eax
  802ae1:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ae6:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802ae8:	e9 de 00 00 00       	jmp    802bcb <alloc_block+0x2aa>
		{
			current_level--;
  802aed:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802af0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802af3:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802af6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af9:	ba 01 00 00 00       	mov    $0x1,%edx
  802afe:	88 c1                	mov    %al,%cl
  802b00:	d3 e2                	shl    %cl,%edx
  802b02:	89 d0                	mov    %edx,%eax
  802b04:	89 c2                	mov    %eax,%edx
  802b06:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b09:	01 d0                	add    %edx,%eax
  802b0b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802b0e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b11:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802b14:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b17:	88 c2                	mov    %al,%dl
  802b19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b1c:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802b1e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b21:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802b25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b28:	88 c2                	mov    %al,%dl
  802b2a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b2d:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802b2f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b32:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802b36:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b3a:	75 14                	jne    802b50 <alloc_block+0x22f>
  802b3c:	83 ec 04             	sub    $0x4,%esp
  802b3f:	68 5c 3c 80 00       	push   $0x803c5c
  802b44:	6a 70                	push   $0x70
  802b46:	68 7f 3c 80 00       	push   $0x803c7f
  802b4b:	e8 67 de ff ff       	call   8009b7 <_panic>
  802b50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b53:	c1 e0 04             	shl    $0x4,%eax
  802b56:	05 60 40 80 00       	add    $0x804060,%eax
  802b5b:	8b 10                	mov    (%eax),%edx
  802b5d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b60:	89 50 02             	mov    %edx,0x2(%eax)
  802b63:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b66:	8b 40 02             	mov    0x2(%eax),%eax
  802b69:	85 c0                	test   %eax,%eax
  802b6b:	74 15                	je     802b82 <alloc_block+0x261>
  802b6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b70:	c1 e0 04             	shl    $0x4,%eax
  802b73:	05 60 40 80 00       	add    $0x804060,%eax
  802b78:	8b 00                	mov    (%eax),%eax
  802b7a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b7d:	89 50 06             	mov    %edx,0x6(%eax)
  802b80:	eb 11                	jmp    802b93 <alloc_block+0x272>
  802b82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b85:	c1 e0 04             	shl    $0x4,%eax
  802b88:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b8e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b91:	89 02                	mov    %eax,(%edx)
  802b93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b96:	c1 e0 04             	shl    $0x4,%eax
  802b99:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b9f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba2:	89 02                	mov    %eax,(%edx)
  802ba4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb1:	c1 e0 04             	shl    $0x4,%eax
  802bb4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bb9:	8b 00                	mov    (%eax),%eax
  802bbb:	8d 50 01             	lea    0x1(%eax),%edx
  802bbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc1:	c1 e0 04             	shl    $0x4,%eax
  802bc4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bc9:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802bcb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bce:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bd1:	0f 8f 16 ff ff ff    	jg     802aed <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802bd7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bda:	88 c2                	mov    %al,%dl
  802bdc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bdf:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802be1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802be4:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802be8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802beb:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802bee:	c9                   	leave  
  802bef:	c3                   	ret    

00802bf0 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802bf0:	55                   	push   %ebp
  802bf1:	89 e5                	mov    %esp,%ebp
  802bf3:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802bf6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bfa:	0f 84 6e 03 00 00    	je     802f6e <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802c00:	8b 45 08             	mov    0x8(%ebp),%eax
  802c03:	83 e8 0a             	sub    $0xa,%eax
  802c06:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802c09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c0c:	8a 40 01             	mov    0x1(%eax),%al
  802c0f:	84 c0                	test   %al,%al
  802c11:	0f 85 5a 03 00 00    	jne    802f71 <free_block+0x381>
			return;

		int current_level = block->level;
  802c17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c1a:	8a 00                	mov    (%eax),%al
  802c1c:	0f b6 c0             	movzbl %al,%eax
  802c1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802c22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c25:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802c29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c2c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802c2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c32:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802c35:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c38:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c3d:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802c40:	e9 34 01 00 00       	jmp    802d79 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802c45:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c48:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802c4b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802c4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c51:	ba 01 00 00 00       	mov    $0x1,%edx
  802c56:	88 c1                	mov    %al,%cl
  802c58:	d3 e2                	shl    %cl,%edx
  802c5a:	89 d0                	mov    %edx,%eax
  802c5c:	33 45 e0             	xor    -0x20(%ebp),%eax
  802c5f:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802c62:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802c65:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c68:	01 d0                	add    %edx,%eax
  802c6a:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802c6d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c70:	05 00 10 00 00       	add    $0x1000,%eax
  802c75:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802c78:	0f 86 07 01 00 00    	jbe    802d85 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802c7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c81:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802c84:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c87:	8a 40 01             	mov    0x1(%eax),%al
  802c8a:	84 c0                	test   %al,%al
  802c8c:	0f 84 f4 00 00 00    	je     802d86 <free_block+0x196>
  802c92:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c95:	8a 00                	mov    (%eax),%al
  802c97:	0f b6 c0             	movzbl %al,%eax
  802c9a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802c9d:	0f 85 e3 00 00 00    	jne    802d86 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802ca3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802ca7:	75 17                	jne    802cc0 <free_block+0xd0>
  802ca9:	83 ec 04             	sub    $0x4,%esp
  802cac:	68 97 3c 80 00       	push   $0x803c97
  802cb1:	68 9f 00 00 00       	push   $0x9f
  802cb6:	68 7f 3c 80 00       	push   $0x803c7f
  802cbb:	e8 f7 dc ff ff       	call   8009b7 <_panic>
  802cc0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc3:	8b 40 02             	mov    0x2(%eax),%eax
  802cc6:	85 c0                	test   %eax,%eax
  802cc8:	74 11                	je     802cdb <free_block+0xeb>
  802cca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ccd:	8b 40 02             	mov    0x2(%eax),%eax
  802cd0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802cd3:	8b 52 06             	mov    0x6(%edx),%edx
  802cd6:	89 50 06             	mov    %edx,0x6(%eax)
  802cd9:	eb 14                	jmp    802cef <free_block+0xff>
  802cdb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cde:	8b 40 06             	mov    0x6(%eax),%eax
  802ce1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ce4:	c1 e2 04             	shl    $0x4,%edx
  802ce7:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802ced:	89 02                	mov    %eax,(%edx)
  802cef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cf2:	8b 40 06             	mov    0x6(%eax),%eax
  802cf5:	85 c0                	test   %eax,%eax
  802cf7:	74 11                	je     802d0a <free_block+0x11a>
  802cf9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cfc:	8b 40 06             	mov    0x6(%eax),%eax
  802cff:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d02:	8b 52 02             	mov    0x2(%edx),%edx
  802d05:	89 50 02             	mov    %edx,0x2(%eax)
  802d08:	eb 14                	jmp    802d1e <free_block+0x12e>
  802d0a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d0d:	8b 40 02             	mov    0x2(%eax),%eax
  802d10:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d13:	c1 e2 04             	shl    $0x4,%edx
  802d16:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d1c:	89 02                	mov    %eax,(%edx)
  802d1e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d21:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d28:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d2b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d35:	c1 e0 04             	shl    $0x4,%eax
  802d38:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d3d:	8b 00                	mov    (%eax),%eax
  802d3f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d42:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d45:	c1 e0 04             	shl    $0x4,%eax
  802d48:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d4d:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802d4f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d55:	39 c2                	cmp    %eax,%edx
  802d57:	73 06                	jae    802d5f <free_block+0x16f>
				{
					block = buddy;
  802d59:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d5c:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802d5f:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802d62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d65:	88 c2                	mov    %al,%dl
  802d67:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d6a:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802d6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d6f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802d73:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d76:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802d79:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802d7d:	0f 8e c2 fe ff ff    	jle    802c45 <free_block+0x55>
  802d83:	eb 01                	jmp    802d86 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802d85:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802d86:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802d8a:	0f 85 44 01 00 00    	jne    802ed4 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802d90:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d93:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802d96:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802d99:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d9c:	80 f4 08             	xor    $0x8,%ah
  802d9f:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802da2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802da5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802da8:	01 d0                	add    %edx,%eax
  802daa:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802dad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db0:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802db3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802db6:	8a 40 01             	mov    0x1(%eax),%al
  802db9:	84 c0                	test   %al,%al
  802dbb:	0f 84 a9 00 00 00    	je     802e6a <free_block+0x27a>
  802dc1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dc4:	8a 00                	mov    (%eax),%al
  802dc6:	3c 0b                	cmp    $0xb,%al
  802dc8:	0f 85 9c 00 00 00    	jne    802e6a <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802dce:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802dd2:	75 17                	jne    802deb <free_block+0x1fb>
  802dd4:	83 ec 04             	sub    $0x4,%esp
  802dd7:	68 97 3c 80 00       	push   $0x803c97
  802ddc:	68 bb 00 00 00       	push   $0xbb
  802de1:	68 7f 3c 80 00       	push   $0x803c7f
  802de6:	e8 cc db ff ff       	call   8009b7 <_panic>
  802deb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dee:	8b 40 02             	mov    0x2(%eax),%eax
  802df1:	85 c0                	test   %eax,%eax
  802df3:	74 11                	je     802e06 <free_block+0x216>
  802df5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802df8:	8b 40 02             	mov    0x2(%eax),%eax
  802dfb:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802dfe:	8b 52 06             	mov    0x6(%edx),%edx
  802e01:	89 50 06             	mov    %edx,0x6(%eax)
  802e04:	eb 0b                	jmp    802e11 <free_block+0x221>
  802e06:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e09:	8b 40 06             	mov    0x6(%eax),%eax
  802e0c:	a3 14 41 80 00       	mov    %eax,0x804114
  802e11:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e14:	8b 40 06             	mov    0x6(%eax),%eax
  802e17:	85 c0                	test   %eax,%eax
  802e19:	74 11                	je     802e2c <free_block+0x23c>
  802e1b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e1e:	8b 40 06             	mov    0x6(%eax),%eax
  802e21:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e24:	8b 52 02             	mov    0x2(%edx),%edx
  802e27:	89 50 02             	mov    %edx,0x2(%eax)
  802e2a:	eb 0b                	jmp    802e37 <free_block+0x247>
  802e2c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e2f:	8b 40 02             	mov    0x2(%eax),%eax
  802e32:	a3 10 41 80 00       	mov    %eax,0x804110
  802e37:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e3a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e41:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e44:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e4b:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802e50:	48                   	dec    %eax
  802e51:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802e56:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e59:	83 ec 0c             	sub    $0xc,%esp
  802e5c:	50                   	push   %eax
  802e5d:	e8 11 ee ff ff       	call   801c73 <delete_buddy_space>
  802e62:	83 c4 10             	add    $0x10,%esp
  802e65:	e9 08 01 00 00       	jmp    802f72 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802e6a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e6e:	75 17                	jne    802e87 <free_block+0x297>
  802e70:	83 ec 04             	sub    $0x4,%esp
  802e73:	68 b8 3c 80 00       	push   $0x803cb8
  802e78:	68 c0 00 00 00       	push   $0xc0
  802e7d:	68 7f 3c 80 00       	push   $0x803c7f
  802e82:	e8 30 db ff ff       	call   8009b7 <_panic>
  802e87:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802e8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e90:	89 50 06             	mov    %edx,0x6(%eax)
  802e93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e96:	8b 40 06             	mov    0x6(%eax),%eax
  802e99:	85 c0                	test   %eax,%eax
  802e9b:	74 0d                	je     802eaa <free_block+0x2ba>
  802e9d:	a1 14 41 80 00       	mov    0x804114,%eax
  802ea2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ea5:	89 50 02             	mov    %edx,0x2(%eax)
  802ea8:	eb 08                	jmp    802eb2 <free_block+0x2c2>
  802eaa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ead:	a3 10 41 80 00       	mov    %eax,0x804110
  802eb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb5:	a3 14 41 80 00       	mov    %eax,0x804114
  802eba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ebd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ec4:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802ec9:	40                   	inc    %eax
  802eca:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802ecf:	e9 9e 00 00 00       	jmp    802f72 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802ed4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802ed8:	75 17                	jne    802ef1 <free_block+0x301>
  802eda:	83 ec 04             	sub    $0x4,%esp
  802edd:	68 b8 3c 80 00       	push   $0x803cb8
  802ee2:	68 c5 00 00 00       	push   $0xc5
  802ee7:	68 7f 3c 80 00       	push   $0x803c7f
  802eec:	e8 c6 da ff ff       	call   8009b7 <_panic>
  802ef1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ef4:	c1 e0 04             	shl    $0x4,%eax
  802ef7:	05 64 40 80 00       	add    $0x804064,%eax
  802efc:	8b 10                	mov    (%eax),%edx
  802efe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f01:	89 50 06             	mov    %edx,0x6(%eax)
  802f04:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f07:	8b 40 06             	mov    0x6(%eax),%eax
  802f0a:	85 c0                	test   %eax,%eax
  802f0c:	74 15                	je     802f23 <free_block+0x333>
  802f0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f11:	c1 e0 04             	shl    $0x4,%eax
  802f14:	05 64 40 80 00       	add    $0x804064,%eax
  802f19:	8b 00                	mov    (%eax),%eax
  802f1b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f1e:	89 50 02             	mov    %edx,0x2(%eax)
  802f21:	eb 11                	jmp    802f34 <free_block+0x344>
  802f23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f26:	c1 e0 04             	shl    $0x4,%eax
  802f29:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802f2f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f32:	89 02                	mov    %eax,(%edx)
  802f34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f37:	c1 e0 04             	shl    $0x4,%eax
  802f3a:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802f40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f43:	89 02                	mov    %eax,(%edx)
  802f45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f48:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f52:	c1 e0 04             	shl    $0x4,%eax
  802f55:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f5a:	8b 00                	mov    (%eax),%eax
  802f5c:	8d 50 01             	lea    0x1(%eax),%edx
  802f5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f62:	c1 e0 04             	shl    $0x4,%eax
  802f65:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f6a:	89 10                	mov    %edx,(%eax)
  802f6c:	eb 04                	jmp    802f72 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802f6e:	90                   	nop
  802f6f:	eb 01                	jmp    802f72 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802f71:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802f72:	c9                   	leave  
  802f73:	c3                   	ret    

00802f74 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802f74:	55                   	push   %ebp
  802f75:	89 e5                	mov    %esp,%ebp
  802f77:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802f7a:	83 ec 04             	sub    $0x4,%esp
  802f7d:	68 dc 3c 80 00       	push   $0x803cdc
  802f82:	68 d6 00 00 00       	push   $0xd6
  802f87:	68 7f 3c 80 00       	push   $0x803c7f
  802f8c:	e8 26 da ff ff       	call   8009b7 <_panic>
  802f91:	66 90                	xchg   %ax,%ax
  802f93:	90                   	nop

00802f94 <__udivdi3>:
  802f94:	55                   	push   %ebp
  802f95:	57                   	push   %edi
  802f96:	56                   	push   %esi
  802f97:	53                   	push   %ebx
  802f98:	83 ec 1c             	sub    $0x1c,%esp
  802f9b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802f9f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802fa3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fa7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802fab:	89 ca                	mov    %ecx,%edx
  802fad:	89 f8                	mov    %edi,%eax
  802faf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802fb3:	85 f6                	test   %esi,%esi
  802fb5:	75 2d                	jne    802fe4 <__udivdi3+0x50>
  802fb7:	39 cf                	cmp    %ecx,%edi
  802fb9:	77 65                	ja     803020 <__udivdi3+0x8c>
  802fbb:	89 fd                	mov    %edi,%ebp
  802fbd:	85 ff                	test   %edi,%edi
  802fbf:	75 0b                	jne    802fcc <__udivdi3+0x38>
  802fc1:	b8 01 00 00 00       	mov    $0x1,%eax
  802fc6:	31 d2                	xor    %edx,%edx
  802fc8:	f7 f7                	div    %edi
  802fca:	89 c5                	mov    %eax,%ebp
  802fcc:	31 d2                	xor    %edx,%edx
  802fce:	89 c8                	mov    %ecx,%eax
  802fd0:	f7 f5                	div    %ebp
  802fd2:	89 c1                	mov    %eax,%ecx
  802fd4:	89 d8                	mov    %ebx,%eax
  802fd6:	f7 f5                	div    %ebp
  802fd8:	89 cf                	mov    %ecx,%edi
  802fda:	89 fa                	mov    %edi,%edx
  802fdc:	83 c4 1c             	add    $0x1c,%esp
  802fdf:	5b                   	pop    %ebx
  802fe0:	5e                   	pop    %esi
  802fe1:	5f                   	pop    %edi
  802fe2:	5d                   	pop    %ebp
  802fe3:	c3                   	ret    
  802fe4:	39 ce                	cmp    %ecx,%esi
  802fe6:	77 28                	ja     803010 <__udivdi3+0x7c>
  802fe8:	0f bd fe             	bsr    %esi,%edi
  802feb:	83 f7 1f             	xor    $0x1f,%edi
  802fee:	75 40                	jne    803030 <__udivdi3+0x9c>
  802ff0:	39 ce                	cmp    %ecx,%esi
  802ff2:	72 0a                	jb     802ffe <__udivdi3+0x6a>
  802ff4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802ff8:	0f 87 9e 00 00 00    	ja     80309c <__udivdi3+0x108>
  802ffe:	b8 01 00 00 00       	mov    $0x1,%eax
  803003:	89 fa                	mov    %edi,%edx
  803005:	83 c4 1c             	add    $0x1c,%esp
  803008:	5b                   	pop    %ebx
  803009:	5e                   	pop    %esi
  80300a:	5f                   	pop    %edi
  80300b:	5d                   	pop    %ebp
  80300c:	c3                   	ret    
  80300d:	8d 76 00             	lea    0x0(%esi),%esi
  803010:	31 ff                	xor    %edi,%edi
  803012:	31 c0                	xor    %eax,%eax
  803014:	89 fa                	mov    %edi,%edx
  803016:	83 c4 1c             	add    $0x1c,%esp
  803019:	5b                   	pop    %ebx
  80301a:	5e                   	pop    %esi
  80301b:	5f                   	pop    %edi
  80301c:	5d                   	pop    %ebp
  80301d:	c3                   	ret    
  80301e:	66 90                	xchg   %ax,%ax
  803020:	89 d8                	mov    %ebx,%eax
  803022:	f7 f7                	div    %edi
  803024:	31 ff                	xor    %edi,%edi
  803026:	89 fa                	mov    %edi,%edx
  803028:	83 c4 1c             	add    $0x1c,%esp
  80302b:	5b                   	pop    %ebx
  80302c:	5e                   	pop    %esi
  80302d:	5f                   	pop    %edi
  80302e:	5d                   	pop    %ebp
  80302f:	c3                   	ret    
  803030:	bd 20 00 00 00       	mov    $0x20,%ebp
  803035:	89 eb                	mov    %ebp,%ebx
  803037:	29 fb                	sub    %edi,%ebx
  803039:	89 f9                	mov    %edi,%ecx
  80303b:	d3 e6                	shl    %cl,%esi
  80303d:	89 c5                	mov    %eax,%ebp
  80303f:	88 d9                	mov    %bl,%cl
  803041:	d3 ed                	shr    %cl,%ebp
  803043:	89 e9                	mov    %ebp,%ecx
  803045:	09 f1                	or     %esi,%ecx
  803047:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80304b:	89 f9                	mov    %edi,%ecx
  80304d:	d3 e0                	shl    %cl,%eax
  80304f:	89 c5                	mov    %eax,%ebp
  803051:	89 d6                	mov    %edx,%esi
  803053:	88 d9                	mov    %bl,%cl
  803055:	d3 ee                	shr    %cl,%esi
  803057:	89 f9                	mov    %edi,%ecx
  803059:	d3 e2                	shl    %cl,%edx
  80305b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80305f:	88 d9                	mov    %bl,%cl
  803061:	d3 e8                	shr    %cl,%eax
  803063:	09 c2                	or     %eax,%edx
  803065:	89 d0                	mov    %edx,%eax
  803067:	89 f2                	mov    %esi,%edx
  803069:	f7 74 24 0c          	divl   0xc(%esp)
  80306d:	89 d6                	mov    %edx,%esi
  80306f:	89 c3                	mov    %eax,%ebx
  803071:	f7 e5                	mul    %ebp
  803073:	39 d6                	cmp    %edx,%esi
  803075:	72 19                	jb     803090 <__udivdi3+0xfc>
  803077:	74 0b                	je     803084 <__udivdi3+0xf0>
  803079:	89 d8                	mov    %ebx,%eax
  80307b:	31 ff                	xor    %edi,%edi
  80307d:	e9 58 ff ff ff       	jmp    802fda <__udivdi3+0x46>
  803082:	66 90                	xchg   %ax,%ax
  803084:	8b 54 24 08          	mov    0x8(%esp),%edx
  803088:	89 f9                	mov    %edi,%ecx
  80308a:	d3 e2                	shl    %cl,%edx
  80308c:	39 c2                	cmp    %eax,%edx
  80308e:	73 e9                	jae    803079 <__udivdi3+0xe5>
  803090:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803093:	31 ff                	xor    %edi,%edi
  803095:	e9 40 ff ff ff       	jmp    802fda <__udivdi3+0x46>
  80309a:	66 90                	xchg   %ax,%ax
  80309c:	31 c0                	xor    %eax,%eax
  80309e:	e9 37 ff ff ff       	jmp    802fda <__udivdi3+0x46>
  8030a3:	90                   	nop

008030a4 <__umoddi3>:
  8030a4:	55                   	push   %ebp
  8030a5:	57                   	push   %edi
  8030a6:	56                   	push   %esi
  8030a7:	53                   	push   %ebx
  8030a8:	83 ec 1c             	sub    $0x1c,%esp
  8030ab:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8030af:	8b 74 24 34          	mov    0x34(%esp),%esi
  8030b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030b7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8030bb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8030bf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8030c3:	89 f3                	mov    %esi,%ebx
  8030c5:	89 fa                	mov    %edi,%edx
  8030c7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8030cb:	89 34 24             	mov    %esi,(%esp)
  8030ce:	85 c0                	test   %eax,%eax
  8030d0:	75 1a                	jne    8030ec <__umoddi3+0x48>
  8030d2:	39 f7                	cmp    %esi,%edi
  8030d4:	0f 86 a2 00 00 00    	jbe    80317c <__umoddi3+0xd8>
  8030da:	89 c8                	mov    %ecx,%eax
  8030dc:	89 f2                	mov    %esi,%edx
  8030de:	f7 f7                	div    %edi
  8030e0:	89 d0                	mov    %edx,%eax
  8030e2:	31 d2                	xor    %edx,%edx
  8030e4:	83 c4 1c             	add    $0x1c,%esp
  8030e7:	5b                   	pop    %ebx
  8030e8:	5e                   	pop    %esi
  8030e9:	5f                   	pop    %edi
  8030ea:	5d                   	pop    %ebp
  8030eb:	c3                   	ret    
  8030ec:	39 f0                	cmp    %esi,%eax
  8030ee:	0f 87 ac 00 00 00    	ja     8031a0 <__umoddi3+0xfc>
  8030f4:	0f bd e8             	bsr    %eax,%ebp
  8030f7:	83 f5 1f             	xor    $0x1f,%ebp
  8030fa:	0f 84 ac 00 00 00    	je     8031ac <__umoddi3+0x108>
  803100:	bf 20 00 00 00       	mov    $0x20,%edi
  803105:	29 ef                	sub    %ebp,%edi
  803107:	89 fe                	mov    %edi,%esi
  803109:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80310d:	89 e9                	mov    %ebp,%ecx
  80310f:	d3 e0                	shl    %cl,%eax
  803111:	89 d7                	mov    %edx,%edi
  803113:	89 f1                	mov    %esi,%ecx
  803115:	d3 ef                	shr    %cl,%edi
  803117:	09 c7                	or     %eax,%edi
  803119:	89 e9                	mov    %ebp,%ecx
  80311b:	d3 e2                	shl    %cl,%edx
  80311d:	89 14 24             	mov    %edx,(%esp)
  803120:	89 d8                	mov    %ebx,%eax
  803122:	d3 e0                	shl    %cl,%eax
  803124:	89 c2                	mov    %eax,%edx
  803126:	8b 44 24 08          	mov    0x8(%esp),%eax
  80312a:	d3 e0                	shl    %cl,%eax
  80312c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803130:	8b 44 24 08          	mov    0x8(%esp),%eax
  803134:	89 f1                	mov    %esi,%ecx
  803136:	d3 e8                	shr    %cl,%eax
  803138:	09 d0                	or     %edx,%eax
  80313a:	d3 eb                	shr    %cl,%ebx
  80313c:	89 da                	mov    %ebx,%edx
  80313e:	f7 f7                	div    %edi
  803140:	89 d3                	mov    %edx,%ebx
  803142:	f7 24 24             	mull   (%esp)
  803145:	89 c6                	mov    %eax,%esi
  803147:	89 d1                	mov    %edx,%ecx
  803149:	39 d3                	cmp    %edx,%ebx
  80314b:	0f 82 87 00 00 00    	jb     8031d8 <__umoddi3+0x134>
  803151:	0f 84 91 00 00 00    	je     8031e8 <__umoddi3+0x144>
  803157:	8b 54 24 04          	mov    0x4(%esp),%edx
  80315b:	29 f2                	sub    %esi,%edx
  80315d:	19 cb                	sbb    %ecx,%ebx
  80315f:	89 d8                	mov    %ebx,%eax
  803161:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803165:	d3 e0                	shl    %cl,%eax
  803167:	89 e9                	mov    %ebp,%ecx
  803169:	d3 ea                	shr    %cl,%edx
  80316b:	09 d0                	or     %edx,%eax
  80316d:	89 e9                	mov    %ebp,%ecx
  80316f:	d3 eb                	shr    %cl,%ebx
  803171:	89 da                	mov    %ebx,%edx
  803173:	83 c4 1c             	add    $0x1c,%esp
  803176:	5b                   	pop    %ebx
  803177:	5e                   	pop    %esi
  803178:	5f                   	pop    %edi
  803179:	5d                   	pop    %ebp
  80317a:	c3                   	ret    
  80317b:	90                   	nop
  80317c:	89 fd                	mov    %edi,%ebp
  80317e:	85 ff                	test   %edi,%edi
  803180:	75 0b                	jne    80318d <__umoddi3+0xe9>
  803182:	b8 01 00 00 00       	mov    $0x1,%eax
  803187:	31 d2                	xor    %edx,%edx
  803189:	f7 f7                	div    %edi
  80318b:	89 c5                	mov    %eax,%ebp
  80318d:	89 f0                	mov    %esi,%eax
  80318f:	31 d2                	xor    %edx,%edx
  803191:	f7 f5                	div    %ebp
  803193:	89 c8                	mov    %ecx,%eax
  803195:	f7 f5                	div    %ebp
  803197:	89 d0                	mov    %edx,%eax
  803199:	e9 44 ff ff ff       	jmp    8030e2 <__umoddi3+0x3e>
  80319e:	66 90                	xchg   %ax,%ax
  8031a0:	89 c8                	mov    %ecx,%eax
  8031a2:	89 f2                	mov    %esi,%edx
  8031a4:	83 c4 1c             	add    $0x1c,%esp
  8031a7:	5b                   	pop    %ebx
  8031a8:	5e                   	pop    %esi
  8031a9:	5f                   	pop    %edi
  8031aa:	5d                   	pop    %ebp
  8031ab:	c3                   	ret    
  8031ac:	3b 04 24             	cmp    (%esp),%eax
  8031af:	72 06                	jb     8031b7 <__umoddi3+0x113>
  8031b1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8031b5:	77 0f                	ja     8031c6 <__umoddi3+0x122>
  8031b7:	89 f2                	mov    %esi,%edx
  8031b9:	29 f9                	sub    %edi,%ecx
  8031bb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8031bf:	89 14 24             	mov    %edx,(%esp)
  8031c2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031c6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8031ca:	8b 14 24             	mov    (%esp),%edx
  8031cd:	83 c4 1c             	add    $0x1c,%esp
  8031d0:	5b                   	pop    %ebx
  8031d1:	5e                   	pop    %esi
  8031d2:	5f                   	pop    %edi
  8031d3:	5d                   	pop    %ebp
  8031d4:	c3                   	ret    
  8031d5:	8d 76 00             	lea    0x0(%esi),%esi
  8031d8:	2b 04 24             	sub    (%esp),%eax
  8031db:	19 fa                	sbb    %edi,%edx
  8031dd:	89 d1                	mov    %edx,%ecx
  8031df:	89 c6                	mov    %eax,%esi
  8031e1:	e9 71 ff ff ff       	jmp    803157 <__umoddi3+0xb3>
  8031e6:	66 90                	xchg   %ax,%ax
  8031e8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8031ec:	72 ea                	jb     8031d8 <__umoddi3+0x134>
  8031ee:	89 d9                	mov    %ebx,%ecx
  8031f0:	e9 62 ff ff ff       	jmp    803157 <__umoddi3+0xb3>
