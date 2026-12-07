
obj/user/sc_matrix_operations:     file format elf32-i386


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
  800031:	e8 05 0a 00 00       	call   800a3b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements);
int64** MatrixAddition(int **M1, int **M2, int NumOfElements);
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	81 ec 34 01 00 00    	sub    $0x134,%esp
	char Line[255] ;
	char Chose ;
	int val =0 ;
  800042:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	int NumOfElements = 3;
  800049:	c7 45 ec 03 00 00 00 	movl   $0x3,-0x14(%ebp)
	int NumOfRep = 0;
  800050:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	do
	{
		val = 0;
  800057:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  80005e:	e8 ff 25 00 00       	call   802662 <sys_lock_cons>
		{
			cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 00 35 80 00       	push   $0x803500
  80006b:	e8 15 0f 00 00       	call   800f85 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 04 35 80 00       	push   $0x803504
  80007b:	e8 05 0f 00 00       	call   800f85 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 28 35 80 00       	push   $0x803528
  80008b:	e8 f5 0e 00 00       	call   800f85 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 04 35 80 00       	push   $0x803504
  80009b:	e8 e5 0e 00 00       	call   800f85 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 00 35 80 00       	push   $0x803500
  8000ab:	e8 d5 0e 00 00       	call   800f85 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

			//readline("Enter the number of elements: ", Line);
			//NumOfElements = strtol(Line, NULL, 10) ;
			NumOfElements = 250 ;						//Add & Sub
  8000b3:	c7 45 ec fa 00 00 00 	movl   $0xfa,-0x14(%ebp)
			if (NumOfRep % 3 == 2) 	NumOfElements = 200 ;	//Mul
  8000ba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8000bd:	b9 03 00 00 00       	mov    $0x3,%ecx
  8000c2:	99                   	cltd   
  8000c3:	f7 f9                	idiv   %ecx
  8000c5:	89 d0                	mov    %edx,%eax
  8000c7:	83 f8 02             	cmp    $0x2,%eax
  8000ca:	75 07                	jne    8000d3 <_main+0x9b>
  8000cc:	c7 45 ec c8 00 00 00 	movl   $0xc8,-0x14(%ebp)
			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000d3:	83 ec 08             	sub    $0x8,%esp
  8000d6:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d9:	68 4c 35 80 00       	push   $0x80354c
  8000de:	e8 a2 0e 00 00       	call   800f85 <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 6e 35 80 00       	push   $0x80356e
  8000ee:	e8 92 0e 00 00       	call   800f85 <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8000f9:	83 c0 02             	add    $0x2,%eax
  8000fc:	83 f8 04             	cmp    $0x4,%eax
  8000ff:	77 16                	ja     800117 <_main+0xdf>
  800101:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 77 35 80 00       	push   $0x803577
  80010d:	e8 73 0e 00 00       	call   800f85 <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
  800115:	eb 40                	jmp    800157 <_main+0x11f>
				else if (NumOfRep/3 == 1) 	{ Chose = 'b'; cprintf("b) Identical\n");}
  800117:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80011a:	83 e8 03             	sub    $0x3,%eax
  80011d:	83 f8 02             	cmp    $0x2,%eax
  800120:	77 16                	ja     800138 <_main+0x100>
  800122:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  800126:	83 ec 0c             	sub    $0xc,%esp
  800129:	68 85 35 80 00       	push   $0x803585
  80012e:	e8 52 0e 00 00       	call   800f85 <cprintf>
  800133:	83 c4 10             	add    $0x10,%esp
  800136:	eb 1f                	jmp    800157 <_main+0x11f>
				else if (NumOfRep/3 == 2) 	{ Chose = 'c'; cprintf("c) Semi random\n");}
  800138:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80013b:	83 e8 06             	sub    $0x6,%eax
  80013e:	83 f8 02             	cmp    $0x2,%eax
  800141:	77 14                	ja     800157 <_main+0x11f>
  800143:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  800147:	83 ec 0c             	sub    $0xc,%esp
  80014a:	68 93 35 80 00       	push   $0x803593
  80014f:	e8 31 0e 00 00       	call   800f85 <cprintf>
  800154:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800157:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80015b:	74 10                	je     80016d <_main+0x135>
  80015d:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800161:	74 0a                	je     80016d <_main+0x135>
  800163:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800167:	0f 85 79 ff ff ff    	jne    8000e6 <_main+0xae>

			if (Chose == 'b')
  80016d:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800171:	75 07                	jne    80017a <_main+0x142>
			{
				//			readline("Enter the value to be initialized: ", Line);
				//			val = strtol(Line, NULL, 10) ;
				val = 1;
  800173:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
			}
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  80017a:	e8 fd 24 00 00       	call   80267c <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  80017f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800182:	c1 e0 02             	shl    $0x2,%eax
  800185:	83 ec 0c             	sub    $0xc,%esp
  800188:	50                   	push   %eax
  800189:	e8 80 1e 00 00       	call   80200e <malloc>
  80018e:	83 c4 10             	add    $0x10,%esp
  800191:	89 45 d8             	mov    %eax,-0x28(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  800194:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800197:	c1 e0 02             	shl    $0x2,%eax
  80019a:	83 ec 0c             	sub    $0xc,%esp
  80019d:	50                   	push   %eax
  80019e:	e8 6b 1e 00 00       	call   80200e <malloc>
  8001a3:	83 c4 10             	add    $0x10,%esp
  8001a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		for (int i = 0; i < NumOfElements; ++i)
  8001a9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001b0:	eb 4b                	jmp    8001fd <_main+0x1c5>
		{
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
  8001b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001bc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001bf:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001c5:	c1 e0 02             	shl    $0x2,%eax
  8001c8:	83 ec 0c             	sub    $0xc,%esp
  8001cb:	50                   	push   %eax
  8001cc:	e8 3d 1e 00 00       	call   80200e <malloc>
  8001d1:	83 c4 10             	add    $0x10,%esp
  8001d4:	89 03                	mov    %eax,(%ebx)
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
  8001d6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001e0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8001e3:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001e9:	c1 e0 02             	shl    $0x2,%eax
  8001ec:	83 ec 0c             	sub    $0xc,%esp
  8001ef:	50                   	push   %eax
  8001f0:	e8 19 1e 00 00       	call   80200e <malloc>
  8001f5:	83 c4 10             	add    $0x10,%esp
  8001f8:	89 03                	mov    %eax,(%ebx)
		sys_unlock_cons();

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
		int **M2 = malloc(sizeof(int) * NumOfElements) ;

		for (int i = 0; i < NumOfElements; ++i)
  8001fa:	ff 45 e4             	incl   -0x1c(%ebp)
  8001fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800200:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  800203:	7c ad                	jl     8001b2 <_main+0x17a>
		}

		//cprintf("matrices are created\n");

		int  i ;
		switch (Chose)
  800205:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800209:	83 f8 62             	cmp    $0x62,%eax
  80020c:	74 2e                	je     80023c <_main+0x204>
  80020e:	83 f8 63             	cmp    $0x63,%eax
  800211:	74 53                	je     800266 <_main+0x22e>
  800213:	83 f8 61             	cmp    $0x61,%eax
  800216:	75 72                	jne    80028a <_main+0x252>
		{
		case 'a':
			InitializeAscending(M1, NumOfElements);
  800218:	83 ec 08             	sub    $0x8,%esp
  80021b:	ff 75 ec             	pushl  -0x14(%ebp)
  80021e:	ff 75 d8             	pushl  -0x28(%ebp)
  800221:	e8 e2 05 00 00       	call   800808 <InitializeAscending>
  800226:	83 c4 10             	add    $0x10,%esp
			InitializeAscending(M2, NumOfElements);
  800229:	83 ec 08             	sub    $0x8,%esp
  80022c:	ff 75 ec             	pushl  -0x14(%ebp)
  80022f:	ff 75 d4             	pushl  -0x2c(%ebp)
  800232:	e8 d1 05 00 00       	call   800808 <InitializeAscending>
  800237:	83 c4 10             	add    $0x10,%esp
			break ;
  80023a:	eb 70                	jmp    8002ac <_main+0x274>
		case 'b':
			InitializeIdentical(M1, NumOfElements, val);
  80023c:	83 ec 04             	sub    $0x4,%esp
  80023f:	ff 75 f0             	pushl  -0x10(%ebp)
  800242:	ff 75 ec             	pushl  -0x14(%ebp)
  800245:	ff 75 d8             	pushl  -0x28(%ebp)
  800248:	e8 0a 06 00 00       	call   800857 <InitializeIdentical>
  80024d:	83 c4 10             	add    $0x10,%esp
			InitializeIdentical(M2, NumOfElements, val);
  800250:	83 ec 04             	sub    $0x4,%esp
  800253:	ff 75 f0             	pushl  -0x10(%ebp)
  800256:	ff 75 ec             	pushl  -0x14(%ebp)
  800259:	ff 75 d4             	pushl  -0x2c(%ebp)
  80025c:	e8 f6 05 00 00       	call   800857 <InitializeIdentical>
  800261:	83 c4 10             	add    $0x10,%esp
			break ;
  800264:	eb 46                	jmp    8002ac <_main+0x274>
		case 'c':
			InitializeSemiRandom(M1, NumOfElements);
  800266:	83 ec 08             	sub    $0x8,%esp
  800269:	ff 75 ec             	pushl  -0x14(%ebp)
  80026c:	ff 75 d8             	pushl  -0x28(%ebp)
  80026f:	e8 32 06 00 00       	call   8008a6 <InitializeSemiRandom>
  800274:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  800277:	83 ec 08             	sub    $0x8,%esp
  80027a:	ff 75 ec             	pushl  -0x14(%ebp)
  80027d:	ff 75 d4             	pushl  -0x2c(%ebp)
  800280:	e8 21 06 00 00       	call   8008a6 <InitializeSemiRandom>
  800285:	83 c4 10             	add    $0x10,%esp
			//PrintElements(M1, NumOfElements);
			break ;
  800288:	eb 22                	jmp    8002ac <_main+0x274>
		default:
			InitializeSemiRandom(M1, NumOfElements);
  80028a:	83 ec 08             	sub    $0x8,%esp
  80028d:	ff 75 ec             	pushl  -0x14(%ebp)
  800290:	ff 75 d8             	pushl  -0x28(%ebp)
  800293:	e8 0e 06 00 00       	call   8008a6 <InitializeSemiRandom>
  800298:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  80029b:	83 ec 08             	sub    $0x8,%esp
  80029e:	ff 75 ec             	pushl  -0x14(%ebp)
  8002a1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8002a4:	e8 fd 05 00 00       	call   8008a6 <InitializeSemiRandom>
  8002a9:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
  8002ac:	e8 b1 23 00 00       	call   802662 <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b1:	83 ec 0c             	sub    $0xc,%esp
  8002b4:	68 6e 35 80 00       	push   $0x80356e
  8002b9:	e8 c7 0c 00 00       	call   800f85 <cprintf>
  8002be:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep % 3 == 0) 		{ Chose = 'a'; cprintf("a) Add (+) \n");}
  8002c1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8002c4:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002c9:	99                   	cltd   
  8002ca:	f7 f9                	idiv   %ecx
  8002cc:	89 d0                	mov    %edx,%eax
  8002ce:	85 c0                	test   %eax,%eax
  8002d0:	75 16                	jne    8002e8 <_main+0x2b0>
  8002d2:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  8002d6:	83 ec 0c             	sub    $0xc,%esp
  8002d9:	68 a3 35 80 00       	push   $0x8035a3
  8002de:	e8 a2 0c 00 00       	call   800f85 <cprintf>
  8002e3:	83 c4 10             	add    $0x10,%esp
  8002e6:	eb 4e                	jmp    800336 <_main+0x2fe>
				else if (NumOfRep%3 == 1) 	{ Chose = 'b'; cprintf("b) Sub (-) \n");}
  8002e8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8002eb:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002f0:	99                   	cltd   
  8002f1:	f7 f9                	idiv   %ecx
  8002f3:	89 d0                	mov    %edx,%eax
  8002f5:	83 f8 01             	cmp    $0x1,%eax
  8002f8:	75 16                	jne    800310 <_main+0x2d8>
  8002fa:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  8002fe:	83 ec 0c             	sub    $0xc,%esp
  800301:	68 b0 35 80 00       	push   $0x8035b0
  800306:	e8 7a 0c 00 00       	call   800f85 <cprintf>
  80030b:	83 c4 10             	add    $0x10,%esp
  80030e:	eb 26                	jmp    800336 <_main+0x2fe>
				else if (NumOfRep%3 == 2) 	{ Chose = 'c'; cprintf("c) Mul (x) \n");}
  800310:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800313:	b9 03 00 00 00       	mov    $0x3,%ecx
  800318:	99                   	cltd   
  800319:	f7 f9                	idiv   %ecx
  80031b:	89 d0                	mov    %edx,%eax
  80031d:	83 f8 02             	cmp    $0x2,%eax
  800320:	75 14                	jne    800336 <_main+0x2fe>
  800322:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  800326:	83 ec 0c             	sub    $0xc,%esp
  800329:	68 bd 35 80 00       	push   $0x8035bd
  80032e:	e8 52 0c 00 00       	call   800f85 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800336:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80033a:	74 10                	je     80034c <_main+0x314>
  80033c:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800340:	74 0a                	je     80034c <_main+0x314>
  800342:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800346:	0f 85 65 ff ff ff    	jne    8002b1 <_main+0x279>
		}
		sys_unlock_cons();
  80034c:	e8 2b 23 00 00       	call   80267c <sys_unlock_cons>


		int64** Res = NULL ;
  800351:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		switch (Chose)
  800358:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80035c:	83 f8 62             	cmp    $0x62,%eax
  80035f:	74 23                	je     800384 <_main+0x34c>
  800361:	83 f8 63             	cmp    $0x63,%eax
  800364:	74 37                	je     80039d <_main+0x365>
  800366:	83 f8 61             	cmp    $0x61,%eax
  800369:	75 4b                	jne    8003b6 <_main+0x37e>
		{
		case 'a':
			Res = MatrixAddition(M1, M2, NumOfElements);
  80036b:	83 ec 04             	sub    $0x4,%esp
  80036e:	ff 75 ec             	pushl  -0x14(%ebp)
  800371:	ff 75 d4             	pushl  -0x2c(%ebp)
  800374:	ff 75 d8             	pushl  -0x28(%ebp)
  800377:	e8 d2 02 00 00       	call   80064e <MatrixAddition>
  80037c:	83 c4 10             	add    $0x10,%esp
  80037f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  800382:	eb 49                	jmp    8003cd <_main+0x395>
		case 'b':
			Res = MatrixSubtraction(M1, M2, NumOfElements);
  800384:	83 ec 04             	sub    $0x4,%esp
  800387:	ff 75 ec             	pushl  -0x14(%ebp)
  80038a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80038d:	ff 75 d8             	pushl  -0x28(%ebp)
  800390:	e8 95 03 00 00       	call   80072a <MatrixSubtraction>
  800395:	83 c4 10             	add    $0x10,%esp
  800398:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  80039b:	eb 30                	jmp    8003cd <_main+0x395>
		case 'c':
			Res = MatrixMultiply(M1, M2, NumOfElements);
  80039d:	83 ec 04             	sub    $0x4,%esp
  8003a0:	ff 75 ec             	pushl  -0x14(%ebp)
  8003a3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003a6:	ff 75 d8             	pushl  -0x28(%ebp)
  8003a9:	e8 50 01 00 00       	call   8004fe <MatrixMultiply>
  8003ae:	83 c4 10             	add    $0x10,%esp
  8003b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003b4:	eb 17                	jmp    8003cd <_main+0x395>
		default:
			Res = MatrixAddition(M1, M2, NumOfElements);
  8003b6:	83 ec 04             	sub    $0x4,%esp
  8003b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8003bc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003bf:	ff 75 d8             	pushl  -0x28(%ebp)
  8003c2:	e8 87 02 00 00       	call   80064e <MatrixAddition>
  8003c7:	83 c4 10             	add    $0x10,%esp
  8003ca:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
		}

		if (uheapPageAllocBreak > USER_HEAP_START + DYN_ALLOC_MAX_SIZE + PAGE_SIZE)
  8003cd:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8003d2:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  8003d7:	76 17                	jbe    8003f0 <_main+0x3b8>
			panic("page alloc is invoked!!");
  8003d9:	83 ec 04             	sub    $0x4,%esp
  8003dc:	68 ca 35 80 00       	push   $0x8035ca
  8003e1:	68 87 00 00 00       	push   $0x87
  8003e6:	68 e2 35 80 00       	push   $0x8035e2
  8003eb:	e8 c7 08 00 00       	call   800cb7 <_panic>

		sys_lock_cons();
  8003f0:	e8 6d 22 00 00       	call   802662 <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003f5:	83 ec 0c             	sub    $0xc,%esp
  8003f8:	68 fe 35 80 00       	push   $0x8035fe
  8003fd:	e8 83 0b 00 00       	call   800f85 <cprintf>
  800402:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800405:	e8 72 22 00 00       	call   80267c <sys_unlock_cons>

		for (int i = 0; i < NumOfElements; ++i)
  80040a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800411:	eb 5a                	jmp    80046d <_main+0x435>
		{
			free(M1[i]);
  800413:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800416:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800420:	01 d0                	add    %edx,%eax
  800422:	8b 00                	mov    (%eax),%eax
  800424:	83 ec 0c             	sub    $0xc,%esp
  800427:	50                   	push   %eax
  800428:	e8 69 1e 00 00       	call   802296 <free>
  80042d:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800430:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800433:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80043d:	01 d0                	add    %edx,%eax
  80043f:	8b 00                	mov    (%eax),%eax
  800441:	83 ec 0c             	sub    $0xc,%esp
  800444:	50                   	push   %eax
  800445:	e8 4c 1e 00 00       	call   802296 <free>
  80044a:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80044d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800450:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800457:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80045a:	01 d0                	add    %edx,%eax
  80045c:	8b 00                	mov    (%eax),%eax
  80045e:	83 ec 0c             	sub    $0xc,%esp
  800461:	50                   	push   %eax
  800462:	e8 2f 1e 00 00       	call   802296 <free>
  800467:	83 c4 10             	add    $0x10,%esp
		{
			cprintf("Operation is COMPLETED.\n");
		}
		sys_unlock_cons();

		for (int i = 0; i < NumOfElements; ++i)
  80046a:	ff 45 dc             	incl   -0x24(%ebp)
  80046d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800470:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  800473:	7c 9e                	jl     800413 <_main+0x3db>
		{
			free(M1[i]);
			free(M2[i]);
			free(Res[i]);
		}
		free(M1) ;
  800475:	83 ec 0c             	sub    $0xc,%esp
  800478:	ff 75 d8             	pushl  -0x28(%ebp)
  80047b:	e8 16 1e 00 00       	call   802296 <free>
  800480:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800483:	83 ec 0c             	sub    $0xc,%esp
  800486:	ff 75 d4             	pushl  -0x2c(%ebp)
  800489:	e8 08 1e 00 00       	call   802296 <free>
  80048e:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800491:	83 ec 0c             	sub    $0xc,%esp
  800494:	ff 75 e0             	pushl  -0x20(%ebp)
  800497:	e8 fa 1d 00 00       	call   802296 <free>
  80049c:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  80049f:	ff 45 e8             	incl   -0x18(%ebp)

		sys_lock_cons();
  8004a2:	e8 bb 21 00 00       	call   802662 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  8004a7:	83 ec 0c             	sub    $0xc,%esp
  8004aa:	68 17 36 80 00       	push   $0x803617
  8004af:	e8 d1 0a 00 00       	call   800f85 <cprintf>
  8004b4:	83 c4 10             	add    $0x10,%esp
			if (NumOfRep == 9)
  8004b7:	83 7d e8 09          	cmpl   $0x9,-0x18(%ebp)
  8004bb:	75 06                	jne    8004c3 <_main+0x48b>
				Chose = 'n' ;
  8004bd:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
  8004c1:	eb 04                	jmp    8004c7 <_main+0x48f>
			else
				Chose = 'y' ;
  8004c3:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
			cputchar(Chose);
  8004c7:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8004cb:	83 ec 0c             	sub    $0xc,%esp
  8004ce:	50                   	push   %eax
  8004cf:	e8 25 05 00 00       	call   8009f9 <cputchar>
  8004d4:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8004d7:	83 ec 0c             	sub    $0xc,%esp
  8004da:	6a 0a                	push   $0xa
  8004dc:	e8 18 05 00 00       	call   8009f9 <cputchar>
  8004e1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e4:	e8 93 21 00 00       	call   80267c <sys_unlock_cons>

	} while (Chose == 'y');
  8004e9:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004ed:	0f 84 64 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004f3:	e8 ea 24 00 00       	call   8029e2 <inctst>
}
  8004f8:	90                   	nop
  8004f9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004fc:	c9                   	leave  
  8004fd:	c3                   	ret    

008004fe <MatrixMultiply>:

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
  8004fe:	55                   	push   %ebp
  8004ff:	89 e5                	mov    %esp,%ebp
  800501:	57                   	push   %edi
  800502:	56                   	push   %esi
  800503:	53                   	push   %ebx
  800504:	83 ec 2c             	sub    $0x2c,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800507:	8b 45 10             	mov    0x10(%ebp),%eax
  80050a:	c1 e0 03             	shl    $0x3,%eax
  80050d:	83 ec 0c             	sub    $0xc,%esp
  800510:	50                   	push   %eax
  800511:	e8 f8 1a 00 00       	call   80200e <malloc>
  800516:	83 c4 10             	add    $0x10,%esp
  800519:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80051c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800523:	eb 27                	jmp    80054c <MatrixMultiply+0x4e>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800525:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800528:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80052f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800532:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800535:	8b 45 10             	mov    0x10(%ebp),%eax
  800538:	c1 e0 03             	shl    $0x3,%eax
  80053b:	83 ec 0c             	sub    $0xc,%esp
  80053e:	50                   	push   %eax
  80053f:	e8 ca 1a 00 00       	call   80200e <malloc>
  800544:	83 c4 10             	add    $0x10,%esp
  800547:	89 03                	mov    %eax,(%ebx)

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800549:	ff 45 e4             	incl   -0x1c(%ebp)
  80054c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80054f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800552:	7c d1                	jl     800525 <MatrixMultiply+0x27>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800554:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80055b:	e9 d7 00 00 00       	jmp    800637 <MatrixMultiply+0x139>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800560:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800567:	e9 bc 00 00 00       	jmp    800628 <MatrixMultiply+0x12a>
		{
			Res[i][j] = 0 ;
  80056c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80056f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800576:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800579:	01 d0                	add    %edx,%eax
  80057b:	8b 00                	mov    (%eax),%eax
  80057d:	8b 55 dc             	mov    -0x24(%ebp),%edx
  800580:	c1 e2 03             	shl    $0x3,%edx
  800583:	01 d0                	add    %edx,%eax
  800585:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80058b:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
			for (int k = 0; k < NumOfElements; ++k)
  800592:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800599:	eb 7e                	jmp    800619 <MatrixMultiply+0x11b>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
  80059b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80059e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a8:	01 d0                	add    %edx,%eax
  8005aa:	8b 00                	mov    (%eax),%eax
  8005ac:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005af:	c1 e2 03             	shl    $0x3,%edx
  8005b2:	8d 34 10             	lea    (%eax,%edx,1),%esi
  8005b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005c2:	01 d0                	add    %edx,%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005c9:	c1 e2 03             	shl    $0x3,%edx
  8005cc:	01 d0                	add    %edx,%eax
  8005ce:	8b 08                	mov    (%eax),%ecx
  8005d0:	8b 58 04             	mov    0x4(%eax),%ebx
  8005d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005d6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e0:	01 d0                	add    %edx,%eax
  8005e2:	8b 00                	mov    (%eax),%eax
  8005e4:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005e7:	c1 e2 02             	shl    $0x2,%edx
  8005ea:	01 d0                	add    %edx,%eax
  8005ec:	8b 10                	mov    (%eax),%edx
  8005ee:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005f1:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
  8005f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fb:	01 f8                	add    %edi,%eax
  8005fd:	8b 00                	mov    (%eax),%eax
  8005ff:	8b 7d dc             	mov    -0x24(%ebp),%edi
  800602:	c1 e7 02             	shl    $0x2,%edi
  800605:	01 f8                	add    %edi,%eax
  800607:	8b 00                	mov    (%eax),%eax
  800609:	0f af c2             	imul   %edx,%eax
  80060c:	99                   	cltd   
  80060d:	01 c8                	add    %ecx,%eax
  80060f:	11 da                	adc    %ebx,%edx
  800611:	89 06                	mov    %eax,(%esi)
  800613:	89 56 04             	mov    %edx,0x4(%esi)
	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = 0 ;
			for (int k = 0; k < NumOfElements; ++k)
  800616:	ff 45 d8             	incl   -0x28(%ebp)
  800619:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80061c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80061f:	0f 8c 76 ff ff ff    	jl     80059b <MatrixMultiply+0x9d>
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  800625:	ff 45 dc             	incl   -0x24(%ebp)
  800628:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80062b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80062e:	0f 8c 38 ff ff ff    	jl     80056c <MatrixMultiply+0x6e>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800634:	ff 45 e0             	incl   -0x20(%ebp)
  800637:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80063a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80063d:	0f 8c 1d ff ff ff    	jl     800560 <MatrixMultiply+0x62>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
			}
		}
	}
	return Res;
  800643:	8b 45 d4             	mov    -0x2c(%ebp),%eax
}
  800646:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800649:	5b                   	pop    %ebx
  80064a:	5e                   	pop    %esi
  80064b:	5f                   	pop    %edi
  80064c:	5d                   	pop    %ebp
  80064d:	c3                   	ret    

0080064e <MatrixAddition>:

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
  80064e:	55                   	push   %ebp
  80064f:	89 e5                	mov    %esp,%ebp
  800651:	53                   	push   %ebx
  800652:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800655:	8b 45 10             	mov    0x10(%ebp),%eax
  800658:	c1 e0 03             	shl    $0x3,%eax
  80065b:	83 ec 0c             	sub    $0xc,%esp
  80065e:	50                   	push   %eax
  80065f:	e8 aa 19 00 00       	call   80200e <malloc>
  800664:	83 c4 10             	add    $0x10,%esp
  800667:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80066a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800671:	eb 27                	jmp    80069a <MatrixAddition+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800673:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800676:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80067d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800680:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800683:	8b 45 10             	mov    0x10(%ebp),%eax
  800686:	c1 e0 03             	shl    $0x3,%eax
  800689:	83 ec 0c             	sub    $0xc,%esp
  80068c:	50                   	push   %eax
  80068d:	e8 7c 19 00 00       	call   80200e <malloc>
  800692:	83 c4 10             	add    $0x10,%esp
  800695:	89 03                	mov    %eax,(%ebx)

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800697:	ff 45 f4             	incl   -0xc(%ebp)
  80069a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80069d:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006a0:	7c d1                	jl     800673 <MatrixAddition+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8006a2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006a9:	eb 6f                	jmp    80071a <MatrixAddition+0xcc>
	{
		for (int j = 0; j < NumOfElements; ++j)
  8006ab:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8006b2:	eb 5b                	jmp    80070f <MatrixAddition+0xc1>
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
  8006b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006c1:	01 d0                	add    %edx,%eax
  8006c3:	8b 00                	mov    (%eax),%eax
  8006c5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006c8:	c1 e2 03             	shl    $0x3,%edx
  8006cb:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8006ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006db:	01 d0                	add    %edx,%eax
  8006dd:	8b 00                	mov    (%eax),%eax
  8006df:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006e2:	c1 e2 02             	shl    $0x2,%edx
  8006e5:	01 d0                	add    %edx,%eax
  8006e7:	8b 10                	mov    (%eax),%edx
  8006e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006ec:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8006f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006f6:	01 d8                	add    %ebx,%eax
  8006f8:	8b 00                	mov    (%eax),%eax
  8006fa:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8006fd:	c1 e3 02             	shl    $0x2,%ebx
  800700:	01 d8                	add    %ebx,%eax
  800702:	8b 00                	mov    (%eax),%eax
  800704:	01 d0                	add    %edx,%eax
  800706:	99                   	cltd   
  800707:	89 01                	mov    %eax,(%ecx)
  800709:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  80070c:	ff 45 ec             	incl   -0x14(%ebp)
  80070f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800712:	3b 45 10             	cmp    0x10(%ebp),%eax
  800715:	7c 9d                	jl     8006b4 <MatrixAddition+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800717:	ff 45 f0             	incl   -0x10(%ebp)
  80071a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80071d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800720:	7c 89                	jl     8006ab <MatrixAddition+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
		}
	}
	return Res;
  800722:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800725:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800728:	c9                   	leave  
  800729:	c3                   	ret    

0080072a <MatrixSubtraction>:

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
  80072a:	55                   	push   %ebp
  80072b:	89 e5                	mov    %esp,%ebp
  80072d:	53                   	push   %ebx
  80072e:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800731:	8b 45 10             	mov    0x10(%ebp),%eax
  800734:	c1 e0 03             	shl    $0x3,%eax
  800737:	83 ec 0c             	sub    $0xc,%esp
  80073a:	50                   	push   %eax
  80073b:	e8 ce 18 00 00       	call   80200e <malloc>
  800740:	83 c4 10             	add    $0x10,%esp
  800743:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800746:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80074d:	eb 27                	jmp    800776 <MatrixSubtraction+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  80074f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800752:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800759:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80075c:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  80075f:	8b 45 10             	mov    0x10(%ebp),%eax
  800762:	c1 e0 03             	shl    $0x3,%eax
  800765:	83 ec 0c             	sub    $0xc,%esp
  800768:	50                   	push   %eax
  800769:	e8 a0 18 00 00       	call   80200e <malloc>
  80076e:	83 c4 10             	add    $0x10,%esp
  800771:	89 03                	mov    %eax,(%ebx)

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800773:	ff 45 f4             	incl   -0xc(%ebp)
  800776:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800779:	3b 45 10             	cmp    0x10(%ebp),%eax
  80077c:	7c d1                	jl     80074f <MatrixSubtraction+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  80077e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800785:	eb 71                	jmp    8007f8 <MatrixSubtraction+0xce>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800787:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80078e:	eb 5d                	jmp    8007ed <MatrixSubtraction+0xc3>
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
  800790:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800793:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80079a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80079d:	01 d0                	add    %edx,%eax
  80079f:	8b 00                	mov    (%eax),%eax
  8007a1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8007a4:	c1 e2 03             	shl    $0x3,%edx
  8007a7:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8007aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8007b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b7:	01 d0                	add    %edx,%eax
  8007b9:	8b 00                	mov    (%eax),%eax
  8007bb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8007be:	c1 e2 02             	shl    $0x2,%edx
  8007c1:	01 d0                	add    %edx,%eax
  8007c3:	8b 10                	mov    (%eax),%edx
  8007c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007c8:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8007cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007d2:	01 d8                	add    %ebx,%eax
  8007d4:	8b 00                	mov    (%eax),%eax
  8007d6:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8007d9:	c1 e3 02             	shl    $0x2,%ebx
  8007dc:	01 d8                	add    %ebx,%eax
  8007de:	8b 00                	mov    (%eax),%eax
  8007e0:	29 c2                	sub    %eax,%edx
  8007e2:	89 d0                	mov    %edx,%eax
  8007e4:	99                   	cltd   
  8007e5:	89 01                	mov    %eax,(%ecx)
  8007e7:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8007ea:	ff 45 ec             	incl   -0x14(%ebp)
  8007ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007f0:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007f3:	7c 9b                	jl     800790 <MatrixSubtraction+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8007f5:	ff 45 f0             	incl   -0x10(%ebp)
  8007f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007fb:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007fe:	7c 87                	jl     800787 <MatrixSubtraction+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
		}
	}
	return Res;
  800800:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800803:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800806:	c9                   	leave  
  800807:	c3                   	ret    

00800808 <InitializeAscending>:

///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
  800808:	55                   	push   %ebp
  800809:	89 e5                	mov    %esp,%ebp
  80080b:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80080e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800815:	eb 35                	jmp    80084c <InitializeAscending+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800817:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80081e:	eb 21                	jmp    800841 <InitializeAscending+0x39>
		{
			(Elements)[i][j] = j ;
  800820:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800823:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80082a:	8b 45 08             	mov    0x8(%ebp),%eax
  80082d:	01 d0                	add    %edx,%eax
  80082f:	8b 00                	mov    (%eax),%eax
  800831:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800834:	c1 e2 02             	shl    $0x2,%edx
  800837:	01 c2                	add    %eax,%edx
  800839:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80083c:	89 02                	mov    %eax,(%edx)
void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80083e:	ff 45 f8             	incl   -0x8(%ebp)
  800841:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800844:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800847:	7c d7                	jl     800820 <InitializeAscending+0x18>
///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800849:	ff 45 fc             	incl   -0x4(%ebp)
  80084c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80084f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800852:	7c c3                	jl     800817 <InitializeAscending+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = j ;
		}
	}
}
  800854:	90                   	nop
  800855:	c9                   	leave  
  800856:	c3                   	ret    

00800857 <InitializeIdentical>:

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
  800857:	55                   	push   %ebp
  800858:	89 e5                	mov    %esp,%ebp
  80085a:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80085d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800864:	eb 35                	jmp    80089b <InitializeIdentical+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800866:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80086d:	eb 21                	jmp    800890 <InitializeIdentical+0x39>
		{
			(Elements)[i][j] = value ;
  80086f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800872:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800879:	8b 45 08             	mov    0x8(%ebp),%eax
  80087c:	01 d0                	add    %edx,%eax
  80087e:	8b 00                	mov    (%eax),%eax
  800880:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800883:	c1 e2 02             	shl    $0x2,%edx
  800886:	01 c2                	add    %eax,%edx
  800888:	8b 45 10             	mov    0x10(%ebp),%eax
  80088b:	89 02                	mov    %eax,(%edx)
void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80088d:	ff 45 f8             	incl   -0x8(%ebp)
  800890:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800893:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800896:	7c d7                	jl     80086f <InitializeIdentical+0x18>
}

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800898:	ff 45 fc             	incl   -0x4(%ebp)
  80089b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80089e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008a1:	7c c3                	jl     800866 <InitializeIdentical+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = value ;
		}
	}
}
  8008a3:	90                   	nop
  8008a4:	c9                   	leave  
  8008a5:	c3                   	ret    

008008a6 <InitializeSemiRandom>:

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
  8008a6:	55                   	push   %ebp
  8008a7:	89 e5                	mov    %esp,%ebp
  8008a9:	53                   	push   %ebx
  8008aa:	83 ec 20             	sub    $0x20,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8008ad:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8008b4:	eb 56                	jmp    80090c <InitializeSemiRandom+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008b6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8008bd:	eb 42                	jmp    800901 <InitializeSemiRandom+0x5b>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
  8008bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008c2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cc:	01 d0                	add    %edx,%eax
  8008ce:	8b 00                	mov    (%eax),%eax
  8008d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d3:	c1 e2 02             	shl    $0x2,%edx
  8008d6:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8008d9:	0f 31                	rdtsc  
  8008db:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008de:	89 55 e8             	mov    %edx,-0x18(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8008e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008e4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8008e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008ea:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8008ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008f0:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008f3:	ba 00 00 00 00       	mov    $0x0,%edx
  8008f8:	f7 f3                	div    %ebx
  8008fa:	89 d0                	mov    %edx,%eax
  8008fc:	89 01                	mov    %eax,(%ecx)
void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008fe:	ff 45 f4             	incl   -0xc(%ebp)
  800901:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800904:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800907:	7c b6                	jl     8008bf <InitializeSemiRandom+0x19>
}

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800909:	ff 45 f8             	incl   -0x8(%ebp)
  80090c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80090f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800912:	7c a2                	jl     8008b6 <InitializeSemiRandom+0x10>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
			//	cprintf("i=%d\n",i);
		}
	}
}
  800914:	90                   	nop
  800915:	83 c4 20             	add    $0x20,%esp
  800918:	5b                   	pop    %ebx
  800919:	5d                   	pop    %ebp
  80091a:	c3                   	ret    

0080091b <PrintElements>:

void PrintElements(int **Elements, int NumOfElements)
{
  80091b:	55                   	push   %ebp
  80091c:	89 e5                	mov    %esp,%ebp
  80091e:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800921:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800928:	eb 53                	jmp    80097d <PrintElements+0x62>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80092a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800931:	eb 2f                	jmp    800962 <PrintElements+0x47>
		{
			cprintf("%~%d, ",Elements[i][j]);
  800933:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800936:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80093d:	8b 45 08             	mov    0x8(%ebp),%eax
  800940:	01 d0                	add    %edx,%eax
  800942:	8b 00                	mov    (%eax),%eax
  800944:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800947:	c1 e2 02             	shl    $0x2,%edx
  80094a:	01 d0                	add    %edx,%eax
  80094c:	8b 00                	mov    (%eax),%eax
  80094e:	83 ec 08             	sub    $0x8,%esp
  800951:	50                   	push   %eax
  800952:	68 35 36 80 00       	push   $0x803635
  800957:	e8 29 06 00 00       	call   800f85 <cprintf>
  80095c:	83 c4 10             	add    $0x10,%esp
void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80095f:	ff 45 f0             	incl   -0x10(%ebp)
  800962:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800965:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800968:	7c c9                	jl     800933 <PrintElements+0x18>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
  80096a:	83 ec 0c             	sub    $0xc,%esp
  80096d:	68 3c 36 80 00       	push   $0x80363c
  800972:	e8 0e 06 00 00       	call   800f85 <cprintf>
  800977:	83 c4 10             	add    $0x10,%esp
}

void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80097a:	ff 45 f4             	incl   -0xc(%ebp)
  80097d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800980:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800983:	7c a5                	jl     80092a <PrintElements+0xf>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  800985:	90                   	nop
  800986:	c9                   	leave  
  800987:	c3                   	ret    

00800988 <PrintElements64>:

void PrintElements64(int64 **Elements, int NumOfElements)
{
  800988:	55                   	push   %ebp
  800989:	89 e5                	mov    %esp,%ebp
  80098b:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80098e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800995:	eb 57                	jmp    8009ee <PrintElements64+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800997:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80099e:	eb 33                	jmp    8009d3 <PrintElements64+0x4b>
		{
			cprintf("%~%lld, ",Elements[i][j]);
  8009a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8009aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ad:	01 d0                	add    %edx,%eax
  8009af:	8b 00                	mov    (%eax),%eax
  8009b1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8009b4:	c1 e2 03             	shl    $0x3,%edx
  8009b7:	01 d0                	add    %edx,%eax
  8009b9:	8b 50 04             	mov    0x4(%eax),%edx
  8009bc:	8b 00                	mov    (%eax),%eax
  8009be:	83 ec 04             	sub    $0x4,%esp
  8009c1:	52                   	push   %edx
  8009c2:	50                   	push   %eax
  8009c3:	68 40 36 80 00       	push   $0x803640
  8009c8:	e8 b8 05 00 00       	call   800f85 <cprintf>
  8009cd:	83 c4 10             	add    $0x10,%esp
void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8009d0:	ff 45 f0             	incl   -0x10(%ebp)
  8009d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009d6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d9:	7c c5                	jl     8009a0 <PrintElements64+0x18>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
  8009db:	83 ec 0c             	sub    $0xc,%esp
  8009de:	68 3c 36 80 00       	push   $0x80363c
  8009e3:	e8 9d 05 00 00       	call   800f85 <cprintf>
  8009e8:	83 c4 10             	add    $0x10,%esp
}

void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8009eb:	ff 45 f4             	incl   -0xc(%ebp)
  8009ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009f1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009f4:	7c a1                	jl     800997 <PrintElements64+0xf>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  8009f6:	90                   	nop
  8009f7:	c9                   	leave  
  8009f8:	c3                   	ret    

008009f9 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8009f9:	55                   	push   %ebp
  8009fa:	89 e5                	mov    %esp,%ebp
  8009fc:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8009ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800a02:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800a05:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800a09:	83 ec 0c             	sub    $0xc,%esp
  800a0c:	50                   	push   %eax
  800a0d:	e8 98 1d 00 00       	call   8027aa <sys_cputc>
  800a12:	83 c4 10             	add    $0x10,%esp
}
  800a15:	90                   	nop
  800a16:	c9                   	leave  
  800a17:	c3                   	ret    

00800a18 <getchar>:


int
getchar(void)
{
  800a18:	55                   	push   %ebp
  800a19:	89 e5                	mov    %esp,%ebp
  800a1b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800a1e:	e8 26 1c 00 00       	call   802649 <sys_cgetc>
  800a23:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800a26:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800a2a:	74 f2                	je     800a1e <getchar+0x6>
	return c;
  800a2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a2f:	c9                   	leave  
  800a30:	c3                   	ret    

00800a31 <iscons>:

int iscons(int fdnum)
{
  800a31:	55                   	push   %ebp
  800a32:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800a34:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800a39:	5d                   	pop    %ebp
  800a3a:	c3                   	ret    

00800a3b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800a3b:	55                   	push   %ebp
  800a3c:	89 e5                	mov    %esp,%ebp
  800a3e:	57                   	push   %edi
  800a3f:	56                   	push   %esi
  800a40:	53                   	push   %ebx
  800a41:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800a47:	e8 8e 1e 00 00       	call   8028da <sys_getenvindex>
  800a4c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a4f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a52:	89 d0                	mov    %edx,%eax
  800a54:	c1 e0 03             	shl    $0x3,%eax
  800a57:	01 d0                	add    %edx,%eax
  800a59:	c1 e0 06             	shl    $0x6,%eax
  800a5c:	01 d0                	add    %edx,%eax
  800a5e:	c1 e0 03             	shl    $0x3,%eax
  800a61:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a66:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a6b:	a1 20 40 80 00       	mov    0x804020,%eax
  800a70:	8a 40 10             	mov    0x10(%eax),%al
  800a73:	84 c0                	test   %al,%al
  800a75:	74 0d                	je     800a84 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a77:	a1 20 40 80 00       	mov    0x804020,%eax
  800a7c:	83 c0 10             	add    $0x10,%eax
  800a7f:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a84:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a88:	7e 0a                	jle    800a94 <libmain+0x59>
		binaryname = argv[0];
  800a8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8d:	8b 00                	mov    (%eax),%eax
  800a8f:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800a94:	83 ec 08             	sub    $0x8,%esp
  800a97:	ff 75 0c             	pushl  0xc(%ebp)
  800a9a:	ff 75 08             	pushl  0x8(%ebp)
  800a9d:	e8 96 f5 ff ff       	call   800038 <_main>
  800aa2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800aa5:	a1 00 40 80 00       	mov    0x804000,%eax
  800aaa:	85 c0                	test   %eax,%eax
  800aac:	0f 84 d3 01 00 00    	je     800c85 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800ab2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ab8:	bb c7 37 80 00       	mov    $0x8037c7,%ebx
  800abd:	ba 0e 00 00 00       	mov    $0xe,%edx
  800ac2:	89 c7                	mov    %eax,%edi
  800ac4:	89 de                	mov    %ebx,%esi
  800ac6:	89 d1                	mov    %edx,%ecx
  800ac8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aca:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800ad0:	b9 56 00 00 00       	mov    $0x56,%ecx
  800ad5:	b0 00                	mov    $0x0,%al
  800ad7:	89 d7                	mov    %edx,%edi
  800ad9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800adb:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800ae2:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800ae5:	83 ec 08             	sub    $0x8,%esp
  800ae8:	50                   	push   %eax
  800ae9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800aef:	50                   	push   %eax
  800af0:	e8 e5 1f 00 00       	call   802ada <sys_utilities>
  800af5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800af8:	e8 65 1b 00 00       	call   802662 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800afd:	83 ec 0c             	sub    $0xc,%esp
  800b00:	68 64 36 80 00       	push   $0x803664
  800b05:	e8 7b 04 00 00       	call   800f85 <cprintf>
  800b0a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800b0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800b10:	85 c0                	test   %eax,%eax
  800b12:	74 58                	je     800b6c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800b14:	e8 df 1f 00 00       	call   802af8 <sys_get_optimal_num_faults>
  800b19:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b1c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b22:	bb 2b 38 80 00       	mov    $0x80382b,%ebx
  800b27:	ba 11 00 00 00       	mov    $0x11,%edx
  800b2c:	89 c7                	mov    %eax,%edi
  800b2e:	89 de                	mov    %ebx,%esi
  800b30:	89 d1                	mov    %edx,%ecx
  800b32:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b34:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800b37:	b9 53 00 00 00       	mov    $0x53,%ecx
  800b3c:	b0 00                	mov    $0x0,%al
  800b3e:	89 d7                	mov    %edx,%edi
  800b40:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800b42:	83 ec 08             	sub    $0x8,%esp
  800b45:	ff 75 dc             	pushl  -0x24(%ebp)
  800b48:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b4e:	50                   	push   %eax
  800b4f:	e8 86 1f 00 00       	call   802ada <sys_utilities>
  800b54:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b57:	83 ec 08             	sub    $0x8,%esp
  800b5a:	ff 75 dc             	pushl  -0x24(%ebp)
  800b5d:	68 8c 36 80 00       	push   $0x80368c
  800b62:	e8 1e 04 00 00       	call   800f85 <cprintf>
  800b67:	83 c4 10             	add    $0x10,%esp
  800b6a:	eb 59                	jmp    800bc5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b6c:	a1 20 40 80 00       	mov    0x804020,%eax
  800b71:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800b77:	a1 20 40 80 00       	mov    0x804020,%eax
  800b7c:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b82:	83 ec 04             	sub    $0x4,%esp
  800b85:	52                   	push   %edx
  800b86:	50                   	push   %eax
  800b87:	68 b0 36 80 00       	push   $0x8036b0
  800b8c:	e8 f4 03 00 00       	call   800f85 <cprintf>
  800b91:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b94:	a1 20 40 80 00       	mov    0x804020,%eax
  800b99:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800b9f:	a1 20 40 80 00       	mov    0x804020,%eax
  800ba4:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800baa:	a1 20 40 80 00       	mov    0x804020,%eax
  800baf:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800bb5:	51                   	push   %ecx
  800bb6:	52                   	push   %edx
  800bb7:	50                   	push   %eax
  800bb8:	68 dc 36 80 00       	push   $0x8036dc
  800bbd:	e8 c3 03 00 00       	call   800f85 <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800bc5:	a1 20 40 80 00       	mov    0x804020,%eax
  800bca:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800bd0:	83 ec 08             	sub    $0x8,%esp
  800bd3:	50                   	push   %eax
  800bd4:	68 39 37 80 00       	push   $0x803739
  800bd9:	e8 a7 03 00 00       	call   800f85 <cprintf>
  800bde:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800be1:	83 ec 0c             	sub    $0xc,%esp
  800be4:	68 52 37 80 00       	push   $0x803752
  800be9:	e8 97 03 00 00       	call   800f85 <cprintf>
  800bee:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bf1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bf8:	eb 28                	jmp    800c22 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bfa:	a1 20 40 80 00       	mov    0x804020,%eax
  800bff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800c02:	81 c2 74 04 00 00    	add    $0x474,%edx
  800c08:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800c0b:	83 ec 04             	sub    $0x4,%esp
  800c0e:	50                   	push   %eax
  800c0f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c12:	68 6e 37 80 00       	push   $0x80376e
  800c17:	e8 69 03 00 00       	call   800f85 <cprintf>
  800c1c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c1f:	ff 45 e4             	incl   -0x1c(%ebp)
  800c22:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800c26:	7e d2                	jle    800bfa <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c28:	83 ec 0c             	sub    $0xc,%esp
  800c2b:	68 7d 37 80 00       	push   $0x80377d
  800c30:	e8 50 03 00 00       	call   800f85 <cprintf>
  800c35:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c38:	a1 20 40 80 00       	mov    0x804020,%eax
  800c3d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800c43:	83 ec 08             	sub    $0x8,%esp
  800c46:	50                   	push   %eax
  800c47:	68 84 37 80 00       	push   $0x803784
  800c4c:	e8 34 03 00 00       	call   800f85 <cprintf>
  800c51:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c54:	a1 20 40 80 00       	mov    0x804020,%eax
  800c59:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800c5f:	83 ec 08             	sub    $0x8,%esp
  800c62:	50                   	push   %eax
  800c63:	68 a4 37 80 00       	push   $0x8037a4
  800c68:	e8 18 03 00 00       	call   800f85 <cprintf>
  800c6d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c70:	83 ec 0c             	sub    $0xc,%esp
  800c73:	68 64 36 80 00       	push   $0x803664
  800c78:	e8 08 03 00 00       	call   800f85 <cprintf>
  800c7d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c80:	e8 f7 19 00 00       	call   80267c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c85:	e8 1f 00 00 00       	call   800ca9 <exit>
}
  800c8a:	90                   	nop
  800c8b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c8e:	5b                   	pop    %ebx
  800c8f:	5e                   	pop    %esi
  800c90:	5f                   	pop    %edi
  800c91:	5d                   	pop    %ebp
  800c92:	c3                   	ret    

00800c93 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c93:	55                   	push   %ebp
  800c94:	89 e5                	mov    %esp,%ebp
  800c96:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c99:	83 ec 0c             	sub    $0xc,%esp
  800c9c:	6a 00                	push   $0x0
  800c9e:	e8 03 1c 00 00       	call   8028a6 <sys_destroy_env>
  800ca3:	83 c4 10             	add    $0x10,%esp
}
  800ca6:	90                   	nop
  800ca7:	c9                   	leave  
  800ca8:	c3                   	ret    

00800ca9 <exit>:

void
exit(void)
{
  800ca9:	55                   	push   %ebp
  800caa:	89 e5                	mov    %esp,%ebp
  800cac:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800caf:	e8 58 1c 00 00       	call   80290c <sys_exit_env>
}
  800cb4:	90                   	nop
  800cb5:	c9                   	leave  
  800cb6:	c3                   	ret    

00800cb7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800cb7:	55                   	push   %ebp
  800cb8:	89 e5                	mov    %esp,%ebp
  800cba:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800cbd:	8d 45 10             	lea    0x10(%ebp),%eax
  800cc0:	83 c0 04             	add    $0x4,%eax
  800cc3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800cc6:	a1 28 41 80 00       	mov    0x804128,%eax
  800ccb:	85 c0                	test   %eax,%eax
  800ccd:	74 16                	je     800ce5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800ccf:	a1 28 41 80 00       	mov    0x804128,%eax
  800cd4:	83 ec 08             	sub    $0x8,%esp
  800cd7:	50                   	push   %eax
  800cd8:	68 90 38 80 00       	push   $0x803890
  800cdd:	e8 a3 02 00 00       	call   800f85 <cprintf>
  800ce2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800ce5:	a1 04 40 80 00       	mov    0x804004,%eax
  800cea:	83 ec 0c             	sub    $0xc,%esp
  800ced:	ff 75 0c             	pushl  0xc(%ebp)
  800cf0:	ff 75 08             	pushl  0x8(%ebp)
  800cf3:	50                   	push   %eax
  800cf4:	68 98 38 80 00       	push   $0x803898
  800cf9:	6a 74                	push   $0x74
  800cfb:	e8 b2 02 00 00       	call   800fb2 <cprintf_colored>
  800d00:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800d03:	8b 45 10             	mov    0x10(%ebp),%eax
  800d06:	83 ec 08             	sub    $0x8,%esp
  800d09:	ff 75 f4             	pushl  -0xc(%ebp)
  800d0c:	50                   	push   %eax
  800d0d:	e8 04 02 00 00       	call   800f16 <vcprintf>
  800d12:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800d15:	83 ec 08             	sub    $0x8,%esp
  800d18:	6a 00                	push   $0x0
  800d1a:	68 c0 38 80 00       	push   $0x8038c0
  800d1f:	e8 f2 01 00 00       	call   800f16 <vcprintf>
  800d24:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800d27:	e8 7d ff ff ff       	call   800ca9 <exit>

	// should not return here
	while (1) ;
  800d2c:	eb fe                	jmp    800d2c <_panic+0x75>

00800d2e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800d2e:	55                   	push   %ebp
  800d2f:	89 e5                	mov    %esp,%ebp
  800d31:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800d34:	a1 20 40 80 00       	mov    0x804020,%eax
  800d39:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800d3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d42:	39 c2                	cmp    %eax,%edx
  800d44:	74 14                	je     800d5a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800d46:	83 ec 04             	sub    $0x4,%esp
  800d49:	68 c4 38 80 00       	push   $0x8038c4
  800d4e:	6a 26                	push   $0x26
  800d50:	68 10 39 80 00       	push   $0x803910
  800d55:	e8 5d ff ff ff       	call   800cb7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800d5a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800d61:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d68:	e9 c5 00 00 00       	jmp    800e32 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800d6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d70:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800d77:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7a:	01 d0                	add    %edx,%eax
  800d7c:	8b 00                	mov    (%eax),%eax
  800d7e:	85 c0                	test   %eax,%eax
  800d80:	75 08                	jne    800d8a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800d82:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800d85:	e9 a5 00 00 00       	jmp    800e2f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800d8a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800d91:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800d98:	eb 69                	jmp    800e03 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800d9a:	a1 20 40 80 00       	mov    0x804020,%eax
  800d9f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800da5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800da8:	89 d0                	mov    %edx,%eax
  800daa:	01 c0                	add    %eax,%eax
  800dac:	01 d0                	add    %edx,%eax
  800dae:	c1 e0 03             	shl    $0x3,%eax
  800db1:	01 c8                	add    %ecx,%eax
  800db3:	8a 40 04             	mov    0x4(%eax),%al
  800db6:	84 c0                	test   %al,%al
  800db8:	75 46                	jne    800e00 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800dba:	a1 20 40 80 00       	mov    0x804020,%eax
  800dbf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800dc5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800dc8:	89 d0                	mov    %edx,%eax
  800dca:	01 c0                	add    %eax,%eax
  800dcc:	01 d0                	add    %edx,%eax
  800dce:	c1 e0 03             	shl    $0x3,%eax
  800dd1:	01 c8                	add    %ecx,%eax
  800dd3:	8b 00                	mov    (%eax),%eax
  800dd5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800dd8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ddb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800de0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800de2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800dec:	8b 45 08             	mov    0x8(%ebp),%eax
  800def:	01 c8                	add    %ecx,%eax
  800df1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800df3:	39 c2                	cmp    %eax,%edx
  800df5:	75 09                	jne    800e00 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800df7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800dfe:	eb 15                	jmp    800e15 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e00:	ff 45 e8             	incl   -0x18(%ebp)
  800e03:	a1 20 40 80 00       	mov    0x804020,%eax
  800e08:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800e0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800e11:	39 c2                	cmp    %eax,%edx
  800e13:	77 85                	ja     800d9a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800e15:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800e19:	75 14                	jne    800e2f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800e1b:	83 ec 04             	sub    $0x4,%esp
  800e1e:	68 1c 39 80 00       	push   $0x80391c
  800e23:	6a 3a                	push   $0x3a
  800e25:	68 10 39 80 00       	push   $0x803910
  800e2a:	e8 88 fe ff ff       	call   800cb7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800e2f:	ff 45 f0             	incl   -0x10(%ebp)
  800e32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e35:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800e38:	0f 8c 2f ff ff ff    	jl     800d6d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800e3e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e45:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800e4c:	eb 26                	jmp    800e74 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800e4e:	a1 20 40 80 00       	mov    0x804020,%eax
  800e53:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800e59:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e5c:	89 d0                	mov    %edx,%eax
  800e5e:	01 c0                	add    %eax,%eax
  800e60:	01 d0                	add    %edx,%eax
  800e62:	c1 e0 03             	shl    $0x3,%eax
  800e65:	01 c8                	add    %ecx,%eax
  800e67:	8a 40 04             	mov    0x4(%eax),%al
  800e6a:	3c 01                	cmp    $0x1,%al
  800e6c:	75 03                	jne    800e71 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800e6e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e71:	ff 45 e0             	incl   -0x20(%ebp)
  800e74:	a1 20 40 80 00       	mov    0x804020,%eax
  800e79:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800e7f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e82:	39 c2                	cmp    %eax,%edx
  800e84:	77 c8                	ja     800e4e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800e86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800e89:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800e8c:	74 14                	je     800ea2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800e8e:	83 ec 04             	sub    $0x4,%esp
  800e91:	68 70 39 80 00       	push   $0x803970
  800e96:	6a 44                	push   $0x44
  800e98:	68 10 39 80 00       	push   $0x803910
  800e9d:	e8 15 fe ff ff       	call   800cb7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ea2:	90                   	nop
  800ea3:	c9                   	leave  
  800ea4:	c3                   	ret    

00800ea5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800ea5:	55                   	push   %ebp
  800ea6:	89 e5                	mov    %esp,%ebp
  800ea8:	53                   	push   %ebx
  800ea9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800eac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eaf:	8b 00                	mov    (%eax),%eax
  800eb1:	8d 48 01             	lea    0x1(%eax),%ecx
  800eb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eb7:	89 0a                	mov    %ecx,(%edx)
  800eb9:	8b 55 08             	mov    0x8(%ebp),%edx
  800ebc:	88 d1                	mov    %dl,%cl
  800ebe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ec1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800ec5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec8:	8b 00                	mov    (%eax),%eax
  800eca:	3d ff 00 00 00       	cmp    $0xff,%eax
  800ecf:	75 30                	jne    800f01 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800ed1:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800ed7:	a0 40 40 80 00       	mov    0x804040,%al
  800edc:	0f b6 c0             	movzbl %al,%eax
  800edf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ee2:	8b 09                	mov    (%ecx),%ecx
  800ee4:	89 cb                	mov    %ecx,%ebx
  800ee6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ee9:	83 c1 08             	add    $0x8,%ecx
  800eec:	52                   	push   %edx
  800eed:	50                   	push   %eax
  800eee:	53                   	push   %ebx
  800eef:	51                   	push   %ecx
  800ef0:	e8 29 17 00 00       	call   80261e <sys_cputs>
  800ef5:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ef8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800f01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f04:	8b 40 04             	mov    0x4(%eax),%eax
  800f07:	8d 50 01             	lea    0x1(%eax),%edx
  800f0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800f10:	90                   	nop
  800f11:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800f14:	c9                   	leave  
  800f15:	c3                   	ret    

00800f16 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800f16:	55                   	push   %ebp
  800f17:	89 e5                	mov    %esp,%ebp
  800f19:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800f1f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800f26:	00 00 00 
	b.cnt = 0;
  800f29:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800f30:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800f33:	ff 75 0c             	pushl  0xc(%ebp)
  800f36:	ff 75 08             	pushl  0x8(%ebp)
  800f39:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800f3f:	50                   	push   %eax
  800f40:	68 a5 0e 80 00       	push   $0x800ea5
  800f45:	e8 5a 02 00 00       	call   8011a4 <vprintfmt>
  800f4a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800f4d:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800f53:	a0 40 40 80 00       	mov    0x804040,%al
  800f58:	0f b6 c0             	movzbl %al,%eax
  800f5b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800f61:	52                   	push   %edx
  800f62:	50                   	push   %eax
  800f63:	51                   	push   %ecx
  800f64:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800f6a:	83 c0 08             	add    $0x8,%eax
  800f6d:	50                   	push   %eax
  800f6e:	e8 ab 16 00 00       	call   80261e <sys_cputs>
  800f73:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800f76:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800f7d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800f83:	c9                   	leave  
  800f84:	c3                   	ret    

00800f85 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800f85:	55                   	push   %ebp
  800f86:	89 e5                	mov    %esp,%ebp
  800f88:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800f8b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800f92:	8d 45 0c             	lea    0xc(%ebp),%eax
  800f95:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800f98:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9b:	83 ec 08             	sub    $0x8,%esp
  800f9e:	ff 75 f4             	pushl  -0xc(%ebp)
  800fa1:	50                   	push   %eax
  800fa2:	e8 6f ff ff ff       	call   800f16 <vcprintf>
  800fa7:	83 c4 10             	add    $0x10,%esp
  800faa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800fad:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800fb0:	c9                   	leave  
  800fb1:	c3                   	ret    

00800fb2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800fb2:	55                   	push   %ebp
  800fb3:	89 e5                	mov    %esp,%ebp
  800fb5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800fb8:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc2:	c1 e0 08             	shl    $0x8,%eax
  800fc5:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800fca:	8d 45 0c             	lea    0xc(%ebp),%eax
  800fcd:	83 c0 04             	add    $0x4,%eax
  800fd0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800fd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd6:	83 ec 08             	sub    $0x8,%esp
  800fd9:	ff 75 f4             	pushl  -0xc(%ebp)
  800fdc:	50                   	push   %eax
  800fdd:	e8 34 ff ff ff       	call   800f16 <vcprintf>
  800fe2:	83 c4 10             	add    $0x10,%esp
  800fe5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800fe8:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800fef:	07 00 00 

	return cnt;
  800ff2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ff5:	c9                   	leave  
  800ff6:	c3                   	ret    

00800ff7 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ff7:	55                   	push   %ebp
  800ff8:	89 e5                	mov    %esp,%ebp
  800ffa:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800ffd:	e8 60 16 00 00       	call   802662 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801002:	8d 45 0c             	lea    0xc(%ebp),%eax
  801005:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801008:	8b 45 08             	mov    0x8(%ebp),%eax
  80100b:	83 ec 08             	sub    $0x8,%esp
  80100e:	ff 75 f4             	pushl  -0xc(%ebp)
  801011:	50                   	push   %eax
  801012:	e8 ff fe ff ff       	call   800f16 <vcprintf>
  801017:	83 c4 10             	add    $0x10,%esp
  80101a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80101d:	e8 5a 16 00 00       	call   80267c <sys_unlock_cons>
	return cnt;
  801022:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801025:	c9                   	leave  
  801026:	c3                   	ret    

00801027 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801027:	55                   	push   %ebp
  801028:	89 e5                	mov    %esp,%ebp
  80102a:	53                   	push   %ebx
  80102b:	83 ec 14             	sub    $0x14,%esp
  80102e:	8b 45 10             	mov    0x10(%ebp),%eax
  801031:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801034:	8b 45 14             	mov    0x14(%ebp),%eax
  801037:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80103a:	8b 45 18             	mov    0x18(%ebp),%eax
  80103d:	ba 00 00 00 00       	mov    $0x0,%edx
  801042:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801045:	77 55                	ja     80109c <printnum+0x75>
  801047:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80104a:	72 05                	jb     801051 <printnum+0x2a>
  80104c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80104f:	77 4b                	ja     80109c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801051:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801054:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801057:	8b 45 18             	mov    0x18(%ebp),%eax
  80105a:	ba 00 00 00 00       	mov    $0x0,%edx
  80105f:	52                   	push   %edx
  801060:	50                   	push   %eax
  801061:	ff 75 f4             	pushl  -0xc(%ebp)
  801064:	ff 75 f0             	pushl  -0x10(%ebp)
  801067:	e8 28 22 00 00       	call   803294 <__udivdi3>
  80106c:	83 c4 10             	add    $0x10,%esp
  80106f:	83 ec 04             	sub    $0x4,%esp
  801072:	ff 75 20             	pushl  0x20(%ebp)
  801075:	53                   	push   %ebx
  801076:	ff 75 18             	pushl  0x18(%ebp)
  801079:	52                   	push   %edx
  80107a:	50                   	push   %eax
  80107b:	ff 75 0c             	pushl  0xc(%ebp)
  80107e:	ff 75 08             	pushl  0x8(%ebp)
  801081:	e8 a1 ff ff ff       	call   801027 <printnum>
  801086:	83 c4 20             	add    $0x20,%esp
  801089:	eb 1a                	jmp    8010a5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80108b:	83 ec 08             	sub    $0x8,%esp
  80108e:	ff 75 0c             	pushl  0xc(%ebp)
  801091:	ff 75 20             	pushl  0x20(%ebp)
  801094:	8b 45 08             	mov    0x8(%ebp),%eax
  801097:	ff d0                	call   *%eax
  801099:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80109c:	ff 4d 1c             	decl   0x1c(%ebp)
  80109f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8010a3:	7f e6                	jg     80108b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8010a5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8010a8:	bb 00 00 00 00       	mov    $0x0,%ebx
  8010ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b3:	53                   	push   %ebx
  8010b4:	51                   	push   %ecx
  8010b5:	52                   	push   %edx
  8010b6:	50                   	push   %eax
  8010b7:	e8 e8 22 00 00       	call   8033a4 <__umoddi3>
  8010bc:	83 c4 10             	add    $0x10,%esp
  8010bf:	05 d4 3b 80 00       	add    $0x803bd4,%eax
  8010c4:	8a 00                	mov    (%eax),%al
  8010c6:	0f be c0             	movsbl %al,%eax
  8010c9:	83 ec 08             	sub    $0x8,%esp
  8010cc:	ff 75 0c             	pushl  0xc(%ebp)
  8010cf:	50                   	push   %eax
  8010d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d3:	ff d0                	call   *%eax
  8010d5:	83 c4 10             	add    $0x10,%esp
}
  8010d8:	90                   	nop
  8010d9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8010dc:	c9                   	leave  
  8010dd:	c3                   	ret    

008010de <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8010de:	55                   	push   %ebp
  8010df:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8010e1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8010e5:	7e 1c                	jle    801103 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8010e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ea:	8b 00                	mov    (%eax),%eax
  8010ec:	8d 50 08             	lea    0x8(%eax),%edx
  8010ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f2:	89 10                	mov    %edx,(%eax)
  8010f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f7:	8b 00                	mov    (%eax),%eax
  8010f9:	83 e8 08             	sub    $0x8,%eax
  8010fc:	8b 50 04             	mov    0x4(%eax),%edx
  8010ff:	8b 00                	mov    (%eax),%eax
  801101:	eb 40                	jmp    801143 <getuint+0x65>
	else if (lflag)
  801103:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801107:	74 1e                	je     801127 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	8b 00                	mov    (%eax),%eax
  80110e:	8d 50 04             	lea    0x4(%eax),%edx
  801111:	8b 45 08             	mov    0x8(%ebp),%eax
  801114:	89 10                	mov    %edx,(%eax)
  801116:	8b 45 08             	mov    0x8(%ebp),%eax
  801119:	8b 00                	mov    (%eax),%eax
  80111b:	83 e8 04             	sub    $0x4,%eax
  80111e:	8b 00                	mov    (%eax),%eax
  801120:	ba 00 00 00 00       	mov    $0x0,%edx
  801125:	eb 1c                	jmp    801143 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801127:	8b 45 08             	mov    0x8(%ebp),%eax
  80112a:	8b 00                	mov    (%eax),%eax
  80112c:	8d 50 04             	lea    0x4(%eax),%edx
  80112f:	8b 45 08             	mov    0x8(%ebp),%eax
  801132:	89 10                	mov    %edx,(%eax)
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
  801137:	8b 00                	mov    (%eax),%eax
  801139:	83 e8 04             	sub    $0x4,%eax
  80113c:	8b 00                	mov    (%eax),%eax
  80113e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801143:	5d                   	pop    %ebp
  801144:	c3                   	ret    

00801145 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801145:	55                   	push   %ebp
  801146:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801148:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80114c:	7e 1c                	jle    80116a <getint+0x25>
		return va_arg(*ap, long long);
  80114e:	8b 45 08             	mov    0x8(%ebp),%eax
  801151:	8b 00                	mov    (%eax),%eax
  801153:	8d 50 08             	lea    0x8(%eax),%edx
  801156:	8b 45 08             	mov    0x8(%ebp),%eax
  801159:	89 10                	mov    %edx,(%eax)
  80115b:	8b 45 08             	mov    0x8(%ebp),%eax
  80115e:	8b 00                	mov    (%eax),%eax
  801160:	83 e8 08             	sub    $0x8,%eax
  801163:	8b 50 04             	mov    0x4(%eax),%edx
  801166:	8b 00                	mov    (%eax),%eax
  801168:	eb 38                	jmp    8011a2 <getint+0x5d>
	else if (lflag)
  80116a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80116e:	74 1a                	je     80118a <getint+0x45>
		return va_arg(*ap, long);
  801170:	8b 45 08             	mov    0x8(%ebp),%eax
  801173:	8b 00                	mov    (%eax),%eax
  801175:	8d 50 04             	lea    0x4(%eax),%edx
  801178:	8b 45 08             	mov    0x8(%ebp),%eax
  80117b:	89 10                	mov    %edx,(%eax)
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	8b 00                	mov    (%eax),%eax
  801182:	83 e8 04             	sub    $0x4,%eax
  801185:	8b 00                	mov    (%eax),%eax
  801187:	99                   	cltd   
  801188:	eb 18                	jmp    8011a2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80118a:	8b 45 08             	mov    0x8(%ebp),%eax
  80118d:	8b 00                	mov    (%eax),%eax
  80118f:	8d 50 04             	lea    0x4(%eax),%edx
  801192:	8b 45 08             	mov    0x8(%ebp),%eax
  801195:	89 10                	mov    %edx,(%eax)
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	8b 00                	mov    (%eax),%eax
  80119c:	83 e8 04             	sub    $0x4,%eax
  80119f:	8b 00                	mov    (%eax),%eax
  8011a1:	99                   	cltd   
}
  8011a2:	5d                   	pop    %ebp
  8011a3:	c3                   	ret    

008011a4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8011a4:	55                   	push   %ebp
  8011a5:	89 e5                	mov    %esp,%ebp
  8011a7:	56                   	push   %esi
  8011a8:	53                   	push   %ebx
  8011a9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8011ac:	eb 17                	jmp    8011c5 <vprintfmt+0x21>
			if (ch == '\0')
  8011ae:	85 db                	test   %ebx,%ebx
  8011b0:	0f 84 c1 03 00 00    	je     801577 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8011b6:	83 ec 08             	sub    $0x8,%esp
  8011b9:	ff 75 0c             	pushl  0xc(%ebp)
  8011bc:	53                   	push   %ebx
  8011bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c0:	ff d0                	call   *%eax
  8011c2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8011c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c8:	8d 50 01             	lea    0x1(%eax),%edx
  8011cb:	89 55 10             	mov    %edx,0x10(%ebp)
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	0f b6 d8             	movzbl %al,%ebx
  8011d3:	83 fb 25             	cmp    $0x25,%ebx
  8011d6:	75 d6                	jne    8011ae <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8011d8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8011dc:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8011e3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8011ea:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8011f1:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8011f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fb:	8d 50 01             	lea    0x1(%eax),%edx
  8011fe:	89 55 10             	mov    %edx,0x10(%ebp)
  801201:	8a 00                	mov    (%eax),%al
  801203:	0f b6 d8             	movzbl %al,%ebx
  801206:	8d 43 dd             	lea    -0x23(%ebx),%eax
  801209:	83 f8 5b             	cmp    $0x5b,%eax
  80120c:	0f 87 3d 03 00 00    	ja     80154f <vprintfmt+0x3ab>
  801212:	8b 04 85 f8 3b 80 00 	mov    0x803bf8(,%eax,4),%eax
  801219:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80121b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80121f:	eb d7                	jmp    8011f8 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801221:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  801225:	eb d1                	jmp    8011f8 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801227:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80122e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801231:	89 d0                	mov    %edx,%eax
  801233:	c1 e0 02             	shl    $0x2,%eax
  801236:	01 d0                	add    %edx,%eax
  801238:	01 c0                	add    %eax,%eax
  80123a:	01 d8                	add    %ebx,%eax
  80123c:	83 e8 30             	sub    $0x30,%eax
  80123f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801242:	8b 45 10             	mov    0x10(%ebp),%eax
  801245:	8a 00                	mov    (%eax),%al
  801247:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80124a:	83 fb 2f             	cmp    $0x2f,%ebx
  80124d:	7e 3e                	jle    80128d <vprintfmt+0xe9>
  80124f:	83 fb 39             	cmp    $0x39,%ebx
  801252:	7f 39                	jg     80128d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801254:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  801257:	eb d5                	jmp    80122e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  801259:	8b 45 14             	mov    0x14(%ebp),%eax
  80125c:	83 c0 04             	add    $0x4,%eax
  80125f:	89 45 14             	mov    %eax,0x14(%ebp)
  801262:	8b 45 14             	mov    0x14(%ebp),%eax
  801265:	83 e8 04             	sub    $0x4,%eax
  801268:	8b 00                	mov    (%eax),%eax
  80126a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80126d:	eb 1f                	jmp    80128e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80126f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801273:	79 83                	jns    8011f8 <vprintfmt+0x54>
				width = 0;
  801275:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80127c:	e9 77 ff ff ff       	jmp    8011f8 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801281:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801288:	e9 6b ff ff ff       	jmp    8011f8 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80128d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80128e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801292:	0f 89 60 ff ff ff    	jns    8011f8 <vprintfmt+0x54>
				width = precision, precision = -1;
  801298:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80129b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80129e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8012a5:	e9 4e ff ff ff       	jmp    8011f8 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8012aa:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8012ad:	e9 46 ff ff ff       	jmp    8011f8 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8012b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8012b5:	83 c0 04             	add    $0x4,%eax
  8012b8:	89 45 14             	mov    %eax,0x14(%ebp)
  8012bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8012be:	83 e8 04             	sub    $0x4,%eax
  8012c1:	8b 00                	mov    (%eax),%eax
  8012c3:	83 ec 08             	sub    $0x8,%esp
  8012c6:	ff 75 0c             	pushl  0xc(%ebp)
  8012c9:	50                   	push   %eax
  8012ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cd:	ff d0                	call   *%eax
  8012cf:	83 c4 10             	add    $0x10,%esp
			break;
  8012d2:	e9 9b 02 00 00       	jmp    801572 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8012d7:	8b 45 14             	mov    0x14(%ebp),%eax
  8012da:	83 c0 04             	add    $0x4,%eax
  8012dd:	89 45 14             	mov    %eax,0x14(%ebp)
  8012e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8012e3:	83 e8 04             	sub    $0x4,%eax
  8012e6:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8012e8:	85 db                	test   %ebx,%ebx
  8012ea:	79 02                	jns    8012ee <vprintfmt+0x14a>
				err = -err;
  8012ec:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8012ee:	83 fb 64             	cmp    $0x64,%ebx
  8012f1:	7f 0b                	jg     8012fe <vprintfmt+0x15a>
  8012f3:	8b 34 9d 40 3a 80 00 	mov    0x803a40(,%ebx,4),%esi
  8012fa:	85 f6                	test   %esi,%esi
  8012fc:	75 19                	jne    801317 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8012fe:	53                   	push   %ebx
  8012ff:	68 e5 3b 80 00       	push   $0x803be5
  801304:	ff 75 0c             	pushl  0xc(%ebp)
  801307:	ff 75 08             	pushl  0x8(%ebp)
  80130a:	e8 70 02 00 00       	call   80157f <printfmt>
  80130f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801312:	e9 5b 02 00 00       	jmp    801572 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801317:	56                   	push   %esi
  801318:	68 ee 3b 80 00       	push   $0x803bee
  80131d:	ff 75 0c             	pushl  0xc(%ebp)
  801320:	ff 75 08             	pushl  0x8(%ebp)
  801323:	e8 57 02 00 00       	call   80157f <printfmt>
  801328:	83 c4 10             	add    $0x10,%esp
			break;
  80132b:	e9 42 02 00 00       	jmp    801572 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801330:	8b 45 14             	mov    0x14(%ebp),%eax
  801333:	83 c0 04             	add    $0x4,%eax
  801336:	89 45 14             	mov    %eax,0x14(%ebp)
  801339:	8b 45 14             	mov    0x14(%ebp),%eax
  80133c:	83 e8 04             	sub    $0x4,%eax
  80133f:	8b 30                	mov    (%eax),%esi
  801341:	85 f6                	test   %esi,%esi
  801343:	75 05                	jne    80134a <vprintfmt+0x1a6>
				p = "(null)";
  801345:	be f1 3b 80 00       	mov    $0x803bf1,%esi
			if (width > 0 && padc != '-')
  80134a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80134e:	7e 6d                	jle    8013bd <vprintfmt+0x219>
  801350:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801354:	74 67                	je     8013bd <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801356:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801359:	83 ec 08             	sub    $0x8,%esp
  80135c:	50                   	push   %eax
  80135d:	56                   	push   %esi
  80135e:	e8 1e 03 00 00       	call   801681 <strnlen>
  801363:	83 c4 10             	add    $0x10,%esp
  801366:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801369:	eb 16                	jmp    801381 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80136b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80136f:	83 ec 08             	sub    $0x8,%esp
  801372:	ff 75 0c             	pushl  0xc(%ebp)
  801375:	50                   	push   %eax
  801376:	8b 45 08             	mov    0x8(%ebp),%eax
  801379:	ff d0                	call   *%eax
  80137b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80137e:	ff 4d e4             	decl   -0x1c(%ebp)
  801381:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801385:	7f e4                	jg     80136b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801387:	eb 34                	jmp    8013bd <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801389:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80138d:	74 1c                	je     8013ab <vprintfmt+0x207>
  80138f:	83 fb 1f             	cmp    $0x1f,%ebx
  801392:	7e 05                	jle    801399 <vprintfmt+0x1f5>
  801394:	83 fb 7e             	cmp    $0x7e,%ebx
  801397:	7e 12                	jle    8013ab <vprintfmt+0x207>
					putch('?', putdat);
  801399:	83 ec 08             	sub    $0x8,%esp
  80139c:	ff 75 0c             	pushl  0xc(%ebp)
  80139f:	6a 3f                	push   $0x3f
  8013a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a4:	ff d0                	call   *%eax
  8013a6:	83 c4 10             	add    $0x10,%esp
  8013a9:	eb 0f                	jmp    8013ba <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8013ab:	83 ec 08             	sub    $0x8,%esp
  8013ae:	ff 75 0c             	pushl  0xc(%ebp)
  8013b1:	53                   	push   %ebx
  8013b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b5:	ff d0                	call   *%eax
  8013b7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8013ba:	ff 4d e4             	decl   -0x1c(%ebp)
  8013bd:	89 f0                	mov    %esi,%eax
  8013bf:	8d 70 01             	lea    0x1(%eax),%esi
  8013c2:	8a 00                	mov    (%eax),%al
  8013c4:	0f be d8             	movsbl %al,%ebx
  8013c7:	85 db                	test   %ebx,%ebx
  8013c9:	74 24                	je     8013ef <vprintfmt+0x24b>
  8013cb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8013cf:	78 b8                	js     801389 <vprintfmt+0x1e5>
  8013d1:	ff 4d e0             	decl   -0x20(%ebp)
  8013d4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8013d8:	79 af                	jns    801389 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8013da:	eb 13                	jmp    8013ef <vprintfmt+0x24b>
				putch(' ', putdat);
  8013dc:	83 ec 08             	sub    $0x8,%esp
  8013df:	ff 75 0c             	pushl  0xc(%ebp)
  8013e2:	6a 20                	push   $0x20
  8013e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e7:	ff d0                	call   *%eax
  8013e9:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8013ec:	ff 4d e4             	decl   -0x1c(%ebp)
  8013ef:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8013f3:	7f e7                	jg     8013dc <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8013f5:	e9 78 01 00 00       	jmp    801572 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8013fa:	83 ec 08             	sub    $0x8,%esp
  8013fd:	ff 75 e8             	pushl  -0x18(%ebp)
  801400:	8d 45 14             	lea    0x14(%ebp),%eax
  801403:	50                   	push   %eax
  801404:	e8 3c fd ff ff       	call   801145 <getint>
  801409:	83 c4 10             	add    $0x10,%esp
  80140c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80140f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801412:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801415:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801418:	85 d2                	test   %edx,%edx
  80141a:	79 23                	jns    80143f <vprintfmt+0x29b>
				putch('-', putdat);
  80141c:	83 ec 08             	sub    $0x8,%esp
  80141f:	ff 75 0c             	pushl  0xc(%ebp)
  801422:	6a 2d                	push   $0x2d
  801424:	8b 45 08             	mov    0x8(%ebp),%eax
  801427:	ff d0                	call   *%eax
  801429:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80142c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80142f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801432:	f7 d8                	neg    %eax
  801434:	83 d2 00             	adc    $0x0,%edx
  801437:	f7 da                	neg    %edx
  801439:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80143c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80143f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801446:	e9 bc 00 00 00       	jmp    801507 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80144b:	83 ec 08             	sub    $0x8,%esp
  80144e:	ff 75 e8             	pushl  -0x18(%ebp)
  801451:	8d 45 14             	lea    0x14(%ebp),%eax
  801454:	50                   	push   %eax
  801455:	e8 84 fc ff ff       	call   8010de <getuint>
  80145a:	83 c4 10             	add    $0x10,%esp
  80145d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801460:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801463:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80146a:	e9 98 00 00 00       	jmp    801507 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80146f:	83 ec 08             	sub    $0x8,%esp
  801472:	ff 75 0c             	pushl  0xc(%ebp)
  801475:	6a 58                	push   $0x58
  801477:	8b 45 08             	mov    0x8(%ebp),%eax
  80147a:	ff d0                	call   *%eax
  80147c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80147f:	83 ec 08             	sub    $0x8,%esp
  801482:	ff 75 0c             	pushl  0xc(%ebp)
  801485:	6a 58                	push   $0x58
  801487:	8b 45 08             	mov    0x8(%ebp),%eax
  80148a:	ff d0                	call   *%eax
  80148c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80148f:	83 ec 08             	sub    $0x8,%esp
  801492:	ff 75 0c             	pushl  0xc(%ebp)
  801495:	6a 58                	push   $0x58
  801497:	8b 45 08             	mov    0x8(%ebp),%eax
  80149a:	ff d0                	call   *%eax
  80149c:	83 c4 10             	add    $0x10,%esp
			break;
  80149f:	e9 ce 00 00 00       	jmp    801572 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8014a4:	83 ec 08             	sub    $0x8,%esp
  8014a7:	ff 75 0c             	pushl  0xc(%ebp)
  8014aa:	6a 30                	push   $0x30
  8014ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8014af:	ff d0                	call   *%eax
  8014b1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8014b4:	83 ec 08             	sub    $0x8,%esp
  8014b7:	ff 75 0c             	pushl  0xc(%ebp)
  8014ba:	6a 78                	push   $0x78
  8014bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bf:	ff d0                	call   *%eax
  8014c1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8014c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c7:	83 c0 04             	add    $0x4,%eax
  8014ca:	89 45 14             	mov    %eax,0x14(%ebp)
  8014cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d0:	83 e8 04             	sub    $0x4,%eax
  8014d3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8014d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014d8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8014df:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8014e6:	eb 1f                	jmp    801507 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8014e8:	83 ec 08             	sub    $0x8,%esp
  8014eb:	ff 75 e8             	pushl  -0x18(%ebp)
  8014ee:	8d 45 14             	lea    0x14(%ebp),%eax
  8014f1:	50                   	push   %eax
  8014f2:	e8 e7 fb ff ff       	call   8010de <getuint>
  8014f7:	83 c4 10             	add    $0x10,%esp
  8014fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014fd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801500:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801507:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80150b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80150e:	83 ec 04             	sub    $0x4,%esp
  801511:	52                   	push   %edx
  801512:	ff 75 e4             	pushl  -0x1c(%ebp)
  801515:	50                   	push   %eax
  801516:	ff 75 f4             	pushl  -0xc(%ebp)
  801519:	ff 75 f0             	pushl  -0x10(%ebp)
  80151c:	ff 75 0c             	pushl  0xc(%ebp)
  80151f:	ff 75 08             	pushl  0x8(%ebp)
  801522:	e8 00 fb ff ff       	call   801027 <printnum>
  801527:	83 c4 20             	add    $0x20,%esp
			break;
  80152a:	eb 46                	jmp    801572 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80152c:	83 ec 08             	sub    $0x8,%esp
  80152f:	ff 75 0c             	pushl  0xc(%ebp)
  801532:	53                   	push   %ebx
  801533:	8b 45 08             	mov    0x8(%ebp),%eax
  801536:	ff d0                	call   *%eax
  801538:	83 c4 10             	add    $0x10,%esp
			break;
  80153b:	eb 35                	jmp    801572 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80153d:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801544:	eb 2c                	jmp    801572 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801546:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  80154d:	eb 23                	jmp    801572 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80154f:	83 ec 08             	sub    $0x8,%esp
  801552:	ff 75 0c             	pushl  0xc(%ebp)
  801555:	6a 25                	push   $0x25
  801557:	8b 45 08             	mov    0x8(%ebp),%eax
  80155a:	ff d0                	call   *%eax
  80155c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80155f:	ff 4d 10             	decl   0x10(%ebp)
  801562:	eb 03                	jmp    801567 <vprintfmt+0x3c3>
  801564:	ff 4d 10             	decl   0x10(%ebp)
  801567:	8b 45 10             	mov    0x10(%ebp),%eax
  80156a:	48                   	dec    %eax
  80156b:	8a 00                	mov    (%eax),%al
  80156d:	3c 25                	cmp    $0x25,%al
  80156f:	75 f3                	jne    801564 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801571:	90                   	nop
		}
	}
  801572:	e9 35 fc ff ff       	jmp    8011ac <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801577:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801578:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80157b:	5b                   	pop    %ebx
  80157c:	5e                   	pop    %esi
  80157d:	5d                   	pop    %ebp
  80157e:	c3                   	ret    

0080157f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80157f:	55                   	push   %ebp
  801580:	89 e5                	mov    %esp,%ebp
  801582:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801585:	8d 45 10             	lea    0x10(%ebp),%eax
  801588:	83 c0 04             	add    $0x4,%eax
  80158b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80158e:	8b 45 10             	mov    0x10(%ebp),%eax
  801591:	ff 75 f4             	pushl  -0xc(%ebp)
  801594:	50                   	push   %eax
  801595:	ff 75 0c             	pushl  0xc(%ebp)
  801598:	ff 75 08             	pushl  0x8(%ebp)
  80159b:	e8 04 fc ff ff       	call   8011a4 <vprintfmt>
  8015a0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8015a3:	90                   	nop
  8015a4:	c9                   	leave  
  8015a5:	c3                   	ret    

008015a6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8015a6:	55                   	push   %ebp
  8015a7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8015a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ac:	8b 40 08             	mov    0x8(%eax),%eax
  8015af:	8d 50 01             	lea    0x1(%eax),%edx
  8015b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8015b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bb:	8b 10                	mov    (%eax),%edx
  8015bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c0:	8b 40 04             	mov    0x4(%eax),%eax
  8015c3:	39 c2                	cmp    %eax,%edx
  8015c5:	73 12                	jae    8015d9 <sprintputch+0x33>
		*b->buf++ = ch;
  8015c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ca:	8b 00                	mov    (%eax),%eax
  8015cc:	8d 48 01             	lea    0x1(%eax),%ecx
  8015cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d2:	89 0a                	mov    %ecx,(%edx)
  8015d4:	8b 55 08             	mov    0x8(%ebp),%edx
  8015d7:	88 10                	mov    %dl,(%eax)
}
  8015d9:	90                   	nop
  8015da:	5d                   	pop    %ebp
  8015db:	c3                   	ret    

008015dc <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8015dc:	55                   	push   %ebp
  8015dd:	89 e5                	mov    %esp,%ebp
  8015df:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8015e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8015e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015eb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f1:	01 d0                	add    %edx,%eax
  8015f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015f6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8015fd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801601:	74 06                	je     801609 <vsnprintf+0x2d>
  801603:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801607:	7f 07                	jg     801610 <vsnprintf+0x34>
		return -E_INVAL;
  801609:	b8 03 00 00 00       	mov    $0x3,%eax
  80160e:	eb 20                	jmp    801630 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801610:	ff 75 14             	pushl  0x14(%ebp)
  801613:	ff 75 10             	pushl  0x10(%ebp)
  801616:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801619:	50                   	push   %eax
  80161a:	68 a6 15 80 00       	push   $0x8015a6
  80161f:	e8 80 fb ff ff       	call   8011a4 <vprintfmt>
  801624:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801627:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80162a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80162d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801630:	c9                   	leave  
  801631:	c3                   	ret    

00801632 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801632:	55                   	push   %ebp
  801633:	89 e5                	mov    %esp,%ebp
  801635:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801638:	8d 45 10             	lea    0x10(%ebp),%eax
  80163b:	83 c0 04             	add    $0x4,%eax
  80163e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801641:	8b 45 10             	mov    0x10(%ebp),%eax
  801644:	ff 75 f4             	pushl  -0xc(%ebp)
  801647:	50                   	push   %eax
  801648:	ff 75 0c             	pushl  0xc(%ebp)
  80164b:	ff 75 08             	pushl  0x8(%ebp)
  80164e:	e8 89 ff ff ff       	call   8015dc <vsnprintf>
  801653:	83 c4 10             	add    $0x10,%esp
  801656:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801659:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
  801661:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801664:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80166b:	eb 06                	jmp    801673 <strlen+0x15>
		n++;
  80166d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801670:	ff 45 08             	incl   0x8(%ebp)
  801673:	8b 45 08             	mov    0x8(%ebp),%eax
  801676:	8a 00                	mov    (%eax),%al
  801678:	84 c0                	test   %al,%al
  80167a:	75 f1                	jne    80166d <strlen+0xf>
		n++;
	return n;
  80167c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80167f:	c9                   	leave  
  801680:	c3                   	ret    

00801681 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801681:	55                   	push   %ebp
  801682:	89 e5                	mov    %esp,%ebp
  801684:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801687:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80168e:	eb 09                	jmp    801699 <strnlen+0x18>
		n++;
  801690:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801693:	ff 45 08             	incl   0x8(%ebp)
  801696:	ff 4d 0c             	decl   0xc(%ebp)
  801699:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80169d:	74 09                	je     8016a8 <strnlen+0x27>
  80169f:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a2:	8a 00                	mov    (%eax),%al
  8016a4:	84 c0                	test   %al,%al
  8016a6:	75 e8                	jne    801690 <strnlen+0xf>
		n++;
	return n;
  8016a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016ab:	c9                   	leave  
  8016ac:	c3                   	ret    

008016ad <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8016ad:	55                   	push   %ebp
  8016ae:	89 e5                	mov    %esp,%ebp
  8016b0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8016b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8016b9:	90                   	nop
  8016ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bd:	8d 50 01             	lea    0x1(%eax),%edx
  8016c0:	89 55 08             	mov    %edx,0x8(%ebp)
  8016c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016c9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016cc:	8a 12                	mov    (%edx),%dl
  8016ce:	88 10                	mov    %dl,(%eax)
  8016d0:	8a 00                	mov    (%eax),%al
  8016d2:	84 c0                	test   %al,%al
  8016d4:	75 e4                	jne    8016ba <strcpy+0xd>
		/* do nothing */;
	return ret;
  8016d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016d9:	c9                   	leave  
  8016da:	c3                   	ret    

008016db <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8016db:	55                   	push   %ebp
  8016dc:	89 e5                	mov    %esp,%ebp
  8016de:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8016e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8016e7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016ee:	eb 1f                	jmp    80170f <strncpy+0x34>
		*dst++ = *src;
  8016f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f3:	8d 50 01             	lea    0x1(%eax),%edx
  8016f6:	89 55 08             	mov    %edx,0x8(%ebp)
  8016f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016fc:	8a 12                	mov    (%edx),%dl
  8016fe:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801700:	8b 45 0c             	mov    0xc(%ebp),%eax
  801703:	8a 00                	mov    (%eax),%al
  801705:	84 c0                	test   %al,%al
  801707:	74 03                	je     80170c <strncpy+0x31>
			src++;
  801709:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80170c:	ff 45 fc             	incl   -0x4(%ebp)
  80170f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801712:	3b 45 10             	cmp    0x10(%ebp),%eax
  801715:	72 d9                	jb     8016f0 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801717:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80171a:	c9                   	leave  
  80171b:	c3                   	ret    

0080171c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80171c:	55                   	push   %ebp
  80171d:	89 e5                	mov    %esp,%ebp
  80171f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801722:	8b 45 08             	mov    0x8(%ebp),%eax
  801725:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801728:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80172c:	74 30                	je     80175e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80172e:	eb 16                	jmp    801746 <strlcpy+0x2a>
			*dst++ = *src++;
  801730:	8b 45 08             	mov    0x8(%ebp),%eax
  801733:	8d 50 01             	lea    0x1(%eax),%edx
  801736:	89 55 08             	mov    %edx,0x8(%ebp)
  801739:	8b 55 0c             	mov    0xc(%ebp),%edx
  80173c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80173f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801742:	8a 12                	mov    (%edx),%dl
  801744:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801746:	ff 4d 10             	decl   0x10(%ebp)
  801749:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80174d:	74 09                	je     801758 <strlcpy+0x3c>
  80174f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801752:	8a 00                	mov    (%eax),%al
  801754:	84 c0                	test   %al,%al
  801756:	75 d8                	jne    801730 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801758:	8b 45 08             	mov    0x8(%ebp),%eax
  80175b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80175e:	8b 55 08             	mov    0x8(%ebp),%edx
  801761:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801764:	29 c2                	sub    %eax,%edx
  801766:	89 d0                	mov    %edx,%eax
}
  801768:	c9                   	leave  
  801769:	c3                   	ret    

0080176a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80176a:	55                   	push   %ebp
  80176b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80176d:	eb 06                	jmp    801775 <strcmp+0xb>
		p++, q++;
  80176f:	ff 45 08             	incl   0x8(%ebp)
  801772:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801775:	8b 45 08             	mov    0x8(%ebp),%eax
  801778:	8a 00                	mov    (%eax),%al
  80177a:	84 c0                	test   %al,%al
  80177c:	74 0e                	je     80178c <strcmp+0x22>
  80177e:	8b 45 08             	mov    0x8(%ebp),%eax
  801781:	8a 10                	mov    (%eax),%dl
  801783:	8b 45 0c             	mov    0xc(%ebp),%eax
  801786:	8a 00                	mov    (%eax),%al
  801788:	38 c2                	cmp    %al,%dl
  80178a:	74 e3                	je     80176f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80178c:	8b 45 08             	mov    0x8(%ebp),%eax
  80178f:	8a 00                	mov    (%eax),%al
  801791:	0f b6 d0             	movzbl %al,%edx
  801794:	8b 45 0c             	mov    0xc(%ebp),%eax
  801797:	8a 00                	mov    (%eax),%al
  801799:	0f b6 c0             	movzbl %al,%eax
  80179c:	29 c2                	sub    %eax,%edx
  80179e:	89 d0                	mov    %edx,%eax
}
  8017a0:	5d                   	pop    %ebp
  8017a1:	c3                   	ret    

008017a2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8017a2:	55                   	push   %ebp
  8017a3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8017a5:	eb 09                	jmp    8017b0 <strncmp+0xe>
		n--, p++, q++;
  8017a7:	ff 4d 10             	decl   0x10(%ebp)
  8017aa:	ff 45 08             	incl   0x8(%ebp)
  8017ad:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8017b0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017b4:	74 17                	je     8017cd <strncmp+0x2b>
  8017b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b9:	8a 00                	mov    (%eax),%al
  8017bb:	84 c0                	test   %al,%al
  8017bd:	74 0e                	je     8017cd <strncmp+0x2b>
  8017bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c2:	8a 10                	mov    (%eax),%dl
  8017c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c7:	8a 00                	mov    (%eax),%al
  8017c9:	38 c2                	cmp    %al,%dl
  8017cb:	74 da                	je     8017a7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8017cd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017d1:	75 07                	jne    8017da <strncmp+0x38>
		return 0;
  8017d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d8:	eb 14                	jmp    8017ee <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8017da:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dd:	8a 00                	mov    (%eax),%al
  8017df:	0f b6 d0             	movzbl %al,%edx
  8017e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e5:	8a 00                	mov    (%eax),%al
  8017e7:	0f b6 c0             	movzbl %al,%eax
  8017ea:	29 c2                	sub    %eax,%edx
  8017ec:	89 d0                	mov    %edx,%eax
}
  8017ee:	5d                   	pop    %ebp
  8017ef:	c3                   	ret    

008017f0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
  8017f3:	83 ec 04             	sub    $0x4,%esp
  8017f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017fc:	eb 12                	jmp    801810 <strchr+0x20>
		if (*s == c)
  8017fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801801:	8a 00                	mov    (%eax),%al
  801803:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801806:	75 05                	jne    80180d <strchr+0x1d>
			return (char *) s;
  801808:	8b 45 08             	mov    0x8(%ebp),%eax
  80180b:	eb 11                	jmp    80181e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80180d:	ff 45 08             	incl   0x8(%ebp)
  801810:	8b 45 08             	mov    0x8(%ebp),%eax
  801813:	8a 00                	mov    (%eax),%al
  801815:	84 c0                	test   %al,%al
  801817:	75 e5                	jne    8017fe <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801819:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80181e:	c9                   	leave  
  80181f:	c3                   	ret    

00801820 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801820:	55                   	push   %ebp
  801821:	89 e5                	mov    %esp,%ebp
  801823:	83 ec 04             	sub    $0x4,%esp
  801826:	8b 45 0c             	mov    0xc(%ebp),%eax
  801829:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80182c:	eb 0d                	jmp    80183b <strfind+0x1b>
		if (*s == c)
  80182e:	8b 45 08             	mov    0x8(%ebp),%eax
  801831:	8a 00                	mov    (%eax),%al
  801833:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801836:	74 0e                	je     801846 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801838:	ff 45 08             	incl   0x8(%ebp)
  80183b:	8b 45 08             	mov    0x8(%ebp),%eax
  80183e:	8a 00                	mov    (%eax),%al
  801840:	84 c0                	test   %al,%al
  801842:	75 ea                	jne    80182e <strfind+0xe>
  801844:	eb 01                	jmp    801847 <strfind+0x27>
		if (*s == c)
			break;
  801846:	90                   	nop
	return (char *) s;
  801847:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80184a:	c9                   	leave  
  80184b:	c3                   	ret    

0080184c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80184c:	55                   	push   %ebp
  80184d:	89 e5                	mov    %esp,%ebp
  80184f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801852:	8b 45 08             	mov    0x8(%ebp),%eax
  801855:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801858:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80185c:	76 63                	jbe    8018c1 <memset+0x75>
		uint64 data_block = c;
  80185e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801861:	99                   	cltd   
  801862:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801865:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801868:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80186b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80186e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801872:	c1 e0 08             	shl    $0x8,%eax
  801875:	09 45 f0             	or     %eax,-0x10(%ebp)
  801878:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80187b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80187e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801881:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801885:	c1 e0 10             	shl    $0x10,%eax
  801888:	09 45 f0             	or     %eax,-0x10(%ebp)
  80188b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80188e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801891:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801894:	89 c2                	mov    %eax,%edx
  801896:	b8 00 00 00 00       	mov    $0x0,%eax
  80189b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80189e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8018a1:	eb 18                	jmp    8018bb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8018a3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8018a6:	8d 41 08             	lea    0x8(%ecx),%eax
  8018a9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8018ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018b2:	89 01                	mov    %eax,(%ecx)
  8018b4:	89 51 04             	mov    %edx,0x4(%ecx)
  8018b7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8018bb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018bf:	77 e2                	ja     8018a3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8018c1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c5:	74 23                	je     8018ea <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8018c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018ca:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018cd:	eb 0e                	jmp    8018dd <memset+0x91>
			*p8++ = (uint8)c;
  8018cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018d2:	8d 50 01             	lea    0x1(%eax),%edx
  8018d5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018db:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8018dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8018e6:	85 c0                	test   %eax,%eax
  8018e8:	75 e5                	jne    8018cf <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8018ea:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018ed:	c9                   	leave  
  8018ee:	c3                   	ret    

008018ef <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018ef:	55                   	push   %ebp
  8018f0:	89 e5                	mov    %esp,%ebp
  8018f2:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fe:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801901:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801905:	76 24                	jbe    80192b <memcpy+0x3c>
		while(n >= 8){
  801907:	eb 1c                	jmp    801925 <memcpy+0x36>
			*d64 = *s64;
  801909:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80190c:	8b 50 04             	mov    0x4(%eax),%edx
  80190f:	8b 00                	mov    (%eax),%eax
  801911:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801914:	89 01                	mov    %eax,(%ecx)
  801916:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801919:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80191d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801921:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801925:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801929:	77 de                	ja     801909 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80192b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80192f:	74 31                	je     801962 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801931:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801934:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801937:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80193a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80193d:	eb 16                	jmp    801955 <memcpy+0x66>
			*d8++ = *s8++;
  80193f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801942:	8d 50 01             	lea    0x1(%eax),%edx
  801945:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801948:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80194b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80194e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801951:	8a 12                	mov    (%edx),%dl
  801953:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801955:	8b 45 10             	mov    0x10(%ebp),%eax
  801958:	8d 50 ff             	lea    -0x1(%eax),%edx
  80195b:	89 55 10             	mov    %edx,0x10(%ebp)
  80195e:	85 c0                	test   %eax,%eax
  801960:	75 dd                	jne    80193f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801962:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801965:	c9                   	leave  
  801966:	c3                   	ret    

00801967 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801967:	55                   	push   %ebp
  801968:	89 e5                	mov    %esp,%ebp
  80196a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80196d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801970:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801973:	8b 45 08             	mov    0x8(%ebp),%eax
  801976:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801979:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80197c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80197f:	73 50                	jae    8019d1 <memmove+0x6a>
  801981:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801984:	8b 45 10             	mov    0x10(%ebp),%eax
  801987:	01 d0                	add    %edx,%eax
  801989:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80198c:	76 43                	jbe    8019d1 <memmove+0x6a>
		s += n;
  80198e:	8b 45 10             	mov    0x10(%ebp),%eax
  801991:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801994:	8b 45 10             	mov    0x10(%ebp),%eax
  801997:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80199a:	eb 10                	jmp    8019ac <memmove+0x45>
			*--d = *--s;
  80199c:	ff 4d f8             	decl   -0x8(%ebp)
  80199f:	ff 4d fc             	decl   -0x4(%ebp)
  8019a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019a5:	8a 10                	mov    (%eax),%dl
  8019a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019aa:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8019ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8019af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8019b5:	85 c0                	test   %eax,%eax
  8019b7:	75 e3                	jne    80199c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8019b9:	eb 23                	jmp    8019de <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8019bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019be:	8d 50 01             	lea    0x1(%eax),%edx
  8019c1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019c4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8019ca:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8019cd:	8a 12                	mov    (%edx),%dl
  8019cf:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8019d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019d7:	89 55 10             	mov    %edx,0x10(%ebp)
  8019da:	85 c0                	test   %eax,%eax
  8019dc:	75 dd                	jne    8019bb <memmove+0x54>
			*d++ = *s++;

	return dst;
  8019de:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019e1:	c9                   	leave  
  8019e2:	c3                   	ret    

008019e3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8019e3:	55                   	push   %ebp
  8019e4:	89 e5                	mov    %esp,%ebp
  8019e6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8019e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ec:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f2:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019f5:	eb 2a                	jmp    801a21 <memcmp+0x3e>
		if (*s1 != *s2)
  8019f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019fa:	8a 10                	mov    (%eax),%dl
  8019fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019ff:	8a 00                	mov    (%eax),%al
  801a01:	38 c2                	cmp    %al,%dl
  801a03:	74 16                	je     801a1b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801a05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a08:	8a 00                	mov    (%eax),%al
  801a0a:	0f b6 d0             	movzbl %al,%edx
  801a0d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a10:	8a 00                	mov    (%eax),%al
  801a12:	0f b6 c0             	movzbl %al,%eax
  801a15:	29 c2                	sub    %eax,%edx
  801a17:	89 d0                	mov    %edx,%eax
  801a19:	eb 18                	jmp    801a33 <memcmp+0x50>
		s1++, s2++;
  801a1b:	ff 45 fc             	incl   -0x4(%ebp)
  801a1e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801a21:	8b 45 10             	mov    0x10(%ebp),%eax
  801a24:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a27:	89 55 10             	mov    %edx,0x10(%ebp)
  801a2a:	85 c0                	test   %eax,%eax
  801a2c:	75 c9                	jne    8019f7 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a2e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a33:	c9                   	leave  
  801a34:	c3                   	ret    

00801a35 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a35:	55                   	push   %ebp
  801a36:	89 e5                	mov    %esp,%ebp
  801a38:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a3b:	8b 55 08             	mov    0x8(%ebp),%edx
  801a3e:	8b 45 10             	mov    0x10(%ebp),%eax
  801a41:	01 d0                	add    %edx,%eax
  801a43:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a46:	eb 15                	jmp    801a5d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a48:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4b:	8a 00                	mov    (%eax),%al
  801a4d:	0f b6 d0             	movzbl %al,%edx
  801a50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a53:	0f b6 c0             	movzbl %al,%eax
  801a56:	39 c2                	cmp    %eax,%edx
  801a58:	74 0d                	je     801a67 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a5a:	ff 45 08             	incl   0x8(%ebp)
  801a5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a60:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a63:	72 e3                	jb     801a48 <memfind+0x13>
  801a65:	eb 01                	jmp    801a68 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a67:	90                   	nop
	return (void *) s;
  801a68:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a6b:	c9                   	leave  
  801a6c:	c3                   	ret    

00801a6d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a6d:	55                   	push   %ebp
  801a6e:	89 e5                	mov    %esp,%ebp
  801a70:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a73:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a7a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a81:	eb 03                	jmp    801a86 <strtol+0x19>
		s++;
  801a83:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a86:	8b 45 08             	mov    0x8(%ebp),%eax
  801a89:	8a 00                	mov    (%eax),%al
  801a8b:	3c 20                	cmp    $0x20,%al
  801a8d:	74 f4                	je     801a83 <strtol+0x16>
  801a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a92:	8a 00                	mov    (%eax),%al
  801a94:	3c 09                	cmp    $0x9,%al
  801a96:	74 eb                	je     801a83 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a98:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9b:	8a 00                	mov    (%eax),%al
  801a9d:	3c 2b                	cmp    $0x2b,%al
  801a9f:	75 05                	jne    801aa6 <strtol+0x39>
		s++;
  801aa1:	ff 45 08             	incl   0x8(%ebp)
  801aa4:	eb 13                	jmp    801ab9 <strtol+0x4c>
	else if (*s == '-')
  801aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa9:	8a 00                	mov    (%eax),%al
  801aab:	3c 2d                	cmp    $0x2d,%al
  801aad:	75 0a                	jne    801ab9 <strtol+0x4c>
		s++, neg = 1;
  801aaf:	ff 45 08             	incl   0x8(%ebp)
  801ab2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801ab9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801abd:	74 06                	je     801ac5 <strtol+0x58>
  801abf:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801ac3:	75 20                	jne    801ae5 <strtol+0x78>
  801ac5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac8:	8a 00                	mov    (%eax),%al
  801aca:	3c 30                	cmp    $0x30,%al
  801acc:	75 17                	jne    801ae5 <strtol+0x78>
  801ace:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad1:	40                   	inc    %eax
  801ad2:	8a 00                	mov    (%eax),%al
  801ad4:	3c 78                	cmp    $0x78,%al
  801ad6:	75 0d                	jne    801ae5 <strtol+0x78>
		s += 2, base = 16;
  801ad8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801adc:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801ae3:	eb 28                	jmp    801b0d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801ae5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ae9:	75 15                	jne    801b00 <strtol+0x93>
  801aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  801aee:	8a 00                	mov    (%eax),%al
  801af0:	3c 30                	cmp    $0x30,%al
  801af2:	75 0c                	jne    801b00 <strtol+0x93>
		s++, base = 8;
  801af4:	ff 45 08             	incl   0x8(%ebp)
  801af7:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801afe:	eb 0d                	jmp    801b0d <strtol+0xa0>
	else if (base == 0)
  801b00:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801b04:	75 07                	jne    801b0d <strtol+0xa0>
		base = 10;
  801b06:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b10:	8a 00                	mov    (%eax),%al
  801b12:	3c 2f                	cmp    $0x2f,%al
  801b14:	7e 19                	jle    801b2f <strtol+0xc2>
  801b16:	8b 45 08             	mov    0x8(%ebp),%eax
  801b19:	8a 00                	mov    (%eax),%al
  801b1b:	3c 39                	cmp    $0x39,%al
  801b1d:	7f 10                	jg     801b2f <strtol+0xc2>
			dig = *s - '0';
  801b1f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b22:	8a 00                	mov    (%eax),%al
  801b24:	0f be c0             	movsbl %al,%eax
  801b27:	83 e8 30             	sub    $0x30,%eax
  801b2a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b2d:	eb 42                	jmp    801b71 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b32:	8a 00                	mov    (%eax),%al
  801b34:	3c 60                	cmp    $0x60,%al
  801b36:	7e 19                	jle    801b51 <strtol+0xe4>
  801b38:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3b:	8a 00                	mov    (%eax),%al
  801b3d:	3c 7a                	cmp    $0x7a,%al
  801b3f:	7f 10                	jg     801b51 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b41:	8b 45 08             	mov    0x8(%ebp),%eax
  801b44:	8a 00                	mov    (%eax),%al
  801b46:	0f be c0             	movsbl %al,%eax
  801b49:	83 e8 57             	sub    $0x57,%eax
  801b4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b4f:	eb 20                	jmp    801b71 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b51:	8b 45 08             	mov    0x8(%ebp),%eax
  801b54:	8a 00                	mov    (%eax),%al
  801b56:	3c 40                	cmp    $0x40,%al
  801b58:	7e 39                	jle    801b93 <strtol+0x126>
  801b5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5d:	8a 00                	mov    (%eax),%al
  801b5f:	3c 5a                	cmp    $0x5a,%al
  801b61:	7f 30                	jg     801b93 <strtol+0x126>
			dig = *s - 'A' + 10;
  801b63:	8b 45 08             	mov    0x8(%ebp),%eax
  801b66:	8a 00                	mov    (%eax),%al
  801b68:	0f be c0             	movsbl %al,%eax
  801b6b:	83 e8 37             	sub    $0x37,%eax
  801b6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b74:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b77:	7d 19                	jge    801b92 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b79:	ff 45 08             	incl   0x8(%ebp)
  801b7c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b7f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b83:	89 c2                	mov    %eax,%edx
  801b85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b88:	01 d0                	add    %edx,%eax
  801b8a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b8d:	e9 7b ff ff ff       	jmp    801b0d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b92:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b93:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b97:	74 08                	je     801ba1 <strtol+0x134>
		*endptr = (char *) s;
  801b99:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b9c:	8b 55 08             	mov    0x8(%ebp),%edx
  801b9f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801ba1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801ba5:	74 07                	je     801bae <strtol+0x141>
  801ba7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801baa:	f7 d8                	neg    %eax
  801bac:	eb 03                	jmp    801bb1 <strtol+0x144>
  801bae:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bb1:	c9                   	leave  
  801bb2:	c3                   	ret    

00801bb3 <ltostr>:

void
ltostr(long value, char *str)
{
  801bb3:	55                   	push   %ebp
  801bb4:	89 e5                	mov    %esp,%ebp
  801bb6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801bb9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801bc0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801bc7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bcb:	79 13                	jns    801be0 <ltostr+0x2d>
	{
		neg = 1;
  801bcd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801bd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bd7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801bda:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801bdd:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801be0:	8b 45 08             	mov    0x8(%ebp),%eax
  801be3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801be8:	99                   	cltd   
  801be9:	f7 f9                	idiv   %ecx
  801beb:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801bee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bf1:	8d 50 01             	lea    0x1(%eax),%edx
  801bf4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801bf7:	89 c2                	mov    %eax,%edx
  801bf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bfc:	01 d0                	add    %edx,%eax
  801bfe:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c01:	83 c2 30             	add    $0x30,%edx
  801c04:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801c06:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801c09:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801c0e:	f7 e9                	imul   %ecx
  801c10:	c1 fa 02             	sar    $0x2,%edx
  801c13:	89 c8                	mov    %ecx,%eax
  801c15:	c1 f8 1f             	sar    $0x1f,%eax
  801c18:	29 c2                	sub    %eax,%edx
  801c1a:	89 d0                	mov    %edx,%eax
  801c1c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801c1f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c23:	75 bb                	jne    801be0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c25:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c2f:	48                   	dec    %eax
  801c30:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c33:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c37:	74 3d                	je     801c76 <ltostr+0xc3>
		start = 1 ;
  801c39:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c40:	eb 34                	jmp    801c76 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c42:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c45:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c48:	01 d0                	add    %edx,%eax
  801c4a:	8a 00                	mov    (%eax),%al
  801c4c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c4f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c55:	01 c2                	add    %eax,%edx
  801c57:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c5d:	01 c8                	add    %ecx,%eax
  801c5f:	8a 00                	mov    (%eax),%al
  801c61:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c63:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c66:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c69:	01 c2                	add    %eax,%edx
  801c6b:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c6e:	88 02                	mov    %al,(%edx)
		start++ ;
  801c70:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c73:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c76:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c79:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c7c:	7c c4                	jl     801c42 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c7e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c81:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c84:	01 d0                	add    %edx,%eax
  801c86:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c89:	90                   	nop
  801c8a:	c9                   	leave  
  801c8b:	c3                   	ret    

00801c8c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c8c:	55                   	push   %ebp
  801c8d:	89 e5                	mov    %esp,%ebp
  801c8f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c92:	ff 75 08             	pushl  0x8(%ebp)
  801c95:	e8 c4 f9 ff ff       	call   80165e <strlen>
  801c9a:	83 c4 04             	add    $0x4,%esp
  801c9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801ca0:	ff 75 0c             	pushl  0xc(%ebp)
  801ca3:	e8 b6 f9 ff ff       	call   80165e <strlen>
  801ca8:	83 c4 04             	add    $0x4,%esp
  801cab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801cae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801cb5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801cbc:	eb 17                	jmp    801cd5 <strcconcat+0x49>
		final[s] = str1[s] ;
  801cbe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cc1:	8b 45 10             	mov    0x10(%ebp),%eax
  801cc4:	01 c2                	add    %eax,%edx
  801cc6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccc:	01 c8                	add    %ecx,%eax
  801cce:	8a 00                	mov    (%eax),%al
  801cd0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801cd2:	ff 45 fc             	incl   -0x4(%ebp)
  801cd5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cd8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cdb:	7c e1                	jl     801cbe <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801cdd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ce4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801ceb:	eb 1f                	jmp    801d0c <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ced:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cf0:	8d 50 01             	lea    0x1(%eax),%edx
  801cf3:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801cf6:	89 c2                	mov    %eax,%edx
  801cf8:	8b 45 10             	mov    0x10(%ebp),%eax
  801cfb:	01 c2                	add    %eax,%edx
  801cfd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801d00:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d03:	01 c8                	add    %ecx,%eax
  801d05:	8a 00                	mov    (%eax),%al
  801d07:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801d09:	ff 45 f8             	incl   -0x8(%ebp)
  801d0c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d0f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801d12:	7c d9                	jl     801ced <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801d14:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d17:	8b 45 10             	mov    0x10(%ebp),%eax
  801d1a:	01 d0                	add    %edx,%eax
  801d1c:	c6 00 00             	movb   $0x0,(%eax)
}
  801d1f:	90                   	nop
  801d20:	c9                   	leave  
  801d21:	c3                   	ret    

00801d22 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801d22:	55                   	push   %ebp
  801d23:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d25:	8b 45 14             	mov    0x14(%ebp),%eax
  801d28:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d2e:	8b 45 14             	mov    0x14(%ebp),%eax
  801d31:	8b 00                	mov    (%eax),%eax
  801d33:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d3a:	8b 45 10             	mov    0x10(%ebp),%eax
  801d3d:	01 d0                	add    %edx,%eax
  801d3f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d45:	eb 0c                	jmp    801d53 <strsplit+0x31>
			*string++ = 0;
  801d47:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4a:	8d 50 01             	lea    0x1(%eax),%edx
  801d4d:	89 55 08             	mov    %edx,0x8(%ebp)
  801d50:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d53:	8b 45 08             	mov    0x8(%ebp),%eax
  801d56:	8a 00                	mov    (%eax),%al
  801d58:	84 c0                	test   %al,%al
  801d5a:	74 18                	je     801d74 <strsplit+0x52>
  801d5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5f:	8a 00                	mov    (%eax),%al
  801d61:	0f be c0             	movsbl %al,%eax
  801d64:	50                   	push   %eax
  801d65:	ff 75 0c             	pushl  0xc(%ebp)
  801d68:	e8 83 fa ff ff       	call   8017f0 <strchr>
  801d6d:	83 c4 08             	add    $0x8,%esp
  801d70:	85 c0                	test   %eax,%eax
  801d72:	75 d3                	jne    801d47 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d74:	8b 45 08             	mov    0x8(%ebp),%eax
  801d77:	8a 00                	mov    (%eax),%al
  801d79:	84 c0                	test   %al,%al
  801d7b:	74 5a                	je     801dd7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d7d:	8b 45 14             	mov    0x14(%ebp),%eax
  801d80:	8b 00                	mov    (%eax),%eax
  801d82:	83 f8 0f             	cmp    $0xf,%eax
  801d85:	75 07                	jne    801d8e <strsplit+0x6c>
		{
			return 0;
  801d87:	b8 00 00 00 00       	mov    $0x0,%eax
  801d8c:	eb 66                	jmp    801df4 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d8e:	8b 45 14             	mov    0x14(%ebp),%eax
  801d91:	8b 00                	mov    (%eax),%eax
  801d93:	8d 48 01             	lea    0x1(%eax),%ecx
  801d96:	8b 55 14             	mov    0x14(%ebp),%edx
  801d99:	89 0a                	mov    %ecx,(%edx)
  801d9b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801da2:	8b 45 10             	mov    0x10(%ebp),%eax
  801da5:	01 c2                	add    %eax,%edx
  801da7:	8b 45 08             	mov    0x8(%ebp),%eax
  801daa:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801dac:	eb 03                	jmp    801db1 <strsplit+0x8f>
			string++;
  801dae:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801db1:	8b 45 08             	mov    0x8(%ebp),%eax
  801db4:	8a 00                	mov    (%eax),%al
  801db6:	84 c0                	test   %al,%al
  801db8:	74 8b                	je     801d45 <strsplit+0x23>
  801dba:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbd:	8a 00                	mov    (%eax),%al
  801dbf:	0f be c0             	movsbl %al,%eax
  801dc2:	50                   	push   %eax
  801dc3:	ff 75 0c             	pushl  0xc(%ebp)
  801dc6:	e8 25 fa ff ff       	call   8017f0 <strchr>
  801dcb:	83 c4 08             	add    $0x8,%esp
  801dce:	85 c0                	test   %eax,%eax
  801dd0:	74 dc                	je     801dae <strsplit+0x8c>
			string++;
	}
  801dd2:	e9 6e ff ff ff       	jmp    801d45 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801dd7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801dd8:	8b 45 14             	mov    0x14(%ebp),%eax
  801ddb:	8b 00                	mov    (%eax),%eax
  801ddd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801de4:	8b 45 10             	mov    0x10(%ebp),%eax
  801de7:	01 d0                	add    %edx,%eax
  801de9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801def:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801df4:	c9                   	leave  
  801df5:	c3                   	ret    

00801df6 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801df6:	55                   	push   %ebp
  801df7:	89 e5                	mov    %esp,%ebp
  801df9:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801dfc:	8b 45 08             	mov    0x8(%ebp),%eax
  801dff:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801e02:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801e09:	eb 4a                	jmp    801e55 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801e0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e11:	01 c2                	add    %eax,%edx
  801e13:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e19:	01 c8                	add    %ecx,%eax
  801e1b:	8a 00                	mov    (%eax),%al
  801e1d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801e1f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e22:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e25:	01 d0                	add    %edx,%eax
  801e27:	8a 00                	mov    (%eax),%al
  801e29:	3c 40                	cmp    $0x40,%al
  801e2b:	7e 25                	jle    801e52 <str2lower+0x5c>
  801e2d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e30:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e33:	01 d0                	add    %edx,%eax
  801e35:	8a 00                	mov    (%eax),%al
  801e37:	3c 5a                	cmp    $0x5a,%al
  801e39:	7f 17                	jg     801e52 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e3b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e41:	01 d0                	add    %edx,%eax
  801e43:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e46:	8b 55 08             	mov    0x8(%ebp),%edx
  801e49:	01 ca                	add    %ecx,%edx
  801e4b:	8a 12                	mov    (%edx),%dl
  801e4d:	83 c2 20             	add    $0x20,%edx
  801e50:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e52:	ff 45 fc             	incl   -0x4(%ebp)
  801e55:	ff 75 0c             	pushl  0xc(%ebp)
  801e58:	e8 01 f8 ff ff       	call   80165e <strlen>
  801e5d:	83 c4 04             	add    $0x4,%esp
  801e60:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e63:	7f a6                	jg     801e0b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e65:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e68:	c9                   	leave  
  801e69:	c3                   	ret    

00801e6a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e6a:	55                   	push   %ebp
  801e6b:	89 e5                	mov    %esp,%ebp
  801e6d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e70:	a1 08 40 80 00       	mov    0x804008,%eax
  801e75:	85 c0                	test   %eax,%eax
  801e77:	74 2d                	je     801ea6 <uheap_init+0x3c>
	{
		buddy_init();
  801e79:	e8 e8 0c 00 00       	call   802b66 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e7e:	e8 92 0b 00 00       	call   802a15 <sys_get_uheap_strategy>
  801e83:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801e88:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801e8f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e92:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801e99:	00 00 80 
		__firstTimeFlag = 0;
  801e9c:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801ea3:	00 00 00 
	}
}
  801ea6:	90                   	nop
  801ea7:	c9                   	leave  
  801ea8:	c3                   	ret    

00801ea9 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801ea9:	55                   	push   %ebp
  801eaa:	89 e5                	mov    %esp,%ebp
  801eac:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801eaf:	83 ec 0c             	sub    $0xc,%esp
  801eb2:	68 00 10 00 00       	push   $0x1000
  801eb7:	e8 52 01 00 00       	call   80200e <malloc>
  801ebc:	83 c4 10             	add    $0x10,%esp
  801ebf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801ec2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ec6:	75 0a                	jne    801ed2 <create_buddy_space+0x29>
			return NULL;
  801ec8:	b8 00 00 00 00       	mov    $0x0,%eax
  801ecd:	e9 9f 00 00 00       	jmp    801f71 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801ed2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ed5:	a1 20 41 80 00       	mov    0x804120,%eax
  801eda:	29 c2                	sub    %eax,%edx
  801edc:	89 d0                	mov    %edx,%eax
  801ede:	c1 e8 0c             	shr    $0xc,%eax
  801ee1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801ee4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee7:	01 c0                	add    %eax,%eax
  801ee9:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801ef0:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801ef4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef7:	05 00 08 00 00       	add    $0x800,%eax
  801efc:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801eff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f02:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801f05:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f08:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801f0c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f10:	75 14                	jne    801f26 <create_buddy_space+0x7d>
  801f12:	83 ec 04             	sub    $0x4,%esp
  801f15:	68 68 3d 80 00       	push   $0x803d68
  801f1a:	6a 2f                	push   $0x2f
  801f1c:	68 8b 3d 80 00       	push   $0x803d8b
  801f21:	e8 91 ed ff ff       	call   800cb7 <_panic>
  801f26:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801f2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f2f:	89 50 02             	mov    %edx,0x2(%eax)
  801f32:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f35:	8b 40 02             	mov    0x2(%eax),%eax
  801f38:	85 c0                	test   %eax,%eax
  801f3a:	74 0d                	je     801f49 <create_buddy_space+0xa0>
  801f3c:	a1 10 41 80 00       	mov    0x804110,%eax
  801f41:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801f44:	89 50 06             	mov    %edx,0x6(%eax)
  801f47:	eb 08                	jmp    801f51 <create_buddy_space+0xa8>
  801f49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f4c:	a3 14 41 80 00       	mov    %eax,0x804114
  801f51:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f54:	a3 10 41 80 00       	mov    %eax,0x804110
  801f59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f5c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801f63:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801f68:	40                   	inc    %eax
  801f69:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801f6e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f71:	c9                   	leave  
  801f72:	c3                   	ret    

00801f73 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801f73:	55                   	push   %ebp
  801f74:	89 e5                	mov    %esp,%ebp
  801f76:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801f79:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801f7f:	a1 20 41 80 00       	mov    0x804120,%eax
  801f84:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801f87:	72 16                	jb     801f9f <delete_buddy_space+0x2c>
  801f89:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801f8e:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801f91:	73 0c                	jae    801f9f <delete_buddy_space+0x2c>
  801f93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f96:	25 ff 0f 00 00       	and    $0xfff,%eax
  801f9b:	85 c0                	test   %eax,%eax
  801f9d:	74 14                	je     801fb3 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801f9f:	ff 75 f4             	pushl  -0xc(%ebp)
  801fa2:	68 98 3d 80 00       	push   $0x803d98
  801fa7:	6a 3e                	push   $0x3e
  801fa9:	68 8b 3d 80 00       	push   $0x803d8b
  801fae:	e8 04 ed ff ff       	call   800cb7 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801fb3:	a1 20 41 80 00       	mov    0x804120,%eax
  801fb8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fbb:	29 c2                	sub    %eax,%edx
  801fbd:	89 d0                	mov    %edx,%eax
  801fbf:	c1 e8 0c             	shr    $0xc,%eax
  801fc2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801fc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc8:	01 c0                	add    %eax,%eax
  801fca:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fd1:	c1 e8 1c             	shr    $0x1c,%eax
  801fd4:	83 f8 02             	cmp    $0x2,%eax
  801fd7:	74 14                	je     801fed <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801fd9:	ff 75 f4             	pushl  -0xc(%ebp)
  801fdc:	68 c4 3d 80 00       	push   $0x803dc4
  801fe1:	6a 41                	push   $0x41
  801fe3:	68 8b 3d 80 00       	push   $0x803d8b
  801fe8:	e8 ca ec ff ff       	call   800cb7 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801fed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ff0:	01 c0                	add    %eax,%eax
  801ff2:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801ff9:	01 00 00 10 
		free(va);
  801ffd:	83 ec 0c             	sub    $0xc,%esp
  802000:	ff 75 08             	pushl  0x8(%ebp)
  802003:	e8 8e 02 00 00       	call   802296 <free>
  802008:	83 c4 10             	add    $0x10,%esp
}
  80200b:	90                   	nop
  80200c:	c9                   	leave  
  80200d:	c3                   	ret    

0080200e <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80200e:	55                   	push   %ebp
  80200f:	89 e5                	mov    %esp,%ebp
  802011:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802014:	e8 51 fe ff ff       	call   801e6a <uheap_init>
	if (size == 0) return NULL ;
  802019:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80201d:	75 0a                	jne    802029 <malloc+0x1b>
  80201f:	b8 00 00 00 00       	mov    $0x0,%eax
  802024:	e9 6b 02 00 00       	jmp    802294 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  802029:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802030:	77 13                	ja     802045 <malloc+0x37>
			return alloc_block(size);
  802032:	83 ec 0c             	sub    $0xc,%esp
  802035:	ff 75 08             	pushl  0x8(%ebp)
  802038:	e8 e4 0b 00 00       	call   802c21 <alloc_block>
  80203d:	83 c4 10             	add    $0x10,%esp
  802040:	e9 4f 02 00 00       	jmp    802294 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  802045:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80204c:	76 0a                	jbe    802058 <malloc+0x4a>
			return NULL;
  80204e:	b8 00 00 00 00       	mov    $0x0,%eax
  802053:	e9 3c 02 00 00       	jmp    802294 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802058:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80205f:	8b 55 08             	mov    0x8(%ebp),%edx
  802062:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802065:	01 d0                	add    %edx,%eax
  802067:	48                   	dec    %eax
  802068:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80206b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80206e:	ba 00 00 00 00       	mov    $0x0,%edx
  802073:	f7 75 d4             	divl   -0x2c(%ebp)
  802076:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802079:	29 d0                	sub    %edx,%eax
  80207b:	c1 e8 0c             	shr    $0xc,%eax
  80207e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  802081:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  802088:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80208b:	01 c0                	add    %eax,%eax
  80208d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  802090:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802093:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80209a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80209d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  8020a4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8020ab:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8020b2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8020b9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8020c0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  8020c7:	eb 64                	jmp    80212d <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8020c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020cc:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8020d1:	01 c0                	add    %eax,%eax
  8020d3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020da:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8020df:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  8020e2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8020e5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8020e8:	75 0e                	jne    8020f8 <malloc+0xea>
			{
				exLink = cur;
  8020ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020ed:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  8020f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f3:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  8020f6:	eb 3b                	jmp    802133 <malloc+0x125>
			}
			if (len > wLen)
  8020f8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8020fb:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020fe:	76 12                	jbe    802112 <malloc+0x104>
			{
				wLen = len;
  802100:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802103:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  802106:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802109:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  80210c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80210f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  802112:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802115:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  802118:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80211b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802120:	01 c0                	add    %eax,%eax
  802122:	40                   	inc    %eax
  802123:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80212a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  80212d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802131:	75 96                	jne    8020c9 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  802133:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802137:	74 4f                	je     802188 <malloc+0x17a>
		{
			idx = exLink - 1;
  802139:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80213c:	48                   	dec    %eax
  80213d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  802140:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802144:	75 1c                	jne    802162 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  802146:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802149:	01 c0                	add    %eax,%eax
  80214b:	40                   	inc    %eax
  80214c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  802153:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802156:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80215d:	e9 e2 00 00 00       	jmp    802244 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  802162:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802165:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80216a:	01 c0                	add    %eax,%eax
  80216c:	8d 50 01             	lea    0x1(%eax),%edx
  80216f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802172:	01 c0                	add    %eax,%eax
  802174:	40                   	inc    %eax
  802175:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80217c:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  802183:	e9 bc 00 00 00       	jmp    802244 <malloc+0x236>
		}
		else if (wLen > need)
  802188:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80218b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80218e:	76 77                	jbe    802207 <malloc+0x1f9>
		{
			idx = wLink - 1;
  802190:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802193:	48                   	dec    %eax
  802194:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  802197:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80219a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80219d:	01 d0                	add    %edx,%eax
  80219f:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  8021a2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021a5:	01 c0                	add    %eax,%eax
  8021a7:	89 c2                	mov    %eax,%edx
  8021a9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021ac:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8021af:	0d 00 00 00 30       	or     $0x30000000,%eax
  8021b4:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8021bb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021be:	01 c0                	add    %eax,%eax
  8021c0:	8d 50 01             	lea    0x1(%eax),%edx
  8021c3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021c6:	01 c0                	add    %eax,%eax
  8021c8:	40                   	inc    %eax
  8021c9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021d0:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  8021d7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8021db:	75 12                	jne    8021ef <malloc+0x1e1>
				__uhm[head] = r + 1;
  8021dd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021e0:	8d 50 01             	lea    0x1(%eax),%edx
  8021e3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021e6:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8021ed:	eb 55                	jmp    802244 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  8021ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021f2:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021f7:	01 c0                	add    %eax,%eax
  8021f9:	40                   	inc    %eax
  8021fa:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8021fd:	42                   	inc    %edx
  8021fe:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  802205:	eb 3d                	jmp    802244 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  802207:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  80220d:	a1 20 41 80 00       	mov    0x804120,%eax
  802212:	29 c2                	sub    %eax,%edx
  802214:	89 d0                	mov    %edx,%eax
  802216:	c1 e8 0c             	shr    $0xc,%eax
  802219:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  80221c:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80221f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802222:	01 d0                	add    %edx,%eax
  802224:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802227:	76 07                	jbe    802230 <malloc+0x222>
				return NULL;
  802229:	b8 00 00 00 00       	mov    $0x0,%eax
  80222e:	eb 64                	jmp    802294 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  802230:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802233:	c1 e0 0c             	shl    $0xc,%eax
  802236:	89 c2                	mov    %eax,%edx
  802238:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80223d:	01 d0                	add    %edx,%eax
  80223f:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  802244:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802247:	01 c0                	add    %eax,%eax
  802249:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80224c:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  802252:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  802259:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80225c:	01 c0                	add    %eax,%eax
  80225e:	40                   	inc    %eax
  80225f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802266:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  80226a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80226d:	c1 e0 0c             	shl    $0xc,%eax
  802270:	89 c2                	mov    %eax,%edx
  802272:	a1 20 41 80 00       	mov    0x804120,%eax
  802277:	01 d0                	add    %edx,%eax
  802279:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  80227c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80227f:	c1 e0 0c             	shl    $0xc,%eax
  802282:	83 ec 08             	sub    $0x8,%esp
  802285:	50                   	push   %eax
  802286:	ff 75 b8             	pushl  -0x48(%ebp)
  802289:	e8 bc 08 00 00       	call   802b4a <sys_allocate_user_mem>
  80228e:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  802291:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802294:	c9                   	leave  
  802295:	c3                   	ret    

00802296 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802296:	55                   	push   %ebp
  802297:	89 e5                	mov    %esp,%ebp
  802299:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  80229c:	8b 45 08             	mov    0x8(%ebp),%eax
  80229f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  8022a2:	a1 20 41 80 00       	mov    0x804120,%eax
  8022a7:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8022aa:	72 0a                	jb     8022b6 <free+0x20>
  8022ac:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8022b1:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8022b4:	72 17                	jb     8022cd <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8022b6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8022b9:	68 f8 3d 80 00       	push   $0x803df8
  8022be:	68 a8 00 00 00       	push   $0xa8
  8022c3:	68 8b 3d 80 00       	push   $0x803d8b
  8022c8:	e8 ea e9 ff ff       	call   800cb7 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8022cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022d0:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8022d3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8022d6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8022db:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8022de:	a1 20 41 80 00       	mov    0x804120,%eax
  8022e3:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8022e6:	29 c2                	sub    %eax,%edx
  8022e8:	89 d0                	mov    %edx,%eax
  8022ea:	c1 e8 0c             	shr    $0xc,%eax
  8022ed:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  8022f0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8022f3:	01 c0                	add    %eax,%eax
  8022f5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8022fc:	c1 e8 1c             	shr    $0x1c,%eax
  8022ff:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  802302:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  802306:	75 1b                	jne    802323 <free+0x8d>
  802308:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80230b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80230e:	74 13                	je     802323 <free+0x8d>
		{
			free_block(virtual_address);
  802310:	83 ec 0c             	sub    $0xc,%esp
  802313:	ff 75 08             	pushl  0x8(%ebp)
  802316:	e8 d5 0b 00 00       	call   802ef0 <free_block>
  80231b:	83 c4 10             	add    $0x10,%esp
			return;
  80231e:	e9 58 02 00 00       	jmp    80257b <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  802323:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  802327:	75 08                	jne    802331 <free+0x9b>
  802329:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80232c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80232f:	74 17                	je     802348 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  802331:	ff 75 d4             	pushl  -0x2c(%ebp)
  802334:	68 f8 3d 80 00       	push   $0x803df8
  802339:	68 b4 00 00 00       	push   $0xb4
  80233e:	68 8b 3d 80 00       	push   $0x803d8b
  802343:	e8 6f e9 ff ff       	call   800cb7 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  802348:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80234b:	01 c0                	add    %eax,%eax
  80234d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802354:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802359:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  80235c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80235f:	c1 e0 0c             	shl    $0xc,%eax
  802362:	83 ec 08             	sub    $0x8,%esp
  802365:	50                   	push   %eax
  802366:	ff 75 d4             	pushl  -0x2c(%ebp)
  802369:	e8 c0 07 00 00       	call   802b2e <sys_free_user_mem>
  80236e:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  802371:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  802378:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80237b:	01 c0                	add    %eax,%eax
  80237d:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  802380:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  802386:	a1 20 41 80 00       	mov    0x804120,%eax
  80238b:	29 c2                	sub    %eax,%edx
  80238d:	89 d0                	mov    %edx,%eax
  80238f:	c1 e8 0c             	shr    $0xc,%eax
  802392:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  802395:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80239c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8023a3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023a6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8023ad:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8023b0:	eb 21                	jmp    8023d3 <free+0x13d>
		{
			pp = prv;
  8023b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8023b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8023be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023c1:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8023c6:	01 c0                	add    %eax,%eax
  8023c8:	40                   	inc    %eax
  8023c9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8023d0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8023d3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023d7:	74 09                	je     8023e2 <free+0x14c>
  8023d9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023dc:	48                   	dec    %eax
  8023dd:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8023e0:	72 d0                	jb     8023b2 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8023e2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023e5:	01 c0                	add    %eax,%eax
  8023e7:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8023ee:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  8023f2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023f5:	01 c0                	add    %eax,%eax
  8023f7:	40                   	inc    %eax
  8023f8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8023ff:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  802403:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802406:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802409:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80240c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80240f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802412:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802415:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802418:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  80241b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80241f:	74 6b                	je     80248c <free+0x1f6>
  802421:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802424:	8d 48 ff             	lea    -0x1(%eax),%ecx
  802427:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80242a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80242d:	01 d0                	add    %edx,%eax
  80242f:	39 c1                	cmp    %eax,%ecx
  802431:	75 59                	jne    80248c <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  802433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802436:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80243b:	01 c0                	add    %eax,%eax
  80243d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802444:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802449:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  80244c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80244f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802454:	01 c0                	add    %eax,%eax
  802456:	40                   	inc    %eax
  802457:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80245e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  802461:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802464:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802469:	01 c0                	add    %eax,%eax
  80246b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802472:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  802476:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802479:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80247e:	01 c0                	add    %eax,%eax
  802480:	40                   	inc    %eax
  802481:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802488:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  80248c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802490:	74 44                	je     8024d6 <free+0x240>
  802492:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802495:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80249a:	01 c0                	add    %eax,%eax
  80249c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8024a3:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8024a8:	89 c2                	mov    %eax,%edx
  8024aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ad:	01 d0                	add    %edx,%eax
  8024af:	48                   	dec    %eax
  8024b0:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8024b3:	75 21                	jne    8024d6 <free+0x240>
		{
			start = prv - 1;
  8024b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b8:	48                   	dec    %eax
  8024b9:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8024bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024bf:	01 c0                	add    %eax,%eax
  8024c1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8024c8:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8024cd:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  8024d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024d3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8024d6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8024d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024dc:	01 d0                	add    %edx,%eax
  8024de:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  8024e1:	75 3e                	jne    802521 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  8024e3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024e6:	01 c0                	add    %eax,%eax
  8024e8:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8024ef:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  8024f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024f6:	01 c0                	add    %eax,%eax
  8024f8:	40                   	inc    %eax
  8024f9:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802500:	00 00 00 00 
			link = 0;
  802504:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  80250b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80250e:	c1 e0 0c             	shl    $0xc,%eax
  802511:	89 c2                	mov    %eax,%edx
  802513:	a1 20 41 80 00       	mov    0x804120,%eax
  802518:	01 d0                	add    %edx,%eax
  80251a:	a3 4c 40 80 00       	mov    %eax,0x80404c
  80251f:	eb 2e                	jmp    80254f <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  802521:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802524:	01 c0                	add    %eax,%eax
  802526:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802529:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  80252f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  802536:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802539:	01 c0                	add    %eax,%eax
  80253b:	8d 50 01             	lea    0x1(%eax),%edx
  80253e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802541:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  802548:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80254b:	40                   	inc    %eax
  80254c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  80254f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802553:	75 0f                	jne    802564 <free+0x2ce>
			__uhm[head] = link;
  802555:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802558:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80255b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  802562:	eb 17                	jmp    80257b <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  802564:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802567:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80256c:	01 c0                	add    %eax,%eax
  80256e:	8d 50 01             	lea    0x1(%eax),%edx
  802571:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802574:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  80257b:	c9                   	leave  
  80257c:	c3                   	ret    

0080257d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80257d:	55                   	push   %ebp
  80257e:	89 e5                	mov    %esp,%ebp
  802580:	83 ec 18             	sub    $0x18,%esp
  802583:	8b 45 10             	mov    0x10(%ebp),%eax
  802586:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802589:	e8 dc f8 ff ff       	call   801e6a <uheap_init>
	if (size == 0) return NULL ;
  80258e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802592:	75 07                	jne    80259b <smalloc+0x1e>
  802594:	b8 00 00 00 00       	mov    $0x0,%eax
  802599:	eb 17                	jmp    8025b2 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  80259b:	83 ec 04             	sub    $0x4,%esp
  80259e:	68 1c 3e 80 00       	push   $0x803e1c
  8025a3:	68 fa 00 00 00       	push   $0xfa
  8025a8:	68 8b 3d 80 00       	push   $0x803d8b
  8025ad:	e8 05 e7 ff ff       	call   800cb7 <_panic>
}
  8025b2:	c9                   	leave  
  8025b3:	c3                   	ret    

008025b4 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8025b4:	55                   	push   %ebp
  8025b5:	89 e5                	mov    %esp,%ebp
  8025b7:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8025ba:	e8 ab f8 ff ff       	call   801e6a <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8025bf:	83 ec 04             	sub    $0x4,%esp
  8025c2:	68 44 3e 80 00       	push   $0x803e44
  8025c7:	68 0a 01 00 00       	push   $0x10a
  8025cc:	68 8b 3d 80 00       	push   $0x803d8b
  8025d1:	e8 e1 e6 ff ff       	call   800cb7 <_panic>

008025d6 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8025d6:	55                   	push   %ebp
  8025d7:	89 e5                	mov    %esp,%ebp
  8025d9:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8025dc:	83 ec 04             	sub    $0x4,%esp
  8025df:	68 68 3e 80 00       	push   $0x803e68
  8025e4:	68 19 01 00 00       	push   $0x119
  8025e9:	68 8b 3d 80 00       	push   $0x803d8b
  8025ee:	e8 c4 e6 ff ff       	call   800cb7 <_panic>

008025f3 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8025f3:	55                   	push   %ebp
  8025f4:	89 e5                	mov    %esp,%ebp
  8025f6:	57                   	push   %edi
  8025f7:	56                   	push   %esi
  8025f8:	53                   	push   %ebx
  8025f9:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8025fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802602:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802605:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802608:	8b 7d 18             	mov    0x18(%ebp),%edi
  80260b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80260e:	cd 30                	int    $0x30
  802610:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802613:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802616:	83 c4 10             	add    $0x10,%esp
  802619:	5b                   	pop    %ebx
  80261a:	5e                   	pop    %esi
  80261b:	5f                   	pop    %edi
  80261c:	5d                   	pop    %ebp
  80261d:	c3                   	ret    

0080261e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80261e:	55                   	push   %ebp
  80261f:	89 e5                	mov    %esp,%ebp
  802621:	83 ec 04             	sub    $0x4,%esp
  802624:	8b 45 10             	mov    0x10(%ebp),%eax
  802627:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80262a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80262d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802631:	8b 45 08             	mov    0x8(%ebp),%eax
  802634:	6a 00                	push   $0x0
  802636:	51                   	push   %ecx
  802637:	52                   	push   %edx
  802638:	ff 75 0c             	pushl  0xc(%ebp)
  80263b:	50                   	push   %eax
  80263c:	6a 00                	push   $0x0
  80263e:	e8 b0 ff ff ff       	call   8025f3 <syscall>
  802643:	83 c4 18             	add    $0x18,%esp
}
  802646:	90                   	nop
  802647:	c9                   	leave  
  802648:	c3                   	ret    

00802649 <sys_cgetc>:

int
sys_cgetc(void)
{
  802649:	55                   	push   %ebp
  80264a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 00                	push   $0x0
  802654:	6a 00                	push   $0x0
  802656:	6a 02                	push   $0x2
  802658:	e8 96 ff ff ff       	call   8025f3 <syscall>
  80265d:	83 c4 18             	add    $0x18,%esp
}
  802660:	c9                   	leave  
  802661:	c3                   	ret    

00802662 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802662:	55                   	push   %ebp
  802663:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802665:	6a 00                	push   $0x0
  802667:	6a 00                	push   $0x0
  802669:	6a 00                	push   $0x0
  80266b:	6a 00                	push   $0x0
  80266d:	6a 00                	push   $0x0
  80266f:	6a 03                	push   $0x3
  802671:	e8 7d ff ff ff       	call   8025f3 <syscall>
  802676:	83 c4 18             	add    $0x18,%esp
}
  802679:	90                   	nop
  80267a:	c9                   	leave  
  80267b:	c3                   	ret    

0080267c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80267c:	55                   	push   %ebp
  80267d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80267f:	6a 00                	push   $0x0
  802681:	6a 00                	push   $0x0
  802683:	6a 00                	push   $0x0
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	6a 04                	push   $0x4
  80268b:	e8 63 ff ff ff       	call   8025f3 <syscall>
  802690:	83 c4 18             	add    $0x18,%esp
}
  802693:	90                   	nop
  802694:	c9                   	leave  
  802695:	c3                   	ret    

00802696 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802696:	55                   	push   %ebp
  802697:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802699:	8b 55 0c             	mov    0xc(%ebp),%edx
  80269c:	8b 45 08             	mov    0x8(%ebp),%eax
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	52                   	push   %edx
  8026a6:	50                   	push   %eax
  8026a7:	6a 08                	push   $0x8
  8026a9:	e8 45 ff ff ff       	call   8025f3 <syscall>
  8026ae:	83 c4 18             	add    $0x18,%esp
}
  8026b1:	c9                   	leave  
  8026b2:	c3                   	ret    

008026b3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8026b3:	55                   	push   %ebp
  8026b4:	89 e5                	mov    %esp,%ebp
  8026b6:	56                   	push   %esi
  8026b7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8026b8:	8b 75 18             	mov    0x18(%ebp),%esi
  8026bb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026be:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c7:	56                   	push   %esi
  8026c8:	53                   	push   %ebx
  8026c9:	51                   	push   %ecx
  8026ca:	52                   	push   %edx
  8026cb:	50                   	push   %eax
  8026cc:	6a 09                	push   $0x9
  8026ce:	e8 20 ff ff ff       	call   8025f3 <syscall>
  8026d3:	83 c4 18             	add    $0x18,%esp
}
  8026d6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8026d9:	5b                   	pop    %ebx
  8026da:	5e                   	pop    %esi
  8026db:	5d                   	pop    %ebp
  8026dc:	c3                   	ret    

008026dd <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8026dd:	55                   	push   %ebp
  8026de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8026e0:	6a 00                	push   $0x0
  8026e2:	6a 00                	push   $0x0
  8026e4:	6a 00                	push   $0x0
  8026e6:	6a 00                	push   $0x0
  8026e8:	ff 75 08             	pushl  0x8(%ebp)
  8026eb:	6a 0a                	push   $0xa
  8026ed:	e8 01 ff ff ff       	call   8025f3 <syscall>
  8026f2:	83 c4 18             	add    $0x18,%esp
}
  8026f5:	c9                   	leave  
  8026f6:	c3                   	ret    

008026f7 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8026f7:	55                   	push   %ebp
  8026f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8026fa:	6a 00                	push   $0x0
  8026fc:	6a 00                	push   $0x0
  8026fe:	6a 00                	push   $0x0
  802700:	ff 75 0c             	pushl  0xc(%ebp)
  802703:	ff 75 08             	pushl  0x8(%ebp)
  802706:	6a 0b                	push   $0xb
  802708:	e8 e6 fe ff ff       	call   8025f3 <syscall>
  80270d:	83 c4 18             	add    $0x18,%esp
}
  802710:	c9                   	leave  
  802711:	c3                   	ret    

00802712 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802712:	55                   	push   %ebp
  802713:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 00                	push   $0x0
  80271d:	6a 00                	push   $0x0
  80271f:	6a 0c                	push   $0xc
  802721:	e8 cd fe ff ff       	call   8025f3 <syscall>
  802726:	83 c4 18             	add    $0x18,%esp
}
  802729:	c9                   	leave  
  80272a:	c3                   	ret    

0080272b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80272b:	55                   	push   %ebp
  80272c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	6a 00                	push   $0x0
  802734:	6a 00                	push   $0x0
  802736:	6a 00                	push   $0x0
  802738:	6a 0d                	push   $0xd
  80273a:	e8 b4 fe ff ff       	call   8025f3 <syscall>
  80273f:	83 c4 18             	add    $0x18,%esp
}
  802742:	c9                   	leave  
  802743:	c3                   	ret    

00802744 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802744:	55                   	push   %ebp
  802745:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802747:	6a 00                	push   $0x0
  802749:	6a 00                	push   $0x0
  80274b:	6a 00                	push   $0x0
  80274d:	6a 00                	push   $0x0
  80274f:	6a 00                	push   $0x0
  802751:	6a 0e                	push   $0xe
  802753:	e8 9b fe ff ff       	call   8025f3 <syscall>
  802758:	83 c4 18             	add    $0x18,%esp
}
  80275b:	c9                   	leave  
  80275c:	c3                   	ret    

0080275d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80275d:	55                   	push   %ebp
  80275e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802760:	6a 00                	push   $0x0
  802762:	6a 00                	push   $0x0
  802764:	6a 00                	push   $0x0
  802766:	6a 00                	push   $0x0
  802768:	6a 00                	push   $0x0
  80276a:	6a 0f                	push   $0xf
  80276c:	e8 82 fe ff ff       	call   8025f3 <syscall>
  802771:	83 c4 18             	add    $0x18,%esp
}
  802774:	c9                   	leave  
  802775:	c3                   	ret    

00802776 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802776:	55                   	push   %ebp
  802777:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802779:	6a 00                	push   $0x0
  80277b:	6a 00                	push   $0x0
  80277d:	6a 00                	push   $0x0
  80277f:	6a 00                	push   $0x0
  802781:	ff 75 08             	pushl  0x8(%ebp)
  802784:	6a 10                	push   $0x10
  802786:	e8 68 fe ff ff       	call   8025f3 <syscall>
  80278b:	83 c4 18             	add    $0x18,%esp
}
  80278e:	c9                   	leave  
  80278f:	c3                   	ret    

00802790 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802790:	55                   	push   %ebp
  802791:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802793:	6a 00                	push   $0x0
  802795:	6a 00                	push   $0x0
  802797:	6a 00                	push   $0x0
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	6a 11                	push   $0x11
  80279f:	e8 4f fe ff ff       	call   8025f3 <syscall>
  8027a4:	83 c4 18             	add    $0x18,%esp
}
  8027a7:	90                   	nop
  8027a8:	c9                   	leave  
  8027a9:	c3                   	ret    

008027aa <sys_cputc>:

void
sys_cputc(const char c)
{
  8027aa:	55                   	push   %ebp
  8027ab:	89 e5                	mov    %esp,%ebp
  8027ad:	83 ec 04             	sub    $0x4,%esp
  8027b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8027b6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027ba:	6a 00                	push   $0x0
  8027bc:	6a 00                	push   $0x0
  8027be:	6a 00                	push   $0x0
  8027c0:	6a 00                	push   $0x0
  8027c2:	50                   	push   %eax
  8027c3:	6a 01                	push   $0x1
  8027c5:	e8 29 fe ff ff       	call   8025f3 <syscall>
  8027ca:	83 c4 18             	add    $0x18,%esp
}
  8027cd:	90                   	nop
  8027ce:	c9                   	leave  
  8027cf:	c3                   	ret    

008027d0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8027d0:	55                   	push   %ebp
  8027d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8027d3:	6a 00                	push   $0x0
  8027d5:	6a 00                	push   $0x0
  8027d7:	6a 00                	push   $0x0
  8027d9:	6a 00                	push   $0x0
  8027db:	6a 00                	push   $0x0
  8027dd:	6a 14                	push   $0x14
  8027df:	e8 0f fe ff ff       	call   8025f3 <syscall>
  8027e4:	83 c4 18             	add    $0x18,%esp
}
  8027e7:	90                   	nop
  8027e8:	c9                   	leave  
  8027e9:	c3                   	ret    

008027ea <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8027ea:	55                   	push   %ebp
  8027eb:	89 e5                	mov    %esp,%ebp
  8027ed:	83 ec 04             	sub    $0x4,%esp
  8027f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8027f3:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8027f6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027f9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8027fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802800:	6a 00                	push   $0x0
  802802:	51                   	push   %ecx
  802803:	52                   	push   %edx
  802804:	ff 75 0c             	pushl  0xc(%ebp)
  802807:	50                   	push   %eax
  802808:	6a 15                	push   $0x15
  80280a:	e8 e4 fd ff ff       	call   8025f3 <syscall>
  80280f:	83 c4 18             	add    $0x18,%esp
}
  802812:	c9                   	leave  
  802813:	c3                   	ret    

00802814 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802814:	55                   	push   %ebp
  802815:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802817:	8b 55 10             	mov    0x10(%ebp),%edx
  80281a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80281d:	6a 00                	push   $0x0
  80281f:	6a 00                	push   $0x0
  802821:	52                   	push   %edx
  802822:	50                   	push   %eax
  802823:	ff 75 08             	pushl  0x8(%ebp)
  802826:	6a 16                	push   $0x16
  802828:	e8 c6 fd ff ff       	call   8025f3 <syscall>
  80282d:	83 c4 18             	add    $0x18,%esp
}
  802830:	c9                   	leave  
  802831:	c3                   	ret    

00802832 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802832:	55                   	push   %ebp
  802833:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802835:	8b 55 0c             	mov    0xc(%ebp),%edx
  802838:	8b 45 08             	mov    0x8(%ebp),%eax
  80283b:	6a 00                	push   $0x0
  80283d:	6a 00                	push   $0x0
  80283f:	6a 00                	push   $0x0
  802841:	52                   	push   %edx
  802842:	50                   	push   %eax
  802843:	6a 17                	push   $0x17
  802845:	e8 a9 fd ff ff       	call   8025f3 <syscall>
  80284a:	83 c4 18             	add    $0x18,%esp
}
  80284d:	c9                   	leave  
  80284e:	c3                   	ret    

0080284f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80284f:	55                   	push   %ebp
  802850:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802852:	8b 55 0c             	mov    0xc(%ebp),%edx
  802855:	8b 45 08             	mov    0x8(%ebp),%eax
  802858:	6a 00                	push   $0x0
  80285a:	6a 00                	push   $0x0
  80285c:	6a 00                	push   $0x0
  80285e:	52                   	push   %edx
  80285f:	50                   	push   %eax
  802860:	6a 18                	push   $0x18
  802862:	e8 8c fd ff ff       	call   8025f3 <syscall>
  802867:	83 c4 18             	add    $0x18,%esp
}
  80286a:	c9                   	leave  
  80286b:	c3                   	ret    

0080286c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80286c:	55                   	push   %ebp
  80286d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80286f:	8b 45 08             	mov    0x8(%ebp),%eax
  802872:	6a 00                	push   $0x0
  802874:	ff 75 14             	pushl  0x14(%ebp)
  802877:	ff 75 10             	pushl  0x10(%ebp)
  80287a:	ff 75 0c             	pushl  0xc(%ebp)
  80287d:	50                   	push   %eax
  80287e:	6a 19                	push   $0x19
  802880:	e8 6e fd ff ff       	call   8025f3 <syscall>
  802885:	83 c4 18             	add    $0x18,%esp
}
  802888:	c9                   	leave  
  802889:	c3                   	ret    

0080288a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80288a:	55                   	push   %ebp
  80288b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80288d:	8b 45 08             	mov    0x8(%ebp),%eax
  802890:	6a 00                	push   $0x0
  802892:	6a 00                	push   $0x0
  802894:	6a 00                	push   $0x0
  802896:	6a 00                	push   $0x0
  802898:	50                   	push   %eax
  802899:	6a 1a                	push   $0x1a
  80289b:	e8 53 fd ff ff       	call   8025f3 <syscall>
  8028a0:	83 c4 18             	add    $0x18,%esp
}
  8028a3:	90                   	nop
  8028a4:	c9                   	leave  
  8028a5:	c3                   	ret    

008028a6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8028a6:	55                   	push   %ebp
  8028a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8028a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ac:	6a 00                	push   $0x0
  8028ae:	6a 00                	push   $0x0
  8028b0:	6a 00                	push   $0x0
  8028b2:	6a 00                	push   $0x0
  8028b4:	50                   	push   %eax
  8028b5:	6a 1b                	push   $0x1b
  8028b7:	e8 37 fd ff ff       	call   8025f3 <syscall>
  8028bc:	83 c4 18             	add    $0x18,%esp
}
  8028bf:	c9                   	leave  
  8028c0:	c3                   	ret    

008028c1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8028c1:	55                   	push   %ebp
  8028c2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8028c4:	6a 00                	push   $0x0
  8028c6:	6a 00                	push   $0x0
  8028c8:	6a 00                	push   $0x0
  8028ca:	6a 00                	push   $0x0
  8028cc:	6a 00                	push   $0x0
  8028ce:	6a 05                	push   $0x5
  8028d0:	e8 1e fd ff ff       	call   8025f3 <syscall>
  8028d5:	83 c4 18             	add    $0x18,%esp
}
  8028d8:	c9                   	leave  
  8028d9:	c3                   	ret    

008028da <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8028da:	55                   	push   %ebp
  8028db:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8028dd:	6a 00                	push   $0x0
  8028df:	6a 00                	push   $0x0
  8028e1:	6a 00                	push   $0x0
  8028e3:	6a 00                	push   $0x0
  8028e5:	6a 00                	push   $0x0
  8028e7:	6a 06                	push   $0x6
  8028e9:	e8 05 fd ff ff       	call   8025f3 <syscall>
  8028ee:	83 c4 18             	add    $0x18,%esp
}
  8028f1:	c9                   	leave  
  8028f2:	c3                   	ret    

008028f3 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8028f3:	55                   	push   %ebp
  8028f4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8028f6:	6a 00                	push   $0x0
  8028f8:	6a 00                	push   $0x0
  8028fa:	6a 00                	push   $0x0
  8028fc:	6a 00                	push   $0x0
  8028fe:	6a 00                	push   $0x0
  802900:	6a 07                	push   $0x7
  802902:	e8 ec fc ff ff       	call   8025f3 <syscall>
  802907:	83 c4 18             	add    $0x18,%esp
}
  80290a:	c9                   	leave  
  80290b:	c3                   	ret    

0080290c <sys_exit_env>:


void sys_exit_env(void)
{
  80290c:	55                   	push   %ebp
  80290d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80290f:	6a 00                	push   $0x0
  802911:	6a 00                	push   $0x0
  802913:	6a 00                	push   $0x0
  802915:	6a 00                	push   $0x0
  802917:	6a 00                	push   $0x0
  802919:	6a 1c                	push   $0x1c
  80291b:	e8 d3 fc ff ff       	call   8025f3 <syscall>
  802920:	83 c4 18             	add    $0x18,%esp
}
  802923:	90                   	nop
  802924:	c9                   	leave  
  802925:	c3                   	ret    

00802926 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802926:	55                   	push   %ebp
  802927:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802929:	6a 00                	push   $0x0
  80292b:	6a 00                	push   $0x0
  80292d:	ff 75 10             	pushl  0x10(%ebp)
  802930:	ff 75 0c             	pushl  0xc(%ebp)
  802933:	ff 75 08             	pushl  0x8(%ebp)
  802936:	6a 13                	push   $0x13
  802938:	e8 b6 fc ff ff       	call   8025f3 <syscall>
  80293d:	83 c4 18             	add    $0x18,%esp
	return ;
  802940:	90                   	nop
}
  802941:	c9                   	leave  
  802942:	c3                   	ret    

00802943 <sys_rcr2>:
uint32 sys_rcr2()
{
  802943:	55                   	push   %ebp
  802944:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802946:	6a 00                	push   $0x0
  802948:	6a 00                	push   $0x0
  80294a:	6a 00                	push   $0x0
  80294c:	6a 00                	push   $0x0
  80294e:	6a 00                	push   $0x0
  802950:	6a 1e                	push   $0x1e
  802952:	e8 9c fc ff ff       	call   8025f3 <syscall>
  802957:	83 c4 18             	add    $0x18,%esp
}
  80295a:	c9                   	leave  
  80295b:	c3                   	ret    

0080295c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80295c:	55                   	push   %ebp
  80295d:	89 e5                	mov    %esp,%ebp
  80295f:	83 ec 04             	sub    $0x4,%esp
  802962:	8b 45 08             	mov    0x8(%ebp),%eax
  802965:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802968:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80296c:	6a 00                	push   $0x0
  80296e:	6a 00                	push   $0x0
  802970:	6a 00                	push   $0x0
  802972:	6a 00                	push   $0x0
  802974:	50                   	push   %eax
  802975:	6a 1f                	push   $0x1f
  802977:	e8 77 fc ff ff       	call   8025f3 <syscall>
  80297c:	83 c4 18             	add    $0x18,%esp
	return ;
  80297f:	90                   	nop
}
  802980:	c9                   	leave  
  802981:	c3                   	ret    

00802982 <rsttst>:
void rsttst()
{
  802982:	55                   	push   %ebp
  802983:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802985:	6a 00                	push   $0x0
  802987:	6a 00                	push   $0x0
  802989:	6a 00                	push   $0x0
  80298b:	6a 00                	push   $0x0
  80298d:	6a 00                	push   $0x0
  80298f:	6a 21                	push   $0x21
  802991:	e8 5d fc ff ff       	call   8025f3 <syscall>
  802996:	83 c4 18             	add    $0x18,%esp
	return ;
  802999:	90                   	nop
}
  80299a:	c9                   	leave  
  80299b:	c3                   	ret    

0080299c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80299c:	55                   	push   %ebp
  80299d:	89 e5                	mov    %esp,%ebp
  80299f:	83 ec 04             	sub    $0x4,%esp
  8029a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8029a5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8029a8:	8b 55 18             	mov    0x18(%ebp),%edx
  8029ab:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029af:	52                   	push   %edx
  8029b0:	50                   	push   %eax
  8029b1:	ff 75 10             	pushl  0x10(%ebp)
  8029b4:	ff 75 0c             	pushl  0xc(%ebp)
  8029b7:	ff 75 08             	pushl  0x8(%ebp)
  8029ba:	6a 20                	push   $0x20
  8029bc:	e8 32 fc ff ff       	call   8025f3 <syscall>
  8029c1:	83 c4 18             	add    $0x18,%esp
	return ;
  8029c4:	90                   	nop
}
  8029c5:	c9                   	leave  
  8029c6:	c3                   	ret    

008029c7 <chktst>:
void chktst(uint32 n)
{
  8029c7:	55                   	push   %ebp
  8029c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8029ca:	6a 00                	push   $0x0
  8029cc:	6a 00                	push   $0x0
  8029ce:	6a 00                	push   $0x0
  8029d0:	6a 00                	push   $0x0
  8029d2:	ff 75 08             	pushl  0x8(%ebp)
  8029d5:	6a 22                	push   $0x22
  8029d7:	e8 17 fc ff ff       	call   8025f3 <syscall>
  8029dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8029df:	90                   	nop
}
  8029e0:	c9                   	leave  
  8029e1:	c3                   	ret    

008029e2 <inctst>:

void inctst()
{
  8029e2:	55                   	push   %ebp
  8029e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8029e5:	6a 00                	push   $0x0
  8029e7:	6a 00                	push   $0x0
  8029e9:	6a 00                	push   $0x0
  8029eb:	6a 00                	push   $0x0
  8029ed:	6a 00                	push   $0x0
  8029ef:	6a 23                	push   $0x23
  8029f1:	e8 fd fb ff ff       	call   8025f3 <syscall>
  8029f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8029f9:	90                   	nop
}
  8029fa:	c9                   	leave  
  8029fb:	c3                   	ret    

008029fc <gettst>:
uint32 gettst()
{
  8029fc:	55                   	push   %ebp
  8029fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8029ff:	6a 00                	push   $0x0
  802a01:	6a 00                	push   $0x0
  802a03:	6a 00                	push   $0x0
  802a05:	6a 00                	push   $0x0
  802a07:	6a 00                	push   $0x0
  802a09:	6a 24                	push   $0x24
  802a0b:	e8 e3 fb ff ff       	call   8025f3 <syscall>
  802a10:	83 c4 18             	add    $0x18,%esp
}
  802a13:	c9                   	leave  
  802a14:	c3                   	ret    

00802a15 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802a15:	55                   	push   %ebp
  802a16:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802a18:	6a 00                	push   $0x0
  802a1a:	6a 00                	push   $0x0
  802a1c:	6a 00                	push   $0x0
  802a1e:	6a 00                	push   $0x0
  802a20:	6a 00                	push   $0x0
  802a22:	6a 25                	push   $0x25
  802a24:	e8 ca fb ff ff       	call   8025f3 <syscall>
  802a29:	83 c4 18             	add    $0x18,%esp
  802a2c:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802a31:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802a36:	c9                   	leave  
  802a37:	c3                   	ret    

00802a38 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802a38:	55                   	push   %ebp
  802a39:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802a3b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3e:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802a43:	6a 00                	push   $0x0
  802a45:	6a 00                	push   $0x0
  802a47:	6a 00                	push   $0x0
  802a49:	6a 00                	push   $0x0
  802a4b:	ff 75 08             	pushl  0x8(%ebp)
  802a4e:	6a 26                	push   $0x26
  802a50:	e8 9e fb ff ff       	call   8025f3 <syscall>
  802a55:	83 c4 18             	add    $0x18,%esp
	return ;
  802a58:	90                   	nop
}
  802a59:	c9                   	leave  
  802a5a:	c3                   	ret    

00802a5b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802a5b:	55                   	push   %ebp
  802a5c:	89 e5                	mov    %esp,%ebp
  802a5e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802a5f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a62:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a65:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a68:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6b:	6a 00                	push   $0x0
  802a6d:	53                   	push   %ebx
  802a6e:	51                   	push   %ecx
  802a6f:	52                   	push   %edx
  802a70:	50                   	push   %eax
  802a71:	6a 27                	push   $0x27
  802a73:	e8 7b fb ff ff       	call   8025f3 <syscall>
  802a78:	83 c4 18             	add    $0x18,%esp
}
  802a7b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802a7e:	c9                   	leave  
  802a7f:	c3                   	ret    

00802a80 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802a80:	55                   	push   %ebp
  802a81:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802a83:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a86:	8b 45 08             	mov    0x8(%ebp),%eax
  802a89:	6a 00                	push   $0x0
  802a8b:	6a 00                	push   $0x0
  802a8d:	6a 00                	push   $0x0
  802a8f:	52                   	push   %edx
  802a90:	50                   	push   %eax
  802a91:	6a 28                	push   $0x28
  802a93:	e8 5b fb ff ff       	call   8025f3 <syscall>
  802a98:	83 c4 18             	add    $0x18,%esp
}
  802a9b:	c9                   	leave  
  802a9c:	c3                   	ret    

00802a9d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802a9d:	55                   	push   %ebp
  802a9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802aa0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802aa3:	8b 55 0c             	mov    0xc(%ebp),%edx
  802aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa9:	6a 00                	push   $0x0
  802aab:	51                   	push   %ecx
  802aac:	ff 75 10             	pushl  0x10(%ebp)
  802aaf:	52                   	push   %edx
  802ab0:	50                   	push   %eax
  802ab1:	6a 29                	push   $0x29
  802ab3:	e8 3b fb ff ff       	call   8025f3 <syscall>
  802ab8:	83 c4 18             	add    $0x18,%esp
}
  802abb:	c9                   	leave  
  802abc:	c3                   	ret    

00802abd <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802abd:	55                   	push   %ebp
  802abe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802ac0:	6a 00                	push   $0x0
  802ac2:	6a 00                	push   $0x0
  802ac4:	ff 75 10             	pushl  0x10(%ebp)
  802ac7:	ff 75 0c             	pushl  0xc(%ebp)
  802aca:	ff 75 08             	pushl  0x8(%ebp)
  802acd:	6a 12                	push   $0x12
  802acf:	e8 1f fb ff ff       	call   8025f3 <syscall>
  802ad4:	83 c4 18             	add    $0x18,%esp
	return ;
  802ad7:	90                   	nop
}
  802ad8:	c9                   	leave  
  802ad9:	c3                   	ret    

00802ada <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802ada:	55                   	push   %ebp
  802adb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802add:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae3:	6a 00                	push   $0x0
  802ae5:	6a 00                	push   $0x0
  802ae7:	6a 00                	push   $0x0
  802ae9:	52                   	push   %edx
  802aea:	50                   	push   %eax
  802aeb:	6a 2a                	push   $0x2a
  802aed:	e8 01 fb ff ff       	call   8025f3 <syscall>
  802af2:	83 c4 18             	add    $0x18,%esp
	return;
  802af5:	90                   	nop
}
  802af6:	c9                   	leave  
  802af7:	c3                   	ret    

00802af8 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802af8:	55                   	push   %ebp
  802af9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802afb:	6a 00                	push   $0x0
  802afd:	6a 00                	push   $0x0
  802aff:	6a 00                	push   $0x0
  802b01:	6a 00                	push   $0x0
  802b03:	6a 00                	push   $0x0
  802b05:	6a 2b                	push   $0x2b
  802b07:	e8 e7 fa ff ff       	call   8025f3 <syscall>
  802b0c:	83 c4 18             	add    $0x18,%esp
}
  802b0f:	c9                   	leave  
  802b10:	c3                   	ret    

00802b11 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802b11:	55                   	push   %ebp
  802b12:	89 e5                	mov    %esp,%ebp
  802b14:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802b17:	83 ec 04             	sub    $0x4,%esp
  802b1a:	68 8c 3e 80 00       	push   $0x803e8c
  802b1f:	68 0a 01 00 00       	push   $0x10a
  802b24:	68 9c 3e 80 00       	push   $0x803e9c
  802b29:	e8 89 e1 ff ff       	call   800cb7 <_panic>

00802b2e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802b2e:	55                   	push   %ebp
  802b2f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802b31:	6a 00                	push   $0x0
  802b33:	6a 00                	push   $0x0
  802b35:	6a 00                	push   $0x0
  802b37:	ff 75 0c             	pushl  0xc(%ebp)
  802b3a:	ff 75 08             	pushl  0x8(%ebp)
  802b3d:	6a 33                	push   $0x33
  802b3f:	e8 af fa ff ff       	call   8025f3 <syscall>
  802b44:	83 c4 18             	add    $0x18,%esp
	return;
  802b47:	90                   	nop
}
  802b48:	c9                   	leave  
  802b49:	c3                   	ret    

00802b4a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802b4a:	55                   	push   %ebp
  802b4b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802b4d:	6a 00                	push   $0x0
  802b4f:	6a 00                	push   $0x0
  802b51:	6a 00                	push   $0x0
  802b53:	ff 75 0c             	pushl  0xc(%ebp)
  802b56:	ff 75 08             	pushl  0x8(%ebp)
  802b59:	6a 34                	push   $0x34
  802b5b:	e8 93 fa ff ff       	call   8025f3 <syscall>
  802b60:	83 c4 18             	add    $0x18,%esp
	return ;
  802b63:	90                   	nop
}
  802b64:	c9                   	leave  
  802b65:	c3                   	ret    

00802b66 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802b66:	55                   	push   %ebp
  802b67:	89 e5                	mov    %esp,%ebp
  802b69:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b6c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802b73:	eb 36                	jmp    802bab <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802b75:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b78:	c1 e0 04             	shl    $0x4,%eax
  802b7b:	05 60 40 80 00       	add    $0x804060,%eax
  802b80:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802b86:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b89:	c1 e0 04             	shl    $0x4,%eax
  802b8c:	05 64 40 80 00       	add    $0x804064,%eax
  802b91:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802b97:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b9a:	c1 e0 04             	shl    $0x4,%eax
  802b9d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ba2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802ba8:	ff 45 fc             	incl   -0x4(%ebp)
  802bab:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802baf:	7e c4                	jle    802b75 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802bb1:	90                   	nop
  802bb2:	c9                   	leave  
  802bb3:	c3                   	ret    

00802bb4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802bb4:	55                   	push   %ebp
  802bb5:	89 e5                	mov    %esp,%ebp
  802bb7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802bba:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802bc1:	eb 24                	jmp    802be7 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802bc3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bc6:	c1 e0 04             	shl    $0x4,%eax
  802bc9:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bce:	8b 00                	mov    (%eax),%eax
  802bd0:	83 ec 04             	sub    $0x4,%esp
  802bd3:	50                   	push   %eax
  802bd4:	ff 75 f4             	pushl  -0xc(%ebp)
  802bd7:	68 ac 3e 80 00       	push   $0x803eac
  802bdc:	e8 a4 e3 ff ff       	call   800f85 <cprintf>
  802be1:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802be4:	ff 45 f4             	incl   -0xc(%ebp)
  802be7:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802beb:	7e d6                	jle    802bc3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802bed:	90                   	nop
  802bee:	c9                   	leave  
  802bef:	c3                   	ret    

00802bf0 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802bf0:	55                   	push   %ebp
  802bf1:	89 e5                	mov    %esp,%ebp
  802bf3:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802bf6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bfa:	75 07                	jne    802c03 <get_block_size+0x13>
			return 0;
  802bfc:	b8 00 00 00 00       	mov    $0x0,%eax
  802c01:	eb 1c                	jmp    802c1f <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802c03:	8b 45 08             	mov    0x8(%ebp),%eax
  802c06:	83 e8 0a             	sub    $0xa,%eax
  802c09:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802c0c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c0f:	8a 00                	mov    (%eax),%al
  802c11:	0f b6 c0             	movzbl %al,%eax
  802c14:	ba 01 00 00 00       	mov    $0x1,%edx
  802c19:	88 c1                	mov    %al,%cl
  802c1b:	d3 e2                	shl    %cl,%edx
  802c1d:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802c1f:	c9                   	leave  
  802c20:	c3                   	ret    

00802c21 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802c21:	55                   	push   %ebp
  802c22:	89 e5                	mov    %esp,%ebp
  802c24:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802c27:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c2b:	75 0a                	jne    802c37 <alloc_block+0x16>
			return NULL;
  802c2d:	b8 00 00 00 00       	mov    $0x0,%eax
  802c32:	e9 b7 02 00 00       	jmp    802eee <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802c37:	8b 45 08             	mov    0x8(%ebp),%eax
  802c3a:	83 c0 0a             	add    $0xa,%eax
  802c3d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802c40:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802c47:	eb 03                	jmp    802c4c <alloc_block+0x2b>
		{
			target_level++;
  802c49:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802c4c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c4f:	ba 01 00 00 00       	mov    $0x1,%edx
  802c54:	88 c1                	mov    %al,%cl
  802c56:	d3 e2                	shl    %cl,%edx
  802c58:	89 d0                	mov    %edx,%eax
  802c5a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c5d:	72 ea                	jb     802c49 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  802c5f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c63:	7e 0a                	jle    802c6f <alloc_block+0x4e>
			return NULL;
  802c65:	b8 00 00 00 00       	mov    $0x0,%eax
  802c6a:	e9 7f 02 00 00       	jmp    802eee <alloc_block+0x2cd>

		int current_level = target_level;
  802c6f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c72:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802c75:	eb 03                	jmp    802c7a <alloc_block+0x59>
		{
			current_level++;
  802c77:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802c7a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c7e:	7f 11                	jg     802c91 <alloc_block+0x70>
  802c80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c83:	c1 e0 04             	shl    $0x4,%eax
  802c86:	05 60 40 80 00       	add    $0x804060,%eax
  802c8b:	8b 00                	mov    (%eax),%eax
  802c8d:	85 c0                	test   %eax,%eax
  802c8f:	74 e6                	je     802c77 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802c91:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c95:	0f 8e 94 00 00 00    	jle    802d2f <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802c9b:	e8 09 f2 ff ff       	call   801ea9 <create_buddy_space>
  802ca0:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802ca3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ca7:	75 0a                	jne    802cb3 <alloc_block+0x92>
				return NULL;
  802ca9:	b8 00 00 00 00       	mov    $0x0,%eax
  802cae:	e9 3b 02 00 00       	jmp    802eee <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802cb3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cb6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802cb9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cbc:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802cbf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cc2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802cc6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802cca:	75 14                	jne    802ce0 <alloc_block+0xbf>
  802ccc:	83 ec 04             	sub    $0x4,%esp
  802ccf:	68 bc 3e 80 00       	push   $0x803ebc
  802cd4:	6a 5b                	push   $0x5b
  802cd6:	68 df 3e 80 00       	push   $0x803edf
  802cdb:	e8 d7 df ff ff       	call   800cb7 <_panic>
  802ce0:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802ce6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ce9:	89 50 02             	mov    %edx,0x2(%eax)
  802cec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cef:	8b 40 02             	mov    0x2(%eax),%eax
  802cf2:	85 c0                	test   %eax,%eax
  802cf4:	74 0d                	je     802d03 <alloc_block+0xe2>
  802cf6:	a1 10 41 80 00       	mov    0x804110,%eax
  802cfb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802cfe:	89 50 06             	mov    %edx,0x6(%eax)
  802d01:	eb 08                	jmp    802d0b <alloc_block+0xea>
  802d03:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d06:	a3 14 41 80 00       	mov    %eax,0x804114
  802d0b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d0e:	a3 10 41 80 00       	mov    %eax,0x804110
  802d13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d16:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d1d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802d22:	40                   	inc    %eax
  802d23:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802d28:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802d2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d32:	c1 e0 04             	shl    $0x4,%eax
  802d35:	05 60 40 80 00       	add    $0x804060,%eax
  802d3a:	8b 00                	mov    (%eax),%eax
  802d3c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802d3f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802d43:	75 14                	jne    802d59 <alloc_block+0x138>
  802d45:	83 ec 04             	sub    $0x4,%esp
  802d48:	68 f7 3e 80 00       	push   $0x803ef7
  802d4d:	6a 60                	push   $0x60
  802d4f:	68 df 3e 80 00       	push   $0x803edf
  802d54:	e8 5e df ff ff       	call   800cb7 <_panic>
  802d59:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d5c:	8b 40 02             	mov    0x2(%eax),%eax
  802d5f:	85 c0                	test   %eax,%eax
  802d61:	74 11                	je     802d74 <alloc_block+0x153>
  802d63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d66:	8b 40 02             	mov    0x2(%eax),%eax
  802d69:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d6c:	8b 52 06             	mov    0x6(%edx),%edx
  802d6f:	89 50 06             	mov    %edx,0x6(%eax)
  802d72:	eb 14                	jmp    802d88 <alloc_block+0x167>
  802d74:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d77:	8b 40 06             	mov    0x6(%eax),%eax
  802d7a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d7d:	c1 e2 04             	shl    $0x4,%edx
  802d80:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d86:	89 02                	mov    %eax,(%edx)
  802d88:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d8b:	8b 40 06             	mov    0x6(%eax),%eax
  802d8e:	85 c0                	test   %eax,%eax
  802d90:	74 11                	je     802da3 <alloc_block+0x182>
  802d92:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d95:	8b 40 06             	mov    0x6(%eax),%eax
  802d98:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d9b:	8b 52 02             	mov    0x2(%edx),%edx
  802d9e:	89 50 02             	mov    %edx,0x2(%eax)
  802da1:	eb 14                	jmp    802db7 <alloc_block+0x196>
  802da3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802da6:	8b 40 02             	mov    0x2(%eax),%eax
  802da9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802dac:	c1 e2 04             	shl    $0x4,%edx
  802daf:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802db5:	89 02                	mov    %eax,(%edx)
  802db7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dba:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dc1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dc4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dcb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dce:	c1 e0 04             	shl    $0x4,%eax
  802dd1:	05 6c 40 80 00       	add    $0x80406c,%eax
  802dd6:	8b 00                	mov    (%eax),%eax
  802dd8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ddb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dde:	c1 e0 04             	shl    $0x4,%eax
  802de1:	05 6c 40 80 00       	add    $0x80406c,%eax
  802de6:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802de8:	e9 de 00 00 00       	jmp    802ecb <alloc_block+0x2aa>
		{
			current_level--;
  802ded:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802df0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802df3:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802df6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802df9:	ba 01 00 00 00       	mov    $0x1,%edx
  802dfe:	88 c1                	mov    %al,%cl
  802e00:	d3 e2                	shl    %cl,%edx
  802e02:	89 d0                	mov    %edx,%eax
  802e04:	89 c2                	mov    %eax,%edx
  802e06:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802e09:	01 d0                	add    %edx,%eax
  802e0b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802e0e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802e11:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802e14:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e17:	88 c2                	mov    %al,%dl
  802e19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e1c:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802e1e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e21:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802e25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e28:	88 c2                	mov    %al,%dl
  802e2a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e2d:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802e2f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e32:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802e36:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802e3a:	75 14                	jne    802e50 <alloc_block+0x22f>
  802e3c:	83 ec 04             	sub    $0x4,%esp
  802e3f:	68 bc 3e 80 00       	push   $0x803ebc
  802e44:	6a 70                	push   $0x70
  802e46:	68 df 3e 80 00       	push   $0x803edf
  802e4b:	e8 67 de ff ff       	call   800cb7 <_panic>
  802e50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e53:	c1 e0 04             	shl    $0x4,%eax
  802e56:	05 60 40 80 00       	add    $0x804060,%eax
  802e5b:	8b 10                	mov    (%eax),%edx
  802e5d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e60:	89 50 02             	mov    %edx,0x2(%eax)
  802e63:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e66:	8b 40 02             	mov    0x2(%eax),%eax
  802e69:	85 c0                	test   %eax,%eax
  802e6b:	74 15                	je     802e82 <alloc_block+0x261>
  802e6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e70:	c1 e0 04             	shl    $0x4,%eax
  802e73:	05 60 40 80 00       	add    $0x804060,%eax
  802e78:	8b 00                	mov    (%eax),%eax
  802e7a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e7d:	89 50 06             	mov    %edx,0x6(%eax)
  802e80:	eb 11                	jmp    802e93 <alloc_block+0x272>
  802e82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e85:	c1 e0 04             	shl    $0x4,%eax
  802e88:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802e8e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e91:	89 02                	mov    %eax,(%edx)
  802e93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e96:	c1 e0 04             	shl    $0x4,%eax
  802e99:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802e9f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ea2:	89 02                	mov    %eax,(%edx)
  802ea4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ea7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb1:	c1 e0 04             	shl    $0x4,%eax
  802eb4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802eb9:	8b 00                	mov    (%eax),%eax
  802ebb:	8d 50 01             	lea    0x1(%eax),%edx
  802ebe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec1:	c1 e0 04             	shl    $0x4,%eax
  802ec4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ec9:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802ecb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ece:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ed1:	0f 8f 16 ff ff ff    	jg     802ded <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802ed7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eda:	88 c2                	mov    %al,%dl
  802edc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802edf:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802ee1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ee4:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802ee8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802eeb:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802eee:	c9                   	leave  
  802eef:	c3                   	ret    

00802ef0 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ef0:	55                   	push   %ebp
  802ef1:	89 e5                	mov    %esp,%ebp
  802ef3:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802ef6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802efa:	0f 84 6e 03 00 00    	je     80326e <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802f00:	8b 45 08             	mov    0x8(%ebp),%eax
  802f03:	83 e8 0a             	sub    $0xa,%eax
  802f06:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802f09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f0c:	8a 40 01             	mov    0x1(%eax),%al
  802f0f:	84 c0                	test   %al,%al
  802f11:	0f 85 5a 03 00 00    	jne    803271 <free_block+0x381>
			return;

		int current_level = block->level;
  802f17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f1a:	8a 00                	mov    (%eax),%al
  802f1c:	0f b6 c0             	movzbl %al,%eax
  802f1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802f22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f25:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802f29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f2c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802f2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f32:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802f35:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f38:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802f3d:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802f40:	e9 34 01 00 00       	jmp    803079 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802f45:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f48:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802f4b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802f4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f51:	ba 01 00 00 00       	mov    $0x1,%edx
  802f56:	88 c1                	mov    %al,%cl
  802f58:	d3 e2                	shl    %cl,%edx
  802f5a:	89 d0                	mov    %edx,%eax
  802f5c:	33 45 e0             	xor    -0x20(%ebp),%eax
  802f5f:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802f62:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f65:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802f68:	01 d0                	add    %edx,%eax
  802f6a:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802f6d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f70:	05 00 10 00 00       	add    $0x1000,%eax
  802f75:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802f78:	0f 86 07 01 00 00    	jbe    803085 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802f7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f81:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802f84:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f87:	8a 40 01             	mov    0x1(%eax),%al
  802f8a:	84 c0                	test   %al,%al
  802f8c:	0f 84 f4 00 00 00    	je     803086 <free_block+0x196>
  802f92:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f95:	8a 00                	mov    (%eax),%al
  802f97:	0f b6 c0             	movzbl %al,%eax
  802f9a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f9d:	0f 85 e3 00 00 00    	jne    803086 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802fa3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802fa7:	75 17                	jne    802fc0 <free_block+0xd0>
  802fa9:	83 ec 04             	sub    $0x4,%esp
  802fac:	68 f7 3e 80 00       	push   $0x803ef7
  802fb1:	68 9f 00 00 00       	push   $0x9f
  802fb6:	68 df 3e 80 00       	push   $0x803edf
  802fbb:	e8 f7 dc ff ff       	call   800cb7 <_panic>
  802fc0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fc3:	8b 40 02             	mov    0x2(%eax),%eax
  802fc6:	85 c0                	test   %eax,%eax
  802fc8:	74 11                	je     802fdb <free_block+0xeb>
  802fca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fcd:	8b 40 02             	mov    0x2(%eax),%eax
  802fd0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802fd3:	8b 52 06             	mov    0x6(%edx),%edx
  802fd6:	89 50 06             	mov    %edx,0x6(%eax)
  802fd9:	eb 14                	jmp    802fef <free_block+0xff>
  802fdb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fde:	8b 40 06             	mov    0x6(%eax),%eax
  802fe1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fe4:	c1 e2 04             	shl    $0x4,%edx
  802fe7:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802fed:	89 02                	mov    %eax,(%edx)
  802fef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ff2:	8b 40 06             	mov    0x6(%eax),%eax
  802ff5:	85 c0                	test   %eax,%eax
  802ff7:	74 11                	je     80300a <free_block+0x11a>
  802ff9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ffc:	8b 40 06             	mov    0x6(%eax),%eax
  802fff:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803002:	8b 52 02             	mov    0x2(%edx),%edx
  803005:	89 50 02             	mov    %edx,0x2(%eax)
  803008:	eb 14                	jmp    80301e <free_block+0x12e>
  80300a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80300d:	8b 40 02             	mov    0x2(%eax),%eax
  803010:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803013:	c1 e2 04             	shl    $0x4,%edx
  803016:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80301c:	89 02                	mov    %eax,(%edx)
  80301e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803021:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803028:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80302b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803032:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803035:	c1 e0 04             	shl    $0x4,%eax
  803038:	05 6c 40 80 00       	add    $0x80406c,%eax
  80303d:	8b 00                	mov    (%eax),%eax
  80303f:	8d 50 ff             	lea    -0x1(%eax),%edx
  803042:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803045:	c1 e0 04             	shl    $0x4,%eax
  803048:	05 6c 40 80 00       	add    $0x80406c,%eax
  80304d:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80304f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803052:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803055:	39 c2                	cmp    %eax,%edx
  803057:	73 06                	jae    80305f <free_block+0x16f>
				{
					block = buddy;
  803059:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80305c:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80305f:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  803062:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803065:	88 c2                	mov    %al,%dl
  803067:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80306a:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80306c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80306f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  803073:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803076:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  803079:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80307d:	0f 8e c2 fe ff ff    	jle    802f45 <free_block+0x55>
  803083:	eb 01                	jmp    803086 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  803085:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  803086:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80308a:	0f 85 44 01 00 00    	jne    8031d4 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  803090:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803093:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803096:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803099:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80309c:	80 f4 08             	xor    $0x8,%ah
  80309f:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8030a2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8030a5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030a8:	01 d0                	add    %edx,%eax
  8030aa:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8030ad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030b0:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8030b3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030b6:	8a 40 01             	mov    0x1(%eax),%al
  8030b9:	84 c0                	test   %al,%al
  8030bb:	0f 84 a9 00 00 00    	je     80316a <free_block+0x27a>
  8030c1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030c4:	8a 00                	mov    (%eax),%al
  8030c6:	3c 0b                	cmp    $0xb,%al
  8030c8:	0f 85 9c 00 00 00    	jne    80316a <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8030ce:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8030d2:	75 17                	jne    8030eb <free_block+0x1fb>
  8030d4:	83 ec 04             	sub    $0x4,%esp
  8030d7:	68 f7 3e 80 00       	push   $0x803ef7
  8030dc:	68 bb 00 00 00       	push   $0xbb
  8030e1:	68 df 3e 80 00       	push   $0x803edf
  8030e6:	e8 cc db ff ff       	call   800cb7 <_panic>
  8030eb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030ee:	8b 40 02             	mov    0x2(%eax),%eax
  8030f1:	85 c0                	test   %eax,%eax
  8030f3:	74 11                	je     803106 <free_block+0x216>
  8030f5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030f8:	8b 40 02             	mov    0x2(%eax),%eax
  8030fb:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8030fe:	8b 52 06             	mov    0x6(%edx),%edx
  803101:	89 50 06             	mov    %edx,0x6(%eax)
  803104:	eb 0b                	jmp    803111 <free_block+0x221>
  803106:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803109:	8b 40 06             	mov    0x6(%eax),%eax
  80310c:	a3 14 41 80 00       	mov    %eax,0x804114
  803111:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803114:	8b 40 06             	mov    0x6(%eax),%eax
  803117:	85 c0                	test   %eax,%eax
  803119:	74 11                	je     80312c <free_block+0x23c>
  80311b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80311e:	8b 40 06             	mov    0x6(%eax),%eax
  803121:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803124:	8b 52 02             	mov    0x2(%edx),%edx
  803127:	89 50 02             	mov    %edx,0x2(%eax)
  80312a:	eb 0b                	jmp    803137 <free_block+0x247>
  80312c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80312f:	8b 40 02             	mov    0x2(%eax),%eax
  803132:	a3 10 41 80 00       	mov    %eax,0x804110
  803137:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80313a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803141:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803144:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80314b:	a1 1c 41 80 00       	mov    0x80411c,%eax
  803150:	48                   	dec    %eax
  803151:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  803156:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803159:	83 ec 0c             	sub    $0xc,%esp
  80315c:	50                   	push   %eax
  80315d:	e8 11 ee ff ff       	call   801f73 <delete_buddy_space>
  803162:	83 c4 10             	add    $0x10,%esp
  803165:	e9 08 01 00 00       	jmp    803272 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  80316a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80316e:	75 17                	jne    803187 <free_block+0x297>
  803170:	83 ec 04             	sub    $0x4,%esp
  803173:	68 18 3f 80 00       	push   $0x803f18
  803178:	68 c0 00 00 00       	push   $0xc0
  80317d:	68 df 3e 80 00       	push   $0x803edf
  803182:	e8 30 db ff ff       	call   800cb7 <_panic>
  803187:	8b 15 14 41 80 00    	mov    0x804114,%edx
  80318d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803190:	89 50 06             	mov    %edx,0x6(%eax)
  803193:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803196:	8b 40 06             	mov    0x6(%eax),%eax
  803199:	85 c0                	test   %eax,%eax
  80319b:	74 0d                	je     8031aa <free_block+0x2ba>
  80319d:	a1 14 41 80 00       	mov    0x804114,%eax
  8031a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8031a5:	89 50 02             	mov    %edx,0x2(%eax)
  8031a8:	eb 08                	jmp    8031b2 <free_block+0x2c2>
  8031aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ad:	a3 10 41 80 00       	mov    %eax,0x804110
  8031b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031b5:	a3 14 41 80 00       	mov    %eax,0x804114
  8031ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031bd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8031c4:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8031c9:	40                   	inc    %eax
  8031ca:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8031cf:	e9 9e 00 00 00       	jmp    803272 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8031d4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8031d8:	75 17                	jne    8031f1 <free_block+0x301>
  8031da:	83 ec 04             	sub    $0x4,%esp
  8031dd:	68 18 3f 80 00       	push   $0x803f18
  8031e2:	68 c5 00 00 00       	push   $0xc5
  8031e7:	68 df 3e 80 00       	push   $0x803edf
  8031ec:	e8 c6 da ff ff       	call   800cb7 <_panic>
  8031f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f4:	c1 e0 04             	shl    $0x4,%eax
  8031f7:	05 64 40 80 00       	add    $0x804064,%eax
  8031fc:	8b 10                	mov    (%eax),%edx
  8031fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803201:	89 50 06             	mov    %edx,0x6(%eax)
  803204:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803207:	8b 40 06             	mov    0x6(%eax),%eax
  80320a:	85 c0                	test   %eax,%eax
  80320c:	74 15                	je     803223 <free_block+0x333>
  80320e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803211:	c1 e0 04             	shl    $0x4,%eax
  803214:	05 64 40 80 00       	add    $0x804064,%eax
  803219:	8b 00                	mov    (%eax),%eax
  80321b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80321e:	89 50 02             	mov    %edx,0x2(%eax)
  803221:	eb 11                	jmp    803234 <free_block+0x344>
  803223:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803226:	c1 e0 04             	shl    $0x4,%eax
  803229:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80322f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803232:	89 02                	mov    %eax,(%edx)
  803234:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803237:	c1 e0 04             	shl    $0x4,%eax
  80323a:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  803240:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803243:	89 02                	mov    %eax,(%edx)
  803245:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803248:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80324f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803252:	c1 e0 04             	shl    $0x4,%eax
  803255:	05 6c 40 80 00       	add    $0x80406c,%eax
  80325a:	8b 00                	mov    (%eax),%eax
  80325c:	8d 50 01             	lea    0x1(%eax),%edx
  80325f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803262:	c1 e0 04             	shl    $0x4,%eax
  803265:	05 6c 40 80 00       	add    $0x80406c,%eax
  80326a:	89 10                	mov    %edx,(%eax)
  80326c:	eb 04                	jmp    803272 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80326e:	90                   	nop
  80326f:	eb 01                	jmp    803272 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  803271:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  803272:	c9                   	leave  
  803273:	c3                   	ret    

00803274 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803274:	55                   	push   %ebp
  803275:	89 e5                	mov    %esp,%ebp
  803277:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80327a:	83 ec 04             	sub    $0x4,%esp
  80327d:	68 3c 3f 80 00       	push   $0x803f3c
  803282:	68 d6 00 00 00       	push   $0xd6
  803287:	68 df 3e 80 00       	push   $0x803edf
  80328c:	e8 26 da ff ff       	call   800cb7 <_panic>
  803291:	66 90                	xchg   %ax,%ax
  803293:	90                   	nop

00803294 <__udivdi3>:
  803294:	55                   	push   %ebp
  803295:	57                   	push   %edi
  803296:	56                   	push   %esi
  803297:	53                   	push   %ebx
  803298:	83 ec 1c             	sub    $0x1c,%esp
  80329b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80329f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8032a3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8032a7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8032ab:	89 ca                	mov    %ecx,%edx
  8032ad:	89 f8                	mov    %edi,%eax
  8032af:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8032b3:	85 f6                	test   %esi,%esi
  8032b5:	75 2d                	jne    8032e4 <__udivdi3+0x50>
  8032b7:	39 cf                	cmp    %ecx,%edi
  8032b9:	77 65                	ja     803320 <__udivdi3+0x8c>
  8032bb:	89 fd                	mov    %edi,%ebp
  8032bd:	85 ff                	test   %edi,%edi
  8032bf:	75 0b                	jne    8032cc <__udivdi3+0x38>
  8032c1:	b8 01 00 00 00       	mov    $0x1,%eax
  8032c6:	31 d2                	xor    %edx,%edx
  8032c8:	f7 f7                	div    %edi
  8032ca:	89 c5                	mov    %eax,%ebp
  8032cc:	31 d2                	xor    %edx,%edx
  8032ce:	89 c8                	mov    %ecx,%eax
  8032d0:	f7 f5                	div    %ebp
  8032d2:	89 c1                	mov    %eax,%ecx
  8032d4:	89 d8                	mov    %ebx,%eax
  8032d6:	f7 f5                	div    %ebp
  8032d8:	89 cf                	mov    %ecx,%edi
  8032da:	89 fa                	mov    %edi,%edx
  8032dc:	83 c4 1c             	add    $0x1c,%esp
  8032df:	5b                   	pop    %ebx
  8032e0:	5e                   	pop    %esi
  8032e1:	5f                   	pop    %edi
  8032e2:	5d                   	pop    %ebp
  8032e3:	c3                   	ret    
  8032e4:	39 ce                	cmp    %ecx,%esi
  8032e6:	77 28                	ja     803310 <__udivdi3+0x7c>
  8032e8:	0f bd fe             	bsr    %esi,%edi
  8032eb:	83 f7 1f             	xor    $0x1f,%edi
  8032ee:	75 40                	jne    803330 <__udivdi3+0x9c>
  8032f0:	39 ce                	cmp    %ecx,%esi
  8032f2:	72 0a                	jb     8032fe <__udivdi3+0x6a>
  8032f4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8032f8:	0f 87 9e 00 00 00    	ja     80339c <__udivdi3+0x108>
  8032fe:	b8 01 00 00 00       	mov    $0x1,%eax
  803303:	89 fa                	mov    %edi,%edx
  803305:	83 c4 1c             	add    $0x1c,%esp
  803308:	5b                   	pop    %ebx
  803309:	5e                   	pop    %esi
  80330a:	5f                   	pop    %edi
  80330b:	5d                   	pop    %ebp
  80330c:	c3                   	ret    
  80330d:	8d 76 00             	lea    0x0(%esi),%esi
  803310:	31 ff                	xor    %edi,%edi
  803312:	31 c0                	xor    %eax,%eax
  803314:	89 fa                	mov    %edi,%edx
  803316:	83 c4 1c             	add    $0x1c,%esp
  803319:	5b                   	pop    %ebx
  80331a:	5e                   	pop    %esi
  80331b:	5f                   	pop    %edi
  80331c:	5d                   	pop    %ebp
  80331d:	c3                   	ret    
  80331e:	66 90                	xchg   %ax,%ax
  803320:	89 d8                	mov    %ebx,%eax
  803322:	f7 f7                	div    %edi
  803324:	31 ff                	xor    %edi,%edi
  803326:	89 fa                	mov    %edi,%edx
  803328:	83 c4 1c             	add    $0x1c,%esp
  80332b:	5b                   	pop    %ebx
  80332c:	5e                   	pop    %esi
  80332d:	5f                   	pop    %edi
  80332e:	5d                   	pop    %ebp
  80332f:	c3                   	ret    
  803330:	bd 20 00 00 00       	mov    $0x20,%ebp
  803335:	89 eb                	mov    %ebp,%ebx
  803337:	29 fb                	sub    %edi,%ebx
  803339:	89 f9                	mov    %edi,%ecx
  80333b:	d3 e6                	shl    %cl,%esi
  80333d:	89 c5                	mov    %eax,%ebp
  80333f:	88 d9                	mov    %bl,%cl
  803341:	d3 ed                	shr    %cl,%ebp
  803343:	89 e9                	mov    %ebp,%ecx
  803345:	09 f1                	or     %esi,%ecx
  803347:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80334b:	89 f9                	mov    %edi,%ecx
  80334d:	d3 e0                	shl    %cl,%eax
  80334f:	89 c5                	mov    %eax,%ebp
  803351:	89 d6                	mov    %edx,%esi
  803353:	88 d9                	mov    %bl,%cl
  803355:	d3 ee                	shr    %cl,%esi
  803357:	89 f9                	mov    %edi,%ecx
  803359:	d3 e2                	shl    %cl,%edx
  80335b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80335f:	88 d9                	mov    %bl,%cl
  803361:	d3 e8                	shr    %cl,%eax
  803363:	09 c2                	or     %eax,%edx
  803365:	89 d0                	mov    %edx,%eax
  803367:	89 f2                	mov    %esi,%edx
  803369:	f7 74 24 0c          	divl   0xc(%esp)
  80336d:	89 d6                	mov    %edx,%esi
  80336f:	89 c3                	mov    %eax,%ebx
  803371:	f7 e5                	mul    %ebp
  803373:	39 d6                	cmp    %edx,%esi
  803375:	72 19                	jb     803390 <__udivdi3+0xfc>
  803377:	74 0b                	je     803384 <__udivdi3+0xf0>
  803379:	89 d8                	mov    %ebx,%eax
  80337b:	31 ff                	xor    %edi,%edi
  80337d:	e9 58 ff ff ff       	jmp    8032da <__udivdi3+0x46>
  803382:	66 90                	xchg   %ax,%ax
  803384:	8b 54 24 08          	mov    0x8(%esp),%edx
  803388:	89 f9                	mov    %edi,%ecx
  80338a:	d3 e2                	shl    %cl,%edx
  80338c:	39 c2                	cmp    %eax,%edx
  80338e:	73 e9                	jae    803379 <__udivdi3+0xe5>
  803390:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803393:	31 ff                	xor    %edi,%edi
  803395:	e9 40 ff ff ff       	jmp    8032da <__udivdi3+0x46>
  80339a:	66 90                	xchg   %ax,%ax
  80339c:	31 c0                	xor    %eax,%eax
  80339e:	e9 37 ff ff ff       	jmp    8032da <__udivdi3+0x46>
  8033a3:	90                   	nop

008033a4 <__umoddi3>:
  8033a4:	55                   	push   %ebp
  8033a5:	57                   	push   %edi
  8033a6:	56                   	push   %esi
  8033a7:	53                   	push   %ebx
  8033a8:	83 ec 1c             	sub    $0x1c,%esp
  8033ab:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8033af:	8b 74 24 34          	mov    0x34(%esp),%esi
  8033b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8033b7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8033bb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8033bf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8033c3:	89 f3                	mov    %esi,%ebx
  8033c5:	89 fa                	mov    %edi,%edx
  8033c7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8033cb:	89 34 24             	mov    %esi,(%esp)
  8033ce:	85 c0                	test   %eax,%eax
  8033d0:	75 1a                	jne    8033ec <__umoddi3+0x48>
  8033d2:	39 f7                	cmp    %esi,%edi
  8033d4:	0f 86 a2 00 00 00    	jbe    80347c <__umoddi3+0xd8>
  8033da:	89 c8                	mov    %ecx,%eax
  8033dc:	89 f2                	mov    %esi,%edx
  8033de:	f7 f7                	div    %edi
  8033e0:	89 d0                	mov    %edx,%eax
  8033e2:	31 d2                	xor    %edx,%edx
  8033e4:	83 c4 1c             	add    $0x1c,%esp
  8033e7:	5b                   	pop    %ebx
  8033e8:	5e                   	pop    %esi
  8033e9:	5f                   	pop    %edi
  8033ea:	5d                   	pop    %ebp
  8033eb:	c3                   	ret    
  8033ec:	39 f0                	cmp    %esi,%eax
  8033ee:	0f 87 ac 00 00 00    	ja     8034a0 <__umoddi3+0xfc>
  8033f4:	0f bd e8             	bsr    %eax,%ebp
  8033f7:	83 f5 1f             	xor    $0x1f,%ebp
  8033fa:	0f 84 ac 00 00 00    	je     8034ac <__umoddi3+0x108>
  803400:	bf 20 00 00 00       	mov    $0x20,%edi
  803405:	29 ef                	sub    %ebp,%edi
  803407:	89 fe                	mov    %edi,%esi
  803409:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80340d:	89 e9                	mov    %ebp,%ecx
  80340f:	d3 e0                	shl    %cl,%eax
  803411:	89 d7                	mov    %edx,%edi
  803413:	89 f1                	mov    %esi,%ecx
  803415:	d3 ef                	shr    %cl,%edi
  803417:	09 c7                	or     %eax,%edi
  803419:	89 e9                	mov    %ebp,%ecx
  80341b:	d3 e2                	shl    %cl,%edx
  80341d:	89 14 24             	mov    %edx,(%esp)
  803420:	89 d8                	mov    %ebx,%eax
  803422:	d3 e0                	shl    %cl,%eax
  803424:	89 c2                	mov    %eax,%edx
  803426:	8b 44 24 08          	mov    0x8(%esp),%eax
  80342a:	d3 e0                	shl    %cl,%eax
  80342c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803430:	8b 44 24 08          	mov    0x8(%esp),%eax
  803434:	89 f1                	mov    %esi,%ecx
  803436:	d3 e8                	shr    %cl,%eax
  803438:	09 d0                	or     %edx,%eax
  80343a:	d3 eb                	shr    %cl,%ebx
  80343c:	89 da                	mov    %ebx,%edx
  80343e:	f7 f7                	div    %edi
  803440:	89 d3                	mov    %edx,%ebx
  803442:	f7 24 24             	mull   (%esp)
  803445:	89 c6                	mov    %eax,%esi
  803447:	89 d1                	mov    %edx,%ecx
  803449:	39 d3                	cmp    %edx,%ebx
  80344b:	0f 82 87 00 00 00    	jb     8034d8 <__umoddi3+0x134>
  803451:	0f 84 91 00 00 00    	je     8034e8 <__umoddi3+0x144>
  803457:	8b 54 24 04          	mov    0x4(%esp),%edx
  80345b:	29 f2                	sub    %esi,%edx
  80345d:	19 cb                	sbb    %ecx,%ebx
  80345f:	89 d8                	mov    %ebx,%eax
  803461:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803465:	d3 e0                	shl    %cl,%eax
  803467:	89 e9                	mov    %ebp,%ecx
  803469:	d3 ea                	shr    %cl,%edx
  80346b:	09 d0                	or     %edx,%eax
  80346d:	89 e9                	mov    %ebp,%ecx
  80346f:	d3 eb                	shr    %cl,%ebx
  803471:	89 da                	mov    %ebx,%edx
  803473:	83 c4 1c             	add    $0x1c,%esp
  803476:	5b                   	pop    %ebx
  803477:	5e                   	pop    %esi
  803478:	5f                   	pop    %edi
  803479:	5d                   	pop    %ebp
  80347a:	c3                   	ret    
  80347b:	90                   	nop
  80347c:	89 fd                	mov    %edi,%ebp
  80347e:	85 ff                	test   %edi,%edi
  803480:	75 0b                	jne    80348d <__umoddi3+0xe9>
  803482:	b8 01 00 00 00       	mov    $0x1,%eax
  803487:	31 d2                	xor    %edx,%edx
  803489:	f7 f7                	div    %edi
  80348b:	89 c5                	mov    %eax,%ebp
  80348d:	89 f0                	mov    %esi,%eax
  80348f:	31 d2                	xor    %edx,%edx
  803491:	f7 f5                	div    %ebp
  803493:	89 c8                	mov    %ecx,%eax
  803495:	f7 f5                	div    %ebp
  803497:	89 d0                	mov    %edx,%eax
  803499:	e9 44 ff ff ff       	jmp    8033e2 <__umoddi3+0x3e>
  80349e:	66 90                	xchg   %ax,%ax
  8034a0:	89 c8                	mov    %ecx,%eax
  8034a2:	89 f2                	mov    %esi,%edx
  8034a4:	83 c4 1c             	add    $0x1c,%esp
  8034a7:	5b                   	pop    %ebx
  8034a8:	5e                   	pop    %esi
  8034a9:	5f                   	pop    %edi
  8034aa:	5d                   	pop    %ebp
  8034ab:	c3                   	ret    
  8034ac:	3b 04 24             	cmp    (%esp),%eax
  8034af:	72 06                	jb     8034b7 <__umoddi3+0x113>
  8034b1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8034b5:	77 0f                	ja     8034c6 <__umoddi3+0x122>
  8034b7:	89 f2                	mov    %esi,%edx
  8034b9:	29 f9                	sub    %edi,%ecx
  8034bb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8034bf:	89 14 24             	mov    %edx,(%esp)
  8034c2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8034c6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8034ca:	8b 14 24             	mov    (%esp),%edx
  8034cd:	83 c4 1c             	add    $0x1c,%esp
  8034d0:	5b                   	pop    %ebx
  8034d1:	5e                   	pop    %esi
  8034d2:	5f                   	pop    %edi
  8034d3:	5d                   	pop    %ebp
  8034d4:	c3                   	ret    
  8034d5:	8d 76 00             	lea    0x0(%esi),%esi
  8034d8:	2b 04 24             	sub    (%esp),%eax
  8034db:	19 fa                	sbb    %edi,%edx
  8034dd:	89 d1                	mov    %edx,%ecx
  8034df:	89 c6                	mov    %eax,%esi
  8034e1:	e9 71 ff ff ff       	jmp    803457 <__umoddi3+0xb3>
  8034e6:	66 90                	xchg   %ax,%ax
  8034e8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8034ec:	72 ea                	jb     8034d8 <__umoddi3+0x134>
  8034ee:	89 d9                	mov    %ebx,%ecx
  8034f0:	e9 62 ff ff ff       	jmp    803457 <__umoddi3+0xb3>
