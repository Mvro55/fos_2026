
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
  80005e:	e8 9e 1f 00 00       	call   802001 <sys_lock_cons>
		{
			cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 a0 2e 80 00       	push   $0x802ea0
  80006b:	e8 15 0f 00 00       	call   800f85 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 a4 2e 80 00       	push   $0x802ea4
  80007b:	e8 05 0f 00 00       	call   800f85 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 c8 2e 80 00       	push   $0x802ec8
  80008b:	e8 f5 0e 00 00       	call   800f85 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 a4 2e 80 00       	push   $0x802ea4
  80009b:	e8 e5 0e 00 00       	call   800f85 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 a0 2e 80 00       	push   $0x802ea0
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
  8000d9:	68 ec 2e 80 00       	push   $0x802eec
  8000de:	e8 a2 0e 00 00       	call   800f85 <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 0e 2f 80 00       	push   $0x802f0e
  8000ee:	e8 92 0e 00 00       	call   800f85 <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8000f9:	83 c0 02             	add    $0x2,%eax
  8000fc:	83 f8 04             	cmp    $0x4,%eax
  8000ff:	77 16                	ja     800117 <_main+0xdf>
  800101:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 17 2f 80 00       	push   $0x802f17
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
  800129:	68 25 2f 80 00       	push   $0x802f25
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
  80014a:	68 33 2f 80 00       	push   $0x802f33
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
  80017a:	e8 9c 1e 00 00       	call   80201b <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  80017f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800182:	c1 e0 02             	shl    $0x2,%eax
  800185:	83 ec 0c             	sub    $0xc,%esp
  800188:	50                   	push   %eax
  800189:	e8 4f 1d 00 00       	call   801edd <malloc>
  80018e:	83 c4 10             	add    $0x10,%esp
  800191:	89 45 d8             	mov    %eax,-0x28(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  800194:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800197:	c1 e0 02             	shl    $0x2,%eax
  80019a:	83 ec 0c             	sub    $0xc,%esp
  80019d:	50                   	push   %eax
  80019e:	e8 3a 1d 00 00       	call   801edd <malloc>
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
  8001cc:	e8 0c 1d 00 00       	call   801edd <malloc>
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
  8001f0:	e8 e8 1c 00 00       	call   801edd <malloc>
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
  8002ac:	e8 50 1d 00 00       	call   802001 <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b1:	83 ec 0c             	sub    $0xc,%esp
  8002b4:	68 0e 2f 80 00       	push   $0x802f0e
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
  8002d9:	68 43 2f 80 00       	push   $0x802f43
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
  800301:	68 50 2f 80 00       	push   $0x802f50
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
  800329:	68 5d 2f 80 00       	push   $0x802f5d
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
  80034c:	e8 ca 1c 00 00       	call   80201b <sys_unlock_cons>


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
  8003dc:	68 6a 2f 80 00       	push   $0x802f6a
  8003e1:	68 87 00 00 00       	push   $0x87
  8003e6:	68 82 2f 80 00       	push   $0x802f82
  8003eb:	e8 c7 08 00 00       	call   800cb7 <_panic>

		sys_lock_cons();
  8003f0:	e8 0c 1c 00 00       	call   802001 <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003f5:	83 ec 0c             	sub    $0xc,%esp
  8003f8:	68 9e 2f 80 00       	push   $0x802f9e
  8003fd:	e8 83 0b 00 00       	call   800f85 <cprintf>
  800402:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800405:	e8 11 1c 00 00       	call   80201b <sys_unlock_cons>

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
  800428:	e8 de 1a 00 00       	call   801f0b <free>
  80042d:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800430:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800433:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80043d:	01 d0                	add    %edx,%eax
  80043f:	8b 00                	mov    (%eax),%eax
  800441:	83 ec 0c             	sub    $0xc,%esp
  800444:	50                   	push   %eax
  800445:	e8 c1 1a 00 00       	call   801f0b <free>
  80044a:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80044d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800450:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800457:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80045a:	01 d0                	add    %edx,%eax
  80045c:	8b 00                	mov    (%eax),%eax
  80045e:	83 ec 0c             	sub    $0xc,%esp
  800461:	50                   	push   %eax
  800462:	e8 a4 1a 00 00       	call   801f0b <free>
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
  80047b:	e8 8b 1a 00 00       	call   801f0b <free>
  800480:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800483:	83 ec 0c             	sub    $0xc,%esp
  800486:	ff 75 d4             	pushl  -0x2c(%ebp)
  800489:	e8 7d 1a 00 00       	call   801f0b <free>
  80048e:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800491:	83 ec 0c             	sub    $0xc,%esp
  800494:	ff 75 e0             	pushl  -0x20(%ebp)
  800497:	e8 6f 1a 00 00       	call   801f0b <free>
  80049c:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  80049f:	ff 45 e8             	incl   -0x18(%ebp)

		sys_lock_cons();
  8004a2:	e8 5a 1b 00 00       	call   802001 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  8004a7:	83 ec 0c             	sub    $0xc,%esp
  8004aa:	68 b7 2f 80 00       	push   $0x802fb7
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
  8004e4:	e8 32 1b 00 00       	call   80201b <sys_unlock_cons>

	} while (Chose == 'y');
  8004e9:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004ed:	0f 84 64 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004f3:	e8 89 1e 00 00       	call   802381 <inctst>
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
  800511:	e8 c7 19 00 00       	call   801edd <malloc>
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
  80053f:	e8 99 19 00 00       	call   801edd <malloc>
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
  80065f:	e8 79 18 00 00       	call   801edd <malloc>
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
  80068d:	e8 4b 18 00 00       	call   801edd <malloc>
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
  80073b:	e8 9d 17 00 00       	call   801edd <malloc>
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
  800769:	e8 6f 17 00 00       	call   801edd <malloc>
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
  800952:	68 d5 2f 80 00       	push   $0x802fd5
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
  80096d:	68 dc 2f 80 00       	push   $0x802fdc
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
  8009c3:	68 e0 2f 80 00       	push   $0x802fe0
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
  8009de:	68 dc 2f 80 00       	push   $0x802fdc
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
  800a0d:	e8 37 17 00 00       	call   802149 <sys_cputc>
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
  800a1e:	e8 c5 15 00 00       	call   801fe8 <sys_cgetc>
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
  800a47:	e8 2d 18 00 00       	call   802279 <sys_getenvindex>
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
  800ab8:	bb 67 31 80 00       	mov    $0x803167,%ebx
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
  800af0:	e8 84 19 00 00       	call   802479 <sys_utilities>
  800af5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800af8:	e8 04 15 00 00       	call   802001 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800afd:	83 ec 0c             	sub    $0xc,%esp
  800b00:	68 04 30 80 00       	push   $0x803004
  800b05:	e8 7b 04 00 00       	call   800f85 <cprintf>
  800b0a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800b0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800b10:	85 c0                	test   %eax,%eax
  800b12:	74 58                	je     800b6c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800b14:	e8 7e 19 00 00       	call   802497 <sys_get_optimal_num_faults>
  800b19:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b1c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b22:	bb cb 31 80 00       	mov    $0x8031cb,%ebx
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
  800b4f:	e8 25 19 00 00       	call   802479 <sys_utilities>
  800b54:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b57:	83 ec 08             	sub    $0x8,%esp
  800b5a:	ff 75 dc             	pushl  -0x24(%ebp)
  800b5d:	68 2c 30 80 00       	push   $0x80302c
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
  800b87:	68 50 30 80 00       	push   $0x803050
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
  800bb8:	68 7c 30 80 00       	push   $0x80307c
  800bbd:	e8 c3 03 00 00       	call   800f85 <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800bc5:	a1 20 40 80 00       	mov    0x804020,%eax
  800bca:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800bd0:	83 ec 08             	sub    $0x8,%esp
  800bd3:	50                   	push   %eax
  800bd4:	68 d9 30 80 00       	push   $0x8030d9
  800bd9:	e8 a7 03 00 00       	call   800f85 <cprintf>
  800bde:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800be1:	83 ec 0c             	sub    $0xc,%esp
  800be4:	68 f2 30 80 00       	push   $0x8030f2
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
  800c12:	68 0e 31 80 00       	push   $0x80310e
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
  800c2b:	68 1d 31 80 00       	push   $0x80311d
  800c30:	e8 50 03 00 00       	call   800f85 <cprintf>
  800c35:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c38:	a1 20 40 80 00       	mov    0x804020,%eax
  800c3d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800c43:	83 ec 08             	sub    $0x8,%esp
  800c46:	50                   	push   %eax
  800c47:	68 24 31 80 00       	push   $0x803124
  800c4c:	e8 34 03 00 00       	call   800f85 <cprintf>
  800c51:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c54:	a1 20 40 80 00       	mov    0x804020,%eax
  800c59:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800c5f:	83 ec 08             	sub    $0x8,%esp
  800c62:	50                   	push   %eax
  800c63:	68 44 31 80 00       	push   $0x803144
  800c68:	e8 18 03 00 00       	call   800f85 <cprintf>
  800c6d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c70:	83 ec 0c             	sub    $0xc,%esp
  800c73:	68 04 30 80 00       	push   $0x803004
  800c78:	e8 08 03 00 00       	call   800f85 <cprintf>
  800c7d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c80:	e8 96 13 00 00       	call   80201b <sys_unlock_cons>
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
  800c9e:	e8 a2 15 00 00       	call   802245 <sys_destroy_env>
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
  800caf:	e8 f7 15 00 00       	call   8022ab <sys_exit_env>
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
  800cd8:	68 30 32 80 00       	push   $0x803230
  800cdd:	e8 a3 02 00 00       	call   800f85 <cprintf>
  800ce2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800ce5:	a1 04 40 80 00       	mov    0x804004,%eax
  800cea:	83 ec 0c             	sub    $0xc,%esp
  800ced:	ff 75 0c             	pushl  0xc(%ebp)
  800cf0:	ff 75 08             	pushl  0x8(%ebp)
  800cf3:	50                   	push   %eax
  800cf4:	68 38 32 80 00       	push   $0x803238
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
  800d1a:	68 60 32 80 00       	push   $0x803260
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
  800d49:	68 64 32 80 00       	push   $0x803264
  800d4e:	6a 26                	push   $0x26
  800d50:	68 b0 32 80 00       	push   $0x8032b0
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
  800e1e:	68 bc 32 80 00       	push   $0x8032bc
  800e23:	6a 3a                	push   $0x3a
  800e25:	68 b0 32 80 00       	push   $0x8032b0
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
  800e91:	68 10 33 80 00       	push   $0x803310
  800e96:	6a 44                	push   $0x44
  800e98:	68 b0 32 80 00       	push   $0x8032b0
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
  800ef0:	e8 c8 10 00 00       	call   801fbd <sys_cputs>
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
  800f6e:	e8 4a 10 00 00       	call   801fbd <sys_cputs>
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
  800ffd:	e8 ff 0f 00 00       	call   802001 <sys_lock_cons>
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
  80101d:	e8 f9 0f 00 00       	call   80201b <sys_unlock_cons>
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
  801067:	e8 c4 1b 00 00       	call   802c30 <__udivdi3>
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
  8010b7:	e8 84 1c 00 00       	call   802d40 <__umoddi3>
  8010bc:	83 c4 10             	add    $0x10,%esp
  8010bf:	05 74 35 80 00       	add    $0x803574,%eax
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
  801212:	8b 04 85 98 35 80 00 	mov    0x803598(,%eax,4),%eax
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
  8012f3:	8b 34 9d e0 33 80 00 	mov    0x8033e0(,%ebx,4),%esi
  8012fa:	85 f6                	test   %esi,%esi
  8012fc:	75 19                	jne    801317 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8012fe:	53                   	push   %ebx
  8012ff:	68 85 35 80 00       	push   $0x803585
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
  801318:	68 8e 35 80 00       	push   $0x80358e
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
  801345:	be 91 35 80 00       	mov    $0x803591,%esi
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
  801e79:	e8 87 06 00 00       	call   802505 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e7e:	e8 31 05 00 00       	call   8023b4 <sys_get_uheap_strategy>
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
  801eac:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801eaf:	83 ec 04             	sub    $0x4,%esp
  801eb2:	68 08 37 80 00       	push   $0x803708
  801eb7:	6a 25                	push   $0x25
  801eb9:	68 39 37 80 00       	push   $0x803739
  801ebe:	e8 f4 ed ff ff       	call   800cb7 <_panic>

00801ec3 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801ec3:	55                   	push   %ebp
  801ec4:	89 e5                	mov    %esp,%ebp
  801ec6:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801ec9:	83 ec 04             	sub    $0x4,%esp
  801ecc:	68 48 37 80 00       	push   $0x803748
  801ed1:	6a 2f                	push   $0x2f
  801ed3:	68 39 37 80 00       	push   $0x803739
  801ed8:	e8 da ed ff ff       	call   800cb7 <_panic>

00801edd <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801edd:	55                   	push   %ebp
  801ede:	89 e5                	mov    %esp,%ebp
  801ee0:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ee3:	e8 82 ff ff ff       	call   801e6a <uheap_init>
	if (size == 0) return NULL ;
  801ee8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801eec:	75 07                	jne    801ef5 <malloc+0x18>
  801eee:	b8 00 00 00 00       	mov    $0x0,%eax
  801ef3:	eb 14                	jmp    801f09 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801ef5:	83 ec 04             	sub    $0x4,%esp
  801ef8:	68 7c 37 80 00       	push   $0x80377c
  801efd:	6a 43                	push   $0x43
  801eff:	68 39 37 80 00       	push   $0x803739
  801f04:	e8 ae ed ff ff       	call   800cb7 <_panic>
}
  801f09:	c9                   	leave  
  801f0a:	c3                   	ret    

00801f0b <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801f0b:	55                   	push   %ebp
  801f0c:	89 e5                	mov    %esp,%ebp
  801f0e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801f11:	83 ec 04             	sub    $0x4,%esp
  801f14:	68 a4 37 80 00       	push   $0x8037a4
  801f19:	6a 4e                	push   $0x4e
  801f1b:	68 39 37 80 00       	push   $0x803739
  801f20:	e8 92 ed ff ff       	call   800cb7 <_panic>

00801f25 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801f25:	55                   	push   %ebp
  801f26:	89 e5                	mov    %esp,%ebp
  801f28:	83 ec 18             	sub    $0x18,%esp
  801f2b:	8b 45 10             	mov    0x10(%ebp),%eax
  801f2e:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f31:	e8 34 ff ff ff       	call   801e6a <uheap_init>
	if (size == 0) return NULL ;
  801f36:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f3a:	75 07                	jne    801f43 <smalloc+0x1e>
  801f3c:	b8 00 00 00 00       	mov    $0x0,%eax
  801f41:	eb 14                	jmp    801f57 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801f43:	83 ec 04             	sub    $0x4,%esp
  801f46:	68 c8 37 80 00       	push   $0x8037c8
  801f4b:	6a 5f                	push   $0x5f
  801f4d:	68 39 37 80 00       	push   $0x803739
  801f52:	e8 60 ed ff ff       	call   800cb7 <_panic>
}
  801f57:	c9                   	leave  
  801f58:	c3                   	ret    

00801f59 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801f59:	55                   	push   %ebp
  801f5a:	89 e5                	mov    %esp,%ebp
  801f5c:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f5f:	e8 06 ff ff ff       	call   801e6a <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801f64:	83 ec 04             	sub    $0x4,%esp
  801f67:	68 f0 37 80 00       	push   $0x8037f0
  801f6c:	6a 6f                	push   $0x6f
  801f6e:	68 39 37 80 00       	push   $0x803739
  801f73:	e8 3f ed ff ff       	call   800cb7 <_panic>

00801f78 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801f78:	55                   	push   %ebp
  801f79:	89 e5                	mov    %esp,%ebp
  801f7b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801f7e:	83 ec 04             	sub    $0x4,%esp
  801f81:	68 14 38 80 00       	push   $0x803814
  801f86:	6a 7e                	push   $0x7e
  801f88:	68 39 37 80 00       	push   $0x803739
  801f8d:	e8 25 ed ff ff       	call   800cb7 <_panic>

00801f92 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801f92:	55                   	push   %ebp
  801f93:	89 e5                	mov    %esp,%ebp
  801f95:	57                   	push   %edi
  801f96:	56                   	push   %esi
  801f97:	53                   	push   %ebx
  801f98:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801f9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fa1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801fa4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801fa7:	8b 7d 18             	mov    0x18(%ebp),%edi
  801faa:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801fad:	cd 30                	int    $0x30
  801faf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801fb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fb5:	83 c4 10             	add    $0x10,%esp
  801fb8:	5b                   	pop    %ebx
  801fb9:	5e                   	pop    %esi
  801fba:	5f                   	pop    %edi
  801fbb:	5d                   	pop    %ebp
  801fbc:	c3                   	ret    

00801fbd <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801fbd:	55                   	push   %ebp
  801fbe:	89 e5                	mov    %esp,%ebp
  801fc0:	83 ec 04             	sub    $0x4,%esp
  801fc3:	8b 45 10             	mov    0x10(%ebp),%eax
  801fc6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801fc9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fcc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fd0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd3:	6a 00                	push   $0x0
  801fd5:	51                   	push   %ecx
  801fd6:	52                   	push   %edx
  801fd7:	ff 75 0c             	pushl  0xc(%ebp)
  801fda:	50                   	push   %eax
  801fdb:	6a 00                	push   $0x0
  801fdd:	e8 b0 ff ff ff       	call   801f92 <syscall>
  801fe2:	83 c4 18             	add    $0x18,%esp
}
  801fe5:	90                   	nop
  801fe6:	c9                   	leave  
  801fe7:	c3                   	ret    

00801fe8 <sys_cgetc>:

int
sys_cgetc(void)
{
  801fe8:	55                   	push   %ebp
  801fe9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801feb:	6a 00                	push   $0x0
  801fed:	6a 00                	push   $0x0
  801fef:	6a 00                	push   $0x0
  801ff1:	6a 00                	push   $0x0
  801ff3:	6a 00                	push   $0x0
  801ff5:	6a 02                	push   $0x2
  801ff7:	e8 96 ff ff ff       	call   801f92 <syscall>
  801ffc:	83 c4 18             	add    $0x18,%esp
}
  801fff:	c9                   	leave  
  802000:	c3                   	ret    

00802001 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802001:	55                   	push   %ebp
  802002:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802004:	6a 00                	push   $0x0
  802006:	6a 00                	push   $0x0
  802008:	6a 00                	push   $0x0
  80200a:	6a 00                	push   $0x0
  80200c:	6a 00                	push   $0x0
  80200e:	6a 03                	push   $0x3
  802010:	e8 7d ff ff ff       	call   801f92 <syscall>
  802015:	83 c4 18             	add    $0x18,%esp
}
  802018:	90                   	nop
  802019:	c9                   	leave  
  80201a:	c3                   	ret    

0080201b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80201b:	55                   	push   %ebp
  80201c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	6a 04                	push   $0x4
  80202a:	e8 63 ff ff ff       	call   801f92 <syscall>
  80202f:	83 c4 18             	add    $0x18,%esp
}
  802032:	90                   	nop
  802033:	c9                   	leave  
  802034:	c3                   	ret    

00802035 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802035:	55                   	push   %ebp
  802036:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802038:	8b 55 0c             	mov    0xc(%ebp),%edx
  80203b:	8b 45 08             	mov    0x8(%ebp),%eax
  80203e:	6a 00                	push   $0x0
  802040:	6a 00                	push   $0x0
  802042:	6a 00                	push   $0x0
  802044:	52                   	push   %edx
  802045:	50                   	push   %eax
  802046:	6a 08                	push   $0x8
  802048:	e8 45 ff ff ff       	call   801f92 <syscall>
  80204d:	83 c4 18             	add    $0x18,%esp
}
  802050:	c9                   	leave  
  802051:	c3                   	ret    

00802052 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802052:	55                   	push   %ebp
  802053:	89 e5                	mov    %esp,%ebp
  802055:	56                   	push   %esi
  802056:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802057:	8b 75 18             	mov    0x18(%ebp),%esi
  80205a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80205d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802060:	8b 55 0c             	mov    0xc(%ebp),%edx
  802063:	8b 45 08             	mov    0x8(%ebp),%eax
  802066:	56                   	push   %esi
  802067:	53                   	push   %ebx
  802068:	51                   	push   %ecx
  802069:	52                   	push   %edx
  80206a:	50                   	push   %eax
  80206b:	6a 09                	push   $0x9
  80206d:	e8 20 ff ff ff       	call   801f92 <syscall>
  802072:	83 c4 18             	add    $0x18,%esp
}
  802075:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802078:	5b                   	pop    %ebx
  802079:	5e                   	pop    %esi
  80207a:	5d                   	pop    %ebp
  80207b:	c3                   	ret    

0080207c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80207c:	55                   	push   %ebp
  80207d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 00                	push   $0x0
  802085:	6a 00                	push   $0x0
  802087:	ff 75 08             	pushl  0x8(%ebp)
  80208a:	6a 0a                	push   $0xa
  80208c:	e8 01 ff ff ff       	call   801f92 <syscall>
  802091:	83 c4 18             	add    $0x18,%esp
}
  802094:	c9                   	leave  
  802095:	c3                   	ret    

00802096 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802096:	55                   	push   %ebp
  802097:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802099:	6a 00                	push   $0x0
  80209b:	6a 00                	push   $0x0
  80209d:	6a 00                	push   $0x0
  80209f:	ff 75 0c             	pushl  0xc(%ebp)
  8020a2:	ff 75 08             	pushl  0x8(%ebp)
  8020a5:	6a 0b                	push   $0xb
  8020a7:	e8 e6 fe ff ff       	call   801f92 <syscall>
  8020ac:	83 c4 18             	add    $0x18,%esp
}
  8020af:	c9                   	leave  
  8020b0:	c3                   	ret    

008020b1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8020b1:	55                   	push   %ebp
  8020b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 00                	push   $0x0
  8020ba:	6a 00                	push   $0x0
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 0c                	push   $0xc
  8020c0:	e8 cd fe ff ff       	call   801f92 <syscall>
  8020c5:	83 c4 18             	add    $0x18,%esp
}
  8020c8:	c9                   	leave  
  8020c9:	c3                   	ret    

008020ca <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8020ca:	55                   	push   %ebp
  8020cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	6a 0d                	push   $0xd
  8020d9:	e8 b4 fe ff ff       	call   801f92 <syscall>
  8020de:	83 c4 18             	add    $0x18,%esp
}
  8020e1:	c9                   	leave  
  8020e2:	c3                   	ret    

008020e3 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8020e3:	55                   	push   %ebp
  8020e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8020e6:	6a 00                	push   $0x0
  8020e8:	6a 00                	push   $0x0
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 0e                	push   $0xe
  8020f2:	e8 9b fe ff ff       	call   801f92 <syscall>
  8020f7:	83 c4 18             	add    $0x18,%esp
}
  8020fa:	c9                   	leave  
  8020fb:	c3                   	ret    

008020fc <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8020fc:	55                   	push   %ebp
  8020fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8020ff:	6a 00                	push   $0x0
  802101:	6a 00                	push   $0x0
  802103:	6a 00                	push   $0x0
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	6a 0f                	push   $0xf
  80210b:	e8 82 fe ff ff       	call   801f92 <syscall>
  802110:	83 c4 18             	add    $0x18,%esp
}
  802113:	c9                   	leave  
  802114:	c3                   	ret    

00802115 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802115:	55                   	push   %ebp
  802116:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802118:	6a 00                	push   $0x0
  80211a:	6a 00                	push   $0x0
  80211c:	6a 00                	push   $0x0
  80211e:	6a 00                	push   $0x0
  802120:	ff 75 08             	pushl  0x8(%ebp)
  802123:	6a 10                	push   $0x10
  802125:	e8 68 fe ff ff       	call   801f92 <syscall>
  80212a:	83 c4 18             	add    $0x18,%esp
}
  80212d:	c9                   	leave  
  80212e:	c3                   	ret    

0080212f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80212f:	55                   	push   %ebp
  802130:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	6a 00                	push   $0x0
  802138:	6a 00                	push   $0x0
  80213a:	6a 00                	push   $0x0
  80213c:	6a 11                	push   $0x11
  80213e:	e8 4f fe ff ff       	call   801f92 <syscall>
  802143:	83 c4 18             	add    $0x18,%esp
}
  802146:	90                   	nop
  802147:	c9                   	leave  
  802148:	c3                   	ret    

00802149 <sys_cputc>:

void
sys_cputc(const char c)
{
  802149:	55                   	push   %ebp
  80214a:	89 e5                	mov    %esp,%ebp
  80214c:	83 ec 04             	sub    $0x4,%esp
  80214f:	8b 45 08             	mov    0x8(%ebp),%eax
  802152:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802155:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802159:	6a 00                	push   $0x0
  80215b:	6a 00                	push   $0x0
  80215d:	6a 00                	push   $0x0
  80215f:	6a 00                	push   $0x0
  802161:	50                   	push   %eax
  802162:	6a 01                	push   $0x1
  802164:	e8 29 fe ff ff       	call   801f92 <syscall>
  802169:	83 c4 18             	add    $0x18,%esp
}
  80216c:	90                   	nop
  80216d:	c9                   	leave  
  80216e:	c3                   	ret    

0080216f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80216f:	55                   	push   %ebp
  802170:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802172:	6a 00                	push   $0x0
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	6a 00                	push   $0x0
  80217a:	6a 00                	push   $0x0
  80217c:	6a 14                	push   $0x14
  80217e:	e8 0f fe ff ff       	call   801f92 <syscall>
  802183:	83 c4 18             	add    $0x18,%esp
}
  802186:	90                   	nop
  802187:	c9                   	leave  
  802188:	c3                   	ret    

00802189 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802189:	55                   	push   %ebp
  80218a:	89 e5                	mov    %esp,%ebp
  80218c:	83 ec 04             	sub    $0x4,%esp
  80218f:	8b 45 10             	mov    0x10(%ebp),%eax
  802192:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802195:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802198:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80219c:	8b 45 08             	mov    0x8(%ebp),%eax
  80219f:	6a 00                	push   $0x0
  8021a1:	51                   	push   %ecx
  8021a2:	52                   	push   %edx
  8021a3:	ff 75 0c             	pushl  0xc(%ebp)
  8021a6:	50                   	push   %eax
  8021a7:	6a 15                	push   $0x15
  8021a9:	e8 e4 fd ff ff       	call   801f92 <syscall>
  8021ae:	83 c4 18             	add    $0x18,%esp
}
  8021b1:	c9                   	leave  
  8021b2:	c3                   	ret    

008021b3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8021b3:	55                   	push   %ebp
  8021b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8021b6:	8b 55 10             	mov    0x10(%ebp),%edx
  8021b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021bc:	6a 00                	push   $0x0
  8021be:	6a 00                	push   $0x0
  8021c0:	52                   	push   %edx
  8021c1:	50                   	push   %eax
  8021c2:	ff 75 08             	pushl  0x8(%ebp)
  8021c5:	6a 16                	push   $0x16
  8021c7:	e8 c6 fd ff ff       	call   801f92 <syscall>
  8021cc:	83 c4 18             	add    $0x18,%esp
}
  8021cf:	c9                   	leave  
  8021d0:	c3                   	ret    

008021d1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8021d1:	55                   	push   %ebp
  8021d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8021d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8021da:	6a 00                	push   $0x0
  8021dc:	6a 00                	push   $0x0
  8021de:	6a 00                	push   $0x0
  8021e0:	52                   	push   %edx
  8021e1:	50                   	push   %eax
  8021e2:	6a 17                	push   $0x17
  8021e4:	e8 a9 fd ff ff       	call   801f92 <syscall>
  8021e9:	83 c4 18             	add    $0x18,%esp
}
  8021ec:	c9                   	leave  
  8021ed:	c3                   	ret    

008021ee <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8021ee:	55                   	push   %ebp
  8021ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8021f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f7:	6a 00                	push   $0x0
  8021f9:	6a 00                	push   $0x0
  8021fb:	6a 00                	push   $0x0
  8021fd:	52                   	push   %edx
  8021fe:	50                   	push   %eax
  8021ff:	6a 18                	push   $0x18
  802201:	e8 8c fd ff ff       	call   801f92 <syscall>
  802206:	83 c4 18             	add    $0x18,%esp
}
  802209:	c9                   	leave  
  80220a:	c3                   	ret    

0080220b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80220b:	55                   	push   %ebp
  80220c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80220e:	8b 45 08             	mov    0x8(%ebp),%eax
  802211:	6a 00                	push   $0x0
  802213:	ff 75 14             	pushl  0x14(%ebp)
  802216:	ff 75 10             	pushl  0x10(%ebp)
  802219:	ff 75 0c             	pushl  0xc(%ebp)
  80221c:	50                   	push   %eax
  80221d:	6a 19                	push   $0x19
  80221f:	e8 6e fd ff ff       	call   801f92 <syscall>
  802224:	83 c4 18             	add    $0x18,%esp
}
  802227:	c9                   	leave  
  802228:	c3                   	ret    

00802229 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802229:	55                   	push   %ebp
  80222a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80222c:	8b 45 08             	mov    0x8(%ebp),%eax
  80222f:	6a 00                	push   $0x0
  802231:	6a 00                	push   $0x0
  802233:	6a 00                	push   $0x0
  802235:	6a 00                	push   $0x0
  802237:	50                   	push   %eax
  802238:	6a 1a                	push   $0x1a
  80223a:	e8 53 fd ff ff       	call   801f92 <syscall>
  80223f:	83 c4 18             	add    $0x18,%esp
}
  802242:	90                   	nop
  802243:	c9                   	leave  
  802244:	c3                   	ret    

00802245 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802245:	55                   	push   %ebp
  802246:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802248:	8b 45 08             	mov    0x8(%ebp),%eax
  80224b:	6a 00                	push   $0x0
  80224d:	6a 00                	push   $0x0
  80224f:	6a 00                	push   $0x0
  802251:	6a 00                	push   $0x0
  802253:	50                   	push   %eax
  802254:	6a 1b                	push   $0x1b
  802256:	e8 37 fd ff ff       	call   801f92 <syscall>
  80225b:	83 c4 18             	add    $0x18,%esp
}
  80225e:	c9                   	leave  
  80225f:	c3                   	ret    

00802260 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802260:	55                   	push   %ebp
  802261:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802263:	6a 00                	push   $0x0
  802265:	6a 00                	push   $0x0
  802267:	6a 00                	push   $0x0
  802269:	6a 00                	push   $0x0
  80226b:	6a 00                	push   $0x0
  80226d:	6a 05                	push   $0x5
  80226f:	e8 1e fd ff ff       	call   801f92 <syscall>
  802274:	83 c4 18             	add    $0x18,%esp
}
  802277:	c9                   	leave  
  802278:	c3                   	ret    

00802279 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802279:	55                   	push   %ebp
  80227a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80227c:	6a 00                	push   $0x0
  80227e:	6a 00                	push   $0x0
  802280:	6a 00                	push   $0x0
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	6a 06                	push   $0x6
  802288:	e8 05 fd ff ff       	call   801f92 <syscall>
  80228d:	83 c4 18             	add    $0x18,%esp
}
  802290:	c9                   	leave  
  802291:	c3                   	ret    

00802292 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802292:	55                   	push   %ebp
  802293:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802295:	6a 00                	push   $0x0
  802297:	6a 00                	push   $0x0
  802299:	6a 00                	push   $0x0
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	6a 07                	push   $0x7
  8022a1:	e8 ec fc ff ff       	call   801f92 <syscall>
  8022a6:	83 c4 18             	add    $0x18,%esp
}
  8022a9:	c9                   	leave  
  8022aa:	c3                   	ret    

008022ab <sys_exit_env>:


void sys_exit_env(void)
{
  8022ab:	55                   	push   %ebp
  8022ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8022ae:	6a 00                	push   $0x0
  8022b0:	6a 00                	push   $0x0
  8022b2:	6a 00                	push   $0x0
  8022b4:	6a 00                	push   $0x0
  8022b6:	6a 00                	push   $0x0
  8022b8:	6a 1c                	push   $0x1c
  8022ba:	e8 d3 fc ff ff       	call   801f92 <syscall>
  8022bf:	83 c4 18             	add    $0x18,%esp
}
  8022c2:	90                   	nop
  8022c3:	c9                   	leave  
  8022c4:	c3                   	ret    

008022c5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8022c5:	55                   	push   %ebp
  8022c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8022c8:	6a 00                	push   $0x0
  8022ca:	6a 00                	push   $0x0
  8022cc:	ff 75 10             	pushl  0x10(%ebp)
  8022cf:	ff 75 0c             	pushl  0xc(%ebp)
  8022d2:	ff 75 08             	pushl  0x8(%ebp)
  8022d5:	6a 13                	push   $0x13
  8022d7:	e8 b6 fc ff ff       	call   801f92 <syscall>
  8022dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8022df:	90                   	nop
}
  8022e0:	c9                   	leave  
  8022e1:	c3                   	ret    

008022e2 <sys_rcr2>:
uint32 sys_rcr2()
{
  8022e2:	55                   	push   %ebp
  8022e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8022e5:	6a 00                	push   $0x0
  8022e7:	6a 00                	push   $0x0
  8022e9:	6a 00                	push   $0x0
  8022eb:	6a 00                	push   $0x0
  8022ed:	6a 00                	push   $0x0
  8022ef:	6a 1e                	push   $0x1e
  8022f1:	e8 9c fc ff ff       	call   801f92 <syscall>
  8022f6:	83 c4 18             	add    $0x18,%esp
}
  8022f9:	c9                   	leave  
  8022fa:	c3                   	ret    

008022fb <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8022fb:	55                   	push   %ebp
  8022fc:	89 e5                	mov    %esp,%ebp
  8022fe:	83 ec 04             	sub    $0x4,%esp
  802301:	8b 45 08             	mov    0x8(%ebp),%eax
  802304:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802307:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80230b:	6a 00                	push   $0x0
  80230d:	6a 00                	push   $0x0
  80230f:	6a 00                	push   $0x0
  802311:	6a 00                	push   $0x0
  802313:	50                   	push   %eax
  802314:	6a 1f                	push   $0x1f
  802316:	e8 77 fc ff ff       	call   801f92 <syscall>
  80231b:	83 c4 18             	add    $0x18,%esp
	return ;
  80231e:	90                   	nop
}
  80231f:	c9                   	leave  
  802320:	c3                   	ret    

00802321 <rsttst>:
void rsttst()
{
  802321:	55                   	push   %ebp
  802322:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802324:	6a 00                	push   $0x0
  802326:	6a 00                	push   $0x0
  802328:	6a 00                	push   $0x0
  80232a:	6a 00                	push   $0x0
  80232c:	6a 00                	push   $0x0
  80232e:	6a 21                	push   $0x21
  802330:	e8 5d fc ff ff       	call   801f92 <syscall>
  802335:	83 c4 18             	add    $0x18,%esp
	return ;
  802338:	90                   	nop
}
  802339:	c9                   	leave  
  80233a:	c3                   	ret    

0080233b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80233b:	55                   	push   %ebp
  80233c:	89 e5                	mov    %esp,%ebp
  80233e:	83 ec 04             	sub    $0x4,%esp
  802341:	8b 45 14             	mov    0x14(%ebp),%eax
  802344:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802347:	8b 55 18             	mov    0x18(%ebp),%edx
  80234a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80234e:	52                   	push   %edx
  80234f:	50                   	push   %eax
  802350:	ff 75 10             	pushl  0x10(%ebp)
  802353:	ff 75 0c             	pushl  0xc(%ebp)
  802356:	ff 75 08             	pushl  0x8(%ebp)
  802359:	6a 20                	push   $0x20
  80235b:	e8 32 fc ff ff       	call   801f92 <syscall>
  802360:	83 c4 18             	add    $0x18,%esp
	return ;
  802363:	90                   	nop
}
  802364:	c9                   	leave  
  802365:	c3                   	ret    

00802366 <chktst>:
void chktst(uint32 n)
{
  802366:	55                   	push   %ebp
  802367:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802369:	6a 00                	push   $0x0
  80236b:	6a 00                	push   $0x0
  80236d:	6a 00                	push   $0x0
  80236f:	6a 00                	push   $0x0
  802371:	ff 75 08             	pushl  0x8(%ebp)
  802374:	6a 22                	push   $0x22
  802376:	e8 17 fc ff ff       	call   801f92 <syscall>
  80237b:	83 c4 18             	add    $0x18,%esp
	return ;
  80237e:	90                   	nop
}
  80237f:	c9                   	leave  
  802380:	c3                   	ret    

00802381 <inctst>:

void inctst()
{
  802381:	55                   	push   %ebp
  802382:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802384:	6a 00                	push   $0x0
  802386:	6a 00                	push   $0x0
  802388:	6a 00                	push   $0x0
  80238a:	6a 00                	push   $0x0
  80238c:	6a 00                	push   $0x0
  80238e:	6a 23                	push   $0x23
  802390:	e8 fd fb ff ff       	call   801f92 <syscall>
  802395:	83 c4 18             	add    $0x18,%esp
	return ;
  802398:	90                   	nop
}
  802399:	c9                   	leave  
  80239a:	c3                   	ret    

0080239b <gettst>:
uint32 gettst()
{
  80239b:	55                   	push   %ebp
  80239c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80239e:	6a 00                	push   $0x0
  8023a0:	6a 00                	push   $0x0
  8023a2:	6a 00                	push   $0x0
  8023a4:	6a 00                	push   $0x0
  8023a6:	6a 00                	push   $0x0
  8023a8:	6a 24                	push   $0x24
  8023aa:	e8 e3 fb ff ff       	call   801f92 <syscall>
  8023af:	83 c4 18             	add    $0x18,%esp
}
  8023b2:	c9                   	leave  
  8023b3:	c3                   	ret    

008023b4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8023b4:	55                   	push   %ebp
  8023b5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 00                	push   $0x0
  8023bb:	6a 00                	push   $0x0
  8023bd:	6a 00                	push   $0x0
  8023bf:	6a 00                	push   $0x0
  8023c1:	6a 25                	push   $0x25
  8023c3:	e8 ca fb ff ff       	call   801f92 <syscall>
  8023c8:	83 c4 18             	add    $0x18,%esp
  8023cb:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8023d0:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8023d5:	c9                   	leave  
  8023d6:	c3                   	ret    

008023d7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8023d7:	55                   	push   %ebp
  8023d8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8023da:	8b 45 08             	mov    0x8(%ebp),%eax
  8023dd:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8023e2:	6a 00                	push   $0x0
  8023e4:	6a 00                	push   $0x0
  8023e6:	6a 00                	push   $0x0
  8023e8:	6a 00                	push   $0x0
  8023ea:	ff 75 08             	pushl  0x8(%ebp)
  8023ed:	6a 26                	push   $0x26
  8023ef:	e8 9e fb ff ff       	call   801f92 <syscall>
  8023f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8023f7:	90                   	nop
}
  8023f8:	c9                   	leave  
  8023f9:	c3                   	ret    

008023fa <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8023fa:	55                   	push   %ebp
  8023fb:	89 e5                	mov    %esp,%ebp
  8023fd:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8023fe:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802401:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802404:	8b 55 0c             	mov    0xc(%ebp),%edx
  802407:	8b 45 08             	mov    0x8(%ebp),%eax
  80240a:	6a 00                	push   $0x0
  80240c:	53                   	push   %ebx
  80240d:	51                   	push   %ecx
  80240e:	52                   	push   %edx
  80240f:	50                   	push   %eax
  802410:	6a 27                	push   $0x27
  802412:	e8 7b fb ff ff       	call   801f92 <syscall>
  802417:	83 c4 18             	add    $0x18,%esp
}
  80241a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80241d:	c9                   	leave  
  80241e:	c3                   	ret    

0080241f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80241f:	55                   	push   %ebp
  802420:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802422:	8b 55 0c             	mov    0xc(%ebp),%edx
  802425:	8b 45 08             	mov    0x8(%ebp),%eax
  802428:	6a 00                	push   $0x0
  80242a:	6a 00                	push   $0x0
  80242c:	6a 00                	push   $0x0
  80242e:	52                   	push   %edx
  80242f:	50                   	push   %eax
  802430:	6a 28                	push   $0x28
  802432:	e8 5b fb ff ff       	call   801f92 <syscall>
  802437:	83 c4 18             	add    $0x18,%esp
}
  80243a:	c9                   	leave  
  80243b:	c3                   	ret    

0080243c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80243c:	55                   	push   %ebp
  80243d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80243f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802442:	8b 55 0c             	mov    0xc(%ebp),%edx
  802445:	8b 45 08             	mov    0x8(%ebp),%eax
  802448:	6a 00                	push   $0x0
  80244a:	51                   	push   %ecx
  80244b:	ff 75 10             	pushl  0x10(%ebp)
  80244e:	52                   	push   %edx
  80244f:	50                   	push   %eax
  802450:	6a 29                	push   $0x29
  802452:	e8 3b fb ff ff       	call   801f92 <syscall>
  802457:	83 c4 18             	add    $0x18,%esp
}
  80245a:	c9                   	leave  
  80245b:	c3                   	ret    

0080245c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80245c:	55                   	push   %ebp
  80245d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80245f:	6a 00                	push   $0x0
  802461:	6a 00                	push   $0x0
  802463:	ff 75 10             	pushl  0x10(%ebp)
  802466:	ff 75 0c             	pushl  0xc(%ebp)
  802469:	ff 75 08             	pushl  0x8(%ebp)
  80246c:	6a 12                	push   $0x12
  80246e:	e8 1f fb ff ff       	call   801f92 <syscall>
  802473:	83 c4 18             	add    $0x18,%esp
	return ;
  802476:	90                   	nop
}
  802477:	c9                   	leave  
  802478:	c3                   	ret    

00802479 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802479:	55                   	push   %ebp
  80247a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80247c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80247f:	8b 45 08             	mov    0x8(%ebp),%eax
  802482:	6a 00                	push   $0x0
  802484:	6a 00                	push   $0x0
  802486:	6a 00                	push   $0x0
  802488:	52                   	push   %edx
  802489:	50                   	push   %eax
  80248a:	6a 2a                	push   $0x2a
  80248c:	e8 01 fb ff ff       	call   801f92 <syscall>
  802491:	83 c4 18             	add    $0x18,%esp
	return;
  802494:	90                   	nop
}
  802495:	c9                   	leave  
  802496:	c3                   	ret    

00802497 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802497:	55                   	push   %ebp
  802498:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80249a:	6a 00                	push   $0x0
  80249c:	6a 00                	push   $0x0
  80249e:	6a 00                	push   $0x0
  8024a0:	6a 00                	push   $0x0
  8024a2:	6a 00                	push   $0x0
  8024a4:	6a 2b                	push   $0x2b
  8024a6:	e8 e7 fa ff ff       	call   801f92 <syscall>
  8024ab:	83 c4 18             	add    $0x18,%esp
}
  8024ae:	c9                   	leave  
  8024af:	c3                   	ret    

008024b0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8024b0:	55                   	push   %ebp
  8024b1:	89 e5                	mov    %esp,%ebp
  8024b3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8024b6:	83 ec 04             	sub    $0x4,%esp
  8024b9:	68 38 38 80 00       	push   $0x803838
  8024be:	68 0a 01 00 00       	push   $0x10a
  8024c3:	68 48 38 80 00       	push   $0x803848
  8024c8:	e8 ea e7 ff ff       	call   800cb7 <_panic>

008024cd <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8024cd:	55                   	push   %ebp
  8024ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8024d0:	6a 00                	push   $0x0
  8024d2:	6a 00                	push   $0x0
  8024d4:	6a 00                	push   $0x0
  8024d6:	ff 75 0c             	pushl  0xc(%ebp)
  8024d9:	ff 75 08             	pushl  0x8(%ebp)
  8024dc:	6a 33                	push   $0x33
  8024de:	e8 af fa ff ff       	call   801f92 <syscall>
  8024e3:	83 c4 18             	add    $0x18,%esp
	return;
  8024e6:	90                   	nop
}
  8024e7:	c9                   	leave  
  8024e8:	c3                   	ret    

008024e9 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8024e9:	55                   	push   %ebp
  8024ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8024ec:	6a 00                	push   $0x0
  8024ee:	6a 00                	push   $0x0
  8024f0:	6a 00                	push   $0x0
  8024f2:	ff 75 0c             	pushl  0xc(%ebp)
  8024f5:	ff 75 08             	pushl  0x8(%ebp)
  8024f8:	6a 34                	push   $0x34
  8024fa:	e8 93 fa ff ff       	call   801f92 <syscall>
  8024ff:	83 c4 18             	add    $0x18,%esp
	return ;
  802502:	90                   	nop
}
  802503:	c9                   	leave  
  802504:	c3                   	ret    

00802505 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802505:	55                   	push   %ebp
  802506:	89 e5                	mov    %esp,%ebp
  802508:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80250b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802512:	eb 36                	jmp    80254a <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802514:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802517:	c1 e0 04             	shl    $0x4,%eax
  80251a:	05 60 40 80 00       	add    $0x804060,%eax
  80251f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802525:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802528:	c1 e0 04             	shl    $0x4,%eax
  80252b:	05 64 40 80 00       	add    $0x804064,%eax
  802530:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802536:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802539:	c1 e0 04             	shl    $0x4,%eax
  80253c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802541:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802547:	ff 45 fc             	incl   -0x4(%ebp)
  80254a:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80254e:	7e c4                	jle    802514 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802550:	90                   	nop
  802551:	c9                   	leave  
  802552:	c3                   	ret    

00802553 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802553:	55                   	push   %ebp
  802554:	89 e5                	mov    %esp,%ebp
  802556:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802559:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802560:	eb 24                	jmp    802586 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802562:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802565:	c1 e0 04             	shl    $0x4,%eax
  802568:	05 6c 40 80 00       	add    $0x80406c,%eax
  80256d:	8b 00                	mov    (%eax),%eax
  80256f:	83 ec 04             	sub    $0x4,%esp
  802572:	50                   	push   %eax
  802573:	ff 75 f4             	pushl  -0xc(%ebp)
  802576:	68 58 38 80 00       	push   $0x803858
  80257b:	e8 05 ea ff ff       	call   800f85 <cprintf>
  802580:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802583:	ff 45 f4             	incl   -0xc(%ebp)
  802586:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80258a:	7e d6                	jle    802562 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80258c:	90                   	nop
  80258d:	c9                   	leave  
  80258e:	c3                   	ret    

0080258f <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80258f:	55                   	push   %ebp
  802590:	89 e5                	mov    %esp,%ebp
  802592:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802595:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802599:	75 07                	jne    8025a2 <get_block_size+0x13>
			return 0;
  80259b:	b8 00 00 00 00       	mov    $0x0,%eax
  8025a0:	eb 1c                	jmp    8025be <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8025a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a5:	83 e8 0a             	sub    $0xa,%eax
  8025a8:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8025ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8025ae:	8a 00                	mov    (%eax),%al
  8025b0:	0f b6 c0             	movzbl %al,%eax
  8025b3:	ba 01 00 00 00       	mov    $0x1,%edx
  8025b8:	88 c1                	mov    %al,%cl
  8025ba:	d3 e2                	shl    %cl,%edx
  8025bc:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  8025be:	c9                   	leave  
  8025bf:	c3                   	ret    

008025c0 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8025c0:	55                   	push   %ebp
  8025c1:	89 e5                	mov    %esp,%ebp
  8025c3:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8025c6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8025ca:	75 0a                	jne    8025d6 <alloc_block+0x16>
			return NULL;
  8025cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8025d1:	e9 b7 02 00 00       	jmp    80288d <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8025d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d9:	83 c0 0a             	add    $0xa,%eax
  8025dc:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8025df:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8025e6:	eb 03                	jmp    8025eb <alloc_block+0x2b>
		{
			target_level++;
  8025e8:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8025eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025ee:	ba 01 00 00 00       	mov    $0x1,%edx
  8025f3:	88 c1                	mov    %al,%cl
  8025f5:	d3 e2                	shl    %cl,%edx
  8025f7:	89 d0                	mov    %edx,%eax
  8025f9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8025fc:	72 ea                	jb     8025e8 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8025fe:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802602:	7e 0a                	jle    80260e <alloc_block+0x4e>
			return NULL;
  802604:	b8 00 00 00 00       	mov    $0x0,%eax
  802609:	e9 7f 02 00 00       	jmp    80288d <alloc_block+0x2cd>

		int current_level = target_level;
  80260e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802611:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802614:	eb 03                	jmp    802619 <alloc_block+0x59>
		{
			current_level++;
  802616:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802619:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80261d:	7f 11                	jg     802630 <alloc_block+0x70>
  80261f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802622:	c1 e0 04             	shl    $0x4,%eax
  802625:	05 60 40 80 00       	add    $0x804060,%eax
  80262a:	8b 00                	mov    (%eax),%eax
  80262c:	85 c0                	test   %eax,%eax
  80262e:	74 e6                	je     802616 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802630:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802634:	0f 8e 94 00 00 00    	jle    8026ce <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  80263a:	e8 6a f8 ff ff       	call   801ea9 <create_buddy_space>
  80263f:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802642:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802646:	75 0a                	jne    802652 <alloc_block+0x92>
				return NULL;
  802648:	b8 00 00 00 00       	mov    $0x0,%eax
  80264d:	e9 3b 02 00 00       	jmp    80288d <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802652:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802655:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802658:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80265b:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  80265e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802661:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802665:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802669:	75 14                	jne    80267f <alloc_block+0xbf>
  80266b:	83 ec 04             	sub    $0x4,%esp
  80266e:	68 68 38 80 00       	push   $0x803868
  802673:	6a 5b                	push   $0x5b
  802675:	68 8b 38 80 00       	push   $0x80388b
  80267a:	e8 38 e6 ff ff       	call   800cb7 <_panic>
  80267f:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802685:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802688:	89 50 02             	mov    %edx,0x2(%eax)
  80268b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80268e:	8b 40 02             	mov    0x2(%eax),%eax
  802691:	85 c0                	test   %eax,%eax
  802693:	74 0d                	je     8026a2 <alloc_block+0xe2>
  802695:	a1 10 41 80 00       	mov    0x804110,%eax
  80269a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80269d:	89 50 06             	mov    %edx,0x6(%eax)
  8026a0:	eb 08                	jmp    8026aa <alloc_block+0xea>
  8026a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026a5:	a3 14 41 80 00       	mov    %eax,0x804114
  8026aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026ad:	a3 10 41 80 00       	mov    %eax,0x804110
  8026b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026b5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026bc:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8026c1:	40                   	inc    %eax
  8026c2:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8026c7:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8026ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026d1:	c1 e0 04             	shl    $0x4,%eax
  8026d4:	05 60 40 80 00       	add    $0x804060,%eax
  8026d9:	8b 00                	mov    (%eax),%eax
  8026db:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8026de:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026e2:	75 14                	jne    8026f8 <alloc_block+0x138>
  8026e4:	83 ec 04             	sub    $0x4,%esp
  8026e7:	68 a3 38 80 00       	push   $0x8038a3
  8026ec:	6a 60                	push   $0x60
  8026ee:	68 8b 38 80 00       	push   $0x80388b
  8026f3:	e8 bf e5 ff ff       	call   800cb7 <_panic>
  8026f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026fb:	8b 40 02             	mov    0x2(%eax),%eax
  8026fe:	85 c0                	test   %eax,%eax
  802700:	74 11                	je     802713 <alloc_block+0x153>
  802702:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802705:	8b 40 02             	mov    0x2(%eax),%eax
  802708:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80270b:	8b 52 06             	mov    0x6(%edx),%edx
  80270e:	89 50 06             	mov    %edx,0x6(%eax)
  802711:	eb 14                	jmp    802727 <alloc_block+0x167>
  802713:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802716:	8b 40 06             	mov    0x6(%eax),%eax
  802719:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80271c:	c1 e2 04             	shl    $0x4,%edx
  80271f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802725:	89 02                	mov    %eax,(%edx)
  802727:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80272a:	8b 40 06             	mov    0x6(%eax),%eax
  80272d:	85 c0                	test   %eax,%eax
  80272f:	74 11                	je     802742 <alloc_block+0x182>
  802731:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802734:	8b 40 06             	mov    0x6(%eax),%eax
  802737:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80273a:	8b 52 02             	mov    0x2(%edx),%edx
  80273d:	89 50 02             	mov    %edx,0x2(%eax)
  802740:	eb 14                	jmp    802756 <alloc_block+0x196>
  802742:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802745:	8b 40 02             	mov    0x2(%eax),%eax
  802748:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80274b:	c1 e2 04             	shl    $0x4,%edx
  80274e:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802754:	89 02                	mov    %eax,(%edx)
  802756:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802759:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802760:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802763:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80276a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80276d:	c1 e0 04             	shl    $0x4,%eax
  802770:	05 6c 40 80 00       	add    $0x80406c,%eax
  802775:	8b 00                	mov    (%eax),%eax
  802777:	8d 50 ff             	lea    -0x1(%eax),%edx
  80277a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80277d:	c1 e0 04             	shl    $0x4,%eax
  802780:	05 6c 40 80 00       	add    $0x80406c,%eax
  802785:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802787:	e9 de 00 00 00       	jmp    80286a <alloc_block+0x2aa>
		{
			current_level--;
  80278c:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  80278f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802792:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802795:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802798:	ba 01 00 00 00       	mov    $0x1,%edx
  80279d:	88 c1                	mov    %al,%cl
  80279f:	d3 e2                	shl    %cl,%edx
  8027a1:	89 d0                	mov    %edx,%eax
  8027a3:	89 c2                	mov    %eax,%edx
  8027a5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027a8:	01 d0                	add    %edx,%eax
  8027aa:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8027ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8027b0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8027b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b6:	88 c2                	mov    %al,%dl
  8027b8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8027bb:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  8027bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8027c0:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  8027c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c7:	88 c2                	mov    %al,%dl
  8027c9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027cc:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8027ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027d1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8027d5:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8027d9:	75 14                	jne    8027ef <alloc_block+0x22f>
  8027db:	83 ec 04             	sub    $0x4,%esp
  8027de:	68 68 38 80 00       	push   $0x803868
  8027e3:	6a 70                	push   $0x70
  8027e5:	68 8b 38 80 00       	push   $0x80388b
  8027ea:	e8 c8 e4 ff ff       	call   800cb7 <_panic>
  8027ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027f2:	c1 e0 04             	shl    $0x4,%eax
  8027f5:	05 60 40 80 00       	add    $0x804060,%eax
  8027fa:	8b 10                	mov    (%eax),%edx
  8027fc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027ff:	89 50 02             	mov    %edx,0x2(%eax)
  802802:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802805:	8b 40 02             	mov    0x2(%eax),%eax
  802808:	85 c0                	test   %eax,%eax
  80280a:	74 15                	je     802821 <alloc_block+0x261>
  80280c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80280f:	c1 e0 04             	shl    $0x4,%eax
  802812:	05 60 40 80 00       	add    $0x804060,%eax
  802817:	8b 00                	mov    (%eax),%eax
  802819:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80281c:	89 50 06             	mov    %edx,0x6(%eax)
  80281f:	eb 11                	jmp    802832 <alloc_block+0x272>
  802821:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802824:	c1 e0 04             	shl    $0x4,%eax
  802827:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80282d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802830:	89 02                	mov    %eax,(%edx)
  802832:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802835:	c1 e0 04             	shl    $0x4,%eax
  802838:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80283e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802841:	89 02                	mov    %eax,(%edx)
  802843:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802846:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80284d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802850:	c1 e0 04             	shl    $0x4,%eax
  802853:	05 6c 40 80 00       	add    $0x80406c,%eax
  802858:	8b 00                	mov    (%eax),%eax
  80285a:	8d 50 01             	lea    0x1(%eax),%edx
  80285d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802860:	c1 e0 04             	shl    $0x4,%eax
  802863:	05 6c 40 80 00       	add    $0x80406c,%eax
  802868:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  80286a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80286d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802870:	0f 8f 16 ff ff ff    	jg     80278c <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802876:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802879:	88 c2                	mov    %al,%dl
  80287b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80287e:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802880:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802883:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802887:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80288a:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  80288d:	c9                   	leave  
  80288e:	c3                   	ret    

0080288f <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80288f:	55                   	push   %ebp
  802890:	89 e5                	mov    %esp,%ebp
  802892:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802895:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802899:	0f 84 6e 03 00 00    	je     802c0d <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80289f:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a2:	83 e8 0a             	sub    $0xa,%eax
  8028a5:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  8028a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ab:	8a 40 01             	mov    0x1(%eax),%al
  8028ae:	84 c0                	test   %al,%al
  8028b0:	0f 85 5a 03 00 00    	jne    802c10 <free_block+0x381>
			return;

		int current_level = block->level;
  8028b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b9:	8a 00                	mov    (%eax),%al
  8028bb:	0f b6 c0             	movzbl %al,%eax
  8028be:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  8028c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c4:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8028c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028cb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8028ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028d1:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8028d4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028d7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8028dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8028df:	e9 34 01 00 00       	jmp    802a18 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8028e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028e7:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8028ea:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8028ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f0:	ba 01 00 00 00       	mov    $0x1,%edx
  8028f5:	88 c1                	mov    %al,%cl
  8028f7:	d3 e2                	shl    %cl,%edx
  8028f9:	89 d0                	mov    %edx,%eax
  8028fb:	33 45 e0             	xor    -0x20(%ebp),%eax
  8028fe:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802901:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802904:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802907:	01 d0                	add    %edx,%eax
  802909:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  80290c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290f:	05 00 10 00 00       	add    $0x1000,%eax
  802914:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802917:	0f 86 07 01 00 00    	jbe    802a24 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80291d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802920:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802923:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802926:	8a 40 01             	mov    0x1(%eax),%al
  802929:	84 c0                	test   %al,%al
  80292b:	0f 84 f4 00 00 00    	je     802a25 <free_block+0x196>
  802931:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802934:	8a 00                	mov    (%eax),%al
  802936:	0f b6 c0             	movzbl %al,%eax
  802939:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80293c:	0f 85 e3 00 00 00    	jne    802a25 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802942:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802946:	75 17                	jne    80295f <free_block+0xd0>
  802948:	83 ec 04             	sub    $0x4,%esp
  80294b:	68 a3 38 80 00       	push   $0x8038a3
  802950:	68 9f 00 00 00       	push   $0x9f
  802955:	68 8b 38 80 00       	push   $0x80388b
  80295a:	e8 58 e3 ff ff       	call   800cb7 <_panic>
  80295f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802962:	8b 40 02             	mov    0x2(%eax),%eax
  802965:	85 c0                	test   %eax,%eax
  802967:	74 11                	je     80297a <free_block+0xeb>
  802969:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80296c:	8b 40 02             	mov    0x2(%eax),%eax
  80296f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802972:	8b 52 06             	mov    0x6(%edx),%edx
  802975:	89 50 06             	mov    %edx,0x6(%eax)
  802978:	eb 14                	jmp    80298e <free_block+0xff>
  80297a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80297d:	8b 40 06             	mov    0x6(%eax),%eax
  802980:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802983:	c1 e2 04             	shl    $0x4,%edx
  802986:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80298c:	89 02                	mov    %eax,(%edx)
  80298e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802991:	8b 40 06             	mov    0x6(%eax),%eax
  802994:	85 c0                	test   %eax,%eax
  802996:	74 11                	je     8029a9 <free_block+0x11a>
  802998:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80299b:	8b 40 06             	mov    0x6(%eax),%eax
  80299e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8029a1:	8b 52 02             	mov    0x2(%edx),%edx
  8029a4:	89 50 02             	mov    %edx,0x2(%eax)
  8029a7:	eb 14                	jmp    8029bd <free_block+0x12e>
  8029a9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029ac:	8b 40 02             	mov    0x2(%eax),%eax
  8029af:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8029b2:	c1 e2 04             	shl    $0x4,%edx
  8029b5:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8029bb:	89 02                	mov    %eax,(%edx)
  8029bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029c0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029ca:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d4:	c1 e0 04             	shl    $0x4,%eax
  8029d7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029dc:	8b 00                	mov    (%eax),%eax
  8029de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e4:	c1 e0 04             	shl    $0x4,%eax
  8029e7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029ec:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8029ee:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8029f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f4:	39 c2                	cmp    %eax,%edx
  8029f6:	73 06                	jae    8029fe <free_block+0x16f>
				{
					block = buddy;
  8029f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8029fe:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802a01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a04:	88 c2                	mov    %al,%dl
  802a06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a09:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802a0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a0e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802a12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a15:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802a18:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802a1c:	0f 8e c2 fe ff ff    	jle    8028e4 <free_block+0x55>
  802a22:	eb 01                	jmp    802a25 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802a24:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802a25:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a29:	0f 85 44 01 00 00    	jne    802b73 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802a2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a32:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802a35:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a38:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a3b:	80 f4 08             	xor    $0x8,%ah
  802a3e:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802a41:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a44:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a47:	01 d0                	add    %edx,%eax
  802a49:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802a4c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a4f:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802a52:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a55:	8a 40 01             	mov    0x1(%eax),%al
  802a58:	84 c0                	test   %al,%al
  802a5a:	0f 84 a9 00 00 00    	je     802b09 <free_block+0x27a>
  802a60:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a63:	8a 00                	mov    (%eax),%al
  802a65:	3c 0b                	cmp    $0xb,%al
  802a67:	0f 85 9c 00 00 00    	jne    802b09 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802a6d:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802a71:	75 17                	jne    802a8a <free_block+0x1fb>
  802a73:	83 ec 04             	sub    $0x4,%esp
  802a76:	68 a3 38 80 00       	push   $0x8038a3
  802a7b:	68 bb 00 00 00       	push   $0xbb
  802a80:	68 8b 38 80 00       	push   $0x80388b
  802a85:	e8 2d e2 ff ff       	call   800cb7 <_panic>
  802a8a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a8d:	8b 40 02             	mov    0x2(%eax),%eax
  802a90:	85 c0                	test   %eax,%eax
  802a92:	74 11                	je     802aa5 <free_block+0x216>
  802a94:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a97:	8b 40 02             	mov    0x2(%eax),%eax
  802a9a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802a9d:	8b 52 06             	mov    0x6(%edx),%edx
  802aa0:	89 50 06             	mov    %edx,0x6(%eax)
  802aa3:	eb 0b                	jmp    802ab0 <free_block+0x221>
  802aa5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802aa8:	8b 40 06             	mov    0x6(%eax),%eax
  802aab:	a3 14 41 80 00       	mov    %eax,0x804114
  802ab0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ab3:	8b 40 06             	mov    0x6(%eax),%eax
  802ab6:	85 c0                	test   %eax,%eax
  802ab8:	74 11                	je     802acb <free_block+0x23c>
  802aba:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802abd:	8b 40 06             	mov    0x6(%eax),%eax
  802ac0:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802ac3:	8b 52 02             	mov    0x2(%edx),%edx
  802ac6:	89 50 02             	mov    %edx,0x2(%eax)
  802ac9:	eb 0b                	jmp    802ad6 <free_block+0x247>
  802acb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ace:	8b 40 02             	mov    0x2(%eax),%eax
  802ad1:	a3 10 41 80 00       	mov    %eax,0x804110
  802ad6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ad9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ae0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ae3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aea:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802aef:	48                   	dec    %eax
  802af0:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802af5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802af8:	83 ec 0c             	sub    $0xc,%esp
  802afb:	50                   	push   %eax
  802afc:	e8 c2 f3 ff ff       	call   801ec3 <delete_buddy_space>
  802b01:	83 c4 10             	add    $0x10,%esp
  802b04:	e9 08 01 00 00       	jmp    802c11 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802b09:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802b0d:	75 17                	jne    802b26 <free_block+0x297>
  802b0f:	83 ec 04             	sub    $0x4,%esp
  802b12:	68 c4 38 80 00       	push   $0x8038c4
  802b17:	68 c0 00 00 00       	push   $0xc0
  802b1c:	68 8b 38 80 00       	push   $0x80388b
  802b21:	e8 91 e1 ff ff       	call   800cb7 <_panic>
  802b26:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802b2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b2f:	89 50 06             	mov    %edx,0x6(%eax)
  802b32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b35:	8b 40 06             	mov    0x6(%eax),%eax
  802b38:	85 c0                	test   %eax,%eax
  802b3a:	74 0d                	je     802b49 <free_block+0x2ba>
  802b3c:	a1 14 41 80 00       	mov    0x804114,%eax
  802b41:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b44:	89 50 02             	mov    %edx,0x2(%eax)
  802b47:	eb 08                	jmp    802b51 <free_block+0x2c2>
  802b49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b4c:	a3 10 41 80 00       	mov    %eax,0x804110
  802b51:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b54:	a3 14 41 80 00       	mov    %eax,0x804114
  802b59:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b5c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b63:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802b68:	40                   	inc    %eax
  802b69:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802b6e:	e9 9e 00 00 00       	jmp    802c11 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802b73:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802b77:	75 17                	jne    802b90 <free_block+0x301>
  802b79:	83 ec 04             	sub    $0x4,%esp
  802b7c:	68 c4 38 80 00       	push   $0x8038c4
  802b81:	68 c5 00 00 00       	push   $0xc5
  802b86:	68 8b 38 80 00       	push   $0x80388b
  802b8b:	e8 27 e1 ff ff       	call   800cb7 <_panic>
  802b90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b93:	c1 e0 04             	shl    $0x4,%eax
  802b96:	05 64 40 80 00       	add    $0x804064,%eax
  802b9b:	8b 10                	mov    (%eax),%edx
  802b9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ba0:	89 50 06             	mov    %edx,0x6(%eax)
  802ba3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ba6:	8b 40 06             	mov    0x6(%eax),%eax
  802ba9:	85 c0                	test   %eax,%eax
  802bab:	74 15                	je     802bc2 <free_block+0x333>
  802bad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb0:	c1 e0 04             	shl    $0x4,%eax
  802bb3:	05 64 40 80 00       	add    $0x804064,%eax
  802bb8:	8b 00                	mov    (%eax),%eax
  802bba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bbd:	89 50 02             	mov    %edx,0x2(%eax)
  802bc0:	eb 11                	jmp    802bd3 <free_block+0x344>
  802bc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc5:	c1 e0 04             	shl    $0x4,%eax
  802bc8:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bd1:	89 02                	mov    %eax,(%edx)
  802bd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd6:	c1 e0 04             	shl    $0x4,%eax
  802bd9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bdf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802be2:	89 02                	mov    %eax,(%edx)
  802be4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802be7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bf1:	c1 e0 04             	shl    $0x4,%eax
  802bf4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bf9:	8b 00                	mov    (%eax),%eax
  802bfb:	8d 50 01             	lea    0x1(%eax),%edx
  802bfe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c01:	c1 e0 04             	shl    $0x4,%eax
  802c04:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c09:	89 10                	mov    %edx,(%eax)
  802c0b:	eb 04                	jmp    802c11 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802c0d:	90                   	nop
  802c0e:	eb 01                	jmp    802c11 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802c10:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802c11:	c9                   	leave  
  802c12:	c3                   	ret    

00802c13 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802c13:	55                   	push   %ebp
  802c14:	89 e5                	mov    %esp,%ebp
  802c16:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802c19:	83 ec 04             	sub    $0x4,%esp
  802c1c:	68 e8 38 80 00       	push   $0x8038e8
  802c21:	68 d6 00 00 00       	push   $0xd6
  802c26:	68 8b 38 80 00       	push   $0x80388b
  802c2b:	e8 87 e0 ff ff       	call   800cb7 <_panic>

00802c30 <__udivdi3>:
  802c30:	55                   	push   %ebp
  802c31:	57                   	push   %edi
  802c32:	56                   	push   %esi
  802c33:	53                   	push   %ebx
  802c34:	83 ec 1c             	sub    $0x1c,%esp
  802c37:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802c3b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802c3f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802c43:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802c47:	89 ca                	mov    %ecx,%edx
  802c49:	89 f8                	mov    %edi,%eax
  802c4b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802c4f:	85 f6                	test   %esi,%esi
  802c51:	75 2d                	jne    802c80 <__udivdi3+0x50>
  802c53:	39 cf                	cmp    %ecx,%edi
  802c55:	77 65                	ja     802cbc <__udivdi3+0x8c>
  802c57:	89 fd                	mov    %edi,%ebp
  802c59:	85 ff                	test   %edi,%edi
  802c5b:	75 0b                	jne    802c68 <__udivdi3+0x38>
  802c5d:	b8 01 00 00 00       	mov    $0x1,%eax
  802c62:	31 d2                	xor    %edx,%edx
  802c64:	f7 f7                	div    %edi
  802c66:	89 c5                	mov    %eax,%ebp
  802c68:	31 d2                	xor    %edx,%edx
  802c6a:	89 c8                	mov    %ecx,%eax
  802c6c:	f7 f5                	div    %ebp
  802c6e:	89 c1                	mov    %eax,%ecx
  802c70:	89 d8                	mov    %ebx,%eax
  802c72:	f7 f5                	div    %ebp
  802c74:	89 cf                	mov    %ecx,%edi
  802c76:	89 fa                	mov    %edi,%edx
  802c78:	83 c4 1c             	add    $0x1c,%esp
  802c7b:	5b                   	pop    %ebx
  802c7c:	5e                   	pop    %esi
  802c7d:	5f                   	pop    %edi
  802c7e:	5d                   	pop    %ebp
  802c7f:	c3                   	ret    
  802c80:	39 ce                	cmp    %ecx,%esi
  802c82:	77 28                	ja     802cac <__udivdi3+0x7c>
  802c84:	0f bd fe             	bsr    %esi,%edi
  802c87:	83 f7 1f             	xor    $0x1f,%edi
  802c8a:	75 40                	jne    802ccc <__udivdi3+0x9c>
  802c8c:	39 ce                	cmp    %ecx,%esi
  802c8e:	72 0a                	jb     802c9a <__udivdi3+0x6a>
  802c90:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802c94:	0f 87 9e 00 00 00    	ja     802d38 <__udivdi3+0x108>
  802c9a:	b8 01 00 00 00       	mov    $0x1,%eax
  802c9f:	89 fa                	mov    %edi,%edx
  802ca1:	83 c4 1c             	add    $0x1c,%esp
  802ca4:	5b                   	pop    %ebx
  802ca5:	5e                   	pop    %esi
  802ca6:	5f                   	pop    %edi
  802ca7:	5d                   	pop    %ebp
  802ca8:	c3                   	ret    
  802ca9:	8d 76 00             	lea    0x0(%esi),%esi
  802cac:	31 ff                	xor    %edi,%edi
  802cae:	31 c0                	xor    %eax,%eax
  802cb0:	89 fa                	mov    %edi,%edx
  802cb2:	83 c4 1c             	add    $0x1c,%esp
  802cb5:	5b                   	pop    %ebx
  802cb6:	5e                   	pop    %esi
  802cb7:	5f                   	pop    %edi
  802cb8:	5d                   	pop    %ebp
  802cb9:	c3                   	ret    
  802cba:	66 90                	xchg   %ax,%ax
  802cbc:	89 d8                	mov    %ebx,%eax
  802cbe:	f7 f7                	div    %edi
  802cc0:	31 ff                	xor    %edi,%edi
  802cc2:	89 fa                	mov    %edi,%edx
  802cc4:	83 c4 1c             	add    $0x1c,%esp
  802cc7:	5b                   	pop    %ebx
  802cc8:	5e                   	pop    %esi
  802cc9:	5f                   	pop    %edi
  802cca:	5d                   	pop    %ebp
  802ccb:	c3                   	ret    
  802ccc:	bd 20 00 00 00       	mov    $0x20,%ebp
  802cd1:	89 eb                	mov    %ebp,%ebx
  802cd3:	29 fb                	sub    %edi,%ebx
  802cd5:	89 f9                	mov    %edi,%ecx
  802cd7:	d3 e6                	shl    %cl,%esi
  802cd9:	89 c5                	mov    %eax,%ebp
  802cdb:	88 d9                	mov    %bl,%cl
  802cdd:	d3 ed                	shr    %cl,%ebp
  802cdf:	89 e9                	mov    %ebp,%ecx
  802ce1:	09 f1                	or     %esi,%ecx
  802ce3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802ce7:	89 f9                	mov    %edi,%ecx
  802ce9:	d3 e0                	shl    %cl,%eax
  802ceb:	89 c5                	mov    %eax,%ebp
  802ced:	89 d6                	mov    %edx,%esi
  802cef:	88 d9                	mov    %bl,%cl
  802cf1:	d3 ee                	shr    %cl,%esi
  802cf3:	89 f9                	mov    %edi,%ecx
  802cf5:	d3 e2                	shl    %cl,%edx
  802cf7:	8b 44 24 08          	mov    0x8(%esp),%eax
  802cfb:	88 d9                	mov    %bl,%cl
  802cfd:	d3 e8                	shr    %cl,%eax
  802cff:	09 c2                	or     %eax,%edx
  802d01:	89 d0                	mov    %edx,%eax
  802d03:	89 f2                	mov    %esi,%edx
  802d05:	f7 74 24 0c          	divl   0xc(%esp)
  802d09:	89 d6                	mov    %edx,%esi
  802d0b:	89 c3                	mov    %eax,%ebx
  802d0d:	f7 e5                	mul    %ebp
  802d0f:	39 d6                	cmp    %edx,%esi
  802d11:	72 19                	jb     802d2c <__udivdi3+0xfc>
  802d13:	74 0b                	je     802d20 <__udivdi3+0xf0>
  802d15:	89 d8                	mov    %ebx,%eax
  802d17:	31 ff                	xor    %edi,%edi
  802d19:	e9 58 ff ff ff       	jmp    802c76 <__udivdi3+0x46>
  802d1e:	66 90                	xchg   %ax,%ax
  802d20:	8b 54 24 08          	mov    0x8(%esp),%edx
  802d24:	89 f9                	mov    %edi,%ecx
  802d26:	d3 e2                	shl    %cl,%edx
  802d28:	39 c2                	cmp    %eax,%edx
  802d2a:	73 e9                	jae    802d15 <__udivdi3+0xe5>
  802d2c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802d2f:	31 ff                	xor    %edi,%edi
  802d31:	e9 40 ff ff ff       	jmp    802c76 <__udivdi3+0x46>
  802d36:	66 90                	xchg   %ax,%ax
  802d38:	31 c0                	xor    %eax,%eax
  802d3a:	e9 37 ff ff ff       	jmp    802c76 <__udivdi3+0x46>
  802d3f:	90                   	nop

00802d40 <__umoddi3>:
  802d40:	55                   	push   %ebp
  802d41:	57                   	push   %edi
  802d42:	56                   	push   %esi
  802d43:	53                   	push   %ebx
  802d44:	83 ec 1c             	sub    $0x1c,%esp
  802d47:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802d4b:	8b 74 24 34          	mov    0x34(%esp),%esi
  802d4f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802d53:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802d57:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802d5b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802d5f:	89 f3                	mov    %esi,%ebx
  802d61:	89 fa                	mov    %edi,%edx
  802d63:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802d67:	89 34 24             	mov    %esi,(%esp)
  802d6a:	85 c0                	test   %eax,%eax
  802d6c:	75 1a                	jne    802d88 <__umoddi3+0x48>
  802d6e:	39 f7                	cmp    %esi,%edi
  802d70:	0f 86 a2 00 00 00    	jbe    802e18 <__umoddi3+0xd8>
  802d76:	89 c8                	mov    %ecx,%eax
  802d78:	89 f2                	mov    %esi,%edx
  802d7a:	f7 f7                	div    %edi
  802d7c:	89 d0                	mov    %edx,%eax
  802d7e:	31 d2                	xor    %edx,%edx
  802d80:	83 c4 1c             	add    $0x1c,%esp
  802d83:	5b                   	pop    %ebx
  802d84:	5e                   	pop    %esi
  802d85:	5f                   	pop    %edi
  802d86:	5d                   	pop    %ebp
  802d87:	c3                   	ret    
  802d88:	39 f0                	cmp    %esi,%eax
  802d8a:	0f 87 ac 00 00 00    	ja     802e3c <__umoddi3+0xfc>
  802d90:	0f bd e8             	bsr    %eax,%ebp
  802d93:	83 f5 1f             	xor    $0x1f,%ebp
  802d96:	0f 84 ac 00 00 00    	je     802e48 <__umoddi3+0x108>
  802d9c:	bf 20 00 00 00       	mov    $0x20,%edi
  802da1:	29 ef                	sub    %ebp,%edi
  802da3:	89 fe                	mov    %edi,%esi
  802da5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802da9:	89 e9                	mov    %ebp,%ecx
  802dab:	d3 e0                	shl    %cl,%eax
  802dad:	89 d7                	mov    %edx,%edi
  802daf:	89 f1                	mov    %esi,%ecx
  802db1:	d3 ef                	shr    %cl,%edi
  802db3:	09 c7                	or     %eax,%edi
  802db5:	89 e9                	mov    %ebp,%ecx
  802db7:	d3 e2                	shl    %cl,%edx
  802db9:	89 14 24             	mov    %edx,(%esp)
  802dbc:	89 d8                	mov    %ebx,%eax
  802dbe:	d3 e0                	shl    %cl,%eax
  802dc0:	89 c2                	mov    %eax,%edx
  802dc2:	8b 44 24 08          	mov    0x8(%esp),%eax
  802dc6:	d3 e0                	shl    %cl,%eax
  802dc8:	89 44 24 04          	mov    %eax,0x4(%esp)
  802dcc:	8b 44 24 08          	mov    0x8(%esp),%eax
  802dd0:	89 f1                	mov    %esi,%ecx
  802dd2:	d3 e8                	shr    %cl,%eax
  802dd4:	09 d0                	or     %edx,%eax
  802dd6:	d3 eb                	shr    %cl,%ebx
  802dd8:	89 da                	mov    %ebx,%edx
  802dda:	f7 f7                	div    %edi
  802ddc:	89 d3                	mov    %edx,%ebx
  802dde:	f7 24 24             	mull   (%esp)
  802de1:	89 c6                	mov    %eax,%esi
  802de3:	89 d1                	mov    %edx,%ecx
  802de5:	39 d3                	cmp    %edx,%ebx
  802de7:	0f 82 87 00 00 00    	jb     802e74 <__umoddi3+0x134>
  802ded:	0f 84 91 00 00 00    	je     802e84 <__umoddi3+0x144>
  802df3:	8b 54 24 04          	mov    0x4(%esp),%edx
  802df7:	29 f2                	sub    %esi,%edx
  802df9:	19 cb                	sbb    %ecx,%ebx
  802dfb:	89 d8                	mov    %ebx,%eax
  802dfd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802e01:	d3 e0                	shl    %cl,%eax
  802e03:	89 e9                	mov    %ebp,%ecx
  802e05:	d3 ea                	shr    %cl,%edx
  802e07:	09 d0                	or     %edx,%eax
  802e09:	89 e9                	mov    %ebp,%ecx
  802e0b:	d3 eb                	shr    %cl,%ebx
  802e0d:	89 da                	mov    %ebx,%edx
  802e0f:	83 c4 1c             	add    $0x1c,%esp
  802e12:	5b                   	pop    %ebx
  802e13:	5e                   	pop    %esi
  802e14:	5f                   	pop    %edi
  802e15:	5d                   	pop    %ebp
  802e16:	c3                   	ret    
  802e17:	90                   	nop
  802e18:	89 fd                	mov    %edi,%ebp
  802e1a:	85 ff                	test   %edi,%edi
  802e1c:	75 0b                	jne    802e29 <__umoddi3+0xe9>
  802e1e:	b8 01 00 00 00       	mov    $0x1,%eax
  802e23:	31 d2                	xor    %edx,%edx
  802e25:	f7 f7                	div    %edi
  802e27:	89 c5                	mov    %eax,%ebp
  802e29:	89 f0                	mov    %esi,%eax
  802e2b:	31 d2                	xor    %edx,%edx
  802e2d:	f7 f5                	div    %ebp
  802e2f:	89 c8                	mov    %ecx,%eax
  802e31:	f7 f5                	div    %ebp
  802e33:	89 d0                	mov    %edx,%eax
  802e35:	e9 44 ff ff ff       	jmp    802d7e <__umoddi3+0x3e>
  802e3a:	66 90                	xchg   %ax,%ax
  802e3c:	89 c8                	mov    %ecx,%eax
  802e3e:	89 f2                	mov    %esi,%edx
  802e40:	83 c4 1c             	add    $0x1c,%esp
  802e43:	5b                   	pop    %ebx
  802e44:	5e                   	pop    %esi
  802e45:	5f                   	pop    %edi
  802e46:	5d                   	pop    %ebp
  802e47:	c3                   	ret    
  802e48:	3b 04 24             	cmp    (%esp),%eax
  802e4b:	72 06                	jb     802e53 <__umoddi3+0x113>
  802e4d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802e51:	77 0f                	ja     802e62 <__umoddi3+0x122>
  802e53:	89 f2                	mov    %esi,%edx
  802e55:	29 f9                	sub    %edi,%ecx
  802e57:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802e5b:	89 14 24             	mov    %edx,(%esp)
  802e5e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e62:	8b 44 24 04          	mov    0x4(%esp),%eax
  802e66:	8b 14 24             	mov    (%esp),%edx
  802e69:	83 c4 1c             	add    $0x1c,%esp
  802e6c:	5b                   	pop    %ebx
  802e6d:	5e                   	pop    %esi
  802e6e:	5f                   	pop    %edi
  802e6f:	5d                   	pop    %ebp
  802e70:	c3                   	ret    
  802e71:	8d 76 00             	lea    0x0(%esi),%esi
  802e74:	2b 04 24             	sub    (%esp),%eax
  802e77:	19 fa                	sbb    %edi,%edx
  802e79:	89 d1                	mov    %edx,%ecx
  802e7b:	89 c6                	mov    %eax,%esi
  802e7d:	e9 71 ff ff ff       	jmp    802df3 <__umoddi3+0xb3>
  802e82:	66 90                	xchg   %ax,%ax
  802e84:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802e88:	72 ea                	jb     802e74 <__umoddi3+0x134>
  802e8a:	89 d9                	mov    %ebx,%ecx
  802e8c:	e9 62 ff ff ff       	jmp    802df3 <__umoddi3+0xb3>
