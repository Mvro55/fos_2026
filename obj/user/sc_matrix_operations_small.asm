
obj/user/sc_matrix_operations_small:     file format elf32-i386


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
  800031:	e8 e9 09 00 00       	call   800a1f <libmain>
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
  800049:	c7 45 d8 03 00 00 00 	movl   $0x3,-0x28(%ebp)
	int NumOfRep = 0;
  800050:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	do
	{
		val = 0;
  800057:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		NumOfElements = 3;
  80005e:	c7 45 d8 03 00 00 00 	movl   $0x3,-0x28(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  800065:	e8 ee 23 00 00       	call   802458 <sys_lock_cons>
		{
			cprintf("\n");
  80006a:	83 ec 0c             	sub    $0xc,%esp
  80006d:	68 e0 34 80 00       	push   $0x8034e0
  800072:	e8 04 0d 00 00       	call   800d7b <cprintf>
  800077:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007a:	83 ec 0c             	sub    $0xc,%esp
  80007d:	68 e4 34 80 00       	push   $0x8034e4
  800082:	e8 f4 0c 00 00       	call   800d7b <cprintf>
  800087:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  80008a:	83 ec 0c             	sub    $0xc,%esp
  80008d:	68 08 35 80 00       	push   $0x803508
  800092:	e8 e4 0c 00 00       	call   800d7b <cprintf>
  800097:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80009a:	83 ec 0c             	sub    $0xc,%esp
  80009d:	68 e4 34 80 00       	push   $0x8034e4
  8000a2:	e8 d4 0c 00 00       	call   800d7b <cprintf>
  8000a7:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000aa:	83 ec 0c             	sub    $0xc,%esp
  8000ad:	68 e0 34 80 00       	push   $0x8034e0
  8000b2:	e8 c4 0c 00 00       	call   800d7b <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

			//readline("Enter the number of elements: ", Line);
			//NumOfElements = strtol(Line, NULL, 10) ;
			int NumOfElements = 600 ;						//Add & Sub
  8000ba:	c7 45 e8 58 02 00 00 	movl   $0x258,-0x18(%ebp)
			if (NumOfRep % 3 == 2) 	NumOfElements = 40 ;	//Mul
  8000c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000c4:	b9 03 00 00 00       	mov    $0x3,%ecx
  8000c9:	99                   	cltd   
  8000ca:	f7 f9                	idiv   %ecx
  8000cc:	89 d0                	mov    %edx,%eax
  8000ce:	83 f8 02             	cmp    $0x2,%eax
  8000d1:	75 07                	jne    8000da <_main+0xa2>
  8000d3:	c7 45 e8 28 00 00 00 	movl   $0x28,-0x18(%ebp)
			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000da:	83 ec 08             	sub    $0x8,%esp
  8000dd:	ff 75 e8             	pushl  -0x18(%ebp)
  8000e0:	68 2c 35 80 00       	push   $0x80352c
  8000e5:	e8 91 0c 00 00       	call   800d7b <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 4e 35 80 00       	push   $0x80354e
  8000f5:	e8 81 0c 00 00       	call   800d7b <cprintf>
  8000fa:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800100:	83 c0 02             	add    $0x2,%eax
  800103:	83 f8 04             	cmp    $0x4,%eax
  800106:	77 16                	ja     80011e <_main+0xe6>
  800108:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  80010c:	83 ec 0c             	sub    $0xc,%esp
  80010f:	68 57 35 80 00       	push   $0x803557
  800114:	e8 62 0c 00 00       	call   800d7b <cprintf>
  800119:	83 c4 10             	add    $0x10,%esp
  80011c:	eb 40                	jmp    80015e <_main+0x126>
				else if (NumOfRep/3 == 1) 	{ Chose = 'b'; cprintf("b) Identical\n");}
  80011e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800121:	83 e8 03             	sub    $0x3,%eax
  800124:	83 f8 02             	cmp    $0x2,%eax
  800127:	77 16                	ja     80013f <_main+0x107>
  800129:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  80012d:	83 ec 0c             	sub    $0xc,%esp
  800130:	68 65 35 80 00       	push   $0x803565
  800135:	e8 41 0c 00 00       	call   800d7b <cprintf>
  80013a:	83 c4 10             	add    $0x10,%esp
  80013d:	eb 1f                	jmp    80015e <_main+0x126>
				else if (NumOfRep/3 == 2) 	{ Chose = 'c'; cprintf("c) Semi random\n");}
  80013f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800142:	83 e8 06             	sub    $0x6,%eax
  800145:	83 f8 02             	cmp    $0x2,%eax
  800148:	77 14                	ja     80015e <_main+0x126>
  80014a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  80014e:	83 ec 0c             	sub    $0xc,%esp
  800151:	68 73 35 80 00       	push   $0x803573
  800156:	e8 20 0c 00 00       	call   800d7b <cprintf>
  80015b:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80015e:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800162:	74 10                	je     800174 <_main+0x13c>
  800164:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800168:	74 0a                	je     800174 <_main+0x13c>
  80016a:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80016e:	0f 85 79 ff ff ff    	jne    8000ed <_main+0xb5>

			if (Chose == 'b')
  800174:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800178:	75 07                	jne    800181 <_main+0x149>
			{
				//			readline("Enter the value to be initialized: ", Line);
				//			val = strtol(Line, NULL, 10) ;
				val = 1;
  80017a:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
			}
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  800181:	e8 ec 22 00 00       	call   802472 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  800186:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800189:	c1 e0 02             	shl    $0x2,%eax
  80018c:	83 ec 0c             	sub    $0xc,%esp
  80018f:	50                   	push   %eax
  800190:	e8 6f 1c 00 00       	call   801e04 <malloc>
  800195:	83 c4 10             	add    $0x10,%esp
  800198:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	c1 e0 02             	shl    $0x2,%eax
  8001a1:	83 ec 0c             	sub    $0xc,%esp
  8001a4:	50                   	push   %eax
  8001a5:	e8 5a 1c 00 00       	call   801e04 <malloc>
  8001aa:	83 c4 10             	add    $0x10,%esp
  8001ad:	89 45 d0             	mov    %eax,-0x30(%ebp)

		for (int i = 0; i < NumOfElements; ++i)
  8001b0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001b7:	eb 4b                	jmp    800204 <_main+0x1cc>
		{
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
  8001b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001bc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8001c6:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001c9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001cc:	c1 e0 02             	shl    $0x2,%eax
  8001cf:	83 ec 0c             	sub    $0xc,%esp
  8001d2:	50                   	push   %eax
  8001d3:	e8 2c 1c 00 00       	call   801e04 <malloc>
  8001d8:	83 c4 10             	add    $0x10,%esp
  8001db:	89 03                	mov    %eax,(%ebx)
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
  8001dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001e7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8001ea:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001ed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001f0:	c1 e0 02             	shl    $0x2,%eax
  8001f3:	83 ec 0c             	sub    $0xc,%esp
  8001f6:	50                   	push   %eax
  8001f7:	e8 08 1c 00 00       	call   801e04 <malloc>
  8001fc:	83 c4 10             	add    $0x10,%esp
  8001ff:	89 03                	mov    %eax,(%ebx)
		sys_unlock_cons();

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
		int **M2 = malloc(sizeof(int) * NumOfElements) ;

		for (int i = 0; i < NumOfElements; ++i)
  800201:	ff 45 e4             	incl   -0x1c(%ebp)
  800204:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800207:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80020a:	7c ad                	jl     8001b9 <_main+0x181>
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
		}

		int  i ;
		switch (Chose)
  80020c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800210:	83 f8 62             	cmp    $0x62,%eax
  800213:	74 2e                	je     800243 <_main+0x20b>
  800215:	83 f8 63             	cmp    $0x63,%eax
  800218:	74 53                	je     80026d <_main+0x235>
  80021a:	83 f8 61             	cmp    $0x61,%eax
  80021d:	75 72                	jne    800291 <_main+0x259>
		{
		case 'a':
			InitializeAscending(M1, NumOfElements);
  80021f:	83 ec 08             	sub    $0x8,%esp
  800222:	ff 75 d8             	pushl  -0x28(%ebp)
  800225:	ff 75 d4             	pushl  -0x2c(%ebp)
  800228:	e8 bf 05 00 00       	call   8007ec <InitializeAscending>
  80022d:	83 c4 10             	add    $0x10,%esp
			InitializeAscending(M2, NumOfElements);
  800230:	83 ec 08             	sub    $0x8,%esp
  800233:	ff 75 d8             	pushl  -0x28(%ebp)
  800236:	ff 75 d0             	pushl  -0x30(%ebp)
  800239:	e8 ae 05 00 00       	call   8007ec <InitializeAscending>
  80023e:	83 c4 10             	add    $0x10,%esp
			break ;
  800241:	eb 70                	jmp    8002b3 <_main+0x27b>
		case 'b':
			InitializeIdentical(M1, NumOfElements, val);
  800243:	83 ec 04             	sub    $0x4,%esp
  800246:	ff 75 f0             	pushl  -0x10(%ebp)
  800249:	ff 75 d8             	pushl  -0x28(%ebp)
  80024c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80024f:	e8 e7 05 00 00       	call   80083b <InitializeIdentical>
  800254:	83 c4 10             	add    $0x10,%esp
			InitializeIdentical(M2, NumOfElements, val);
  800257:	83 ec 04             	sub    $0x4,%esp
  80025a:	ff 75 f0             	pushl  -0x10(%ebp)
  80025d:	ff 75 d8             	pushl  -0x28(%ebp)
  800260:	ff 75 d0             	pushl  -0x30(%ebp)
  800263:	e8 d3 05 00 00       	call   80083b <InitializeIdentical>
  800268:	83 c4 10             	add    $0x10,%esp
			break ;
  80026b:	eb 46                	jmp    8002b3 <_main+0x27b>
		case 'c':
			InitializeSemiRandom(M1, NumOfElements);
  80026d:	83 ec 08             	sub    $0x8,%esp
  800270:	ff 75 d8             	pushl  -0x28(%ebp)
  800273:	ff 75 d4             	pushl  -0x2c(%ebp)
  800276:	e8 0f 06 00 00       	call   80088a <InitializeSemiRandom>
  80027b:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  80027e:	83 ec 08             	sub    $0x8,%esp
  800281:	ff 75 d8             	pushl  -0x28(%ebp)
  800284:	ff 75 d0             	pushl  -0x30(%ebp)
  800287:	e8 fe 05 00 00       	call   80088a <InitializeSemiRandom>
  80028c:	83 c4 10             	add    $0x10,%esp
			//PrintElements(M1, NumOfElements);
			break ;
  80028f:	eb 22                	jmp    8002b3 <_main+0x27b>
		default:
			InitializeSemiRandom(M1, NumOfElements);
  800291:	83 ec 08             	sub    $0x8,%esp
  800294:	ff 75 d8             	pushl  -0x28(%ebp)
  800297:	ff 75 d4             	pushl  -0x2c(%ebp)
  80029a:	e8 eb 05 00 00       	call   80088a <InitializeSemiRandom>
  80029f:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  8002a2:	83 ec 08             	sub    $0x8,%esp
  8002a5:	ff 75 d8             	pushl  -0x28(%ebp)
  8002a8:	ff 75 d0             	pushl  -0x30(%ebp)
  8002ab:	e8 da 05 00 00       	call   80088a <InitializeSemiRandom>
  8002b0:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
  8002b3:	e8 a0 21 00 00       	call   802458 <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b8:	83 ec 0c             	sub    $0xc,%esp
  8002bb:	68 4e 35 80 00       	push   $0x80354e
  8002c0:	e8 b6 0a 00 00       	call   800d7b <cprintf>
  8002c5:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep % 3 == 0) 		{ Chose = 'a'; cprintf("a) Add (+) \n");}
  8002c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8002cb:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002d0:	99                   	cltd   
  8002d1:	f7 f9                	idiv   %ecx
  8002d3:	89 d0                	mov    %edx,%eax
  8002d5:	85 c0                	test   %eax,%eax
  8002d7:	75 16                	jne    8002ef <_main+0x2b7>
  8002d9:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  8002dd:	83 ec 0c             	sub    $0xc,%esp
  8002e0:	68 83 35 80 00       	push   $0x803583
  8002e5:	e8 91 0a 00 00       	call   800d7b <cprintf>
  8002ea:	83 c4 10             	add    $0x10,%esp
  8002ed:	eb 4e                	jmp    80033d <_main+0x305>
				else if (NumOfRep%3 == 1) 	{ Chose = 'b'; cprintf("b) Sub (-) \n");}
  8002ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8002f2:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002f7:	99                   	cltd   
  8002f8:	f7 f9                	idiv   %ecx
  8002fa:	89 d0                	mov    %edx,%eax
  8002fc:	83 f8 01             	cmp    $0x1,%eax
  8002ff:	75 16                	jne    800317 <_main+0x2df>
  800301:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  800305:	83 ec 0c             	sub    $0xc,%esp
  800308:	68 90 35 80 00       	push   $0x803590
  80030d:	e8 69 0a 00 00       	call   800d7b <cprintf>
  800312:	83 c4 10             	add    $0x10,%esp
  800315:	eb 26                	jmp    80033d <_main+0x305>
				else if (NumOfRep%3 == 2) 	{ Chose = 'c'; cprintf("c) Mul (x) \n");}
  800317:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80031a:	b9 03 00 00 00       	mov    $0x3,%ecx
  80031f:	99                   	cltd   
  800320:	f7 f9                	idiv   %ecx
  800322:	89 d0                	mov    %edx,%eax
  800324:	83 f8 02             	cmp    $0x2,%eax
  800327:	75 14                	jne    80033d <_main+0x305>
  800329:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  80032d:	83 ec 0c             	sub    $0xc,%esp
  800330:	68 9d 35 80 00       	push   $0x80359d
  800335:	e8 41 0a 00 00       	call   800d7b <cprintf>
  80033a:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80033d:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800341:	74 10                	je     800353 <_main+0x31b>
  800343:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800347:	74 0a                	je     800353 <_main+0x31b>
  800349:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80034d:	0f 85 65 ff ff ff    	jne    8002b8 <_main+0x280>
		}
		sys_unlock_cons();
  800353:	e8 1a 21 00 00       	call   802472 <sys_unlock_cons>


		int64** Res = NULL ;
  800358:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		switch (Chose)
  80035f:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800363:	83 f8 62             	cmp    $0x62,%eax
  800366:	74 23                	je     80038b <_main+0x353>
  800368:	83 f8 63             	cmp    $0x63,%eax
  80036b:	74 37                	je     8003a4 <_main+0x36c>
  80036d:	83 f8 61             	cmp    $0x61,%eax
  800370:	75 4b                	jne    8003bd <_main+0x385>
		{
		case 'a':
			Res = MatrixAddition(M1, M2, NumOfElements);
  800372:	83 ec 04             	sub    $0x4,%esp
  800375:	ff 75 d8             	pushl  -0x28(%ebp)
  800378:	ff 75 d0             	pushl  -0x30(%ebp)
  80037b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80037e:	e8 af 02 00 00       	call   800632 <MatrixAddition>
  800383:	83 c4 10             	add    $0x10,%esp
  800386:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  800389:	eb 49                	jmp    8003d4 <_main+0x39c>
		case 'b':
			Res = MatrixSubtraction(M1, M2, NumOfElements);
  80038b:	83 ec 04             	sub    $0x4,%esp
  80038e:	ff 75 d8             	pushl  -0x28(%ebp)
  800391:	ff 75 d0             	pushl  -0x30(%ebp)
  800394:	ff 75 d4             	pushl  -0x2c(%ebp)
  800397:	e8 72 03 00 00       	call   80070e <MatrixSubtraction>
  80039c:	83 c4 10             	add    $0x10,%esp
  80039f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003a2:	eb 30                	jmp    8003d4 <_main+0x39c>
		case 'c':
			Res = MatrixMultiply(M1, M2, NumOfElements);
  8003a4:	83 ec 04             	sub    $0x4,%esp
  8003a7:	ff 75 d8             	pushl  -0x28(%ebp)
  8003aa:	ff 75 d0             	pushl  -0x30(%ebp)
  8003ad:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003b0:	e8 2d 01 00 00       	call   8004e2 <MatrixMultiply>
  8003b5:	83 c4 10             	add    $0x10,%esp
  8003b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003bb:	eb 17                	jmp    8003d4 <_main+0x39c>
		default:
			Res = MatrixAddition(M1, M2, NumOfElements);
  8003bd:	83 ec 04             	sub    $0x4,%esp
  8003c0:	ff 75 d8             	pushl  -0x28(%ebp)
  8003c3:	ff 75 d0             	pushl  -0x30(%ebp)
  8003c6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003c9:	e8 64 02 00 00       	call   800632 <MatrixAddition>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
		}


		sys_lock_cons();
  8003d4:	e8 7f 20 00 00       	call   802458 <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003d9:	83 ec 0c             	sub    $0xc,%esp
  8003dc:	68 aa 35 80 00       	push   $0x8035aa
  8003e1:	e8 95 09 00 00       	call   800d7b <cprintf>
  8003e6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003e9:	e8 84 20 00 00       	call   802472 <sys_unlock_cons>

		for (int i = 0; i < NumOfElements; ++i)
  8003ee:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  8003f5:	eb 5a                	jmp    800451 <_main+0x419>
		{
			free(M1[i]);
  8003f7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800404:	01 d0                	add    %edx,%eax
  800406:	8b 00                	mov    (%eax),%eax
  800408:	83 ec 0c             	sub    $0xc,%esp
  80040b:	50                   	push   %eax
  80040c:	e8 7b 1c 00 00       	call   80208c <free>
  800411:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800414:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800417:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800421:	01 d0                	add    %edx,%eax
  800423:	8b 00                	mov    (%eax),%eax
  800425:	83 ec 0c             	sub    $0xc,%esp
  800428:	50                   	push   %eax
  800429:	e8 5e 1c 00 00       	call   80208c <free>
  80042e:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  800431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800434:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80043e:	01 d0                	add    %edx,%eax
  800440:	8b 00                	mov    (%eax),%eax
  800442:	83 ec 0c             	sub    $0xc,%esp
  800445:	50                   	push   %eax
  800446:	e8 41 1c 00 00       	call   80208c <free>
  80044b:	83 c4 10             	add    $0x10,%esp
		{
			cprintf("Operation is COMPLETED.\n");
		}
		sys_unlock_cons();

		for (int i = 0; i < NumOfElements; ++i)
  80044e:	ff 45 dc             	incl   -0x24(%ebp)
  800451:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800454:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  800457:	7c 9e                	jl     8003f7 <_main+0x3bf>
		{
			free(M1[i]);
			free(M2[i]);
			free(Res[i]);
		}
		free(M1) ;
  800459:	83 ec 0c             	sub    $0xc,%esp
  80045c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80045f:	e8 28 1c 00 00       	call   80208c <free>
  800464:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800467:	83 ec 0c             	sub    $0xc,%esp
  80046a:	ff 75 d0             	pushl  -0x30(%ebp)
  80046d:	e8 1a 1c 00 00       	call   80208c <free>
  800472:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800475:	83 ec 0c             	sub    $0xc,%esp
  800478:	ff 75 e0             	pushl  -0x20(%ebp)
  80047b:	e8 0c 1c 00 00       	call   80208c <free>
  800480:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  800483:	ff 45 ec             	incl   -0x14(%ebp)

		sys_lock_cons();
  800486:	e8 cd 1f 00 00       	call   802458 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80048b:	83 ec 0c             	sub    $0xc,%esp
  80048e:	68 c3 35 80 00       	push   $0x8035c3
  800493:	e8 e3 08 00 00       	call   800d7b <cprintf>
  800498:	83 c4 10             	add    $0x10,%esp
			if (NumOfRep == 3)
  80049b:	83 7d ec 03          	cmpl   $0x3,-0x14(%ebp)
  80049f:	75 06                	jne    8004a7 <_main+0x46f>
				Chose = 'n' ;
  8004a1:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
  8004a5:	eb 04                	jmp    8004ab <_main+0x473>
			else
				Chose = 'y' ;
  8004a7:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
			cputchar(Chose);
  8004ab:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8004af:	83 ec 0c             	sub    $0xc,%esp
  8004b2:	50                   	push   %eax
  8004b3:	e8 25 05 00 00       	call   8009dd <cputchar>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8004bb:	83 ec 0c             	sub    $0xc,%esp
  8004be:	6a 0a                	push   $0xa
  8004c0:	e8 18 05 00 00       	call   8009dd <cputchar>
  8004c5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004c8:	e8 a5 1f 00 00       	call   802472 <sys_unlock_cons>

	} while (Chose == 'y');
  8004cd:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004d1:	0f 84 80 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004d7:	e8 fc 22 00 00       	call   8027d8 <inctst>
}
  8004dc:	90                   	nop
  8004dd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004e0:	c9                   	leave  
  8004e1:	c3                   	ret    

008004e2 <MatrixMultiply>:

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
  8004e2:	55                   	push   %ebp
  8004e3:	89 e5                	mov    %esp,%ebp
  8004e5:	57                   	push   %edi
  8004e6:	56                   	push   %esi
  8004e7:	53                   	push   %ebx
  8004e8:	83 ec 2c             	sub    $0x2c,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  8004eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ee:	c1 e0 03             	shl    $0x3,%eax
  8004f1:	83 ec 0c             	sub    $0xc,%esp
  8004f4:	50                   	push   %eax
  8004f5:	e8 0a 19 00 00       	call   801e04 <malloc>
  8004fa:	83 c4 10             	add    $0x10,%esp
  8004fd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800500:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800507:	eb 27                	jmp    800530 <MatrixMultiply+0x4e>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800509:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80050c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800513:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800516:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800519:	8b 45 10             	mov    0x10(%ebp),%eax
  80051c:	c1 e0 03             	shl    $0x3,%eax
  80051f:	83 ec 0c             	sub    $0xc,%esp
  800522:	50                   	push   %eax
  800523:	e8 dc 18 00 00       	call   801e04 <malloc>
  800528:	83 c4 10             	add    $0x10,%esp
  80052b:	89 03                	mov    %eax,(%ebx)

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  80052d:	ff 45 e4             	incl   -0x1c(%ebp)
  800530:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800533:	3b 45 10             	cmp    0x10(%ebp),%eax
  800536:	7c d1                	jl     800509 <MatrixMultiply+0x27>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800538:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80053f:	e9 d7 00 00 00       	jmp    80061b <MatrixMultiply+0x139>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800544:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  80054b:	e9 bc 00 00 00       	jmp    80060c <MatrixMultiply+0x12a>
		{
			Res[i][j] = 0 ;
  800550:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800553:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80055a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80055d:	01 d0                	add    %edx,%eax
  80055f:	8b 00                	mov    (%eax),%eax
  800561:	8b 55 dc             	mov    -0x24(%ebp),%edx
  800564:	c1 e2 03             	shl    $0x3,%edx
  800567:	01 d0                	add    %edx,%eax
  800569:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80056f:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
			for (int k = 0; k < NumOfElements; ++k)
  800576:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80057d:	eb 7e                	jmp    8005fd <MatrixMultiply+0x11b>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
  80057f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800582:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800589:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80058c:	01 d0                	add    %edx,%eax
  80058e:	8b 00                	mov    (%eax),%eax
  800590:	8b 55 dc             	mov    -0x24(%ebp),%edx
  800593:	c1 e2 03             	shl    $0x3,%edx
  800596:	8d 34 10             	lea    (%eax,%edx,1),%esi
  800599:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80059c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a6:	01 d0                	add    %edx,%eax
  8005a8:	8b 00                	mov    (%eax),%eax
  8005aa:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005ad:	c1 e2 03             	shl    $0x3,%edx
  8005b0:	01 d0                	add    %edx,%eax
  8005b2:	8b 08                	mov    (%eax),%ecx
  8005b4:	8b 58 04             	mov    0x4(%eax),%ebx
  8005b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	01 d0                	add    %edx,%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005cb:	c1 e2 02             	shl    $0x2,%edx
  8005ce:	01 d0                	add    %edx,%eax
  8005d0:	8b 10                	mov    (%eax),%edx
  8005d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005d5:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
  8005dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005df:	01 f8                	add    %edi,%eax
  8005e1:	8b 00                	mov    (%eax),%eax
  8005e3:	8b 7d dc             	mov    -0x24(%ebp),%edi
  8005e6:	c1 e7 02             	shl    $0x2,%edi
  8005e9:	01 f8                	add    %edi,%eax
  8005eb:	8b 00                	mov    (%eax),%eax
  8005ed:	0f af c2             	imul   %edx,%eax
  8005f0:	99                   	cltd   
  8005f1:	01 c8                	add    %ecx,%eax
  8005f3:	11 da                	adc    %ebx,%edx
  8005f5:	89 06                	mov    %eax,(%esi)
  8005f7:	89 56 04             	mov    %edx,0x4(%esi)
	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = 0 ;
			for (int k = 0; k < NumOfElements; ++k)
  8005fa:	ff 45 d8             	incl   -0x28(%ebp)
  8005fd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800600:	3b 45 10             	cmp    0x10(%ebp),%eax
  800603:	0f 8c 76 ff ff ff    	jl     80057f <MatrixMultiply+0x9d>
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  800609:	ff 45 dc             	incl   -0x24(%ebp)
  80060c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80060f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800612:	0f 8c 38 ff ff ff    	jl     800550 <MatrixMultiply+0x6e>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800618:	ff 45 e0             	incl   -0x20(%ebp)
  80061b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80061e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800621:	0f 8c 1d ff ff ff    	jl     800544 <MatrixMultiply+0x62>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
			}
		}
	}
	return Res;
  800627:	8b 45 d4             	mov    -0x2c(%ebp),%eax
}
  80062a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80062d:	5b                   	pop    %ebx
  80062e:	5e                   	pop    %esi
  80062f:	5f                   	pop    %edi
  800630:	5d                   	pop    %ebp
  800631:	c3                   	ret    

00800632 <MatrixAddition>:

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
  800632:	55                   	push   %ebp
  800633:	89 e5                	mov    %esp,%ebp
  800635:	53                   	push   %ebx
  800636:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800639:	8b 45 10             	mov    0x10(%ebp),%eax
  80063c:	c1 e0 03             	shl    $0x3,%eax
  80063f:	83 ec 0c             	sub    $0xc,%esp
  800642:	50                   	push   %eax
  800643:	e8 bc 17 00 00       	call   801e04 <malloc>
  800648:	83 c4 10             	add    $0x10,%esp
  80064b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80064e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800655:	eb 27                	jmp    80067e <MatrixAddition+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800657:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80065a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800661:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800664:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800667:	8b 45 10             	mov    0x10(%ebp),%eax
  80066a:	c1 e0 03             	shl    $0x3,%eax
  80066d:	83 ec 0c             	sub    $0xc,%esp
  800670:	50                   	push   %eax
  800671:	e8 8e 17 00 00       	call   801e04 <malloc>
  800676:	83 c4 10             	add    $0x10,%esp
  800679:	89 03                	mov    %eax,(%ebx)

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  80067b:	ff 45 f4             	incl   -0xc(%ebp)
  80067e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800681:	3b 45 10             	cmp    0x10(%ebp),%eax
  800684:	7c d1                	jl     800657 <MatrixAddition+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800686:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80068d:	eb 6f                	jmp    8006fe <MatrixAddition+0xcc>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80068f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800696:	eb 5b                	jmp    8006f3 <MatrixAddition+0xc1>
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
  800698:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80069b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006a5:	01 d0                	add    %edx,%eax
  8006a7:	8b 00                	mov    (%eax),%eax
  8006a9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006ac:	c1 e2 03             	shl    $0x3,%edx
  8006af:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8006b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bf:	01 d0                	add    %edx,%eax
  8006c1:	8b 00                	mov    (%eax),%eax
  8006c3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006c6:	c1 e2 02             	shl    $0x2,%edx
  8006c9:	01 d0                	add    %edx,%eax
  8006cb:	8b 10                	mov    (%eax),%edx
  8006cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d0:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8006d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006da:	01 d8                	add    %ebx,%eax
  8006dc:	8b 00                	mov    (%eax),%eax
  8006de:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8006e1:	c1 e3 02             	shl    $0x2,%ebx
  8006e4:	01 d8                	add    %ebx,%eax
  8006e6:	8b 00                	mov    (%eax),%eax
  8006e8:	01 d0                	add    %edx,%eax
  8006ea:	99                   	cltd   
  8006eb:	89 01                	mov    %eax,(%ecx)
  8006ed:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8006f0:	ff 45 ec             	incl   -0x14(%ebp)
  8006f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006f9:	7c 9d                	jl     800698 <MatrixAddition+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8006fb:	ff 45 f0             	incl   -0x10(%ebp)
  8006fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800701:	3b 45 10             	cmp    0x10(%ebp),%eax
  800704:	7c 89                	jl     80068f <MatrixAddition+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
		}
	}
	return Res;
  800706:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800709:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80070c:	c9                   	leave  
  80070d:	c3                   	ret    

0080070e <MatrixSubtraction>:

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
  80070e:	55                   	push   %ebp
  80070f:	89 e5                	mov    %esp,%ebp
  800711:	53                   	push   %ebx
  800712:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800715:	8b 45 10             	mov    0x10(%ebp),%eax
  800718:	c1 e0 03             	shl    $0x3,%eax
  80071b:	83 ec 0c             	sub    $0xc,%esp
  80071e:	50                   	push   %eax
  80071f:	e8 e0 16 00 00       	call   801e04 <malloc>
  800724:	83 c4 10             	add    $0x10,%esp
  800727:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80072a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800731:	eb 27                	jmp    80075a <MatrixSubtraction+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800733:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800736:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80073d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800740:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800743:	8b 45 10             	mov    0x10(%ebp),%eax
  800746:	c1 e0 03             	shl    $0x3,%eax
  800749:	83 ec 0c             	sub    $0xc,%esp
  80074c:	50                   	push   %eax
  80074d:	e8 b2 16 00 00       	call   801e04 <malloc>
  800752:	83 c4 10             	add    $0x10,%esp
  800755:	89 03                	mov    %eax,(%ebx)

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800757:	ff 45 f4             	incl   -0xc(%ebp)
  80075a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80075d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800760:	7c d1                	jl     800733 <MatrixSubtraction+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800762:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800769:	eb 71                	jmp    8007dc <MatrixSubtraction+0xce>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80076b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800772:	eb 5d                	jmp    8007d1 <MatrixSubtraction+0xc3>
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
  800774:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800777:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80077e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800781:	01 d0                	add    %edx,%eax
  800783:	8b 00                	mov    (%eax),%eax
  800785:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800788:	c1 e2 03             	shl    $0x3,%edx
  80078b:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  80078e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800791:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800798:	8b 45 08             	mov    0x8(%ebp),%eax
  80079b:	01 d0                	add    %edx,%eax
  80079d:	8b 00                	mov    (%eax),%eax
  80079f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8007a2:	c1 e2 02             	shl    $0x2,%edx
  8007a5:	01 d0                	add    %edx,%eax
  8007a7:	8b 10                	mov    (%eax),%edx
  8007a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007ac:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8007b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007b6:	01 d8                	add    %ebx,%eax
  8007b8:	8b 00                	mov    (%eax),%eax
  8007ba:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8007bd:	c1 e3 02             	shl    $0x2,%ebx
  8007c0:	01 d8                	add    %ebx,%eax
  8007c2:	8b 00                	mov    (%eax),%eax
  8007c4:	29 c2                	sub    %eax,%edx
  8007c6:	89 d0                	mov    %edx,%eax
  8007c8:	99                   	cltd   
  8007c9:	89 01                	mov    %eax,(%ecx)
  8007cb:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8007ce:	ff 45 ec             	incl   -0x14(%ebp)
  8007d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007d4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007d7:	7c 9b                	jl     800774 <MatrixSubtraction+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8007d9:	ff 45 f0             	incl   -0x10(%ebp)
  8007dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007df:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007e2:	7c 87                	jl     80076b <MatrixSubtraction+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
		}
	}
	return Res;
  8007e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8007e7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007ea:	c9                   	leave  
  8007eb:	c3                   	ret    

008007ec <InitializeAscending>:

///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
  8007ec:	55                   	push   %ebp
  8007ed:	89 e5                	mov    %esp,%ebp
  8007ef:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8007f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8007f9:	eb 35                	jmp    800830 <InitializeAscending+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8007fb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800802:	eb 21                	jmp    800825 <InitializeAscending+0x39>
		{
			(Elements)[i][j] = j ;
  800804:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800807:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80080e:	8b 45 08             	mov    0x8(%ebp),%eax
  800811:	01 d0                	add    %edx,%eax
  800813:	8b 00                	mov    (%eax),%eax
  800815:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800818:	c1 e2 02             	shl    $0x2,%edx
  80081b:	01 c2                	add    %eax,%edx
  80081d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800820:	89 02                	mov    %eax,(%edx)
void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800822:	ff 45 f8             	incl   -0x8(%ebp)
  800825:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800828:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80082b:	7c d7                	jl     800804 <InitializeAscending+0x18>
///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80082d:	ff 45 fc             	incl   -0x4(%ebp)
  800830:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800833:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800836:	7c c3                	jl     8007fb <InitializeAscending+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = j ;
		}
	}
}
  800838:	90                   	nop
  800839:	c9                   	leave  
  80083a:	c3                   	ret    

0080083b <InitializeIdentical>:

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
  80083b:	55                   	push   %ebp
  80083c:	89 e5                	mov    %esp,%ebp
  80083e:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800841:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800848:	eb 35                	jmp    80087f <InitializeIdentical+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80084a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800851:	eb 21                	jmp    800874 <InitializeIdentical+0x39>
		{
			(Elements)[i][j] = value ;
  800853:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800856:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80085d:	8b 45 08             	mov    0x8(%ebp),%eax
  800860:	01 d0                	add    %edx,%eax
  800862:	8b 00                	mov    (%eax),%eax
  800864:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800867:	c1 e2 02             	shl    $0x2,%edx
  80086a:	01 c2                	add    %eax,%edx
  80086c:	8b 45 10             	mov    0x10(%ebp),%eax
  80086f:	89 02                	mov    %eax,(%edx)
void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800871:	ff 45 f8             	incl   -0x8(%ebp)
  800874:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800877:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80087a:	7c d7                	jl     800853 <InitializeIdentical+0x18>
}

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80087c:	ff 45 fc             	incl   -0x4(%ebp)
  80087f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800882:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800885:	7c c3                	jl     80084a <InitializeIdentical+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = value ;
		}
	}
}
  800887:	90                   	nop
  800888:	c9                   	leave  
  800889:	c3                   	ret    

0080088a <InitializeSemiRandom>:

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
  80088a:	55                   	push   %ebp
  80088b:	89 e5                	mov    %esp,%ebp
  80088d:	53                   	push   %ebx
  80088e:	83 ec 20             	sub    $0x20,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800891:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800898:	eb 56                	jmp    8008f0 <InitializeSemiRandom+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80089a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8008a1:	eb 42                	jmp    8008e5 <InitializeSemiRandom+0x5b>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
  8008a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b0:	01 d0                	add    %edx,%eax
  8008b2:	8b 00                	mov    (%eax),%eax
  8008b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b7:	c1 e2 02             	shl    $0x2,%edx
  8008ba:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8008bd:	0f 31                	rdtsc  
  8008bf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008c2:	89 55 e8             	mov    %edx,-0x18(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8008c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008c8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8008cb:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008ce:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8008d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008d4:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008d7:	ba 00 00 00 00       	mov    $0x0,%edx
  8008dc:	f7 f3                	div    %ebx
  8008de:	89 d0                	mov    %edx,%eax
  8008e0:	89 01                	mov    %eax,(%ecx)
void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008e2:	ff 45 f4             	incl   -0xc(%ebp)
  8008e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008e8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008eb:	7c b6                	jl     8008a3 <InitializeSemiRandom+0x19>
}

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8008ed:	ff 45 f8             	incl   -0x8(%ebp)
  8008f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008f3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008f6:	7c a2                	jl     80089a <InitializeSemiRandom+0x10>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
			//	cprintf("i=%d\n",i);
		}
	}
}
  8008f8:	90                   	nop
  8008f9:	83 c4 20             	add    $0x20,%esp
  8008fc:	5b                   	pop    %ebx
  8008fd:	5d                   	pop    %ebp
  8008fe:	c3                   	ret    

008008ff <PrintElements>:

void PrintElements(int **Elements, int NumOfElements)
{
  8008ff:	55                   	push   %ebp
  800900:	89 e5                	mov    %esp,%ebp
  800902:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800905:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80090c:	eb 53                	jmp    800961 <PrintElements+0x62>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80090e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800915:	eb 2f                	jmp    800946 <PrintElements+0x47>
		{
			cprintf("%~%d, ",Elements[i][j]);
  800917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80091a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800921:	8b 45 08             	mov    0x8(%ebp),%eax
  800924:	01 d0                	add    %edx,%eax
  800926:	8b 00                	mov    (%eax),%eax
  800928:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80092b:	c1 e2 02             	shl    $0x2,%edx
  80092e:	01 d0                	add    %edx,%eax
  800930:	8b 00                	mov    (%eax),%eax
  800932:	83 ec 08             	sub    $0x8,%esp
  800935:	50                   	push   %eax
  800936:	68 e1 35 80 00       	push   $0x8035e1
  80093b:	e8 3b 04 00 00       	call   800d7b <cprintf>
  800940:	83 c4 10             	add    $0x10,%esp
void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800943:	ff 45 f0             	incl   -0x10(%ebp)
  800946:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800949:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80094c:	7c c9                	jl     800917 <PrintElements+0x18>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
  80094e:	83 ec 0c             	sub    $0xc,%esp
  800951:	68 e8 35 80 00       	push   $0x8035e8
  800956:	e8 20 04 00 00       	call   800d7b <cprintf>
  80095b:	83 c4 10             	add    $0x10,%esp
}

void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80095e:	ff 45 f4             	incl   -0xc(%ebp)
  800961:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800964:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800967:	7c a5                	jl     80090e <PrintElements+0xf>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  800969:	90                   	nop
  80096a:	c9                   	leave  
  80096b:	c3                   	ret    

0080096c <PrintElements64>:

void PrintElements64(int64 **Elements, int NumOfElements)
{
  80096c:	55                   	push   %ebp
  80096d:	89 e5                	mov    %esp,%ebp
  80096f:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800972:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800979:	eb 57                	jmp    8009d2 <PrintElements64+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80097b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800982:	eb 33                	jmp    8009b7 <PrintElements64+0x4b>
		{
			cprintf("%~%lld, ",Elements[i][j]);
  800984:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800987:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80098e:	8b 45 08             	mov    0x8(%ebp),%eax
  800991:	01 d0                	add    %edx,%eax
  800993:	8b 00                	mov    (%eax),%eax
  800995:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800998:	c1 e2 03             	shl    $0x3,%edx
  80099b:	01 d0                	add    %edx,%eax
  80099d:	8b 50 04             	mov    0x4(%eax),%edx
  8009a0:	8b 00                	mov    (%eax),%eax
  8009a2:	83 ec 04             	sub    $0x4,%esp
  8009a5:	52                   	push   %edx
  8009a6:	50                   	push   %eax
  8009a7:	68 ec 35 80 00       	push   $0x8035ec
  8009ac:	e8 ca 03 00 00       	call   800d7b <cprintf>
  8009b1:	83 c4 10             	add    $0x10,%esp
void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8009b4:	ff 45 f0             	incl   -0x10(%ebp)
  8009b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009ba:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009bd:	7c c5                	jl     800984 <PrintElements64+0x18>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
  8009bf:	83 ec 0c             	sub    $0xc,%esp
  8009c2:	68 e8 35 80 00       	push   $0x8035e8
  8009c7:	e8 af 03 00 00       	call   800d7b <cprintf>
  8009cc:	83 c4 10             	add    $0x10,%esp
}

void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8009cf:	ff 45 f4             	incl   -0xc(%ebp)
  8009d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009d5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d8:	7c a1                	jl     80097b <PrintElements64+0xf>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  8009da:	90                   	nop
  8009db:	c9                   	leave  
  8009dc:	c3                   	ret    

008009dd <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8009dd:	55                   	push   %ebp
  8009de:	89 e5                	mov    %esp,%ebp
  8009e0:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8009e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e6:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8009e9:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8009ed:	83 ec 0c             	sub    $0xc,%esp
  8009f0:	50                   	push   %eax
  8009f1:	e8 aa 1b 00 00       	call   8025a0 <sys_cputc>
  8009f6:	83 c4 10             	add    $0x10,%esp
}
  8009f9:	90                   	nop
  8009fa:	c9                   	leave  
  8009fb:	c3                   	ret    

008009fc <getchar>:


int
getchar(void)
{
  8009fc:	55                   	push   %ebp
  8009fd:	89 e5                	mov    %esp,%ebp
  8009ff:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800a02:	e8 38 1a 00 00       	call   80243f <sys_cgetc>
  800a07:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800a0a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800a0e:	74 f2                	je     800a02 <getchar+0x6>
	return c;
  800a10:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a13:	c9                   	leave  
  800a14:	c3                   	ret    

00800a15 <iscons>:

int iscons(int fdnum)
{
  800a15:	55                   	push   %ebp
  800a16:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800a18:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800a1d:	5d                   	pop    %ebp
  800a1e:	c3                   	ret    

00800a1f <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800a1f:	55                   	push   %ebp
  800a20:	89 e5                	mov    %esp,%ebp
  800a22:	57                   	push   %edi
  800a23:	56                   	push   %esi
  800a24:	53                   	push   %ebx
  800a25:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800a2b:	e8 a0 1c 00 00       	call   8026d0 <sys_getenvindex>
  800a30:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a33:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a36:	89 d0                	mov    %edx,%eax
  800a38:	c1 e0 03             	shl    $0x3,%eax
  800a3b:	01 d0                	add    %edx,%eax
  800a3d:	c1 e0 06             	shl    $0x6,%eax
  800a40:	01 d0                	add    %edx,%eax
  800a42:	c1 e0 03             	shl    $0x3,%eax
  800a45:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a4a:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a4f:	a1 20 40 80 00       	mov    0x804020,%eax
  800a54:	8a 40 10             	mov    0x10(%eax),%al
  800a57:	84 c0                	test   %al,%al
  800a59:	74 0d                	je     800a68 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a5b:	a1 20 40 80 00       	mov    0x804020,%eax
  800a60:	83 c0 10             	add    $0x10,%eax
  800a63:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a68:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a6c:	7e 0a                	jle    800a78 <libmain+0x59>
		binaryname = argv[0];
  800a6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a71:	8b 00                	mov    (%eax),%eax
  800a73:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800a78:	83 ec 08             	sub    $0x8,%esp
  800a7b:	ff 75 0c             	pushl  0xc(%ebp)
  800a7e:	ff 75 08             	pushl  0x8(%ebp)
  800a81:	e8 b2 f5 ff ff       	call   800038 <_main>
  800a86:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a89:	a1 00 40 80 00       	mov    0x804000,%eax
  800a8e:	85 c0                	test   %eax,%eax
  800a90:	0f 84 d3 01 00 00    	je     800c69 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a96:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a9c:	bb 73 37 80 00       	mov    $0x803773,%ebx
  800aa1:	ba 0e 00 00 00       	mov    $0xe,%edx
  800aa6:	89 c7                	mov    %eax,%edi
  800aa8:	89 de                	mov    %ebx,%esi
  800aaa:	89 d1                	mov    %edx,%ecx
  800aac:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aae:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800ab4:	b9 56 00 00 00       	mov    $0x56,%ecx
  800ab9:	b0 00                	mov    $0x0,%al
  800abb:	89 d7                	mov    %edx,%edi
  800abd:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800abf:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800ac6:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800ac9:	83 ec 08             	sub    $0x8,%esp
  800acc:	50                   	push   %eax
  800acd:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ad3:	50                   	push   %eax
  800ad4:	e8 f7 1d 00 00       	call   8028d0 <sys_utilities>
  800ad9:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800adc:	e8 77 19 00 00       	call   802458 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800ae1:	83 ec 0c             	sub    $0xc,%esp
  800ae4:	68 10 36 80 00       	push   $0x803610
  800ae9:	e8 8d 02 00 00       	call   800d7b <cprintf>
  800aee:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800af1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800af4:	85 c0                	test   %eax,%eax
  800af6:	74 58                	je     800b50 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af8:	e8 f1 1d 00 00       	call   8028ee <sys_get_optimal_num_faults>
  800afd:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b00:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b06:	bb d7 37 80 00       	mov    $0x8037d7,%ebx
  800b0b:	ba 11 00 00 00       	mov    $0x11,%edx
  800b10:	89 c7                	mov    %eax,%edi
  800b12:	89 de                	mov    %ebx,%esi
  800b14:	89 d1                	mov    %edx,%ecx
  800b16:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b18:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800b1b:	b9 53 00 00 00       	mov    $0x53,%ecx
  800b20:	b0 00                	mov    $0x0,%al
  800b22:	89 d7                	mov    %edx,%edi
  800b24:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800b26:	83 ec 08             	sub    $0x8,%esp
  800b29:	ff 75 dc             	pushl  -0x24(%ebp)
  800b2c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b32:	50                   	push   %eax
  800b33:	e8 98 1d 00 00       	call   8028d0 <sys_utilities>
  800b38:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b3b:	83 ec 08             	sub    $0x8,%esp
  800b3e:	ff 75 dc             	pushl  -0x24(%ebp)
  800b41:	68 38 36 80 00       	push   $0x803638
  800b46:	e8 30 02 00 00       	call   800d7b <cprintf>
  800b4b:	83 c4 10             	add    $0x10,%esp
  800b4e:	eb 59                	jmp    800ba9 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b50:	a1 20 40 80 00       	mov    0x804020,%eax
  800b55:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800b5b:	a1 20 40 80 00       	mov    0x804020,%eax
  800b60:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b66:	83 ec 04             	sub    $0x4,%esp
  800b69:	52                   	push   %edx
  800b6a:	50                   	push   %eax
  800b6b:	68 5c 36 80 00       	push   $0x80365c
  800b70:	e8 06 02 00 00       	call   800d7b <cprintf>
  800b75:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b78:	a1 20 40 80 00       	mov    0x804020,%eax
  800b7d:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800b83:	a1 20 40 80 00       	mov    0x804020,%eax
  800b88:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800b8e:	a1 20 40 80 00       	mov    0x804020,%eax
  800b93:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800b99:	51                   	push   %ecx
  800b9a:	52                   	push   %edx
  800b9b:	50                   	push   %eax
  800b9c:	68 88 36 80 00       	push   $0x803688
  800ba1:	e8 d5 01 00 00       	call   800d7b <cprintf>
  800ba6:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba9:	a1 20 40 80 00       	mov    0x804020,%eax
  800bae:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800bb4:	83 ec 08             	sub    $0x8,%esp
  800bb7:	50                   	push   %eax
  800bb8:	68 e5 36 80 00       	push   $0x8036e5
  800bbd:	e8 b9 01 00 00       	call   800d7b <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc5:	83 ec 0c             	sub    $0xc,%esp
  800bc8:	68 fe 36 80 00       	push   $0x8036fe
  800bcd:	e8 a9 01 00 00       	call   800d7b <cprintf>
  800bd2:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bd5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bdc:	eb 28                	jmp    800c06 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bde:	a1 20 40 80 00       	mov    0x804020,%eax
  800be3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800be6:	81 c2 74 04 00 00    	add    $0x474,%edx
  800bec:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800bef:	83 ec 04             	sub    $0x4,%esp
  800bf2:	50                   	push   %eax
  800bf3:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf6:	68 1a 37 80 00       	push   $0x80371a
  800bfb:	e8 7b 01 00 00       	call   800d7b <cprintf>
  800c00:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c03:	ff 45 e4             	incl   -0x1c(%ebp)
  800c06:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800c0a:	7e d2                	jle    800bde <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c0c:	83 ec 0c             	sub    $0xc,%esp
  800c0f:	68 29 37 80 00       	push   $0x803729
  800c14:	e8 62 01 00 00       	call   800d7b <cprintf>
  800c19:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c1c:	a1 20 40 80 00       	mov    0x804020,%eax
  800c21:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800c27:	83 ec 08             	sub    $0x8,%esp
  800c2a:	50                   	push   %eax
  800c2b:	68 30 37 80 00       	push   $0x803730
  800c30:	e8 46 01 00 00       	call   800d7b <cprintf>
  800c35:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c38:	a1 20 40 80 00       	mov    0x804020,%eax
  800c3d:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800c43:	83 ec 08             	sub    $0x8,%esp
  800c46:	50                   	push   %eax
  800c47:	68 50 37 80 00       	push   $0x803750
  800c4c:	e8 2a 01 00 00       	call   800d7b <cprintf>
  800c51:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c54:	83 ec 0c             	sub    $0xc,%esp
  800c57:	68 10 36 80 00       	push   $0x803610
  800c5c:	e8 1a 01 00 00       	call   800d7b <cprintf>
  800c61:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c64:	e8 09 18 00 00       	call   802472 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c69:	e8 1f 00 00 00       	call   800c8d <exit>
}
  800c6e:	90                   	nop
  800c6f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c72:	5b                   	pop    %ebx
  800c73:	5e                   	pop    %esi
  800c74:	5f                   	pop    %edi
  800c75:	5d                   	pop    %ebp
  800c76:	c3                   	ret    

00800c77 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c77:	55                   	push   %ebp
  800c78:	89 e5                	mov    %esp,%ebp
  800c7a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c7d:	83 ec 0c             	sub    $0xc,%esp
  800c80:	6a 00                	push   $0x0
  800c82:	e8 15 1a 00 00       	call   80269c <sys_destroy_env>
  800c87:	83 c4 10             	add    $0x10,%esp
}
  800c8a:	90                   	nop
  800c8b:	c9                   	leave  
  800c8c:	c3                   	ret    

00800c8d <exit>:

void
exit(void)
{
  800c8d:	55                   	push   %ebp
  800c8e:	89 e5                	mov    %esp,%ebp
  800c90:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c93:	e8 6a 1a 00 00       	call   802702 <sys_exit_env>
}
  800c98:	90                   	nop
  800c99:	c9                   	leave  
  800c9a:	c3                   	ret    

00800c9b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c9b:	55                   	push   %ebp
  800c9c:	89 e5                	mov    %esp,%ebp
  800c9e:	53                   	push   %ebx
  800c9f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800ca2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca5:	8b 00                	mov    (%eax),%eax
  800ca7:	8d 48 01             	lea    0x1(%eax),%ecx
  800caa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cad:	89 0a                	mov    %ecx,(%edx)
  800caf:	8b 55 08             	mov    0x8(%ebp),%edx
  800cb2:	88 d1                	mov    %dl,%cl
  800cb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cb7:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800cbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbe:	8b 00                	mov    (%eax),%eax
  800cc0:	3d ff 00 00 00       	cmp    $0xff,%eax
  800cc5:	75 30                	jne    800cf7 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800cc7:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800ccd:	a0 40 40 80 00       	mov    0x804040,%al
  800cd2:	0f b6 c0             	movzbl %al,%eax
  800cd5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cd8:	8b 09                	mov    (%ecx),%ecx
  800cda:	89 cb                	mov    %ecx,%ebx
  800cdc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cdf:	83 c1 08             	add    $0x8,%ecx
  800ce2:	52                   	push   %edx
  800ce3:	50                   	push   %eax
  800ce4:	53                   	push   %ebx
  800ce5:	51                   	push   %ecx
  800ce6:	e8 29 17 00 00       	call   802414 <sys_cputs>
  800ceb:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800cee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800cf7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfa:	8b 40 04             	mov    0x4(%eax),%eax
  800cfd:	8d 50 01             	lea    0x1(%eax),%edx
  800d00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d03:	89 50 04             	mov    %edx,0x4(%eax)
}
  800d06:	90                   	nop
  800d07:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d0a:	c9                   	leave  
  800d0b:	c3                   	ret    

00800d0c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800d0c:	55                   	push   %ebp
  800d0d:	89 e5                	mov    %esp,%ebp
  800d0f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800d15:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800d1c:	00 00 00 
	b.cnt = 0;
  800d1f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d26:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d29:	ff 75 0c             	pushl  0xc(%ebp)
  800d2c:	ff 75 08             	pushl  0x8(%ebp)
  800d2f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d35:	50                   	push   %eax
  800d36:	68 9b 0c 80 00       	push   $0x800c9b
  800d3b:	e8 5a 02 00 00       	call   800f9a <vprintfmt>
  800d40:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d43:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800d49:	a0 40 40 80 00       	mov    0x804040,%al
  800d4e:	0f b6 c0             	movzbl %al,%eax
  800d51:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d57:	52                   	push   %edx
  800d58:	50                   	push   %eax
  800d59:	51                   	push   %ecx
  800d5a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d60:	83 c0 08             	add    $0x8,%eax
  800d63:	50                   	push   %eax
  800d64:	e8 ab 16 00 00       	call   802414 <sys_cputs>
  800d69:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d6c:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800d73:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d79:	c9                   	leave  
  800d7a:	c3                   	ret    

00800d7b <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d7b:	55                   	push   %ebp
  800d7c:	89 e5                	mov    %esp,%ebp
  800d7e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d81:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800d88:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d91:	83 ec 08             	sub    $0x8,%esp
  800d94:	ff 75 f4             	pushl  -0xc(%ebp)
  800d97:	50                   	push   %eax
  800d98:	e8 6f ff ff ff       	call   800d0c <vcprintf>
  800d9d:	83 c4 10             	add    $0x10,%esp
  800da0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800da3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800da6:	c9                   	leave  
  800da7:	c3                   	ret    

00800da8 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800da8:	55                   	push   %ebp
  800da9:	89 e5                	mov    %esp,%ebp
  800dab:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800dae:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	c1 e0 08             	shl    $0x8,%eax
  800dbb:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800dc0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dc3:	83 c0 04             	add    $0x4,%eax
  800dc6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800dc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcc:	83 ec 08             	sub    $0x8,%esp
  800dcf:	ff 75 f4             	pushl  -0xc(%ebp)
  800dd2:	50                   	push   %eax
  800dd3:	e8 34 ff ff ff       	call   800d0c <vcprintf>
  800dd8:	83 c4 10             	add    $0x10,%esp
  800ddb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800dde:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  800de5:	07 00 00 

	return cnt;
  800de8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800deb:	c9                   	leave  
  800dec:	c3                   	ret    

00800ded <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ded:	55                   	push   %ebp
  800dee:	89 e5                	mov    %esp,%ebp
  800df0:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800df3:	e8 60 16 00 00       	call   802458 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800df8:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dfb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800dfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800e01:	83 ec 08             	sub    $0x8,%esp
  800e04:	ff 75 f4             	pushl  -0xc(%ebp)
  800e07:	50                   	push   %eax
  800e08:	e8 ff fe ff ff       	call   800d0c <vcprintf>
  800e0d:	83 c4 10             	add    $0x10,%esp
  800e10:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800e13:	e8 5a 16 00 00       	call   802472 <sys_unlock_cons>
	return cnt;
  800e18:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e1b:	c9                   	leave  
  800e1c:	c3                   	ret    

00800e1d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800e1d:	55                   	push   %ebp
  800e1e:	89 e5                	mov    %esp,%ebp
  800e20:	53                   	push   %ebx
  800e21:	83 ec 14             	sub    $0x14,%esp
  800e24:	8b 45 10             	mov    0x10(%ebp),%eax
  800e27:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800e2d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e30:	8b 45 18             	mov    0x18(%ebp),%eax
  800e33:	ba 00 00 00 00       	mov    $0x0,%edx
  800e38:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e3b:	77 55                	ja     800e92 <printnum+0x75>
  800e3d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e40:	72 05                	jb     800e47 <printnum+0x2a>
  800e42:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e45:	77 4b                	ja     800e92 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e47:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e4a:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e4d:	8b 45 18             	mov    0x18(%ebp),%eax
  800e50:	ba 00 00 00 00       	mov    $0x0,%edx
  800e55:	52                   	push   %edx
  800e56:	50                   	push   %eax
  800e57:	ff 75 f4             	pushl  -0xc(%ebp)
  800e5a:	ff 75 f0             	pushl  -0x10(%ebp)
  800e5d:	e8 16 24 00 00       	call   803278 <__udivdi3>
  800e62:	83 c4 10             	add    $0x10,%esp
  800e65:	83 ec 04             	sub    $0x4,%esp
  800e68:	ff 75 20             	pushl  0x20(%ebp)
  800e6b:	53                   	push   %ebx
  800e6c:	ff 75 18             	pushl  0x18(%ebp)
  800e6f:	52                   	push   %edx
  800e70:	50                   	push   %eax
  800e71:	ff 75 0c             	pushl  0xc(%ebp)
  800e74:	ff 75 08             	pushl  0x8(%ebp)
  800e77:	e8 a1 ff ff ff       	call   800e1d <printnum>
  800e7c:	83 c4 20             	add    $0x20,%esp
  800e7f:	eb 1a                	jmp    800e9b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e81:	83 ec 08             	sub    $0x8,%esp
  800e84:	ff 75 0c             	pushl  0xc(%ebp)
  800e87:	ff 75 20             	pushl  0x20(%ebp)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	ff d0                	call   *%eax
  800e8f:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e92:	ff 4d 1c             	decl   0x1c(%ebp)
  800e95:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e99:	7f e6                	jg     800e81 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e9b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e9e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800ea3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ea6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ea9:	53                   	push   %ebx
  800eaa:	51                   	push   %ecx
  800eab:	52                   	push   %edx
  800eac:	50                   	push   %eax
  800ead:	e8 d6 24 00 00       	call   803388 <__umoddi3>
  800eb2:	83 c4 10             	add    $0x10,%esp
  800eb5:	05 54 3a 80 00       	add    $0x803a54,%eax
  800eba:	8a 00                	mov    (%eax),%al
  800ebc:	0f be c0             	movsbl %al,%eax
  800ebf:	83 ec 08             	sub    $0x8,%esp
  800ec2:	ff 75 0c             	pushl  0xc(%ebp)
  800ec5:	50                   	push   %eax
  800ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec9:	ff d0                	call   *%eax
  800ecb:	83 c4 10             	add    $0x10,%esp
}
  800ece:	90                   	nop
  800ecf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ed2:	c9                   	leave  
  800ed3:	c3                   	ret    

00800ed4 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ed4:	55                   	push   %ebp
  800ed5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ed7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800edb:	7e 1c                	jle    800ef9 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800edd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee0:	8b 00                	mov    (%eax),%eax
  800ee2:	8d 50 08             	lea    0x8(%eax),%edx
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	89 10                	mov    %edx,(%eax)
  800eea:	8b 45 08             	mov    0x8(%ebp),%eax
  800eed:	8b 00                	mov    (%eax),%eax
  800eef:	83 e8 08             	sub    $0x8,%eax
  800ef2:	8b 50 04             	mov    0x4(%eax),%edx
  800ef5:	8b 00                	mov    (%eax),%eax
  800ef7:	eb 40                	jmp    800f39 <getuint+0x65>
	else if (lflag)
  800ef9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800efd:	74 1e                	je     800f1d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800eff:	8b 45 08             	mov    0x8(%ebp),%eax
  800f02:	8b 00                	mov    (%eax),%eax
  800f04:	8d 50 04             	lea    0x4(%eax),%edx
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	89 10                	mov    %edx,(%eax)
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8b 00                	mov    (%eax),%eax
  800f11:	83 e8 04             	sub    $0x4,%eax
  800f14:	8b 00                	mov    (%eax),%eax
  800f16:	ba 00 00 00 00       	mov    $0x0,%edx
  800f1b:	eb 1c                	jmp    800f39 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f20:	8b 00                	mov    (%eax),%eax
  800f22:	8d 50 04             	lea    0x4(%eax),%edx
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	89 10                	mov    %edx,(%eax)
  800f2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2d:	8b 00                	mov    (%eax),%eax
  800f2f:	83 e8 04             	sub    $0x4,%eax
  800f32:	8b 00                	mov    (%eax),%eax
  800f34:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f39:	5d                   	pop    %ebp
  800f3a:	c3                   	ret    

00800f3b <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f3b:	55                   	push   %ebp
  800f3c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f3e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f42:	7e 1c                	jle    800f60 <getint+0x25>
		return va_arg(*ap, long long);
  800f44:	8b 45 08             	mov    0x8(%ebp),%eax
  800f47:	8b 00                	mov    (%eax),%eax
  800f49:	8d 50 08             	lea    0x8(%eax),%edx
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4f:	89 10                	mov    %edx,(%eax)
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	8b 00                	mov    (%eax),%eax
  800f56:	83 e8 08             	sub    $0x8,%eax
  800f59:	8b 50 04             	mov    0x4(%eax),%edx
  800f5c:	8b 00                	mov    (%eax),%eax
  800f5e:	eb 38                	jmp    800f98 <getint+0x5d>
	else if (lflag)
  800f60:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f64:	74 1a                	je     800f80 <getint+0x45>
		return va_arg(*ap, long);
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8b 00                	mov    (%eax),%eax
  800f6b:	8d 50 04             	lea    0x4(%eax),%edx
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	89 10                	mov    %edx,(%eax)
  800f73:	8b 45 08             	mov    0x8(%ebp),%eax
  800f76:	8b 00                	mov    (%eax),%eax
  800f78:	83 e8 04             	sub    $0x4,%eax
  800f7b:	8b 00                	mov    (%eax),%eax
  800f7d:	99                   	cltd   
  800f7e:	eb 18                	jmp    800f98 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f80:	8b 45 08             	mov    0x8(%ebp),%eax
  800f83:	8b 00                	mov    (%eax),%eax
  800f85:	8d 50 04             	lea    0x4(%eax),%edx
  800f88:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8b:	89 10                	mov    %edx,(%eax)
  800f8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f90:	8b 00                	mov    (%eax),%eax
  800f92:	83 e8 04             	sub    $0x4,%eax
  800f95:	8b 00                	mov    (%eax),%eax
  800f97:	99                   	cltd   
}
  800f98:	5d                   	pop    %ebp
  800f99:	c3                   	ret    

00800f9a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f9a:	55                   	push   %ebp
  800f9b:	89 e5                	mov    %esp,%ebp
  800f9d:	56                   	push   %esi
  800f9e:	53                   	push   %ebx
  800f9f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fa2:	eb 17                	jmp    800fbb <vprintfmt+0x21>
			if (ch == '\0')
  800fa4:	85 db                	test   %ebx,%ebx
  800fa6:	0f 84 c1 03 00 00    	je     80136d <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800fac:	83 ec 08             	sub    $0x8,%esp
  800faf:	ff 75 0c             	pushl  0xc(%ebp)
  800fb2:	53                   	push   %ebx
  800fb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb6:	ff d0                	call   *%eax
  800fb8:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800fbe:	8d 50 01             	lea    0x1(%eax),%edx
  800fc1:	89 55 10             	mov    %edx,0x10(%ebp)
  800fc4:	8a 00                	mov    (%eax),%al
  800fc6:	0f b6 d8             	movzbl %al,%ebx
  800fc9:	83 fb 25             	cmp    $0x25,%ebx
  800fcc:	75 d6                	jne    800fa4 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800fce:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800fd2:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800fd9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800fe0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800fe7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fee:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff1:	8d 50 01             	lea    0x1(%eax),%edx
  800ff4:	89 55 10             	mov    %edx,0x10(%ebp)
  800ff7:	8a 00                	mov    (%eax),%al
  800ff9:	0f b6 d8             	movzbl %al,%ebx
  800ffc:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800fff:	83 f8 5b             	cmp    $0x5b,%eax
  801002:	0f 87 3d 03 00 00    	ja     801345 <vprintfmt+0x3ab>
  801008:	8b 04 85 78 3a 80 00 	mov    0x803a78(,%eax,4),%eax
  80100f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  801011:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801015:	eb d7                	jmp    800fee <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801017:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80101b:	eb d1                	jmp    800fee <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80101d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801024:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801027:	89 d0                	mov    %edx,%eax
  801029:	c1 e0 02             	shl    $0x2,%eax
  80102c:	01 d0                	add    %edx,%eax
  80102e:	01 c0                	add    %eax,%eax
  801030:	01 d8                	add    %ebx,%eax
  801032:	83 e8 30             	sub    $0x30,%eax
  801035:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801038:	8b 45 10             	mov    0x10(%ebp),%eax
  80103b:	8a 00                	mov    (%eax),%al
  80103d:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  801040:	83 fb 2f             	cmp    $0x2f,%ebx
  801043:	7e 3e                	jle    801083 <vprintfmt+0xe9>
  801045:	83 fb 39             	cmp    $0x39,%ebx
  801048:	7f 39                	jg     801083 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80104a:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80104d:	eb d5                	jmp    801024 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80104f:	8b 45 14             	mov    0x14(%ebp),%eax
  801052:	83 c0 04             	add    $0x4,%eax
  801055:	89 45 14             	mov    %eax,0x14(%ebp)
  801058:	8b 45 14             	mov    0x14(%ebp),%eax
  80105b:	83 e8 04             	sub    $0x4,%eax
  80105e:	8b 00                	mov    (%eax),%eax
  801060:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801063:	eb 1f                	jmp    801084 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801065:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801069:	79 83                	jns    800fee <vprintfmt+0x54>
				width = 0;
  80106b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801072:	e9 77 ff ff ff       	jmp    800fee <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801077:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80107e:	e9 6b ff ff ff       	jmp    800fee <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801083:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801084:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801088:	0f 89 60 ff ff ff    	jns    800fee <vprintfmt+0x54>
				width = precision, precision = -1;
  80108e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801091:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801094:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80109b:	e9 4e ff ff ff       	jmp    800fee <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8010a0:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8010a3:	e9 46 ff ff ff       	jmp    800fee <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8010a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8010ab:	83 c0 04             	add    $0x4,%eax
  8010ae:	89 45 14             	mov    %eax,0x14(%ebp)
  8010b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8010b4:	83 e8 04             	sub    $0x4,%eax
  8010b7:	8b 00                	mov    (%eax),%eax
  8010b9:	83 ec 08             	sub    $0x8,%esp
  8010bc:	ff 75 0c             	pushl  0xc(%ebp)
  8010bf:	50                   	push   %eax
  8010c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c3:	ff d0                	call   *%eax
  8010c5:	83 c4 10             	add    $0x10,%esp
			break;
  8010c8:	e9 9b 02 00 00       	jmp    801368 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8010d0:	83 c0 04             	add    $0x4,%eax
  8010d3:	89 45 14             	mov    %eax,0x14(%ebp)
  8010d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8010d9:	83 e8 04             	sub    $0x4,%eax
  8010dc:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8010de:	85 db                	test   %ebx,%ebx
  8010e0:	79 02                	jns    8010e4 <vprintfmt+0x14a>
				err = -err;
  8010e2:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8010e4:	83 fb 64             	cmp    $0x64,%ebx
  8010e7:	7f 0b                	jg     8010f4 <vprintfmt+0x15a>
  8010e9:	8b 34 9d c0 38 80 00 	mov    0x8038c0(,%ebx,4),%esi
  8010f0:	85 f6                	test   %esi,%esi
  8010f2:	75 19                	jne    80110d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010f4:	53                   	push   %ebx
  8010f5:	68 65 3a 80 00       	push   $0x803a65
  8010fa:	ff 75 0c             	pushl  0xc(%ebp)
  8010fd:	ff 75 08             	pushl  0x8(%ebp)
  801100:	e8 70 02 00 00       	call   801375 <printfmt>
  801105:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801108:	e9 5b 02 00 00       	jmp    801368 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80110d:	56                   	push   %esi
  80110e:	68 6e 3a 80 00       	push   $0x803a6e
  801113:	ff 75 0c             	pushl  0xc(%ebp)
  801116:	ff 75 08             	pushl  0x8(%ebp)
  801119:	e8 57 02 00 00       	call   801375 <printfmt>
  80111e:	83 c4 10             	add    $0x10,%esp
			break;
  801121:	e9 42 02 00 00       	jmp    801368 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801126:	8b 45 14             	mov    0x14(%ebp),%eax
  801129:	83 c0 04             	add    $0x4,%eax
  80112c:	89 45 14             	mov    %eax,0x14(%ebp)
  80112f:	8b 45 14             	mov    0x14(%ebp),%eax
  801132:	83 e8 04             	sub    $0x4,%eax
  801135:	8b 30                	mov    (%eax),%esi
  801137:	85 f6                	test   %esi,%esi
  801139:	75 05                	jne    801140 <vprintfmt+0x1a6>
				p = "(null)";
  80113b:	be 71 3a 80 00       	mov    $0x803a71,%esi
			if (width > 0 && padc != '-')
  801140:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801144:	7e 6d                	jle    8011b3 <vprintfmt+0x219>
  801146:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80114a:	74 67                	je     8011b3 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80114c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80114f:	83 ec 08             	sub    $0x8,%esp
  801152:	50                   	push   %eax
  801153:	56                   	push   %esi
  801154:	e8 1e 03 00 00       	call   801477 <strnlen>
  801159:	83 c4 10             	add    $0x10,%esp
  80115c:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80115f:	eb 16                	jmp    801177 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801161:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801165:	83 ec 08             	sub    $0x8,%esp
  801168:	ff 75 0c             	pushl  0xc(%ebp)
  80116b:	50                   	push   %eax
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
  80116f:	ff d0                	call   *%eax
  801171:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801174:	ff 4d e4             	decl   -0x1c(%ebp)
  801177:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80117b:	7f e4                	jg     801161 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80117d:	eb 34                	jmp    8011b3 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80117f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801183:	74 1c                	je     8011a1 <vprintfmt+0x207>
  801185:	83 fb 1f             	cmp    $0x1f,%ebx
  801188:	7e 05                	jle    80118f <vprintfmt+0x1f5>
  80118a:	83 fb 7e             	cmp    $0x7e,%ebx
  80118d:	7e 12                	jle    8011a1 <vprintfmt+0x207>
					putch('?', putdat);
  80118f:	83 ec 08             	sub    $0x8,%esp
  801192:	ff 75 0c             	pushl  0xc(%ebp)
  801195:	6a 3f                	push   $0x3f
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	ff d0                	call   *%eax
  80119c:	83 c4 10             	add    $0x10,%esp
  80119f:	eb 0f                	jmp    8011b0 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8011a1:	83 ec 08             	sub    $0x8,%esp
  8011a4:	ff 75 0c             	pushl  0xc(%ebp)
  8011a7:	53                   	push   %ebx
  8011a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ab:	ff d0                	call   *%eax
  8011ad:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8011b0:	ff 4d e4             	decl   -0x1c(%ebp)
  8011b3:	89 f0                	mov    %esi,%eax
  8011b5:	8d 70 01             	lea    0x1(%eax),%esi
  8011b8:	8a 00                	mov    (%eax),%al
  8011ba:	0f be d8             	movsbl %al,%ebx
  8011bd:	85 db                	test   %ebx,%ebx
  8011bf:	74 24                	je     8011e5 <vprintfmt+0x24b>
  8011c1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011c5:	78 b8                	js     80117f <vprintfmt+0x1e5>
  8011c7:	ff 4d e0             	decl   -0x20(%ebp)
  8011ca:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011ce:	79 af                	jns    80117f <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011d0:	eb 13                	jmp    8011e5 <vprintfmt+0x24b>
				putch(' ', putdat);
  8011d2:	83 ec 08             	sub    $0x8,%esp
  8011d5:	ff 75 0c             	pushl  0xc(%ebp)
  8011d8:	6a 20                	push   $0x20
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	ff d0                	call   *%eax
  8011df:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011e2:	ff 4d e4             	decl   -0x1c(%ebp)
  8011e5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011e9:	7f e7                	jg     8011d2 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8011eb:	e9 78 01 00 00       	jmp    801368 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011f0:	83 ec 08             	sub    $0x8,%esp
  8011f3:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f6:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f9:	50                   	push   %eax
  8011fa:	e8 3c fd ff ff       	call   800f3b <getint>
  8011ff:	83 c4 10             	add    $0x10,%esp
  801202:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801205:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801208:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80120b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80120e:	85 d2                	test   %edx,%edx
  801210:	79 23                	jns    801235 <vprintfmt+0x29b>
				putch('-', putdat);
  801212:	83 ec 08             	sub    $0x8,%esp
  801215:	ff 75 0c             	pushl  0xc(%ebp)
  801218:	6a 2d                	push   $0x2d
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	ff d0                	call   *%eax
  80121f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801222:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801225:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801228:	f7 d8                	neg    %eax
  80122a:	83 d2 00             	adc    $0x0,%edx
  80122d:	f7 da                	neg    %edx
  80122f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801232:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801235:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80123c:	e9 bc 00 00 00       	jmp    8012fd <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801241:	83 ec 08             	sub    $0x8,%esp
  801244:	ff 75 e8             	pushl  -0x18(%ebp)
  801247:	8d 45 14             	lea    0x14(%ebp),%eax
  80124a:	50                   	push   %eax
  80124b:	e8 84 fc ff ff       	call   800ed4 <getuint>
  801250:	83 c4 10             	add    $0x10,%esp
  801253:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801256:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801259:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801260:	e9 98 00 00 00       	jmp    8012fd <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801265:	83 ec 08             	sub    $0x8,%esp
  801268:	ff 75 0c             	pushl  0xc(%ebp)
  80126b:	6a 58                	push   $0x58
  80126d:	8b 45 08             	mov    0x8(%ebp),%eax
  801270:	ff d0                	call   *%eax
  801272:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801275:	83 ec 08             	sub    $0x8,%esp
  801278:	ff 75 0c             	pushl  0xc(%ebp)
  80127b:	6a 58                	push   $0x58
  80127d:	8b 45 08             	mov    0x8(%ebp),%eax
  801280:	ff d0                	call   *%eax
  801282:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801285:	83 ec 08             	sub    $0x8,%esp
  801288:	ff 75 0c             	pushl  0xc(%ebp)
  80128b:	6a 58                	push   $0x58
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
  801290:	ff d0                	call   *%eax
  801292:	83 c4 10             	add    $0x10,%esp
			break;
  801295:	e9 ce 00 00 00       	jmp    801368 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80129a:	83 ec 08             	sub    $0x8,%esp
  80129d:	ff 75 0c             	pushl  0xc(%ebp)
  8012a0:	6a 30                	push   $0x30
  8012a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a5:	ff d0                	call   *%eax
  8012a7:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8012aa:	83 ec 08             	sub    $0x8,%esp
  8012ad:	ff 75 0c             	pushl  0xc(%ebp)
  8012b0:	6a 78                	push   $0x78
  8012b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b5:	ff d0                	call   *%eax
  8012b7:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8012ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8012bd:	83 c0 04             	add    $0x4,%eax
  8012c0:	89 45 14             	mov    %eax,0x14(%ebp)
  8012c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c6:	83 e8 04             	sub    $0x4,%eax
  8012c9:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ce:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8012d5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8012dc:	eb 1f                	jmp    8012fd <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8012de:	83 ec 08             	sub    $0x8,%esp
  8012e1:	ff 75 e8             	pushl  -0x18(%ebp)
  8012e4:	8d 45 14             	lea    0x14(%ebp),%eax
  8012e7:	50                   	push   %eax
  8012e8:	e8 e7 fb ff ff       	call   800ed4 <getuint>
  8012ed:	83 c4 10             	add    $0x10,%esp
  8012f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012f6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012fd:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801301:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801304:	83 ec 04             	sub    $0x4,%esp
  801307:	52                   	push   %edx
  801308:	ff 75 e4             	pushl  -0x1c(%ebp)
  80130b:	50                   	push   %eax
  80130c:	ff 75 f4             	pushl  -0xc(%ebp)
  80130f:	ff 75 f0             	pushl  -0x10(%ebp)
  801312:	ff 75 0c             	pushl  0xc(%ebp)
  801315:	ff 75 08             	pushl  0x8(%ebp)
  801318:	e8 00 fb ff ff       	call   800e1d <printnum>
  80131d:	83 c4 20             	add    $0x20,%esp
			break;
  801320:	eb 46                	jmp    801368 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801322:	83 ec 08             	sub    $0x8,%esp
  801325:	ff 75 0c             	pushl  0xc(%ebp)
  801328:	53                   	push   %ebx
  801329:	8b 45 08             	mov    0x8(%ebp),%eax
  80132c:	ff d0                	call   *%eax
  80132e:	83 c4 10             	add    $0x10,%esp
			break;
  801331:	eb 35                	jmp    801368 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801333:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80133a:	eb 2c                	jmp    801368 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80133c:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801343:	eb 23                	jmp    801368 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801345:	83 ec 08             	sub    $0x8,%esp
  801348:	ff 75 0c             	pushl  0xc(%ebp)
  80134b:	6a 25                	push   $0x25
  80134d:	8b 45 08             	mov    0x8(%ebp),%eax
  801350:	ff d0                	call   *%eax
  801352:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801355:	ff 4d 10             	decl   0x10(%ebp)
  801358:	eb 03                	jmp    80135d <vprintfmt+0x3c3>
  80135a:	ff 4d 10             	decl   0x10(%ebp)
  80135d:	8b 45 10             	mov    0x10(%ebp),%eax
  801360:	48                   	dec    %eax
  801361:	8a 00                	mov    (%eax),%al
  801363:	3c 25                	cmp    $0x25,%al
  801365:	75 f3                	jne    80135a <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801367:	90                   	nop
		}
	}
  801368:	e9 35 fc ff ff       	jmp    800fa2 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80136d:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80136e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801371:	5b                   	pop    %ebx
  801372:	5e                   	pop    %esi
  801373:	5d                   	pop    %ebp
  801374:	c3                   	ret    

00801375 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801375:	55                   	push   %ebp
  801376:	89 e5                	mov    %esp,%ebp
  801378:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80137b:	8d 45 10             	lea    0x10(%ebp),%eax
  80137e:	83 c0 04             	add    $0x4,%eax
  801381:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801384:	8b 45 10             	mov    0x10(%ebp),%eax
  801387:	ff 75 f4             	pushl  -0xc(%ebp)
  80138a:	50                   	push   %eax
  80138b:	ff 75 0c             	pushl  0xc(%ebp)
  80138e:	ff 75 08             	pushl  0x8(%ebp)
  801391:	e8 04 fc ff ff       	call   800f9a <vprintfmt>
  801396:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801399:	90                   	nop
  80139a:	c9                   	leave  
  80139b:	c3                   	ret    

0080139c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80139f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a2:	8b 40 08             	mov    0x8(%eax),%eax
  8013a5:	8d 50 01             	lea    0x1(%eax),%edx
  8013a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ab:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8013ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b1:	8b 10                	mov    (%eax),%edx
  8013b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b6:	8b 40 04             	mov    0x4(%eax),%eax
  8013b9:	39 c2                	cmp    %eax,%edx
  8013bb:	73 12                	jae    8013cf <sprintputch+0x33>
		*b->buf++ = ch;
  8013bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c0:	8b 00                	mov    (%eax),%eax
  8013c2:	8d 48 01             	lea    0x1(%eax),%ecx
  8013c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c8:	89 0a                	mov    %ecx,(%edx)
  8013ca:	8b 55 08             	mov    0x8(%ebp),%edx
  8013cd:	88 10                	mov    %dl,(%eax)
}
  8013cf:	90                   	nop
  8013d0:	5d                   	pop    %ebp
  8013d1:	c3                   	ret    

008013d2 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013d2:	55                   	push   %ebp
  8013d3:	89 e5                	mov    %esp,%ebp
  8013d5:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8013d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013db:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8013de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e7:	01 d0                	add    %edx,%eax
  8013e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013ec:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013f7:	74 06                	je     8013ff <vsnprintf+0x2d>
  8013f9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013fd:	7f 07                	jg     801406 <vsnprintf+0x34>
		return -E_INVAL;
  8013ff:	b8 03 00 00 00       	mov    $0x3,%eax
  801404:	eb 20                	jmp    801426 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801406:	ff 75 14             	pushl  0x14(%ebp)
  801409:	ff 75 10             	pushl  0x10(%ebp)
  80140c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80140f:	50                   	push   %eax
  801410:	68 9c 13 80 00       	push   $0x80139c
  801415:	e8 80 fb ff ff       	call   800f9a <vprintfmt>
  80141a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80141d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801420:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801423:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801426:	c9                   	leave  
  801427:	c3                   	ret    

00801428 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801428:	55                   	push   %ebp
  801429:	89 e5                	mov    %esp,%ebp
  80142b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80142e:	8d 45 10             	lea    0x10(%ebp),%eax
  801431:	83 c0 04             	add    $0x4,%eax
  801434:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801437:	8b 45 10             	mov    0x10(%ebp),%eax
  80143a:	ff 75 f4             	pushl  -0xc(%ebp)
  80143d:	50                   	push   %eax
  80143e:	ff 75 0c             	pushl  0xc(%ebp)
  801441:	ff 75 08             	pushl  0x8(%ebp)
  801444:	e8 89 ff ff ff       	call   8013d2 <vsnprintf>
  801449:	83 c4 10             	add    $0x10,%esp
  80144c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80144f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801452:	c9                   	leave  
  801453:	c3                   	ret    

00801454 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801454:	55                   	push   %ebp
  801455:	89 e5                	mov    %esp,%ebp
  801457:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80145a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801461:	eb 06                	jmp    801469 <strlen+0x15>
		n++;
  801463:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801466:	ff 45 08             	incl   0x8(%ebp)
  801469:	8b 45 08             	mov    0x8(%ebp),%eax
  80146c:	8a 00                	mov    (%eax),%al
  80146e:	84 c0                	test   %al,%al
  801470:	75 f1                	jne    801463 <strlen+0xf>
		n++;
	return n;
  801472:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801475:	c9                   	leave  
  801476:	c3                   	ret    

00801477 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801477:	55                   	push   %ebp
  801478:	89 e5                	mov    %esp,%ebp
  80147a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80147d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801484:	eb 09                	jmp    80148f <strnlen+0x18>
		n++;
  801486:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801489:	ff 45 08             	incl   0x8(%ebp)
  80148c:	ff 4d 0c             	decl   0xc(%ebp)
  80148f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801493:	74 09                	je     80149e <strnlen+0x27>
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	84 c0                	test   %al,%al
  80149c:	75 e8                	jne    801486 <strnlen+0xf>
		n++;
	return n;
  80149e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014a1:	c9                   	leave  
  8014a2:	c3                   	ret    

008014a3 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8014a3:	55                   	push   %ebp
  8014a4:	89 e5                	mov    %esp,%ebp
  8014a6:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8014a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ac:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8014af:	90                   	nop
  8014b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b3:	8d 50 01             	lea    0x1(%eax),%edx
  8014b6:	89 55 08             	mov    %edx,0x8(%ebp)
  8014b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014bc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014bf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014c2:	8a 12                	mov    (%edx),%dl
  8014c4:	88 10                	mov    %dl,(%eax)
  8014c6:	8a 00                	mov    (%eax),%al
  8014c8:	84 c0                	test   %al,%al
  8014ca:	75 e4                	jne    8014b0 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014cf:	c9                   	leave  
  8014d0:	c3                   	ret    

008014d1 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014d1:	55                   	push   %ebp
  8014d2:	89 e5                	mov    %esp,%ebp
  8014d4:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014da:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014e4:	eb 1f                	jmp    801505 <strncpy+0x34>
		*dst++ = *src;
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	8d 50 01             	lea    0x1(%eax),%edx
  8014ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f2:	8a 12                	mov    (%edx),%dl
  8014f4:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f9:	8a 00                	mov    (%eax),%al
  8014fb:	84 c0                	test   %al,%al
  8014fd:	74 03                	je     801502 <strncpy+0x31>
			src++;
  8014ff:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801502:	ff 45 fc             	incl   -0x4(%ebp)
  801505:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801508:	3b 45 10             	cmp    0x10(%ebp),%eax
  80150b:	72 d9                	jb     8014e6 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80150d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801510:	c9                   	leave  
  801511:	c3                   	ret    

00801512 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801512:	55                   	push   %ebp
  801513:	89 e5                	mov    %esp,%ebp
  801515:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801518:	8b 45 08             	mov    0x8(%ebp),%eax
  80151b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80151e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801522:	74 30                	je     801554 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801524:	eb 16                	jmp    80153c <strlcpy+0x2a>
			*dst++ = *src++;
  801526:	8b 45 08             	mov    0x8(%ebp),%eax
  801529:	8d 50 01             	lea    0x1(%eax),%edx
  80152c:	89 55 08             	mov    %edx,0x8(%ebp)
  80152f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801532:	8d 4a 01             	lea    0x1(%edx),%ecx
  801535:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801538:	8a 12                	mov    (%edx),%dl
  80153a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80153c:	ff 4d 10             	decl   0x10(%ebp)
  80153f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801543:	74 09                	je     80154e <strlcpy+0x3c>
  801545:	8b 45 0c             	mov    0xc(%ebp),%eax
  801548:	8a 00                	mov    (%eax),%al
  80154a:	84 c0                	test   %al,%al
  80154c:	75 d8                	jne    801526 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801554:	8b 55 08             	mov    0x8(%ebp),%edx
  801557:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80155a:	29 c2                	sub    %eax,%edx
  80155c:	89 d0                	mov    %edx,%eax
}
  80155e:	c9                   	leave  
  80155f:	c3                   	ret    

00801560 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801560:	55                   	push   %ebp
  801561:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801563:	eb 06                	jmp    80156b <strcmp+0xb>
		p++, q++;
  801565:	ff 45 08             	incl   0x8(%ebp)
  801568:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	8a 00                	mov    (%eax),%al
  801570:	84 c0                	test   %al,%al
  801572:	74 0e                	je     801582 <strcmp+0x22>
  801574:	8b 45 08             	mov    0x8(%ebp),%eax
  801577:	8a 10                	mov    (%eax),%dl
  801579:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157c:	8a 00                	mov    (%eax),%al
  80157e:	38 c2                	cmp    %al,%dl
  801580:	74 e3                	je     801565 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801582:	8b 45 08             	mov    0x8(%ebp),%eax
  801585:	8a 00                	mov    (%eax),%al
  801587:	0f b6 d0             	movzbl %al,%edx
  80158a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158d:	8a 00                	mov    (%eax),%al
  80158f:	0f b6 c0             	movzbl %al,%eax
  801592:	29 c2                	sub    %eax,%edx
  801594:	89 d0                	mov    %edx,%eax
}
  801596:	5d                   	pop    %ebp
  801597:	c3                   	ret    

00801598 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801598:	55                   	push   %ebp
  801599:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80159b:	eb 09                	jmp    8015a6 <strncmp+0xe>
		n--, p++, q++;
  80159d:	ff 4d 10             	decl   0x10(%ebp)
  8015a0:	ff 45 08             	incl   0x8(%ebp)
  8015a3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8015a6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015aa:	74 17                	je     8015c3 <strncmp+0x2b>
  8015ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8015af:	8a 00                	mov    (%eax),%al
  8015b1:	84 c0                	test   %al,%al
  8015b3:	74 0e                	je     8015c3 <strncmp+0x2b>
  8015b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b8:	8a 10                	mov    (%eax),%dl
  8015ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bd:	8a 00                	mov    (%eax),%al
  8015bf:	38 c2                	cmp    %al,%dl
  8015c1:	74 da                	je     80159d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8015c3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015c7:	75 07                	jne    8015d0 <strncmp+0x38>
		return 0;
  8015c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8015ce:	eb 14                	jmp    8015e4 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d3:	8a 00                	mov    (%eax),%al
  8015d5:	0f b6 d0             	movzbl %al,%edx
  8015d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015db:	8a 00                	mov    (%eax),%al
  8015dd:	0f b6 c0             	movzbl %al,%eax
  8015e0:	29 c2                	sub    %eax,%edx
  8015e2:	89 d0                	mov    %edx,%eax
}
  8015e4:	5d                   	pop    %ebp
  8015e5:	c3                   	ret    

008015e6 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015e6:	55                   	push   %ebp
  8015e7:	89 e5                	mov    %esp,%ebp
  8015e9:	83 ec 04             	sub    $0x4,%esp
  8015ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015f2:	eb 12                	jmp    801606 <strchr+0x20>
		if (*s == c)
  8015f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f7:	8a 00                	mov    (%eax),%al
  8015f9:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015fc:	75 05                	jne    801603 <strchr+0x1d>
			return (char *) s;
  8015fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801601:	eb 11                	jmp    801614 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801603:	ff 45 08             	incl   0x8(%ebp)
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
  801609:	8a 00                	mov    (%eax),%al
  80160b:	84 c0                	test   %al,%al
  80160d:	75 e5                	jne    8015f4 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80160f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801614:	c9                   	leave  
  801615:	c3                   	ret    

00801616 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801616:	55                   	push   %ebp
  801617:	89 e5                	mov    %esp,%ebp
  801619:	83 ec 04             	sub    $0x4,%esp
  80161c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80161f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801622:	eb 0d                	jmp    801631 <strfind+0x1b>
		if (*s == c)
  801624:	8b 45 08             	mov    0x8(%ebp),%eax
  801627:	8a 00                	mov    (%eax),%al
  801629:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80162c:	74 0e                	je     80163c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80162e:	ff 45 08             	incl   0x8(%ebp)
  801631:	8b 45 08             	mov    0x8(%ebp),%eax
  801634:	8a 00                	mov    (%eax),%al
  801636:	84 c0                	test   %al,%al
  801638:	75 ea                	jne    801624 <strfind+0xe>
  80163a:	eb 01                	jmp    80163d <strfind+0x27>
		if (*s == c)
			break;
  80163c:	90                   	nop
	return (char *) s;
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
  801645:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801648:	8b 45 08             	mov    0x8(%ebp),%eax
  80164b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80164e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801652:	76 63                	jbe    8016b7 <memset+0x75>
		uint64 data_block = c;
  801654:	8b 45 0c             	mov    0xc(%ebp),%eax
  801657:	99                   	cltd   
  801658:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80165b:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80165e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801661:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801664:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801668:	c1 e0 08             	shl    $0x8,%eax
  80166b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80166e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801671:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801674:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801677:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80167b:	c1 e0 10             	shl    $0x10,%eax
  80167e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801681:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801684:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801687:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80168a:	89 c2                	mov    %eax,%edx
  80168c:	b8 00 00 00 00       	mov    $0x0,%eax
  801691:	09 45 f0             	or     %eax,-0x10(%ebp)
  801694:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801697:	eb 18                	jmp    8016b1 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801699:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80169c:	8d 41 08             	lea    0x8(%ecx),%eax
  80169f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8016a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016a8:	89 01                	mov    %eax,(%ecx)
  8016aa:	89 51 04             	mov    %edx,0x4(%ecx)
  8016ad:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8016b1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016b5:	77 e2                	ja     801699 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8016b7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016bb:	74 23                	je     8016e0 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8016bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016c3:	eb 0e                	jmp    8016d3 <memset+0x91>
			*p8++ = (uint8)c;
  8016c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016c8:	8d 50 01             	lea    0x1(%eax),%edx
  8016cb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d1:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016d9:	89 55 10             	mov    %edx,0x10(%ebp)
  8016dc:	85 c0                	test   %eax,%eax
  8016de:	75 e5                	jne    8016c5 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016e0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016e3:	c9                   	leave  
  8016e4:	c3                   	ret    

008016e5 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016e5:	55                   	push   %ebp
  8016e6:	89 e5                	mov    %esp,%ebp
  8016e8:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ee:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016f7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016fb:	76 24                	jbe    801721 <memcpy+0x3c>
		while(n >= 8){
  8016fd:	eb 1c                	jmp    80171b <memcpy+0x36>
			*d64 = *s64;
  8016ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801702:	8b 50 04             	mov    0x4(%eax),%edx
  801705:	8b 00                	mov    (%eax),%eax
  801707:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80170a:	89 01                	mov    %eax,(%ecx)
  80170c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80170f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801713:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801717:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80171b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80171f:	77 de                	ja     8016ff <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801721:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801725:	74 31                	je     801758 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801727:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80172a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80172d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801730:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801733:	eb 16                	jmp    80174b <memcpy+0x66>
			*d8++ = *s8++;
  801735:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801738:	8d 50 01             	lea    0x1(%eax),%edx
  80173b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80173e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801741:	8d 4a 01             	lea    0x1(%edx),%ecx
  801744:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801747:	8a 12                	mov    (%edx),%dl
  801749:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80174b:	8b 45 10             	mov    0x10(%ebp),%eax
  80174e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801751:	89 55 10             	mov    %edx,0x10(%ebp)
  801754:	85 c0                	test   %eax,%eax
  801756:	75 dd                	jne    801735 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801758:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80175b:	c9                   	leave  
  80175c:	c3                   	ret    

0080175d <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80175d:	55                   	push   %ebp
  80175e:	89 e5                	mov    %esp,%ebp
  801760:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801763:	8b 45 0c             	mov    0xc(%ebp),%eax
  801766:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80176f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801772:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801775:	73 50                	jae    8017c7 <memmove+0x6a>
  801777:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80177a:	8b 45 10             	mov    0x10(%ebp),%eax
  80177d:	01 d0                	add    %edx,%eax
  80177f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801782:	76 43                	jbe    8017c7 <memmove+0x6a>
		s += n;
  801784:	8b 45 10             	mov    0x10(%ebp),%eax
  801787:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80178a:	8b 45 10             	mov    0x10(%ebp),%eax
  80178d:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801790:	eb 10                	jmp    8017a2 <memmove+0x45>
			*--d = *--s;
  801792:	ff 4d f8             	decl   -0x8(%ebp)
  801795:	ff 4d fc             	decl   -0x4(%ebp)
  801798:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80179b:	8a 10                	mov    (%eax),%dl
  80179d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017a0:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8017a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8017a5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017a8:	89 55 10             	mov    %edx,0x10(%ebp)
  8017ab:	85 c0                	test   %eax,%eax
  8017ad:	75 e3                	jne    801792 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8017af:	eb 23                	jmp    8017d4 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8017b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017b4:	8d 50 01             	lea    0x1(%eax),%edx
  8017b7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017bd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8017c0:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8017c3:	8a 12                	mov    (%edx),%dl
  8017c5:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8017ca:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017cd:	89 55 10             	mov    %edx,0x10(%ebp)
  8017d0:	85 c0                	test   %eax,%eax
  8017d2:	75 dd                	jne    8017b1 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017d4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017d7:	c9                   	leave  
  8017d8:	c3                   	ret    

008017d9 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017d9:	55                   	push   %ebp
  8017da:	89 e5                	mov    %esp,%ebp
  8017dc:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017df:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e8:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017eb:	eb 2a                	jmp    801817 <memcmp+0x3e>
		if (*s1 != *s2)
  8017ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017f0:	8a 10                	mov    (%eax),%dl
  8017f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017f5:	8a 00                	mov    (%eax),%al
  8017f7:	38 c2                	cmp    %al,%dl
  8017f9:	74 16                	je     801811 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017fe:	8a 00                	mov    (%eax),%al
  801800:	0f b6 d0             	movzbl %al,%edx
  801803:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801806:	8a 00                	mov    (%eax),%al
  801808:	0f b6 c0             	movzbl %al,%eax
  80180b:	29 c2                	sub    %eax,%edx
  80180d:	89 d0                	mov    %edx,%eax
  80180f:	eb 18                	jmp    801829 <memcmp+0x50>
		s1++, s2++;
  801811:	ff 45 fc             	incl   -0x4(%ebp)
  801814:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801817:	8b 45 10             	mov    0x10(%ebp),%eax
  80181a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80181d:	89 55 10             	mov    %edx,0x10(%ebp)
  801820:	85 c0                	test   %eax,%eax
  801822:	75 c9                	jne    8017ed <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801824:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801829:	c9                   	leave  
  80182a:	c3                   	ret    

0080182b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80182b:	55                   	push   %ebp
  80182c:	89 e5                	mov    %esp,%ebp
  80182e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801831:	8b 55 08             	mov    0x8(%ebp),%edx
  801834:	8b 45 10             	mov    0x10(%ebp),%eax
  801837:	01 d0                	add    %edx,%eax
  801839:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80183c:	eb 15                	jmp    801853 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80183e:	8b 45 08             	mov    0x8(%ebp),%eax
  801841:	8a 00                	mov    (%eax),%al
  801843:	0f b6 d0             	movzbl %al,%edx
  801846:	8b 45 0c             	mov    0xc(%ebp),%eax
  801849:	0f b6 c0             	movzbl %al,%eax
  80184c:	39 c2                	cmp    %eax,%edx
  80184e:	74 0d                	je     80185d <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801850:	ff 45 08             	incl   0x8(%ebp)
  801853:	8b 45 08             	mov    0x8(%ebp),%eax
  801856:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801859:	72 e3                	jb     80183e <memfind+0x13>
  80185b:	eb 01                	jmp    80185e <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80185d:	90                   	nop
	return (void *) s;
  80185e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801861:	c9                   	leave  
  801862:	c3                   	ret    

00801863 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801863:	55                   	push   %ebp
  801864:	89 e5                	mov    %esp,%ebp
  801866:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801869:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801870:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801877:	eb 03                	jmp    80187c <strtol+0x19>
		s++;
  801879:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80187c:	8b 45 08             	mov    0x8(%ebp),%eax
  80187f:	8a 00                	mov    (%eax),%al
  801881:	3c 20                	cmp    $0x20,%al
  801883:	74 f4                	je     801879 <strtol+0x16>
  801885:	8b 45 08             	mov    0x8(%ebp),%eax
  801888:	8a 00                	mov    (%eax),%al
  80188a:	3c 09                	cmp    $0x9,%al
  80188c:	74 eb                	je     801879 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80188e:	8b 45 08             	mov    0x8(%ebp),%eax
  801891:	8a 00                	mov    (%eax),%al
  801893:	3c 2b                	cmp    $0x2b,%al
  801895:	75 05                	jne    80189c <strtol+0x39>
		s++;
  801897:	ff 45 08             	incl   0x8(%ebp)
  80189a:	eb 13                	jmp    8018af <strtol+0x4c>
	else if (*s == '-')
  80189c:	8b 45 08             	mov    0x8(%ebp),%eax
  80189f:	8a 00                	mov    (%eax),%al
  8018a1:	3c 2d                	cmp    $0x2d,%al
  8018a3:	75 0a                	jne    8018af <strtol+0x4c>
		s++, neg = 1;
  8018a5:	ff 45 08             	incl   0x8(%ebp)
  8018a8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8018af:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018b3:	74 06                	je     8018bb <strtol+0x58>
  8018b5:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8018b9:	75 20                	jne    8018db <strtol+0x78>
  8018bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018be:	8a 00                	mov    (%eax),%al
  8018c0:	3c 30                	cmp    $0x30,%al
  8018c2:	75 17                	jne    8018db <strtol+0x78>
  8018c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c7:	40                   	inc    %eax
  8018c8:	8a 00                	mov    (%eax),%al
  8018ca:	3c 78                	cmp    $0x78,%al
  8018cc:	75 0d                	jne    8018db <strtol+0x78>
		s += 2, base = 16;
  8018ce:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018d2:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018d9:	eb 28                	jmp    801903 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018df:	75 15                	jne    8018f6 <strtol+0x93>
  8018e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e4:	8a 00                	mov    (%eax),%al
  8018e6:	3c 30                	cmp    $0x30,%al
  8018e8:	75 0c                	jne    8018f6 <strtol+0x93>
		s++, base = 8;
  8018ea:	ff 45 08             	incl   0x8(%ebp)
  8018ed:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018f4:	eb 0d                	jmp    801903 <strtol+0xa0>
	else if (base == 0)
  8018f6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018fa:	75 07                	jne    801903 <strtol+0xa0>
		base = 10;
  8018fc:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801903:	8b 45 08             	mov    0x8(%ebp),%eax
  801906:	8a 00                	mov    (%eax),%al
  801908:	3c 2f                	cmp    $0x2f,%al
  80190a:	7e 19                	jle    801925 <strtol+0xc2>
  80190c:	8b 45 08             	mov    0x8(%ebp),%eax
  80190f:	8a 00                	mov    (%eax),%al
  801911:	3c 39                	cmp    $0x39,%al
  801913:	7f 10                	jg     801925 <strtol+0xc2>
			dig = *s - '0';
  801915:	8b 45 08             	mov    0x8(%ebp),%eax
  801918:	8a 00                	mov    (%eax),%al
  80191a:	0f be c0             	movsbl %al,%eax
  80191d:	83 e8 30             	sub    $0x30,%eax
  801920:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801923:	eb 42                	jmp    801967 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801925:	8b 45 08             	mov    0x8(%ebp),%eax
  801928:	8a 00                	mov    (%eax),%al
  80192a:	3c 60                	cmp    $0x60,%al
  80192c:	7e 19                	jle    801947 <strtol+0xe4>
  80192e:	8b 45 08             	mov    0x8(%ebp),%eax
  801931:	8a 00                	mov    (%eax),%al
  801933:	3c 7a                	cmp    $0x7a,%al
  801935:	7f 10                	jg     801947 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801937:	8b 45 08             	mov    0x8(%ebp),%eax
  80193a:	8a 00                	mov    (%eax),%al
  80193c:	0f be c0             	movsbl %al,%eax
  80193f:	83 e8 57             	sub    $0x57,%eax
  801942:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801945:	eb 20                	jmp    801967 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801947:	8b 45 08             	mov    0x8(%ebp),%eax
  80194a:	8a 00                	mov    (%eax),%al
  80194c:	3c 40                	cmp    $0x40,%al
  80194e:	7e 39                	jle    801989 <strtol+0x126>
  801950:	8b 45 08             	mov    0x8(%ebp),%eax
  801953:	8a 00                	mov    (%eax),%al
  801955:	3c 5a                	cmp    $0x5a,%al
  801957:	7f 30                	jg     801989 <strtol+0x126>
			dig = *s - 'A' + 10;
  801959:	8b 45 08             	mov    0x8(%ebp),%eax
  80195c:	8a 00                	mov    (%eax),%al
  80195e:	0f be c0             	movsbl %al,%eax
  801961:	83 e8 37             	sub    $0x37,%eax
  801964:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801967:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80196a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80196d:	7d 19                	jge    801988 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80196f:	ff 45 08             	incl   0x8(%ebp)
  801972:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801975:	0f af 45 10          	imul   0x10(%ebp),%eax
  801979:	89 c2                	mov    %eax,%edx
  80197b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80197e:	01 d0                	add    %edx,%eax
  801980:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801983:	e9 7b ff ff ff       	jmp    801903 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801988:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801989:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80198d:	74 08                	je     801997 <strtol+0x134>
		*endptr = (char *) s;
  80198f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801992:	8b 55 08             	mov    0x8(%ebp),%edx
  801995:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801997:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80199b:	74 07                	je     8019a4 <strtol+0x141>
  80199d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a0:	f7 d8                	neg    %eax
  8019a2:	eb 03                	jmp    8019a7 <strtol+0x144>
  8019a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019a7:	c9                   	leave  
  8019a8:	c3                   	ret    

008019a9 <ltostr>:

void
ltostr(long value, char *str)
{
  8019a9:	55                   	push   %ebp
  8019aa:	89 e5                	mov    %esp,%ebp
  8019ac:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8019af:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8019b6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8019bd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019c1:	79 13                	jns    8019d6 <ltostr+0x2d>
	{
		neg = 1;
  8019c3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019cd:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019d0:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019d3:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d9:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019de:	99                   	cltd   
  8019df:	f7 f9                	idiv   %ecx
  8019e1:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e7:	8d 50 01             	lea    0x1(%eax),%edx
  8019ea:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019ed:	89 c2                	mov    %eax,%edx
  8019ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f2:	01 d0                	add    %edx,%eax
  8019f4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019f7:	83 c2 30             	add    $0x30,%edx
  8019fa:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019fc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019ff:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801a04:	f7 e9                	imul   %ecx
  801a06:	c1 fa 02             	sar    $0x2,%edx
  801a09:	89 c8                	mov    %ecx,%eax
  801a0b:	c1 f8 1f             	sar    $0x1f,%eax
  801a0e:	29 c2                	sub    %eax,%edx
  801a10:	89 d0                	mov    %edx,%eax
  801a12:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801a15:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a19:	75 bb                	jne    8019d6 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801a1b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801a22:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a25:	48                   	dec    %eax
  801a26:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a29:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a2d:	74 3d                	je     801a6c <ltostr+0xc3>
		start = 1 ;
  801a2f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a36:	eb 34                	jmp    801a6c <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a38:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3e:	01 d0                	add    %edx,%eax
  801a40:	8a 00                	mov    (%eax),%al
  801a42:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a45:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a48:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4b:	01 c2                	add    %eax,%edx
  801a4d:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a53:	01 c8                	add    %ecx,%eax
  801a55:	8a 00                	mov    (%eax),%al
  801a57:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a59:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a5f:	01 c2                	add    %eax,%edx
  801a61:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a64:	88 02                	mov    %al,(%edx)
		start++ ;
  801a66:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a69:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a6f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a72:	7c c4                	jl     801a38 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a74:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a77:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a7a:	01 d0                	add    %edx,%eax
  801a7c:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a7f:	90                   	nop
  801a80:	c9                   	leave  
  801a81:	c3                   	ret    

00801a82 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a82:	55                   	push   %ebp
  801a83:	89 e5                	mov    %esp,%ebp
  801a85:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a88:	ff 75 08             	pushl  0x8(%ebp)
  801a8b:	e8 c4 f9 ff ff       	call   801454 <strlen>
  801a90:	83 c4 04             	add    $0x4,%esp
  801a93:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a96:	ff 75 0c             	pushl  0xc(%ebp)
  801a99:	e8 b6 f9 ff ff       	call   801454 <strlen>
  801a9e:	83 c4 04             	add    $0x4,%esp
  801aa1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801aa4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801aab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ab2:	eb 17                	jmp    801acb <strcconcat+0x49>
		final[s] = str1[s] ;
  801ab4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ab7:	8b 45 10             	mov    0x10(%ebp),%eax
  801aba:	01 c2                	add    %eax,%edx
  801abc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801abf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac2:	01 c8                	add    %ecx,%eax
  801ac4:	8a 00                	mov    (%eax),%al
  801ac6:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801ac8:	ff 45 fc             	incl   -0x4(%ebp)
  801acb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ace:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801ad1:	7c e1                	jl     801ab4 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801ad3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ada:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801ae1:	eb 1f                	jmp    801b02 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ae3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ae6:	8d 50 01             	lea    0x1(%eax),%edx
  801ae9:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801aec:	89 c2                	mov    %eax,%edx
  801aee:	8b 45 10             	mov    0x10(%ebp),%eax
  801af1:	01 c2                	add    %eax,%edx
  801af3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801af6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801af9:	01 c8                	add    %ecx,%eax
  801afb:	8a 00                	mov    (%eax),%al
  801afd:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801aff:	ff 45 f8             	incl   -0x8(%ebp)
  801b02:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b05:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801b08:	7c d9                	jl     801ae3 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801b0a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b0d:	8b 45 10             	mov    0x10(%ebp),%eax
  801b10:	01 d0                	add    %edx,%eax
  801b12:	c6 00 00             	movb   $0x0,(%eax)
}
  801b15:	90                   	nop
  801b16:	c9                   	leave  
  801b17:	c3                   	ret    

00801b18 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801b18:	55                   	push   %ebp
  801b19:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801b1b:	8b 45 14             	mov    0x14(%ebp),%eax
  801b1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801b24:	8b 45 14             	mov    0x14(%ebp),%eax
  801b27:	8b 00                	mov    (%eax),%eax
  801b29:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b30:	8b 45 10             	mov    0x10(%ebp),%eax
  801b33:	01 d0                	add    %edx,%eax
  801b35:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b3b:	eb 0c                	jmp    801b49 <strsplit+0x31>
			*string++ = 0;
  801b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b40:	8d 50 01             	lea    0x1(%eax),%edx
  801b43:	89 55 08             	mov    %edx,0x8(%ebp)
  801b46:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b49:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4c:	8a 00                	mov    (%eax),%al
  801b4e:	84 c0                	test   %al,%al
  801b50:	74 18                	je     801b6a <strsplit+0x52>
  801b52:	8b 45 08             	mov    0x8(%ebp),%eax
  801b55:	8a 00                	mov    (%eax),%al
  801b57:	0f be c0             	movsbl %al,%eax
  801b5a:	50                   	push   %eax
  801b5b:	ff 75 0c             	pushl  0xc(%ebp)
  801b5e:	e8 83 fa ff ff       	call   8015e6 <strchr>
  801b63:	83 c4 08             	add    $0x8,%esp
  801b66:	85 c0                	test   %eax,%eax
  801b68:	75 d3                	jne    801b3d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6d:	8a 00                	mov    (%eax),%al
  801b6f:	84 c0                	test   %al,%al
  801b71:	74 5a                	je     801bcd <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b73:	8b 45 14             	mov    0x14(%ebp),%eax
  801b76:	8b 00                	mov    (%eax),%eax
  801b78:	83 f8 0f             	cmp    $0xf,%eax
  801b7b:	75 07                	jne    801b84 <strsplit+0x6c>
		{
			return 0;
  801b7d:	b8 00 00 00 00       	mov    $0x0,%eax
  801b82:	eb 66                	jmp    801bea <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b84:	8b 45 14             	mov    0x14(%ebp),%eax
  801b87:	8b 00                	mov    (%eax),%eax
  801b89:	8d 48 01             	lea    0x1(%eax),%ecx
  801b8c:	8b 55 14             	mov    0x14(%ebp),%edx
  801b8f:	89 0a                	mov    %ecx,(%edx)
  801b91:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b98:	8b 45 10             	mov    0x10(%ebp),%eax
  801b9b:	01 c2                	add    %eax,%edx
  801b9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba0:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ba2:	eb 03                	jmp    801ba7 <strsplit+0x8f>
			string++;
  801ba4:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  801baa:	8a 00                	mov    (%eax),%al
  801bac:	84 c0                	test   %al,%al
  801bae:	74 8b                	je     801b3b <strsplit+0x23>
  801bb0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb3:	8a 00                	mov    (%eax),%al
  801bb5:	0f be c0             	movsbl %al,%eax
  801bb8:	50                   	push   %eax
  801bb9:	ff 75 0c             	pushl  0xc(%ebp)
  801bbc:	e8 25 fa ff ff       	call   8015e6 <strchr>
  801bc1:	83 c4 08             	add    $0x8,%esp
  801bc4:	85 c0                	test   %eax,%eax
  801bc6:	74 dc                	je     801ba4 <strsplit+0x8c>
			string++;
	}
  801bc8:	e9 6e ff ff ff       	jmp    801b3b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801bcd:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801bce:	8b 45 14             	mov    0x14(%ebp),%eax
  801bd1:	8b 00                	mov    (%eax),%eax
  801bd3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bda:	8b 45 10             	mov    0x10(%ebp),%eax
  801bdd:	01 d0                	add    %edx,%eax
  801bdf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801be5:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bea:	c9                   	leave  
  801beb:	c3                   	ret    

00801bec <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bec:	55                   	push   %ebp
  801bed:	89 e5                	mov    %esp,%ebp
  801bef:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bf2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bf8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bff:	eb 4a                	jmp    801c4b <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801c01:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c04:	8b 45 08             	mov    0x8(%ebp),%eax
  801c07:	01 c2                	add    %eax,%edx
  801c09:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c0f:	01 c8                	add    %ecx,%eax
  801c11:	8a 00                	mov    (%eax),%al
  801c13:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801c15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c1b:	01 d0                	add    %edx,%eax
  801c1d:	8a 00                	mov    (%eax),%al
  801c1f:	3c 40                	cmp    $0x40,%al
  801c21:	7e 25                	jle    801c48 <str2lower+0x5c>
  801c23:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c26:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c29:	01 d0                	add    %edx,%eax
  801c2b:	8a 00                	mov    (%eax),%al
  801c2d:	3c 5a                	cmp    $0x5a,%al
  801c2f:	7f 17                	jg     801c48 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c31:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c34:	8b 45 08             	mov    0x8(%ebp),%eax
  801c37:	01 d0                	add    %edx,%eax
  801c39:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c3c:	8b 55 08             	mov    0x8(%ebp),%edx
  801c3f:	01 ca                	add    %ecx,%edx
  801c41:	8a 12                	mov    (%edx),%dl
  801c43:	83 c2 20             	add    $0x20,%edx
  801c46:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c48:	ff 45 fc             	incl   -0x4(%ebp)
  801c4b:	ff 75 0c             	pushl  0xc(%ebp)
  801c4e:	e8 01 f8 ff ff       	call   801454 <strlen>
  801c53:	83 c4 04             	add    $0x4,%esp
  801c56:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c59:	7f a6                	jg     801c01 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c5b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c5e:	c9                   	leave  
  801c5f:	c3                   	ret    

00801c60 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c60:	55                   	push   %ebp
  801c61:	89 e5                	mov    %esp,%ebp
  801c63:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c66:	a1 08 40 80 00       	mov    0x804008,%eax
  801c6b:	85 c0                	test   %eax,%eax
  801c6d:	74 2d                	je     801c9c <uheap_init+0x3c>
	{
		buddy_init();
  801c6f:	e8 e8 0c 00 00       	call   80295c <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c74:	e8 92 0b 00 00       	call   80280b <sys_get_uheap_strategy>
  801c79:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801c7e:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801c85:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c88:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801c8f:	00 00 80 
		__firstTimeFlag = 0;
  801c92:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801c99:	00 00 00 
	}
}
  801c9c:	90                   	nop
  801c9d:	c9                   	leave  
  801c9e:	c3                   	ret    

00801c9f <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801c9f:	55                   	push   %ebp
  801ca0:	89 e5                	mov    %esp,%ebp
  801ca2:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801ca5:	83 ec 0c             	sub    $0xc,%esp
  801ca8:	68 00 10 00 00       	push   $0x1000
  801cad:	e8 52 01 00 00       	call   801e04 <malloc>
  801cb2:	83 c4 10             	add    $0x10,%esp
  801cb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801cb8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cbc:	75 0a                	jne    801cc8 <create_buddy_space+0x29>
			return NULL;
  801cbe:	b8 00 00 00 00       	mov    $0x0,%eax
  801cc3:	e9 9f 00 00 00       	jmp    801d67 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801cc8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ccb:	a1 20 41 80 00       	mov    0x804120,%eax
  801cd0:	29 c2                	sub    %eax,%edx
  801cd2:	89 d0                	mov    %edx,%eax
  801cd4:	c1 e8 0c             	shr    $0xc,%eax
  801cd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801cda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cdd:	01 c0                	add    %eax,%eax
  801cdf:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801ce6:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801cea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ced:	05 00 08 00 00       	add    $0x800,%eax
  801cf2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801cf5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cf8:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801cfb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cfe:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801d02:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801d06:	75 14                	jne    801d1c <create_buddy_space+0x7d>
  801d08:	83 ec 04             	sub    $0x4,%esp
  801d0b:	68 e8 3b 80 00       	push   $0x803be8
  801d10:	6a 2f                	push   $0x2f
  801d12:	68 0b 3c 80 00       	push   $0x803c0b
  801d17:	e8 6b 13 00 00       	call   803087 <_panic>
  801d1c:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801d22:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d25:	89 50 02             	mov    %edx,0x2(%eax)
  801d28:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d2b:	8b 40 02             	mov    0x2(%eax),%eax
  801d2e:	85 c0                	test   %eax,%eax
  801d30:	74 0d                	je     801d3f <create_buddy_space+0xa0>
  801d32:	a1 10 41 80 00       	mov    0x804110,%eax
  801d37:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801d3a:	89 50 06             	mov    %edx,0x6(%eax)
  801d3d:	eb 08                	jmp    801d47 <create_buddy_space+0xa8>
  801d3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d42:	a3 14 41 80 00       	mov    %eax,0x804114
  801d47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d4a:	a3 10 41 80 00       	mov    %eax,0x804110
  801d4f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d52:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801d59:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801d5e:	40                   	inc    %eax
  801d5f:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801d64:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d67:	c9                   	leave  
  801d68:	c3                   	ret    

00801d69 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d69:	55                   	push   %ebp
  801d6a:	89 e5                	mov    %esp,%ebp
  801d6c:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801d6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d72:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801d75:	a1 20 41 80 00       	mov    0x804120,%eax
  801d7a:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801d7d:	72 16                	jb     801d95 <delete_buddy_space+0x2c>
  801d7f:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801d84:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801d87:	73 0c                	jae    801d95 <delete_buddy_space+0x2c>
  801d89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d8c:	25 ff 0f 00 00       	and    $0xfff,%eax
  801d91:	85 c0                	test   %eax,%eax
  801d93:	74 14                	je     801da9 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801d95:	ff 75 f4             	pushl  -0xc(%ebp)
  801d98:	68 18 3c 80 00       	push   $0x803c18
  801d9d:	6a 3e                	push   $0x3e
  801d9f:	68 0b 3c 80 00       	push   $0x803c0b
  801da4:	e8 de 12 00 00       	call   803087 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801da9:	a1 20 41 80 00       	mov    0x804120,%eax
  801dae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801db1:	29 c2                	sub    %eax,%edx
  801db3:	89 d0                	mov    %edx,%eax
  801db5:	c1 e8 0c             	shr    $0xc,%eax
  801db8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801dbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dbe:	01 c0                	add    %eax,%eax
  801dc0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801dc7:	c1 e8 1c             	shr    $0x1c,%eax
  801dca:	83 f8 02             	cmp    $0x2,%eax
  801dcd:	74 14                	je     801de3 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801dcf:	ff 75 f4             	pushl  -0xc(%ebp)
  801dd2:	68 44 3c 80 00       	push   $0x803c44
  801dd7:	6a 41                	push   $0x41
  801dd9:	68 0b 3c 80 00       	push   $0x803c0b
  801dde:	e8 a4 12 00 00       	call   803087 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801de3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de6:	01 c0                	add    %eax,%eax
  801de8:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801def:	01 00 00 10 
		free(va);
  801df3:	83 ec 0c             	sub    $0xc,%esp
  801df6:	ff 75 08             	pushl  0x8(%ebp)
  801df9:	e8 8e 02 00 00       	call   80208c <free>
  801dfe:	83 c4 10             	add    $0x10,%esp
}
  801e01:	90                   	nop
  801e02:	c9                   	leave  
  801e03:	c3                   	ret    

00801e04 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e04:	55                   	push   %ebp
  801e05:	89 e5                	mov    %esp,%ebp
  801e07:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e0a:	e8 51 fe ff ff       	call   801c60 <uheap_init>
	if (size == 0) return NULL ;
  801e0f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e13:	75 0a                	jne    801e1f <malloc+0x1b>
  801e15:	b8 00 00 00 00       	mov    $0x0,%eax
  801e1a:	e9 6b 02 00 00       	jmp    80208a <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801e1f:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801e26:	77 13                	ja     801e3b <malloc+0x37>
			return alloc_block(size);
  801e28:	83 ec 0c             	sub    $0xc,%esp
  801e2b:	ff 75 08             	pushl  0x8(%ebp)
  801e2e:	e8 e4 0b 00 00       	call   802a17 <alloc_block>
  801e33:	83 c4 10             	add    $0x10,%esp
  801e36:	e9 4f 02 00 00       	jmp    80208a <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801e3b:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e42:	76 0a                	jbe    801e4e <malloc+0x4a>
			return NULL;
  801e44:	b8 00 00 00 00       	mov    $0x0,%eax
  801e49:	e9 3c 02 00 00       	jmp    80208a <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801e4e:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801e55:	8b 55 08             	mov    0x8(%ebp),%edx
  801e58:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801e5b:	01 d0                	add    %edx,%eax
  801e5d:	48                   	dec    %eax
  801e5e:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801e61:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e64:	ba 00 00 00 00       	mov    $0x0,%edx
  801e69:	f7 75 d4             	divl   -0x2c(%ebp)
  801e6c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801e6f:	29 d0                	sub    %edx,%eax
  801e71:	c1 e8 0c             	shr    $0xc,%eax
  801e74:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801e77:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801e7e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801e81:	01 c0                	add    %eax,%eax
  801e83:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801e86:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801e89:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e90:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e93:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801e9a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801ea1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801ea8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801eaf:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801eb6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801ebd:	eb 64                	jmp    801f23 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801ebf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ec2:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801ec7:	01 c0                	add    %eax,%eax
  801ec9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ed0:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801ed5:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801ed8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801edb:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ede:	75 0e                	jne    801eee <malloc+0xea>
			{
				exLink = cur;
  801ee0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee3:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801ee6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee9:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801eec:	eb 3b                	jmp    801f29 <malloc+0x125>
			}
			if (len > wLen)
  801eee:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801ef1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ef4:	76 12                	jbe    801f08 <malloc+0x104>
			{
				wLen = len;
  801ef6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801ef9:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801efc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eff:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801f02:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f05:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801f08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801f0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f11:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801f16:	01 c0                	add    %eax,%eax
  801f18:	40                   	inc    %eax
  801f19:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f20:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  801f23:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801f27:	75 96                	jne    801ebf <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801f29:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f2d:	74 4f                	je     801f7e <malloc+0x17a>
		{
			idx = exLink - 1;
  801f2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f32:	48                   	dec    %eax
  801f33:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  801f36:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801f3a:	75 1c                	jne    801f58 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801f3c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f3f:	01 c0                	add    %eax,%eax
  801f41:	40                   	inc    %eax
  801f42:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801f49:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801f4c:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801f53:	e9 e2 00 00 00       	jmp    80203a <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  801f58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f5b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801f60:	01 c0                	add    %eax,%eax
  801f62:	8d 50 01             	lea    0x1(%eax),%edx
  801f65:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f68:	01 c0                	add    %eax,%eax
  801f6a:	40                   	inc    %eax
  801f6b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f72:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801f79:	e9 bc 00 00 00       	jmp    80203a <malloc+0x236>
		}
		else if (wLen > need)
  801f7e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f81:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801f84:	76 77                	jbe    801ffd <malloc+0x1f9>
		{
			idx = wLink - 1;
  801f86:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f89:	48                   	dec    %eax
  801f8a:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801f8d:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801f90:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f93:	01 d0                	add    %edx,%eax
  801f95:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  801f98:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801f9b:	01 c0                	add    %eax,%eax
  801f9d:	89 c2                	mov    %eax,%edx
  801f9f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fa2:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801fa5:	0d 00 00 00 30       	or     $0x30000000,%eax
  801faa:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801fb1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801fb4:	01 c0                	add    %eax,%eax
  801fb6:	8d 50 01             	lea    0x1(%eax),%edx
  801fb9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fbc:	01 c0                	add    %eax,%eax
  801fbe:	40                   	inc    %eax
  801fbf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fc6:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801fcd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801fd1:	75 12                	jne    801fe5 <malloc+0x1e1>
				__uhm[head] = r + 1;
  801fd3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801fd6:	8d 50 01             	lea    0x1(%eax),%edx
  801fd9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801fdc:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801fe3:	eb 55                	jmp    80203a <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801fe5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe8:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801fed:	01 c0                	add    %eax,%eax
  801fef:	40                   	inc    %eax
  801ff0:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801ff3:	42                   	inc    %edx
  801ff4:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801ffb:	eb 3d                	jmp    80203a <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801ffd:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  802003:	a1 20 41 80 00       	mov    0x804120,%eax
  802008:	29 c2                	sub    %eax,%edx
  80200a:	89 d0                	mov    %edx,%eax
  80200c:	c1 e8 0c             	shr    $0xc,%eax
  80200f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  802012:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802015:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802018:	01 d0                	add    %edx,%eax
  80201a:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80201d:	76 07                	jbe    802026 <malloc+0x222>
				return NULL;
  80201f:	b8 00 00 00 00       	mov    $0x0,%eax
  802024:	eb 64                	jmp    80208a <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  802026:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802029:	c1 e0 0c             	shl    $0xc,%eax
  80202c:	89 c2                	mov    %eax,%edx
  80202e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802033:	01 d0                	add    %edx,%eax
  802035:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  80203a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80203d:	01 c0                	add    %eax,%eax
  80203f:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802042:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  802048:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  80204f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802052:	01 c0                	add    %eax,%eax
  802054:	40                   	inc    %eax
  802055:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80205c:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  802060:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802063:	c1 e0 0c             	shl    $0xc,%eax
  802066:	89 c2                	mov    %eax,%edx
  802068:	a1 20 41 80 00       	mov    0x804120,%eax
  80206d:	01 d0                	add    %edx,%eax
  80206f:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  802072:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802075:	c1 e0 0c             	shl    $0xc,%eax
  802078:	83 ec 08             	sub    $0x8,%esp
  80207b:	50                   	push   %eax
  80207c:	ff 75 b8             	pushl  -0x48(%ebp)
  80207f:	e8 bc 08 00 00       	call   802940 <sys_allocate_user_mem>
  802084:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  802087:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80208a:	c9                   	leave  
  80208b:	c3                   	ret    

0080208c <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80208c:	55                   	push   %ebp
  80208d:	89 e5                	mov    %esp,%ebp
  80208f:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  802092:	8b 45 08             	mov    0x8(%ebp),%eax
  802095:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  802098:	a1 20 41 80 00       	mov    0x804120,%eax
  80209d:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8020a0:	72 0a                	jb     8020ac <free+0x20>
  8020a2:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8020a7:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8020aa:	72 17                	jb     8020c3 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8020ac:	ff 75 d4             	pushl  -0x2c(%ebp)
  8020af:	68 78 3c 80 00       	push   $0x803c78
  8020b4:	68 a8 00 00 00       	push   $0xa8
  8020b9:	68 0b 3c 80 00       	push   $0x803c0b
  8020be:	e8 c4 0f 00 00       	call   803087 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8020c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020c6:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8020c9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8020cc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8020d1:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8020d4:	a1 20 41 80 00       	mov    0x804120,%eax
  8020d9:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8020dc:	29 c2                	sub    %eax,%edx
  8020de:	89 d0                	mov    %edx,%eax
  8020e0:	c1 e8 0c             	shr    $0xc,%eax
  8020e3:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  8020e6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8020e9:	01 c0                	add    %eax,%eax
  8020eb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020f2:	c1 e8 1c             	shr    $0x1c,%eax
  8020f5:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  8020f8:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  8020fc:	75 1b                	jne    802119 <free+0x8d>
  8020fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802101:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802104:	74 13                	je     802119 <free+0x8d>
		{
			free_block(virtual_address);
  802106:	83 ec 0c             	sub    $0xc,%esp
  802109:	ff 75 08             	pushl  0x8(%ebp)
  80210c:	e8 d5 0b 00 00       	call   802ce6 <free_block>
  802111:	83 c4 10             	add    $0x10,%esp
			return;
  802114:	e9 58 02 00 00       	jmp    802371 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  802119:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  80211d:	75 08                	jne    802127 <free+0x9b>
  80211f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802122:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802125:	74 17                	je     80213e <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  802127:	ff 75 d4             	pushl  -0x2c(%ebp)
  80212a:	68 78 3c 80 00       	push   $0x803c78
  80212f:	68 b4 00 00 00       	push   $0xb4
  802134:	68 0b 3c 80 00       	push   $0x803c0b
  802139:	e8 49 0f 00 00       	call   803087 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  80213e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802141:	01 c0                	add    %eax,%eax
  802143:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80214a:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  80214f:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  802152:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802155:	c1 e0 0c             	shl    $0xc,%eax
  802158:	83 ec 08             	sub    $0x8,%esp
  80215b:	50                   	push   %eax
  80215c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80215f:	e8 c0 07 00 00       	call   802924 <sys_free_user_mem>
  802164:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  802167:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  80216e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802171:	01 c0                	add    %eax,%eax
  802173:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  802176:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  80217c:	a1 20 41 80 00       	mov    0x804120,%eax
  802181:	29 c2                	sub    %eax,%edx
  802183:	89 d0                	mov    %edx,%eax
  802185:	c1 e8 0c             	shr    $0xc,%eax
  802188:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  80218b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  802192:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802199:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80219c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021a3:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8021a6:	eb 21                	jmp    8021c9 <free+0x13d>
		{
			pp = prv;
  8021a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8021ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8021b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021b7:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021bc:	01 c0                	add    %eax,%eax
  8021be:	40                   	inc    %eax
  8021bf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021c6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8021c9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8021cd:	74 09                	je     8021d8 <free+0x14c>
  8021cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021d2:	48                   	dec    %eax
  8021d3:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8021d6:	72 d0                	jb     8021a8 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8021d8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8021db:	01 c0                	add    %eax,%eax
  8021dd:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021e4:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  8021e8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8021eb:	01 c0                	add    %eax,%eax
  8021ed:	40                   	inc    %eax
  8021ee:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021f5:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  8021f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8021fc:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8021ff:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802202:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802205:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802208:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80220b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80220e:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  802211:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802215:	74 6b                	je     802282 <free+0x1f6>
  802217:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80221a:	8d 48 ff             	lea    -0x1(%eax),%ecx
  80221d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802220:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802223:	01 d0                	add    %edx,%eax
  802225:	39 c1                	cmp    %eax,%ecx
  802227:	75 59                	jne    802282 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  802229:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80222c:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802231:	01 c0                	add    %eax,%eax
  802233:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80223a:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  80223f:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  802242:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802245:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80224a:	01 c0                	add    %eax,%eax
  80224c:	40                   	inc    %eax
  80224d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802254:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  802257:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80225a:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80225f:	01 c0                	add    %eax,%eax
  802261:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802268:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  80226c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80226f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802274:	01 c0                	add    %eax,%eax
  802276:	40                   	inc    %eax
  802277:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80227e:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  802282:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802286:	74 44                	je     8022cc <free+0x240>
  802288:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80228b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802290:	01 c0                	add    %eax,%eax
  802292:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802299:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  80229e:	89 c2                	mov    %eax,%edx
  8022a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022a3:	01 d0                	add    %edx,%eax
  8022a5:	48                   	dec    %eax
  8022a6:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8022a9:	75 21                	jne    8022cc <free+0x240>
		{
			start = prv - 1;
  8022ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022ae:	48                   	dec    %eax
  8022af:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8022b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022b5:	01 c0                	add    %eax,%eax
  8022b7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8022be:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8022c3:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  8022c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c9:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8022cc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8022cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022d2:	01 d0                	add    %edx,%eax
  8022d4:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  8022d7:	75 3e                	jne    802317 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  8022d9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022dc:	01 c0                	add    %eax,%eax
  8022de:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8022e5:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  8022e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022ec:	01 c0                	add    %eax,%eax
  8022ee:	40                   	inc    %eax
  8022ef:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8022f6:	00 00 00 00 
			link = 0;
  8022fa:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  802301:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802304:	c1 e0 0c             	shl    $0xc,%eax
  802307:	89 c2                	mov    %eax,%edx
  802309:	a1 20 41 80 00       	mov    0x804120,%eax
  80230e:	01 d0                	add    %edx,%eax
  802310:	a3 4c 40 80 00       	mov    %eax,0x80404c
  802315:	eb 2e                	jmp    802345 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  802317:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80231a:	01 c0                	add    %eax,%eax
  80231c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80231f:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  802325:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  80232c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80232f:	01 c0                	add    %eax,%eax
  802331:	8d 50 01             	lea    0x1(%eax),%edx
  802334:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802337:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  80233e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802341:	40                   	inc    %eax
  802342:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  802345:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802349:	75 0f                	jne    80235a <free+0x2ce>
			__uhm[head] = link;
  80234b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80234e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802351:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  802358:	eb 17                	jmp    802371 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  80235a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80235d:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802362:	01 c0                	add    %eax,%eax
  802364:	8d 50 01             	lea    0x1(%eax),%edx
  802367:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80236a:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  802371:	c9                   	leave  
  802372:	c3                   	ret    

00802373 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802373:	55                   	push   %ebp
  802374:	89 e5                	mov    %esp,%ebp
  802376:	83 ec 18             	sub    $0x18,%esp
  802379:	8b 45 10             	mov    0x10(%ebp),%eax
  80237c:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80237f:	e8 dc f8 ff ff       	call   801c60 <uheap_init>
	if (size == 0) return NULL ;
  802384:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802388:	75 07                	jne    802391 <smalloc+0x1e>
  80238a:	b8 00 00 00 00       	mov    $0x0,%eax
  80238f:	eb 17                	jmp    8023a8 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  802391:	83 ec 04             	sub    $0x4,%esp
  802394:	68 9c 3c 80 00       	push   $0x803c9c
  802399:	68 fa 00 00 00       	push   $0xfa
  80239e:	68 0b 3c 80 00       	push   $0x803c0b
  8023a3:	e8 df 0c 00 00       	call   803087 <_panic>
}
  8023a8:	c9                   	leave  
  8023a9:	c3                   	ret    

008023aa <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8023aa:	55                   	push   %ebp
  8023ab:	89 e5                	mov    %esp,%ebp
  8023ad:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8023b0:	e8 ab f8 ff ff       	call   801c60 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8023b5:	83 ec 04             	sub    $0x4,%esp
  8023b8:	68 c4 3c 80 00       	push   $0x803cc4
  8023bd:	68 0a 01 00 00       	push   $0x10a
  8023c2:	68 0b 3c 80 00       	push   $0x803c0b
  8023c7:	e8 bb 0c 00 00       	call   803087 <_panic>

008023cc <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8023cc:	55                   	push   %ebp
  8023cd:	89 e5                	mov    %esp,%ebp
  8023cf:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8023d2:	83 ec 04             	sub    $0x4,%esp
  8023d5:	68 e8 3c 80 00       	push   $0x803ce8
  8023da:	68 19 01 00 00       	push   $0x119
  8023df:	68 0b 3c 80 00       	push   $0x803c0b
  8023e4:	e8 9e 0c 00 00       	call   803087 <_panic>

008023e9 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8023e9:	55                   	push   %ebp
  8023ea:	89 e5                	mov    %esp,%ebp
  8023ec:	57                   	push   %edi
  8023ed:	56                   	push   %esi
  8023ee:	53                   	push   %ebx
  8023ef:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8023f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023fb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023fe:	8b 7d 18             	mov    0x18(%ebp),%edi
  802401:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802404:	cd 30                	int    $0x30
  802406:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802409:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80240c:	83 c4 10             	add    $0x10,%esp
  80240f:	5b                   	pop    %ebx
  802410:	5e                   	pop    %esi
  802411:	5f                   	pop    %edi
  802412:	5d                   	pop    %ebp
  802413:	c3                   	ret    

00802414 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802414:	55                   	push   %ebp
  802415:	89 e5                	mov    %esp,%ebp
  802417:	83 ec 04             	sub    $0x4,%esp
  80241a:	8b 45 10             	mov    0x10(%ebp),%eax
  80241d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802420:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802423:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802427:	8b 45 08             	mov    0x8(%ebp),%eax
  80242a:	6a 00                	push   $0x0
  80242c:	51                   	push   %ecx
  80242d:	52                   	push   %edx
  80242e:	ff 75 0c             	pushl  0xc(%ebp)
  802431:	50                   	push   %eax
  802432:	6a 00                	push   $0x0
  802434:	e8 b0 ff ff ff       	call   8023e9 <syscall>
  802439:	83 c4 18             	add    $0x18,%esp
}
  80243c:	90                   	nop
  80243d:	c9                   	leave  
  80243e:	c3                   	ret    

0080243f <sys_cgetc>:

int
sys_cgetc(void)
{
  80243f:	55                   	push   %ebp
  802440:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802442:	6a 00                	push   $0x0
  802444:	6a 00                	push   $0x0
  802446:	6a 00                	push   $0x0
  802448:	6a 00                	push   $0x0
  80244a:	6a 00                	push   $0x0
  80244c:	6a 02                	push   $0x2
  80244e:	e8 96 ff ff ff       	call   8023e9 <syscall>
  802453:	83 c4 18             	add    $0x18,%esp
}
  802456:	c9                   	leave  
  802457:	c3                   	ret    

00802458 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802458:	55                   	push   %ebp
  802459:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80245b:	6a 00                	push   $0x0
  80245d:	6a 00                	push   $0x0
  80245f:	6a 00                	push   $0x0
  802461:	6a 00                	push   $0x0
  802463:	6a 00                	push   $0x0
  802465:	6a 03                	push   $0x3
  802467:	e8 7d ff ff ff       	call   8023e9 <syscall>
  80246c:	83 c4 18             	add    $0x18,%esp
}
  80246f:	90                   	nop
  802470:	c9                   	leave  
  802471:	c3                   	ret    

00802472 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802472:	55                   	push   %ebp
  802473:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802475:	6a 00                	push   $0x0
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 04                	push   $0x4
  802481:	e8 63 ff ff ff       	call   8023e9 <syscall>
  802486:	83 c4 18             	add    $0x18,%esp
}
  802489:	90                   	nop
  80248a:	c9                   	leave  
  80248b:	c3                   	ret    

0080248c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80248c:	55                   	push   %ebp
  80248d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80248f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802492:	8b 45 08             	mov    0x8(%ebp),%eax
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	52                   	push   %edx
  80249c:	50                   	push   %eax
  80249d:	6a 08                	push   $0x8
  80249f:	e8 45 ff ff ff       	call   8023e9 <syscall>
  8024a4:	83 c4 18             	add    $0x18,%esp
}
  8024a7:	c9                   	leave  
  8024a8:	c3                   	ret    

008024a9 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024a9:	55                   	push   %ebp
  8024aa:	89 e5                	mov    %esp,%ebp
  8024ac:	56                   	push   %esi
  8024ad:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024ae:	8b 75 18             	mov    0x18(%ebp),%esi
  8024b1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024b4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8024bd:	56                   	push   %esi
  8024be:	53                   	push   %ebx
  8024bf:	51                   	push   %ecx
  8024c0:	52                   	push   %edx
  8024c1:	50                   	push   %eax
  8024c2:	6a 09                	push   $0x9
  8024c4:	e8 20 ff ff ff       	call   8023e9 <syscall>
  8024c9:	83 c4 18             	add    $0x18,%esp
}
  8024cc:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024cf:	5b                   	pop    %ebx
  8024d0:	5e                   	pop    %esi
  8024d1:	5d                   	pop    %ebp
  8024d2:	c3                   	ret    

008024d3 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024d3:	55                   	push   %ebp
  8024d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024d6:	6a 00                	push   $0x0
  8024d8:	6a 00                	push   $0x0
  8024da:	6a 00                	push   $0x0
  8024dc:	6a 00                	push   $0x0
  8024de:	ff 75 08             	pushl  0x8(%ebp)
  8024e1:	6a 0a                	push   $0xa
  8024e3:	e8 01 ff ff ff       	call   8023e9 <syscall>
  8024e8:	83 c4 18             	add    $0x18,%esp
}
  8024eb:	c9                   	leave  
  8024ec:	c3                   	ret    

008024ed <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8024ed:	55                   	push   %ebp
  8024ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8024f0:	6a 00                	push   $0x0
  8024f2:	6a 00                	push   $0x0
  8024f4:	6a 00                	push   $0x0
  8024f6:	ff 75 0c             	pushl  0xc(%ebp)
  8024f9:	ff 75 08             	pushl  0x8(%ebp)
  8024fc:	6a 0b                	push   $0xb
  8024fe:	e8 e6 fe ff ff       	call   8023e9 <syscall>
  802503:	83 c4 18             	add    $0x18,%esp
}
  802506:	c9                   	leave  
  802507:	c3                   	ret    

00802508 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802508:	55                   	push   %ebp
  802509:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80250b:	6a 00                	push   $0x0
  80250d:	6a 00                	push   $0x0
  80250f:	6a 00                	push   $0x0
  802511:	6a 00                	push   $0x0
  802513:	6a 00                	push   $0x0
  802515:	6a 0c                	push   $0xc
  802517:	e8 cd fe ff ff       	call   8023e9 <syscall>
  80251c:	83 c4 18             	add    $0x18,%esp
}
  80251f:	c9                   	leave  
  802520:	c3                   	ret    

00802521 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802521:	55                   	push   %ebp
  802522:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802524:	6a 00                	push   $0x0
  802526:	6a 00                	push   $0x0
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	6a 0d                	push   $0xd
  802530:	e8 b4 fe ff ff       	call   8023e9 <syscall>
  802535:	83 c4 18             	add    $0x18,%esp
}
  802538:	c9                   	leave  
  802539:	c3                   	ret    

0080253a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80253a:	55                   	push   %ebp
  80253b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	6a 00                	push   $0x0
  802543:	6a 00                	push   $0x0
  802545:	6a 00                	push   $0x0
  802547:	6a 0e                	push   $0xe
  802549:	e8 9b fe ff ff       	call   8023e9 <syscall>
  80254e:	83 c4 18             	add    $0x18,%esp
}
  802551:	c9                   	leave  
  802552:	c3                   	ret    

00802553 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802553:	55                   	push   %ebp
  802554:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802556:	6a 00                	push   $0x0
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 00                	push   $0x0
  802560:	6a 0f                	push   $0xf
  802562:	e8 82 fe ff ff       	call   8023e9 <syscall>
  802567:	83 c4 18             	add    $0x18,%esp
}
  80256a:	c9                   	leave  
  80256b:	c3                   	ret    

0080256c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80256c:	55                   	push   %ebp
  80256d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	ff 75 08             	pushl  0x8(%ebp)
  80257a:	6a 10                	push   $0x10
  80257c:	e8 68 fe ff ff       	call   8023e9 <syscall>
  802581:	83 c4 18             	add    $0x18,%esp
}
  802584:	c9                   	leave  
  802585:	c3                   	ret    

00802586 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802586:	55                   	push   %ebp
  802587:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802589:	6a 00                	push   $0x0
  80258b:	6a 00                	push   $0x0
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	6a 11                	push   $0x11
  802595:	e8 4f fe ff ff       	call   8023e9 <syscall>
  80259a:	83 c4 18             	add    $0x18,%esp
}
  80259d:	90                   	nop
  80259e:	c9                   	leave  
  80259f:	c3                   	ret    

008025a0 <sys_cputc>:

void
sys_cputc(const char c)
{
  8025a0:	55                   	push   %ebp
  8025a1:	89 e5                	mov    %esp,%ebp
  8025a3:	83 ec 04             	sub    $0x4,%esp
  8025a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025ac:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025b0:	6a 00                	push   $0x0
  8025b2:	6a 00                	push   $0x0
  8025b4:	6a 00                	push   $0x0
  8025b6:	6a 00                	push   $0x0
  8025b8:	50                   	push   %eax
  8025b9:	6a 01                	push   $0x1
  8025bb:	e8 29 fe ff ff       	call   8023e9 <syscall>
  8025c0:	83 c4 18             	add    $0x18,%esp
}
  8025c3:	90                   	nop
  8025c4:	c9                   	leave  
  8025c5:	c3                   	ret    

008025c6 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025c6:	55                   	push   %ebp
  8025c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025c9:	6a 00                	push   $0x0
  8025cb:	6a 00                	push   $0x0
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 00                	push   $0x0
  8025d1:	6a 00                	push   $0x0
  8025d3:	6a 14                	push   $0x14
  8025d5:	e8 0f fe ff ff       	call   8023e9 <syscall>
  8025da:	83 c4 18             	add    $0x18,%esp
}
  8025dd:	90                   	nop
  8025de:	c9                   	leave  
  8025df:	c3                   	ret    

008025e0 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025e0:	55                   	push   %ebp
  8025e1:	89 e5                	mov    %esp,%ebp
  8025e3:	83 ec 04             	sub    $0x4,%esp
  8025e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8025e9:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8025ec:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025ef:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8025f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f6:	6a 00                	push   $0x0
  8025f8:	51                   	push   %ecx
  8025f9:	52                   	push   %edx
  8025fa:	ff 75 0c             	pushl  0xc(%ebp)
  8025fd:	50                   	push   %eax
  8025fe:	6a 15                	push   $0x15
  802600:	e8 e4 fd ff ff       	call   8023e9 <syscall>
  802605:	83 c4 18             	add    $0x18,%esp
}
  802608:	c9                   	leave  
  802609:	c3                   	ret    

0080260a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80260a:	55                   	push   %ebp
  80260b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80260d:	8b 55 10             	mov    0x10(%ebp),%edx
  802610:	8b 45 0c             	mov    0xc(%ebp),%eax
  802613:	6a 00                	push   $0x0
  802615:	6a 00                	push   $0x0
  802617:	52                   	push   %edx
  802618:	50                   	push   %eax
  802619:	ff 75 08             	pushl  0x8(%ebp)
  80261c:	6a 16                	push   $0x16
  80261e:	e8 c6 fd ff ff       	call   8023e9 <syscall>
  802623:	83 c4 18             	add    $0x18,%esp
}
  802626:	c9                   	leave  
  802627:	c3                   	ret    

00802628 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802628:	55                   	push   %ebp
  802629:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80262b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80262e:	8b 45 08             	mov    0x8(%ebp),%eax
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	52                   	push   %edx
  802638:	50                   	push   %eax
  802639:	6a 17                	push   $0x17
  80263b:	e8 a9 fd ff ff       	call   8023e9 <syscall>
  802640:	83 c4 18             	add    $0x18,%esp
}
  802643:	c9                   	leave  
  802644:	c3                   	ret    

00802645 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802645:	55                   	push   %ebp
  802646:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802648:	8b 55 0c             	mov    0xc(%ebp),%edx
  80264b:	8b 45 08             	mov    0x8(%ebp),%eax
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 00                	push   $0x0
  802654:	52                   	push   %edx
  802655:	50                   	push   %eax
  802656:	6a 18                	push   $0x18
  802658:	e8 8c fd ff ff       	call   8023e9 <syscall>
  80265d:	83 c4 18             	add    $0x18,%esp
}
  802660:	c9                   	leave  
  802661:	c3                   	ret    

00802662 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802662:	55                   	push   %ebp
  802663:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802665:	8b 45 08             	mov    0x8(%ebp),%eax
  802668:	6a 00                	push   $0x0
  80266a:	ff 75 14             	pushl  0x14(%ebp)
  80266d:	ff 75 10             	pushl  0x10(%ebp)
  802670:	ff 75 0c             	pushl  0xc(%ebp)
  802673:	50                   	push   %eax
  802674:	6a 19                	push   $0x19
  802676:	e8 6e fd ff ff       	call   8023e9 <syscall>
  80267b:	83 c4 18             	add    $0x18,%esp
}
  80267e:	c9                   	leave  
  80267f:	c3                   	ret    

00802680 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802680:	55                   	push   %ebp
  802681:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802683:	8b 45 08             	mov    0x8(%ebp),%eax
  802686:	6a 00                	push   $0x0
  802688:	6a 00                	push   $0x0
  80268a:	6a 00                	push   $0x0
  80268c:	6a 00                	push   $0x0
  80268e:	50                   	push   %eax
  80268f:	6a 1a                	push   $0x1a
  802691:	e8 53 fd ff ff       	call   8023e9 <syscall>
  802696:	83 c4 18             	add    $0x18,%esp
}
  802699:	90                   	nop
  80269a:	c9                   	leave  
  80269b:	c3                   	ret    

0080269c <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80269c:	55                   	push   %ebp
  80269d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80269f:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a2:	6a 00                	push   $0x0
  8026a4:	6a 00                	push   $0x0
  8026a6:	6a 00                	push   $0x0
  8026a8:	6a 00                	push   $0x0
  8026aa:	50                   	push   %eax
  8026ab:	6a 1b                	push   $0x1b
  8026ad:	e8 37 fd ff ff       	call   8023e9 <syscall>
  8026b2:	83 c4 18             	add    $0x18,%esp
}
  8026b5:	c9                   	leave  
  8026b6:	c3                   	ret    

008026b7 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026b7:	55                   	push   %ebp
  8026b8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026ba:	6a 00                	push   $0x0
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 05                	push   $0x5
  8026c6:	e8 1e fd ff ff       	call   8023e9 <syscall>
  8026cb:	83 c4 18             	add    $0x18,%esp
}
  8026ce:	c9                   	leave  
  8026cf:	c3                   	ret    

008026d0 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026d0:	55                   	push   %ebp
  8026d1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026d3:	6a 00                	push   $0x0
  8026d5:	6a 00                	push   $0x0
  8026d7:	6a 00                	push   $0x0
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 06                	push   $0x6
  8026df:	e8 05 fd ff ff       	call   8023e9 <syscall>
  8026e4:	83 c4 18             	add    $0x18,%esp
}
  8026e7:	c9                   	leave  
  8026e8:	c3                   	ret    

008026e9 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8026e9:	55                   	push   %ebp
  8026ea:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	6a 00                	push   $0x0
  8026f6:	6a 07                	push   $0x7
  8026f8:	e8 ec fc ff ff       	call   8023e9 <syscall>
  8026fd:	83 c4 18             	add    $0x18,%esp
}
  802700:	c9                   	leave  
  802701:	c3                   	ret    

00802702 <sys_exit_env>:


void sys_exit_env(void)
{
  802702:	55                   	push   %ebp
  802703:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802705:	6a 00                	push   $0x0
  802707:	6a 00                	push   $0x0
  802709:	6a 00                	push   $0x0
  80270b:	6a 00                	push   $0x0
  80270d:	6a 00                	push   $0x0
  80270f:	6a 1c                	push   $0x1c
  802711:	e8 d3 fc ff ff       	call   8023e9 <syscall>
  802716:	83 c4 18             	add    $0x18,%esp
}
  802719:	90                   	nop
  80271a:	c9                   	leave  
  80271b:	c3                   	ret    

0080271c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80271c:	55                   	push   %ebp
  80271d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80271f:	6a 00                	push   $0x0
  802721:	6a 00                	push   $0x0
  802723:	ff 75 10             	pushl  0x10(%ebp)
  802726:	ff 75 0c             	pushl  0xc(%ebp)
  802729:	ff 75 08             	pushl  0x8(%ebp)
  80272c:	6a 13                	push   $0x13
  80272e:	e8 b6 fc ff ff       	call   8023e9 <syscall>
  802733:	83 c4 18             	add    $0x18,%esp
	return ;
  802736:	90                   	nop
}
  802737:	c9                   	leave  
  802738:	c3                   	ret    

00802739 <sys_rcr2>:
uint32 sys_rcr2()
{
  802739:	55                   	push   %ebp
  80273a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80273c:	6a 00                	push   $0x0
  80273e:	6a 00                	push   $0x0
  802740:	6a 00                	push   $0x0
  802742:	6a 00                	push   $0x0
  802744:	6a 00                	push   $0x0
  802746:	6a 1e                	push   $0x1e
  802748:	e8 9c fc ff ff       	call   8023e9 <syscall>
  80274d:	83 c4 18             	add    $0x18,%esp
}
  802750:	c9                   	leave  
  802751:	c3                   	ret    

00802752 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802752:	55                   	push   %ebp
  802753:	89 e5                	mov    %esp,%ebp
  802755:	83 ec 04             	sub    $0x4,%esp
  802758:	8b 45 08             	mov    0x8(%ebp),%eax
  80275b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80275e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802762:	6a 00                	push   $0x0
  802764:	6a 00                	push   $0x0
  802766:	6a 00                	push   $0x0
  802768:	6a 00                	push   $0x0
  80276a:	50                   	push   %eax
  80276b:	6a 1f                	push   $0x1f
  80276d:	e8 77 fc ff ff       	call   8023e9 <syscall>
  802772:	83 c4 18             	add    $0x18,%esp
	return ;
  802775:	90                   	nop
}
  802776:	c9                   	leave  
  802777:	c3                   	ret    

00802778 <rsttst>:
void rsttst()
{
  802778:	55                   	push   %ebp
  802779:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80277b:	6a 00                	push   $0x0
  80277d:	6a 00                	push   $0x0
  80277f:	6a 00                	push   $0x0
  802781:	6a 00                	push   $0x0
  802783:	6a 00                	push   $0x0
  802785:	6a 21                	push   $0x21
  802787:	e8 5d fc ff ff       	call   8023e9 <syscall>
  80278c:	83 c4 18             	add    $0x18,%esp
	return ;
  80278f:	90                   	nop
}
  802790:	c9                   	leave  
  802791:	c3                   	ret    

00802792 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802792:	55                   	push   %ebp
  802793:	89 e5                	mov    %esp,%ebp
  802795:	83 ec 04             	sub    $0x4,%esp
  802798:	8b 45 14             	mov    0x14(%ebp),%eax
  80279b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80279e:	8b 55 18             	mov    0x18(%ebp),%edx
  8027a1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027a5:	52                   	push   %edx
  8027a6:	50                   	push   %eax
  8027a7:	ff 75 10             	pushl  0x10(%ebp)
  8027aa:	ff 75 0c             	pushl  0xc(%ebp)
  8027ad:	ff 75 08             	pushl  0x8(%ebp)
  8027b0:	6a 20                	push   $0x20
  8027b2:	e8 32 fc ff ff       	call   8023e9 <syscall>
  8027b7:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ba:	90                   	nop
}
  8027bb:	c9                   	leave  
  8027bc:	c3                   	ret    

008027bd <chktst>:
void chktst(uint32 n)
{
  8027bd:	55                   	push   %ebp
  8027be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027c0:	6a 00                	push   $0x0
  8027c2:	6a 00                	push   $0x0
  8027c4:	6a 00                	push   $0x0
  8027c6:	6a 00                	push   $0x0
  8027c8:	ff 75 08             	pushl  0x8(%ebp)
  8027cb:	6a 22                	push   $0x22
  8027cd:	e8 17 fc ff ff       	call   8023e9 <syscall>
  8027d2:	83 c4 18             	add    $0x18,%esp
	return ;
  8027d5:	90                   	nop
}
  8027d6:	c9                   	leave  
  8027d7:	c3                   	ret    

008027d8 <inctst>:

void inctst()
{
  8027d8:	55                   	push   %ebp
  8027d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027db:	6a 00                	push   $0x0
  8027dd:	6a 00                	push   $0x0
  8027df:	6a 00                	push   $0x0
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 23                	push   $0x23
  8027e7:	e8 fd fb ff ff       	call   8023e9 <syscall>
  8027ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ef:	90                   	nop
}
  8027f0:	c9                   	leave  
  8027f1:	c3                   	ret    

008027f2 <gettst>:
uint32 gettst()
{
  8027f2:	55                   	push   %ebp
  8027f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8027f5:	6a 00                	push   $0x0
  8027f7:	6a 00                	push   $0x0
  8027f9:	6a 00                	push   $0x0
  8027fb:	6a 00                	push   $0x0
  8027fd:	6a 00                	push   $0x0
  8027ff:	6a 24                	push   $0x24
  802801:	e8 e3 fb ff ff       	call   8023e9 <syscall>
  802806:	83 c4 18             	add    $0x18,%esp
}
  802809:	c9                   	leave  
  80280a:	c3                   	ret    

0080280b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80280b:	55                   	push   %ebp
  80280c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80280e:	6a 00                	push   $0x0
  802810:	6a 00                	push   $0x0
  802812:	6a 00                	push   $0x0
  802814:	6a 00                	push   $0x0
  802816:	6a 00                	push   $0x0
  802818:	6a 25                	push   $0x25
  80281a:	e8 ca fb ff ff       	call   8023e9 <syscall>
  80281f:	83 c4 18             	add    $0x18,%esp
  802822:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802827:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80282c:	c9                   	leave  
  80282d:	c3                   	ret    

0080282e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80282e:	55                   	push   %ebp
  80282f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802831:	8b 45 08             	mov    0x8(%ebp),%eax
  802834:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802839:	6a 00                	push   $0x0
  80283b:	6a 00                	push   $0x0
  80283d:	6a 00                	push   $0x0
  80283f:	6a 00                	push   $0x0
  802841:	ff 75 08             	pushl  0x8(%ebp)
  802844:	6a 26                	push   $0x26
  802846:	e8 9e fb ff ff       	call   8023e9 <syscall>
  80284b:	83 c4 18             	add    $0x18,%esp
	return ;
  80284e:	90                   	nop
}
  80284f:	c9                   	leave  
  802850:	c3                   	ret    

00802851 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802851:	55                   	push   %ebp
  802852:	89 e5                	mov    %esp,%ebp
  802854:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802855:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802858:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80285b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80285e:	8b 45 08             	mov    0x8(%ebp),%eax
  802861:	6a 00                	push   $0x0
  802863:	53                   	push   %ebx
  802864:	51                   	push   %ecx
  802865:	52                   	push   %edx
  802866:	50                   	push   %eax
  802867:	6a 27                	push   $0x27
  802869:	e8 7b fb ff ff       	call   8023e9 <syscall>
  80286e:	83 c4 18             	add    $0x18,%esp
}
  802871:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802874:	c9                   	leave  
  802875:	c3                   	ret    

00802876 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802876:	55                   	push   %ebp
  802877:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802879:	8b 55 0c             	mov    0xc(%ebp),%edx
  80287c:	8b 45 08             	mov    0x8(%ebp),%eax
  80287f:	6a 00                	push   $0x0
  802881:	6a 00                	push   $0x0
  802883:	6a 00                	push   $0x0
  802885:	52                   	push   %edx
  802886:	50                   	push   %eax
  802887:	6a 28                	push   $0x28
  802889:	e8 5b fb ff ff       	call   8023e9 <syscall>
  80288e:	83 c4 18             	add    $0x18,%esp
}
  802891:	c9                   	leave  
  802892:	c3                   	ret    

00802893 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802893:	55                   	push   %ebp
  802894:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802896:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802899:	8b 55 0c             	mov    0xc(%ebp),%edx
  80289c:	8b 45 08             	mov    0x8(%ebp),%eax
  80289f:	6a 00                	push   $0x0
  8028a1:	51                   	push   %ecx
  8028a2:	ff 75 10             	pushl  0x10(%ebp)
  8028a5:	52                   	push   %edx
  8028a6:	50                   	push   %eax
  8028a7:	6a 29                	push   $0x29
  8028a9:	e8 3b fb ff ff       	call   8023e9 <syscall>
  8028ae:	83 c4 18             	add    $0x18,%esp
}
  8028b1:	c9                   	leave  
  8028b2:	c3                   	ret    

008028b3 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028b3:	55                   	push   %ebp
  8028b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028b6:	6a 00                	push   $0x0
  8028b8:	6a 00                	push   $0x0
  8028ba:	ff 75 10             	pushl  0x10(%ebp)
  8028bd:	ff 75 0c             	pushl  0xc(%ebp)
  8028c0:	ff 75 08             	pushl  0x8(%ebp)
  8028c3:	6a 12                	push   $0x12
  8028c5:	e8 1f fb ff ff       	call   8023e9 <syscall>
  8028ca:	83 c4 18             	add    $0x18,%esp
	return ;
  8028cd:	90                   	nop
}
  8028ce:	c9                   	leave  
  8028cf:	c3                   	ret    

008028d0 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028d0:	55                   	push   %ebp
  8028d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d9:	6a 00                	push   $0x0
  8028db:	6a 00                	push   $0x0
  8028dd:	6a 00                	push   $0x0
  8028df:	52                   	push   %edx
  8028e0:	50                   	push   %eax
  8028e1:	6a 2a                	push   $0x2a
  8028e3:	e8 01 fb ff ff       	call   8023e9 <syscall>
  8028e8:	83 c4 18             	add    $0x18,%esp
	return;
  8028eb:	90                   	nop
}
  8028ec:	c9                   	leave  
  8028ed:	c3                   	ret    

008028ee <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8028ee:	55                   	push   %ebp
  8028ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 00                	push   $0x0
  8028f7:	6a 00                	push   $0x0
  8028f9:	6a 00                	push   $0x0
  8028fb:	6a 2b                	push   $0x2b
  8028fd:	e8 e7 fa ff ff       	call   8023e9 <syscall>
  802902:	83 c4 18             	add    $0x18,%esp
}
  802905:	c9                   	leave  
  802906:	c3                   	ret    

00802907 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802907:	55                   	push   %ebp
  802908:	89 e5                	mov    %esp,%ebp
  80290a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80290d:	83 ec 04             	sub    $0x4,%esp
  802910:	68 0c 3d 80 00       	push   $0x803d0c
  802915:	68 0a 01 00 00       	push   $0x10a
  80291a:	68 1c 3d 80 00       	push   $0x803d1c
  80291f:	e8 63 07 00 00       	call   803087 <_panic>

00802924 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802924:	55                   	push   %ebp
  802925:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802927:	6a 00                	push   $0x0
  802929:	6a 00                	push   $0x0
  80292b:	6a 00                	push   $0x0
  80292d:	ff 75 0c             	pushl  0xc(%ebp)
  802930:	ff 75 08             	pushl  0x8(%ebp)
  802933:	6a 33                	push   $0x33
  802935:	e8 af fa ff ff       	call   8023e9 <syscall>
  80293a:	83 c4 18             	add    $0x18,%esp
	return;
  80293d:	90                   	nop
}
  80293e:	c9                   	leave  
  80293f:	c3                   	ret    

00802940 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802940:	55                   	push   %ebp
  802941:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802943:	6a 00                	push   $0x0
  802945:	6a 00                	push   $0x0
  802947:	6a 00                	push   $0x0
  802949:	ff 75 0c             	pushl  0xc(%ebp)
  80294c:	ff 75 08             	pushl  0x8(%ebp)
  80294f:	6a 34                	push   $0x34
  802951:	e8 93 fa ff ff       	call   8023e9 <syscall>
  802956:	83 c4 18             	add    $0x18,%esp
	return ;
  802959:	90                   	nop
}
  80295a:	c9                   	leave  
  80295b:	c3                   	ret    

0080295c <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80295c:	55                   	push   %ebp
  80295d:	89 e5                	mov    %esp,%ebp
  80295f:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802962:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802969:	eb 36                	jmp    8029a1 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80296b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80296e:	c1 e0 04             	shl    $0x4,%eax
  802971:	05 60 40 80 00       	add    $0x804060,%eax
  802976:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80297c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80297f:	c1 e0 04             	shl    $0x4,%eax
  802982:	05 64 40 80 00       	add    $0x804064,%eax
  802987:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80298d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802990:	c1 e0 04             	shl    $0x4,%eax
  802993:	05 6c 40 80 00       	add    $0x80406c,%eax
  802998:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80299e:	ff 45 fc             	incl   -0x4(%ebp)
  8029a1:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029a5:	7e c4                	jle    80296b <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029a7:	90                   	nop
  8029a8:	c9                   	leave  
  8029a9:	c3                   	ret    

008029aa <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029aa:	55                   	push   %ebp
  8029ab:	89 e5                	mov    %esp,%ebp
  8029ad:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029b0:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029b7:	eb 24                	jmp    8029dd <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029bc:	c1 e0 04             	shl    $0x4,%eax
  8029bf:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029c4:	8b 00                	mov    (%eax),%eax
  8029c6:	83 ec 04             	sub    $0x4,%esp
  8029c9:	50                   	push   %eax
  8029ca:	ff 75 f4             	pushl  -0xc(%ebp)
  8029cd:	68 2c 3d 80 00       	push   $0x803d2c
  8029d2:	e8 a4 e3 ff ff       	call   800d7b <cprintf>
  8029d7:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029da:	ff 45 f4             	incl   -0xc(%ebp)
  8029dd:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029e1:	7e d6                	jle    8029b9 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8029e3:	90                   	nop
  8029e4:	c9                   	leave  
  8029e5:	c3                   	ret    

008029e6 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8029e6:	55                   	push   %ebp
  8029e7:	89 e5                	mov    %esp,%ebp
  8029e9:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8029ec:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8029f0:	75 07                	jne    8029f9 <get_block_size+0x13>
			return 0;
  8029f2:	b8 00 00 00 00       	mov    $0x0,%eax
  8029f7:	eb 1c                	jmp    802a15 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8029f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029fc:	83 e8 0a             	sub    $0xa,%eax
  8029ff:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802a02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a05:	8a 00                	mov    (%eax),%al
  802a07:	0f b6 c0             	movzbl %al,%eax
  802a0a:	ba 01 00 00 00       	mov    $0x1,%edx
  802a0f:	88 c1                	mov    %al,%cl
  802a11:	d3 e2                	shl    %cl,%edx
  802a13:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802a15:	c9                   	leave  
  802a16:	c3                   	ret    

00802a17 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a17:	55                   	push   %ebp
  802a18:	89 e5                	mov    %esp,%ebp
  802a1a:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802a1d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a21:	75 0a                	jne    802a2d <alloc_block+0x16>
			return NULL;
  802a23:	b8 00 00 00 00       	mov    $0x0,%eax
  802a28:	e9 b7 02 00 00       	jmp    802ce4 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a30:	83 c0 0a             	add    $0xa,%eax
  802a33:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802a36:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802a3d:	eb 03                	jmp    802a42 <alloc_block+0x2b>
		{
			target_level++;
  802a3f:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802a42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a45:	ba 01 00 00 00       	mov    $0x1,%edx
  802a4a:	88 c1                	mov    %al,%cl
  802a4c:	d3 e2                	shl    %cl,%edx
  802a4e:	89 d0                	mov    %edx,%eax
  802a50:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802a53:	72 ea                	jb     802a3f <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  802a55:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802a59:	7e 0a                	jle    802a65 <alloc_block+0x4e>
			return NULL;
  802a5b:	b8 00 00 00 00       	mov    $0x0,%eax
  802a60:	e9 7f 02 00 00       	jmp    802ce4 <alloc_block+0x2cd>

		int current_level = target_level;
  802a65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a68:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802a6b:	eb 03                	jmp    802a70 <alloc_block+0x59>
		{
			current_level++;
  802a6d:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802a70:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a74:	7f 11                	jg     802a87 <alloc_block+0x70>
  802a76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a79:	c1 e0 04             	shl    $0x4,%eax
  802a7c:	05 60 40 80 00       	add    $0x804060,%eax
  802a81:	8b 00                	mov    (%eax),%eax
  802a83:	85 c0                	test   %eax,%eax
  802a85:	74 e6                	je     802a6d <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802a87:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a8b:	0f 8e 94 00 00 00    	jle    802b25 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802a91:	e8 09 f2 ff ff       	call   801c9f <create_buddy_space>
  802a96:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802a99:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802a9d:	75 0a                	jne    802aa9 <alloc_block+0x92>
				return NULL;
  802a9f:	b8 00 00 00 00       	mov    $0x0,%eax
  802aa4:	e9 3b 02 00 00       	jmp    802ce4 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802aa9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802aac:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802aaf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ab2:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802ab5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ab8:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802abc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802ac0:	75 14                	jne    802ad6 <alloc_block+0xbf>
  802ac2:	83 ec 04             	sub    $0x4,%esp
  802ac5:	68 3c 3d 80 00       	push   $0x803d3c
  802aca:	6a 5b                	push   $0x5b
  802acc:	68 5f 3d 80 00       	push   $0x803d5f
  802ad1:	e8 b1 05 00 00       	call   803087 <_panic>
  802ad6:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802adc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802adf:	89 50 02             	mov    %edx,0x2(%eax)
  802ae2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ae5:	8b 40 02             	mov    0x2(%eax),%eax
  802ae8:	85 c0                	test   %eax,%eax
  802aea:	74 0d                	je     802af9 <alloc_block+0xe2>
  802aec:	a1 10 41 80 00       	mov    0x804110,%eax
  802af1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802af4:	89 50 06             	mov    %edx,0x6(%eax)
  802af7:	eb 08                	jmp    802b01 <alloc_block+0xea>
  802af9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802afc:	a3 14 41 80 00       	mov    %eax,0x804114
  802b01:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b04:	a3 10 41 80 00       	mov    %eax,0x804110
  802b09:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b0c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b13:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802b18:	40                   	inc    %eax
  802b19:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802b1e:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802b25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b28:	c1 e0 04             	shl    $0x4,%eax
  802b2b:	05 60 40 80 00       	add    $0x804060,%eax
  802b30:	8b 00                	mov    (%eax),%eax
  802b32:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802b35:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802b39:	75 14                	jne    802b4f <alloc_block+0x138>
  802b3b:	83 ec 04             	sub    $0x4,%esp
  802b3e:	68 77 3d 80 00       	push   $0x803d77
  802b43:	6a 60                	push   $0x60
  802b45:	68 5f 3d 80 00       	push   $0x803d5f
  802b4a:	e8 38 05 00 00       	call   803087 <_panic>
  802b4f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b52:	8b 40 02             	mov    0x2(%eax),%eax
  802b55:	85 c0                	test   %eax,%eax
  802b57:	74 11                	je     802b6a <alloc_block+0x153>
  802b59:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b5c:	8b 40 02             	mov    0x2(%eax),%eax
  802b5f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802b62:	8b 52 06             	mov    0x6(%edx),%edx
  802b65:	89 50 06             	mov    %edx,0x6(%eax)
  802b68:	eb 14                	jmp    802b7e <alloc_block+0x167>
  802b6a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b6d:	8b 40 06             	mov    0x6(%eax),%eax
  802b70:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b73:	c1 e2 04             	shl    $0x4,%edx
  802b76:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802b7c:	89 02                	mov    %eax,(%edx)
  802b7e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b81:	8b 40 06             	mov    0x6(%eax),%eax
  802b84:	85 c0                	test   %eax,%eax
  802b86:	74 11                	je     802b99 <alloc_block+0x182>
  802b88:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b8b:	8b 40 06             	mov    0x6(%eax),%eax
  802b8e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802b91:	8b 52 02             	mov    0x2(%edx),%edx
  802b94:	89 50 02             	mov    %edx,0x2(%eax)
  802b97:	eb 14                	jmp    802bad <alloc_block+0x196>
  802b99:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b9c:	8b 40 02             	mov    0x2(%eax),%eax
  802b9f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ba2:	c1 e2 04             	shl    $0x4,%edx
  802ba5:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802bab:	89 02                	mov    %eax,(%edx)
  802bad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bb0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bb7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bba:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc4:	c1 e0 04             	shl    $0x4,%eax
  802bc7:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bcc:	8b 00                	mov    (%eax),%eax
  802bce:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd4:	c1 e0 04             	shl    $0x4,%eax
  802bd7:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bdc:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802bde:	e9 de 00 00 00       	jmp    802cc1 <alloc_block+0x2aa>
		{
			current_level--;
  802be3:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802be6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802be9:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802bec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bef:	ba 01 00 00 00       	mov    $0x1,%edx
  802bf4:	88 c1                	mov    %al,%cl
  802bf6:	d3 e2                	shl    %cl,%edx
  802bf8:	89 d0                	mov    %edx,%eax
  802bfa:	89 c2                	mov    %eax,%edx
  802bfc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bff:	01 d0                	add    %edx,%eax
  802c01:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802c04:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c07:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802c0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c0d:	88 c2                	mov    %al,%dl
  802c0f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c12:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802c14:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c17:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802c1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c1e:	88 c2                	mov    %al,%dl
  802c20:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c23:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802c25:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c28:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802c2c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c30:	75 14                	jne    802c46 <alloc_block+0x22f>
  802c32:	83 ec 04             	sub    $0x4,%esp
  802c35:	68 3c 3d 80 00       	push   $0x803d3c
  802c3a:	6a 70                	push   $0x70
  802c3c:	68 5f 3d 80 00       	push   $0x803d5f
  802c41:	e8 41 04 00 00       	call   803087 <_panic>
  802c46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c49:	c1 e0 04             	shl    $0x4,%eax
  802c4c:	05 60 40 80 00       	add    $0x804060,%eax
  802c51:	8b 10                	mov    (%eax),%edx
  802c53:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c56:	89 50 02             	mov    %edx,0x2(%eax)
  802c59:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c5c:	8b 40 02             	mov    0x2(%eax),%eax
  802c5f:	85 c0                	test   %eax,%eax
  802c61:	74 15                	je     802c78 <alloc_block+0x261>
  802c63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c66:	c1 e0 04             	shl    $0x4,%eax
  802c69:	05 60 40 80 00       	add    $0x804060,%eax
  802c6e:	8b 00                	mov    (%eax),%eax
  802c70:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c73:	89 50 06             	mov    %edx,0x6(%eax)
  802c76:	eb 11                	jmp    802c89 <alloc_block+0x272>
  802c78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c7b:	c1 e0 04             	shl    $0x4,%eax
  802c7e:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802c84:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c87:	89 02                	mov    %eax,(%edx)
  802c89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c8c:	c1 e0 04             	shl    $0x4,%eax
  802c8f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802c95:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c98:	89 02                	mov    %eax,(%edx)
  802c9a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c9d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ca4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ca7:	c1 e0 04             	shl    $0x4,%eax
  802caa:	05 6c 40 80 00       	add    $0x80406c,%eax
  802caf:	8b 00                	mov    (%eax),%eax
  802cb1:	8d 50 01             	lea    0x1(%eax),%edx
  802cb4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cb7:	c1 e0 04             	shl    $0x4,%eax
  802cba:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cbf:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802cc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cc4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cc7:	0f 8f 16 ff ff ff    	jg     802be3 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802ccd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cd0:	88 c2                	mov    %al,%dl
  802cd2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cd5:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802cd7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cda:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802cde:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ce1:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802ce4:	c9                   	leave  
  802ce5:	c3                   	ret    

00802ce6 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ce6:	55                   	push   %ebp
  802ce7:	89 e5                	mov    %esp,%ebp
  802ce9:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802cec:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802cf0:	0f 84 6e 03 00 00    	je     803064 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802cf6:	8b 45 08             	mov    0x8(%ebp),%eax
  802cf9:	83 e8 0a             	sub    $0xa,%eax
  802cfc:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802cff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d02:	8a 40 01             	mov    0x1(%eax),%al
  802d05:	84 c0                	test   %al,%al
  802d07:	0f 85 5a 03 00 00    	jne    803067 <free_block+0x381>
			return;

		int current_level = block->level;
  802d0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d10:	8a 00                	mov    (%eax),%al
  802d12:	0f b6 c0             	movzbl %al,%eax
  802d15:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802d18:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d1b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802d1f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d22:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802d25:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d28:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802d2b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d2e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802d33:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802d36:	e9 34 01 00 00       	jmp    802e6f <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802d3b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3e:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802d41:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802d44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d47:	ba 01 00 00 00       	mov    $0x1,%edx
  802d4c:	88 c1                	mov    %al,%cl
  802d4e:	d3 e2                	shl    %cl,%edx
  802d50:	89 d0                	mov    %edx,%eax
  802d52:	33 45 e0             	xor    -0x20(%ebp),%eax
  802d55:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802d58:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802d5b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d5e:	01 d0                	add    %edx,%eax
  802d60:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802d63:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d66:	05 00 10 00 00       	add    $0x1000,%eax
  802d6b:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802d6e:	0f 86 07 01 00 00    	jbe    802e7b <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802d74:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802d77:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802d7a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d7d:	8a 40 01             	mov    0x1(%eax),%al
  802d80:	84 c0                	test   %al,%al
  802d82:	0f 84 f4 00 00 00    	je     802e7c <free_block+0x196>
  802d88:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d8b:	8a 00                	mov    (%eax),%al
  802d8d:	0f b6 c0             	movzbl %al,%eax
  802d90:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802d93:	0f 85 e3 00 00 00    	jne    802e7c <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802d99:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802d9d:	75 17                	jne    802db6 <free_block+0xd0>
  802d9f:	83 ec 04             	sub    $0x4,%esp
  802da2:	68 77 3d 80 00       	push   $0x803d77
  802da7:	68 9f 00 00 00       	push   $0x9f
  802dac:	68 5f 3d 80 00       	push   $0x803d5f
  802db1:	e8 d1 02 00 00       	call   803087 <_panic>
  802db6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802db9:	8b 40 02             	mov    0x2(%eax),%eax
  802dbc:	85 c0                	test   %eax,%eax
  802dbe:	74 11                	je     802dd1 <free_block+0xeb>
  802dc0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dc3:	8b 40 02             	mov    0x2(%eax),%eax
  802dc6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802dc9:	8b 52 06             	mov    0x6(%edx),%edx
  802dcc:	89 50 06             	mov    %edx,0x6(%eax)
  802dcf:	eb 14                	jmp    802de5 <free_block+0xff>
  802dd1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dd4:	8b 40 06             	mov    0x6(%eax),%eax
  802dd7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802dda:	c1 e2 04             	shl    $0x4,%edx
  802ddd:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802de3:	89 02                	mov    %eax,(%edx)
  802de5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802de8:	8b 40 06             	mov    0x6(%eax),%eax
  802deb:	85 c0                	test   %eax,%eax
  802ded:	74 11                	je     802e00 <free_block+0x11a>
  802def:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802df2:	8b 40 06             	mov    0x6(%eax),%eax
  802df5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802df8:	8b 52 02             	mov    0x2(%edx),%edx
  802dfb:	89 50 02             	mov    %edx,0x2(%eax)
  802dfe:	eb 14                	jmp    802e14 <free_block+0x12e>
  802e00:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e03:	8b 40 02             	mov    0x2(%eax),%eax
  802e06:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802e09:	c1 e2 04             	shl    $0x4,%edx
  802e0c:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802e12:	89 02                	mov    %eax,(%edx)
  802e14:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e17:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e1e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e21:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e2b:	c1 e0 04             	shl    $0x4,%eax
  802e2e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e33:	8b 00                	mov    (%eax),%eax
  802e35:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e3b:	c1 e0 04             	shl    $0x4,%eax
  802e3e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e43:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802e45:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e4b:	39 c2                	cmp    %eax,%edx
  802e4d:	73 06                	jae    802e55 <free_block+0x16f>
				{
					block = buddy;
  802e4f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e52:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802e55:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802e58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e5b:	88 c2                	mov    %al,%dl
  802e5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e60:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802e62:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e65:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802e69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e6c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802e6f:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802e73:	0f 8e c2 fe ff ff    	jle    802d3b <free_block+0x55>
  802e79:	eb 01                	jmp    802e7c <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802e7b:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802e7c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802e80:	0f 85 44 01 00 00    	jne    802fca <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802e86:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e89:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802e8c:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802e8f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802e92:	80 f4 08             	xor    $0x8,%ah
  802e95:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802e98:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e9b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e9e:	01 d0                	add    %edx,%eax
  802ea0:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802ea3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ea6:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802ea9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eac:	8a 40 01             	mov    0x1(%eax),%al
  802eaf:	84 c0                	test   %al,%al
  802eb1:	0f 84 a9 00 00 00    	je     802f60 <free_block+0x27a>
  802eb7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eba:	8a 00                	mov    (%eax),%al
  802ebc:	3c 0b                	cmp    $0xb,%al
  802ebe:	0f 85 9c 00 00 00    	jne    802f60 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802ec4:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802ec8:	75 17                	jne    802ee1 <free_block+0x1fb>
  802eca:	83 ec 04             	sub    $0x4,%esp
  802ecd:	68 77 3d 80 00       	push   $0x803d77
  802ed2:	68 bb 00 00 00       	push   $0xbb
  802ed7:	68 5f 3d 80 00       	push   $0x803d5f
  802edc:	e8 a6 01 00 00       	call   803087 <_panic>
  802ee1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ee4:	8b 40 02             	mov    0x2(%eax),%eax
  802ee7:	85 c0                	test   %eax,%eax
  802ee9:	74 11                	je     802efc <free_block+0x216>
  802eeb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eee:	8b 40 02             	mov    0x2(%eax),%eax
  802ef1:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802ef4:	8b 52 06             	mov    0x6(%edx),%edx
  802ef7:	89 50 06             	mov    %edx,0x6(%eax)
  802efa:	eb 0b                	jmp    802f07 <free_block+0x221>
  802efc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eff:	8b 40 06             	mov    0x6(%eax),%eax
  802f02:	a3 14 41 80 00       	mov    %eax,0x804114
  802f07:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802f0a:	8b 40 06             	mov    0x6(%eax),%eax
  802f0d:	85 c0                	test   %eax,%eax
  802f0f:	74 11                	je     802f22 <free_block+0x23c>
  802f11:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802f14:	8b 40 06             	mov    0x6(%eax),%eax
  802f17:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802f1a:	8b 52 02             	mov    0x2(%edx),%edx
  802f1d:	89 50 02             	mov    %edx,0x2(%eax)
  802f20:	eb 0b                	jmp    802f2d <free_block+0x247>
  802f22:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802f25:	8b 40 02             	mov    0x2(%eax),%eax
  802f28:	a3 10 41 80 00       	mov    %eax,0x804110
  802f2d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802f30:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f37:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802f3a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f41:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802f46:	48                   	dec    %eax
  802f47:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802f4c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f4f:	83 ec 0c             	sub    $0xc,%esp
  802f52:	50                   	push   %eax
  802f53:	e8 11 ee ff ff       	call   801d69 <delete_buddy_space>
  802f58:	83 c4 10             	add    $0x10,%esp
  802f5b:	e9 08 01 00 00       	jmp    803068 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802f60:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f64:	75 17                	jne    802f7d <free_block+0x297>
  802f66:	83 ec 04             	sub    $0x4,%esp
  802f69:	68 98 3d 80 00       	push   $0x803d98
  802f6e:	68 c0 00 00 00       	push   $0xc0
  802f73:	68 5f 3d 80 00       	push   $0x803d5f
  802f78:	e8 0a 01 00 00       	call   803087 <_panic>
  802f7d:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802f83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f86:	89 50 06             	mov    %edx,0x6(%eax)
  802f89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f8c:	8b 40 06             	mov    0x6(%eax),%eax
  802f8f:	85 c0                	test   %eax,%eax
  802f91:	74 0d                	je     802fa0 <free_block+0x2ba>
  802f93:	a1 14 41 80 00       	mov    0x804114,%eax
  802f98:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f9b:	89 50 02             	mov    %edx,0x2(%eax)
  802f9e:	eb 08                	jmp    802fa8 <free_block+0x2c2>
  802fa0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fa3:	a3 10 41 80 00       	mov    %eax,0x804110
  802fa8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fab:	a3 14 41 80 00       	mov    %eax,0x804114
  802fb0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fb3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fba:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802fbf:	40                   	inc    %eax
  802fc0:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802fc5:	e9 9e 00 00 00       	jmp    803068 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802fca:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802fce:	75 17                	jne    802fe7 <free_block+0x301>
  802fd0:	83 ec 04             	sub    $0x4,%esp
  802fd3:	68 98 3d 80 00       	push   $0x803d98
  802fd8:	68 c5 00 00 00       	push   $0xc5
  802fdd:	68 5f 3d 80 00       	push   $0x803d5f
  802fe2:	e8 a0 00 00 00       	call   803087 <_panic>
  802fe7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fea:	c1 e0 04             	shl    $0x4,%eax
  802fed:	05 64 40 80 00       	add    $0x804064,%eax
  802ff2:	8b 10                	mov    (%eax),%edx
  802ff4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff7:	89 50 06             	mov    %edx,0x6(%eax)
  802ffa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ffd:	8b 40 06             	mov    0x6(%eax),%eax
  803000:	85 c0                	test   %eax,%eax
  803002:	74 15                	je     803019 <free_block+0x333>
  803004:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803007:	c1 e0 04             	shl    $0x4,%eax
  80300a:	05 64 40 80 00       	add    $0x804064,%eax
  80300f:	8b 00                	mov    (%eax),%eax
  803011:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803014:	89 50 02             	mov    %edx,0x2(%eax)
  803017:	eb 11                	jmp    80302a <free_block+0x344>
  803019:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301c:	c1 e0 04             	shl    $0x4,%eax
  80301f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  803025:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803028:	89 02                	mov    %eax,(%edx)
  80302a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302d:	c1 e0 04             	shl    $0x4,%eax
  803030:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  803036:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803039:	89 02                	mov    %eax,(%edx)
  80303b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80303e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803045:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803048:	c1 e0 04             	shl    $0x4,%eax
  80304b:	05 6c 40 80 00       	add    $0x80406c,%eax
  803050:	8b 00                	mov    (%eax),%eax
  803052:	8d 50 01             	lea    0x1(%eax),%edx
  803055:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803058:	c1 e0 04             	shl    $0x4,%eax
  80305b:	05 6c 40 80 00       	add    $0x80406c,%eax
  803060:	89 10                	mov    %edx,(%eax)
  803062:	eb 04                	jmp    803068 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  803064:	90                   	nop
  803065:	eb 01                	jmp    803068 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  803067:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  803068:	c9                   	leave  
  803069:	c3                   	ret    

0080306a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80306a:	55                   	push   %ebp
  80306b:	89 e5                	mov    %esp,%ebp
  80306d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803070:	83 ec 04             	sub    $0x4,%esp
  803073:	68 bc 3d 80 00       	push   $0x803dbc
  803078:	68 d6 00 00 00       	push   $0xd6
  80307d:	68 5f 3d 80 00       	push   $0x803d5f
  803082:	e8 00 00 00 00       	call   803087 <_panic>

00803087 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  803087:	55                   	push   %ebp
  803088:	89 e5                	mov    %esp,%ebp
  80308a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80308d:	8d 45 10             	lea    0x10(%ebp),%eax
  803090:	83 c0 04             	add    $0x4,%eax
  803093:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  803096:	a1 48 41 90 00       	mov    0x904148,%eax
  80309b:	85 c0                	test   %eax,%eax
  80309d:	74 16                	je     8030b5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80309f:	a1 48 41 90 00       	mov    0x904148,%eax
  8030a4:	83 ec 08             	sub    $0x8,%esp
  8030a7:	50                   	push   %eax
  8030a8:	68 e0 3d 80 00       	push   $0x803de0
  8030ad:	e8 c9 dc ff ff       	call   800d7b <cprintf>
  8030b2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8030b5:	a1 04 40 80 00       	mov    0x804004,%eax
  8030ba:	83 ec 0c             	sub    $0xc,%esp
  8030bd:	ff 75 0c             	pushl  0xc(%ebp)
  8030c0:	ff 75 08             	pushl  0x8(%ebp)
  8030c3:	50                   	push   %eax
  8030c4:	68 e8 3d 80 00       	push   $0x803de8
  8030c9:	6a 74                	push   $0x74
  8030cb:	e8 d8 dc ff ff       	call   800da8 <cprintf_colored>
  8030d0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8030d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8030d6:	83 ec 08             	sub    $0x8,%esp
  8030d9:	ff 75 f4             	pushl  -0xc(%ebp)
  8030dc:	50                   	push   %eax
  8030dd:	e8 2a dc ff ff       	call   800d0c <vcprintf>
  8030e2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8030e5:	83 ec 08             	sub    $0x8,%esp
  8030e8:	6a 00                	push   $0x0
  8030ea:	68 10 3e 80 00       	push   $0x803e10
  8030ef:	e8 18 dc ff ff       	call   800d0c <vcprintf>
  8030f4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8030f7:	e8 91 db ff ff       	call   800c8d <exit>

	// should not return here
	while (1) ;
  8030fc:	eb fe                	jmp    8030fc <_panic+0x75>

008030fe <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8030fe:	55                   	push   %ebp
  8030ff:	89 e5                	mov    %esp,%ebp
  803101:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803104:	a1 20 40 80 00       	mov    0x804020,%eax
  803109:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80310f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803112:	39 c2                	cmp    %eax,%edx
  803114:	74 14                	je     80312a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803116:	83 ec 04             	sub    $0x4,%esp
  803119:	68 14 3e 80 00       	push   $0x803e14
  80311e:	6a 26                	push   $0x26
  803120:	68 60 3e 80 00       	push   $0x803e60
  803125:	e8 5d ff ff ff       	call   803087 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80312a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  803131:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803138:	e9 c5 00 00 00       	jmp    803202 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80313d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803140:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803147:	8b 45 08             	mov    0x8(%ebp),%eax
  80314a:	01 d0                	add    %edx,%eax
  80314c:	8b 00                	mov    (%eax),%eax
  80314e:	85 c0                	test   %eax,%eax
  803150:	75 08                	jne    80315a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803152:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803155:	e9 a5 00 00 00       	jmp    8031ff <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80315a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803161:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803168:	eb 69                	jmp    8031d3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80316a:	a1 20 40 80 00       	mov    0x804020,%eax
  80316f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803175:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803178:	89 d0                	mov    %edx,%eax
  80317a:	01 c0                	add    %eax,%eax
  80317c:	01 d0                	add    %edx,%eax
  80317e:	c1 e0 03             	shl    $0x3,%eax
  803181:	01 c8                	add    %ecx,%eax
  803183:	8a 40 04             	mov    0x4(%eax),%al
  803186:	84 c0                	test   %al,%al
  803188:	75 46                	jne    8031d0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80318a:	a1 20 40 80 00       	mov    0x804020,%eax
  80318f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803195:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803198:	89 d0                	mov    %edx,%eax
  80319a:	01 c0                	add    %eax,%eax
  80319c:	01 d0                	add    %edx,%eax
  80319e:	c1 e0 03             	shl    $0x3,%eax
  8031a1:	01 c8                	add    %ecx,%eax
  8031a3:	8b 00                	mov    (%eax),%eax
  8031a5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8031a8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031ab:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8031b0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8031b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8031bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8031bf:	01 c8                	add    %ecx,%eax
  8031c1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8031c3:	39 c2                	cmp    %eax,%edx
  8031c5:	75 09                	jne    8031d0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8031c7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8031ce:	eb 15                	jmp    8031e5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031d0:	ff 45 e8             	incl   -0x18(%ebp)
  8031d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8031d8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8031de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031e1:	39 c2                	cmp    %eax,%edx
  8031e3:	77 85                	ja     80316a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8031e5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8031e9:	75 14                	jne    8031ff <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8031eb:	83 ec 04             	sub    $0x4,%esp
  8031ee:	68 6c 3e 80 00       	push   $0x803e6c
  8031f3:	6a 3a                	push   $0x3a
  8031f5:	68 60 3e 80 00       	push   $0x803e60
  8031fa:	e8 88 fe ff ff       	call   803087 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8031ff:	ff 45 f0             	incl   -0x10(%ebp)
  803202:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803205:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803208:	0f 8c 2f ff ff ff    	jl     80313d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80320e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803215:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80321c:	eb 26                	jmp    803244 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80321e:	a1 20 40 80 00       	mov    0x804020,%eax
  803223:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803229:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80322c:	89 d0                	mov    %edx,%eax
  80322e:	01 c0                	add    %eax,%eax
  803230:	01 d0                	add    %edx,%eax
  803232:	c1 e0 03             	shl    $0x3,%eax
  803235:	01 c8                	add    %ecx,%eax
  803237:	8a 40 04             	mov    0x4(%eax),%al
  80323a:	3c 01                	cmp    $0x1,%al
  80323c:	75 03                	jne    803241 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80323e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803241:	ff 45 e0             	incl   -0x20(%ebp)
  803244:	a1 20 40 80 00       	mov    0x804020,%eax
  803249:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80324f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803252:	39 c2                	cmp    %eax,%edx
  803254:	77 c8                	ja     80321e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803256:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803259:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80325c:	74 14                	je     803272 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80325e:	83 ec 04             	sub    $0x4,%esp
  803261:	68 c0 3e 80 00       	push   $0x803ec0
  803266:	6a 44                	push   $0x44
  803268:	68 60 3e 80 00       	push   $0x803e60
  80326d:	e8 15 fe ff ff       	call   803087 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803272:	90                   	nop
  803273:	c9                   	leave  
  803274:	c3                   	ret    
  803275:	66 90                	xchg   %ax,%ax
  803277:	90                   	nop

00803278 <__udivdi3>:
  803278:	55                   	push   %ebp
  803279:	57                   	push   %edi
  80327a:	56                   	push   %esi
  80327b:	53                   	push   %ebx
  80327c:	83 ec 1c             	sub    $0x1c,%esp
  80327f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803283:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803287:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80328b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80328f:	89 ca                	mov    %ecx,%edx
  803291:	89 f8                	mov    %edi,%eax
  803293:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803297:	85 f6                	test   %esi,%esi
  803299:	75 2d                	jne    8032c8 <__udivdi3+0x50>
  80329b:	39 cf                	cmp    %ecx,%edi
  80329d:	77 65                	ja     803304 <__udivdi3+0x8c>
  80329f:	89 fd                	mov    %edi,%ebp
  8032a1:	85 ff                	test   %edi,%edi
  8032a3:	75 0b                	jne    8032b0 <__udivdi3+0x38>
  8032a5:	b8 01 00 00 00       	mov    $0x1,%eax
  8032aa:	31 d2                	xor    %edx,%edx
  8032ac:	f7 f7                	div    %edi
  8032ae:	89 c5                	mov    %eax,%ebp
  8032b0:	31 d2                	xor    %edx,%edx
  8032b2:	89 c8                	mov    %ecx,%eax
  8032b4:	f7 f5                	div    %ebp
  8032b6:	89 c1                	mov    %eax,%ecx
  8032b8:	89 d8                	mov    %ebx,%eax
  8032ba:	f7 f5                	div    %ebp
  8032bc:	89 cf                	mov    %ecx,%edi
  8032be:	89 fa                	mov    %edi,%edx
  8032c0:	83 c4 1c             	add    $0x1c,%esp
  8032c3:	5b                   	pop    %ebx
  8032c4:	5e                   	pop    %esi
  8032c5:	5f                   	pop    %edi
  8032c6:	5d                   	pop    %ebp
  8032c7:	c3                   	ret    
  8032c8:	39 ce                	cmp    %ecx,%esi
  8032ca:	77 28                	ja     8032f4 <__udivdi3+0x7c>
  8032cc:	0f bd fe             	bsr    %esi,%edi
  8032cf:	83 f7 1f             	xor    $0x1f,%edi
  8032d2:	75 40                	jne    803314 <__udivdi3+0x9c>
  8032d4:	39 ce                	cmp    %ecx,%esi
  8032d6:	72 0a                	jb     8032e2 <__udivdi3+0x6a>
  8032d8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8032dc:	0f 87 9e 00 00 00    	ja     803380 <__udivdi3+0x108>
  8032e2:	b8 01 00 00 00       	mov    $0x1,%eax
  8032e7:	89 fa                	mov    %edi,%edx
  8032e9:	83 c4 1c             	add    $0x1c,%esp
  8032ec:	5b                   	pop    %ebx
  8032ed:	5e                   	pop    %esi
  8032ee:	5f                   	pop    %edi
  8032ef:	5d                   	pop    %ebp
  8032f0:	c3                   	ret    
  8032f1:	8d 76 00             	lea    0x0(%esi),%esi
  8032f4:	31 ff                	xor    %edi,%edi
  8032f6:	31 c0                	xor    %eax,%eax
  8032f8:	89 fa                	mov    %edi,%edx
  8032fa:	83 c4 1c             	add    $0x1c,%esp
  8032fd:	5b                   	pop    %ebx
  8032fe:	5e                   	pop    %esi
  8032ff:	5f                   	pop    %edi
  803300:	5d                   	pop    %ebp
  803301:	c3                   	ret    
  803302:	66 90                	xchg   %ax,%ax
  803304:	89 d8                	mov    %ebx,%eax
  803306:	f7 f7                	div    %edi
  803308:	31 ff                	xor    %edi,%edi
  80330a:	89 fa                	mov    %edi,%edx
  80330c:	83 c4 1c             	add    $0x1c,%esp
  80330f:	5b                   	pop    %ebx
  803310:	5e                   	pop    %esi
  803311:	5f                   	pop    %edi
  803312:	5d                   	pop    %ebp
  803313:	c3                   	ret    
  803314:	bd 20 00 00 00       	mov    $0x20,%ebp
  803319:	89 eb                	mov    %ebp,%ebx
  80331b:	29 fb                	sub    %edi,%ebx
  80331d:	89 f9                	mov    %edi,%ecx
  80331f:	d3 e6                	shl    %cl,%esi
  803321:	89 c5                	mov    %eax,%ebp
  803323:	88 d9                	mov    %bl,%cl
  803325:	d3 ed                	shr    %cl,%ebp
  803327:	89 e9                	mov    %ebp,%ecx
  803329:	09 f1                	or     %esi,%ecx
  80332b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80332f:	89 f9                	mov    %edi,%ecx
  803331:	d3 e0                	shl    %cl,%eax
  803333:	89 c5                	mov    %eax,%ebp
  803335:	89 d6                	mov    %edx,%esi
  803337:	88 d9                	mov    %bl,%cl
  803339:	d3 ee                	shr    %cl,%esi
  80333b:	89 f9                	mov    %edi,%ecx
  80333d:	d3 e2                	shl    %cl,%edx
  80333f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803343:	88 d9                	mov    %bl,%cl
  803345:	d3 e8                	shr    %cl,%eax
  803347:	09 c2                	or     %eax,%edx
  803349:	89 d0                	mov    %edx,%eax
  80334b:	89 f2                	mov    %esi,%edx
  80334d:	f7 74 24 0c          	divl   0xc(%esp)
  803351:	89 d6                	mov    %edx,%esi
  803353:	89 c3                	mov    %eax,%ebx
  803355:	f7 e5                	mul    %ebp
  803357:	39 d6                	cmp    %edx,%esi
  803359:	72 19                	jb     803374 <__udivdi3+0xfc>
  80335b:	74 0b                	je     803368 <__udivdi3+0xf0>
  80335d:	89 d8                	mov    %ebx,%eax
  80335f:	31 ff                	xor    %edi,%edi
  803361:	e9 58 ff ff ff       	jmp    8032be <__udivdi3+0x46>
  803366:	66 90                	xchg   %ax,%ax
  803368:	8b 54 24 08          	mov    0x8(%esp),%edx
  80336c:	89 f9                	mov    %edi,%ecx
  80336e:	d3 e2                	shl    %cl,%edx
  803370:	39 c2                	cmp    %eax,%edx
  803372:	73 e9                	jae    80335d <__udivdi3+0xe5>
  803374:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803377:	31 ff                	xor    %edi,%edi
  803379:	e9 40 ff ff ff       	jmp    8032be <__udivdi3+0x46>
  80337e:	66 90                	xchg   %ax,%ax
  803380:	31 c0                	xor    %eax,%eax
  803382:	e9 37 ff ff ff       	jmp    8032be <__udivdi3+0x46>
  803387:	90                   	nop

00803388 <__umoddi3>:
  803388:	55                   	push   %ebp
  803389:	57                   	push   %edi
  80338a:	56                   	push   %esi
  80338b:	53                   	push   %ebx
  80338c:	83 ec 1c             	sub    $0x1c,%esp
  80338f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803393:	8b 74 24 34          	mov    0x34(%esp),%esi
  803397:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80339b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80339f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8033a3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8033a7:	89 f3                	mov    %esi,%ebx
  8033a9:	89 fa                	mov    %edi,%edx
  8033ab:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8033af:	89 34 24             	mov    %esi,(%esp)
  8033b2:	85 c0                	test   %eax,%eax
  8033b4:	75 1a                	jne    8033d0 <__umoddi3+0x48>
  8033b6:	39 f7                	cmp    %esi,%edi
  8033b8:	0f 86 a2 00 00 00    	jbe    803460 <__umoddi3+0xd8>
  8033be:	89 c8                	mov    %ecx,%eax
  8033c0:	89 f2                	mov    %esi,%edx
  8033c2:	f7 f7                	div    %edi
  8033c4:	89 d0                	mov    %edx,%eax
  8033c6:	31 d2                	xor    %edx,%edx
  8033c8:	83 c4 1c             	add    $0x1c,%esp
  8033cb:	5b                   	pop    %ebx
  8033cc:	5e                   	pop    %esi
  8033cd:	5f                   	pop    %edi
  8033ce:	5d                   	pop    %ebp
  8033cf:	c3                   	ret    
  8033d0:	39 f0                	cmp    %esi,%eax
  8033d2:	0f 87 ac 00 00 00    	ja     803484 <__umoddi3+0xfc>
  8033d8:	0f bd e8             	bsr    %eax,%ebp
  8033db:	83 f5 1f             	xor    $0x1f,%ebp
  8033de:	0f 84 ac 00 00 00    	je     803490 <__umoddi3+0x108>
  8033e4:	bf 20 00 00 00       	mov    $0x20,%edi
  8033e9:	29 ef                	sub    %ebp,%edi
  8033eb:	89 fe                	mov    %edi,%esi
  8033ed:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8033f1:	89 e9                	mov    %ebp,%ecx
  8033f3:	d3 e0                	shl    %cl,%eax
  8033f5:	89 d7                	mov    %edx,%edi
  8033f7:	89 f1                	mov    %esi,%ecx
  8033f9:	d3 ef                	shr    %cl,%edi
  8033fb:	09 c7                	or     %eax,%edi
  8033fd:	89 e9                	mov    %ebp,%ecx
  8033ff:	d3 e2                	shl    %cl,%edx
  803401:	89 14 24             	mov    %edx,(%esp)
  803404:	89 d8                	mov    %ebx,%eax
  803406:	d3 e0                	shl    %cl,%eax
  803408:	89 c2                	mov    %eax,%edx
  80340a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80340e:	d3 e0                	shl    %cl,%eax
  803410:	89 44 24 04          	mov    %eax,0x4(%esp)
  803414:	8b 44 24 08          	mov    0x8(%esp),%eax
  803418:	89 f1                	mov    %esi,%ecx
  80341a:	d3 e8                	shr    %cl,%eax
  80341c:	09 d0                	or     %edx,%eax
  80341e:	d3 eb                	shr    %cl,%ebx
  803420:	89 da                	mov    %ebx,%edx
  803422:	f7 f7                	div    %edi
  803424:	89 d3                	mov    %edx,%ebx
  803426:	f7 24 24             	mull   (%esp)
  803429:	89 c6                	mov    %eax,%esi
  80342b:	89 d1                	mov    %edx,%ecx
  80342d:	39 d3                	cmp    %edx,%ebx
  80342f:	0f 82 87 00 00 00    	jb     8034bc <__umoddi3+0x134>
  803435:	0f 84 91 00 00 00    	je     8034cc <__umoddi3+0x144>
  80343b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80343f:	29 f2                	sub    %esi,%edx
  803441:	19 cb                	sbb    %ecx,%ebx
  803443:	89 d8                	mov    %ebx,%eax
  803445:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803449:	d3 e0                	shl    %cl,%eax
  80344b:	89 e9                	mov    %ebp,%ecx
  80344d:	d3 ea                	shr    %cl,%edx
  80344f:	09 d0                	or     %edx,%eax
  803451:	89 e9                	mov    %ebp,%ecx
  803453:	d3 eb                	shr    %cl,%ebx
  803455:	89 da                	mov    %ebx,%edx
  803457:	83 c4 1c             	add    $0x1c,%esp
  80345a:	5b                   	pop    %ebx
  80345b:	5e                   	pop    %esi
  80345c:	5f                   	pop    %edi
  80345d:	5d                   	pop    %ebp
  80345e:	c3                   	ret    
  80345f:	90                   	nop
  803460:	89 fd                	mov    %edi,%ebp
  803462:	85 ff                	test   %edi,%edi
  803464:	75 0b                	jne    803471 <__umoddi3+0xe9>
  803466:	b8 01 00 00 00       	mov    $0x1,%eax
  80346b:	31 d2                	xor    %edx,%edx
  80346d:	f7 f7                	div    %edi
  80346f:	89 c5                	mov    %eax,%ebp
  803471:	89 f0                	mov    %esi,%eax
  803473:	31 d2                	xor    %edx,%edx
  803475:	f7 f5                	div    %ebp
  803477:	89 c8                	mov    %ecx,%eax
  803479:	f7 f5                	div    %ebp
  80347b:	89 d0                	mov    %edx,%eax
  80347d:	e9 44 ff ff ff       	jmp    8033c6 <__umoddi3+0x3e>
  803482:	66 90                	xchg   %ax,%ax
  803484:	89 c8                	mov    %ecx,%eax
  803486:	89 f2                	mov    %esi,%edx
  803488:	83 c4 1c             	add    $0x1c,%esp
  80348b:	5b                   	pop    %ebx
  80348c:	5e                   	pop    %esi
  80348d:	5f                   	pop    %edi
  80348e:	5d                   	pop    %ebp
  80348f:	c3                   	ret    
  803490:	3b 04 24             	cmp    (%esp),%eax
  803493:	72 06                	jb     80349b <__umoddi3+0x113>
  803495:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803499:	77 0f                	ja     8034aa <__umoddi3+0x122>
  80349b:	89 f2                	mov    %esi,%edx
  80349d:	29 f9                	sub    %edi,%ecx
  80349f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8034a3:	89 14 24             	mov    %edx,(%esp)
  8034a6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8034aa:	8b 44 24 04          	mov    0x4(%esp),%eax
  8034ae:	8b 14 24             	mov    (%esp),%edx
  8034b1:	83 c4 1c             	add    $0x1c,%esp
  8034b4:	5b                   	pop    %ebx
  8034b5:	5e                   	pop    %esi
  8034b6:	5f                   	pop    %edi
  8034b7:	5d                   	pop    %ebp
  8034b8:	c3                   	ret    
  8034b9:	8d 76 00             	lea    0x0(%esi),%esi
  8034bc:	2b 04 24             	sub    (%esp),%eax
  8034bf:	19 fa                	sbb    %edi,%edx
  8034c1:	89 d1                	mov    %edx,%ecx
  8034c3:	89 c6                	mov    %eax,%esi
  8034c5:	e9 71 ff ff ff       	jmp    80343b <__umoddi3+0xb3>
  8034ca:	66 90                	xchg   %ax,%ax
  8034cc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8034d0:	72 ea                	jb     8034bc <__umoddi3+0x134>
  8034d2:	89 d9                	mov    %ebx,%ecx
  8034d4:	e9 62 ff ff ff       	jmp    80343b <__umoddi3+0xb3>
