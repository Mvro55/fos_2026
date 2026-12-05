
obj/user/sc_ms_leak_small:     file format elf32-i386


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
  800031:	e8 fb 06 00 00       	call   800731 <libmain>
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
		int NumOfElements ;
		//2012: lock the interrupt
		sys_lock_cons();
  80004b:	e8 a7 1c 00 00       	call   801cf7 <sys_lock_cons>
		{
			cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 a0 2b 80 00       	push   $0x802ba0
  800058:	e8 1e 0c 00 00       	call   800c7b <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 a2 2b 80 00       	push   $0x802ba2
  800068:	e8 0e 0c 00 00       	call   800c7b <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 b8 2b 80 00       	push   $0x802bb8
  800078:	e8 fe 0b 00 00       	call   800c7b <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 a2 2b 80 00       	push   $0x802ba2
  800088:	e8 ee 0b 00 00       	call   800c7b <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 a0 2b 80 00       	push   $0x802ba0
  800098:	e8 de 0b 00 00       	call   800c7b <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
			if (numOfRep == 1)
  8000a0:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000a4:	75 09                	jne    8000af <_main+0x77>
				NumOfElements = 4000;
  8000a6:	c7 45 ec a0 0f 00 00 	movl   $0xfa0,-0x14(%ebp)
  8000ad:	eb 0d                	jmp    8000bc <_main+0x84>
			else if (numOfRep == 2)
  8000af:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8000b3:	75 07                	jne    8000bc <_main+0x84>
				NumOfElements = 1000;
  8000b5:	c7 45 ec e8 03 00 00 	movl   $0x3e8,-0x14(%ebp)
			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000bc:	83 ec 08             	sub    $0x8,%esp
  8000bf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c2:	68 d0 2b 80 00       	push   $0x802bd0
  8000c7:	e8 af 0b 00 00       	call   800c7b <cprintf>
  8000cc:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Descending\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000cf:	83 ec 0c             	sub    $0xc,%esp
  8000d2:	68 f2 2b 80 00       	push   $0x802bf2
  8000d7:	e8 9f 0b 00 00       	call   800c7b <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp
				if (numOfRep == 1)
  8000df:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000e3:	75 16                	jne    8000fb <_main+0xc3>
				{
					Chose = 'a' ;
  8000e5:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
					cprintf("a) Ascending\n");
  8000e9:	83 ec 0c             	sub    $0xc,%esp
  8000ec:	68 fb 2b 80 00       	push   $0x802bfb
  8000f1:	e8 85 0b 00 00       	call   800c7b <cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
  8000f9:	eb 1a                	jmp    800115 <_main+0xdd>
				}
				else if (numOfRep == 2)
  8000fb:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8000ff:	75 14                	jne    800115 <_main+0xdd>
				{
					Chose = 'c' ;
  800101:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
					cprintf("c) Semi random\n");
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 09 2c 80 00       	push   $0x802c09
  80010d:	e8 69 0b 00 00       	call   800c7b <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
				}
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800115:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800119:	74 0c                	je     800127 <_main+0xef>
  80011b:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80011f:	74 06                	je     800127 <_main+0xef>
  800121:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800125:	75 a8                	jne    8000cf <_main+0x97>

		}
		sys_unlock_cons();
  800127:	e8 e5 1b 00 00       	call   801d11 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  80012c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80012f:	c1 e0 02             	shl    $0x2,%eax
  800132:	83 ec 0c             	sub    $0xc,%esp
  800135:	50                   	push   %eax
  800136:	e8 98 1a 00 00       	call   801bd3 <malloc>
  80013b:	83 c4 10             	add    $0x10,%esp
  80013e:	89 45 e8             	mov    %eax,-0x18(%ebp)

		int  i ;
		switch (Chose)
  800141:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800145:	83 f8 62             	cmp    $0x62,%eax
  800148:	74 1d                	je     800167 <_main+0x12f>
  80014a:	83 f8 63             	cmp    $0x63,%eax
  80014d:	74 2b                	je     80017a <_main+0x142>
  80014f:	83 f8 61             	cmp    $0x61,%eax
  800152:	75 39                	jne    80018d <_main+0x155>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800154:	83 ec 08             	sub    $0x8,%esp
  800157:	ff 75 ec             	pushl  -0x14(%ebp)
  80015a:	ff 75 e8             	pushl  -0x18(%ebp)
  80015d:	e8 f3 01 00 00       	call   800355 <InitializeAscending>
  800162:	83 c4 10             	add    $0x10,%esp
			break ;
  800165:	eb 37                	jmp    80019e <_main+0x166>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800167:	83 ec 08             	sub    $0x8,%esp
  80016a:	ff 75 ec             	pushl  -0x14(%ebp)
  80016d:	ff 75 e8             	pushl  -0x18(%ebp)
  800170:	e8 11 02 00 00       	call   800386 <InitializeIdentical>
  800175:	83 c4 10             	add    $0x10,%esp
			break ;
  800178:	eb 24                	jmp    80019e <_main+0x166>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  80017a:	83 ec 08             	sub    $0x8,%esp
  80017d:	ff 75 ec             	pushl  -0x14(%ebp)
  800180:	ff 75 e8             	pushl  -0x18(%ebp)
  800183:	e8 33 02 00 00       	call   8003bb <InitializeSemiRandom>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 11                	jmp    80019e <_main+0x166>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 ec             	pushl  -0x14(%ebp)
  800193:	ff 75 e8             	pushl  -0x18(%ebp)
  800196:	e8 20 02 00 00       	call   8003bb <InitializeSemiRandom>
  80019b:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  80019e:	83 ec 04             	sub    $0x4,%esp
  8001a1:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a4:	6a 01                	push   $0x1
  8001a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8001a9:	e8 ec 02 00 00       	call   80049a <MSort>
  8001ae:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001b1:	e8 41 1b 00 00       	call   801cf7 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001b6:	83 ec 0c             	sub    $0xc,%esp
  8001b9:	68 1c 2c 80 00       	push   $0x802c1c
  8001be:	e8 b8 0a 00 00       	call   800c7b <cprintf>
  8001c3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001c6:	e8 46 1b 00 00       	call   801d11 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001cb:	83 ec 08             	sub    $0x8,%esp
  8001ce:	ff 75 ec             	pushl  -0x14(%ebp)
  8001d1:	ff 75 e8             	pushl  -0x18(%ebp)
  8001d4:	e8 d2 00 00 00       	call   8002ab <CheckSorted>
  8001d9:	83 c4 10             	add    $0x10,%esp
  8001dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001df:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001e3:	75 14                	jne    8001f9 <_main+0x1c1>
  8001e5:	83 ec 04             	sub    $0x4,%esp
  8001e8:	68 50 2c 80 00       	push   $0x802c50
  8001ed:	6a 5c                	push   $0x5c
  8001ef:	68 72 2c 80 00       	push   $0x802c72
  8001f4:	e8 b4 07 00 00       	call   8009ad <_panic>
		else
		{
			sys_lock_cons();
  8001f9:	e8 f9 1a 00 00       	call   801cf7 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  8001fe:	83 ec 0c             	sub    $0xc,%esp
  800201:	68 8c 2c 80 00       	push   $0x802c8c
  800206:	e8 70 0a 00 00       	call   800c7b <cprintf>
  80020b:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  80020e:	83 ec 0c             	sub    $0xc,%esp
  800211:	68 c0 2c 80 00       	push   $0x802cc0
  800216:	e8 60 0a 00 00       	call   800c7b <cprintf>
  80021b:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  80021e:	83 ec 0c             	sub    $0xc,%esp
  800221:	68 f4 2c 80 00       	push   $0x802cf4
  800226:	e8 50 0a 00 00       	call   800c7b <cprintf>
  80022b:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  80022e:	e8 de 1a 00 00       	call   801d11 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800233:	e8 bf 1a 00 00       	call   801cf7 <sys_lock_cons>
		{
			Chose = 0 ;
  800238:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80023c:	eb 4a                	jmp    800288 <_main+0x250>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  80023e:	83 ec 0c             	sub    $0xc,%esp
  800241:	68 26 2d 80 00       	push   $0x802d26
  800246:	e8 30 0a 00 00       	call   800c7b <cprintf>
  80024b:	83 c4 10             	add    $0x10,%esp
				if (numOfRep == 1)
  80024e:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  800252:	75 06                	jne    80025a <_main+0x222>
					Chose = 'y' ;
  800254:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
  800258:	eb 04                	jmp    80025e <_main+0x226>
				else
					Chose = 'n' ;
  80025a:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
				cputchar(Chose);
  80025e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800262:	83 ec 0c             	sub    $0xc,%esp
  800265:	50                   	push   %eax
  800266:	e8 84 04 00 00       	call   8006ef <cputchar>
  80026b:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	6a 0a                	push   $0xa
  800273:	e8 77 04 00 00       	call   8006ef <cputchar>
  800278:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80027b:	83 ec 0c             	sub    $0xc,%esp
  80027e:	6a 0a                	push   $0xa
  800280:	e8 6a 04 00 00       	call   8006ef <cputchar>
  800285:	83 c4 10             	add    $0x10,%esp
		//free(Elements) ;

		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  800288:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80028c:	74 06                	je     800294 <_main+0x25c>
  80028e:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  800292:	75 aa                	jne    80023e <_main+0x206>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  800294:	e8 78 1a 00 00       	call   801d11 <sys_unlock_cons>

	} while (Chose == 'y');
  800299:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80029d:	0f 84 a5 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002a3:	e8 cf 1d 00 00       	call   802077 <inctst>

}
  8002a8:	90                   	nop
  8002a9:	c9                   	leave  
  8002aa:	c3                   	ret    

008002ab <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002ab:	55                   	push   %ebp
  8002ac:	89 e5                	mov    %esp,%ebp
  8002ae:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002b1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002b8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002bf:	eb 33                	jmp    8002f4 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002c1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002c4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ce:	01 d0                	add    %edx,%eax
  8002d0:	8b 10                	mov    (%eax),%edx
  8002d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002d5:	40                   	inc    %eax
  8002d6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8002e0:	01 c8                	add    %ecx,%eax
  8002e2:	8b 00                	mov    (%eax),%eax
  8002e4:	39 c2                	cmp    %eax,%edx
  8002e6:	7e 09                	jle    8002f1 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002ef:	eb 0c                	jmp    8002fd <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002f1:	ff 45 f8             	incl   -0x8(%ebp)
  8002f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f7:	48                   	dec    %eax
  8002f8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8002fb:	7f c4                	jg     8002c1 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8002fd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800300:	c9                   	leave  
  800301:	c3                   	ret    

00800302 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800302:	55                   	push   %ebp
  800303:	89 e5                	mov    %esp,%ebp
  800305:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800308:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800312:	8b 45 08             	mov    0x8(%ebp),%eax
  800315:	01 d0                	add    %edx,%eax
  800317:	8b 00                	mov    (%eax),%eax
  800319:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80031c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800326:	8b 45 08             	mov    0x8(%ebp),%eax
  800329:	01 c2                	add    %eax,%edx
  80032b:	8b 45 10             	mov    0x10(%ebp),%eax
  80032e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800335:	8b 45 08             	mov    0x8(%ebp),%eax
  800338:	01 c8                	add    %ecx,%eax
  80033a:	8b 00                	mov    (%eax),%eax
  80033c:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80033e:	8b 45 10             	mov    0x10(%ebp),%eax
  800341:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800348:	8b 45 08             	mov    0x8(%ebp),%eax
  80034b:	01 c2                	add    %eax,%edx
  80034d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800350:	89 02                	mov    %eax,(%edx)
}
  800352:	90                   	nop
  800353:	c9                   	leave  
  800354:	c3                   	ret    

00800355 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800355:	55                   	push   %ebp
  800356:	89 e5                	mov    %esp,%ebp
  800358:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80035b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800362:	eb 17                	jmp    80037b <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800364:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800367:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80036e:	8b 45 08             	mov    0x8(%ebp),%eax
  800371:	01 c2                	add    %eax,%edx
  800373:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800376:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800378:	ff 45 fc             	incl   -0x4(%ebp)
  80037b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80037e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800381:	7c e1                	jl     800364 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800383:	90                   	nop
  800384:	c9                   	leave  
  800385:	c3                   	ret    

00800386 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800386:	55                   	push   %ebp
  800387:	89 e5                	mov    %esp,%ebp
  800389:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80038c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800393:	eb 1b                	jmp    8003b0 <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800395:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800398:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80039f:	8b 45 08             	mov    0x8(%ebp),%eax
  8003a2:	01 c2                	add    %eax,%edx
  8003a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a7:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003aa:	48                   	dec    %eax
  8003ab:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003ad:	ff 45 fc             	incl   -0x4(%ebp)
  8003b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003b3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003b6:	7c dd                	jl     800395 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003b8:	90                   	nop
  8003b9:	c9                   	leave  
  8003ba:	c3                   	ret    

008003bb <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003bb:	55                   	push   %ebp
  8003bc:	89 e5                	mov    %esp,%ebp
  8003be:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003c1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003c4:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003c9:	f7 e9                	imul   %ecx
  8003cb:	c1 f9 1f             	sar    $0x1f,%ecx
  8003ce:	89 d0                	mov    %edx,%eax
  8003d0:	29 c8                	sub    %ecx,%eax
  8003d2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003d5:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003d9:	75 07                	jne    8003e2 <InitializeSemiRandom+0x27>
		Repetition = 3;
  8003db:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003e9:	eb 1e                	jmp    800409 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003ee:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f8:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8003fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fe:	99                   	cltd   
  8003ff:	f7 7d f8             	idivl  -0x8(%ebp)
  800402:	89 d0                	mov    %edx,%eax
  800404:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800406:	ff 45 fc             	incl   -0x4(%ebp)
  800409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80040f:	7c da                	jl     8003eb <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800411:	90                   	nop
  800412:	c9                   	leave  
  800413:	c3                   	ret    

00800414 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800414:	55                   	push   %ebp
  800415:	89 e5                	mov    %esp,%ebp
  800417:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  80041a:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800421:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800428:	eb 42                	jmp    80046c <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  80042a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80042d:	99                   	cltd   
  80042e:	f7 7d f0             	idivl  -0x10(%ebp)
  800431:	89 d0                	mov    %edx,%eax
  800433:	85 c0                	test   %eax,%eax
  800435:	75 10                	jne    800447 <PrintElements+0x33>
			cprintf("\n");
  800437:	83 ec 0c             	sub    $0xc,%esp
  80043a:	68 a0 2b 80 00       	push   $0x802ba0
  80043f:	e8 37 08 00 00       	call   800c7b <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800447:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80044a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800451:	8b 45 08             	mov    0x8(%ebp),%eax
  800454:	01 d0                	add    %edx,%eax
  800456:	8b 00                	mov    (%eax),%eax
  800458:	83 ec 08             	sub    $0x8,%esp
  80045b:	50                   	push   %eax
  80045c:	68 44 2d 80 00       	push   $0x802d44
  800461:	e8 15 08 00 00       	call   800c7b <cprintf>
  800466:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800469:	ff 45 f4             	incl   -0xc(%ebp)
  80046c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80046f:	48                   	dec    %eax
  800470:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800473:	7f b5                	jg     80042a <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800475:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800478:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047f:	8b 45 08             	mov    0x8(%ebp),%eax
  800482:	01 d0                	add    %edx,%eax
  800484:	8b 00                	mov    (%eax),%eax
  800486:	83 ec 08             	sub    $0x8,%esp
  800489:	50                   	push   %eax
  80048a:	68 49 2d 80 00       	push   $0x802d49
  80048f:	e8 e7 07 00 00       	call   800c7b <cprintf>
  800494:	83 c4 10             	add    $0x10,%esp

}
  800497:	90                   	nop
  800498:	c9                   	leave  
  800499:	c3                   	ret    

0080049a <MSort>:


void MSort(int* A, int p, int r)
{
  80049a:	55                   	push   %ebp
  80049b:	89 e5                	mov    %esp,%ebp
  80049d:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004a3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004a6:	7d 54                	jge    8004fc <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ae:	01 d0                	add    %edx,%eax
  8004b0:	89 c2                	mov    %eax,%edx
  8004b2:	c1 ea 1f             	shr    $0x1f,%edx
  8004b5:	01 d0                	add    %edx,%eax
  8004b7:	d1 f8                	sar    %eax
  8004b9:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004bc:	83 ec 04             	sub    $0x4,%esp
  8004bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8004c2:	ff 75 0c             	pushl  0xc(%ebp)
  8004c5:	ff 75 08             	pushl  0x8(%ebp)
  8004c8:	e8 cd ff ff ff       	call   80049a <MSort>
  8004cd:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004d3:	40                   	inc    %eax
  8004d4:	83 ec 04             	sub    $0x4,%esp
  8004d7:	ff 75 10             	pushl  0x10(%ebp)
  8004da:	50                   	push   %eax
  8004db:	ff 75 08             	pushl  0x8(%ebp)
  8004de:	e8 b7 ff ff ff       	call   80049a <MSort>
  8004e3:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004e6:	ff 75 10             	pushl  0x10(%ebp)
  8004e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ec:	ff 75 0c             	pushl  0xc(%ebp)
  8004ef:	ff 75 08             	pushl  0x8(%ebp)
  8004f2:	e8 08 00 00 00       	call   8004ff <Merge>
  8004f7:	83 c4 10             	add    $0x10,%esp
  8004fa:	eb 01                	jmp    8004fd <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  8004fc:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  8004fd:	c9                   	leave  
  8004fe:	c3                   	ret    

008004ff <Merge>:

void Merge(int* A, int p, int q, int r)
{
  8004ff:	55                   	push   %ebp
  800500:	89 e5                	mov    %esp,%ebp
  800502:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800505:	8b 45 10             	mov    0x10(%ebp),%eax
  800508:	2b 45 0c             	sub    0xc(%ebp),%eax
  80050b:	40                   	inc    %eax
  80050c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80050f:	8b 45 14             	mov    0x14(%ebp),%eax
  800512:	2b 45 10             	sub    0x10(%ebp),%eax
  800515:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800518:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80051f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800526:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800529:	c1 e0 02             	shl    $0x2,%eax
  80052c:	83 ec 0c             	sub    $0xc,%esp
  80052f:	50                   	push   %eax
  800530:	e8 9e 16 00 00       	call   801bd3 <malloc>
  800535:	83 c4 10             	add    $0x10,%esp
  800538:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80053b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80053e:	c1 e0 02             	shl    $0x2,%eax
  800541:	83 ec 0c             	sub    $0xc,%esp
  800544:	50                   	push   %eax
  800545:	e8 89 16 00 00       	call   801bd3 <malloc>
  80054a:	83 c4 10             	add    $0x10,%esp
  80054d:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800550:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800557:	eb 2f                	jmp    800588 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800559:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80055c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800563:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800566:	01 c2                	add    %eax,%edx
  800568:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80056b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80056e:	01 c8                	add    %ecx,%eax
  800570:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800575:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80057c:	8b 45 08             	mov    0x8(%ebp),%eax
  80057f:	01 c8                	add    %ecx,%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800585:	ff 45 ec             	incl   -0x14(%ebp)
  800588:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80058b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80058e:	7c c9                	jl     800559 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800590:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800597:	eb 2a                	jmp    8005c3 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  800599:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80059c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a6:	01 c2                	add    %eax,%edx
  8005a8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ae:	01 c8                	add    %ecx,%eax
  8005b0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ba:	01 c8                	add    %ecx,%eax
  8005bc:	8b 00                	mov    (%eax),%eax
  8005be:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005c0:	ff 45 e8             	incl   -0x18(%ebp)
  8005c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005c6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005c9:	7c ce                	jl     800599 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005d1:	e9 0a 01 00 00       	jmp    8006e0 <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005d9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005dc:	0f 8d 95 00 00 00    	jge    800677 <Merge+0x178>
  8005e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005e5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005e8:	0f 8d 89 00 00 00    	jge    800677 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005f1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005fb:	01 d0                	add    %edx,%eax
  8005fd:	8b 10                	mov    (%eax),%edx
  8005ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800602:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800609:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80060c:	01 c8                	add    %ecx,%eax
  80060e:	8b 00                	mov    (%eax),%eax
  800610:	39 c2                	cmp    %eax,%edx
  800612:	7d 33                	jge    800647 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800614:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800617:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80061c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800623:	8b 45 08             	mov    0x8(%ebp),%eax
  800626:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800629:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80062c:	8d 50 01             	lea    0x1(%eax),%edx
  80062f:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800632:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800639:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80063c:	01 d0                	add    %edx,%eax
  80063e:	8b 00                	mov    (%eax),%eax
  800640:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800642:	e9 96 00 00 00       	jmp    8006dd <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800647:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80064a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80064f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800656:	8b 45 08             	mov    0x8(%ebp),%eax
  800659:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80065c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80065f:	8d 50 01             	lea    0x1(%eax),%edx
  800662:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800665:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80066c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80066f:	01 d0                	add    %edx,%eax
  800671:	8b 00                	mov    (%eax),%eax
  800673:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800675:	eb 66                	jmp    8006dd <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800677:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80067d:	7d 30                	jge    8006af <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80067f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800682:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800687:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068e:	8b 45 08             	mov    0x8(%ebp),%eax
  800691:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800694:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800697:	8d 50 01             	lea    0x1(%eax),%edx
  80069a:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80069d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006a4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006a7:	01 d0                	add    %edx,%eax
  8006a9:	8b 00                	mov    (%eax),%eax
  8006ab:	89 01                	mov    %eax,(%ecx)
  8006ad:	eb 2e                	jmp    8006dd <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006b2:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006b7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006be:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c1:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006c7:	8d 50 01             	lea    0x1(%eax),%edx
  8006ca:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006cd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006d7:	01 d0                	add    %edx,%eax
  8006d9:	8b 00                	mov    (%eax),%eax
  8006db:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006dd:	ff 45 e4             	incl   -0x1c(%ebp)
  8006e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006e3:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006e6:	0f 8e ea fe ff ff    	jle    8005d6 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006ec:	90                   	nop
  8006ed:	c9                   	leave  
  8006ee:	c3                   	ret    

008006ef <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006ef:	55                   	push   %ebp
  8006f0:	89 e5                	mov    %esp,%ebp
  8006f2:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8006f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f8:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8006fb:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8006ff:	83 ec 0c             	sub    $0xc,%esp
  800702:	50                   	push   %eax
  800703:	e8 37 17 00 00       	call   801e3f <sys_cputc>
  800708:	83 c4 10             	add    $0x10,%esp
}
  80070b:	90                   	nop
  80070c:	c9                   	leave  
  80070d:	c3                   	ret    

0080070e <getchar>:


int
getchar(void)
{
  80070e:	55                   	push   %ebp
  80070f:	89 e5                	mov    %esp,%ebp
  800711:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800714:	e8 c5 15 00 00       	call   801cde <sys_cgetc>
  800719:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80071c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800720:	74 f2                	je     800714 <getchar+0x6>
	return c;
  800722:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800725:	c9                   	leave  
  800726:	c3                   	ret    

00800727 <iscons>:

int iscons(int fdnum)
{
  800727:	55                   	push   %ebp
  800728:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80072a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80072f:	5d                   	pop    %ebp
  800730:	c3                   	ret    

00800731 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800731:	55                   	push   %ebp
  800732:	89 e5                	mov    %esp,%ebp
  800734:	57                   	push   %edi
  800735:	56                   	push   %esi
  800736:	53                   	push   %ebx
  800737:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80073d:	e8 2d 18 00 00       	call   801f6f <sys_getenvindex>
  800742:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800745:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800748:	89 d0                	mov    %edx,%eax
  80074a:	c1 e0 03             	shl    $0x3,%eax
  80074d:	01 d0                	add    %edx,%eax
  80074f:	c1 e0 06             	shl    $0x6,%eax
  800752:	01 d0                	add    %edx,%eax
  800754:	c1 e0 03             	shl    $0x3,%eax
  800757:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80075c:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800761:	a1 24 40 80 00       	mov    0x804024,%eax
  800766:	8a 40 10             	mov    0x10(%eax),%al
  800769:	84 c0                	test   %al,%al
  80076b:	74 0d                	je     80077a <libmain+0x49>
		binaryname = myEnv->prog_name;
  80076d:	a1 24 40 80 00       	mov    0x804024,%eax
  800772:	83 c0 10             	add    $0x10,%eax
  800775:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80077a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80077e:	7e 0a                	jle    80078a <libmain+0x59>
		binaryname = argv[0];
  800780:	8b 45 0c             	mov    0xc(%ebp),%eax
  800783:	8b 00                	mov    (%eax),%eax
  800785:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80078a:	83 ec 08             	sub    $0x8,%esp
  80078d:	ff 75 0c             	pushl  0xc(%ebp)
  800790:	ff 75 08             	pushl  0x8(%ebp)
  800793:	e8 a0 f8 ff ff       	call   800038 <_main>
  800798:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80079b:	a1 00 40 80 00       	mov    0x804000,%eax
  8007a0:	85 c0                	test   %eax,%eax
  8007a2:	0f 84 d3 01 00 00    	je     80097b <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007a8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ae:	bb cb 2e 80 00       	mov    $0x802ecb,%ebx
  8007b3:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007b8:	89 c7                	mov    %eax,%edi
  8007ba:	89 de                	mov    %ebx,%esi
  8007bc:	89 d1                	mov    %edx,%ecx
  8007be:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007c0:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007c6:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007cb:	b0 00                	mov    $0x0,%al
  8007cd:	89 d7                	mov    %edx,%edi
  8007cf:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007d1:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007d8:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007db:	83 ec 08             	sub    $0x8,%esp
  8007de:	50                   	push   %eax
  8007df:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007e5:	50                   	push   %eax
  8007e6:	e8 84 19 00 00       	call   80216f <sys_utilities>
  8007eb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007ee:	e8 04 15 00 00       	call   801cf7 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007f3:	83 ec 0c             	sub    $0xc,%esp
  8007f6:	68 68 2d 80 00       	push   $0x802d68
  8007fb:	e8 7b 04 00 00       	call   800c7b <cprintf>
  800800:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800803:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800806:	85 c0                	test   %eax,%eax
  800808:	74 58                	je     800862 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80080a:	e8 7e 19 00 00       	call   80218d <sys_get_optimal_num_faults>
  80080f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800812:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800818:	bb 2f 2f 80 00       	mov    $0x802f2f,%ebx
  80081d:	ba 11 00 00 00       	mov    $0x11,%edx
  800822:	89 c7                	mov    %eax,%edi
  800824:	89 de                	mov    %ebx,%esi
  800826:	89 d1                	mov    %edx,%ecx
  800828:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80082a:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80082d:	b9 53 00 00 00       	mov    $0x53,%ecx
  800832:	b0 00                	mov    $0x0,%al
  800834:	89 d7                	mov    %edx,%edi
  800836:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800838:	83 ec 08             	sub    $0x8,%esp
  80083b:	ff 75 dc             	pushl  -0x24(%ebp)
  80083e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800844:	50                   	push   %eax
  800845:	e8 25 19 00 00       	call   80216f <sys_utilities>
  80084a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80084d:	83 ec 08             	sub    $0x8,%esp
  800850:	ff 75 dc             	pushl  -0x24(%ebp)
  800853:	68 90 2d 80 00       	push   $0x802d90
  800858:	e8 1e 04 00 00       	call   800c7b <cprintf>
  80085d:	83 c4 10             	add    $0x10,%esp
  800860:	eb 59                	jmp    8008bb <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800862:	a1 24 40 80 00       	mov    0x804024,%eax
  800867:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80086d:	a1 24 40 80 00       	mov    0x804024,%eax
  800872:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800878:	83 ec 04             	sub    $0x4,%esp
  80087b:	52                   	push   %edx
  80087c:	50                   	push   %eax
  80087d:	68 b4 2d 80 00       	push   $0x802db4
  800882:	e8 f4 03 00 00       	call   800c7b <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80088a:	a1 24 40 80 00       	mov    0x804024,%eax
  80088f:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800895:	a1 24 40 80 00       	mov    0x804024,%eax
  80089a:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008a0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a5:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008ab:	51                   	push   %ecx
  8008ac:	52                   	push   %edx
  8008ad:	50                   	push   %eax
  8008ae:	68 e0 2d 80 00       	push   $0x802de0
  8008b3:	e8 c3 03 00 00       	call   800c7b <cprintf>
  8008b8:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008bb:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c0:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008c6:	83 ec 08             	sub    $0x8,%esp
  8008c9:	50                   	push   %eax
  8008ca:	68 3d 2e 80 00       	push   $0x802e3d
  8008cf:	e8 a7 03 00 00       	call   800c7b <cprintf>
  8008d4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008d7:	83 ec 0c             	sub    $0xc,%esp
  8008da:	68 56 2e 80 00       	push   $0x802e56
  8008df:	e8 97 03 00 00       	call   800c7b <cprintf>
  8008e4:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008e7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008ee:	eb 28                	jmp    800918 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008f0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008f5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008f8:	81 c2 74 04 00 00    	add    $0x474,%edx
  8008fe:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800901:	83 ec 04             	sub    $0x4,%esp
  800904:	50                   	push   %eax
  800905:	ff 75 e4             	pushl  -0x1c(%ebp)
  800908:	68 72 2e 80 00       	push   $0x802e72
  80090d:	e8 69 03 00 00       	call   800c7b <cprintf>
  800912:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800915:	ff 45 e4             	incl   -0x1c(%ebp)
  800918:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80091c:	7e d2                	jle    8008f0 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80091e:	83 ec 0c             	sub    $0xc,%esp
  800921:	68 81 2e 80 00       	push   $0x802e81
  800926:	e8 50 03 00 00       	call   800c7b <cprintf>
  80092b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80092e:	a1 24 40 80 00       	mov    0x804024,%eax
  800933:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800939:	83 ec 08             	sub    $0x8,%esp
  80093c:	50                   	push   %eax
  80093d:	68 88 2e 80 00       	push   $0x802e88
  800942:	e8 34 03 00 00       	call   800c7b <cprintf>
  800947:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80094a:	a1 24 40 80 00       	mov    0x804024,%eax
  80094f:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800955:	83 ec 08             	sub    $0x8,%esp
  800958:	50                   	push   %eax
  800959:	68 a8 2e 80 00       	push   $0x802ea8
  80095e:	e8 18 03 00 00       	call   800c7b <cprintf>
  800963:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800966:	83 ec 0c             	sub    $0xc,%esp
  800969:	68 68 2d 80 00       	push   $0x802d68
  80096e:	e8 08 03 00 00       	call   800c7b <cprintf>
  800973:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800976:	e8 96 13 00 00       	call   801d11 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80097b:	e8 1f 00 00 00       	call   80099f <exit>
}
  800980:	90                   	nop
  800981:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800984:	5b                   	pop    %ebx
  800985:	5e                   	pop    %esi
  800986:	5f                   	pop    %edi
  800987:	5d                   	pop    %ebp
  800988:	c3                   	ret    

00800989 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800989:	55                   	push   %ebp
  80098a:	89 e5                	mov    %esp,%ebp
  80098c:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80098f:	83 ec 0c             	sub    $0xc,%esp
  800992:	6a 00                	push   $0x0
  800994:	e8 a2 15 00 00       	call   801f3b <sys_destroy_env>
  800999:	83 c4 10             	add    $0x10,%esp
}
  80099c:	90                   	nop
  80099d:	c9                   	leave  
  80099e:	c3                   	ret    

0080099f <exit>:

void
exit(void)
{
  80099f:	55                   	push   %ebp
  8009a0:	89 e5                	mov    %esp,%ebp
  8009a2:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009a5:	e8 f7 15 00 00       	call   801fa1 <sys_exit_env>
}
  8009aa:	90                   	nop
  8009ab:	c9                   	leave  
  8009ac:	c3                   	ret    

008009ad <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009ad:	55                   	push   %ebp
  8009ae:	89 e5                	mov    %esp,%ebp
  8009b0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009b3:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b6:	83 c0 04             	add    $0x4,%eax
  8009b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009bc:	a1 28 41 80 00       	mov    0x804128,%eax
  8009c1:	85 c0                	test   %eax,%eax
  8009c3:	74 16                	je     8009db <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009c5:	a1 28 41 80 00       	mov    0x804128,%eax
  8009ca:	83 ec 08             	sub    $0x8,%esp
  8009cd:	50                   	push   %eax
  8009ce:	68 94 2f 80 00       	push   $0x802f94
  8009d3:	e8 a3 02 00 00       	call   800c7b <cprintf>
  8009d8:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009db:	a1 04 40 80 00       	mov    0x804004,%eax
  8009e0:	83 ec 0c             	sub    $0xc,%esp
  8009e3:	ff 75 0c             	pushl  0xc(%ebp)
  8009e6:	ff 75 08             	pushl  0x8(%ebp)
  8009e9:	50                   	push   %eax
  8009ea:	68 9c 2f 80 00       	push   $0x802f9c
  8009ef:	6a 74                	push   $0x74
  8009f1:	e8 b2 02 00 00       	call   800ca8 <cprintf_colored>
  8009f6:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8009fc:	83 ec 08             	sub    $0x8,%esp
  8009ff:	ff 75 f4             	pushl  -0xc(%ebp)
  800a02:	50                   	push   %eax
  800a03:	e8 04 02 00 00       	call   800c0c <vcprintf>
  800a08:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a0b:	83 ec 08             	sub    $0x8,%esp
  800a0e:	6a 00                	push   $0x0
  800a10:	68 c4 2f 80 00       	push   $0x802fc4
  800a15:	e8 f2 01 00 00       	call   800c0c <vcprintf>
  800a1a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a1d:	e8 7d ff ff ff       	call   80099f <exit>

	// should not return here
	while (1) ;
  800a22:	eb fe                	jmp    800a22 <_panic+0x75>

00800a24 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a24:	55                   	push   %ebp
  800a25:	89 e5                	mov    %esp,%ebp
  800a27:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a2a:	a1 24 40 80 00       	mov    0x804024,%eax
  800a2f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a38:	39 c2                	cmp    %eax,%edx
  800a3a:	74 14                	je     800a50 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a3c:	83 ec 04             	sub    $0x4,%esp
  800a3f:	68 c8 2f 80 00       	push   $0x802fc8
  800a44:	6a 26                	push   $0x26
  800a46:	68 14 30 80 00       	push   $0x803014
  800a4b:	e8 5d ff ff ff       	call   8009ad <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a50:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a57:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a5e:	e9 c5 00 00 00       	jmp    800b28 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a66:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a70:	01 d0                	add    %edx,%eax
  800a72:	8b 00                	mov    (%eax),%eax
  800a74:	85 c0                	test   %eax,%eax
  800a76:	75 08                	jne    800a80 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a78:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a7b:	e9 a5 00 00 00       	jmp    800b25 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a80:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a87:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a8e:	eb 69                	jmp    800af9 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a90:	a1 24 40 80 00       	mov    0x804024,%eax
  800a95:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a9b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a9e:	89 d0                	mov    %edx,%eax
  800aa0:	01 c0                	add    %eax,%eax
  800aa2:	01 d0                	add    %edx,%eax
  800aa4:	c1 e0 03             	shl    $0x3,%eax
  800aa7:	01 c8                	add    %ecx,%eax
  800aa9:	8a 40 04             	mov    0x4(%eax),%al
  800aac:	84 c0                	test   %al,%al
  800aae:	75 46                	jne    800af6 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ab0:	a1 24 40 80 00       	mov    0x804024,%eax
  800ab5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800abb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800abe:	89 d0                	mov    %edx,%eax
  800ac0:	01 c0                	add    %eax,%eax
  800ac2:	01 d0                	add    %edx,%eax
  800ac4:	c1 e0 03             	shl    $0x3,%eax
  800ac7:	01 c8                	add    %ecx,%eax
  800ac9:	8b 00                	mov    (%eax),%eax
  800acb:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ace:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ad1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ad6:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ad8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800adb:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ae2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae5:	01 c8                	add    %ecx,%eax
  800ae7:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ae9:	39 c2                	cmp    %eax,%edx
  800aeb:	75 09                	jne    800af6 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800aed:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800af4:	eb 15                	jmp    800b0b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800af6:	ff 45 e8             	incl   -0x18(%ebp)
  800af9:	a1 24 40 80 00       	mov    0x804024,%eax
  800afe:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b04:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b07:	39 c2                	cmp    %eax,%edx
  800b09:	77 85                	ja     800a90 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b0b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b0f:	75 14                	jne    800b25 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b11:	83 ec 04             	sub    $0x4,%esp
  800b14:	68 20 30 80 00       	push   $0x803020
  800b19:	6a 3a                	push   $0x3a
  800b1b:	68 14 30 80 00       	push   $0x803014
  800b20:	e8 88 fe ff ff       	call   8009ad <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b25:	ff 45 f0             	incl   -0x10(%ebp)
  800b28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b2e:	0f 8c 2f ff ff ff    	jl     800a63 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b34:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b3b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b42:	eb 26                	jmp    800b6a <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b44:	a1 24 40 80 00       	mov    0x804024,%eax
  800b49:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b4f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b52:	89 d0                	mov    %edx,%eax
  800b54:	01 c0                	add    %eax,%eax
  800b56:	01 d0                	add    %edx,%eax
  800b58:	c1 e0 03             	shl    $0x3,%eax
  800b5b:	01 c8                	add    %ecx,%eax
  800b5d:	8a 40 04             	mov    0x4(%eax),%al
  800b60:	3c 01                	cmp    $0x1,%al
  800b62:	75 03                	jne    800b67 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b64:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b67:	ff 45 e0             	incl   -0x20(%ebp)
  800b6a:	a1 24 40 80 00       	mov    0x804024,%eax
  800b6f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b75:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b78:	39 c2                	cmp    %eax,%edx
  800b7a:	77 c8                	ja     800b44 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b7f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b82:	74 14                	je     800b98 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b84:	83 ec 04             	sub    $0x4,%esp
  800b87:	68 74 30 80 00       	push   $0x803074
  800b8c:	6a 44                	push   $0x44
  800b8e:	68 14 30 80 00       	push   $0x803014
  800b93:	e8 15 fe ff ff       	call   8009ad <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b98:	90                   	nop
  800b99:	c9                   	leave  
  800b9a:	c3                   	ret    

00800b9b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b9b:	55                   	push   %ebp
  800b9c:	89 e5                	mov    %esp,%ebp
  800b9e:	53                   	push   %ebx
  800b9f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800ba2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba5:	8b 00                	mov    (%eax),%eax
  800ba7:	8d 48 01             	lea    0x1(%eax),%ecx
  800baa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bad:	89 0a                	mov    %ecx,(%edx)
  800baf:	8b 55 08             	mov    0x8(%ebp),%edx
  800bb2:	88 d1                	mov    %dl,%cl
  800bb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb7:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbe:	8b 00                	mov    (%eax),%eax
  800bc0:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bc5:	75 30                	jne    800bf7 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bc7:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800bcd:	a0 40 40 80 00       	mov    0x804040,%al
  800bd2:	0f b6 c0             	movzbl %al,%eax
  800bd5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bd8:	8b 09                	mov    (%ecx),%ecx
  800bda:	89 cb                	mov    %ecx,%ebx
  800bdc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bdf:	83 c1 08             	add    $0x8,%ecx
  800be2:	52                   	push   %edx
  800be3:	50                   	push   %eax
  800be4:	53                   	push   %ebx
  800be5:	51                   	push   %ecx
  800be6:	e8 c8 10 00 00       	call   801cb3 <sys_cputs>
  800beb:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800bf7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfa:	8b 40 04             	mov    0x4(%eax),%eax
  800bfd:	8d 50 01             	lea    0x1(%eax),%edx
  800c00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c03:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c06:	90                   	nop
  800c07:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c0a:	c9                   	leave  
  800c0b:	c3                   	ret    

00800c0c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c0c:	55                   	push   %ebp
  800c0d:	89 e5                	mov    %esp,%ebp
  800c0f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c15:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c1c:	00 00 00 
	b.cnt = 0;
  800c1f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c26:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c29:	ff 75 0c             	pushl  0xc(%ebp)
  800c2c:	ff 75 08             	pushl  0x8(%ebp)
  800c2f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c35:	50                   	push   %eax
  800c36:	68 9b 0b 80 00       	push   $0x800b9b
  800c3b:	e8 5a 02 00 00       	call   800e9a <vprintfmt>
  800c40:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c43:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c49:	a0 40 40 80 00       	mov    0x804040,%al
  800c4e:	0f b6 c0             	movzbl %al,%eax
  800c51:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c57:	52                   	push   %edx
  800c58:	50                   	push   %eax
  800c59:	51                   	push   %ecx
  800c5a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c60:	83 c0 08             	add    $0x8,%eax
  800c63:	50                   	push   %eax
  800c64:	e8 4a 10 00 00       	call   801cb3 <sys_cputs>
  800c69:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c6c:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c73:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c79:	c9                   	leave  
  800c7a:	c3                   	ret    

00800c7b <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c7b:	55                   	push   %ebp
  800c7c:	89 e5                	mov    %esp,%ebp
  800c7e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c81:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c88:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c91:	83 ec 08             	sub    $0x8,%esp
  800c94:	ff 75 f4             	pushl  -0xc(%ebp)
  800c97:	50                   	push   %eax
  800c98:	e8 6f ff ff ff       	call   800c0c <vcprintf>
  800c9d:	83 c4 10             	add    $0x10,%esp
  800ca0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800ca3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ca6:	c9                   	leave  
  800ca7:	c3                   	ret    

00800ca8 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800ca8:	55                   	push   %ebp
  800ca9:	89 e5                	mov    %esp,%ebp
  800cab:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cae:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb8:	c1 e0 08             	shl    $0x8,%eax
  800cbb:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800cc0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cc3:	83 c0 04             	add    $0x4,%eax
  800cc6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccc:	83 ec 08             	sub    $0x8,%esp
  800ccf:	ff 75 f4             	pushl  -0xc(%ebp)
  800cd2:	50                   	push   %eax
  800cd3:	e8 34 ff ff ff       	call   800c0c <vcprintf>
  800cd8:	83 c4 10             	add    $0x10,%esp
  800cdb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cde:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800ce5:	07 00 00 

	return cnt;
  800ce8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ceb:	c9                   	leave  
  800cec:	c3                   	ret    

00800ced <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ced:	55                   	push   %ebp
  800cee:	89 e5                	mov    %esp,%ebp
  800cf0:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cf3:	e8 ff 0f 00 00       	call   801cf7 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800cf8:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cfb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	83 ec 08             	sub    $0x8,%esp
  800d04:	ff 75 f4             	pushl  -0xc(%ebp)
  800d07:	50                   	push   %eax
  800d08:	e8 ff fe ff ff       	call   800c0c <vcprintf>
  800d0d:	83 c4 10             	add    $0x10,%esp
  800d10:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d13:	e8 f9 0f 00 00       	call   801d11 <sys_unlock_cons>
	return cnt;
  800d18:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d1b:	c9                   	leave  
  800d1c:	c3                   	ret    

00800d1d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d1d:	55                   	push   %ebp
  800d1e:	89 e5                	mov    %esp,%ebp
  800d20:	53                   	push   %ebx
  800d21:	83 ec 14             	sub    $0x14,%esp
  800d24:	8b 45 10             	mov    0x10(%ebp),%eax
  800d27:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800d2d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d30:	8b 45 18             	mov    0x18(%ebp),%eax
  800d33:	ba 00 00 00 00       	mov    $0x0,%edx
  800d38:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d3b:	77 55                	ja     800d92 <printnum+0x75>
  800d3d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d40:	72 05                	jb     800d47 <printnum+0x2a>
  800d42:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d45:	77 4b                	ja     800d92 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d47:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d4a:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d4d:	8b 45 18             	mov    0x18(%ebp),%eax
  800d50:	ba 00 00 00 00       	mov    $0x0,%edx
  800d55:	52                   	push   %edx
  800d56:	50                   	push   %eax
  800d57:	ff 75 f4             	pushl  -0xc(%ebp)
  800d5a:	ff 75 f0             	pushl  -0x10(%ebp)
  800d5d:	e8 c6 1b 00 00       	call   802928 <__udivdi3>
  800d62:	83 c4 10             	add    $0x10,%esp
  800d65:	83 ec 04             	sub    $0x4,%esp
  800d68:	ff 75 20             	pushl  0x20(%ebp)
  800d6b:	53                   	push   %ebx
  800d6c:	ff 75 18             	pushl  0x18(%ebp)
  800d6f:	52                   	push   %edx
  800d70:	50                   	push   %eax
  800d71:	ff 75 0c             	pushl  0xc(%ebp)
  800d74:	ff 75 08             	pushl  0x8(%ebp)
  800d77:	e8 a1 ff ff ff       	call   800d1d <printnum>
  800d7c:	83 c4 20             	add    $0x20,%esp
  800d7f:	eb 1a                	jmp    800d9b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d81:	83 ec 08             	sub    $0x8,%esp
  800d84:	ff 75 0c             	pushl  0xc(%ebp)
  800d87:	ff 75 20             	pushl  0x20(%ebp)
  800d8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8d:	ff d0                	call   *%eax
  800d8f:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d92:	ff 4d 1c             	decl   0x1c(%ebp)
  800d95:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d99:	7f e6                	jg     800d81 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d9b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d9e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800da3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da9:	53                   	push   %ebx
  800daa:	51                   	push   %ecx
  800dab:	52                   	push   %edx
  800dac:	50                   	push   %eax
  800dad:	e8 86 1c 00 00       	call   802a38 <__umoddi3>
  800db2:	83 c4 10             	add    $0x10,%esp
  800db5:	05 d4 32 80 00       	add    $0x8032d4,%eax
  800dba:	8a 00                	mov    (%eax),%al
  800dbc:	0f be c0             	movsbl %al,%eax
  800dbf:	83 ec 08             	sub    $0x8,%esp
  800dc2:	ff 75 0c             	pushl  0xc(%ebp)
  800dc5:	50                   	push   %eax
  800dc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc9:	ff d0                	call   *%eax
  800dcb:	83 c4 10             	add    $0x10,%esp
}
  800dce:	90                   	nop
  800dcf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dd2:	c9                   	leave  
  800dd3:	c3                   	ret    

00800dd4 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dd4:	55                   	push   %ebp
  800dd5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800dd7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ddb:	7e 1c                	jle    800df9 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  800de0:	8b 00                	mov    (%eax),%eax
  800de2:	8d 50 08             	lea    0x8(%eax),%edx
  800de5:	8b 45 08             	mov    0x8(%ebp),%eax
  800de8:	89 10                	mov    %edx,(%eax)
  800dea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ded:	8b 00                	mov    (%eax),%eax
  800def:	83 e8 08             	sub    $0x8,%eax
  800df2:	8b 50 04             	mov    0x4(%eax),%edx
  800df5:	8b 00                	mov    (%eax),%eax
  800df7:	eb 40                	jmp    800e39 <getuint+0x65>
	else if (lflag)
  800df9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dfd:	74 1e                	je     800e1d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800dff:	8b 45 08             	mov    0x8(%ebp),%eax
  800e02:	8b 00                	mov    (%eax),%eax
  800e04:	8d 50 04             	lea    0x4(%eax),%edx
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	89 10                	mov    %edx,(%eax)
  800e0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0f:	8b 00                	mov    (%eax),%eax
  800e11:	83 e8 04             	sub    $0x4,%eax
  800e14:	8b 00                	mov    (%eax),%eax
  800e16:	ba 00 00 00 00       	mov    $0x0,%edx
  800e1b:	eb 1c                	jmp    800e39 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e20:	8b 00                	mov    (%eax),%eax
  800e22:	8d 50 04             	lea    0x4(%eax),%edx
  800e25:	8b 45 08             	mov    0x8(%ebp),%eax
  800e28:	89 10                	mov    %edx,(%eax)
  800e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2d:	8b 00                	mov    (%eax),%eax
  800e2f:	83 e8 04             	sub    $0x4,%eax
  800e32:	8b 00                	mov    (%eax),%eax
  800e34:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e39:	5d                   	pop    %ebp
  800e3a:	c3                   	ret    

00800e3b <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e3b:	55                   	push   %ebp
  800e3c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e3e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e42:	7e 1c                	jle    800e60 <getint+0x25>
		return va_arg(*ap, long long);
  800e44:	8b 45 08             	mov    0x8(%ebp),%eax
  800e47:	8b 00                	mov    (%eax),%eax
  800e49:	8d 50 08             	lea    0x8(%eax),%edx
  800e4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4f:	89 10                	mov    %edx,(%eax)
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	8b 00                	mov    (%eax),%eax
  800e56:	83 e8 08             	sub    $0x8,%eax
  800e59:	8b 50 04             	mov    0x4(%eax),%edx
  800e5c:	8b 00                	mov    (%eax),%eax
  800e5e:	eb 38                	jmp    800e98 <getint+0x5d>
	else if (lflag)
  800e60:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e64:	74 1a                	je     800e80 <getint+0x45>
		return va_arg(*ap, long);
  800e66:	8b 45 08             	mov    0x8(%ebp),%eax
  800e69:	8b 00                	mov    (%eax),%eax
  800e6b:	8d 50 04             	lea    0x4(%eax),%edx
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	89 10                	mov    %edx,(%eax)
  800e73:	8b 45 08             	mov    0x8(%ebp),%eax
  800e76:	8b 00                	mov    (%eax),%eax
  800e78:	83 e8 04             	sub    $0x4,%eax
  800e7b:	8b 00                	mov    (%eax),%eax
  800e7d:	99                   	cltd   
  800e7e:	eb 18                	jmp    800e98 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	8b 00                	mov    (%eax),%eax
  800e85:	8d 50 04             	lea    0x4(%eax),%edx
  800e88:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8b:	89 10                	mov    %edx,(%eax)
  800e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e90:	8b 00                	mov    (%eax),%eax
  800e92:	83 e8 04             	sub    $0x4,%eax
  800e95:	8b 00                	mov    (%eax),%eax
  800e97:	99                   	cltd   
}
  800e98:	5d                   	pop    %ebp
  800e99:	c3                   	ret    

00800e9a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e9a:	55                   	push   %ebp
  800e9b:	89 e5                	mov    %esp,%ebp
  800e9d:	56                   	push   %esi
  800e9e:	53                   	push   %ebx
  800e9f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ea2:	eb 17                	jmp    800ebb <vprintfmt+0x21>
			if (ch == '\0')
  800ea4:	85 db                	test   %ebx,%ebx
  800ea6:	0f 84 c1 03 00 00    	je     80126d <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eac:	83 ec 08             	sub    $0x8,%esp
  800eaf:	ff 75 0c             	pushl  0xc(%ebp)
  800eb2:	53                   	push   %ebx
  800eb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb6:	ff d0                	call   *%eax
  800eb8:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ebb:	8b 45 10             	mov    0x10(%ebp),%eax
  800ebe:	8d 50 01             	lea    0x1(%eax),%edx
  800ec1:	89 55 10             	mov    %edx,0x10(%ebp)
  800ec4:	8a 00                	mov    (%eax),%al
  800ec6:	0f b6 d8             	movzbl %al,%ebx
  800ec9:	83 fb 25             	cmp    $0x25,%ebx
  800ecc:	75 d6                	jne    800ea4 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ece:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ed2:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ed9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ee0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ee7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800eee:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef1:	8d 50 01             	lea    0x1(%eax),%edx
  800ef4:	89 55 10             	mov    %edx,0x10(%ebp)
  800ef7:	8a 00                	mov    (%eax),%al
  800ef9:	0f b6 d8             	movzbl %al,%ebx
  800efc:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800eff:	83 f8 5b             	cmp    $0x5b,%eax
  800f02:	0f 87 3d 03 00 00    	ja     801245 <vprintfmt+0x3ab>
  800f08:	8b 04 85 f8 32 80 00 	mov    0x8032f8(,%eax,4),%eax
  800f0f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f11:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f15:	eb d7                	jmp    800eee <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f17:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f1b:	eb d1                	jmp    800eee <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f1d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f24:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f27:	89 d0                	mov    %edx,%eax
  800f29:	c1 e0 02             	shl    $0x2,%eax
  800f2c:	01 d0                	add    %edx,%eax
  800f2e:	01 c0                	add    %eax,%eax
  800f30:	01 d8                	add    %ebx,%eax
  800f32:	83 e8 30             	sub    $0x30,%eax
  800f35:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f38:	8b 45 10             	mov    0x10(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f40:	83 fb 2f             	cmp    $0x2f,%ebx
  800f43:	7e 3e                	jle    800f83 <vprintfmt+0xe9>
  800f45:	83 fb 39             	cmp    $0x39,%ebx
  800f48:	7f 39                	jg     800f83 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f4a:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f4d:	eb d5                	jmp    800f24 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f4f:	8b 45 14             	mov    0x14(%ebp),%eax
  800f52:	83 c0 04             	add    $0x4,%eax
  800f55:	89 45 14             	mov    %eax,0x14(%ebp)
  800f58:	8b 45 14             	mov    0x14(%ebp),%eax
  800f5b:	83 e8 04             	sub    $0x4,%eax
  800f5e:	8b 00                	mov    (%eax),%eax
  800f60:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f63:	eb 1f                	jmp    800f84 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f65:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f69:	79 83                	jns    800eee <vprintfmt+0x54>
				width = 0;
  800f6b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f72:	e9 77 ff ff ff       	jmp    800eee <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f77:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f7e:	e9 6b ff ff ff       	jmp    800eee <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f83:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f84:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f88:	0f 89 60 ff ff ff    	jns    800eee <vprintfmt+0x54>
				width = precision, precision = -1;
  800f8e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f91:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f94:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f9b:	e9 4e ff ff ff       	jmp    800eee <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fa0:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fa3:	e9 46 ff ff ff       	jmp    800eee <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fa8:	8b 45 14             	mov    0x14(%ebp),%eax
  800fab:	83 c0 04             	add    $0x4,%eax
  800fae:	89 45 14             	mov    %eax,0x14(%ebp)
  800fb1:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb4:	83 e8 04             	sub    $0x4,%eax
  800fb7:	8b 00                	mov    (%eax),%eax
  800fb9:	83 ec 08             	sub    $0x8,%esp
  800fbc:	ff 75 0c             	pushl  0xc(%ebp)
  800fbf:	50                   	push   %eax
  800fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc3:	ff d0                	call   *%eax
  800fc5:	83 c4 10             	add    $0x10,%esp
			break;
  800fc8:	e9 9b 02 00 00       	jmp    801268 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fcd:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd0:	83 c0 04             	add    $0x4,%eax
  800fd3:	89 45 14             	mov    %eax,0x14(%ebp)
  800fd6:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd9:	83 e8 04             	sub    $0x4,%eax
  800fdc:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fde:	85 db                	test   %ebx,%ebx
  800fe0:	79 02                	jns    800fe4 <vprintfmt+0x14a>
				err = -err;
  800fe2:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fe4:	83 fb 64             	cmp    $0x64,%ebx
  800fe7:	7f 0b                	jg     800ff4 <vprintfmt+0x15a>
  800fe9:	8b 34 9d 40 31 80 00 	mov    0x803140(,%ebx,4),%esi
  800ff0:	85 f6                	test   %esi,%esi
  800ff2:	75 19                	jne    80100d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ff4:	53                   	push   %ebx
  800ff5:	68 e5 32 80 00       	push   $0x8032e5
  800ffa:	ff 75 0c             	pushl  0xc(%ebp)
  800ffd:	ff 75 08             	pushl  0x8(%ebp)
  801000:	e8 70 02 00 00       	call   801275 <printfmt>
  801005:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801008:	e9 5b 02 00 00       	jmp    801268 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80100d:	56                   	push   %esi
  80100e:	68 ee 32 80 00       	push   $0x8032ee
  801013:	ff 75 0c             	pushl  0xc(%ebp)
  801016:	ff 75 08             	pushl  0x8(%ebp)
  801019:	e8 57 02 00 00       	call   801275 <printfmt>
  80101e:	83 c4 10             	add    $0x10,%esp
			break;
  801021:	e9 42 02 00 00       	jmp    801268 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801026:	8b 45 14             	mov    0x14(%ebp),%eax
  801029:	83 c0 04             	add    $0x4,%eax
  80102c:	89 45 14             	mov    %eax,0x14(%ebp)
  80102f:	8b 45 14             	mov    0x14(%ebp),%eax
  801032:	83 e8 04             	sub    $0x4,%eax
  801035:	8b 30                	mov    (%eax),%esi
  801037:	85 f6                	test   %esi,%esi
  801039:	75 05                	jne    801040 <vprintfmt+0x1a6>
				p = "(null)";
  80103b:	be f1 32 80 00       	mov    $0x8032f1,%esi
			if (width > 0 && padc != '-')
  801040:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801044:	7e 6d                	jle    8010b3 <vprintfmt+0x219>
  801046:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80104a:	74 67                	je     8010b3 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80104c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80104f:	83 ec 08             	sub    $0x8,%esp
  801052:	50                   	push   %eax
  801053:	56                   	push   %esi
  801054:	e8 1e 03 00 00       	call   801377 <strnlen>
  801059:	83 c4 10             	add    $0x10,%esp
  80105c:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80105f:	eb 16                	jmp    801077 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801061:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801065:	83 ec 08             	sub    $0x8,%esp
  801068:	ff 75 0c             	pushl  0xc(%ebp)
  80106b:	50                   	push   %eax
  80106c:	8b 45 08             	mov    0x8(%ebp),%eax
  80106f:	ff d0                	call   *%eax
  801071:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801074:	ff 4d e4             	decl   -0x1c(%ebp)
  801077:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80107b:	7f e4                	jg     801061 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80107d:	eb 34                	jmp    8010b3 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80107f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801083:	74 1c                	je     8010a1 <vprintfmt+0x207>
  801085:	83 fb 1f             	cmp    $0x1f,%ebx
  801088:	7e 05                	jle    80108f <vprintfmt+0x1f5>
  80108a:	83 fb 7e             	cmp    $0x7e,%ebx
  80108d:	7e 12                	jle    8010a1 <vprintfmt+0x207>
					putch('?', putdat);
  80108f:	83 ec 08             	sub    $0x8,%esp
  801092:	ff 75 0c             	pushl  0xc(%ebp)
  801095:	6a 3f                	push   $0x3f
  801097:	8b 45 08             	mov    0x8(%ebp),%eax
  80109a:	ff d0                	call   *%eax
  80109c:	83 c4 10             	add    $0x10,%esp
  80109f:	eb 0f                	jmp    8010b0 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010a1:	83 ec 08             	sub    $0x8,%esp
  8010a4:	ff 75 0c             	pushl  0xc(%ebp)
  8010a7:	53                   	push   %ebx
  8010a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ab:	ff d0                	call   *%eax
  8010ad:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010b0:	ff 4d e4             	decl   -0x1c(%ebp)
  8010b3:	89 f0                	mov    %esi,%eax
  8010b5:	8d 70 01             	lea    0x1(%eax),%esi
  8010b8:	8a 00                	mov    (%eax),%al
  8010ba:	0f be d8             	movsbl %al,%ebx
  8010bd:	85 db                	test   %ebx,%ebx
  8010bf:	74 24                	je     8010e5 <vprintfmt+0x24b>
  8010c1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010c5:	78 b8                	js     80107f <vprintfmt+0x1e5>
  8010c7:	ff 4d e0             	decl   -0x20(%ebp)
  8010ca:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010ce:	79 af                	jns    80107f <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010d0:	eb 13                	jmp    8010e5 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010d2:	83 ec 08             	sub    $0x8,%esp
  8010d5:	ff 75 0c             	pushl  0xc(%ebp)
  8010d8:	6a 20                	push   $0x20
  8010da:	8b 45 08             	mov    0x8(%ebp),%eax
  8010dd:	ff d0                	call   *%eax
  8010df:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010e2:	ff 4d e4             	decl   -0x1c(%ebp)
  8010e5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010e9:	7f e7                	jg     8010d2 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010eb:	e9 78 01 00 00       	jmp    801268 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010f0:	83 ec 08             	sub    $0x8,%esp
  8010f3:	ff 75 e8             	pushl  -0x18(%ebp)
  8010f6:	8d 45 14             	lea    0x14(%ebp),%eax
  8010f9:	50                   	push   %eax
  8010fa:	e8 3c fd ff ff       	call   800e3b <getint>
  8010ff:	83 c4 10             	add    $0x10,%esp
  801102:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801105:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801108:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80110b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110e:	85 d2                	test   %edx,%edx
  801110:	79 23                	jns    801135 <vprintfmt+0x29b>
				putch('-', putdat);
  801112:	83 ec 08             	sub    $0x8,%esp
  801115:	ff 75 0c             	pushl  0xc(%ebp)
  801118:	6a 2d                	push   $0x2d
  80111a:	8b 45 08             	mov    0x8(%ebp),%eax
  80111d:	ff d0                	call   *%eax
  80111f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801122:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801125:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801128:	f7 d8                	neg    %eax
  80112a:	83 d2 00             	adc    $0x0,%edx
  80112d:	f7 da                	neg    %edx
  80112f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801132:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801135:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80113c:	e9 bc 00 00 00       	jmp    8011fd <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801141:	83 ec 08             	sub    $0x8,%esp
  801144:	ff 75 e8             	pushl  -0x18(%ebp)
  801147:	8d 45 14             	lea    0x14(%ebp),%eax
  80114a:	50                   	push   %eax
  80114b:	e8 84 fc ff ff       	call   800dd4 <getuint>
  801150:	83 c4 10             	add    $0x10,%esp
  801153:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801156:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801159:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801160:	e9 98 00 00 00       	jmp    8011fd <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801165:	83 ec 08             	sub    $0x8,%esp
  801168:	ff 75 0c             	pushl  0xc(%ebp)
  80116b:	6a 58                	push   $0x58
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	ff d0                	call   *%eax
  801172:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801175:	83 ec 08             	sub    $0x8,%esp
  801178:	ff 75 0c             	pushl  0xc(%ebp)
  80117b:	6a 58                	push   $0x58
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	ff d0                	call   *%eax
  801182:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801185:	83 ec 08             	sub    $0x8,%esp
  801188:	ff 75 0c             	pushl  0xc(%ebp)
  80118b:	6a 58                	push   $0x58
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	ff d0                	call   *%eax
  801192:	83 c4 10             	add    $0x10,%esp
			break;
  801195:	e9 ce 00 00 00       	jmp    801268 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80119a:	83 ec 08             	sub    $0x8,%esp
  80119d:	ff 75 0c             	pushl  0xc(%ebp)
  8011a0:	6a 30                	push   $0x30
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	ff d0                	call   *%eax
  8011a7:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011aa:	83 ec 08             	sub    $0x8,%esp
  8011ad:	ff 75 0c             	pushl  0xc(%ebp)
  8011b0:	6a 78                	push   $0x78
  8011b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b5:	ff d0                	call   *%eax
  8011b7:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8011bd:	83 c0 04             	add    $0x4,%eax
  8011c0:	89 45 14             	mov    %eax,0x14(%ebp)
  8011c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c6:	83 e8 04             	sub    $0x4,%eax
  8011c9:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ce:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011d5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011dc:	eb 1f                	jmp    8011fd <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011de:	83 ec 08             	sub    $0x8,%esp
  8011e1:	ff 75 e8             	pushl  -0x18(%ebp)
  8011e4:	8d 45 14             	lea    0x14(%ebp),%eax
  8011e7:	50                   	push   %eax
  8011e8:	e8 e7 fb ff ff       	call   800dd4 <getuint>
  8011ed:	83 c4 10             	add    $0x10,%esp
  8011f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011f6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011fd:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801201:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801204:	83 ec 04             	sub    $0x4,%esp
  801207:	52                   	push   %edx
  801208:	ff 75 e4             	pushl  -0x1c(%ebp)
  80120b:	50                   	push   %eax
  80120c:	ff 75 f4             	pushl  -0xc(%ebp)
  80120f:	ff 75 f0             	pushl  -0x10(%ebp)
  801212:	ff 75 0c             	pushl  0xc(%ebp)
  801215:	ff 75 08             	pushl  0x8(%ebp)
  801218:	e8 00 fb ff ff       	call   800d1d <printnum>
  80121d:	83 c4 20             	add    $0x20,%esp
			break;
  801220:	eb 46                	jmp    801268 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801222:	83 ec 08             	sub    $0x8,%esp
  801225:	ff 75 0c             	pushl  0xc(%ebp)
  801228:	53                   	push   %ebx
  801229:	8b 45 08             	mov    0x8(%ebp),%eax
  80122c:	ff d0                	call   *%eax
  80122e:	83 c4 10             	add    $0x10,%esp
			break;
  801231:	eb 35                	jmp    801268 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801233:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80123a:	eb 2c                	jmp    801268 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80123c:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801243:	eb 23                	jmp    801268 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801245:	83 ec 08             	sub    $0x8,%esp
  801248:	ff 75 0c             	pushl  0xc(%ebp)
  80124b:	6a 25                	push   $0x25
  80124d:	8b 45 08             	mov    0x8(%ebp),%eax
  801250:	ff d0                	call   *%eax
  801252:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801255:	ff 4d 10             	decl   0x10(%ebp)
  801258:	eb 03                	jmp    80125d <vprintfmt+0x3c3>
  80125a:	ff 4d 10             	decl   0x10(%ebp)
  80125d:	8b 45 10             	mov    0x10(%ebp),%eax
  801260:	48                   	dec    %eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	3c 25                	cmp    $0x25,%al
  801265:	75 f3                	jne    80125a <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801267:	90                   	nop
		}
	}
  801268:	e9 35 fc ff ff       	jmp    800ea2 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80126d:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80126e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801271:	5b                   	pop    %ebx
  801272:	5e                   	pop    %esi
  801273:	5d                   	pop    %ebp
  801274:	c3                   	ret    

00801275 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801275:	55                   	push   %ebp
  801276:	89 e5                	mov    %esp,%ebp
  801278:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80127b:	8d 45 10             	lea    0x10(%ebp),%eax
  80127e:	83 c0 04             	add    $0x4,%eax
  801281:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801284:	8b 45 10             	mov    0x10(%ebp),%eax
  801287:	ff 75 f4             	pushl  -0xc(%ebp)
  80128a:	50                   	push   %eax
  80128b:	ff 75 0c             	pushl  0xc(%ebp)
  80128e:	ff 75 08             	pushl  0x8(%ebp)
  801291:	e8 04 fc ff ff       	call   800e9a <vprintfmt>
  801296:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801299:	90                   	nop
  80129a:	c9                   	leave  
  80129b:	c3                   	ret    

0080129c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80129c:	55                   	push   %ebp
  80129d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80129f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a2:	8b 40 08             	mov    0x8(%eax),%eax
  8012a5:	8d 50 01             	lea    0x1(%eax),%edx
  8012a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ab:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b1:	8b 10                	mov    (%eax),%edx
  8012b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b6:	8b 40 04             	mov    0x4(%eax),%eax
  8012b9:	39 c2                	cmp    %eax,%edx
  8012bb:	73 12                	jae    8012cf <sprintputch+0x33>
		*b->buf++ = ch;
  8012bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c0:	8b 00                	mov    (%eax),%eax
  8012c2:	8d 48 01             	lea    0x1(%eax),%ecx
  8012c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012c8:	89 0a                	mov    %ecx,(%edx)
  8012ca:	8b 55 08             	mov    0x8(%ebp),%edx
  8012cd:	88 10                	mov    %dl,(%eax)
}
  8012cf:	90                   	nop
  8012d0:	5d                   	pop    %ebp
  8012d1:	c3                   	ret    

008012d2 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012d2:	55                   	push   %ebp
  8012d3:	89 e5                	mov    %esp,%ebp
  8012d5:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012db:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e7:	01 d0                	add    %edx,%eax
  8012e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ec:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012f7:	74 06                	je     8012ff <vsnprintf+0x2d>
  8012f9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012fd:	7f 07                	jg     801306 <vsnprintf+0x34>
		return -E_INVAL;
  8012ff:	b8 03 00 00 00       	mov    $0x3,%eax
  801304:	eb 20                	jmp    801326 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801306:	ff 75 14             	pushl  0x14(%ebp)
  801309:	ff 75 10             	pushl  0x10(%ebp)
  80130c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80130f:	50                   	push   %eax
  801310:	68 9c 12 80 00       	push   $0x80129c
  801315:	e8 80 fb ff ff       	call   800e9a <vprintfmt>
  80131a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80131d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801320:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801323:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801326:	c9                   	leave  
  801327:	c3                   	ret    

00801328 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801328:	55                   	push   %ebp
  801329:	89 e5                	mov    %esp,%ebp
  80132b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80132e:	8d 45 10             	lea    0x10(%ebp),%eax
  801331:	83 c0 04             	add    $0x4,%eax
  801334:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801337:	8b 45 10             	mov    0x10(%ebp),%eax
  80133a:	ff 75 f4             	pushl  -0xc(%ebp)
  80133d:	50                   	push   %eax
  80133e:	ff 75 0c             	pushl  0xc(%ebp)
  801341:	ff 75 08             	pushl  0x8(%ebp)
  801344:	e8 89 ff ff ff       	call   8012d2 <vsnprintf>
  801349:	83 c4 10             	add    $0x10,%esp
  80134c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80134f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801352:	c9                   	leave  
  801353:	c3                   	ret    

00801354 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801354:	55                   	push   %ebp
  801355:	89 e5                	mov    %esp,%ebp
  801357:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80135a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801361:	eb 06                	jmp    801369 <strlen+0x15>
		n++;
  801363:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801366:	ff 45 08             	incl   0x8(%ebp)
  801369:	8b 45 08             	mov    0x8(%ebp),%eax
  80136c:	8a 00                	mov    (%eax),%al
  80136e:	84 c0                	test   %al,%al
  801370:	75 f1                	jne    801363 <strlen+0xf>
		n++;
	return n;
  801372:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801375:	c9                   	leave  
  801376:	c3                   	ret    

00801377 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801377:	55                   	push   %ebp
  801378:	89 e5                	mov    %esp,%ebp
  80137a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80137d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801384:	eb 09                	jmp    80138f <strnlen+0x18>
		n++;
  801386:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801389:	ff 45 08             	incl   0x8(%ebp)
  80138c:	ff 4d 0c             	decl   0xc(%ebp)
  80138f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801393:	74 09                	je     80139e <strnlen+0x27>
  801395:	8b 45 08             	mov    0x8(%ebp),%eax
  801398:	8a 00                	mov    (%eax),%al
  80139a:	84 c0                	test   %al,%al
  80139c:	75 e8                	jne    801386 <strnlen+0xf>
		n++;
	return n;
  80139e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013a1:	c9                   	leave  
  8013a2:	c3                   	ret    

008013a3 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013a3:	55                   	push   %ebp
  8013a4:	89 e5                	mov    %esp,%ebp
  8013a6:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ac:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013af:	90                   	nop
  8013b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b3:	8d 50 01             	lea    0x1(%eax),%edx
  8013b6:	89 55 08             	mov    %edx,0x8(%ebp)
  8013b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013bc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013bf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013c2:	8a 12                	mov    (%edx),%dl
  8013c4:	88 10                	mov    %dl,(%eax)
  8013c6:	8a 00                	mov    (%eax),%al
  8013c8:	84 c0                	test   %al,%al
  8013ca:	75 e4                	jne    8013b0 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013cf:	c9                   	leave  
  8013d0:	c3                   	ret    

008013d1 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013d1:	55                   	push   %ebp
  8013d2:	89 e5                	mov    %esp,%ebp
  8013d4:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013da:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013e4:	eb 1f                	jmp    801405 <strncpy+0x34>
		*dst++ = *src;
  8013e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e9:	8d 50 01             	lea    0x1(%eax),%edx
  8013ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f2:	8a 12                	mov    (%edx),%dl
  8013f4:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f9:	8a 00                	mov    (%eax),%al
  8013fb:	84 c0                	test   %al,%al
  8013fd:	74 03                	je     801402 <strncpy+0x31>
			src++;
  8013ff:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801402:	ff 45 fc             	incl   -0x4(%ebp)
  801405:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801408:	3b 45 10             	cmp    0x10(%ebp),%eax
  80140b:	72 d9                	jb     8013e6 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80140d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801410:	c9                   	leave  
  801411:	c3                   	ret    

00801412 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801412:	55                   	push   %ebp
  801413:	89 e5                	mov    %esp,%ebp
  801415:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801418:	8b 45 08             	mov    0x8(%ebp),%eax
  80141b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80141e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801422:	74 30                	je     801454 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801424:	eb 16                	jmp    80143c <strlcpy+0x2a>
			*dst++ = *src++;
  801426:	8b 45 08             	mov    0x8(%ebp),%eax
  801429:	8d 50 01             	lea    0x1(%eax),%edx
  80142c:	89 55 08             	mov    %edx,0x8(%ebp)
  80142f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801432:	8d 4a 01             	lea    0x1(%edx),%ecx
  801435:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801438:	8a 12                	mov    (%edx),%dl
  80143a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80143c:	ff 4d 10             	decl   0x10(%ebp)
  80143f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801443:	74 09                	je     80144e <strlcpy+0x3c>
  801445:	8b 45 0c             	mov    0xc(%ebp),%eax
  801448:	8a 00                	mov    (%eax),%al
  80144a:	84 c0                	test   %al,%al
  80144c:	75 d8                	jne    801426 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80144e:	8b 45 08             	mov    0x8(%ebp),%eax
  801451:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801454:	8b 55 08             	mov    0x8(%ebp),%edx
  801457:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80145a:	29 c2                	sub    %eax,%edx
  80145c:	89 d0                	mov    %edx,%eax
}
  80145e:	c9                   	leave  
  80145f:	c3                   	ret    

00801460 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801460:	55                   	push   %ebp
  801461:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801463:	eb 06                	jmp    80146b <strcmp+0xb>
		p++, q++;
  801465:	ff 45 08             	incl   0x8(%ebp)
  801468:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	8a 00                	mov    (%eax),%al
  801470:	84 c0                	test   %al,%al
  801472:	74 0e                	je     801482 <strcmp+0x22>
  801474:	8b 45 08             	mov    0x8(%ebp),%eax
  801477:	8a 10                	mov    (%eax),%dl
  801479:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147c:	8a 00                	mov    (%eax),%al
  80147e:	38 c2                	cmp    %al,%dl
  801480:	74 e3                	je     801465 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801482:	8b 45 08             	mov    0x8(%ebp),%eax
  801485:	8a 00                	mov    (%eax),%al
  801487:	0f b6 d0             	movzbl %al,%edx
  80148a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148d:	8a 00                	mov    (%eax),%al
  80148f:	0f b6 c0             	movzbl %al,%eax
  801492:	29 c2                	sub    %eax,%edx
  801494:	89 d0                	mov    %edx,%eax
}
  801496:	5d                   	pop    %ebp
  801497:	c3                   	ret    

00801498 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801498:	55                   	push   %ebp
  801499:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80149b:	eb 09                	jmp    8014a6 <strncmp+0xe>
		n--, p++, q++;
  80149d:	ff 4d 10             	decl   0x10(%ebp)
  8014a0:	ff 45 08             	incl   0x8(%ebp)
  8014a3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014a6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014aa:	74 17                	je     8014c3 <strncmp+0x2b>
  8014ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	84 c0                	test   %al,%al
  8014b3:	74 0e                	je     8014c3 <strncmp+0x2b>
  8014b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b8:	8a 10                	mov    (%eax),%dl
  8014ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bd:	8a 00                	mov    (%eax),%al
  8014bf:	38 c2                	cmp    %al,%dl
  8014c1:	74 da                	je     80149d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014c3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014c7:	75 07                	jne    8014d0 <strncmp+0x38>
		return 0;
  8014c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8014ce:	eb 14                	jmp    8014e4 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d3:	8a 00                	mov    (%eax),%al
  8014d5:	0f b6 d0             	movzbl %al,%edx
  8014d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014db:	8a 00                	mov    (%eax),%al
  8014dd:	0f b6 c0             	movzbl %al,%eax
  8014e0:	29 c2                	sub    %eax,%edx
  8014e2:	89 d0                	mov    %edx,%eax
}
  8014e4:	5d                   	pop    %ebp
  8014e5:	c3                   	ret    

008014e6 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014e6:	55                   	push   %ebp
  8014e7:	89 e5                	mov    %esp,%ebp
  8014e9:	83 ec 04             	sub    $0x4,%esp
  8014ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014f2:	eb 12                	jmp    801506 <strchr+0x20>
		if (*s == c)
  8014f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f7:	8a 00                	mov    (%eax),%al
  8014f9:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014fc:	75 05                	jne    801503 <strchr+0x1d>
			return (char *) s;
  8014fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801501:	eb 11                	jmp    801514 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801503:	ff 45 08             	incl   0x8(%ebp)
  801506:	8b 45 08             	mov    0x8(%ebp),%eax
  801509:	8a 00                	mov    (%eax),%al
  80150b:	84 c0                	test   %al,%al
  80150d:	75 e5                	jne    8014f4 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80150f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801514:	c9                   	leave  
  801515:	c3                   	ret    

00801516 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801516:	55                   	push   %ebp
  801517:	89 e5                	mov    %esp,%ebp
  801519:	83 ec 04             	sub    $0x4,%esp
  80151c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801522:	eb 0d                	jmp    801531 <strfind+0x1b>
		if (*s == c)
  801524:	8b 45 08             	mov    0x8(%ebp),%eax
  801527:	8a 00                	mov    (%eax),%al
  801529:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80152c:	74 0e                	je     80153c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80152e:	ff 45 08             	incl   0x8(%ebp)
  801531:	8b 45 08             	mov    0x8(%ebp),%eax
  801534:	8a 00                	mov    (%eax),%al
  801536:	84 c0                	test   %al,%al
  801538:	75 ea                	jne    801524 <strfind+0xe>
  80153a:	eb 01                	jmp    80153d <strfind+0x27>
		if (*s == c)
			break;
  80153c:	90                   	nop
	return (char *) s;
  80153d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801540:	c9                   	leave  
  801541:	c3                   	ret    

00801542 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801542:	55                   	push   %ebp
  801543:	89 e5                	mov    %esp,%ebp
  801545:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801548:	8b 45 08             	mov    0x8(%ebp),%eax
  80154b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80154e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801552:	76 63                	jbe    8015b7 <memset+0x75>
		uint64 data_block = c;
  801554:	8b 45 0c             	mov    0xc(%ebp),%eax
  801557:	99                   	cltd   
  801558:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80155b:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80155e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801561:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801564:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801568:	c1 e0 08             	shl    $0x8,%eax
  80156b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80156e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801571:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801574:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801577:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80157b:	c1 e0 10             	shl    $0x10,%eax
  80157e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801581:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801584:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801587:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80158a:	89 c2                	mov    %eax,%edx
  80158c:	b8 00 00 00 00       	mov    $0x0,%eax
  801591:	09 45 f0             	or     %eax,-0x10(%ebp)
  801594:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801597:	eb 18                	jmp    8015b1 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801599:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80159c:	8d 41 08             	lea    0x8(%ecx),%eax
  80159f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015a8:	89 01                	mov    %eax,(%ecx)
  8015aa:	89 51 04             	mov    %edx,0x4(%ecx)
  8015ad:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015b1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015b5:	77 e2                	ja     801599 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015b7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015bb:	74 23                	je     8015e0 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015c0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015c3:	eb 0e                	jmp    8015d3 <memset+0x91>
			*p8++ = (uint8)c;
  8015c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015c8:	8d 50 01             	lea    0x1(%eax),%edx
  8015cb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d1:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015d9:	89 55 10             	mov    %edx,0x10(%ebp)
  8015dc:	85 c0                	test   %eax,%eax
  8015de:	75 e5                	jne    8015c5 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015e0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015e3:	c9                   	leave  
  8015e4:	c3                   	ret    

008015e5 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015e5:	55                   	push   %ebp
  8015e6:	89 e5                	mov    %esp,%ebp
  8015e8:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ee:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015f7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015fb:	76 24                	jbe    801621 <memcpy+0x3c>
		while(n >= 8){
  8015fd:	eb 1c                	jmp    80161b <memcpy+0x36>
			*d64 = *s64;
  8015ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801602:	8b 50 04             	mov    0x4(%eax),%edx
  801605:	8b 00                	mov    (%eax),%eax
  801607:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80160a:	89 01                	mov    %eax,(%ecx)
  80160c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80160f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801613:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801617:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80161b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80161f:	77 de                	ja     8015ff <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801621:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801625:	74 31                	je     801658 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801627:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80162a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80162d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801630:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801633:	eb 16                	jmp    80164b <memcpy+0x66>
			*d8++ = *s8++;
  801635:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801638:	8d 50 01             	lea    0x1(%eax),%edx
  80163b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80163e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801641:	8d 4a 01             	lea    0x1(%edx),%ecx
  801644:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801647:	8a 12                	mov    (%edx),%dl
  801649:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80164b:	8b 45 10             	mov    0x10(%ebp),%eax
  80164e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801651:	89 55 10             	mov    %edx,0x10(%ebp)
  801654:	85 c0                	test   %eax,%eax
  801656:	75 dd                	jne    801635 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801658:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
  801660:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801663:	8b 45 0c             	mov    0xc(%ebp),%eax
  801666:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801669:	8b 45 08             	mov    0x8(%ebp),%eax
  80166c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80166f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801672:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801675:	73 50                	jae    8016c7 <memmove+0x6a>
  801677:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80167a:	8b 45 10             	mov    0x10(%ebp),%eax
  80167d:	01 d0                	add    %edx,%eax
  80167f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801682:	76 43                	jbe    8016c7 <memmove+0x6a>
		s += n;
  801684:	8b 45 10             	mov    0x10(%ebp),%eax
  801687:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80168a:	8b 45 10             	mov    0x10(%ebp),%eax
  80168d:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801690:	eb 10                	jmp    8016a2 <memmove+0x45>
			*--d = *--s;
  801692:	ff 4d f8             	decl   -0x8(%ebp)
  801695:	ff 4d fc             	decl   -0x4(%ebp)
  801698:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169b:	8a 10                	mov    (%eax),%dl
  80169d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016a0:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016a8:	89 55 10             	mov    %edx,0x10(%ebp)
  8016ab:	85 c0                	test   %eax,%eax
  8016ad:	75 e3                	jne    801692 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016af:	eb 23                	jmp    8016d4 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016b4:	8d 50 01             	lea    0x1(%eax),%edx
  8016b7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016bd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016c0:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016c3:	8a 12                	mov    (%edx),%dl
  8016c5:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016ca:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016cd:	89 55 10             	mov    %edx,0x10(%ebp)
  8016d0:	85 c0                	test   %eax,%eax
  8016d2:	75 dd                	jne    8016b1 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016d4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016d7:	c9                   	leave  
  8016d8:	c3                   	ret    

008016d9 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016d9:	55                   	push   %ebp
  8016da:	89 e5                	mov    %esp,%ebp
  8016dc:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e8:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016eb:	eb 2a                	jmp    801717 <memcmp+0x3e>
		if (*s1 != *s2)
  8016ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f0:	8a 10                	mov    (%eax),%dl
  8016f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f5:	8a 00                	mov    (%eax),%al
  8016f7:	38 c2                	cmp    %al,%dl
  8016f9:	74 16                	je     801711 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016fe:	8a 00                	mov    (%eax),%al
  801700:	0f b6 d0             	movzbl %al,%edx
  801703:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801706:	8a 00                	mov    (%eax),%al
  801708:	0f b6 c0             	movzbl %al,%eax
  80170b:	29 c2                	sub    %eax,%edx
  80170d:	89 d0                	mov    %edx,%eax
  80170f:	eb 18                	jmp    801729 <memcmp+0x50>
		s1++, s2++;
  801711:	ff 45 fc             	incl   -0x4(%ebp)
  801714:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801717:	8b 45 10             	mov    0x10(%ebp),%eax
  80171a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80171d:	89 55 10             	mov    %edx,0x10(%ebp)
  801720:	85 c0                	test   %eax,%eax
  801722:	75 c9                	jne    8016ed <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801724:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
  80172e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801731:	8b 55 08             	mov    0x8(%ebp),%edx
  801734:	8b 45 10             	mov    0x10(%ebp),%eax
  801737:	01 d0                	add    %edx,%eax
  801739:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80173c:	eb 15                	jmp    801753 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80173e:	8b 45 08             	mov    0x8(%ebp),%eax
  801741:	8a 00                	mov    (%eax),%al
  801743:	0f b6 d0             	movzbl %al,%edx
  801746:	8b 45 0c             	mov    0xc(%ebp),%eax
  801749:	0f b6 c0             	movzbl %al,%eax
  80174c:	39 c2                	cmp    %eax,%edx
  80174e:	74 0d                	je     80175d <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801750:	ff 45 08             	incl   0x8(%ebp)
  801753:	8b 45 08             	mov    0x8(%ebp),%eax
  801756:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801759:	72 e3                	jb     80173e <memfind+0x13>
  80175b:	eb 01                	jmp    80175e <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80175d:	90                   	nop
	return (void *) s;
  80175e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
  801766:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801769:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801770:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801777:	eb 03                	jmp    80177c <strtol+0x19>
		s++;
  801779:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80177c:	8b 45 08             	mov    0x8(%ebp),%eax
  80177f:	8a 00                	mov    (%eax),%al
  801781:	3c 20                	cmp    $0x20,%al
  801783:	74 f4                	je     801779 <strtol+0x16>
  801785:	8b 45 08             	mov    0x8(%ebp),%eax
  801788:	8a 00                	mov    (%eax),%al
  80178a:	3c 09                	cmp    $0x9,%al
  80178c:	74 eb                	je     801779 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80178e:	8b 45 08             	mov    0x8(%ebp),%eax
  801791:	8a 00                	mov    (%eax),%al
  801793:	3c 2b                	cmp    $0x2b,%al
  801795:	75 05                	jne    80179c <strtol+0x39>
		s++;
  801797:	ff 45 08             	incl   0x8(%ebp)
  80179a:	eb 13                	jmp    8017af <strtol+0x4c>
	else if (*s == '-')
  80179c:	8b 45 08             	mov    0x8(%ebp),%eax
  80179f:	8a 00                	mov    (%eax),%al
  8017a1:	3c 2d                	cmp    $0x2d,%al
  8017a3:	75 0a                	jne    8017af <strtol+0x4c>
		s++, neg = 1;
  8017a5:	ff 45 08             	incl   0x8(%ebp)
  8017a8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017af:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017b3:	74 06                	je     8017bb <strtol+0x58>
  8017b5:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017b9:	75 20                	jne    8017db <strtol+0x78>
  8017bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017be:	8a 00                	mov    (%eax),%al
  8017c0:	3c 30                	cmp    $0x30,%al
  8017c2:	75 17                	jne    8017db <strtol+0x78>
  8017c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c7:	40                   	inc    %eax
  8017c8:	8a 00                	mov    (%eax),%al
  8017ca:	3c 78                	cmp    $0x78,%al
  8017cc:	75 0d                	jne    8017db <strtol+0x78>
		s += 2, base = 16;
  8017ce:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017d2:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017d9:	eb 28                	jmp    801803 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017df:	75 15                	jne    8017f6 <strtol+0x93>
  8017e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e4:	8a 00                	mov    (%eax),%al
  8017e6:	3c 30                	cmp    $0x30,%al
  8017e8:	75 0c                	jne    8017f6 <strtol+0x93>
		s++, base = 8;
  8017ea:	ff 45 08             	incl   0x8(%ebp)
  8017ed:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017f4:	eb 0d                	jmp    801803 <strtol+0xa0>
	else if (base == 0)
  8017f6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017fa:	75 07                	jne    801803 <strtol+0xa0>
		base = 10;
  8017fc:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801803:	8b 45 08             	mov    0x8(%ebp),%eax
  801806:	8a 00                	mov    (%eax),%al
  801808:	3c 2f                	cmp    $0x2f,%al
  80180a:	7e 19                	jle    801825 <strtol+0xc2>
  80180c:	8b 45 08             	mov    0x8(%ebp),%eax
  80180f:	8a 00                	mov    (%eax),%al
  801811:	3c 39                	cmp    $0x39,%al
  801813:	7f 10                	jg     801825 <strtol+0xc2>
			dig = *s - '0';
  801815:	8b 45 08             	mov    0x8(%ebp),%eax
  801818:	8a 00                	mov    (%eax),%al
  80181a:	0f be c0             	movsbl %al,%eax
  80181d:	83 e8 30             	sub    $0x30,%eax
  801820:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801823:	eb 42                	jmp    801867 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801825:	8b 45 08             	mov    0x8(%ebp),%eax
  801828:	8a 00                	mov    (%eax),%al
  80182a:	3c 60                	cmp    $0x60,%al
  80182c:	7e 19                	jle    801847 <strtol+0xe4>
  80182e:	8b 45 08             	mov    0x8(%ebp),%eax
  801831:	8a 00                	mov    (%eax),%al
  801833:	3c 7a                	cmp    $0x7a,%al
  801835:	7f 10                	jg     801847 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801837:	8b 45 08             	mov    0x8(%ebp),%eax
  80183a:	8a 00                	mov    (%eax),%al
  80183c:	0f be c0             	movsbl %al,%eax
  80183f:	83 e8 57             	sub    $0x57,%eax
  801842:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801845:	eb 20                	jmp    801867 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801847:	8b 45 08             	mov    0x8(%ebp),%eax
  80184a:	8a 00                	mov    (%eax),%al
  80184c:	3c 40                	cmp    $0x40,%al
  80184e:	7e 39                	jle    801889 <strtol+0x126>
  801850:	8b 45 08             	mov    0x8(%ebp),%eax
  801853:	8a 00                	mov    (%eax),%al
  801855:	3c 5a                	cmp    $0x5a,%al
  801857:	7f 30                	jg     801889 <strtol+0x126>
			dig = *s - 'A' + 10;
  801859:	8b 45 08             	mov    0x8(%ebp),%eax
  80185c:	8a 00                	mov    (%eax),%al
  80185e:	0f be c0             	movsbl %al,%eax
  801861:	83 e8 37             	sub    $0x37,%eax
  801864:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801867:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80186d:	7d 19                	jge    801888 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80186f:	ff 45 08             	incl   0x8(%ebp)
  801872:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801875:	0f af 45 10          	imul   0x10(%ebp),%eax
  801879:	89 c2                	mov    %eax,%edx
  80187b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187e:	01 d0                	add    %edx,%eax
  801880:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801883:	e9 7b ff ff ff       	jmp    801803 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801888:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801889:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80188d:	74 08                	je     801897 <strtol+0x134>
		*endptr = (char *) s;
  80188f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801892:	8b 55 08             	mov    0x8(%ebp),%edx
  801895:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801897:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80189b:	74 07                	je     8018a4 <strtol+0x141>
  80189d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018a0:	f7 d8                	neg    %eax
  8018a2:	eb 03                	jmp    8018a7 <strtol+0x144>
  8018a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018a7:	c9                   	leave  
  8018a8:	c3                   	ret    

008018a9 <ltostr>:

void
ltostr(long value, char *str)
{
  8018a9:	55                   	push   %ebp
  8018aa:	89 e5                	mov    %esp,%ebp
  8018ac:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018af:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018b6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018bd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018c1:	79 13                	jns    8018d6 <ltostr+0x2d>
	{
		neg = 1;
  8018c3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018cd:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018d0:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018d3:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d9:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018de:	99                   	cltd   
  8018df:	f7 f9                	idiv   %ecx
  8018e1:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018e7:	8d 50 01             	lea    0x1(%eax),%edx
  8018ea:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018ed:	89 c2                	mov    %eax,%edx
  8018ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f2:	01 d0                	add    %edx,%eax
  8018f4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018f7:	83 c2 30             	add    $0x30,%edx
  8018fa:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018fc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018ff:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801904:	f7 e9                	imul   %ecx
  801906:	c1 fa 02             	sar    $0x2,%edx
  801909:	89 c8                	mov    %ecx,%eax
  80190b:	c1 f8 1f             	sar    $0x1f,%eax
  80190e:	29 c2                	sub    %eax,%edx
  801910:	89 d0                	mov    %edx,%eax
  801912:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801915:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801919:	75 bb                	jne    8018d6 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80191b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801922:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801925:	48                   	dec    %eax
  801926:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801929:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80192d:	74 3d                	je     80196c <ltostr+0xc3>
		start = 1 ;
  80192f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801936:	eb 34                	jmp    80196c <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801938:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80193b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80193e:	01 d0                	add    %edx,%eax
  801940:	8a 00                	mov    (%eax),%al
  801942:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801945:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801948:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194b:	01 c2                	add    %eax,%edx
  80194d:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801950:	8b 45 0c             	mov    0xc(%ebp),%eax
  801953:	01 c8                	add    %ecx,%eax
  801955:	8a 00                	mov    (%eax),%al
  801957:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801959:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80195c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195f:	01 c2                	add    %eax,%edx
  801961:	8a 45 eb             	mov    -0x15(%ebp),%al
  801964:	88 02                	mov    %al,(%edx)
		start++ ;
  801966:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801969:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80196c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80196f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801972:	7c c4                	jl     801938 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801974:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801977:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197a:	01 d0                	add    %edx,%eax
  80197c:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80197f:	90                   	nop
  801980:	c9                   	leave  
  801981:	c3                   	ret    

00801982 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801982:	55                   	push   %ebp
  801983:	89 e5                	mov    %esp,%ebp
  801985:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801988:	ff 75 08             	pushl  0x8(%ebp)
  80198b:	e8 c4 f9 ff ff       	call   801354 <strlen>
  801990:	83 c4 04             	add    $0x4,%esp
  801993:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801996:	ff 75 0c             	pushl  0xc(%ebp)
  801999:	e8 b6 f9 ff ff       	call   801354 <strlen>
  80199e:	83 c4 04             	add    $0x4,%esp
  8019a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019a4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019b2:	eb 17                	jmp    8019cb <strcconcat+0x49>
		final[s] = str1[s] ;
  8019b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8019ba:	01 c2                	add    %eax,%edx
  8019bc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c2:	01 c8                	add    %ecx,%eax
  8019c4:	8a 00                	mov    (%eax),%al
  8019c6:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019c8:	ff 45 fc             	incl   -0x4(%ebp)
  8019cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ce:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019d1:	7c e1                	jl     8019b4 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019d3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019da:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019e1:	eb 1f                	jmp    801a02 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019e6:	8d 50 01             	lea    0x1(%eax),%edx
  8019e9:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019ec:	89 c2                	mov    %eax,%edx
  8019ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f1:	01 c2                	add    %eax,%edx
  8019f3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f9:	01 c8                	add    %ecx,%eax
  8019fb:	8a 00                	mov    (%eax),%al
  8019fd:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8019ff:	ff 45 f8             	incl   -0x8(%ebp)
  801a02:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a05:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a08:	7c d9                	jl     8019e3 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a0a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a0d:	8b 45 10             	mov    0x10(%ebp),%eax
  801a10:	01 d0                	add    %edx,%eax
  801a12:	c6 00 00             	movb   $0x0,(%eax)
}
  801a15:	90                   	nop
  801a16:	c9                   	leave  
  801a17:	c3                   	ret    

00801a18 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a18:	55                   	push   %ebp
  801a19:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a1b:	8b 45 14             	mov    0x14(%ebp),%eax
  801a1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a24:	8b 45 14             	mov    0x14(%ebp),%eax
  801a27:	8b 00                	mov    (%eax),%eax
  801a29:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a30:	8b 45 10             	mov    0x10(%ebp),%eax
  801a33:	01 d0                	add    %edx,%eax
  801a35:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a3b:	eb 0c                	jmp    801a49 <strsplit+0x31>
			*string++ = 0;
  801a3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a40:	8d 50 01             	lea    0x1(%eax),%edx
  801a43:	89 55 08             	mov    %edx,0x8(%ebp)
  801a46:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a49:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4c:	8a 00                	mov    (%eax),%al
  801a4e:	84 c0                	test   %al,%al
  801a50:	74 18                	je     801a6a <strsplit+0x52>
  801a52:	8b 45 08             	mov    0x8(%ebp),%eax
  801a55:	8a 00                	mov    (%eax),%al
  801a57:	0f be c0             	movsbl %al,%eax
  801a5a:	50                   	push   %eax
  801a5b:	ff 75 0c             	pushl  0xc(%ebp)
  801a5e:	e8 83 fa ff ff       	call   8014e6 <strchr>
  801a63:	83 c4 08             	add    $0x8,%esp
  801a66:	85 c0                	test   %eax,%eax
  801a68:	75 d3                	jne    801a3d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6d:	8a 00                	mov    (%eax),%al
  801a6f:	84 c0                	test   %al,%al
  801a71:	74 5a                	je     801acd <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a73:	8b 45 14             	mov    0x14(%ebp),%eax
  801a76:	8b 00                	mov    (%eax),%eax
  801a78:	83 f8 0f             	cmp    $0xf,%eax
  801a7b:	75 07                	jne    801a84 <strsplit+0x6c>
		{
			return 0;
  801a7d:	b8 00 00 00 00       	mov    $0x0,%eax
  801a82:	eb 66                	jmp    801aea <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a84:	8b 45 14             	mov    0x14(%ebp),%eax
  801a87:	8b 00                	mov    (%eax),%eax
  801a89:	8d 48 01             	lea    0x1(%eax),%ecx
  801a8c:	8b 55 14             	mov    0x14(%ebp),%edx
  801a8f:	89 0a                	mov    %ecx,(%edx)
  801a91:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a98:	8b 45 10             	mov    0x10(%ebp),%eax
  801a9b:	01 c2                	add    %eax,%edx
  801a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa0:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801aa2:	eb 03                	jmp    801aa7 <strsplit+0x8f>
			string++;
  801aa4:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaa:	8a 00                	mov    (%eax),%al
  801aac:	84 c0                	test   %al,%al
  801aae:	74 8b                	je     801a3b <strsplit+0x23>
  801ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab3:	8a 00                	mov    (%eax),%al
  801ab5:	0f be c0             	movsbl %al,%eax
  801ab8:	50                   	push   %eax
  801ab9:	ff 75 0c             	pushl  0xc(%ebp)
  801abc:	e8 25 fa ff ff       	call   8014e6 <strchr>
  801ac1:	83 c4 08             	add    $0x8,%esp
  801ac4:	85 c0                	test   %eax,%eax
  801ac6:	74 dc                	je     801aa4 <strsplit+0x8c>
			string++;
	}
  801ac8:	e9 6e ff ff ff       	jmp    801a3b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801acd:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ace:	8b 45 14             	mov    0x14(%ebp),%eax
  801ad1:	8b 00                	mov    (%eax),%eax
  801ad3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ada:	8b 45 10             	mov    0x10(%ebp),%eax
  801add:	01 d0                	add    %edx,%eax
  801adf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ae5:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801aea:	c9                   	leave  
  801aeb:	c3                   	ret    

00801aec <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801aec:	55                   	push   %ebp
  801aed:	89 e5                	mov    %esp,%ebp
  801aef:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801af2:	8b 45 08             	mov    0x8(%ebp),%eax
  801af5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801af8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801aff:	eb 4a                	jmp    801b4b <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b01:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b04:	8b 45 08             	mov    0x8(%ebp),%eax
  801b07:	01 c2                	add    %eax,%edx
  801b09:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b0f:	01 c8                	add    %ecx,%eax
  801b11:	8a 00                	mov    (%eax),%al
  801b13:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b18:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b1b:	01 d0                	add    %edx,%eax
  801b1d:	8a 00                	mov    (%eax),%al
  801b1f:	3c 40                	cmp    $0x40,%al
  801b21:	7e 25                	jle    801b48 <str2lower+0x5c>
  801b23:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b26:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b29:	01 d0                	add    %edx,%eax
  801b2b:	8a 00                	mov    (%eax),%al
  801b2d:	3c 5a                	cmp    $0x5a,%al
  801b2f:	7f 17                	jg     801b48 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b31:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b34:	8b 45 08             	mov    0x8(%ebp),%eax
  801b37:	01 d0                	add    %edx,%eax
  801b39:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b3c:	8b 55 08             	mov    0x8(%ebp),%edx
  801b3f:	01 ca                	add    %ecx,%edx
  801b41:	8a 12                	mov    (%edx),%dl
  801b43:	83 c2 20             	add    $0x20,%edx
  801b46:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b48:	ff 45 fc             	incl   -0x4(%ebp)
  801b4b:	ff 75 0c             	pushl  0xc(%ebp)
  801b4e:	e8 01 f8 ff ff       	call   801354 <strlen>
  801b53:	83 c4 04             	add    $0x4,%esp
  801b56:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b59:	7f a6                	jg     801b01 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b5b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b5e:	c9                   	leave  
  801b5f:	c3                   	ret    

00801b60 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b60:	55                   	push   %ebp
  801b61:	89 e5                	mov    %esp,%ebp
  801b63:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b66:	a1 08 40 80 00       	mov    0x804008,%eax
  801b6b:	85 c0                	test   %eax,%eax
  801b6d:	74 2d                	je     801b9c <uheap_init+0x3c>
	{
		buddy_init();
  801b6f:	e8 87 06 00 00       	call   8021fb <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b74:	e8 31 05 00 00       	call   8020aa <sys_get_uheap_strategy>
  801b79:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801b7e:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801b85:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b88:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801b8f:	00 00 80 
		__firstTimeFlag = 0;
  801b92:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801b99:	00 00 00 
	}
}
  801b9c:	90                   	nop
  801b9d:	c9                   	leave  
  801b9e:	c3                   	ret    

00801b9f <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801b9f:	55                   	push   %ebp
  801ba0:	89 e5                	mov    %esp,%ebp
  801ba2:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801ba5:	83 ec 04             	sub    $0x4,%esp
  801ba8:	68 68 34 80 00       	push   $0x803468
  801bad:	6a 25                	push   $0x25
  801baf:	68 99 34 80 00       	push   $0x803499
  801bb4:	e8 f4 ed ff ff       	call   8009ad <_panic>

00801bb9 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801bb9:	55                   	push   %ebp
  801bba:	89 e5                	mov    %esp,%ebp
  801bbc:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801bbf:	83 ec 04             	sub    $0x4,%esp
  801bc2:	68 a8 34 80 00       	push   $0x8034a8
  801bc7:	6a 2f                	push   $0x2f
  801bc9:	68 99 34 80 00       	push   $0x803499
  801bce:	e8 da ed ff ff       	call   8009ad <_panic>

00801bd3 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801bd3:	55                   	push   %ebp
  801bd4:	89 e5                	mov    %esp,%ebp
  801bd6:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801bd9:	e8 82 ff ff ff       	call   801b60 <uheap_init>
	if (size == 0) return NULL ;
  801bde:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801be2:	75 07                	jne    801beb <malloc+0x18>
  801be4:	b8 00 00 00 00       	mov    $0x0,%eax
  801be9:	eb 14                	jmp    801bff <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801beb:	83 ec 04             	sub    $0x4,%esp
  801bee:	68 dc 34 80 00       	push   $0x8034dc
  801bf3:	6a 43                	push   $0x43
  801bf5:	68 99 34 80 00       	push   $0x803499
  801bfa:	e8 ae ed ff ff       	call   8009ad <_panic>
}
  801bff:	c9                   	leave  
  801c00:	c3                   	ret    

00801c01 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801c01:	55                   	push   %ebp
  801c02:	89 e5                	mov    %esp,%ebp
  801c04:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801c07:	83 ec 04             	sub    $0x4,%esp
  801c0a:	68 04 35 80 00       	push   $0x803504
  801c0f:	6a 4e                	push   $0x4e
  801c11:	68 99 34 80 00       	push   $0x803499
  801c16:	e8 92 ed ff ff       	call   8009ad <_panic>

00801c1b <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c1b:	55                   	push   %ebp
  801c1c:	89 e5                	mov    %esp,%ebp
  801c1e:	83 ec 18             	sub    $0x18,%esp
  801c21:	8b 45 10             	mov    0x10(%ebp),%eax
  801c24:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c27:	e8 34 ff ff ff       	call   801b60 <uheap_init>
	if (size == 0) return NULL ;
  801c2c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c30:	75 07                	jne    801c39 <smalloc+0x1e>
  801c32:	b8 00 00 00 00       	mov    $0x0,%eax
  801c37:	eb 14                	jmp    801c4d <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801c39:	83 ec 04             	sub    $0x4,%esp
  801c3c:	68 28 35 80 00       	push   $0x803528
  801c41:	6a 5f                	push   $0x5f
  801c43:	68 99 34 80 00       	push   $0x803499
  801c48:	e8 60 ed ff ff       	call   8009ad <_panic>
}
  801c4d:	c9                   	leave  
  801c4e:	c3                   	ret    

00801c4f <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c4f:	55                   	push   %ebp
  801c50:	89 e5                	mov    %esp,%ebp
  801c52:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c55:	e8 06 ff ff ff       	call   801b60 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801c5a:	83 ec 04             	sub    $0x4,%esp
  801c5d:	68 50 35 80 00       	push   $0x803550
  801c62:	6a 6f                	push   $0x6f
  801c64:	68 99 34 80 00       	push   $0x803499
  801c69:	e8 3f ed ff ff       	call   8009ad <_panic>

00801c6e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801c6e:	55                   	push   %ebp
  801c6f:	89 e5                	mov    %esp,%ebp
  801c71:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801c74:	83 ec 04             	sub    $0x4,%esp
  801c77:	68 74 35 80 00       	push   $0x803574
  801c7c:	6a 7e                	push   $0x7e
  801c7e:	68 99 34 80 00       	push   $0x803499
  801c83:	e8 25 ed ff ff       	call   8009ad <_panic>

00801c88 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801c88:	55                   	push   %ebp
  801c89:	89 e5                	mov    %esp,%ebp
  801c8b:	57                   	push   %edi
  801c8c:	56                   	push   %esi
  801c8d:	53                   	push   %ebx
  801c8e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801c91:	8b 45 08             	mov    0x8(%ebp),%eax
  801c94:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c97:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c9a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c9d:	8b 7d 18             	mov    0x18(%ebp),%edi
  801ca0:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801ca3:	cd 30                	int    $0x30
  801ca5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801ca8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801cab:	83 c4 10             	add    $0x10,%esp
  801cae:	5b                   	pop    %ebx
  801caf:	5e                   	pop    %esi
  801cb0:	5f                   	pop    %edi
  801cb1:	5d                   	pop    %ebp
  801cb2:	c3                   	ret    

00801cb3 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801cb3:	55                   	push   %ebp
  801cb4:	89 e5                	mov    %esp,%ebp
  801cb6:	83 ec 04             	sub    $0x4,%esp
  801cb9:	8b 45 10             	mov    0x10(%ebp),%eax
  801cbc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801cbf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801cc2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801cc6:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc9:	6a 00                	push   $0x0
  801ccb:	51                   	push   %ecx
  801ccc:	52                   	push   %edx
  801ccd:	ff 75 0c             	pushl  0xc(%ebp)
  801cd0:	50                   	push   %eax
  801cd1:	6a 00                	push   $0x0
  801cd3:	e8 b0 ff ff ff       	call   801c88 <syscall>
  801cd8:	83 c4 18             	add    $0x18,%esp
}
  801cdb:	90                   	nop
  801cdc:	c9                   	leave  
  801cdd:	c3                   	ret    

00801cde <sys_cgetc>:

int
sys_cgetc(void)
{
  801cde:	55                   	push   %ebp
  801cdf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801ce1:	6a 00                	push   $0x0
  801ce3:	6a 00                	push   $0x0
  801ce5:	6a 00                	push   $0x0
  801ce7:	6a 00                	push   $0x0
  801ce9:	6a 00                	push   $0x0
  801ceb:	6a 02                	push   $0x2
  801ced:	e8 96 ff ff ff       	call   801c88 <syscall>
  801cf2:	83 c4 18             	add    $0x18,%esp
}
  801cf5:	c9                   	leave  
  801cf6:	c3                   	ret    

00801cf7 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801cf7:	55                   	push   %ebp
  801cf8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801cfa:	6a 00                	push   $0x0
  801cfc:	6a 00                	push   $0x0
  801cfe:	6a 00                	push   $0x0
  801d00:	6a 00                	push   $0x0
  801d02:	6a 00                	push   $0x0
  801d04:	6a 03                	push   $0x3
  801d06:	e8 7d ff ff ff       	call   801c88 <syscall>
  801d0b:	83 c4 18             	add    $0x18,%esp
}
  801d0e:	90                   	nop
  801d0f:	c9                   	leave  
  801d10:	c3                   	ret    

00801d11 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d11:	55                   	push   %ebp
  801d12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d14:	6a 00                	push   $0x0
  801d16:	6a 00                	push   $0x0
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 04                	push   $0x4
  801d20:	e8 63 ff ff ff       	call   801c88 <syscall>
  801d25:	83 c4 18             	add    $0x18,%esp
}
  801d28:	90                   	nop
  801d29:	c9                   	leave  
  801d2a:	c3                   	ret    

00801d2b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d2b:	55                   	push   %ebp
  801d2c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d2e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d31:	8b 45 08             	mov    0x8(%ebp),%eax
  801d34:	6a 00                	push   $0x0
  801d36:	6a 00                	push   $0x0
  801d38:	6a 00                	push   $0x0
  801d3a:	52                   	push   %edx
  801d3b:	50                   	push   %eax
  801d3c:	6a 08                	push   $0x8
  801d3e:	e8 45 ff ff ff       	call   801c88 <syscall>
  801d43:	83 c4 18             	add    $0x18,%esp
}
  801d46:	c9                   	leave  
  801d47:	c3                   	ret    

00801d48 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d48:	55                   	push   %ebp
  801d49:	89 e5                	mov    %esp,%ebp
  801d4b:	56                   	push   %esi
  801d4c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d4d:	8b 75 18             	mov    0x18(%ebp),%esi
  801d50:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d53:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d56:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d59:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5c:	56                   	push   %esi
  801d5d:	53                   	push   %ebx
  801d5e:	51                   	push   %ecx
  801d5f:	52                   	push   %edx
  801d60:	50                   	push   %eax
  801d61:	6a 09                	push   $0x9
  801d63:	e8 20 ff ff ff       	call   801c88 <syscall>
  801d68:	83 c4 18             	add    $0x18,%esp
}
  801d6b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d6e:	5b                   	pop    %ebx
  801d6f:	5e                   	pop    %esi
  801d70:	5d                   	pop    %ebp
  801d71:	c3                   	ret    

00801d72 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d72:	55                   	push   %ebp
  801d73:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d75:	6a 00                	push   $0x0
  801d77:	6a 00                	push   $0x0
  801d79:	6a 00                	push   $0x0
  801d7b:	6a 00                	push   $0x0
  801d7d:	ff 75 08             	pushl  0x8(%ebp)
  801d80:	6a 0a                	push   $0xa
  801d82:	e8 01 ff ff ff       	call   801c88 <syscall>
  801d87:	83 c4 18             	add    $0x18,%esp
}
  801d8a:	c9                   	leave  
  801d8b:	c3                   	ret    

00801d8c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801d8c:	55                   	push   %ebp
  801d8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801d8f:	6a 00                	push   $0x0
  801d91:	6a 00                	push   $0x0
  801d93:	6a 00                	push   $0x0
  801d95:	ff 75 0c             	pushl  0xc(%ebp)
  801d98:	ff 75 08             	pushl  0x8(%ebp)
  801d9b:	6a 0b                	push   $0xb
  801d9d:	e8 e6 fe ff ff       	call   801c88 <syscall>
  801da2:	83 c4 18             	add    $0x18,%esp
}
  801da5:	c9                   	leave  
  801da6:	c3                   	ret    

00801da7 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801da7:	55                   	push   %ebp
  801da8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801daa:	6a 00                	push   $0x0
  801dac:	6a 00                	push   $0x0
  801dae:	6a 00                	push   $0x0
  801db0:	6a 00                	push   $0x0
  801db2:	6a 00                	push   $0x0
  801db4:	6a 0c                	push   $0xc
  801db6:	e8 cd fe ff ff       	call   801c88 <syscall>
  801dbb:	83 c4 18             	add    $0x18,%esp
}
  801dbe:	c9                   	leave  
  801dbf:	c3                   	ret    

00801dc0 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801dc0:	55                   	push   %ebp
  801dc1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801dc3:	6a 00                	push   $0x0
  801dc5:	6a 00                	push   $0x0
  801dc7:	6a 00                	push   $0x0
  801dc9:	6a 00                	push   $0x0
  801dcb:	6a 00                	push   $0x0
  801dcd:	6a 0d                	push   $0xd
  801dcf:	e8 b4 fe ff ff       	call   801c88 <syscall>
  801dd4:	83 c4 18             	add    $0x18,%esp
}
  801dd7:	c9                   	leave  
  801dd8:	c3                   	ret    

00801dd9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801dd9:	55                   	push   %ebp
  801dda:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ddc:	6a 00                	push   $0x0
  801dde:	6a 00                	push   $0x0
  801de0:	6a 00                	push   $0x0
  801de2:	6a 00                	push   $0x0
  801de4:	6a 00                	push   $0x0
  801de6:	6a 0e                	push   $0xe
  801de8:	e8 9b fe ff ff       	call   801c88 <syscall>
  801ded:	83 c4 18             	add    $0x18,%esp
}
  801df0:	c9                   	leave  
  801df1:	c3                   	ret    

00801df2 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801df2:	55                   	push   %ebp
  801df3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801df5:	6a 00                	push   $0x0
  801df7:	6a 00                	push   $0x0
  801df9:	6a 00                	push   $0x0
  801dfb:	6a 00                	push   $0x0
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 0f                	push   $0xf
  801e01:	e8 82 fe ff ff       	call   801c88 <syscall>
  801e06:	83 c4 18             	add    $0x18,%esp
}
  801e09:	c9                   	leave  
  801e0a:	c3                   	ret    

00801e0b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e0b:	55                   	push   %ebp
  801e0c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e0e:	6a 00                	push   $0x0
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	ff 75 08             	pushl  0x8(%ebp)
  801e19:	6a 10                	push   $0x10
  801e1b:	e8 68 fe ff ff       	call   801c88 <syscall>
  801e20:	83 c4 18             	add    $0x18,%esp
}
  801e23:	c9                   	leave  
  801e24:	c3                   	ret    

00801e25 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e25:	55                   	push   %ebp
  801e26:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	6a 11                	push   $0x11
  801e34:	e8 4f fe ff ff       	call   801c88 <syscall>
  801e39:	83 c4 18             	add    $0x18,%esp
}
  801e3c:	90                   	nop
  801e3d:	c9                   	leave  
  801e3e:	c3                   	ret    

00801e3f <sys_cputc>:

void
sys_cputc(const char c)
{
  801e3f:	55                   	push   %ebp
  801e40:	89 e5                	mov    %esp,%ebp
  801e42:	83 ec 04             	sub    $0x4,%esp
  801e45:	8b 45 08             	mov    0x8(%ebp),%eax
  801e48:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e4b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e4f:	6a 00                	push   $0x0
  801e51:	6a 00                	push   $0x0
  801e53:	6a 00                	push   $0x0
  801e55:	6a 00                	push   $0x0
  801e57:	50                   	push   %eax
  801e58:	6a 01                	push   $0x1
  801e5a:	e8 29 fe ff ff       	call   801c88 <syscall>
  801e5f:	83 c4 18             	add    $0x18,%esp
}
  801e62:	90                   	nop
  801e63:	c9                   	leave  
  801e64:	c3                   	ret    

00801e65 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e65:	55                   	push   %ebp
  801e66:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e68:	6a 00                	push   $0x0
  801e6a:	6a 00                	push   $0x0
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	6a 00                	push   $0x0
  801e72:	6a 14                	push   $0x14
  801e74:	e8 0f fe ff ff       	call   801c88 <syscall>
  801e79:	83 c4 18             	add    $0x18,%esp
}
  801e7c:	90                   	nop
  801e7d:	c9                   	leave  
  801e7e:	c3                   	ret    

00801e7f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e7f:	55                   	push   %ebp
  801e80:	89 e5                	mov    %esp,%ebp
  801e82:	83 ec 04             	sub    $0x4,%esp
  801e85:	8b 45 10             	mov    0x10(%ebp),%eax
  801e88:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801e8b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e8e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e92:	8b 45 08             	mov    0x8(%ebp),%eax
  801e95:	6a 00                	push   $0x0
  801e97:	51                   	push   %ecx
  801e98:	52                   	push   %edx
  801e99:	ff 75 0c             	pushl  0xc(%ebp)
  801e9c:	50                   	push   %eax
  801e9d:	6a 15                	push   $0x15
  801e9f:	e8 e4 fd ff ff       	call   801c88 <syscall>
  801ea4:	83 c4 18             	add    $0x18,%esp
}
  801ea7:	c9                   	leave  
  801ea8:	c3                   	ret    

00801ea9 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ea9:	55                   	push   %ebp
  801eaa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801eac:	8b 55 10             	mov    0x10(%ebp),%edx
  801eaf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eb2:	6a 00                	push   $0x0
  801eb4:	6a 00                	push   $0x0
  801eb6:	52                   	push   %edx
  801eb7:	50                   	push   %eax
  801eb8:	ff 75 08             	pushl  0x8(%ebp)
  801ebb:	6a 16                	push   $0x16
  801ebd:	e8 c6 fd ff ff       	call   801c88 <syscall>
  801ec2:	83 c4 18             	add    $0x18,%esp
}
  801ec5:	c9                   	leave  
  801ec6:	c3                   	ret    

00801ec7 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801ec7:	55                   	push   %ebp
  801ec8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801eca:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ecd:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed0:	6a 00                	push   $0x0
  801ed2:	6a 00                	push   $0x0
  801ed4:	6a 00                	push   $0x0
  801ed6:	52                   	push   %edx
  801ed7:	50                   	push   %eax
  801ed8:	6a 17                	push   $0x17
  801eda:	e8 a9 fd ff ff       	call   801c88 <syscall>
  801edf:	83 c4 18             	add    $0x18,%esp
}
  801ee2:	c9                   	leave  
  801ee3:	c3                   	ret    

00801ee4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801ee4:	55                   	push   %ebp
  801ee5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ee7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eea:	8b 45 08             	mov    0x8(%ebp),%eax
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 00                	push   $0x0
  801ef3:	52                   	push   %edx
  801ef4:	50                   	push   %eax
  801ef5:	6a 18                	push   $0x18
  801ef7:	e8 8c fd ff ff       	call   801c88 <syscall>
  801efc:	83 c4 18             	add    $0x18,%esp
}
  801eff:	c9                   	leave  
  801f00:	c3                   	ret    

00801f01 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f01:	55                   	push   %ebp
  801f02:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f04:	8b 45 08             	mov    0x8(%ebp),%eax
  801f07:	6a 00                	push   $0x0
  801f09:	ff 75 14             	pushl  0x14(%ebp)
  801f0c:	ff 75 10             	pushl  0x10(%ebp)
  801f0f:	ff 75 0c             	pushl  0xc(%ebp)
  801f12:	50                   	push   %eax
  801f13:	6a 19                	push   $0x19
  801f15:	e8 6e fd ff ff       	call   801c88 <syscall>
  801f1a:	83 c4 18             	add    $0x18,%esp
}
  801f1d:	c9                   	leave  
  801f1e:	c3                   	ret    

00801f1f <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f1f:	55                   	push   %ebp
  801f20:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f22:	8b 45 08             	mov    0x8(%ebp),%eax
  801f25:	6a 00                	push   $0x0
  801f27:	6a 00                	push   $0x0
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	50                   	push   %eax
  801f2e:	6a 1a                	push   $0x1a
  801f30:	e8 53 fd ff ff       	call   801c88 <syscall>
  801f35:	83 c4 18             	add    $0x18,%esp
}
  801f38:	90                   	nop
  801f39:	c9                   	leave  
  801f3a:	c3                   	ret    

00801f3b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f3b:	55                   	push   %ebp
  801f3c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	6a 00                	push   $0x0
  801f49:	50                   	push   %eax
  801f4a:	6a 1b                	push   $0x1b
  801f4c:	e8 37 fd ff ff       	call   801c88 <syscall>
  801f51:	83 c4 18             	add    $0x18,%esp
}
  801f54:	c9                   	leave  
  801f55:	c3                   	ret    

00801f56 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f56:	55                   	push   %ebp
  801f57:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f59:	6a 00                	push   $0x0
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	6a 05                	push   $0x5
  801f65:	e8 1e fd ff ff       	call   801c88 <syscall>
  801f6a:	83 c4 18             	add    $0x18,%esp
}
  801f6d:	c9                   	leave  
  801f6e:	c3                   	ret    

00801f6f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f6f:	55                   	push   %ebp
  801f70:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f72:	6a 00                	push   $0x0
  801f74:	6a 00                	push   $0x0
  801f76:	6a 00                	push   $0x0
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 06                	push   $0x6
  801f7e:	e8 05 fd ff ff       	call   801c88 <syscall>
  801f83:	83 c4 18             	add    $0x18,%esp
}
  801f86:	c9                   	leave  
  801f87:	c3                   	ret    

00801f88 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801f88:	55                   	push   %ebp
  801f89:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801f8b:	6a 00                	push   $0x0
  801f8d:	6a 00                	push   $0x0
  801f8f:	6a 00                	push   $0x0
  801f91:	6a 00                	push   $0x0
  801f93:	6a 00                	push   $0x0
  801f95:	6a 07                	push   $0x7
  801f97:	e8 ec fc ff ff       	call   801c88 <syscall>
  801f9c:	83 c4 18             	add    $0x18,%esp
}
  801f9f:	c9                   	leave  
  801fa0:	c3                   	ret    

00801fa1 <sys_exit_env>:


void sys_exit_env(void)
{
  801fa1:	55                   	push   %ebp
  801fa2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801fa4:	6a 00                	push   $0x0
  801fa6:	6a 00                	push   $0x0
  801fa8:	6a 00                	push   $0x0
  801faa:	6a 00                	push   $0x0
  801fac:	6a 00                	push   $0x0
  801fae:	6a 1c                	push   $0x1c
  801fb0:	e8 d3 fc ff ff       	call   801c88 <syscall>
  801fb5:	83 c4 18             	add    $0x18,%esp
}
  801fb8:	90                   	nop
  801fb9:	c9                   	leave  
  801fba:	c3                   	ret    

00801fbb <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801fbb:	55                   	push   %ebp
  801fbc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	ff 75 10             	pushl  0x10(%ebp)
  801fc5:	ff 75 0c             	pushl  0xc(%ebp)
  801fc8:	ff 75 08             	pushl  0x8(%ebp)
  801fcb:	6a 13                	push   $0x13
  801fcd:	e8 b6 fc ff ff       	call   801c88 <syscall>
  801fd2:	83 c4 18             	add    $0x18,%esp
	return ;
  801fd5:	90                   	nop
}
  801fd6:	c9                   	leave  
  801fd7:	c3                   	ret    

00801fd8 <sys_rcr2>:
uint32 sys_rcr2()
{
  801fd8:	55                   	push   %ebp
  801fd9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	6a 00                	push   $0x0
  801fe5:	6a 1e                	push   $0x1e
  801fe7:	e8 9c fc ff ff       	call   801c88 <syscall>
  801fec:	83 c4 18             	add    $0x18,%esp
}
  801fef:	c9                   	leave  
  801ff0:	c3                   	ret    

00801ff1 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801ff1:	55                   	push   %ebp
  801ff2:	89 e5                	mov    %esp,%ebp
  801ff4:	83 ec 04             	sub    $0x4,%esp
  801ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffa:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801ffd:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802001:	6a 00                	push   $0x0
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	6a 00                	push   $0x0
  802009:	50                   	push   %eax
  80200a:	6a 1f                	push   $0x1f
  80200c:	e8 77 fc ff ff       	call   801c88 <syscall>
  802011:	83 c4 18             	add    $0x18,%esp
	return ;
  802014:	90                   	nop
}
  802015:	c9                   	leave  
  802016:	c3                   	ret    

00802017 <rsttst>:
void rsttst()
{
  802017:	55                   	push   %ebp
  802018:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	6a 21                	push   $0x21
  802026:	e8 5d fc ff ff       	call   801c88 <syscall>
  80202b:	83 c4 18             	add    $0x18,%esp
	return ;
  80202e:	90                   	nop
}
  80202f:	c9                   	leave  
  802030:	c3                   	ret    

00802031 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802031:	55                   	push   %ebp
  802032:	89 e5                	mov    %esp,%ebp
  802034:	83 ec 04             	sub    $0x4,%esp
  802037:	8b 45 14             	mov    0x14(%ebp),%eax
  80203a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80203d:	8b 55 18             	mov    0x18(%ebp),%edx
  802040:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802044:	52                   	push   %edx
  802045:	50                   	push   %eax
  802046:	ff 75 10             	pushl  0x10(%ebp)
  802049:	ff 75 0c             	pushl  0xc(%ebp)
  80204c:	ff 75 08             	pushl  0x8(%ebp)
  80204f:	6a 20                	push   $0x20
  802051:	e8 32 fc ff ff       	call   801c88 <syscall>
  802056:	83 c4 18             	add    $0x18,%esp
	return ;
  802059:	90                   	nop
}
  80205a:	c9                   	leave  
  80205b:	c3                   	ret    

0080205c <chktst>:
void chktst(uint32 n)
{
  80205c:	55                   	push   %ebp
  80205d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80205f:	6a 00                	push   $0x0
  802061:	6a 00                	push   $0x0
  802063:	6a 00                	push   $0x0
  802065:	6a 00                	push   $0x0
  802067:	ff 75 08             	pushl  0x8(%ebp)
  80206a:	6a 22                	push   $0x22
  80206c:	e8 17 fc ff ff       	call   801c88 <syscall>
  802071:	83 c4 18             	add    $0x18,%esp
	return ;
  802074:	90                   	nop
}
  802075:	c9                   	leave  
  802076:	c3                   	ret    

00802077 <inctst>:

void inctst()
{
  802077:	55                   	push   %ebp
  802078:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80207a:	6a 00                	push   $0x0
  80207c:	6a 00                	push   $0x0
  80207e:	6a 00                	push   $0x0
  802080:	6a 00                	push   $0x0
  802082:	6a 00                	push   $0x0
  802084:	6a 23                	push   $0x23
  802086:	e8 fd fb ff ff       	call   801c88 <syscall>
  80208b:	83 c4 18             	add    $0x18,%esp
	return ;
  80208e:	90                   	nop
}
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <gettst>:
uint32 gettst()
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 24                	push   $0x24
  8020a0:	e8 e3 fb ff ff       	call   801c88 <syscall>
  8020a5:	83 c4 18             	add    $0x18,%esp
}
  8020a8:	c9                   	leave  
  8020a9:	c3                   	ret    

008020aa <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020aa:	55                   	push   %ebp
  8020ab:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8020ad:	6a 00                	push   $0x0
  8020af:	6a 00                	push   $0x0
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 25                	push   $0x25
  8020b9:	e8 ca fb ff ff       	call   801c88 <syscall>
  8020be:	83 c4 18             	add    $0x18,%esp
  8020c1:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8020c6:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8020cb:	c9                   	leave  
  8020cc:	c3                   	ret    

008020cd <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8020cd:	55                   	push   %ebp
  8020ce:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8020d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d3:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8020d8:	6a 00                	push   $0x0
  8020da:	6a 00                	push   $0x0
  8020dc:	6a 00                	push   $0x0
  8020de:	6a 00                	push   $0x0
  8020e0:	ff 75 08             	pushl  0x8(%ebp)
  8020e3:	6a 26                	push   $0x26
  8020e5:	e8 9e fb ff ff       	call   801c88 <syscall>
  8020ea:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ed:	90                   	nop
}
  8020ee:	c9                   	leave  
  8020ef:	c3                   	ret    

008020f0 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8020f0:	55                   	push   %ebp
  8020f1:	89 e5                	mov    %esp,%ebp
  8020f3:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8020f4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8020f7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8020fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802100:	6a 00                	push   $0x0
  802102:	53                   	push   %ebx
  802103:	51                   	push   %ecx
  802104:	52                   	push   %edx
  802105:	50                   	push   %eax
  802106:	6a 27                	push   $0x27
  802108:	e8 7b fb ff ff       	call   801c88 <syscall>
  80210d:	83 c4 18             	add    $0x18,%esp
}
  802110:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802113:	c9                   	leave  
  802114:	c3                   	ret    

00802115 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802115:	55                   	push   %ebp
  802116:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802118:	8b 55 0c             	mov    0xc(%ebp),%edx
  80211b:	8b 45 08             	mov    0x8(%ebp),%eax
  80211e:	6a 00                	push   $0x0
  802120:	6a 00                	push   $0x0
  802122:	6a 00                	push   $0x0
  802124:	52                   	push   %edx
  802125:	50                   	push   %eax
  802126:	6a 28                	push   $0x28
  802128:	e8 5b fb ff ff       	call   801c88 <syscall>
  80212d:	83 c4 18             	add    $0x18,%esp
}
  802130:	c9                   	leave  
  802131:	c3                   	ret    

00802132 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802132:	55                   	push   %ebp
  802133:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802135:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802138:	8b 55 0c             	mov    0xc(%ebp),%edx
  80213b:	8b 45 08             	mov    0x8(%ebp),%eax
  80213e:	6a 00                	push   $0x0
  802140:	51                   	push   %ecx
  802141:	ff 75 10             	pushl  0x10(%ebp)
  802144:	52                   	push   %edx
  802145:	50                   	push   %eax
  802146:	6a 29                	push   $0x29
  802148:	e8 3b fb ff ff       	call   801c88 <syscall>
  80214d:	83 c4 18             	add    $0x18,%esp
}
  802150:	c9                   	leave  
  802151:	c3                   	ret    

00802152 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802152:	55                   	push   %ebp
  802153:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	ff 75 10             	pushl  0x10(%ebp)
  80215c:	ff 75 0c             	pushl  0xc(%ebp)
  80215f:	ff 75 08             	pushl  0x8(%ebp)
  802162:	6a 12                	push   $0x12
  802164:	e8 1f fb ff ff       	call   801c88 <syscall>
  802169:	83 c4 18             	add    $0x18,%esp
	return ;
  80216c:	90                   	nop
}
  80216d:	c9                   	leave  
  80216e:	c3                   	ret    

0080216f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80216f:	55                   	push   %ebp
  802170:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802172:	8b 55 0c             	mov    0xc(%ebp),%edx
  802175:	8b 45 08             	mov    0x8(%ebp),%eax
  802178:	6a 00                	push   $0x0
  80217a:	6a 00                	push   $0x0
  80217c:	6a 00                	push   $0x0
  80217e:	52                   	push   %edx
  80217f:	50                   	push   %eax
  802180:	6a 2a                	push   $0x2a
  802182:	e8 01 fb ff ff       	call   801c88 <syscall>
  802187:	83 c4 18             	add    $0x18,%esp
	return;
  80218a:	90                   	nop
}
  80218b:	c9                   	leave  
  80218c:	c3                   	ret    

0080218d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80218d:	55                   	push   %ebp
  80218e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802190:	6a 00                	push   $0x0
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	6a 00                	push   $0x0
  802198:	6a 00                	push   $0x0
  80219a:	6a 2b                	push   $0x2b
  80219c:	e8 e7 fa ff ff       	call   801c88 <syscall>
  8021a1:	83 c4 18             	add    $0x18,%esp
}
  8021a4:	c9                   	leave  
  8021a5:	c3                   	ret    

008021a6 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021a6:	55                   	push   %ebp
  8021a7:	89 e5                	mov    %esp,%ebp
  8021a9:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021ac:	83 ec 04             	sub    $0x4,%esp
  8021af:	68 98 35 80 00       	push   $0x803598
  8021b4:	68 0a 01 00 00       	push   $0x10a
  8021b9:	68 a8 35 80 00       	push   $0x8035a8
  8021be:	e8 ea e7 ff ff       	call   8009ad <_panic>

008021c3 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021c3:	55                   	push   %ebp
  8021c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021c6:	6a 00                	push   $0x0
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	ff 75 0c             	pushl  0xc(%ebp)
  8021cf:	ff 75 08             	pushl  0x8(%ebp)
  8021d2:	6a 33                	push   $0x33
  8021d4:	e8 af fa ff ff       	call   801c88 <syscall>
  8021d9:	83 c4 18             	add    $0x18,%esp
	return;
  8021dc:	90                   	nop
}
  8021dd:	c9                   	leave  
  8021de:	c3                   	ret    

008021df <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8021df:	55                   	push   %ebp
  8021e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8021e2:	6a 00                	push   $0x0
  8021e4:	6a 00                	push   $0x0
  8021e6:	6a 00                	push   $0x0
  8021e8:	ff 75 0c             	pushl  0xc(%ebp)
  8021eb:	ff 75 08             	pushl  0x8(%ebp)
  8021ee:	6a 34                	push   $0x34
  8021f0:	e8 93 fa ff ff       	call   801c88 <syscall>
  8021f5:	83 c4 18             	add    $0x18,%esp
	return ;
  8021f8:	90                   	nop
}
  8021f9:	c9                   	leave  
  8021fa:	c3                   	ret    

008021fb <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8021fb:	55                   	push   %ebp
  8021fc:	89 e5                	mov    %esp,%ebp
  8021fe:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802201:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802208:	eb 36                	jmp    802240 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80220a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80220d:	c1 e0 04             	shl    $0x4,%eax
  802210:	05 60 40 80 00       	add    $0x804060,%eax
  802215:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80221b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80221e:	c1 e0 04             	shl    $0x4,%eax
  802221:	05 64 40 80 00       	add    $0x804064,%eax
  802226:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80222c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80222f:	c1 e0 04             	shl    $0x4,%eax
  802232:	05 6c 40 80 00       	add    $0x80406c,%eax
  802237:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80223d:	ff 45 fc             	incl   -0x4(%ebp)
  802240:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802244:	7e c4                	jle    80220a <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802246:	90                   	nop
  802247:	c9                   	leave  
  802248:	c3                   	ret    

00802249 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802249:	55                   	push   %ebp
  80224a:	89 e5                	mov    %esp,%ebp
  80224c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80224f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802256:	eb 24                	jmp    80227c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802258:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80225b:	c1 e0 04             	shl    $0x4,%eax
  80225e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802263:	8b 00                	mov    (%eax),%eax
  802265:	83 ec 04             	sub    $0x4,%esp
  802268:	50                   	push   %eax
  802269:	ff 75 f4             	pushl  -0xc(%ebp)
  80226c:	68 b8 35 80 00       	push   $0x8035b8
  802271:	e8 05 ea ff ff       	call   800c7b <cprintf>
  802276:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802279:	ff 45 f4             	incl   -0xc(%ebp)
  80227c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802280:	7e d6                	jle    802258 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802282:	90                   	nop
  802283:	c9                   	leave  
  802284:	c3                   	ret    

00802285 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802285:	55                   	push   %ebp
  802286:	89 e5                	mov    %esp,%ebp
  802288:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80228b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80228f:	75 07                	jne    802298 <get_block_size+0x13>
			return 0;
  802291:	b8 00 00 00 00       	mov    $0x0,%eax
  802296:	eb 1c                	jmp    8022b4 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802298:	8b 45 08             	mov    0x8(%ebp),%eax
  80229b:	83 e8 0a             	sub    $0xa,%eax
  80229e:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8022a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022a4:	8a 00                	mov    (%eax),%al
  8022a6:	0f b6 c0             	movzbl %al,%eax
  8022a9:	ba 01 00 00 00       	mov    $0x1,%edx
  8022ae:	88 c1                	mov    %al,%cl
  8022b0:	d3 e2                	shl    %cl,%edx
  8022b2:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  8022b4:	c9                   	leave  
  8022b5:	c3                   	ret    

008022b6 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8022b6:	55                   	push   %ebp
  8022b7:	89 e5                	mov    %esp,%ebp
  8022b9:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8022bc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022c0:	75 0a                	jne    8022cc <alloc_block+0x16>
			return NULL;
  8022c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8022c7:	e9 b7 02 00 00       	jmp    802583 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8022cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8022cf:	83 c0 0a             	add    $0xa,%eax
  8022d2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8022d5:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8022dc:	eb 03                	jmp    8022e1 <alloc_block+0x2b>
		{
			target_level++;
  8022de:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8022e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e4:	ba 01 00 00 00       	mov    $0x1,%edx
  8022e9:	88 c1                	mov    %al,%cl
  8022eb:	d3 e2                	shl    %cl,%edx
  8022ed:	89 d0                	mov    %edx,%eax
  8022ef:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8022f2:	72 ea                	jb     8022de <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8022f4:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8022f8:	7e 0a                	jle    802304 <alloc_block+0x4e>
			return NULL;
  8022fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ff:	e9 7f 02 00 00       	jmp    802583 <alloc_block+0x2cd>

		int current_level = target_level;
  802304:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802307:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80230a:	eb 03                	jmp    80230f <alloc_block+0x59>
		{
			current_level++;
  80230c:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80230f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802313:	7f 11                	jg     802326 <alloc_block+0x70>
  802315:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802318:	c1 e0 04             	shl    $0x4,%eax
  80231b:	05 60 40 80 00       	add    $0x804060,%eax
  802320:	8b 00                	mov    (%eax),%eax
  802322:	85 c0                	test   %eax,%eax
  802324:	74 e6                	je     80230c <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802326:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80232a:	0f 8e 94 00 00 00    	jle    8023c4 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802330:	e8 6a f8 ff ff       	call   801b9f <create_buddy_space>
  802335:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802338:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80233c:	75 0a                	jne    802348 <alloc_block+0x92>
				return NULL;
  80233e:	b8 00 00 00 00       	mov    $0x0,%eax
  802343:	e9 3b 02 00 00       	jmp    802583 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802348:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80234b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  80234e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802351:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802354:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802357:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  80235b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80235f:	75 14                	jne    802375 <alloc_block+0xbf>
  802361:	83 ec 04             	sub    $0x4,%esp
  802364:	68 c8 35 80 00       	push   $0x8035c8
  802369:	6a 5b                	push   $0x5b
  80236b:	68 eb 35 80 00       	push   $0x8035eb
  802370:	e8 38 e6 ff ff       	call   8009ad <_panic>
  802375:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80237b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80237e:	89 50 02             	mov    %edx,0x2(%eax)
  802381:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802384:	8b 40 02             	mov    0x2(%eax),%eax
  802387:	85 c0                	test   %eax,%eax
  802389:	74 0d                	je     802398 <alloc_block+0xe2>
  80238b:	a1 10 41 80 00       	mov    0x804110,%eax
  802390:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802393:	89 50 06             	mov    %edx,0x6(%eax)
  802396:	eb 08                	jmp    8023a0 <alloc_block+0xea>
  802398:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80239b:	a3 14 41 80 00       	mov    %eax,0x804114
  8023a0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023a3:	a3 10 41 80 00       	mov    %eax,0x804110
  8023a8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023ab:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8023b2:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8023b7:	40                   	inc    %eax
  8023b8:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8023bd:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8023c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c7:	c1 e0 04             	shl    $0x4,%eax
  8023ca:	05 60 40 80 00       	add    $0x804060,%eax
  8023cf:	8b 00                	mov    (%eax),%eax
  8023d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8023d4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8023d8:	75 14                	jne    8023ee <alloc_block+0x138>
  8023da:	83 ec 04             	sub    $0x4,%esp
  8023dd:	68 03 36 80 00       	push   $0x803603
  8023e2:	6a 60                	push   $0x60
  8023e4:	68 eb 35 80 00       	push   $0x8035eb
  8023e9:	e8 bf e5 ff ff       	call   8009ad <_panic>
  8023ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023f1:	8b 40 02             	mov    0x2(%eax),%eax
  8023f4:	85 c0                	test   %eax,%eax
  8023f6:	74 11                	je     802409 <alloc_block+0x153>
  8023f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023fb:	8b 40 02             	mov    0x2(%eax),%eax
  8023fe:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802401:	8b 52 06             	mov    0x6(%edx),%edx
  802404:	89 50 06             	mov    %edx,0x6(%eax)
  802407:	eb 14                	jmp    80241d <alloc_block+0x167>
  802409:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80240c:	8b 40 06             	mov    0x6(%eax),%eax
  80240f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802412:	c1 e2 04             	shl    $0x4,%edx
  802415:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80241b:	89 02                	mov    %eax,(%edx)
  80241d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802420:	8b 40 06             	mov    0x6(%eax),%eax
  802423:	85 c0                	test   %eax,%eax
  802425:	74 11                	je     802438 <alloc_block+0x182>
  802427:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80242a:	8b 40 06             	mov    0x6(%eax),%eax
  80242d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802430:	8b 52 02             	mov    0x2(%edx),%edx
  802433:	89 50 02             	mov    %edx,0x2(%eax)
  802436:	eb 14                	jmp    80244c <alloc_block+0x196>
  802438:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80243b:	8b 40 02             	mov    0x2(%eax),%eax
  80243e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802441:	c1 e2 04             	shl    $0x4,%edx
  802444:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80244a:	89 02                	mov    %eax,(%edx)
  80244c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80244f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802456:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802459:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802460:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802463:	c1 e0 04             	shl    $0x4,%eax
  802466:	05 6c 40 80 00       	add    $0x80406c,%eax
  80246b:	8b 00                	mov    (%eax),%eax
  80246d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802470:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802473:	c1 e0 04             	shl    $0x4,%eax
  802476:	05 6c 40 80 00       	add    $0x80406c,%eax
  80247b:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  80247d:	e9 de 00 00 00       	jmp    802560 <alloc_block+0x2aa>
		{
			current_level--;
  802482:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802485:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802488:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  80248b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80248e:	ba 01 00 00 00       	mov    $0x1,%edx
  802493:	88 c1                	mov    %al,%cl
  802495:	d3 e2                	shl    %cl,%edx
  802497:	89 d0                	mov    %edx,%eax
  802499:	89 c2                	mov    %eax,%edx
  80249b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80249e:	01 d0                	add    %edx,%eax
  8024a0:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8024a3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8024a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ac:	88 c2                	mov    %al,%dl
  8024ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024b1:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  8024b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024b6:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  8024ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024bd:	88 c2                	mov    %al,%dl
  8024bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024c2:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8024c4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024c7:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8024cb:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024cf:	75 14                	jne    8024e5 <alloc_block+0x22f>
  8024d1:	83 ec 04             	sub    $0x4,%esp
  8024d4:	68 c8 35 80 00       	push   $0x8035c8
  8024d9:	6a 70                	push   $0x70
  8024db:	68 eb 35 80 00       	push   $0x8035eb
  8024e0:	e8 c8 e4 ff ff       	call   8009ad <_panic>
  8024e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024e8:	c1 e0 04             	shl    $0x4,%eax
  8024eb:	05 60 40 80 00       	add    $0x804060,%eax
  8024f0:	8b 10                	mov    (%eax),%edx
  8024f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024f5:	89 50 02             	mov    %edx,0x2(%eax)
  8024f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024fb:	8b 40 02             	mov    0x2(%eax),%eax
  8024fe:	85 c0                	test   %eax,%eax
  802500:	74 15                	je     802517 <alloc_block+0x261>
  802502:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802505:	c1 e0 04             	shl    $0x4,%eax
  802508:	05 60 40 80 00       	add    $0x804060,%eax
  80250d:	8b 00                	mov    (%eax),%eax
  80250f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802512:	89 50 06             	mov    %edx,0x6(%eax)
  802515:	eb 11                	jmp    802528 <alloc_block+0x272>
  802517:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80251a:	c1 e0 04             	shl    $0x4,%eax
  80251d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802523:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802526:	89 02                	mov    %eax,(%edx)
  802528:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80252b:	c1 e0 04             	shl    $0x4,%eax
  80252e:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802534:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802537:	89 02                	mov    %eax,(%edx)
  802539:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80253c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802543:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802546:	c1 e0 04             	shl    $0x4,%eax
  802549:	05 6c 40 80 00       	add    $0x80406c,%eax
  80254e:	8b 00                	mov    (%eax),%eax
  802550:	8d 50 01             	lea    0x1(%eax),%edx
  802553:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802556:	c1 e0 04             	shl    $0x4,%eax
  802559:	05 6c 40 80 00       	add    $0x80406c,%eax
  80255e:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802560:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802563:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802566:	0f 8f 16 ff ff ff    	jg     802482 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  80256c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80256f:	88 c2                	mov    %al,%dl
  802571:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802574:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802576:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802579:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  80257d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802580:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802583:	c9                   	leave  
  802584:	c3                   	ret    

00802585 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802585:	55                   	push   %ebp
  802586:	89 e5                	mov    %esp,%ebp
  802588:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80258b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80258f:	0f 84 6e 03 00 00    	je     802903 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802595:	8b 45 08             	mov    0x8(%ebp),%eax
  802598:	83 e8 0a             	sub    $0xa,%eax
  80259b:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  80259e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a1:	8a 40 01             	mov    0x1(%eax),%al
  8025a4:	84 c0                	test   %al,%al
  8025a6:	0f 85 5a 03 00 00    	jne    802906 <free_block+0x381>
			return;

		int current_level = block->level;
  8025ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025af:	8a 00                	mov    (%eax),%al
  8025b1:	0f b6 c0             	movzbl %al,%eax
  8025b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  8025b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025ba:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8025be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8025c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c7:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8025ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025cd:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8025d2:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8025d5:	e9 34 01 00 00       	jmp    80270e <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8025da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025dd:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8025e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8025e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025e6:	ba 01 00 00 00       	mov    $0x1,%edx
  8025eb:	88 c1                	mov    %al,%cl
  8025ed:	d3 e2                	shl    %cl,%edx
  8025ef:	89 d0                	mov    %edx,%eax
  8025f1:	33 45 e0             	xor    -0x20(%ebp),%eax
  8025f4:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8025f7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025fa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025fd:	01 d0                	add    %edx,%eax
  8025ff:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802602:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802605:	05 00 10 00 00       	add    $0x1000,%eax
  80260a:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80260d:	0f 86 07 01 00 00    	jbe    80271a <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802613:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802616:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802619:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80261c:	8a 40 01             	mov    0x1(%eax),%al
  80261f:	84 c0                	test   %al,%al
  802621:	0f 84 f4 00 00 00    	je     80271b <free_block+0x196>
  802627:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80262a:	8a 00                	mov    (%eax),%al
  80262c:	0f b6 c0             	movzbl %al,%eax
  80262f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802632:	0f 85 e3 00 00 00    	jne    80271b <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802638:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80263c:	75 17                	jne    802655 <free_block+0xd0>
  80263e:	83 ec 04             	sub    $0x4,%esp
  802641:	68 03 36 80 00       	push   $0x803603
  802646:	68 9f 00 00 00       	push   $0x9f
  80264b:	68 eb 35 80 00       	push   $0x8035eb
  802650:	e8 58 e3 ff ff       	call   8009ad <_panic>
  802655:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802658:	8b 40 02             	mov    0x2(%eax),%eax
  80265b:	85 c0                	test   %eax,%eax
  80265d:	74 11                	je     802670 <free_block+0xeb>
  80265f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802662:	8b 40 02             	mov    0x2(%eax),%eax
  802665:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802668:	8b 52 06             	mov    0x6(%edx),%edx
  80266b:	89 50 06             	mov    %edx,0x6(%eax)
  80266e:	eb 14                	jmp    802684 <free_block+0xff>
  802670:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802673:	8b 40 06             	mov    0x6(%eax),%eax
  802676:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802679:	c1 e2 04             	shl    $0x4,%edx
  80267c:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802682:	89 02                	mov    %eax,(%edx)
  802684:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802687:	8b 40 06             	mov    0x6(%eax),%eax
  80268a:	85 c0                	test   %eax,%eax
  80268c:	74 11                	je     80269f <free_block+0x11a>
  80268e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802691:	8b 40 06             	mov    0x6(%eax),%eax
  802694:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802697:	8b 52 02             	mov    0x2(%edx),%edx
  80269a:	89 50 02             	mov    %edx,0x2(%eax)
  80269d:	eb 14                	jmp    8026b3 <free_block+0x12e>
  80269f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026a2:	8b 40 02             	mov    0x2(%eax),%eax
  8026a5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8026a8:	c1 e2 04             	shl    $0x4,%edx
  8026ab:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8026b1:	89 02                	mov    %eax,(%edx)
  8026b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026b6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026c0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ca:	c1 e0 04             	shl    $0x4,%eax
  8026cd:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026d2:	8b 00                	mov    (%eax),%eax
  8026d4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026da:	c1 e0 04             	shl    $0x4,%eax
  8026dd:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026e2:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8026e4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8026e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026ea:	39 c2                	cmp    %eax,%edx
  8026ec:	73 06                	jae    8026f4 <free_block+0x16f>
				{
					block = buddy;
  8026ee:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8026f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8026f4:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8026f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026fa:	88 c2                	mov    %al,%dl
  8026fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026ff:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802701:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802704:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802708:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80270b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  80270e:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802712:	0f 8e c2 fe ff ff    	jle    8025da <free_block+0x55>
  802718:	eb 01                	jmp    80271b <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80271a:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  80271b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80271f:	0f 85 44 01 00 00    	jne    802869 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802725:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802728:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80272b:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80272e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802731:	80 f4 08             	xor    $0x8,%ah
  802734:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802737:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80273a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80273d:	01 d0                	add    %edx,%eax
  80273f:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802742:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802745:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802748:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80274b:	8a 40 01             	mov    0x1(%eax),%al
  80274e:	84 c0                	test   %al,%al
  802750:	0f 84 a9 00 00 00    	je     8027ff <free_block+0x27a>
  802756:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802759:	8a 00                	mov    (%eax),%al
  80275b:	3c 0b                	cmp    $0xb,%al
  80275d:	0f 85 9c 00 00 00    	jne    8027ff <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802763:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802767:	75 17                	jne    802780 <free_block+0x1fb>
  802769:	83 ec 04             	sub    $0x4,%esp
  80276c:	68 03 36 80 00       	push   $0x803603
  802771:	68 bb 00 00 00       	push   $0xbb
  802776:	68 eb 35 80 00       	push   $0x8035eb
  80277b:	e8 2d e2 ff ff       	call   8009ad <_panic>
  802780:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802783:	8b 40 02             	mov    0x2(%eax),%eax
  802786:	85 c0                	test   %eax,%eax
  802788:	74 11                	je     80279b <free_block+0x216>
  80278a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80278d:	8b 40 02             	mov    0x2(%eax),%eax
  802790:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802793:	8b 52 06             	mov    0x6(%edx),%edx
  802796:	89 50 06             	mov    %edx,0x6(%eax)
  802799:	eb 0b                	jmp    8027a6 <free_block+0x221>
  80279b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80279e:	8b 40 06             	mov    0x6(%eax),%eax
  8027a1:	a3 14 41 80 00       	mov    %eax,0x804114
  8027a6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027a9:	8b 40 06             	mov    0x6(%eax),%eax
  8027ac:	85 c0                	test   %eax,%eax
  8027ae:	74 11                	je     8027c1 <free_block+0x23c>
  8027b0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027b3:	8b 40 06             	mov    0x6(%eax),%eax
  8027b6:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8027b9:	8b 52 02             	mov    0x2(%edx),%edx
  8027bc:	89 50 02             	mov    %edx,0x2(%eax)
  8027bf:	eb 0b                	jmp    8027cc <free_block+0x247>
  8027c1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027c4:	8b 40 02             	mov    0x2(%eax),%eax
  8027c7:	a3 10 41 80 00       	mov    %eax,0x804110
  8027cc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027cf:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027d6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8027d9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027e0:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8027e5:	48                   	dec    %eax
  8027e6:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  8027eb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027ee:	83 ec 0c             	sub    $0xc,%esp
  8027f1:	50                   	push   %eax
  8027f2:	e8 c2 f3 ff ff       	call   801bb9 <delete_buddy_space>
  8027f7:	83 c4 10             	add    $0x10,%esp
  8027fa:	e9 08 01 00 00       	jmp    802907 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8027ff:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802803:	75 17                	jne    80281c <free_block+0x297>
  802805:	83 ec 04             	sub    $0x4,%esp
  802808:	68 24 36 80 00       	push   $0x803624
  80280d:	68 c0 00 00 00       	push   $0xc0
  802812:	68 eb 35 80 00       	push   $0x8035eb
  802817:	e8 91 e1 ff ff       	call   8009ad <_panic>
  80281c:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802822:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802825:	89 50 06             	mov    %edx,0x6(%eax)
  802828:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282b:	8b 40 06             	mov    0x6(%eax),%eax
  80282e:	85 c0                	test   %eax,%eax
  802830:	74 0d                	je     80283f <free_block+0x2ba>
  802832:	a1 14 41 80 00       	mov    0x804114,%eax
  802837:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80283a:	89 50 02             	mov    %edx,0x2(%eax)
  80283d:	eb 08                	jmp    802847 <free_block+0x2c2>
  80283f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802842:	a3 10 41 80 00       	mov    %eax,0x804110
  802847:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80284a:	a3 14 41 80 00       	mov    %eax,0x804114
  80284f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802852:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802859:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80285e:	40                   	inc    %eax
  80285f:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802864:	e9 9e 00 00 00       	jmp    802907 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802869:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80286d:	75 17                	jne    802886 <free_block+0x301>
  80286f:	83 ec 04             	sub    $0x4,%esp
  802872:	68 24 36 80 00       	push   $0x803624
  802877:	68 c5 00 00 00       	push   $0xc5
  80287c:	68 eb 35 80 00       	push   $0x8035eb
  802881:	e8 27 e1 ff ff       	call   8009ad <_panic>
  802886:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802889:	c1 e0 04             	shl    $0x4,%eax
  80288c:	05 64 40 80 00       	add    $0x804064,%eax
  802891:	8b 10                	mov    (%eax),%edx
  802893:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802896:	89 50 06             	mov    %edx,0x6(%eax)
  802899:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80289c:	8b 40 06             	mov    0x6(%eax),%eax
  80289f:	85 c0                	test   %eax,%eax
  8028a1:	74 15                	je     8028b8 <free_block+0x333>
  8028a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028a6:	c1 e0 04             	shl    $0x4,%eax
  8028a9:	05 64 40 80 00       	add    $0x804064,%eax
  8028ae:	8b 00                	mov    (%eax),%eax
  8028b0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028b3:	89 50 02             	mov    %edx,0x2(%eax)
  8028b6:	eb 11                	jmp    8028c9 <free_block+0x344>
  8028b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028bb:	c1 e0 04             	shl    $0x4,%eax
  8028be:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8028c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c7:	89 02                	mov    %eax,(%edx)
  8028c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028cc:	c1 e0 04             	shl    $0x4,%eax
  8028cf:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8028d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d8:	89 02                	mov    %eax,(%edx)
  8028da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028dd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028e7:	c1 e0 04             	shl    $0x4,%eax
  8028ea:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028ef:	8b 00                	mov    (%eax),%eax
  8028f1:	8d 50 01             	lea    0x1(%eax),%edx
  8028f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f7:	c1 e0 04             	shl    $0x4,%eax
  8028fa:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028ff:	89 10                	mov    %edx,(%eax)
  802901:	eb 04                	jmp    802907 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802903:	90                   	nop
  802904:	eb 01                	jmp    802907 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802906:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802907:	c9                   	leave  
  802908:	c3                   	ret    

00802909 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802909:	55                   	push   %ebp
  80290a:	89 e5                	mov    %esp,%ebp
  80290c:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80290f:	83 ec 04             	sub    $0x4,%esp
  802912:	68 48 36 80 00       	push   $0x803648
  802917:	68 d6 00 00 00       	push   $0xd6
  80291c:	68 eb 35 80 00       	push   $0x8035eb
  802921:	e8 87 e0 ff ff       	call   8009ad <_panic>
  802926:	66 90                	xchg   %ax,%ax

00802928 <__udivdi3>:
  802928:	55                   	push   %ebp
  802929:	57                   	push   %edi
  80292a:	56                   	push   %esi
  80292b:	53                   	push   %ebx
  80292c:	83 ec 1c             	sub    $0x1c,%esp
  80292f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802933:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802937:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80293b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80293f:	89 ca                	mov    %ecx,%edx
  802941:	89 f8                	mov    %edi,%eax
  802943:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802947:	85 f6                	test   %esi,%esi
  802949:	75 2d                	jne    802978 <__udivdi3+0x50>
  80294b:	39 cf                	cmp    %ecx,%edi
  80294d:	77 65                	ja     8029b4 <__udivdi3+0x8c>
  80294f:	89 fd                	mov    %edi,%ebp
  802951:	85 ff                	test   %edi,%edi
  802953:	75 0b                	jne    802960 <__udivdi3+0x38>
  802955:	b8 01 00 00 00       	mov    $0x1,%eax
  80295a:	31 d2                	xor    %edx,%edx
  80295c:	f7 f7                	div    %edi
  80295e:	89 c5                	mov    %eax,%ebp
  802960:	31 d2                	xor    %edx,%edx
  802962:	89 c8                	mov    %ecx,%eax
  802964:	f7 f5                	div    %ebp
  802966:	89 c1                	mov    %eax,%ecx
  802968:	89 d8                	mov    %ebx,%eax
  80296a:	f7 f5                	div    %ebp
  80296c:	89 cf                	mov    %ecx,%edi
  80296e:	89 fa                	mov    %edi,%edx
  802970:	83 c4 1c             	add    $0x1c,%esp
  802973:	5b                   	pop    %ebx
  802974:	5e                   	pop    %esi
  802975:	5f                   	pop    %edi
  802976:	5d                   	pop    %ebp
  802977:	c3                   	ret    
  802978:	39 ce                	cmp    %ecx,%esi
  80297a:	77 28                	ja     8029a4 <__udivdi3+0x7c>
  80297c:	0f bd fe             	bsr    %esi,%edi
  80297f:	83 f7 1f             	xor    $0x1f,%edi
  802982:	75 40                	jne    8029c4 <__udivdi3+0x9c>
  802984:	39 ce                	cmp    %ecx,%esi
  802986:	72 0a                	jb     802992 <__udivdi3+0x6a>
  802988:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80298c:	0f 87 9e 00 00 00    	ja     802a30 <__udivdi3+0x108>
  802992:	b8 01 00 00 00       	mov    $0x1,%eax
  802997:	89 fa                	mov    %edi,%edx
  802999:	83 c4 1c             	add    $0x1c,%esp
  80299c:	5b                   	pop    %ebx
  80299d:	5e                   	pop    %esi
  80299e:	5f                   	pop    %edi
  80299f:	5d                   	pop    %ebp
  8029a0:	c3                   	ret    
  8029a1:	8d 76 00             	lea    0x0(%esi),%esi
  8029a4:	31 ff                	xor    %edi,%edi
  8029a6:	31 c0                	xor    %eax,%eax
  8029a8:	89 fa                	mov    %edi,%edx
  8029aa:	83 c4 1c             	add    $0x1c,%esp
  8029ad:	5b                   	pop    %ebx
  8029ae:	5e                   	pop    %esi
  8029af:	5f                   	pop    %edi
  8029b0:	5d                   	pop    %ebp
  8029b1:	c3                   	ret    
  8029b2:	66 90                	xchg   %ax,%ax
  8029b4:	89 d8                	mov    %ebx,%eax
  8029b6:	f7 f7                	div    %edi
  8029b8:	31 ff                	xor    %edi,%edi
  8029ba:	89 fa                	mov    %edi,%edx
  8029bc:	83 c4 1c             	add    $0x1c,%esp
  8029bf:	5b                   	pop    %ebx
  8029c0:	5e                   	pop    %esi
  8029c1:	5f                   	pop    %edi
  8029c2:	5d                   	pop    %ebp
  8029c3:	c3                   	ret    
  8029c4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8029c9:	89 eb                	mov    %ebp,%ebx
  8029cb:	29 fb                	sub    %edi,%ebx
  8029cd:	89 f9                	mov    %edi,%ecx
  8029cf:	d3 e6                	shl    %cl,%esi
  8029d1:	89 c5                	mov    %eax,%ebp
  8029d3:	88 d9                	mov    %bl,%cl
  8029d5:	d3 ed                	shr    %cl,%ebp
  8029d7:	89 e9                	mov    %ebp,%ecx
  8029d9:	09 f1                	or     %esi,%ecx
  8029db:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8029df:	89 f9                	mov    %edi,%ecx
  8029e1:	d3 e0                	shl    %cl,%eax
  8029e3:	89 c5                	mov    %eax,%ebp
  8029e5:	89 d6                	mov    %edx,%esi
  8029e7:	88 d9                	mov    %bl,%cl
  8029e9:	d3 ee                	shr    %cl,%esi
  8029eb:	89 f9                	mov    %edi,%ecx
  8029ed:	d3 e2                	shl    %cl,%edx
  8029ef:	8b 44 24 08          	mov    0x8(%esp),%eax
  8029f3:	88 d9                	mov    %bl,%cl
  8029f5:	d3 e8                	shr    %cl,%eax
  8029f7:	09 c2                	or     %eax,%edx
  8029f9:	89 d0                	mov    %edx,%eax
  8029fb:	89 f2                	mov    %esi,%edx
  8029fd:	f7 74 24 0c          	divl   0xc(%esp)
  802a01:	89 d6                	mov    %edx,%esi
  802a03:	89 c3                	mov    %eax,%ebx
  802a05:	f7 e5                	mul    %ebp
  802a07:	39 d6                	cmp    %edx,%esi
  802a09:	72 19                	jb     802a24 <__udivdi3+0xfc>
  802a0b:	74 0b                	je     802a18 <__udivdi3+0xf0>
  802a0d:	89 d8                	mov    %ebx,%eax
  802a0f:	31 ff                	xor    %edi,%edi
  802a11:	e9 58 ff ff ff       	jmp    80296e <__udivdi3+0x46>
  802a16:	66 90                	xchg   %ax,%ax
  802a18:	8b 54 24 08          	mov    0x8(%esp),%edx
  802a1c:	89 f9                	mov    %edi,%ecx
  802a1e:	d3 e2                	shl    %cl,%edx
  802a20:	39 c2                	cmp    %eax,%edx
  802a22:	73 e9                	jae    802a0d <__udivdi3+0xe5>
  802a24:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802a27:	31 ff                	xor    %edi,%edi
  802a29:	e9 40 ff ff ff       	jmp    80296e <__udivdi3+0x46>
  802a2e:	66 90                	xchg   %ax,%ax
  802a30:	31 c0                	xor    %eax,%eax
  802a32:	e9 37 ff ff ff       	jmp    80296e <__udivdi3+0x46>
  802a37:	90                   	nop

00802a38 <__umoddi3>:
  802a38:	55                   	push   %ebp
  802a39:	57                   	push   %edi
  802a3a:	56                   	push   %esi
  802a3b:	53                   	push   %ebx
  802a3c:	83 ec 1c             	sub    $0x1c,%esp
  802a3f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802a43:	8b 74 24 34          	mov    0x34(%esp),%esi
  802a47:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a4b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802a4f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802a53:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802a57:	89 f3                	mov    %esi,%ebx
  802a59:	89 fa                	mov    %edi,%edx
  802a5b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802a5f:	89 34 24             	mov    %esi,(%esp)
  802a62:	85 c0                	test   %eax,%eax
  802a64:	75 1a                	jne    802a80 <__umoddi3+0x48>
  802a66:	39 f7                	cmp    %esi,%edi
  802a68:	0f 86 a2 00 00 00    	jbe    802b10 <__umoddi3+0xd8>
  802a6e:	89 c8                	mov    %ecx,%eax
  802a70:	89 f2                	mov    %esi,%edx
  802a72:	f7 f7                	div    %edi
  802a74:	89 d0                	mov    %edx,%eax
  802a76:	31 d2                	xor    %edx,%edx
  802a78:	83 c4 1c             	add    $0x1c,%esp
  802a7b:	5b                   	pop    %ebx
  802a7c:	5e                   	pop    %esi
  802a7d:	5f                   	pop    %edi
  802a7e:	5d                   	pop    %ebp
  802a7f:	c3                   	ret    
  802a80:	39 f0                	cmp    %esi,%eax
  802a82:	0f 87 ac 00 00 00    	ja     802b34 <__umoddi3+0xfc>
  802a88:	0f bd e8             	bsr    %eax,%ebp
  802a8b:	83 f5 1f             	xor    $0x1f,%ebp
  802a8e:	0f 84 ac 00 00 00    	je     802b40 <__umoddi3+0x108>
  802a94:	bf 20 00 00 00       	mov    $0x20,%edi
  802a99:	29 ef                	sub    %ebp,%edi
  802a9b:	89 fe                	mov    %edi,%esi
  802a9d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802aa1:	89 e9                	mov    %ebp,%ecx
  802aa3:	d3 e0                	shl    %cl,%eax
  802aa5:	89 d7                	mov    %edx,%edi
  802aa7:	89 f1                	mov    %esi,%ecx
  802aa9:	d3 ef                	shr    %cl,%edi
  802aab:	09 c7                	or     %eax,%edi
  802aad:	89 e9                	mov    %ebp,%ecx
  802aaf:	d3 e2                	shl    %cl,%edx
  802ab1:	89 14 24             	mov    %edx,(%esp)
  802ab4:	89 d8                	mov    %ebx,%eax
  802ab6:	d3 e0                	shl    %cl,%eax
  802ab8:	89 c2                	mov    %eax,%edx
  802aba:	8b 44 24 08          	mov    0x8(%esp),%eax
  802abe:	d3 e0                	shl    %cl,%eax
  802ac0:	89 44 24 04          	mov    %eax,0x4(%esp)
  802ac4:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ac8:	89 f1                	mov    %esi,%ecx
  802aca:	d3 e8                	shr    %cl,%eax
  802acc:	09 d0                	or     %edx,%eax
  802ace:	d3 eb                	shr    %cl,%ebx
  802ad0:	89 da                	mov    %ebx,%edx
  802ad2:	f7 f7                	div    %edi
  802ad4:	89 d3                	mov    %edx,%ebx
  802ad6:	f7 24 24             	mull   (%esp)
  802ad9:	89 c6                	mov    %eax,%esi
  802adb:	89 d1                	mov    %edx,%ecx
  802add:	39 d3                	cmp    %edx,%ebx
  802adf:	0f 82 87 00 00 00    	jb     802b6c <__umoddi3+0x134>
  802ae5:	0f 84 91 00 00 00    	je     802b7c <__umoddi3+0x144>
  802aeb:	8b 54 24 04          	mov    0x4(%esp),%edx
  802aef:	29 f2                	sub    %esi,%edx
  802af1:	19 cb                	sbb    %ecx,%ebx
  802af3:	89 d8                	mov    %ebx,%eax
  802af5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802af9:	d3 e0                	shl    %cl,%eax
  802afb:	89 e9                	mov    %ebp,%ecx
  802afd:	d3 ea                	shr    %cl,%edx
  802aff:	09 d0                	or     %edx,%eax
  802b01:	89 e9                	mov    %ebp,%ecx
  802b03:	d3 eb                	shr    %cl,%ebx
  802b05:	89 da                	mov    %ebx,%edx
  802b07:	83 c4 1c             	add    $0x1c,%esp
  802b0a:	5b                   	pop    %ebx
  802b0b:	5e                   	pop    %esi
  802b0c:	5f                   	pop    %edi
  802b0d:	5d                   	pop    %ebp
  802b0e:	c3                   	ret    
  802b0f:	90                   	nop
  802b10:	89 fd                	mov    %edi,%ebp
  802b12:	85 ff                	test   %edi,%edi
  802b14:	75 0b                	jne    802b21 <__umoddi3+0xe9>
  802b16:	b8 01 00 00 00       	mov    $0x1,%eax
  802b1b:	31 d2                	xor    %edx,%edx
  802b1d:	f7 f7                	div    %edi
  802b1f:	89 c5                	mov    %eax,%ebp
  802b21:	89 f0                	mov    %esi,%eax
  802b23:	31 d2                	xor    %edx,%edx
  802b25:	f7 f5                	div    %ebp
  802b27:	89 c8                	mov    %ecx,%eax
  802b29:	f7 f5                	div    %ebp
  802b2b:	89 d0                	mov    %edx,%eax
  802b2d:	e9 44 ff ff ff       	jmp    802a76 <__umoddi3+0x3e>
  802b32:	66 90                	xchg   %ax,%ax
  802b34:	89 c8                	mov    %ecx,%eax
  802b36:	89 f2                	mov    %esi,%edx
  802b38:	83 c4 1c             	add    $0x1c,%esp
  802b3b:	5b                   	pop    %ebx
  802b3c:	5e                   	pop    %esi
  802b3d:	5f                   	pop    %edi
  802b3e:	5d                   	pop    %ebp
  802b3f:	c3                   	ret    
  802b40:	3b 04 24             	cmp    (%esp),%eax
  802b43:	72 06                	jb     802b4b <__umoddi3+0x113>
  802b45:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802b49:	77 0f                	ja     802b5a <__umoddi3+0x122>
  802b4b:	89 f2                	mov    %esi,%edx
  802b4d:	29 f9                	sub    %edi,%ecx
  802b4f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802b53:	89 14 24             	mov    %edx,(%esp)
  802b56:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802b5a:	8b 44 24 04          	mov    0x4(%esp),%eax
  802b5e:	8b 14 24             	mov    (%esp),%edx
  802b61:	83 c4 1c             	add    $0x1c,%esp
  802b64:	5b                   	pop    %ebx
  802b65:	5e                   	pop    %esi
  802b66:	5f                   	pop    %edi
  802b67:	5d                   	pop    %ebp
  802b68:	c3                   	ret    
  802b69:	8d 76 00             	lea    0x0(%esi),%esi
  802b6c:	2b 04 24             	sub    (%esp),%eax
  802b6f:	19 fa                	sbb    %edi,%edx
  802b71:	89 d1                	mov    %edx,%ecx
  802b73:	89 c6                	mov    %eax,%esi
  802b75:	e9 71 ff ff ff       	jmp    802aeb <__umoddi3+0xb3>
  802b7a:	66 90                	xchg   %ax,%ax
  802b7c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802b80:	72 ea                	jb     802b6c <__umoddi3+0x134>
  802b82:	89 d9                	mov    %ebx,%ecx
  802b84:	e9 62 ff ff ff       	jmp    802aeb <__umoddi3+0xb3>
