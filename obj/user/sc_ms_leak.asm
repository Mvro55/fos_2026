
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
  80004b:	e8 b1 1c 00 00       	call   801d01 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 a0 2b 80 00       	push   $0x802ba0
  800058:	e8 28 0c 00 00       	call   800c85 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 a2 2b 80 00       	push   $0x802ba2
  800068:	e8 18 0c 00 00       	call   800c85 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 b8 2b 80 00       	push   $0x802bb8
  800078:	e8 08 0c 00 00       	call   800c85 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 a2 2b 80 00       	push   $0x802ba2
  800088:	e8 f8 0b 00 00       	call   800c85 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 a0 2b 80 00       	push   $0x802ba0
  800098:	e8 e8 0b 00 00       	call   800c85 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 100000;
  8000a0:	c7 45 ec a0 86 01 00 	movl   $0x186a0,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 d0 2b 80 00       	push   $0x802bd0
  8000b2:	e8 ce 0b 00 00       	call   800c85 <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 f4 2b 80 00       	push   $0x802bf4
  8000c2:	e8 be 0b 00 00       	call   800c85 <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 16 2c 80 00       	push   $0x802c16
  8000d2:	e8 ae 0b 00 00       	call   800c85 <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 24 2c 80 00       	push   $0x802c24
  8000e2:	e8 9e 0b 00 00       	call   800c85 <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 33 2c 80 00       	push   $0x802c33
  8000f2:	e8 8e 0b 00 00       	call   800c85 <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 43 2c 80 00       	push   $0x802c43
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
  80013d:	e8 d9 1b 00 00       	call   801d1b <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800142:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800145:	c1 e0 02             	shl    $0x2,%eax
  800148:	83 ec 0c             	sub    $0xc,%esp
  80014b:	50                   	push   %eax
  80014c:	e8 8c 1a 00 00       	call   801bdd <malloc>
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
  8001c7:	e8 35 1b 00 00       	call   801d01 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001cc:	83 ec 0c             	sub    $0xc,%esp
  8001cf:	68 4c 2c 80 00       	push   $0x802c4c
  8001d4:	e8 ac 0a 00 00       	call   800c85 <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001dc:	e8 3a 1b 00 00       	call   801d1b <sys_unlock_cons>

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
  8001fe:	68 80 2c 80 00       	push   $0x802c80
  800203:	6a 4e                	push   $0x4e
  800205:	68 a2 2c 80 00       	push   $0x802ca2
  80020a:	e8 a8 07 00 00       	call   8009b7 <_panic>
		else
		{
			sys_lock_cons();
  80020f:	e8 ed 1a 00 00       	call   801d01 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800214:	83 ec 0c             	sub    $0xc,%esp
  800217:	68 b4 2c 80 00       	push   $0x802cb4
  80021c:	e8 64 0a 00 00       	call   800c85 <cprintf>
  800221:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 e8 2c 80 00       	push   $0x802ce8
  80022c:	e8 54 0a 00 00       	call   800c85 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 1c 2d 80 00       	push   $0x802d1c
  80023c:	e8 44 0a 00 00       	call   800c85 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800244:	e8 d2 1a 00 00       	call   801d1b <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800249:	e8 b3 1a 00 00       	call   801d01 <sys_lock_cons>
		Chose = 0 ;
  80024e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800252:	eb 3e                	jmp    800292 <_main+0x25a>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800254:	83 ec 0c             	sub    $0xc,%esp
  800257:	68 4e 2d 80 00       	push   $0x802d4e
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
  80029e:	e8 78 1a 00 00       	call   801d1b <sys_unlock_cons>

	} while (Chose == 'y');
  8002a3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a7:	0f 84 9b fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002ad:	e8 cf 1d 00 00       	call   802081 <inctst>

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
  800444:	68 a0 2b 80 00       	push   $0x802ba0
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
  800466:	68 6c 2d 80 00       	push   $0x802d6c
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
  800494:	68 71 2d 80 00       	push   $0x802d71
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
  80053a:	e8 9e 16 00 00       	call   801bdd <malloc>
  80053f:	83 c4 10             	add    $0x10,%esp
  800542:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800545:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800548:	c1 e0 02             	shl    $0x2,%eax
  80054b:	83 ec 0c             	sub    $0xc,%esp
  80054e:	50                   	push   %eax
  80054f:	e8 89 16 00 00       	call   801bdd <malloc>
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
  80070d:	e8 37 17 00 00       	call   801e49 <sys_cputc>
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
  80071e:	e8 c5 15 00 00       	call   801ce8 <sys_cgetc>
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
  800747:	e8 2d 18 00 00       	call   801f79 <sys_getenvindex>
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
  8007b8:	bb f3 2e 80 00       	mov    $0x802ef3,%ebx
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
  8007f0:	e8 84 19 00 00       	call   802179 <sys_utilities>
  8007f5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007f8:	e8 04 15 00 00       	call   801d01 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007fd:	83 ec 0c             	sub    $0xc,%esp
  800800:	68 90 2d 80 00       	push   $0x802d90
  800805:	e8 7b 04 00 00       	call   800c85 <cprintf>
  80080a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800810:	85 c0                	test   %eax,%eax
  800812:	74 58                	je     80086c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800814:	e8 7e 19 00 00       	call   802197 <sys_get_optimal_num_faults>
  800819:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800822:	bb 57 2f 80 00       	mov    $0x802f57,%ebx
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
  80084f:	e8 25 19 00 00       	call   802179 <sys_utilities>
  800854:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800857:	83 ec 08             	sub    $0x8,%esp
  80085a:	ff 75 dc             	pushl  -0x24(%ebp)
  80085d:	68 b8 2d 80 00       	push   $0x802db8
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
  800887:	68 dc 2d 80 00       	push   $0x802ddc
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
  8008b8:	68 08 2e 80 00       	push   $0x802e08
  8008bd:	e8 c3 03 00 00       	call   800c85 <cprintf>
  8008c2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008c5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ca:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	50                   	push   %eax
  8008d4:	68 65 2e 80 00       	push   $0x802e65
  8008d9:	e8 a7 03 00 00       	call   800c85 <cprintf>
  8008de:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008e1:	83 ec 0c             	sub    $0xc,%esp
  8008e4:	68 7e 2e 80 00       	push   $0x802e7e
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
  800912:	68 9a 2e 80 00       	push   $0x802e9a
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
  80092b:	68 a9 2e 80 00       	push   $0x802ea9
  800930:	e8 50 03 00 00       	call   800c85 <cprintf>
  800935:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800938:	a1 24 40 80 00       	mov    0x804024,%eax
  80093d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800943:	83 ec 08             	sub    $0x8,%esp
  800946:	50                   	push   %eax
  800947:	68 b0 2e 80 00       	push   $0x802eb0
  80094c:	e8 34 03 00 00       	call   800c85 <cprintf>
  800951:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800954:	a1 24 40 80 00       	mov    0x804024,%eax
  800959:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80095f:	83 ec 08             	sub    $0x8,%esp
  800962:	50                   	push   %eax
  800963:	68 d0 2e 80 00       	push   $0x802ed0
  800968:	e8 18 03 00 00       	call   800c85 <cprintf>
  80096d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800970:	83 ec 0c             	sub    $0xc,%esp
  800973:	68 90 2d 80 00       	push   $0x802d90
  800978:	e8 08 03 00 00       	call   800c85 <cprintf>
  80097d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800980:	e8 96 13 00 00       	call   801d1b <sys_unlock_cons>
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
  80099e:	e8 a2 15 00 00       	call   801f45 <sys_destroy_env>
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
  8009af:	e8 f7 15 00 00       	call   801fab <sys_exit_env>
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
  8009d8:	68 bc 2f 80 00       	push   $0x802fbc
  8009dd:	e8 a3 02 00 00       	call   800c85 <cprintf>
  8009e2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e5:	a1 04 40 80 00       	mov    0x804004,%eax
  8009ea:	83 ec 0c             	sub    $0xc,%esp
  8009ed:	ff 75 0c             	pushl  0xc(%ebp)
  8009f0:	ff 75 08             	pushl  0x8(%ebp)
  8009f3:	50                   	push   %eax
  8009f4:	68 c4 2f 80 00       	push   $0x802fc4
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
  800a1a:	68 ec 2f 80 00       	push   $0x802fec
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
  800a49:	68 f0 2f 80 00       	push   $0x802ff0
  800a4e:	6a 26                	push   $0x26
  800a50:	68 3c 30 80 00       	push   $0x80303c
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
  800b1e:	68 48 30 80 00       	push   $0x803048
  800b23:	6a 3a                	push   $0x3a
  800b25:	68 3c 30 80 00       	push   $0x80303c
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
  800b91:	68 9c 30 80 00       	push   $0x80309c
  800b96:	6a 44                	push   $0x44
  800b98:	68 3c 30 80 00       	push   $0x80303c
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
  800bf0:	e8 c8 10 00 00       	call   801cbd <sys_cputs>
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
  800c6e:	e8 4a 10 00 00       	call   801cbd <sys_cputs>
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
  800cfd:	e8 ff 0f 00 00       	call   801d01 <sys_lock_cons>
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
  800d1d:	e8 f9 0f 00 00       	call   801d1b <sys_unlock_cons>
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
  800d67:	e8 c4 1b 00 00       	call   802930 <__udivdi3>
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
  800db7:	e8 84 1c 00 00       	call   802a40 <__umoddi3>
  800dbc:	83 c4 10             	add    $0x10,%esp
  800dbf:	05 14 33 80 00       	add    $0x803314,%eax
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
  800f12:	8b 04 85 38 33 80 00 	mov    0x803338(,%eax,4),%eax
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
  800ff3:	8b 34 9d 80 31 80 00 	mov    0x803180(,%ebx,4),%esi
  800ffa:	85 f6                	test   %esi,%esi
  800ffc:	75 19                	jne    801017 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ffe:	53                   	push   %ebx
  800fff:	68 25 33 80 00       	push   $0x803325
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
  801018:	68 2e 33 80 00       	push   $0x80332e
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
  801045:	be 31 33 80 00       	mov    $0x803331,%esi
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
  801b79:	e8 87 06 00 00       	call   802205 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b7e:	e8 31 05 00 00       	call   8020b4 <sys_get_uheap_strategy>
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
  801bac:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801baf:	83 ec 04             	sub    $0x4,%esp
  801bb2:	68 a8 34 80 00       	push   $0x8034a8
  801bb7:	6a 25                	push   $0x25
  801bb9:	68 d9 34 80 00       	push   $0x8034d9
  801bbe:	e8 f4 ed ff ff       	call   8009b7 <_panic>

00801bc3 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801bc3:	55                   	push   %ebp
  801bc4:	89 e5                	mov    %esp,%ebp
  801bc6:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801bc9:	83 ec 04             	sub    $0x4,%esp
  801bcc:	68 e8 34 80 00       	push   $0x8034e8
  801bd1:	6a 2f                	push   $0x2f
  801bd3:	68 d9 34 80 00       	push   $0x8034d9
  801bd8:	e8 da ed ff ff       	call   8009b7 <_panic>

00801bdd <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801bdd:	55                   	push   %ebp
  801bde:	89 e5                	mov    %esp,%ebp
  801be0:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801be3:	e8 82 ff ff ff       	call   801b6a <uheap_init>
	if (size == 0) return NULL ;
  801be8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bec:	75 07                	jne    801bf5 <malloc+0x18>
  801bee:	b8 00 00 00 00       	mov    $0x0,%eax
  801bf3:	eb 14                	jmp    801c09 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801bf5:	83 ec 04             	sub    $0x4,%esp
  801bf8:	68 1c 35 80 00       	push   $0x80351c
  801bfd:	6a 43                	push   $0x43
  801bff:	68 d9 34 80 00       	push   $0x8034d9
  801c04:	e8 ae ed ff ff       	call   8009b7 <_panic>
}
  801c09:	c9                   	leave  
  801c0a:	c3                   	ret    

00801c0b <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801c0b:	55                   	push   %ebp
  801c0c:	89 e5                	mov    %esp,%ebp
  801c0e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801c11:	83 ec 04             	sub    $0x4,%esp
  801c14:	68 44 35 80 00       	push   $0x803544
  801c19:	6a 4e                	push   $0x4e
  801c1b:	68 d9 34 80 00       	push   $0x8034d9
  801c20:	e8 92 ed ff ff       	call   8009b7 <_panic>

00801c25 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c25:	55                   	push   %ebp
  801c26:	89 e5                	mov    %esp,%ebp
  801c28:	83 ec 18             	sub    $0x18,%esp
  801c2b:	8b 45 10             	mov    0x10(%ebp),%eax
  801c2e:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c31:	e8 34 ff ff ff       	call   801b6a <uheap_init>
	if (size == 0) return NULL ;
  801c36:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c3a:	75 07                	jne    801c43 <smalloc+0x1e>
  801c3c:	b8 00 00 00 00       	mov    $0x0,%eax
  801c41:	eb 14                	jmp    801c57 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801c43:	83 ec 04             	sub    $0x4,%esp
  801c46:	68 68 35 80 00       	push   $0x803568
  801c4b:	6a 5f                	push   $0x5f
  801c4d:	68 d9 34 80 00       	push   $0x8034d9
  801c52:	e8 60 ed ff ff       	call   8009b7 <_panic>
}
  801c57:	c9                   	leave  
  801c58:	c3                   	ret    

00801c59 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c59:	55                   	push   %ebp
  801c5a:	89 e5                	mov    %esp,%ebp
  801c5c:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c5f:	e8 06 ff ff ff       	call   801b6a <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801c64:	83 ec 04             	sub    $0x4,%esp
  801c67:	68 90 35 80 00       	push   $0x803590
  801c6c:	6a 6f                	push   $0x6f
  801c6e:	68 d9 34 80 00       	push   $0x8034d9
  801c73:	e8 3f ed ff ff       	call   8009b7 <_panic>

00801c78 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801c78:	55                   	push   %ebp
  801c79:	89 e5                	mov    %esp,%ebp
  801c7b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801c7e:	83 ec 04             	sub    $0x4,%esp
  801c81:	68 b4 35 80 00       	push   $0x8035b4
  801c86:	6a 7e                	push   $0x7e
  801c88:	68 d9 34 80 00       	push   $0x8034d9
  801c8d:	e8 25 ed ff ff       	call   8009b7 <_panic>

00801c92 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801c92:	55                   	push   %ebp
  801c93:	89 e5                	mov    %esp,%ebp
  801c95:	57                   	push   %edi
  801c96:	56                   	push   %esi
  801c97:	53                   	push   %ebx
  801c98:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801c9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c9e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ca1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ca4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ca7:	8b 7d 18             	mov    0x18(%ebp),%edi
  801caa:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801cad:	cd 30                	int    $0x30
  801caf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801cb5:	83 c4 10             	add    $0x10,%esp
  801cb8:	5b                   	pop    %ebx
  801cb9:	5e                   	pop    %esi
  801cba:	5f                   	pop    %edi
  801cbb:	5d                   	pop    %ebp
  801cbc:	c3                   	ret    

00801cbd <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801cbd:	55                   	push   %ebp
  801cbe:	89 e5                	mov    %esp,%ebp
  801cc0:	83 ec 04             	sub    $0x4,%esp
  801cc3:	8b 45 10             	mov    0x10(%ebp),%eax
  801cc6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801cc9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ccc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801cd0:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd3:	6a 00                	push   $0x0
  801cd5:	51                   	push   %ecx
  801cd6:	52                   	push   %edx
  801cd7:	ff 75 0c             	pushl  0xc(%ebp)
  801cda:	50                   	push   %eax
  801cdb:	6a 00                	push   $0x0
  801cdd:	e8 b0 ff ff ff       	call   801c92 <syscall>
  801ce2:	83 c4 18             	add    $0x18,%esp
}
  801ce5:	90                   	nop
  801ce6:	c9                   	leave  
  801ce7:	c3                   	ret    

00801ce8 <sys_cgetc>:

int
sys_cgetc(void)
{
  801ce8:	55                   	push   %ebp
  801ce9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801ceb:	6a 00                	push   $0x0
  801ced:	6a 00                	push   $0x0
  801cef:	6a 00                	push   $0x0
  801cf1:	6a 00                	push   $0x0
  801cf3:	6a 00                	push   $0x0
  801cf5:	6a 02                	push   $0x2
  801cf7:	e8 96 ff ff ff       	call   801c92 <syscall>
  801cfc:	83 c4 18             	add    $0x18,%esp
}
  801cff:	c9                   	leave  
  801d00:	c3                   	ret    

00801d01 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d01:	55                   	push   %ebp
  801d02:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d04:	6a 00                	push   $0x0
  801d06:	6a 00                	push   $0x0
  801d08:	6a 00                	push   $0x0
  801d0a:	6a 00                	push   $0x0
  801d0c:	6a 00                	push   $0x0
  801d0e:	6a 03                	push   $0x3
  801d10:	e8 7d ff ff ff       	call   801c92 <syscall>
  801d15:	83 c4 18             	add    $0x18,%esp
}
  801d18:	90                   	nop
  801d19:	c9                   	leave  
  801d1a:	c3                   	ret    

00801d1b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d1b:	55                   	push   %ebp
  801d1c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d1e:	6a 00                	push   $0x0
  801d20:	6a 00                	push   $0x0
  801d22:	6a 00                	push   $0x0
  801d24:	6a 00                	push   $0x0
  801d26:	6a 00                	push   $0x0
  801d28:	6a 04                	push   $0x4
  801d2a:	e8 63 ff ff ff       	call   801c92 <syscall>
  801d2f:	83 c4 18             	add    $0x18,%esp
}
  801d32:	90                   	nop
  801d33:	c9                   	leave  
  801d34:	c3                   	ret    

00801d35 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d35:	55                   	push   %ebp
  801d36:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d38:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3e:	6a 00                	push   $0x0
  801d40:	6a 00                	push   $0x0
  801d42:	6a 00                	push   $0x0
  801d44:	52                   	push   %edx
  801d45:	50                   	push   %eax
  801d46:	6a 08                	push   $0x8
  801d48:	e8 45 ff ff ff       	call   801c92 <syscall>
  801d4d:	83 c4 18             	add    $0x18,%esp
}
  801d50:	c9                   	leave  
  801d51:	c3                   	ret    

00801d52 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d52:	55                   	push   %ebp
  801d53:	89 e5                	mov    %esp,%ebp
  801d55:	56                   	push   %esi
  801d56:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d57:	8b 75 18             	mov    0x18(%ebp),%esi
  801d5a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d5d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d60:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d63:	8b 45 08             	mov    0x8(%ebp),%eax
  801d66:	56                   	push   %esi
  801d67:	53                   	push   %ebx
  801d68:	51                   	push   %ecx
  801d69:	52                   	push   %edx
  801d6a:	50                   	push   %eax
  801d6b:	6a 09                	push   $0x9
  801d6d:	e8 20 ff ff ff       	call   801c92 <syscall>
  801d72:	83 c4 18             	add    $0x18,%esp
}
  801d75:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d78:	5b                   	pop    %ebx
  801d79:	5e                   	pop    %esi
  801d7a:	5d                   	pop    %ebp
  801d7b:	c3                   	ret    

00801d7c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d7c:	55                   	push   %ebp
  801d7d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d7f:	6a 00                	push   $0x0
  801d81:	6a 00                	push   $0x0
  801d83:	6a 00                	push   $0x0
  801d85:	6a 00                	push   $0x0
  801d87:	ff 75 08             	pushl  0x8(%ebp)
  801d8a:	6a 0a                	push   $0xa
  801d8c:	e8 01 ff ff ff       	call   801c92 <syscall>
  801d91:	83 c4 18             	add    $0x18,%esp
}
  801d94:	c9                   	leave  
  801d95:	c3                   	ret    

00801d96 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801d96:	55                   	push   %ebp
  801d97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801d99:	6a 00                	push   $0x0
  801d9b:	6a 00                	push   $0x0
  801d9d:	6a 00                	push   $0x0
  801d9f:	ff 75 0c             	pushl  0xc(%ebp)
  801da2:	ff 75 08             	pushl  0x8(%ebp)
  801da5:	6a 0b                	push   $0xb
  801da7:	e8 e6 fe ff ff       	call   801c92 <syscall>
  801dac:	83 c4 18             	add    $0x18,%esp
}
  801daf:	c9                   	leave  
  801db0:	c3                   	ret    

00801db1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801db1:	55                   	push   %ebp
  801db2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801db4:	6a 00                	push   $0x0
  801db6:	6a 00                	push   $0x0
  801db8:	6a 00                	push   $0x0
  801dba:	6a 00                	push   $0x0
  801dbc:	6a 00                	push   $0x0
  801dbe:	6a 0c                	push   $0xc
  801dc0:	e8 cd fe ff ff       	call   801c92 <syscall>
  801dc5:	83 c4 18             	add    $0x18,%esp
}
  801dc8:	c9                   	leave  
  801dc9:	c3                   	ret    

00801dca <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801dca:	55                   	push   %ebp
  801dcb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801dcd:	6a 00                	push   $0x0
  801dcf:	6a 00                	push   $0x0
  801dd1:	6a 00                	push   $0x0
  801dd3:	6a 00                	push   $0x0
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 0d                	push   $0xd
  801dd9:	e8 b4 fe ff ff       	call   801c92 <syscall>
  801dde:	83 c4 18             	add    $0x18,%esp
}
  801de1:	c9                   	leave  
  801de2:	c3                   	ret    

00801de3 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801de3:	55                   	push   %ebp
  801de4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801de6:	6a 00                	push   $0x0
  801de8:	6a 00                	push   $0x0
  801dea:	6a 00                	push   $0x0
  801dec:	6a 00                	push   $0x0
  801dee:	6a 00                	push   $0x0
  801df0:	6a 0e                	push   $0xe
  801df2:	e8 9b fe ff ff       	call   801c92 <syscall>
  801df7:	83 c4 18             	add    $0x18,%esp
}
  801dfa:	c9                   	leave  
  801dfb:	c3                   	ret    

00801dfc <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801dfc:	55                   	push   %ebp
  801dfd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801dff:	6a 00                	push   $0x0
  801e01:	6a 00                	push   $0x0
  801e03:	6a 00                	push   $0x0
  801e05:	6a 00                	push   $0x0
  801e07:	6a 00                	push   $0x0
  801e09:	6a 0f                	push   $0xf
  801e0b:	e8 82 fe ff ff       	call   801c92 <syscall>
  801e10:	83 c4 18             	add    $0x18,%esp
}
  801e13:	c9                   	leave  
  801e14:	c3                   	ret    

00801e15 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e15:	55                   	push   %ebp
  801e16:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e18:	6a 00                	push   $0x0
  801e1a:	6a 00                	push   $0x0
  801e1c:	6a 00                	push   $0x0
  801e1e:	6a 00                	push   $0x0
  801e20:	ff 75 08             	pushl  0x8(%ebp)
  801e23:	6a 10                	push   $0x10
  801e25:	e8 68 fe ff ff       	call   801c92 <syscall>
  801e2a:	83 c4 18             	add    $0x18,%esp
}
  801e2d:	c9                   	leave  
  801e2e:	c3                   	ret    

00801e2f <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e2f:	55                   	push   %ebp
  801e30:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e32:	6a 00                	push   $0x0
  801e34:	6a 00                	push   $0x0
  801e36:	6a 00                	push   $0x0
  801e38:	6a 00                	push   $0x0
  801e3a:	6a 00                	push   $0x0
  801e3c:	6a 11                	push   $0x11
  801e3e:	e8 4f fe ff ff       	call   801c92 <syscall>
  801e43:	83 c4 18             	add    $0x18,%esp
}
  801e46:	90                   	nop
  801e47:	c9                   	leave  
  801e48:	c3                   	ret    

00801e49 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e49:	55                   	push   %ebp
  801e4a:	89 e5                	mov    %esp,%ebp
  801e4c:	83 ec 04             	sub    $0x4,%esp
  801e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e52:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e55:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e59:	6a 00                	push   $0x0
  801e5b:	6a 00                	push   $0x0
  801e5d:	6a 00                	push   $0x0
  801e5f:	6a 00                	push   $0x0
  801e61:	50                   	push   %eax
  801e62:	6a 01                	push   $0x1
  801e64:	e8 29 fe ff ff       	call   801c92 <syscall>
  801e69:	83 c4 18             	add    $0x18,%esp
}
  801e6c:	90                   	nop
  801e6d:	c9                   	leave  
  801e6e:	c3                   	ret    

00801e6f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e6f:	55                   	push   %ebp
  801e70:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e72:	6a 00                	push   $0x0
  801e74:	6a 00                	push   $0x0
  801e76:	6a 00                	push   $0x0
  801e78:	6a 00                	push   $0x0
  801e7a:	6a 00                	push   $0x0
  801e7c:	6a 14                	push   $0x14
  801e7e:	e8 0f fe ff ff       	call   801c92 <syscall>
  801e83:	83 c4 18             	add    $0x18,%esp
}
  801e86:	90                   	nop
  801e87:	c9                   	leave  
  801e88:	c3                   	ret    

00801e89 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e89:	55                   	push   %ebp
  801e8a:	89 e5                	mov    %esp,%ebp
  801e8c:	83 ec 04             	sub    $0x4,%esp
  801e8f:	8b 45 10             	mov    0x10(%ebp),%eax
  801e92:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801e95:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e98:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e9f:	6a 00                	push   $0x0
  801ea1:	51                   	push   %ecx
  801ea2:	52                   	push   %edx
  801ea3:	ff 75 0c             	pushl  0xc(%ebp)
  801ea6:	50                   	push   %eax
  801ea7:	6a 15                	push   $0x15
  801ea9:	e8 e4 fd ff ff       	call   801c92 <syscall>
  801eae:	83 c4 18             	add    $0x18,%esp
}
  801eb1:	c9                   	leave  
  801eb2:	c3                   	ret    

00801eb3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801eb3:	55                   	push   %ebp
  801eb4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801eb6:	8b 55 10             	mov    0x10(%ebp),%edx
  801eb9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 00                	push   $0x0
  801ec0:	52                   	push   %edx
  801ec1:	50                   	push   %eax
  801ec2:	ff 75 08             	pushl  0x8(%ebp)
  801ec5:	6a 16                	push   $0x16
  801ec7:	e8 c6 fd ff ff       	call   801c92 <syscall>
  801ecc:	83 c4 18             	add    $0x18,%esp
}
  801ecf:	c9                   	leave  
  801ed0:	c3                   	ret    

00801ed1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801ed1:	55                   	push   %ebp
  801ed2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ed4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  801eda:	6a 00                	push   $0x0
  801edc:	6a 00                	push   $0x0
  801ede:	6a 00                	push   $0x0
  801ee0:	52                   	push   %edx
  801ee1:	50                   	push   %eax
  801ee2:	6a 17                	push   $0x17
  801ee4:	e8 a9 fd ff ff       	call   801c92 <syscall>
  801ee9:	83 c4 18             	add    $0x18,%esp
}
  801eec:	c9                   	leave  
  801eed:	c3                   	ret    

00801eee <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801eee:	55                   	push   %ebp
  801eef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ef1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ef4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef7:	6a 00                	push   $0x0
  801ef9:	6a 00                	push   $0x0
  801efb:	6a 00                	push   $0x0
  801efd:	52                   	push   %edx
  801efe:	50                   	push   %eax
  801eff:	6a 18                	push   $0x18
  801f01:	e8 8c fd ff ff       	call   801c92 <syscall>
  801f06:	83 c4 18             	add    $0x18,%esp
}
  801f09:	c9                   	leave  
  801f0a:	c3                   	ret    

00801f0b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f0b:	55                   	push   %ebp
  801f0c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f11:	6a 00                	push   $0x0
  801f13:	ff 75 14             	pushl  0x14(%ebp)
  801f16:	ff 75 10             	pushl  0x10(%ebp)
  801f19:	ff 75 0c             	pushl  0xc(%ebp)
  801f1c:	50                   	push   %eax
  801f1d:	6a 19                	push   $0x19
  801f1f:	e8 6e fd ff ff       	call   801c92 <syscall>
  801f24:	83 c4 18             	add    $0x18,%esp
}
  801f27:	c9                   	leave  
  801f28:	c3                   	ret    

00801f29 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f29:	55                   	push   %ebp
  801f2a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f2f:	6a 00                	push   $0x0
  801f31:	6a 00                	push   $0x0
  801f33:	6a 00                	push   $0x0
  801f35:	6a 00                	push   $0x0
  801f37:	50                   	push   %eax
  801f38:	6a 1a                	push   $0x1a
  801f3a:	e8 53 fd ff ff       	call   801c92 <syscall>
  801f3f:	83 c4 18             	add    $0x18,%esp
}
  801f42:	90                   	nop
  801f43:	c9                   	leave  
  801f44:	c3                   	ret    

00801f45 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f45:	55                   	push   %ebp
  801f46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f48:	8b 45 08             	mov    0x8(%ebp),%eax
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 00                	push   $0x0
  801f4f:	6a 00                	push   $0x0
  801f51:	6a 00                	push   $0x0
  801f53:	50                   	push   %eax
  801f54:	6a 1b                	push   $0x1b
  801f56:	e8 37 fd ff ff       	call   801c92 <syscall>
  801f5b:	83 c4 18             	add    $0x18,%esp
}
  801f5e:	c9                   	leave  
  801f5f:	c3                   	ret    

00801f60 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f60:	55                   	push   %ebp
  801f61:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f63:	6a 00                	push   $0x0
  801f65:	6a 00                	push   $0x0
  801f67:	6a 00                	push   $0x0
  801f69:	6a 00                	push   $0x0
  801f6b:	6a 00                	push   $0x0
  801f6d:	6a 05                	push   $0x5
  801f6f:	e8 1e fd ff ff       	call   801c92 <syscall>
  801f74:	83 c4 18             	add    $0x18,%esp
}
  801f77:	c9                   	leave  
  801f78:	c3                   	ret    

00801f79 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f79:	55                   	push   %ebp
  801f7a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 00                	push   $0x0
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 06                	push   $0x6
  801f88:	e8 05 fd ff ff       	call   801c92 <syscall>
  801f8d:	83 c4 18             	add    $0x18,%esp
}
  801f90:	c9                   	leave  
  801f91:	c3                   	ret    

00801f92 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801f92:	55                   	push   %ebp
  801f93:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801f95:	6a 00                	push   $0x0
  801f97:	6a 00                	push   $0x0
  801f99:	6a 00                	push   $0x0
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	6a 07                	push   $0x7
  801fa1:	e8 ec fc ff ff       	call   801c92 <syscall>
  801fa6:	83 c4 18             	add    $0x18,%esp
}
  801fa9:	c9                   	leave  
  801faa:	c3                   	ret    

00801fab <sys_exit_env>:


void sys_exit_env(void)
{
  801fab:	55                   	push   %ebp
  801fac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	6a 00                	push   $0x0
  801fb6:	6a 00                	push   $0x0
  801fb8:	6a 1c                	push   $0x1c
  801fba:	e8 d3 fc ff ff       	call   801c92 <syscall>
  801fbf:	83 c4 18             	add    $0x18,%esp
}
  801fc2:	90                   	nop
  801fc3:	c9                   	leave  
  801fc4:	c3                   	ret    

00801fc5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801fc5:	55                   	push   %ebp
  801fc6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 00                	push   $0x0
  801fcc:	ff 75 10             	pushl  0x10(%ebp)
  801fcf:	ff 75 0c             	pushl  0xc(%ebp)
  801fd2:	ff 75 08             	pushl  0x8(%ebp)
  801fd5:	6a 13                	push   $0x13
  801fd7:	e8 b6 fc ff ff       	call   801c92 <syscall>
  801fdc:	83 c4 18             	add    $0x18,%esp
	return ;
  801fdf:	90                   	nop
}
  801fe0:	c9                   	leave  
  801fe1:	c3                   	ret    

00801fe2 <sys_rcr2>:
uint32 sys_rcr2()
{
  801fe2:	55                   	push   %ebp
  801fe3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 00                	push   $0x0
  801fe9:	6a 00                	push   $0x0
  801feb:	6a 00                	push   $0x0
  801fed:	6a 00                	push   $0x0
  801fef:	6a 1e                	push   $0x1e
  801ff1:	e8 9c fc ff ff       	call   801c92 <syscall>
  801ff6:	83 c4 18             	add    $0x18,%esp
}
  801ff9:	c9                   	leave  
  801ffa:	c3                   	ret    

00801ffb <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801ffb:	55                   	push   %ebp
  801ffc:	89 e5                	mov    %esp,%ebp
  801ffe:	83 ec 04             	sub    $0x4,%esp
  802001:	8b 45 08             	mov    0x8(%ebp),%eax
  802004:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802007:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80200b:	6a 00                	push   $0x0
  80200d:	6a 00                	push   $0x0
  80200f:	6a 00                	push   $0x0
  802011:	6a 00                	push   $0x0
  802013:	50                   	push   %eax
  802014:	6a 1f                	push   $0x1f
  802016:	e8 77 fc ff ff       	call   801c92 <syscall>
  80201b:	83 c4 18             	add    $0x18,%esp
	return ;
  80201e:	90                   	nop
}
  80201f:	c9                   	leave  
  802020:	c3                   	ret    

00802021 <rsttst>:
void rsttst()
{
  802021:	55                   	push   %ebp
  802022:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	6a 00                	push   $0x0
  80202a:	6a 00                	push   $0x0
  80202c:	6a 00                	push   $0x0
  80202e:	6a 21                	push   $0x21
  802030:	e8 5d fc ff ff       	call   801c92 <syscall>
  802035:	83 c4 18             	add    $0x18,%esp
	return ;
  802038:	90                   	nop
}
  802039:	c9                   	leave  
  80203a:	c3                   	ret    

0080203b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80203b:	55                   	push   %ebp
  80203c:	89 e5                	mov    %esp,%ebp
  80203e:	83 ec 04             	sub    $0x4,%esp
  802041:	8b 45 14             	mov    0x14(%ebp),%eax
  802044:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802047:	8b 55 18             	mov    0x18(%ebp),%edx
  80204a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80204e:	52                   	push   %edx
  80204f:	50                   	push   %eax
  802050:	ff 75 10             	pushl  0x10(%ebp)
  802053:	ff 75 0c             	pushl  0xc(%ebp)
  802056:	ff 75 08             	pushl  0x8(%ebp)
  802059:	6a 20                	push   $0x20
  80205b:	e8 32 fc ff ff       	call   801c92 <syscall>
  802060:	83 c4 18             	add    $0x18,%esp
	return ;
  802063:	90                   	nop
}
  802064:	c9                   	leave  
  802065:	c3                   	ret    

00802066 <chktst>:
void chktst(uint32 n)
{
  802066:	55                   	push   %ebp
  802067:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802069:	6a 00                	push   $0x0
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	6a 00                	push   $0x0
  802071:	ff 75 08             	pushl  0x8(%ebp)
  802074:	6a 22                	push   $0x22
  802076:	e8 17 fc ff ff       	call   801c92 <syscall>
  80207b:	83 c4 18             	add    $0x18,%esp
	return ;
  80207e:	90                   	nop
}
  80207f:	c9                   	leave  
  802080:	c3                   	ret    

00802081 <inctst>:

void inctst()
{
  802081:	55                   	push   %ebp
  802082:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802084:	6a 00                	push   $0x0
  802086:	6a 00                	push   $0x0
  802088:	6a 00                	push   $0x0
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 23                	push   $0x23
  802090:	e8 fd fb ff ff       	call   801c92 <syscall>
  802095:	83 c4 18             	add    $0x18,%esp
	return ;
  802098:	90                   	nop
}
  802099:	c9                   	leave  
  80209a:	c3                   	ret    

0080209b <gettst>:
uint32 gettst()
{
  80209b:	55                   	push   %ebp
  80209c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80209e:	6a 00                	push   $0x0
  8020a0:	6a 00                	push   $0x0
  8020a2:	6a 00                	push   $0x0
  8020a4:	6a 00                	push   $0x0
  8020a6:	6a 00                	push   $0x0
  8020a8:	6a 24                	push   $0x24
  8020aa:	e8 e3 fb ff ff       	call   801c92 <syscall>
  8020af:	83 c4 18             	add    $0x18,%esp
}
  8020b2:	c9                   	leave  
  8020b3:	c3                   	ret    

008020b4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020b4:	55                   	push   %ebp
  8020b5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 00                	push   $0x0
  8020bd:	6a 00                	push   $0x0
  8020bf:	6a 00                	push   $0x0
  8020c1:	6a 25                	push   $0x25
  8020c3:	e8 ca fb ff ff       	call   801c92 <syscall>
  8020c8:	83 c4 18             	add    $0x18,%esp
  8020cb:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8020d0:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8020d5:	c9                   	leave  
  8020d6:	c3                   	ret    

008020d7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8020d7:	55                   	push   %ebp
  8020d8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8020da:	8b 45 08             	mov    0x8(%ebp),%eax
  8020dd:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8020e2:	6a 00                	push   $0x0
  8020e4:	6a 00                	push   $0x0
  8020e6:	6a 00                	push   $0x0
  8020e8:	6a 00                	push   $0x0
  8020ea:	ff 75 08             	pushl  0x8(%ebp)
  8020ed:	6a 26                	push   $0x26
  8020ef:	e8 9e fb ff ff       	call   801c92 <syscall>
  8020f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8020f7:	90                   	nop
}
  8020f8:	c9                   	leave  
  8020f9:	c3                   	ret    

008020fa <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8020fa:	55                   	push   %ebp
  8020fb:	89 e5                	mov    %esp,%ebp
  8020fd:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8020fe:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802101:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802104:	8b 55 0c             	mov    0xc(%ebp),%edx
  802107:	8b 45 08             	mov    0x8(%ebp),%eax
  80210a:	6a 00                	push   $0x0
  80210c:	53                   	push   %ebx
  80210d:	51                   	push   %ecx
  80210e:	52                   	push   %edx
  80210f:	50                   	push   %eax
  802110:	6a 27                	push   $0x27
  802112:	e8 7b fb ff ff       	call   801c92 <syscall>
  802117:	83 c4 18             	add    $0x18,%esp
}
  80211a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80211d:	c9                   	leave  
  80211e:	c3                   	ret    

0080211f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80211f:	55                   	push   %ebp
  802120:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802122:	8b 55 0c             	mov    0xc(%ebp),%edx
  802125:	8b 45 08             	mov    0x8(%ebp),%eax
  802128:	6a 00                	push   $0x0
  80212a:	6a 00                	push   $0x0
  80212c:	6a 00                	push   $0x0
  80212e:	52                   	push   %edx
  80212f:	50                   	push   %eax
  802130:	6a 28                	push   $0x28
  802132:	e8 5b fb ff ff       	call   801c92 <syscall>
  802137:	83 c4 18             	add    $0x18,%esp
}
  80213a:	c9                   	leave  
  80213b:	c3                   	ret    

0080213c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80213c:	55                   	push   %ebp
  80213d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80213f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802142:	8b 55 0c             	mov    0xc(%ebp),%edx
  802145:	8b 45 08             	mov    0x8(%ebp),%eax
  802148:	6a 00                	push   $0x0
  80214a:	51                   	push   %ecx
  80214b:	ff 75 10             	pushl  0x10(%ebp)
  80214e:	52                   	push   %edx
  80214f:	50                   	push   %eax
  802150:	6a 29                	push   $0x29
  802152:	e8 3b fb ff ff       	call   801c92 <syscall>
  802157:	83 c4 18             	add    $0x18,%esp
}
  80215a:	c9                   	leave  
  80215b:	c3                   	ret    

0080215c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80215c:	55                   	push   %ebp
  80215d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80215f:	6a 00                	push   $0x0
  802161:	6a 00                	push   $0x0
  802163:	ff 75 10             	pushl  0x10(%ebp)
  802166:	ff 75 0c             	pushl  0xc(%ebp)
  802169:	ff 75 08             	pushl  0x8(%ebp)
  80216c:	6a 12                	push   $0x12
  80216e:	e8 1f fb ff ff       	call   801c92 <syscall>
  802173:	83 c4 18             	add    $0x18,%esp
	return ;
  802176:	90                   	nop
}
  802177:	c9                   	leave  
  802178:	c3                   	ret    

00802179 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802179:	55                   	push   %ebp
  80217a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80217c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80217f:	8b 45 08             	mov    0x8(%ebp),%eax
  802182:	6a 00                	push   $0x0
  802184:	6a 00                	push   $0x0
  802186:	6a 00                	push   $0x0
  802188:	52                   	push   %edx
  802189:	50                   	push   %eax
  80218a:	6a 2a                	push   $0x2a
  80218c:	e8 01 fb ff ff       	call   801c92 <syscall>
  802191:	83 c4 18             	add    $0x18,%esp
	return;
  802194:	90                   	nop
}
  802195:	c9                   	leave  
  802196:	c3                   	ret    

00802197 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802197:	55                   	push   %ebp
  802198:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80219a:	6a 00                	push   $0x0
  80219c:	6a 00                	push   $0x0
  80219e:	6a 00                	push   $0x0
  8021a0:	6a 00                	push   $0x0
  8021a2:	6a 00                	push   $0x0
  8021a4:	6a 2b                	push   $0x2b
  8021a6:	e8 e7 fa ff ff       	call   801c92 <syscall>
  8021ab:	83 c4 18             	add    $0x18,%esp
}
  8021ae:	c9                   	leave  
  8021af:	c3                   	ret    

008021b0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021b0:	55                   	push   %ebp
  8021b1:	89 e5                	mov    %esp,%ebp
  8021b3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021b6:	83 ec 04             	sub    $0x4,%esp
  8021b9:	68 d8 35 80 00       	push   $0x8035d8
  8021be:	68 0a 01 00 00       	push   $0x10a
  8021c3:	68 e8 35 80 00       	push   $0x8035e8
  8021c8:	e8 ea e7 ff ff       	call   8009b7 <_panic>

008021cd <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021cd:	55                   	push   %ebp
  8021ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 00                	push   $0x0
  8021d4:	6a 00                	push   $0x0
  8021d6:	ff 75 0c             	pushl  0xc(%ebp)
  8021d9:	ff 75 08             	pushl  0x8(%ebp)
  8021dc:	6a 33                	push   $0x33
  8021de:	e8 af fa ff ff       	call   801c92 <syscall>
  8021e3:	83 c4 18             	add    $0x18,%esp
	return;
  8021e6:	90                   	nop
}
  8021e7:	c9                   	leave  
  8021e8:	c3                   	ret    

008021e9 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8021e9:	55                   	push   %ebp
  8021ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8021ec:	6a 00                	push   $0x0
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 00                	push   $0x0
  8021f2:	ff 75 0c             	pushl  0xc(%ebp)
  8021f5:	ff 75 08             	pushl  0x8(%ebp)
  8021f8:	6a 34                	push   $0x34
  8021fa:	e8 93 fa ff ff       	call   801c92 <syscall>
  8021ff:	83 c4 18             	add    $0x18,%esp
	return ;
  802202:	90                   	nop
}
  802203:	c9                   	leave  
  802204:	c3                   	ret    

00802205 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802205:	55                   	push   %ebp
  802206:	89 e5                	mov    %esp,%ebp
  802208:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80220b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802212:	eb 36                	jmp    80224a <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802214:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802217:	c1 e0 04             	shl    $0x4,%eax
  80221a:	05 60 40 80 00       	add    $0x804060,%eax
  80221f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802225:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802228:	c1 e0 04             	shl    $0x4,%eax
  80222b:	05 64 40 80 00       	add    $0x804064,%eax
  802230:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802236:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802239:	c1 e0 04             	shl    $0x4,%eax
  80223c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802241:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802247:	ff 45 fc             	incl   -0x4(%ebp)
  80224a:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80224e:	7e c4                	jle    802214 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802250:	90                   	nop
  802251:	c9                   	leave  
  802252:	c3                   	ret    

00802253 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802253:	55                   	push   %ebp
  802254:	89 e5                	mov    %esp,%ebp
  802256:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802259:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802260:	eb 24                	jmp    802286 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802262:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802265:	c1 e0 04             	shl    $0x4,%eax
  802268:	05 6c 40 80 00       	add    $0x80406c,%eax
  80226d:	8b 00                	mov    (%eax),%eax
  80226f:	83 ec 04             	sub    $0x4,%esp
  802272:	50                   	push   %eax
  802273:	ff 75 f4             	pushl  -0xc(%ebp)
  802276:	68 f8 35 80 00       	push   $0x8035f8
  80227b:	e8 05 ea ff ff       	call   800c85 <cprintf>
  802280:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802283:	ff 45 f4             	incl   -0xc(%ebp)
  802286:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80228a:	7e d6                	jle    802262 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80228c:	90                   	nop
  80228d:	c9                   	leave  
  80228e:	c3                   	ret    

0080228f <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80228f:	55                   	push   %ebp
  802290:	89 e5                	mov    %esp,%ebp
  802292:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802295:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802299:	75 07                	jne    8022a2 <get_block_size+0x13>
			return 0;
  80229b:	b8 00 00 00 00       	mov    $0x0,%eax
  8022a0:	eb 1c                	jmp    8022be <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8022a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a5:	83 e8 0a             	sub    $0xa,%eax
  8022a8:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8022ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022ae:	8a 00                	mov    (%eax),%al
  8022b0:	0f b6 c0             	movzbl %al,%eax
  8022b3:	ba 01 00 00 00       	mov    $0x1,%edx
  8022b8:	88 c1                	mov    %al,%cl
  8022ba:	d3 e2                	shl    %cl,%edx
  8022bc:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  8022be:	c9                   	leave  
  8022bf:	c3                   	ret    

008022c0 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8022c0:	55                   	push   %ebp
  8022c1:	89 e5                	mov    %esp,%ebp
  8022c3:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8022c6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022ca:	75 0a                	jne    8022d6 <alloc_block+0x16>
			return NULL;
  8022cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8022d1:	e9 b7 02 00 00       	jmp    80258d <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8022d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d9:	83 c0 0a             	add    $0xa,%eax
  8022dc:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8022df:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8022e6:	eb 03                	jmp    8022eb <alloc_block+0x2b>
		{
			target_level++;
  8022e8:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8022eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ee:	ba 01 00 00 00       	mov    $0x1,%edx
  8022f3:	88 c1                	mov    %al,%cl
  8022f5:	d3 e2                	shl    %cl,%edx
  8022f7:	89 d0                	mov    %edx,%eax
  8022f9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8022fc:	72 ea                	jb     8022e8 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8022fe:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802302:	7e 0a                	jle    80230e <alloc_block+0x4e>
			return NULL;
  802304:	b8 00 00 00 00       	mov    $0x0,%eax
  802309:	e9 7f 02 00 00       	jmp    80258d <alloc_block+0x2cd>

		int current_level = target_level;
  80230e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802311:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802314:	eb 03                	jmp    802319 <alloc_block+0x59>
		{
			current_level++;
  802316:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802319:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80231d:	7f 11                	jg     802330 <alloc_block+0x70>
  80231f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802322:	c1 e0 04             	shl    $0x4,%eax
  802325:	05 60 40 80 00       	add    $0x804060,%eax
  80232a:	8b 00                	mov    (%eax),%eax
  80232c:	85 c0                	test   %eax,%eax
  80232e:	74 e6                	je     802316 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802330:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802334:	0f 8e 94 00 00 00    	jle    8023ce <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  80233a:	e8 6a f8 ff ff       	call   801ba9 <create_buddy_space>
  80233f:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802342:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802346:	75 0a                	jne    802352 <alloc_block+0x92>
				return NULL;
  802348:	b8 00 00 00 00       	mov    $0x0,%eax
  80234d:	e9 3b 02 00 00       	jmp    80258d <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802352:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802355:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802358:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80235b:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  80235e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802361:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802365:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802369:	75 14                	jne    80237f <alloc_block+0xbf>
  80236b:	83 ec 04             	sub    $0x4,%esp
  80236e:	68 08 36 80 00       	push   $0x803608
  802373:	6a 5b                	push   $0x5b
  802375:	68 2b 36 80 00       	push   $0x80362b
  80237a:	e8 38 e6 ff ff       	call   8009b7 <_panic>
  80237f:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802385:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802388:	89 50 02             	mov    %edx,0x2(%eax)
  80238b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80238e:	8b 40 02             	mov    0x2(%eax),%eax
  802391:	85 c0                	test   %eax,%eax
  802393:	74 0d                	je     8023a2 <alloc_block+0xe2>
  802395:	a1 10 41 80 00       	mov    0x804110,%eax
  80239a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80239d:	89 50 06             	mov    %edx,0x6(%eax)
  8023a0:	eb 08                	jmp    8023aa <alloc_block+0xea>
  8023a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023a5:	a3 14 41 80 00       	mov    %eax,0x804114
  8023aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023ad:	a3 10 41 80 00       	mov    %eax,0x804110
  8023b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023b5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023bc:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8023c1:	40                   	inc    %eax
  8023c2:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8023c7:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8023ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d1:	c1 e0 04             	shl    $0x4,%eax
  8023d4:	05 60 40 80 00       	add    $0x804060,%eax
  8023d9:	8b 00                	mov    (%eax),%eax
  8023db:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8023de:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8023e2:	75 14                	jne    8023f8 <alloc_block+0x138>
  8023e4:	83 ec 04             	sub    $0x4,%esp
  8023e7:	68 43 36 80 00       	push   $0x803643
  8023ec:	6a 60                	push   $0x60
  8023ee:	68 2b 36 80 00       	push   $0x80362b
  8023f3:	e8 bf e5 ff ff       	call   8009b7 <_panic>
  8023f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023fb:	8b 40 02             	mov    0x2(%eax),%eax
  8023fe:	85 c0                	test   %eax,%eax
  802400:	74 11                	je     802413 <alloc_block+0x153>
  802402:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802405:	8b 40 02             	mov    0x2(%eax),%eax
  802408:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80240b:	8b 52 06             	mov    0x6(%edx),%edx
  80240e:	89 50 06             	mov    %edx,0x6(%eax)
  802411:	eb 14                	jmp    802427 <alloc_block+0x167>
  802413:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802416:	8b 40 06             	mov    0x6(%eax),%eax
  802419:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80241c:	c1 e2 04             	shl    $0x4,%edx
  80241f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802425:	89 02                	mov    %eax,(%edx)
  802427:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80242a:	8b 40 06             	mov    0x6(%eax),%eax
  80242d:	85 c0                	test   %eax,%eax
  80242f:	74 11                	je     802442 <alloc_block+0x182>
  802431:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802434:	8b 40 06             	mov    0x6(%eax),%eax
  802437:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80243a:	8b 52 02             	mov    0x2(%edx),%edx
  80243d:	89 50 02             	mov    %edx,0x2(%eax)
  802440:	eb 14                	jmp    802456 <alloc_block+0x196>
  802442:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802445:	8b 40 02             	mov    0x2(%eax),%eax
  802448:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80244b:	c1 e2 04             	shl    $0x4,%edx
  80244e:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802454:	89 02                	mov    %eax,(%edx)
  802456:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802459:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802460:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802463:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80246a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80246d:	c1 e0 04             	shl    $0x4,%eax
  802470:	05 6c 40 80 00       	add    $0x80406c,%eax
  802475:	8b 00                	mov    (%eax),%eax
  802477:	8d 50 ff             	lea    -0x1(%eax),%edx
  80247a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80247d:	c1 e0 04             	shl    $0x4,%eax
  802480:	05 6c 40 80 00       	add    $0x80406c,%eax
  802485:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802487:	e9 de 00 00 00       	jmp    80256a <alloc_block+0x2aa>
		{
			current_level--;
  80248c:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  80248f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802492:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802495:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802498:	ba 01 00 00 00       	mov    $0x1,%edx
  80249d:	88 c1                	mov    %al,%cl
  80249f:	d3 e2                	shl    %cl,%edx
  8024a1:	89 d0                	mov    %edx,%eax
  8024a3:	89 c2                	mov    %eax,%edx
  8024a5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024a8:	01 d0                	add    %edx,%eax
  8024aa:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8024ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024b0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8024b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b6:	88 c2                	mov    %al,%dl
  8024b8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024bb:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  8024bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024c0:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  8024c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024c7:	88 c2                	mov    %al,%dl
  8024c9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024cc:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8024ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024d1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8024d5:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024d9:	75 14                	jne    8024ef <alloc_block+0x22f>
  8024db:	83 ec 04             	sub    $0x4,%esp
  8024de:	68 08 36 80 00       	push   $0x803608
  8024e3:	6a 70                	push   $0x70
  8024e5:	68 2b 36 80 00       	push   $0x80362b
  8024ea:	e8 c8 e4 ff ff       	call   8009b7 <_panic>
  8024ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024f2:	c1 e0 04             	shl    $0x4,%eax
  8024f5:	05 60 40 80 00       	add    $0x804060,%eax
  8024fa:	8b 10                	mov    (%eax),%edx
  8024fc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ff:	89 50 02             	mov    %edx,0x2(%eax)
  802502:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802505:	8b 40 02             	mov    0x2(%eax),%eax
  802508:	85 c0                	test   %eax,%eax
  80250a:	74 15                	je     802521 <alloc_block+0x261>
  80250c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80250f:	c1 e0 04             	shl    $0x4,%eax
  802512:	05 60 40 80 00       	add    $0x804060,%eax
  802517:	8b 00                	mov    (%eax),%eax
  802519:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80251c:	89 50 06             	mov    %edx,0x6(%eax)
  80251f:	eb 11                	jmp    802532 <alloc_block+0x272>
  802521:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802524:	c1 e0 04             	shl    $0x4,%eax
  802527:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80252d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802530:	89 02                	mov    %eax,(%edx)
  802532:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802535:	c1 e0 04             	shl    $0x4,%eax
  802538:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80253e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802541:	89 02                	mov    %eax,(%edx)
  802543:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802546:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80254d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802550:	c1 e0 04             	shl    $0x4,%eax
  802553:	05 6c 40 80 00       	add    $0x80406c,%eax
  802558:	8b 00                	mov    (%eax),%eax
  80255a:	8d 50 01             	lea    0x1(%eax),%edx
  80255d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802560:	c1 e0 04             	shl    $0x4,%eax
  802563:	05 6c 40 80 00       	add    $0x80406c,%eax
  802568:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  80256a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80256d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802570:	0f 8f 16 ff ff ff    	jg     80248c <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802576:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802579:	88 c2                	mov    %al,%dl
  80257b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80257e:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802580:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802583:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802587:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80258a:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  80258d:	c9                   	leave  
  80258e:	c3                   	ret    

0080258f <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80258f:	55                   	push   %ebp
  802590:	89 e5                	mov    %esp,%ebp
  802592:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802595:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802599:	0f 84 6e 03 00 00    	je     80290d <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80259f:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a2:	83 e8 0a             	sub    $0xa,%eax
  8025a5:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  8025a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025ab:	8a 40 01             	mov    0x1(%eax),%al
  8025ae:	84 c0                	test   %al,%al
  8025b0:	0f 85 5a 03 00 00    	jne    802910 <free_block+0x381>
			return;

		int current_level = block->level;
  8025b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025b9:	8a 00                	mov    (%eax),%al
  8025bb:	0f b6 c0             	movzbl %al,%eax
  8025be:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  8025c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c4:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8025c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025cb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8025ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025d1:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8025d4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025d7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8025dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8025df:	e9 34 01 00 00       	jmp    802718 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8025e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e7:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8025ea:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8025ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025f0:	ba 01 00 00 00       	mov    $0x1,%edx
  8025f5:	88 c1                	mov    %al,%cl
  8025f7:	d3 e2                	shl    %cl,%edx
  8025f9:	89 d0                	mov    %edx,%eax
  8025fb:	33 45 e0             	xor    -0x20(%ebp),%eax
  8025fe:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802601:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802604:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802607:	01 d0                	add    %edx,%eax
  802609:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  80260c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80260f:	05 00 10 00 00       	add    $0x1000,%eax
  802614:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802617:	0f 86 07 01 00 00    	jbe    802724 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80261d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802620:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802623:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802626:	8a 40 01             	mov    0x1(%eax),%al
  802629:	84 c0                	test   %al,%al
  80262b:	0f 84 f4 00 00 00    	je     802725 <free_block+0x196>
  802631:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802634:	8a 00                	mov    (%eax),%al
  802636:	0f b6 c0             	movzbl %al,%eax
  802639:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80263c:	0f 85 e3 00 00 00    	jne    802725 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802642:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802646:	75 17                	jne    80265f <free_block+0xd0>
  802648:	83 ec 04             	sub    $0x4,%esp
  80264b:	68 43 36 80 00       	push   $0x803643
  802650:	68 9f 00 00 00       	push   $0x9f
  802655:	68 2b 36 80 00       	push   $0x80362b
  80265a:	e8 58 e3 ff ff       	call   8009b7 <_panic>
  80265f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802662:	8b 40 02             	mov    0x2(%eax),%eax
  802665:	85 c0                	test   %eax,%eax
  802667:	74 11                	je     80267a <free_block+0xeb>
  802669:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80266c:	8b 40 02             	mov    0x2(%eax),%eax
  80266f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802672:	8b 52 06             	mov    0x6(%edx),%edx
  802675:	89 50 06             	mov    %edx,0x6(%eax)
  802678:	eb 14                	jmp    80268e <free_block+0xff>
  80267a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80267d:	8b 40 06             	mov    0x6(%eax),%eax
  802680:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802683:	c1 e2 04             	shl    $0x4,%edx
  802686:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80268c:	89 02                	mov    %eax,(%edx)
  80268e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802691:	8b 40 06             	mov    0x6(%eax),%eax
  802694:	85 c0                	test   %eax,%eax
  802696:	74 11                	je     8026a9 <free_block+0x11a>
  802698:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80269b:	8b 40 06             	mov    0x6(%eax),%eax
  80269e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026a1:	8b 52 02             	mov    0x2(%edx),%edx
  8026a4:	89 50 02             	mov    %edx,0x2(%eax)
  8026a7:	eb 14                	jmp    8026bd <free_block+0x12e>
  8026a9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026ac:	8b 40 02             	mov    0x2(%eax),%eax
  8026af:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8026b2:	c1 e2 04             	shl    $0x4,%edx
  8026b5:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8026bb:	89 02                	mov    %eax,(%edx)
  8026bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026c0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026ca:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026d4:	c1 e0 04             	shl    $0x4,%eax
  8026d7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026dc:	8b 00                	mov    (%eax),%eax
  8026de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026e4:	c1 e0 04             	shl    $0x4,%eax
  8026e7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026ec:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8026ee:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026f4:	39 c2                	cmp    %eax,%edx
  8026f6:	73 06                	jae    8026fe <free_block+0x16f>
				{
					block = buddy;
  8026f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8026fe:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802701:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802704:	88 c2                	mov    %al,%dl
  802706:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802709:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80270b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80270e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802712:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802715:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802718:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80271c:	0f 8e c2 fe ff ff    	jle    8025e4 <free_block+0x55>
  802722:	eb 01                	jmp    802725 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802724:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802725:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802729:	0f 85 44 01 00 00    	jne    802873 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  80272f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802732:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802735:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802738:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80273b:	80 f4 08             	xor    $0x8,%ah
  80273e:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802741:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802744:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802747:	01 d0                	add    %edx,%eax
  802749:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80274c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80274f:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802752:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802755:	8a 40 01             	mov    0x1(%eax),%al
  802758:	84 c0                	test   %al,%al
  80275a:	0f 84 a9 00 00 00    	je     802809 <free_block+0x27a>
  802760:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802763:	8a 00                	mov    (%eax),%al
  802765:	3c 0b                	cmp    $0xb,%al
  802767:	0f 85 9c 00 00 00    	jne    802809 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  80276d:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802771:	75 17                	jne    80278a <free_block+0x1fb>
  802773:	83 ec 04             	sub    $0x4,%esp
  802776:	68 43 36 80 00       	push   $0x803643
  80277b:	68 bb 00 00 00       	push   $0xbb
  802780:	68 2b 36 80 00       	push   $0x80362b
  802785:	e8 2d e2 ff ff       	call   8009b7 <_panic>
  80278a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80278d:	8b 40 02             	mov    0x2(%eax),%eax
  802790:	85 c0                	test   %eax,%eax
  802792:	74 11                	je     8027a5 <free_block+0x216>
  802794:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802797:	8b 40 02             	mov    0x2(%eax),%eax
  80279a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80279d:	8b 52 06             	mov    0x6(%edx),%edx
  8027a0:	89 50 06             	mov    %edx,0x6(%eax)
  8027a3:	eb 0b                	jmp    8027b0 <free_block+0x221>
  8027a5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027a8:	8b 40 06             	mov    0x6(%eax),%eax
  8027ab:	a3 14 41 80 00       	mov    %eax,0x804114
  8027b0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027b3:	8b 40 06             	mov    0x6(%eax),%eax
  8027b6:	85 c0                	test   %eax,%eax
  8027b8:	74 11                	je     8027cb <free_block+0x23c>
  8027ba:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027bd:	8b 40 06             	mov    0x6(%eax),%eax
  8027c0:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8027c3:	8b 52 02             	mov    0x2(%edx),%edx
  8027c6:	89 50 02             	mov    %edx,0x2(%eax)
  8027c9:	eb 0b                	jmp    8027d6 <free_block+0x247>
  8027cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027ce:	8b 40 02             	mov    0x2(%eax),%eax
  8027d1:	a3 10 41 80 00       	mov    %eax,0x804110
  8027d6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027d9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027e0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027e3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027ea:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8027ef:	48                   	dec    %eax
  8027f0:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8027f5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027f8:	83 ec 0c             	sub    $0xc,%esp
  8027fb:	50                   	push   %eax
  8027fc:	e8 c2 f3 ff ff       	call   801bc3 <delete_buddy_space>
  802801:	83 c4 10             	add    $0x10,%esp
  802804:	e9 08 01 00 00       	jmp    802911 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802809:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80280d:	75 17                	jne    802826 <free_block+0x297>
  80280f:	83 ec 04             	sub    $0x4,%esp
  802812:	68 64 36 80 00       	push   $0x803664
  802817:	68 c0 00 00 00       	push   $0xc0
  80281c:	68 2b 36 80 00       	push   $0x80362b
  802821:	e8 91 e1 ff ff       	call   8009b7 <_panic>
  802826:	8b 15 14 41 80 00    	mov    0x804114,%edx
  80282c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282f:	89 50 06             	mov    %edx,0x6(%eax)
  802832:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802835:	8b 40 06             	mov    0x6(%eax),%eax
  802838:	85 c0                	test   %eax,%eax
  80283a:	74 0d                	je     802849 <free_block+0x2ba>
  80283c:	a1 14 41 80 00       	mov    0x804114,%eax
  802841:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802844:	89 50 02             	mov    %edx,0x2(%eax)
  802847:	eb 08                	jmp    802851 <free_block+0x2c2>
  802849:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80284c:	a3 10 41 80 00       	mov    %eax,0x804110
  802851:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802854:	a3 14 41 80 00       	mov    %eax,0x804114
  802859:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80285c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802863:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802868:	40                   	inc    %eax
  802869:	a3 1c 41 80 00       	mov    %eax,0x80411c
  80286e:	e9 9e 00 00 00       	jmp    802911 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802873:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802877:	75 17                	jne    802890 <free_block+0x301>
  802879:	83 ec 04             	sub    $0x4,%esp
  80287c:	68 64 36 80 00       	push   $0x803664
  802881:	68 c5 00 00 00       	push   $0xc5
  802886:	68 2b 36 80 00       	push   $0x80362b
  80288b:	e8 27 e1 ff ff       	call   8009b7 <_panic>
  802890:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802893:	c1 e0 04             	shl    $0x4,%eax
  802896:	05 64 40 80 00       	add    $0x804064,%eax
  80289b:	8b 10                	mov    (%eax),%edx
  80289d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a0:	89 50 06             	mov    %edx,0x6(%eax)
  8028a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a6:	8b 40 06             	mov    0x6(%eax),%eax
  8028a9:	85 c0                	test   %eax,%eax
  8028ab:	74 15                	je     8028c2 <free_block+0x333>
  8028ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b0:	c1 e0 04             	shl    $0x4,%eax
  8028b3:	05 64 40 80 00       	add    $0x804064,%eax
  8028b8:	8b 00                	mov    (%eax),%eax
  8028ba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028bd:	89 50 02             	mov    %edx,0x2(%eax)
  8028c0:	eb 11                	jmp    8028d3 <free_block+0x344>
  8028c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c5:	c1 e0 04             	shl    $0x4,%eax
  8028c8:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8028ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d1:	89 02                	mov    %eax,(%edx)
  8028d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d6:	c1 e0 04             	shl    $0x4,%eax
  8028d9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8028df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e2:	89 02                	mov    %eax,(%edx)
  8028e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f1:	c1 e0 04             	shl    $0x4,%eax
  8028f4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028f9:	8b 00                	mov    (%eax),%eax
  8028fb:	8d 50 01             	lea    0x1(%eax),%edx
  8028fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802901:	c1 e0 04             	shl    $0x4,%eax
  802904:	05 6c 40 80 00       	add    $0x80406c,%eax
  802909:	89 10                	mov    %edx,(%eax)
  80290b:	eb 04                	jmp    802911 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80290d:	90                   	nop
  80290e:	eb 01                	jmp    802911 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802910:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802911:	c9                   	leave  
  802912:	c3                   	ret    

00802913 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802913:	55                   	push   %ebp
  802914:	89 e5                	mov    %esp,%ebp
  802916:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802919:	83 ec 04             	sub    $0x4,%esp
  80291c:	68 88 36 80 00       	push   $0x803688
  802921:	68 d6 00 00 00       	push   $0xd6
  802926:	68 2b 36 80 00       	push   $0x80362b
  80292b:	e8 87 e0 ff ff       	call   8009b7 <_panic>

00802930 <__udivdi3>:
  802930:	55                   	push   %ebp
  802931:	57                   	push   %edi
  802932:	56                   	push   %esi
  802933:	53                   	push   %ebx
  802934:	83 ec 1c             	sub    $0x1c,%esp
  802937:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80293b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80293f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802943:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802947:	89 ca                	mov    %ecx,%edx
  802949:	89 f8                	mov    %edi,%eax
  80294b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80294f:	85 f6                	test   %esi,%esi
  802951:	75 2d                	jne    802980 <__udivdi3+0x50>
  802953:	39 cf                	cmp    %ecx,%edi
  802955:	77 65                	ja     8029bc <__udivdi3+0x8c>
  802957:	89 fd                	mov    %edi,%ebp
  802959:	85 ff                	test   %edi,%edi
  80295b:	75 0b                	jne    802968 <__udivdi3+0x38>
  80295d:	b8 01 00 00 00       	mov    $0x1,%eax
  802962:	31 d2                	xor    %edx,%edx
  802964:	f7 f7                	div    %edi
  802966:	89 c5                	mov    %eax,%ebp
  802968:	31 d2                	xor    %edx,%edx
  80296a:	89 c8                	mov    %ecx,%eax
  80296c:	f7 f5                	div    %ebp
  80296e:	89 c1                	mov    %eax,%ecx
  802970:	89 d8                	mov    %ebx,%eax
  802972:	f7 f5                	div    %ebp
  802974:	89 cf                	mov    %ecx,%edi
  802976:	89 fa                	mov    %edi,%edx
  802978:	83 c4 1c             	add    $0x1c,%esp
  80297b:	5b                   	pop    %ebx
  80297c:	5e                   	pop    %esi
  80297d:	5f                   	pop    %edi
  80297e:	5d                   	pop    %ebp
  80297f:	c3                   	ret    
  802980:	39 ce                	cmp    %ecx,%esi
  802982:	77 28                	ja     8029ac <__udivdi3+0x7c>
  802984:	0f bd fe             	bsr    %esi,%edi
  802987:	83 f7 1f             	xor    $0x1f,%edi
  80298a:	75 40                	jne    8029cc <__udivdi3+0x9c>
  80298c:	39 ce                	cmp    %ecx,%esi
  80298e:	72 0a                	jb     80299a <__udivdi3+0x6a>
  802990:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802994:	0f 87 9e 00 00 00    	ja     802a38 <__udivdi3+0x108>
  80299a:	b8 01 00 00 00       	mov    $0x1,%eax
  80299f:	89 fa                	mov    %edi,%edx
  8029a1:	83 c4 1c             	add    $0x1c,%esp
  8029a4:	5b                   	pop    %ebx
  8029a5:	5e                   	pop    %esi
  8029a6:	5f                   	pop    %edi
  8029a7:	5d                   	pop    %ebp
  8029a8:	c3                   	ret    
  8029a9:	8d 76 00             	lea    0x0(%esi),%esi
  8029ac:	31 ff                	xor    %edi,%edi
  8029ae:	31 c0                	xor    %eax,%eax
  8029b0:	89 fa                	mov    %edi,%edx
  8029b2:	83 c4 1c             	add    $0x1c,%esp
  8029b5:	5b                   	pop    %ebx
  8029b6:	5e                   	pop    %esi
  8029b7:	5f                   	pop    %edi
  8029b8:	5d                   	pop    %ebp
  8029b9:	c3                   	ret    
  8029ba:	66 90                	xchg   %ax,%ax
  8029bc:	89 d8                	mov    %ebx,%eax
  8029be:	f7 f7                	div    %edi
  8029c0:	31 ff                	xor    %edi,%edi
  8029c2:	89 fa                	mov    %edi,%edx
  8029c4:	83 c4 1c             	add    $0x1c,%esp
  8029c7:	5b                   	pop    %ebx
  8029c8:	5e                   	pop    %esi
  8029c9:	5f                   	pop    %edi
  8029ca:	5d                   	pop    %ebp
  8029cb:	c3                   	ret    
  8029cc:	bd 20 00 00 00       	mov    $0x20,%ebp
  8029d1:	89 eb                	mov    %ebp,%ebx
  8029d3:	29 fb                	sub    %edi,%ebx
  8029d5:	89 f9                	mov    %edi,%ecx
  8029d7:	d3 e6                	shl    %cl,%esi
  8029d9:	89 c5                	mov    %eax,%ebp
  8029db:	88 d9                	mov    %bl,%cl
  8029dd:	d3 ed                	shr    %cl,%ebp
  8029df:	89 e9                	mov    %ebp,%ecx
  8029e1:	09 f1                	or     %esi,%ecx
  8029e3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8029e7:	89 f9                	mov    %edi,%ecx
  8029e9:	d3 e0                	shl    %cl,%eax
  8029eb:	89 c5                	mov    %eax,%ebp
  8029ed:	89 d6                	mov    %edx,%esi
  8029ef:	88 d9                	mov    %bl,%cl
  8029f1:	d3 ee                	shr    %cl,%esi
  8029f3:	89 f9                	mov    %edi,%ecx
  8029f5:	d3 e2                	shl    %cl,%edx
  8029f7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8029fb:	88 d9                	mov    %bl,%cl
  8029fd:	d3 e8                	shr    %cl,%eax
  8029ff:	09 c2                	or     %eax,%edx
  802a01:	89 d0                	mov    %edx,%eax
  802a03:	89 f2                	mov    %esi,%edx
  802a05:	f7 74 24 0c          	divl   0xc(%esp)
  802a09:	89 d6                	mov    %edx,%esi
  802a0b:	89 c3                	mov    %eax,%ebx
  802a0d:	f7 e5                	mul    %ebp
  802a0f:	39 d6                	cmp    %edx,%esi
  802a11:	72 19                	jb     802a2c <__udivdi3+0xfc>
  802a13:	74 0b                	je     802a20 <__udivdi3+0xf0>
  802a15:	89 d8                	mov    %ebx,%eax
  802a17:	31 ff                	xor    %edi,%edi
  802a19:	e9 58 ff ff ff       	jmp    802976 <__udivdi3+0x46>
  802a1e:	66 90                	xchg   %ax,%ax
  802a20:	8b 54 24 08          	mov    0x8(%esp),%edx
  802a24:	89 f9                	mov    %edi,%ecx
  802a26:	d3 e2                	shl    %cl,%edx
  802a28:	39 c2                	cmp    %eax,%edx
  802a2a:	73 e9                	jae    802a15 <__udivdi3+0xe5>
  802a2c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802a2f:	31 ff                	xor    %edi,%edi
  802a31:	e9 40 ff ff ff       	jmp    802976 <__udivdi3+0x46>
  802a36:	66 90                	xchg   %ax,%ax
  802a38:	31 c0                	xor    %eax,%eax
  802a3a:	e9 37 ff ff ff       	jmp    802976 <__udivdi3+0x46>
  802a3f:	90                   	nop

00802a40 <__umoddi3>:
  802a40:	55                   	push   %ebp
  802a41:	57                   	push   %edi
  802a42:	56                   	push   %esi
  802a43:	53                   	push   %ebx
  802a44:	83 ec 1c             	sub    $0x1c,%esp
  802a47:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802a4b:	8b 74 24 34          	mov    0x34(%esp),%esi
  802a4f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a53:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802a57:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802a5b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802a5f:	89 f3                	mov    %esi,%ebx
  802a61:	89 fa                	mov    %edi,%edx
  802a63:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802a67:	89 34 24             	mov    %esi,(%esp)
  802a6a:	85 c0                	test   %eax,%eax
  802a6c:	75 1a                	jne    802a88 <__umoddi3+0x48>
  802a6e:	39 f7                	cmp    %esi,%edi
  802a70:	0f 86 a2 00 00 00    	jbe    802b18 <__umoddi3+0xd8>
  802a76:	89 c8                	mov    %ecx,%eax
  802a78:	89 f2                	mov    %esi,%edx
  802a7a:	f7 f7                	div    %edi
  802a7c:	89 d0                	mov    %edx,%eax
  802a7e:	31 d2                	xor    %edx,%edx
  802a80:	83 c4 1c             	add    $0x1c,%esp
  802a83:	5b                   	pop    %ebx
  802a84:	5e                   	pop    %esi
  802a85:	5f                   	pop    %edi
  802a86:	5d                   	pop    %ebp
  802a87:	c3                   	ret    
  802a88:	39 f0                	cmp    %esi,%eax
  802a8a:	0f 87 ac 00 00 00    	ja     802b3c <__umoddi3+0xfc>
  802a90:	0f bd e8             	bsr    %eax,%ebp
  802a93:	83 f5 1f             	xor    $0x1f,%ebp
  802a96:	0f 84 ac 00 00 00    	je     802b48 <__umoddi3+0x108>
  802a9c:	bf 20 00 00 00       	mov    $0x20,%edi
  802aa1:	29 ef                	sub    %ebp,%edi
  802aa3:	89 fe                	mov    %edi,%esi
  802aa5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802aa9:	89 e9                	mov    %ebp,%ecx
  802aab:	d3 e0                	shl    %cl,%eax
  802aad:	89 d7                	mov    %edx,%edi
  802aaf:	89 f1                	mov    %esi,%ecx
  802ab1:	d3 ef                	shr    %cl,%edi
  802ab3:	09 c7                	or     %eax,%edi
  802ab5:	89 e9                	mov    %ebp,%ecx
  802ab7:	d3 e2                	shl    %cl,%edx
  802ab9:	89 14 24             	mov    %edx,(%esp)
  802abc:	89 d8                	mov    %ebx,%eax
  802abe:	d3 e0                	shl    %cl,%eax
  802ac0:	89 c2                	mov    %eax,%edx
  802ac2:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ac6:	d3 e0                	shl    %cl,%eax
  802ac8:	89 44 24 04          	mov    %eax,0x4(%esp)
  802acc:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ad0:	89 f1                	mov    %esi,%ecx
  802ad2:	d3 e8                	shr    %cl,%eax
  802ad4:	09 d0                	or     %edx,%eax
  802ad6:	d3 eb                	shr    %cl,%ebx
  802ad8:	89 da                	mov    %ebx,%edx
  802ada:	f7 f7                	div    %edi
  802adc:	89 d3                	mov    %edx,%ebx
  802ade:	f7 24 24             	mull   (%esp)
  802ae1:	89 c6                	mov    %eax,%esi
  802ae3:	89 d1                	mov    %edx,%ecx
  802ae5:	39 d3                	cmp    %edx,%ebx
  802ae7:	0f 82 87 00 00 00    	jb     802b74 <__umoddi3+0x134>
  802aed:	0f 84 91 00 00 00    	je     802b84 <__umoddi3+0x144>
  802af3:	8b 54 24 04          	mov    0x4(%esp),%edx
  802af7:	29 f2                	sub    %esi,%edx
  802af9:	19 cb                	sbb    %ecx,%ebx
  802afb:	89 d8                	mov    %ebx,%eax
  802afd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802b01:	d3 e0                	shl    %cl,%eax
  802b03:	89 e9                	mov    %ebp,%ecx
  802b05:	d3 ea                	shr    %cl,%edx
  802b07:	09 d0                	or     %edx,%eax
  802b09:	89 e9                	mov    %ebp,%ecx
  802b0b:	d3 eb                	shr    %cl,%ebx
  802b0d:	89 da                	mov    %ebx,%edx
  802b0f:	83 c4 1c             	add    $0x1c,%esp
  802b12:	5b                   	pop    %ebx
  802b13:	5e                   	pop    %esi
  802b14:	5f                   	pop    %edi
  802b15:	5d                   	pop    %ebp
  802b16:	c3                   	ret    
  802b17:	90                   	nop
  802b18:	89 fd                	mov    %edi,%ebp
  802b1a:	85 ff                	test   %edi,%edi
  802b1c:	75 0b                	jne    802b29 <__umoddi3+0xe9>
  802b1e:	b8 01 00 00 00       	mov    $0x1,%eax
  802b23:	31 d2                	xor    %edx,%edx
  802b25:	f7 f7                	div    %edi
  802b27:	89 c5                	mov    %eax,%ebp
  802b29:	89 f0                	mov    %esi,%eax
  802b2b:	31 d2                	xor    %edx,%edx
  802b2d:	f7 f5                	div    %ebp
  802b2f:	89 c8                	mov    %ecx,%eax
  802b31:	f7 f5                	div    %ebp
  802b33:	89 d0                	mov    %edx,%eax
  802b35:	e9 44 ff ff ff       	jmp    802a7e <__umoddi3+0x3e>
  802b3a:	66 90                	xchg   %ax,%ax
  802b3c:	89 c8                	mov    %ecx,%eax
  802b3e:	89 f2                	mov    %esi,%edx
  802b40:	83 c4 1c             	add    $0x1c,%esp
  802b43:	5b                   	pop    %ebx
  802b44:	5e                   	pop    %esi
  802b45:	5f                   	pop    %edi
  802b46:	5d                   	pop    %ebp
  802b47:	c3                   	ret    
  802b48:	3b 04 24             	cmp    (%esp),%eax
  802b4b:	72 06                	jb     802b53 <__umoddi3+0x113>
  802b4d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802b51:	77 0f                	ja     802b62 <__umoddi3+0x122>
  802b53:	89 f2                	mov    %esi,%edx
  802b55:	29 f9                	sub    %edi,%ecx
  802b57:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802b5b:	89 14 24             	mov    %edx,(%esp)
  802b5e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802b62:	8b 44 24 04          	mov    0x4(%esp),%eax
  802b66:	8b 14 24             	mov    (%esp),%edx
  802b69:	83 c4 1c             	add    $0x1c,%esp
  802b6c:	5b                   	pop    %ebx
  802b6d:	5e                   	pop    %esi
  802b6e:	5f                   	pop    %edi
  802b6f:	5d                   	pop    %ebp
  802b70:	c3                   	ret    
  802b71:	8d 76 00             	lea    0x0(%esi),%esi
  802b74:	2b 04 24             	sub    (%esp),%eax
  802b77:	19 fa                	sbb    %edi,%edx
  802b79:	89 d1                	mov    %edx,%ecx
  802b7b:	89 c6                	mov    %eax,%esi
  802b7d:	e9 71 ff ff ff       	jmp    802af3 <__umoddi3+0xb3>
  802b82:	66 90                	xchg   %ax,%ax
  802b84:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802b88:	72 ea                	jb     802b74 <__umoddi3+0x134>
  802b8a:	89 d9                	mov    %ebx,%ecx
  802b8c:	e9 62 ff ff ff       	jmp    802af3 <__umoddi3+0xb3>
