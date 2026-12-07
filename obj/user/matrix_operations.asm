
obj/user/matrix_operations:     file format elf32-i386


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
  800031:	e8 e4 09 00 00       	call   800a1a <libmain>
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
  80003c:	81 ec 24 01 00 00    	sub    $0x124,%esp
	char Line[255] ;
	char Chose ;
	int val =0 ;
  800042:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int NumOfElements = 3;
  800049:	c7 45 e4 03 00 00 00 	movl   $0x3,-0x1c(%ebp)
	do
	{
		val = 0;
  800050:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		NumOfElements = 3;
  800057:	c7 45 e4 03 00 00 00 	movl   $0x3,-0x1c(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  80005e:	e8 f8 25 00 00       	call   80265b <sys_lock_cons>
		cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 e0 36 80 00       	push   $0x8036e0
  80006b:	e8 06 0d 00 00       	call   800d76 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 e4 36 80 00       	push   $0x8036e4
  80007b:	e8 f6 0c 00 00       	call   800d76 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 08 37 80 00       	push   $0x803708
  80008b:	e8 e6 0c 00 00       	call   800d76 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 e4 36 80 00       	push   $0x8036e4
  80009b:	e8 d6 0c 00 00       	call   800d76 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 e0 36 80 00       	push   $0x8036e0
  8000ab:	e8 c6 0c 00 00       	call   800d76 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

		readline("Enter the number of elements: ", Line);
  8000b3:	83 ec 08             	sub    $0x8,%esp
  8000b6:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000bc:	50                   	push   %eax
  8000bd:	68 2c 37 80 00       	push   $0x80372c
  8000c2:	e8 88 13 00 00       	call   80144f <readline>
  8000c7:	83 c4 10             	add    $0x10,%esp
		NumOfElements = strtol(Line, NULL, 10) ;
  8000ca:	83 ec 04             	sub    $0x4,%esp
  8000cd:	6a 0a                	push   $0xa
  8000cf:	6a 00                	push   $0x0
  8000d1:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000d7:	50                   	push   %eax
  8000d8:	e8 89 19 00 00       	call   801a66 <strtol>
  8000dd:	83 c4 10             	add    $0x10,%esp
  8000e0:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		cprintf("Chose the initialization method:\n") ;
  8000e3:	83 ec 0c             	sub    $0xc,%esp
  8000e6:	68 4c 37 80 00       	push   $0x80374c
  8000eb:	e8 86 0c 00 00       	call   800d76 <cprintf>
  8000f0:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000f3:	83 ec 0c             	sub    $0xc,%esp
  8000f6:	68 6e 37 80 00       	push   $0x80376e
  8000fb:	e8 76 0c 00 00       	call   800d76 <cprintf>
  800100:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Identical\n") ;
  800103:	83 ec 0c             	sub    $0xc,%esp
  800106:	68 7c 37 80 00       	push   $0x80377c
  80010b:	e8 66 0c 00 00       	call   800d76 <cprintf>
  800110:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 8a 37 80 00       	push   $0x80378a
  80011b:	e8 56 0c 00 00       	call   800d76 <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	68 9a 37 80 00       	push   $0x80379a
  80012b:	e8 46 0c 00 00       	call   800d76 <cprintf>
  800130:	83 c4 10             	add    $0x10,%esp
			Chose = getchar() ;
  800133:	e8 bf 08 00 00       	call   8009f7 <getchar>
  800138:	88 45 e3             	mov    %al,-0x1d(%ebp)
			cputchar(Chose);
  80013b:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  80013f:	83 ec 0c             	sub    $0xc,%esp
  800142:	50                   	push   %eax
  800143:	e8 90 08 00 00       	call   8009d8 <cputchar>
  800148:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80014b:	83 ec 0c             	sub    $0xc,%esp
  80014e:	6a 0a                	push   $0xa
  800150:	e8 83 08 00 00       	call   8009d8 <cputchar>
  800155:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800158:	80 7d e3 61          	cmpb   $0x61,-0x1d(%ebp)
  80015c:	74 0c                	je     80016a <_main+0x132>
  80015e:	80 7d e3 62          	cmpb   $0x62,-0x1d(%ebp)
  800162:	74 06                	je     80016a <_main+0x132>
  800164:	80 7d e3 63          	cmpb   $0x63,-0x1d(%ebp)
  800168:	75 b9                	jne    800123 <_main+0xeb>

		if (Chose == 'b')
  80016a:	80 7d e3 62          	cmpb   $0x62,-0x1d(%ebp)
  80016e:	75 30                	jne    8001a0 <_main+0x168>
		{
			readline("Enter the value to be initialized: ", Line);
  800170:	83 ec 08             	sub    $0x8,%esp
  800173:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  800179:	50                   	push   %eax
  80017a:	68 a4 37 80 00       	push   $0x8037a4
  80017f:	e8 cb 12 00 00       	call   80144f <readline>
  800184:	83 c4 10             	add    $0x10,%esp
			val = strtol(Line, NULL, 10) ;
  800187:	83 ec 04             	sub    $0x4,%esp
  80018a:	6a 0a                	push   $0xa
  80018c:	6a 00                	push   $0x0
  80018e:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  800194:	50                   	push   %eax
  800195:	e8 cc 18 00 00       	call   801a66 <strtol>
  80019a:	83 c4 10             	add    $0x10,%esp
  80019d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  8001a0:	e8 d0 24 00 00       	call   802675 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  8001a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001a8:	c1 e0 02             	shl    $0x2,%eax
  8001ab:	83 ec 0c             	sub    $0xc,%esp
  8001ae:	50                   	push   %eax
  8001af:	e8 53 1e 00 00       	call   802007 <malloc>
  8001b4:	83 c4 10             	add    $0x10,%esp
  8001b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  8001ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001bd:	c1 e0 02             	shl    $0x2,%eax
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	50                   	push   %eax
  8001c4:	e8 3e 1e 00 00       	call   802007 <malloc>
  8001c9:	83 c4 10             	add    $0x10,%esp
  8001cc:	89 45 d8             	mov    %eax,-0x28(%ebp)

		for (int i = 0; i < NumOfElements; ++i)
  8001cf:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001d6:	eb 4b                	jmp    800223 <_main+0x1eb>
		{
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
  8001d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001db:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001e2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001e5:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001eb:	c1 e0 02             	shl    $0x2,%eax
  8001ee:	83 ec 0c             	sub    $0xc,%esp
  8001f1:	50                   	push   %eax
  8001f2:	e8 10 1e 00 00       	call   802007 <malloc>
  8001f7:	83 c4 10             	add    $0x10,%esp
  8001fa:	89 03                	mov    %eax,(%ebx)
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
  8001fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800206:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800209:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  80020c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80020f:	c1 e0 02             	shl    $0x2,%eax
  800212:	83 ec 0c             	sub    $0xc,%esp
  800215:	50                   	push   %eax
  800216:	e8 ec 1d 00 00       	call   802007 <malloc>
  80021b:	83 c4 10             	add    $0x10,%esp
  80021e:	89 03                	mov    %eax,(%ebx)
		sys_unlock_cons();

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
		int **M2 = malloc(sizeof(int) * NumOfElements) ;

		for (int i = 0; i < NumOfElements; ++i)
  800220:	ff 45 f0             	incl   -0x10(%ebp)
  800223:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800226:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800229:	7c ad                	jl     8001d8 <_main+0x1a0>
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
		}

		int  i ;
		switch (Chose)
  80022b:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  80022f:	83 f8 62             	cmp    $0x62,%eax
  800232:	74 2e                	je     800262 <_main+0x22a>
  800234:	83 f8 63             	cmp    $0x63,%eax
  800237:	74 53                	je     80028c <_main+0x254>
  800239:	83 f8 61             	cmp    $0x61,%eax
  80023c:	75 72                	jne    8002b0 <_main+0x278>
		{
		case 'a':
			InitializeAscending(M1, NumOfElements);
  80023e:	83 ec 08             	sub    $0x8,%esp
  800241:	ff 75 e4             	pushl  -0x1c(%ebp)
  800244:	ff 75 dc             	pushl  -0x24(%ebp)
  800247:	e8 9b 05 00 00       	call   8007e7 <InitializeAscending>
  80024c:	83 c4 10             	add    $0x10,%esp
			InitializeAscending(M2, NumOfElements);
  80024f:	83 ec 08             	sub    $0x8,%esp
  800252:	ff 75 e4             	pushl  -0x1c(%ebp)
  800255:	ff 75 d8             	pushl  -0x28(%ebp)
  800258:	e8 8a 05 00 00       	call   8007e7 <InitializeAscending>
  80025d:	83 c4 10             	add    $0x10,%esp
			break ;
  800260:	eb 70                	jmp    8002d2 <_main+0x29a>
		case 'b':
			InitializeIdentical(M1, NumOfElements, val);
  800262:	83 ec 04             	sub    $0x4,%esp
  800265:	ff 75 f4             	pushl  -0xc(%ebp)
  800268:	ff 75 e4             	pushl  -0x1c(%ebp)
  80026b:	ff 75 dc             	pushl  -0x24(%ebp)
  80026e:	e8 c3 05 00 00       	call   800836 <InitializeIdentical>
  800273:	83 c4 10             	add    $0x10,%esp
			InitializeIdentical(M2, NumOfElements, val);
  800276:	83 ec 04             	sub    $0x4,%esp
  800279:	ff 75 f4             	pushl  -0xc(%ebp)
  80027c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80027f:	ff 75 d8             	pushl  -0x28(%ebp)
  800282:	e8 af 05 00 00       	call   800836 <InitializeIdentical>
  800287:	83 c4 10             	add    $0x10,%esp
			break ;
  80028a:	eb 46                	jmp    8002d2 <_main+0x29a>
		case 'c':
			InitializeSemiRandom(M1, NumOfElements);
  80028c:	83 ec 08             	sub    $0x8,%esp
  80028f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800292:	ff 75 dc             	pushl  -0x24(%ebp)
  800295:	e8 eb 05 00 00       	call   800885 <InitializeSemiRandom>
  80029a:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  80029d:	83 ec 08             	sub    $0x8,%esp
  8002a0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002a3:	ff 75 d8             	pushl  -0x28(%ebp)
  8002a6:	e8 da 05 00 00       	call   800885 <InitializeSemiRandom>
  8002ab:	83 c4 10             	add    $0x10,%esp
			//PrintElements(M1, NumOfElements);
			break ;
  8002ae:	eb 22                	jmp    8002d2 <_main+0x29a>
		default:
			InitializeSemiRandom(M1, NumOfElements);
  8002b0:	83 ec 08             	sub    $0x8,%esp
  8002b3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002b6:	ff 75 dc             	pushl  -0x24(%ebp)
  8002b9:	e8 c7 05 00 00       	call   800885 <InitializeSemiRandom>
  8002be:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  8002c1:	83 ec 08             	sub    $0x8,%esp
  8002c4:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002c7:	ff 75 d8             	pushl  -0x28(%ebp)
  8002ca:	e8 b6 05 00 00       	call   800885 <InitializeSemiRandom>
  8002cf:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
  8002d2:	e8 84 23 00 00       	call   80265b <sys_lock_cons>
		cprintf("Chose the desired operation:\n") ;
  8002d7:	83 ec 0c             	sub    $0xc,%esp
  8002da:	68 c8 37 80 00       	push   $0x8037c8
  8002df:	e8 92 0a 00 00       	call   800d76 <cprintf>
  8002e4:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Addition       (+)\n") ;
  8002e7:	83 ec 0c             	sub    $0xc,%esp
  8002ea:	68 e6 37 80 00       	push   $0x8037e6
  8002ef:	e8 82 0a 00 00       	call   800d76 <cprintf>
  8002f4:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Subtraction    (-)\n") ;
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 fd 37 80 00       	push   $0x8037fd
  8002ff:	e8 72 0a 00 00       	call   800d76 <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Multiplication (x)\n");
  800307:	83 ec 0c             	sub    $0xc,%esp
  80030a:	68 14 38 80 00       	push   $0x803814
  80030f:	e8 62 0a 00 00       	call   800d76 <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800317:	83 ec 0c             	sub    $0xc,%esp
  80031a:	68 9a 37 80 00       	push   $0x80379a
  80031f:	e8 52 0a 00 00       	call   800d76 <cprintf>
  800324:	83 c4 10             	add    $0x10,%esp
			Chose = getchar() ;
  800327:	e8 cb 06 00 00       	call   8009f7 <getchar>
  80032c:	88 45 e3             	mov    %al,-0x1d(%ebp)
			cputchar(Chose);
  80032f:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  800333:	83 ec 0c             	sub    $0xc,%esp
  800336:	50                   	push   %eax
  800337:	e8 9c 06 00 00       	call   8009d8 <cputchar>
  80033c:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80033f:	83 ec 0c             	sub    $0xc,%esp
  800342:	6a 0a                	push   $0xa
  800344:	e8 8f 06 00 00       	call   8009d8 <cputchar>
  800349:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80034c:	80 7d e3 61          	cmpb   $0x61,-0x1d(%ebp)
  800350:	74 0c                	je     80035e <_main+0x326>
  800352:	80 7d e3 62          	cmpb   $0x62,-0x1d(%ebp)
  800356:	74 06                	je     80035e <_main+0x326>
  800358:	80 7d e3 63          	cmpb   $0x63,-0x1d(%ebp)
  80035c:	75 b9                	jne    800317 <_main+0x2df>
		sys_unlock_cons();
  80035e:	e8 12 23 00 00       	call   802675 <sys_unlock_cons>


		int64** Res = NULL ;
  800363:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		switch (Chose)
  80036a:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  80036e:	83 f8 62             	cmp    $0x62,%eax
  800371:	74 23                	je     800396 <_main+0x35e>
  800373:	83 f8 63             	cmp    $0x63,%eax
  800376:	74 37                	je     8003af <_main+0x377>
  800378:	83 f8 61             	cmp    $0x61,%eax
  80037b:	75 4b                	jne    8003c8 <_main+0x390>
		{
		case 'a':
			Res = MatrixAddition(M1, M2, NumOfElements);
  80037d:	83 ec 04             	sub    $0x4,%esp
  800380:	ff 75 e4             	pushl  -0x1c(%ebp)
  800383:	ff 75 d8             	pushl  -0x28(%ebp)
  800386:	ff 75 dc             	pushl  -0x24(%ebp)
  800389:	e8 9f 02 00 00       	call   80062d <MatrixAddition>
  80038e:	83 c4 10             	add    $0x10,%esp
  800391:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  800394:	eb 49                	jmp    8003df <_main+0x3a7>
		case 'b':
			Res = MatrixSubtraction(M1, M2, NumOfElements);
  800396:	83 ec 04             	sub    $0x4,%esp
  800399:	ff 75 e4             	pushl  -0x1c(%ebp)
  80039c:	ff 75 d8             	pushl  -0x28(%ebp)
  80039f:	ff 75 dc             	pushl  -0x24(%ebp)
  8003a2:	e8 62 03 00 00       	call   800709 <MatrixSubtraction>
  8003a7:	83 c4 10             	add    $0x10,%esp
  8003aa:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003ad:	eb 30                	jmp    8003df <_main+0x3a7>
		case 'c':
			Res = MatrixMultiply(M1, M2, NumOfElements);
  8003af:	83 ec 04             	sub    $0x4,%esp
  8003b2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003b5:	ff 75 d8             	pushl  -0x28(%ebp)
  8003b8:	ff 75 dc             	pushl  -0x24(%ebp)
  8003bb:	e8 1d 01 00 00       	call   8004dd <MatrixMultiply>
  8003c0:	83 c4 10             	add    $0x10,%esp
  8003c3:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003c6:	eb 17                	jmp    8003df <_main+0x3a7>
		default:
			Res = MatrixAddition(M1, M2, NumOfElements);
  8003c8:	83 ec 04             	sub    $0x4,%esp
  8003cb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003ce:	ff 75 d8             	pushl  -0x28(%ebp)
  8003d1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003d4:	e8 54 02 00 00       	call   80062d <MatrixAddition>
  8003d9:	83 c4 10             	add    $0x10,%esp
  8003dc:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
		}


		sys_lock_cons();
  8003df:	e8 77 22 00 00       	call   80265b <sys_lock_cons>
		cprintf("Operation is COMPLETED.\n");
  8003e4:	83 ec 0c             	sub    $0xc,%esp
  8003e7:	68 2b 38 80 00       	push   $0x80382b
  8003ec:	e8 85 09 00 00       	call   800d76 <cprintf>
  8003f1:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8003f4:	e8 7c 22 00 00       	call   802675 <sys_unlock_cons>

		for (int i = 0; i < NumOfElements; ++i)
  8003f9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800400:	eb 5a                	jmp    80045c <_main+0x424>
		{
			free(M1[i]);
  800402:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800405:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80040c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80040f:	01 d0                	add    %edx,%eax
  800411:	8b 00                	mov    (%eax),%eax
  800413:	83 ec 0c             	sub    $0xc,%esp
  800416:	50                   	push   %eax
  800417:	e8 73 1e 00 00       	call   80228f <free>
  80041c:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  80041f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800422:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800429:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80042c:	01 d0                	add    %edx,%eax
  80042e:	8b 00                	mov    (%eax),%eax
  800430:	83 ec 0c             	sub    $0xc,%esp
  800433:	50                   	push   %eax
  800434:	e8 56 1e 00 00       	call   80228f <free>
  800439:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80043c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80043f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800446:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800449:	01 d0                	add    %edx,%eax
  80044b:	8b 00                	mov    (%eax),%eax
  80044d:	83 ec 0c             	sub    $0xc,%esp
  800450:	50                   	push   %eax
  800451:	e8 39 1e 00 00       	call   80228f <free>
  800456:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
		cprintf("Operation is COMPLETED.\n");
		sys_unlock_cons();

		for (int i = 0; i < NumOfElements; ++i)
  800459:	ff 45 e8             	incl   -0x18(%ebp)
  80045c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80045f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800462:	7c 9e                	jl     800402 <_main+0x3ca>
		{
			free(M1[i]);
			free(M2[i]);
			free(Res[i]);
		}
		free(M1) ;
  800464:	83 ec 0c             	sub    $0xc,%esp
  800467:	ff 75 dc             	pushl  -0x24(%ebp)
  80046a:	e8 20 1e 00 00       	call   80228f <free>
  80046f:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800472:	83 ec 0c             	sub    $0xc,%esp
  800475:	ff 75 d8             	pushl  -0x28(%ebp)
  800478:	e8 12 1e 00 00       	call   80228f <free>
  80047d:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800480:	83 ec 0c             	sub    $0xc,%esp
  800483:	ff 75 ec             	pushl  -0x14(%ebp)
  800486:	e8 04 1e 00 00       	call   80228f <free>
  80048b:	83 c4 10             	add    $0x10,%esp


		sys_lock_cons();
  80048e:	e8 c8 21 00 00       	call   80265b <sys_lock_cons>
		cprintf("Do you want to repeat (y/n): ") ;
  800493:	83 ec 0c             	sub    $0xc,%esp
  800496:	68 44 38 80 00       	push   $0x803844
  80049b:	e8 d6 08 00 00       	call   800d76 <cprintf>
  8004a0:	83 c4 10             	add    $0x10,%esp
		Chose = getchar() ;
  8004a3:	e8 4f 05 00 00       	call   8009f7 <getchar>
  8004a8:	88 45 e3             	mov    %al,-0x1d(%ebp)
		cputchar(Chose);
  8004ab:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  8004af:	83 ec 0c             	sub    $0xc,%esp
  8004b2:	50                   	push   %eax
  8004b3:	e8 20 05 00 00       	call   8009d8 <cputchar>
  8004b8:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  8004bb:	83 ec 0c             	sub    $0xc,%esp
  8004be:	6a 0a                	push   $0xa
  8004c0:	e8 13 05 00 00       	call   8009d8 <cputchar>
  8004c5:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8004c8:	e8 a8 21 00 00       	call   802675 <sys_unlock_cons>

	} while (Chose == 'y');
  8004cd:	80 7d e3 79          	cmpb   $0x79,-0x1d(%ebp)
  8004d1:	0f 84 79 fb ff ff    	je     800050 <_main+0x18>

}
  8004d7:	90                   	nop
  8004d8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004db:	c9                   	leave  
  8004dc:	c3                   	ret    

008004dd <MatrixMultiply>:

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
  8004dd:	55                   	push   %ebp
  8004de:	89 e5                	mov    %esp,%ebp
  8004e0:	57                   	push   %edi
  8004e1:	56                   	push   %esi
  8004e2:	53                   	push   %ebx
  8004e3:	83 ec 2c             	sub    $0x2c,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  8004e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8004e9:	c1 e0 03             	shl    $0x3,%eax
  8004ec:	83 ec 0c             	sub    $0xc,%esp
  8004ef:	50                   	push   %eax
  8004f0:	e8 12 1b 00 00       	call   802007 <malloc>
  8004f5:	83 c4 10             	add    $0x10,%esp
  8004f8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  8004fb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800502:	eb 27                	jmp    80052b <MatrixMultiply+0x4e>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800504:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800507:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80050e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800511:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800514:	8b 45 10             	mov    0x10(%ebp),%eax
  800517:	c1 e0 03             	shl    $0x3,%eax
  80051a:	83 ec 0c             	sub    $0xc,%esp
  80051d:	50                   	push   %eax
  80051e:	e8 e4 1a 00 00       	call   802007 <malloc>
  800523:	83 c4 10             	add    $0x10,%esp
  800526:	89 03                	mov    %eax,(%ebx)

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800528:	ff 45 e4             	incl   -0x1c(%ebp)
  80052b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80052e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800531:	7c d1                	jl     800504 <MatrixMultiply+0x27>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800533:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80053a:	e9 d7 00 00 00       	jmp    800616 <MatrixMultiply+0x139>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80053f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800546:	e9 bc 00 00 00       	jmp    800607 <MatrixMultiply+0x12a>
		{
			Res[i][j] = 0 ;
  80054b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80054e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800555:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800558:	01 d0                	add    %edx,%eax
  80055a:	8b 00                	mov    (%eax),%eax
  80055c:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80055f:	c1 e2 03             	shl    $0x3,%edx
  800562:	01 d0                	add    %edx,%eax
  800564:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80056a:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
			for (int k = 0; k < NumOfElements; ++k)
  800571:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800578:	eb 7e                	jmp    8005f8 <MatrixMultiply+0x11b>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
  80057a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800584:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800587:	01 d0                	add    %edx,%eax
  800589:	8b 00                	mov    (%eax),%eax
  80058b:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80058e:	c1 e2 03             	shl    $0x3,%edx
  800591:	8d 34 10             	lea    (%eax,%edx,1),%esi
  800594:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800597:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80059e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a1:	01 d0                	add    %edx,%eax
  8005a3:	8b 00                	mov    (%eax),%eax
  8005a5:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005a8:	c1 e2 03             	shl    $0x3,%edx
  8005ab:	01 d0                	add    %edx,%eax
  8005ad:	8b 08                	mov    (%eax),%ecx
  8005af:	8b 58 04             	mov    0x4(%eax),%ebx
  8005b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bf:	01 d0                	add    %edx,%eax
  8005c1:	8b 00                	mov    (%eax),%eax
  8005c3:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005c6:	c1 e2 02             	shl    $0x2,%edx
  8005c9:	01 d0                	add    %edx,%eax
  8005cb:	8b 10                	mov    (%eax),%edx
  8005cd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005d0:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
  8005d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005da:	01 f8                	add    %edi,%eax
  8005dc:	8b 00                	mov    (%eax),%eax
  8005de:	8b 7d dc             	mov    -0x24(%ebp),%edi
  8005e1:	c1 e7 02             	shl    $0x2,%edi
  8005e4:	01 f8                	add    %edi,%eax
  8005e6:	8b 00                	mov    (%eax),%eax
  8005e8:	0f af c2             	imul   %edx,%eax
  8005eb:	99                   	cltd   
  8005ec:	01 c8                	add    %ecx,%eax
  8005ee:	11 da                	adc    %ebx,%edx
  8005f0:	89 06                	mov    %eax,(%esi)
  8005f2:	89 56 04             	mov    %edx,0x4(%esi)
	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = 0 ;
			for (int k = 0; k < NumOfElements; ++k)
  8005f5:	ff 45 d8             	incl   -0x28(%ebp)
  8005f8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005fb:	3b 45 10             	cmp    0x10(%ebp),%eax
  8005fe:	0f 8c 76 ff ff ff    	jl     80057a <MatrixMultiply+0x9d>
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  800604:	ff 45 dc             	incl   -0x24(%ebp)
  800607:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80060a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80060d:	0f 8c 38 ff ff ff    	jl     80054b <MatrixMultiply+0x6e>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800613:	ff 45 e0             	incl   -0x20(%ebp)
  800616:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800619:	3b 45 10             	cmp    0x10(%ebp),%eax
  80061c:	0f 8c 1d ff ff ff    	jl     80053f <MatrixMultiply+0x62>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
			}
		}
	}
	return Res;
  800622:	8b 45 d4             	mov    -0x2c(%ebp),%eax
}
  800625:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800628:	5b                   	pop    %ebx
  800629:	5e                   	pop    %esi
  80062a:	5f                   	pop    %edi
  80062b:	5d                   	pop    %ebp
  80062c:	c3                   	ret    

0080062d <MatrixAddition>:

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
  80062d:	55                   	push   %ebp
  80062e:	89 e5                	mov    %esp,%ebp
  800630:	53                   	push   %ebx
  800631:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800634:	8b 45 10             	mov    0x10(%ebp),%eax
  800637:	c1 e0 03             	shl    $0x3,%eax
  80063a:	83 ec 0c             	sub    $0xc,%esp
  80063d:	50                   	push   %eax
  80063e:	e8 c4 19 00 00       	call   802007 <malloc>
  800643:	83 c4 10             	add    $0x10,%esp
  800646:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800649:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800650:	eb 27                	jmp    800679 <MatrixAddition+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800652:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800655:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80065c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80065f:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800662:	8b 45 10             	mov    0x10(%ebp),%eax
  800665:	c1 e0 03             	shl    $0x3,%eax
  800668:	83 ec 0c             	sub    $0xc,%esp
  80066b:	50                   	push   %eax
  80066c:	e8 96 19 00 00       	call   802007 <malloc>
  800671:	83 c4 10             	add    $0x10,%esp
  800674:	89 03                	mov    %eax,(%ebx)

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800676:	ff 45 f4             	incl   -0xc(%ebp)
  800679:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80067f:	7c d1                	jl     800652 <MatrixAddition+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800681:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800688:	eb 6f                	jmp    8006f9 <MatrixAddition+0xcc>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80068a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800691:	eb 5b                	jmp    8006ee <MatrixAddition+0xc1>
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
  800693:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800696:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006a0:	01 d0                	add    %edx,%eax
  8006a2:	8b 00                	mov    (%eax),%eax
  8006a4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006a7:	c1 e2 03             	shl    $0x3,%edx
  8006aa:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8006ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ba:	01 d0                	add    %edx,%eax
  8006bc:	8b 00                	mov    (%eax),%eax
  8006be:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006c1:	c1 e2 02             	shl    $0x2,%edx
  8006c4:	01 d0                	add    %edx,%eax
  8006c6:	8b 10                	mov    (%eax),%edx
  8006c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006cb:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8006d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d5:	01 d8                	add    %ebx,%eax
  8006d7:	8b 00                	mov    (%eax),%eax
  8006d9:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8006dc:	c1 e3 02             	shl    $0x2,%ebx
  8006df:	01 d8                	add    %ebx,%eax
  8006e1:	8b 00                	mov    (%eax),%eax
  8006e3:	01 d0                	add    %edx,%eax
  8006e5:	99                   	cltd   
  8006e6:	89 01                	mov    %eax,(%ecx)
  8006e8:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8006eb:	ff 45 ec             	incl   -0x14(%ebp)
  8006ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006f1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006f4:	7c 9d                	jl     800693 <MatrixAddition+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8006f6:	ff 45 f0             	incl   -0x10(%ebp)
  8006f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006fc:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006ff:	7c 89                	jl     80068a <MatrixAddition+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
		}
	}
	return Res;
  800701:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800704:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800707:	c9                   	leave  
  800708:	c3                   	ret    

00800709 <MatrixSubtraction>:

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
  800709:	55                   	push   %ebp
  80070a:	89 e5                	mov    %esp,%ebp
  80070c:	53                   	push   %ebx
  80070d:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800710:	8b 45 10             	mov    0x10(%ebp),%eax
  800713:	c1 e0 03             	shl    $0x3,%eax
  800716:	83 ec 0c             	sub    $0xc,%esp
  800719:	50                   	push   %eax
  80071a:	e8 e8 18 00 00       	call   802007 <malloc>
  80071f:	83 c4 10             	add    $0x10,%esp
  800722:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800725:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80072c:	eb 27                	jmp    800755 <MatrixSubtraction+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  80072e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800731:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800738:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80073b:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  80073e:	8b 45 10             	mov    0x10(%ebp),%eax
  800741:	c1 e0 03             	shl    $0x3,%eax
  800744:	83 ec 0c             	sub    $0xc,%esp
  800747:	50                   	push   %eax
  800748:	e8 ba 18 00 00       	call   802007 <malloc>
  80074d:	83 c4 10             	add    $0x10,%esp
  800750:	89 03                	mov    %eax,(%ebx)

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800752:	ff 45 f4             	incl   -0xc(%ebp)
  800755:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800758:	3b 45 10             	cmp    0x10(%ebp),%eax
  80075b:	7c d1                	jl     80072e <MatrixSubtraction+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  80075d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800764:	eb 71                	jmp    8007d7 <MatrixSubtraction+0xce>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800766:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80076d:	eb 5d                	jmp    8007cc <MatrixSubtraction+0xc3>
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
  80076f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800772:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800779:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80077c:	01 d0                	add    %edx,%eax
  80077e:	8b 00                	mov    (%eax),%eax
  800780:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800783:	c1 e2 03             	shl    $0x3,%edx
  800786:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  800789:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80078c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800793:	8b 45 08             	mov    0x8(%ebp),%eax
  800796:	01 d0                	add    %edx,%eax
  800798:	8b 00                	mov    (%eax),%eax
  80079a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80079d:	c1 e2 02             	shl    $0x2,%edx
  8007a0:	01 d0                	add    %edx,%eax
  8007a2:	8b 10                	mov    (%eax),%edx
  8007a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007a7:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8007ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007b1:	01 d8                	add    %ebx,%eax
  8007b3:	8b 00                	mov    (%eax),%eax
  8007b5:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8007b8:	c1 e3 02             	shl    $0x2,%ebx
  8007bb:	01 d8                	add    %ebx,%eax
  8007bd:	8b 00                	mov    (%eax),%eax
  8007bf:	29 c2                	sub    %eax,%edx
  8007c1:	89 d0                	mov    %edx,%eax
  8007c3:	99                   	cltd   
  8007c4:	89 01                	mov    %eax,(%ecx)
  8007c6:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8007c9:	ff 45 ec             	incl   -0x14(%ebp)
  8007cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007cf:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007d2:	7c 9b                	jl     80076f <MatrixSubtraction+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8007d4:	ff 45 f0             	incl   -0x10(%ebp)
  8007d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007da:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007dd:	7c 87                	jl     800766 <MatrixSubtraction+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
		}
	}
	return Res;
  8007df:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8007e2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007e5:	c9                   	leave  
  8007e6:	c3                   	ret    

008007e7 <InitializeAscending>:

///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
  8007e7:	55                   	push   %ebp
  8007e8:	89 e5                	mov    %esp,%ebp
  8007ea:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8007ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8007f4:	eb 35                	jmp    80082b <InitializeAscending+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8007f6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8007fd:	eb 21                	jmp    800820 <InitializeAscending+0x39>
		{
			(Elements)[i][j] = j ;
  8007ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800802:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800809:	8b 45 08             	mov    0x8(%ebp),%eax
  80080c:	01 d0                	add    %edx,%eax
  80080e:	8b 00                	mov    (%eax),%eax
  800810:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800813:	c1 e2 02             	shl    $0x2,%edx
  800816:	01 c2                	add    %eax,%edx
  800818:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80081b:	89 02                	mov    %eax,(%edx)
void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80081d:	ff 45 f8             	incl   -0x8(%ebp)
  800820:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800823:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800826:	7c d7                	jl     8007ff <InitializeAscending+0x18>
///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800828:	ff 45 fc             	incl   -0x4(%ebp)
  80082b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80082e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800831:	7c c3                	jl     8007f6 <InitializeAscending+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = j ;
		}
	}
}
  800833:	90                   	nop
  800834:	c9                   	leave  
  800835:	c3                   	ret    

00800836 <InitializeIdentical>:

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
  800836:	55                   	push   %ebp
  800837:	89 e5                	mov    %esp,%ebp
  800839:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80083c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800843:	eb 35                	jmp    80087a <InitializeIdentical+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800845:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80084c:	eb 21                	jmp    80086f <InitializeIdentical+0x39>
		{
			(Elements)[i][j] = value ;
  80084e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800851:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800858:	8b 45 08             	mov    0x8(%ebp),%eax
  80085b:	01 d0                	add    %edx,%eax
  80085d:	8b 00                	mov    (%eax),%eax
  80085f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800862:	c1 e2 02             	shl    $0x2,%edx
  800865:	01 c2                	add    %eax,%edx
  800867:	8b 45 10             	mov    0x10(%ebp),%eax
  80086a:	89 02                	mov    %eax,(%edx)
void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80086c:	ff 45 f8             	incl   -0x8(%ebp)
  80086f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800872:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800875:	7c d7                	jl     80084e <InitializeIdentical+0x18>
}

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800877:	ff 45 fc             	incl   -0x4(%ebp)
  80087a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80087d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800880:	7c c3                	jl     800845 <InitializeIdentical+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = value ;
		}
	}
}
  800882:	90                   	nop
  800883:	c9                   	leave  
  800884:	c3                   	ret    

00800885 <InitializeSemiRandom>:

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
  800885:	55                   	push   %ebp
  800886:	89 e5                	mov    %esp,%ebp
  800888:	53                   	push   %ebx
  800889:	83 ec 20             	sub    $0x20,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80088c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800893:	eb 56                	jmp    8008eb <InitializeSemiRandom+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800895:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80089c:	eb 42                	jmp    8008e0 <InitializeSemiRandom+0x5b>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
  80089e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008a1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	01 d0                	add    %edx,%eax
  8008ad:	8b 00                	mov    (%eax),%eax
  8008af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b2:	c1 e2 02             	shl    $0x2,%edx
  8008b5:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8008b8:	0f 31                	rdtsc  
  8008ba:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008bd:	89 55 e8             	mov    %edx,-0x18(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8008c0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008c3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8008c6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008c9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8008cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008cf:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008d2:	ba 00 00 00 00       	mov    $0x0,%edx
  8008d7:	f7 f3                	div    %ebx
  8008d9:	89 d0                	mov    %edx,%eax
  8008db:	89 01                	mov    %eax,(%ecx)
void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008dd:	ff 45 f4             	incl   -0xc(%ebp)
  8008e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008e3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008e6:	7c b6                	jl     80089e <InitializeSemiRandom+0x19>
}

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8008e8:	ff 45 f8             	incl   -0x8(%ebp)
  8008eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008ee:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008f1:	7c a2                	jl     800895 <InitializeSemiRandom+0x10>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
			//	cprintf("i=%d\n",i);
		}
	}
}
  8008f3:	90                   	nop
  8008f4:	83 c4 20             	add    $0x20,%esp
  8008f7:	5b                   	pop    %ebx
  8008f8:	5d                   	pop    %ebp
  8008f9:	c3                   	ret    

008008fa <PrintElements>:

void PrintElements(int **Elements, int NumOfElements)
{
  8008fa:	55                   	push   %ebp
  8008fb:	89 e5                	mov    %esp,%ebp
  8008fd:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800900:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800907:	eb 53                	jmp    80095c <PrintElements+0x62>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800909:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800910:	eb 2f                	jmp    800941 <PrintElements+0x47>
		{
			cprintf("%~%d, ",Elements[i][j]);
  800912:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800915:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80091c:	8b 45 08             	mov    0x8(%ebp),%eax
  80091f:	01 d0                	add    %edx,%eax
  800921:	8b 00                	mov    (%eax),%eax
  800923:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800926:	c1 e2 02             	shl    $0x2,%edx
  800929:	01 d0                	add    %edx,%eax
  80092b:	8b 00                	mov    (%eax),%eax
  80092d:	83 ec 08             	sub    $0x8,%esp
  800930:	50                   	push   %eax
  800931:	68 62 38 80 00       	push   $0x803862
  800936:	e8 3b 04 00 00       	call   800d76 <cprintf>
  80093b:	83 c4 10             	add    $0x10,%esp
void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80093e:	ff 45 f0             	incl   -0x10(%ebp)
  800941:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800944:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800947:	7c c9                	jl     800912 <PrintElements+0x18>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
  800949:	83 ec 0c             	sub    $0xc,%esp
  80094c:	68 69 38 80 00       	push   $0x803869
  800951:	e8 20 04 00 00       	call   800d76 <cprintf>
  800956:	83 c4 10             	add    $0x10,%esp
}

void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800959:	ff 45 f4             	incl   -0xc(%ebp)
  80095c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80095f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800962:	7c a5                	jl     800909 <PrintElements+0xf>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  800964:	90                   	nop
  800965:	c9                   	leave  
  800966:	c3                   	ret    

00800967 <PrintElements64>:

void PrintElements64(int64 **Elements, int NumOfElements)
{
  800967:	55                   	push   %ebp
  800968:	89 e5                	mov    %esp,%ebp
  80096a:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80096d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800974:	eb 57                	jmp    8009cd <PrintElements64+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800976:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80097d:	eb 33                	jmp    8009b2 <PrintElements64+0x4b>
		{
			cprintf("%~%lld, ",Elements[i][j]);
  80097f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800982:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800989:	8b 45 08             	mov    0x8(%ebp),%eax
  80098c:	01 d0                	add    %edx,%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800993:	c1 e2 03             	shl    $0x3,%edx
  800996:	01 d0                	add    %edx,%eax
  800998:	8b 50 04             	mov    0x4(%eax),%edx
  80099b:	8b 00                	mov    (%eax),%eax
  80099d:	83 ec 04             	sub    $0x4,%esp
  8009a0:	52                   	push   %edx
  8009a1:	50                   	push   %eax
  8009a2:	68 6d 38 80 00       	push   $0x80386d
  8009a7:	e8 ca 03 00 00       	call   800d76 <cprintf>
  8009ac:	83 c4 10             	add    $0x10,%esp
void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8009af:	ff 45 f0             	incl   -0x10(%ebp)
  8009b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009b5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009b8:	7c c5                	jl     80097f <PrintElements64+0x18>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
  8009ba:	83 ec 0c             	sub    $0xc,%esp
  8009bd:	68 69 38 80 00       	push   $0x803869
  8009c2:	e8 af 03 00 00       	call   800d76 <cprintf>
  8009c7:	83 c4 10             	add    $0x10,%esp
}

void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8009ca:	ff 45 f4             	incl   -0xc(%ebp)
  8009cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009d0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d3:	7c a1                	jl     800976 <PrintElements64+0xf>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  8009d5:	90                   	nop
  8009d6:	c9                   	leave  
  8009d7:	c3                   	ret    

008009d8 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8009d8:	55                   	push   %ebp
  8009d9:	89 e5                	mov    %esp,%ebp
  8009db:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8009de:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e1:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8009e4:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8009e8:	83 ec 0c             	sub    $0xc,%esp
  8009eb:	50                   	push   %eax
  8009ec:	e8 b2 1d 00 00       	call   8027a3 <sys_cputc>
  8009f1:	83 c4 10             	add    $0x10,%esp
}
  8009f4:	90                   	nop
  8009f5:	c9                   	leave  
  8009f6:	c3                   	ret    

008009f7 <getchar>:


int
getchar(void)
{
  8009f7:	55                   	push   %ebp
  8009f8:	89 e5                	mov    %esp,%ebp
  8009fa:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8009fd:	e8 40 1c 00 00       	call   802642 <sys_cgetc>
  800a02:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800a05:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800a09:	74 f2                	je     8009fd <getchar+0x6>
	return c;
  800a0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a0e:	c9                   	leave  
  800a0f:	c3                   	ret    

00800a10 <iscons>:

int iscons(int fdnum)
{
  800a10:	55                   	push   %ebp
  800a11:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800a13:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800a18:	5d                   	pop    %ebp
  800a19:	c3                   	ret    

00800a1a <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800a1a:	55                   	push   %ebp
  800a1b:	89 e5                	mov    %esp,%ebp
  800a1d:	57                   	push   %edi
  800a1e:	56                   	push   %esi
  800a1f:	53                   	push   %ebx
  800a20:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800a26:	e8 a8 1e 00 00       	call   8028d3 <sys_getenvindex>
  800a2b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a2e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a31:	89 d0                	mov    %edx,%eax
  800a33:	c1 e0 03             	shl    $0x3,%eax
  800a36:	01 d0                	add    %edx,%eax
  800a38:	c1 e0 06             	shl    $0x6,%eax
  800a3b:	01 d0                	add    %edx,%eax
  800a3d:	c1 e0 03             	shl    $0x3,%eax
  800a40:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a45:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a4a:	a1 20 50 80 00       	mov    0x805020,%eax
  800a4f:	8a 40 10             	mov    0x10(%eax),%al
  800a52:	84 c0                	test   %al,%al
  800a54:	74 0d                	je     800a63 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a56:	a1 20 50 80 00       	mov    0x805020,%eax
  800a5b:	83 c0 10             	add    $0x10,%eax
  800a5e:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a63:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a67:	7e 0a                	jle    800a73 <libmain+0x59>
		binaryname = argv[0];
  800a69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6c:	8b 00                	mov    (%eax),%eax
  800a6e:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800a73:	83 ec 08             	sub    $0x8,%esp
  800a76:	ff 75 0c             	pushl  0xc(%ebp)
  800a79:	ff 75 08             	pushl  0x8(%ebp)
  800a7c:	e8 b7 f5 ff ff       	call   800038 <_main>
  800a81:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a84:	a1 00 50 80 00       	mov    0x805000,%eax
  800a89:	85 c0                	test   %eax,%eax
  800a8b:	0f 84 d3 01 00 00    	je     800c64 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a91:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a97:	bb f3 39 80 00       	mov    $0x8039f3,%ebx
  800a9c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800aa1:	89 c7                	mov    %eax,%edi
  800aa3:	89 de                	mov    %ebx,%esi
  800aa5:	89 d1                	mov    %edx,%ecx
  800aa7:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aa9:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800aaf:	b9 56 00 00 00       	mov    $0x56,%ecx
  800ab4:	b0 00                	mov    $0x0,%al
  800ab6:	89 d7                	mov    %edx,%edi
  800ab8:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800aba:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800ac1:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800ac4:	83 ec 08             	sub    $0x8,%esp
  800ac7:	50                   	push   %eax
  800ac8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ace:	50                   	push   %eax
  800acf:	e8 ff 1f 00 00       	call   802ad3 <sys_utilities>
  800ad4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800ad7:	e8 7f 1b 00 00       	call   80265b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800adc:	83 ec 0c             	sub    $0xc,%esp
  800adf:	68 90 38 80 00       	push   $0x803890
  800ae4:	e8 8d 02 00 00       	call   800d76 <cprintf>
  800ae9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800aef:	85 c0                	test   %eax,%eax
  800af1:	74 58                	je     800b4b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af3:	e8 f9 1f 00 00       	call   802af1 <sys_get_optimal_num_faults>
  800af8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800afb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b01:	bb 57 3a 80 00       	mov    $0x803a57,%ebx
  800b06:	ba 11 00 00 00       	mov    $0x11,%edx
  800b0b:	89 c7                	mov    %eax,%edi
  800b0d:	89 de                	mov    %ebx,%esi
  800b0f:	89 d1                	mov    %edx,%ecx
  800b11:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b13:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800b16:	b9 53 00 00 00       	mov    $0x53,%ecx
  800b1b:	b0 00                	mov    $0x0,%al
  800b1d:	89 d7                	mov    %edx,%edi
  800b1f:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800b21:	83 ec 08             	sub    $0x8,%esp
  800b24:	ff 75 dc             	pushl  -0x24(%ebp)
  800b27:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b2d:	50                   	push   %eax
  800b2e:	e8 a0 1f 00 00       	call   802ad3 <sys_utilities>
  800b33:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 dc             	pushl  -0x24(%ebp)
  800b3c:	68 b8 38 80 00       	push   $0x8038b8
  800b41:	e8 30 02 00 00       	call   800d76 <cprintf>
  800b46:	83 c4 10             	add    $0x10,%esp
  800b49:	eb 59                	jmp    800ba4 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b4b:	a1 20 50 80 00       	mov    0x805020,%eax
  800b50:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800b56:	a1 20 50 80 00       	mov    0x805020,%eax
  800b5b:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b61:	83 ec 04             	sub    $0x4,%esp
  800b64:	52                   	push   %edx
  800b65:	50                   	push   %eax
  800b66:	68 dc 38 80 00       	push   $0x8038dc
  800b6b:	e8 06 02 00 00       	call   800d76 <cprintf>
  800b70:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b73:	a1 20 50 80 00       	mov    0x805020,%eax
  800b78:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800b7e:	a1 20 50 80 00       	mov    0x805020,%eax
  800b83:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800b89:	a1 20 50 80 00       	mov    0x805020,%eax
  800b8e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800b94:	51                   	push   %ecx
  800b95:	52                   	push   %edx
  800b96:	50                   	push   %eax
  800b97:	68 08 39 80 00       	push   $0x803908
  800b9c:	e8 d5 01 00 00       	call   800d76 <cprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba4:	a1 20 50 80 00       	mov    0x805020,%eax
  800ba9:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800baf:	83 ec 08             	sub    $0x8,%esp
  800bb2:	50                   	push   %eax
  800bb3:	68 65 39 80 00       	push   $0x803965
  800bb8:	e8 b9 01 00 00       	call   800d76 <cprintf>
  800bbd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc0:	83 ec 0c             	sub    $0xc,%esp
  800bc3:	68 7e 39 80 00       	push   $0x80397e
  800bc8:	e8 a9 01 00 00       	call   800d76 <cprintf>
  800bcd:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bd0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bd7:	eb 28                	jmp    800c01 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bd9:	a1 20 50 80 00       	mov    0x805020,%eax
  800bde:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800be1:	81 c2 74 04 00 00    	add    $0x474,%edx
  800be7:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800bea:	83 ec 04             	sub    $0x4,%esp
  800bed:	50                   	push   %eax
  800bee:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf1:	68 9a 39 80 00       	push   $0x80399a
  800bf6:	e8 7b 01 00 00       	call   800d76 <cprintf>
  800bfb:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bfe:	ff 45 e4             	incl   -0x1c(%ebp)
  800c01:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800c05:	7e d2                	jle    800bd9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c07:	83 ec 0c             	sub    $0xc,%esp
  800c0a:	68 a9 39 80 00       	push   $0x8039a9
  800c0f:	e8 62 01 00 00       	call   800d76 <cprintf>
  800c14:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c17:	a1 20 50 80 00       	mov    0x805020,%eax
  800c1c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800c22:	83 ec 08             	sub    $0x8,%esp
  800c25:	50                   	push   %eax
  800c26:	68 b0 39 80 00       	push   $0x8039b0
  800c2b:	e8 46 01 00 00       	call   800d76 <cprintf>
  800c30:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c33:	a1 20 50 80 00       	mov    0x805020,%eax
  800c38:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800c3e:	83 ec 08             	sub    $0x8,%esp
  800c41:	50                   	push   %eax
  800c42:	68 d0 39 80 00       	push   $0x8039d0
  800c47:	e8 2a 01 00 00       	call   800d76 <cprintf>
  800c4c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c4f:	83 ec 0c             	sub    $0xc,%esp
  800c52:	68 90 38 80 00       	push   $0x803890
  800c57:	e8 1a 01 00 00       	call   800d76 <cprintf>
  800c5c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c5f:	e8 11 1a 00 00       	call   802675 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c64:	e8 1f 00 00 00       	call   800c88 <exit>
}
  800c69:	90                   	nop
  800c6a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c6d:	5b                   	pop    %ebx
  800c6e:	5e                   	pop    %esi
  800c6f:	5f                   	pop    %edi
  800c70:	5d                   	pop    %ebp
  800c71:	c3                   	ret    

00800c72 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c72:	55                   	push   %ebp
  800c73:	89 e5                	mov    %esp,%ebp
  800c75:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c78:	83 ec 0c             	sub    $0xc,%esp
  800c7b:	6a 00                	push   $0x0
  800c7d:	e8 1d 1c 00 00       	call   80289f <sys_destroy_env>
  800c82:	83 c4 10             	add    $0x10,%esp
}
  800c85:	90                   	nop
  800c86:	c9                   	leave  
  800c87:	c3                   	ret    

00800c88 <exit>:

void
exit(void)
{
  800c88:	55                   	push   %ebp
  800c89:	89 e5                	mov    %esp,%ebp
  800c8b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c8e:	e8 72 1c 00 00       	call   802905 <sys_exit_env>
}
  800c93:	90                   	nop
  800c94:	c9                   	leave  
  800c95:	c3                   	ret    

00800c96 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c96:	55                   	push   %ebp
  800c97:	89 e5                	mov    %esp,%ebp
  800c99:	53                   	push   %ebx
  800c9a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca0:	8b 00                	mov    (%eax),%eax
  800ca2:	8d 48 01             	lea    0x1(%eax),%ecx
  800ca5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ca8:	89 0a                	mov    %ecx,(%edx)
  800caa:	8b 55 08             	mov    0x8(%ebp),%edx
  800cad:	88 d1                	mov    %dl,%cl
  800caf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cb2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800cb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb9:	8b 00                	mov    (%eax),%eax
  800cbb:	3d ff 00 00 00       	cmp    $0xff,%eax
  800cc0:	75 30                	jne    800cf2 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800cc2:	8b 15 28 51 80 00    	mov    0x805128,%edx
  800cc8:	a0 40 50 80 00       	mov    0x805040,%al
  800ccd:	0f b6 c0             	movzbl %al,%eax
  800cd0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cd3:	8b 09                	mov    (%ecx),%ecx
  800cd5:	89 cb                	mov    %ecx,%ebx
  800cd7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cda:	83 c1 08             	add    $0x8,%ecx
  800cdd:	52                   	push   %edx
  800cde:	50                   	push   %eax
  800cdf:	53                   	push   %ebx
  800ce0:	51                   	push   %ecx
  800ce1:	e8 31 19 00 00       	call   802617 <sys_cputs>
  800ce6:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ce9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cec:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800cf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf5:	8b 40 04             	mov    0x4(%eax),%eax
  800cf8:	8d 50 01             	lea    0x1(%eax),%edx
  800cfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfe:	89 50 04             	mov    %edx,0x4(%eax)
}
  800d01:	90                   	nop
  800d02:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d05:	c9                   	leave  
  800d06:	c3                   	ret    

00800d07 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800d07:	55                   	push   %ebp
  800d08:	89 e5                	mov    %esp,%ebp
  800d0a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800d10:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800d17:	00 00 00 
	b.cnt = 0;
  800d1a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d21:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d24:	ff 75 0c             	pushl  0xc(%ebp)
  800d27:	ff 75 08             	pushl  0x8(%ebp)
  800d2a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d30:	50                   	push   %eax
  800d31:	68 96 0c 80 00       	push   $0x800c96
  800d36:	e8 5a 02 00 00       	call   800f95 <vprintfmt>
  800d3b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d3e:	8b 15 28 51 80 00    	mov    0x805128,%edx
  800d44:	a0 40 50 80 00       	mov    0x805040,%al
  800d49:	0f b6 c0             	movzbl %al,%eax
  800d4c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d52:	52                   	push   %edx
  800d53:	50                   	push   %eax
  800d54:	51                   	push   %ecx
  800d55:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d5b:	83 c0 08             	add    $0x8,%eax
  800d5e:	50                   	push   %eax
  800d5f:	e8 b3 18 00 00       	call   802617 <sys_cputs>
  800d64:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d67:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800d6e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d74:	c9                   	leave  
  800d75:	c3                   	ret    

00800d76 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d76:	55                   	push   %ebp
  800d77:	89 e5                	mov    %esp,%ebp
  800d79:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d7c:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800d83:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d86:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d89:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8c:	83 ec 08             	sub    $0x8,%esp
  800d8f:	ff 75 f4             	pushl  -0xc(%ebp)
  800d92:	50                   	push   %eax
  800d93:	e8 6f ff ff ff       	call   800d07 <vcprintf>
  800d98:	83 c4 10             	add    $0x10,%esp
  800d9b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800da1:	c9                   	leave  
  800da2:	c3                   	ret    

00800da3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800da3:	55                   	push   %ebp
  800da4:	89 e5                	mov    %esp,%ebp
  800da6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800da9:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800db0:	8b 45 08             	mov    0x8(%ebp),%eax
  800db3:	c1 e0 08             	shl    $0x8,%eax
  800db6:	a3 28 51 80 00       	mov    %eax,0x805128
	va_start(ap, fmt);
  800dbb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dbe:	83 c0 04             	add    $0x4,%eax
  800dc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800dc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc7:	83 ec 08             	sub    $0x8,%esp
  800dca:	ff 75 f4             	pushl  -0xc(%ebp)
  800dcd:	50                   	push   %eax
  800dce:	e8 34 ff ff ff       	call   800d07 <vcprintf>
  800dd3:	83 c4 10             	add    $0x10,%esp
  800dd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800dd9:	c7 05 28 51 80 00 00 	movl   $0x700,0x805128
  800de0:	07 00 00 

	return cnt;
  800de3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800de6:	c9                   	leave  
  800de7:	c3                   	ret    

00800de8 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800de8:	55                   	push   %ebp
  800de9:	89 e5                	mov    %esp,%ebp
  800deb:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800dee:	e8 68 18 00 00       	call   80265b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800df3:	8d 45 0c             	lea    0xc(%ebp),%eax
  800df6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800df9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfc:	83 ec 08             	sub    $0x8,%esp
  800dff:	ff 75 f4             	pushl  -0xc(%ebp)
  800e02:	50                   	push   %eax
  800e03:	e8 ff fe ff ff       	call   800d07 <vcprintf>
  800e08:	83 c4 10             	add    $0x10,%esp
  800e0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800e0e:	e8 62 18 00 00       	call   802675 <sys_unlock_cons>
	return cnt;
  800e13:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e16:	c9                   	leave  
  800e17:	c3                   	ret    

00800e18 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800e18:	55                   	push   %ebp
  800e19:	89 e5                	mov    %esp,%ebp
  800e1b:	53                   	push   %ebx
  800e1c:	83 ec 14             	sub    $0x14,%esp
  800e1f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e22:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e25:	8b 45 14             	mov    0x14(%ebp),%eax
  800e28:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e2b:	8b 45 18             	mov    0x18(%ebp),%eax
  800e2e:	ba 00 00 00 00       	mov    $0x0,%edx
  800e33:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e36:	77 55                	ja     800e8d <printnum+0x75>
  800e38:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e3b:	72 05                	jb     800e42 <printnum+0x2a>
  800e3d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e40:	77 4b                	ja     800e8d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e42:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e45:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e48:	8b 45 18             	mov    0x18(%ebp),%eax
  800e4b:	ba 00 00 00 00       	mov    $0x0,%edx
  800e50:	52                   	push   %edx
  800e51:	50                   	push   %eax
  800e52:	ff 75 f4             	pushl  -0xc(%ebp)
  800e55:	ff 75 f0             	pushl  -0x10(%ebp)
  800e58:	e8 1b 26 00 00       	call   803478 <__udivdi3>
  800e5d:	83 c4 10             	add    $0x10,%esp
  800e60:	83 ec 04             	sub    $0x4,%esp
  800e63:	ff 75 20             	pushl  0x20(%ebp)
  800e66:	53                   	push   %ebx
  800e67:	ff 75 18             	pushl  0x18(%ebp)
  800e6a:	52                   	push   %edx
  800e6b:	50                   	push   %eax
  800e6c:	ff 75 0c             	pushl  0xc(%ebp)
  800e6f:	ff 75 08             	pushl  0x8(%ebp)
  800e72:	e8 a1 ff ff ff       	call   800e18 <printnum>
  800e77:	83 c4 20             	add    $0x20,%esp
  800e7a:	eb 1a                	jmp    800e96 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e7c:	83 ec 08             	sub    $0x8,%esp
  800e7f:	ff 75 0c             	pushl  0xc(%ebp)
  800e82:	ff 75 20             	pushl  0x20(%ebp)
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	ff d0                	call   *%eax
  800e8a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e8d:	ff 4d 1c             	decl   0x1c(%ebp)
  800e90:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e94:	7f e6                	jg     800e7c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e96:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e99:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ea1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ea4:	53                   	push   %ebx
  800ea5:	51                   	push   %ecx
  800ea6:	52                   	push   %edx
  800ea7:	50                   	push   %eax
  800ea8:	e8 db 26 00 00       	call   803588 <__umoddi3>
  800ead:	83 c4 10             	add    $0x10,%esp
  800eb0:	05 d4 3c 80 00       	add    $0x803cd4,%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	0f be c0             	movsbl %al,%eax
  800eba:	83 ec 08             	sub    $0x8,%esp
  800ebd:	ff 75 0c             	pushl  0xc(%ebp)
  800ec0:	50                   	push   %eax
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	ff d0                	call   *%eax
  800ec6:	83 c4 10             	add    $0x10,%esp
}
  800ec9:	90                   	nop
  800eca:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ecd:	c9                   	leave  
  800ece:	c3                   	ret    

00800ecf <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ecf:	55                   	push   %ebp
  800ed0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ed2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ed6:	7e 1c                	jle    800ef4 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ed8:	8b 45 08             	mov    0x8(%ebp),%eax
  800edb:	8b 00                	mov    (%eax),%eax
  800edd:	8d 50 08             	lea    0x8(%eax),%edx
  800ee0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee3:	89 10                	mov    %edx,(%eax)
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	8b 00                	mov    (%eax),%eax
  800eea:	83 e8 08             	sub    $0x8,%eax
  800eed:	8b 50 04             	mov    0x4(%eax),%edx
  800ef0:	8b 00                	mov    (%eax),%eax
  800ef2:	eb 40                	jmp    800f34 <getuint+0x65>
	else if (lflag)
  800ef4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ef8:	74 1e                	je     800f18 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800efa:	8b 45 08             	mov    0x8(%ebp),%eax
  800efd:	8b 00                	mov    (%eax),%eax
  800eff:	8d 50 04             	lea    0x4(%eax),%edx
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
  800f05:	89 10                	mov    %edx,(%eax)
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	8b 00                	mov    (%eax),%eax
  800f0c:	83 e8 04             	sub    $0x4,%eax
  800f0f:	8b 00                	mov    (%eax),%eax
  800f11:	ba 00 00 00 00       	mov    $0x0,%edx
  800f16:	eb 1c                	jmp    800f34 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800f18:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1b:	8b 00                	mov    (%eax),%eax
  800f1d:	8d 50 04             	lea    0x4(%eax),%edx
  800f20:	8b 45 08             	mov    0x8(%ebp),%eax
  800f23:	89 10                	mov    %edx,(%eax)
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	8b 00                	mov    (%eax),%eax
  800f2a:	83 e8 04             	sub    $0x4,%eax
  800f2d:	8b 00                	mov    (%eax),%eax
  800f2f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f34:	5d                   	pop    %ebp
  800f35:	c3                   	ret    

00800f36 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f36:	55                   	push   %ebp
  800f37:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f39:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f3d:	7e 1c                	jle    800f5b <getint+0x25>
		return va_arg(*ap, long long);
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	8b 00                	mov    (%eax),%eax
  800f44:	8d 50 08             	lea    0x8(%eax),%edx
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	89 10                	mov    %edx,(%eax)
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4f:	8b 00                	mov    (%eax),%eax
  800f51:	83 e8 08             	sub    $0x8,%eax
  800f54:	8b 50 04             	mov    0x4(%eax),%edx
  800f57:	8b 00                	mov    (%eax),%eax
  800f59:	eb 38                	jmp    800f93 <getint+0x5d>
	else if (lflag)
  800f5b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f5f:	74 1a                	je     800f7b <getint+0x45>
		return va_arg(*ap, long);
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	8b 00                	mov    (%eax),%eax
  800f66:	8d 50 04             	lea    0x4(%eax),%edx
  800f69:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6c:	89 10                	mov    %edx,(%eax)
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	8b 00                	mov    (%eax),%eax
  800f73:	83 e8 04             	sub    $0x4,%eax
  800f76:	8b 00                	mov    (%eax),%eax
  800f78:	99                   	cltd   
  800f79:	eb 18                	jmp    800f93 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7e:	8b 00                	mov    (%eax),%eax
  800f80:	8d 50 04             	lea    0x4(%eax),%edx
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	89 10                	mov    %edx,(%eax)
  800f88:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8b:	8b 00                	mov    (%eax),%eax
  800f8d:	83 e8 04             	sub    $0x4,%eax
  800f90:	8b 00                	mov    (%eax),%eax
  800f92:	99                   	cltd   
}
  800f93:	5d                   	pop    %ebp
  800f94:	c3                   	ret    

00800f95 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f95:	55                   	push   %ebp
  800f96:	89 e5                	mov    %esp,%ebp
  800f98:	56                   	push   %esi
  800f99:	53                   	push   %ebx
  800f9a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f9d:	eb 17                	jmp    800fb6 <vprintfmt+0x21>
			if (ch == '\0')
  800f9f:	85 db                	test   %ebx,%ebx
  800fa1:	0f 84 c1 03 00 00    	je     801368 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800fa7:	83 ec 08             	sub    $0x8,%esp
  800faa:	ff 75 0c             	pushl  0xc(%ebp)
  800fad:	53                   	push   %ebx
  800fae:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb1:	ff d0                	call   *%eax
  800fb3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fb6:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb9:	8d 50 01             	lea    0x1(%eax),%edx
  800fbc:	89 55 10             	mov    %edx,0x10(%ebp)
  800fbf:	8a 00                	mov    (%eax),%al
  800fc1:	0f b6 d8             	movzbl %al,%ebx
  800fc4:	83 fb 25             	cmp    $0x25,%ebx
  800fc7:	75 d6                	jne    800f9f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800fc9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800fcd:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800fd4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800fdb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800fe2:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fe9:	8b 45 10             	mov    0x10(%ebp),%eax
  800fec:	8d 50 01             	lea    0x1(%eax),%edx
  800fef:	89 55 10             	mov    %edx,0x10(%ebp)
  800ff2:	8a 00                	mov    (%eax),%al
  800ff4:	0f b6 d8             	movzbl %al,%ebx
  800ff7:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ffa:	83 f8 5b             	cmp    $0x5b,%eax
  800ffd:	0f 87 3d 03 00 00    	ja     801340 <vprintfmt+0x3ab>
  801003:	8b 04 85 f8 3c 80 00 	mov    0x803cf8(,%eax,4),%eax
  80100a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80100c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801010:	eb d7                	jmp    800fe9 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801012:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  801016:	eb d1                	jmp    800fe9 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801018:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80101f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801022:	89 d0                	mov    %edx,%eax
  801024:	c1 e0 02             	shl    $0x2,%eax
  801027:	01 d0                	add    %edx,%eax
  801029:	01 c0                	add    %eax,%eax
  80102b:	01 d8                	add    %ebx,%eax
  80102d:	83 e8 30             	sub    $0x30,%eax
  801030:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801033:	8b 45 10             	mov    0x10(%ebp),%eax
  801036:	8a 00                	mov    (%eax),%al
  801038:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80103b:	83 fb 2f             	cmp    $0x2f,%ebx
  80103e:	7e 3e                	jle    80107e <vprintfmt+0xe9>
  801040:	83 fb 39             	cmp    $0x39,%ebx
  801043:	7f 39                	jg     80107e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801045:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  801048:	eb d5                	jmp    80101f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80104a:	8b 45 14             	mov    0x14(%ebp),%eax
  80104d:	83 c0 04             	add    $0x4,%eax
  801050:	89 45 14             	mov    %eax,0x14(%ebp)
  801053:	8b 45 14             	mov    0x14(%ebp),%eax
  801056:	83 e8 04             	sub    $0x4,%eax
  801059:	8b 00                	mov    (%eax),%eax
  80105b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80105e:	eb 1f                	jmp    80107f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801060:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801064:	79 83                	jns    800fe9 <vprintfmt+0x54>
				width = 0;
  801066:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80106d:	e9 77 ff ff ff       	jmp    800fe9 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801072:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801079:	e9 6b ff ff ff       	jmp    800fe9 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80107e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80107f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801083:	0f 89 60 ff ff ff    	jns    800fe9 <vprintfmt+0x54>
				width = precision, precision = -1;
  801089:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80108c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80108f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801096:	e9 4e ff ff ff       	jmp    800fe9 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80109b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80109e:	e9 46 ff ff ff       	jmp    800fe9 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8010a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8010a6:	83 c0 04             	add    $0x4,%eax
  8010a9:	89 45 14             	mov    %eax,0x14(%ebp)
  8010ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8010af:	83 e8 04             	sub    $0x4,%eax
  8010b2:	8b 00                	mov    (%eax),%eax
  8010b4:	83 ec 08             	sub    $0x8,%esp
  8010b7:	ff 75 0c             	pushl  0xc(%ebp)
  8010ba:	50                   	push   %eax
  8010bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010be:	ff d0                	call   *%eax
  8010c0:	83 c4 10             	add    $0x10,%esp
			break;
  8010c3:	e9 9b 02 00 00       	jmp    801363 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8010cb:	83 c0 04             	add    $0x4,%eax
  8010ce:	89 45 14             	mov    %eax,0x14(%ebp)
  8010d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8010d4:	83 e8 04             	sub    $0x4,%eax
  8010d7:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8010d9:	85 db                	test   %ebx,%ebx
  8010db:	79 02                	jns    8010df <vprintfmt+0x14a>
				err = -err;
  8010dd:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8010df:	83 fb 64             	cmp    $0x64,%ebx
  8010e2:	7f 0b                	jg     8010ef <vprintfmt+0x15a>
  8010e4:	8b 34 9d 40 3b 80 00 	mov    0x803b40(,%ebx,4),%esi
  8010eb:	85 f6                	test   %esi,%esi
  8010ed:	75 19                	jne    801108 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010ef:	53                   	push   %ebx
  8010f0:	68 e5 3c 80 00       	push   $0x803ce5
  8010f5:	ff 75 0c             	pushl  0xc(%ebp)
  8010f8:	ff 75 08             	pushl  0x8(%ebp)
  8010fb:	e8 70 02 00 00       	call   801370 <printfmt>
  801100:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801103:	e9 5b 02 00 00       	jmp    801363 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801108:	56                   	push   %esi
  801109:	68 ee 3c 80 00       	push   $0x803cee
  80110e:	ff 75 0c             	pushl  0xc(%ebp)
  801111:	ff 75 08             	pushl  0x8(%ebp)
  801114:	e8 57 02 00 00       	call   801370 <printfmt>
  801119:	83 c4 10             	add    $0x10,%esp
			break;
  80111c:	e9 42 02 00 00       	jmp    801363 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801121:	8b 45 14             	mov    0x14(%ebp),%eax
  801124:	83 c0 04             	add    $0x4,%eax
  801127:	89 45 14             	mov    %eax,0x14(%ebp)
  80112a:	8b 45 14             	mov    0x14(%ebp),%eax
  80112d:	83 e8 04             	sub    $0x4,%eax
  801130:	8b 30                	mov    (%eax),%esi
  801132:	85 f6                	test   %esi,%esi
  801134:	75 05                	jne    80113b <vprintfmt+0x1a6>
				p = "(null)";
  801136:	be f1 3c 80 00       	mov    $0x803cf1,%esi
			if (width > 0 && padc != '-')
  80113b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80113f:	7e 6d                	jle    8011ae <vprintfmt+0x219>
  801141:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801145:	74 67                	je     8011ae <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801147:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80114a:	83 ec 08             	sub    $0x8,%esp
  80114d:	50                   	push   %eax
  80114e:	56                   	push   %esi
  80114f:	e8 26 05 00 00       	call   80167a <strnlen>
  801154:	83 c4 10             	add    $0x10,%esp
  801157:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80115a:	eb 16                	jmp    801172 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80115c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801160:	83 ec 08             	sub    $0x8,%esp
  801163:	ff 75 0c             	pushl  0xc(%ebp)
  801166:	50                   	push   %eax
  801167:	8b 45 08             	mov    0x8(%ebp),%eax
  80116a:	ff d0                	call   *%eax
  80116c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80116f:	ff 4d e4             	decl   -0x1c(%ebp)
  801172:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801176:	7f e4                	jg     80115c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801178:	eb 34                	jmp    8011ae <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80117a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80117e:	74 1c                	je     80119c <vprintfmt+0x207>
  801180:	83 fb 1f             	cmp    $0x1f,%ebx
  801183:	7e 05                	jle    80118a <vprintfmt+0x1f5>
  801185:	83 fb 7e             	cmp    $0x7e,%ebx
  801188:	7e 12                	jle    80119c <vprintfmt+0x207>
					putch('?', putdat);
  80118a:	83 ec 08             	sub    $0x8,%esp
  80118d:	ff 75 0c             	pushl  0xc(%ebp)
  801190:	6a 3f                	push   $0x3f
  801192:	8b 45 08             	mov    0x8(%ebp),%eax
  801195:	ff d0                	call   *%eax
  801197:	83 c4 10             	add    $0x10,%esp
  80119a:	eb 0f                	jmp    8011ab <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80119c:	83 ec 08             	sub    $0x8,%esp
  80119f:	ff 75 0c             	pushl  0xc(%ebp)
  8011a2:	53                   	push   %ebx
  8011a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a6:	ff d0                	call   *%eax
  8011a8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8011ab:	ff 4d e4             	decl   -0x1c(%ebp)
  8011ae:	89 f0                	mov    %esi,%eax
  8011b0:	8d 70 01             	lea    0x1(%eax),%esi
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	0f be d8             	movsbl %al,%ebx
  8011b8:	85 db                	test   %ebx,%ebx
  8011ba:	74 24                	je     8011e0 <vprintfmt+0x24b>
  8011bc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011c0:	78 b8                	js     80117a <vprintfmt+0x1e5>
  8011c2:	ff 4d e0             	decl   -0x20(%ebp)
  8011c5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011c9:	79 af                	jns    80117a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011cb:	eb 13                	jmp    8011e0 <vprintfmt+0x24b>
				putch(' ', putdat);
  8011cd:	83 ec 08             	sub    $0x8,%esp
  8011d0:	ff 75 0c             	pushl  0xc(%ebp)
  8011d3:	6a 20                	push   $0x20
  8011d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d8:	ff d0                	call   *%eax
  8011da:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011dd:	ff 4d e4             	decl   -0x1c(%ebp)
  8011e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011e4:	7f e7                	jg     8011cd <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8011e6:	e9 78 01 00 00       	jmp    801363 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011eb:	83 ec 08             	sub    $0x8,%esp
  8011ee:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f1:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f4:	50                   	push   %eax
  8011f5:	e8 3c fd ff ff       	call   800f36 <getint>
  8011fa:	83 c4 10             	add    $0x10,%esp
  8011fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801200:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801203:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801206:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801209:	85 d2                	test   %edx,%edx
  80120b:	79 23                	jns    801230 <vprintfmt+0x29b>
				putch('-', putdat);
  80120d:	83 ec 08             	sub    $0x8,%esp
  801210:	ff 75 0c             	pushl  0xc(%ebp)
  801213:	6a 2d                	push   $0x2d
  801215:	8b 45 08             	mov    0x8(%ebp),%eax
  801218:	ff d0                	call   *%eax
  80121a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80121d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801220:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801223:	f7 d8                	neg    %eax
  801225:	83 d2 00             	adc    $0x0,%edx
  801228:	f7 da                	neg    %edx
  80122a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80122d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801230:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801237:	e9 bc 00 00 00       	jmp    8012f8 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80123c:	83 ec 08             	sub    $0x8,%esp
  80123f:	ff 75 e8             	pushl  -0x18(%ebp)
  801242:	8d 45 14             	lea    0x14(%ebp),%eax
  801245:	50                   	push   %eax
  801246:	e8 84 fc ff ff       	call   800ecf <getuint>
  80124b:	83 c4 10             	add    $0x10,%esp
  80124e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801251:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801254:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80125b:	e9 98 00 00 00       	jmp    8012f8 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801260:	83 ec 08             	sub    $0x8,%esp
  801263:	ff 75 0c             	pushl  0xc(%ebp)
  801266:	6a 58                	push   $0x58
  801268:	8b 45 08             	mov    0x8(%ebp),%eax
  80126b:	ff d0                	call   *%eax
  80126d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801270:	83 ec 08             	sub    $0x8,%esp
  801273:	ff 75 0c             	pushl  0xc(%ebp)
  801276:	6a 58                	push   $0x58
  801278:	8b 45 08             	mov    0x8(%ebp),%eax
  80127b:	ff d0                	call   *%eax
  80127d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801280:	83 ec 08             	sub    $0x8,%esp
  801283:	ff 75 0c             	pushl  0xc(%ebp)
  801286:	6a 58                	push   $0x58
  801288:	8b 45 08             	mov    0x8(%ebp),%eax
  80128b:	ff d0                	call   *%eax
  80128d:	83 c4 10             	add    $0x10,%esp
			break;
  801290:	e9 ce 00 00 00       	jmp    801363 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801295:	83 ec 08             	sub    $0x8,%esp
  801298:	ff 75 0c             	pushl  0xc(%ebp)
  80129b:	6a 30                	push   $0x30
  80129d:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a0:	ff d0                	call   *%eax
  8012a2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8012a5:	83 ec 08             	sub    $0x8,%esp
  8012a8:	ff 75 0c             	pushl  0xc(%ebp)
  8012ab:	6a 78                	push   $0x78
  8012ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b0:	ff d0                	call   *%eax
  8012b2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8012b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8012b8:	83 c0 04             	add    $0x4,%eax
  8012bb:	89 45 14             	mov    %eax,0x14(%ebp)
  8012be:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c1:	83 e8 04             	sub    $0x4,%eax
  8012c4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012c9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8012d0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8012d7:	eb 1f                	jmp    8012f8 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8012d9:	83 ec 08             	sub    $0x8,%esp
  8012dc:	ff 75 e8             	pushl  -0x18(%ebp)
  8012df:	8d 45 14             	lea    0x14(%ebp),%eax
  8012e2:	50                   	push   %eax
  8012e3:	e8 e7 fb ff ff       	call   800ecf <getuint>
  8012e8:	83 c4 10             	add    $0x10,%esp
  8012eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ee:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012f1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012f8:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8012fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8012ff:	83 ec 04             	sub    $0x4,%esp
  801302:	52                   	push   %edx
  801303:	ff 75 e4             	pushl  -0x1c(%ebp)
  801306:	50                   	push   %eax
  801307:	ff 75 f4             	pushl  -0xc(%ebp)
  80130a:	ff 75 f0             	pushl  -0x10(%ebp)
  80130d:	ff 75 0c             	pushl  0xc(%ebp)
  801310:	ff 75 08             	pushl  0x8(%ebp)
  801313:	e8 00 fb ff ff       	call   800e18 <printnum>
  801318:	83 c4 20             	add    $0x20,%esp
			break;
  80131b:	eb 46                	jmp    801363 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80131d:	83 ec 08             	sub    $0x8,%esp
  801320:	ff 75 0c             	pushl  0xc(%ebp)
  801323:	53                   	push   %ebx
  801324:	8b 45 08             	mov    0x8(%ebp),%eax
  801327:	ff d0                	call   *%eax
  801329:	83 c4 10             	add    $0x10,%esp
			break;
  80132c:	eb 35                	jmp    801363 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80132e:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  801335:	eb 2c                	jmp    801363 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801337:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  80133e:	eb 23                	jmp    801363 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801340:	83 ec 08             	sub    $0x8,%esp
  801343:	ff 75 0c             	pushl  0xc(%ebp)
  801346:	6a 25                	push   $0x25
  801348:	8b 45 08             	mov    0x8(%ebp),%eax
  80134b:	ff d0                	call   *%eax
  80134d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801350:	ff 4d 10             	decl   0x10(%ebp)
  801353:	eb 03                	jmp    801358 <vprintfmt+0x3c3>
  801355:	ff 4d 10             	decl   0x10(%ebp)
  801358:	8b 45 10             	mov    0x10(%ebp),%eax
  80135b:	48                   	dec    %eax
  80135c:	8a 00                	mov    (%eax),%al
  80135e:	3c 25                	cmp    $0x25,%al
  801360:	75 f3                	jne    801355 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801362:	90                   	nop
		}
	}
  801363:	e9 35 fc ff ff       	jmp    800f9d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801368:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801369:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80136c:	5b                   	pop    %ebx
  80136d:	5e                   	pop    %esi
  80136e:	5d                   	pop    %ebp
  80136f:	c3                   	ret    

00801370 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801370:	55                   	push   %ebp
  801371:	89 e5                	mov    %esp,%ebp
  801373:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801376:	8d 45 10             	lea    0x10(%ebp),%eax
  801379:	83 c0 04             	add    $0x4,%eax
  80137c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80137f:	8b 45 10             	mov    0x10(%ebp),%eax
  801382:	ff 75 f4             	pushl  -0xc(%ebp)
  801385:	50                   	push   %eax
  801386:	ff 75 0c             	pushl  0xc(%ebp)
  801389:	ff 75 08             	pushl  0x8(%ebp)
  80138c:	e8 04 fc ff ff       	call   800f95 <vprintfmt>
  801391:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801394:	90                   	nop
  801395:	c9                   	leave  
  801396:	c3                   	ret    

00801397 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801397:	55                   	push   %ebp
  801398:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80139a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139d:	8b 40 08             	mov    0x8(%eax),%eax
  8013a0:	8d 50 01             	lea    0x1(%eax),%edx
  8013a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8013a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ac:	8b 10                	mov    (%eax),%edx
  8013ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b1:	8b 40 04             	mov    0x4(%eax),%eax
  8013b4:	39 c2                	cmp    %eax,%edx
  8013b6:	73 12                	jae    8013ca <sprintputch+0x33>
		*b->buf++ = ch;
  8013b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bb:	8b 00                	mov    (%eax),%eax
  8013bd:	8d 48 01             	lea    0x1(%eax),%ecx
  8013c0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c3:	89 0a                	mov    %ecx,(%edx)
  8013c5:	8b 55 08             	mov    0x8(%ebp),%edx
  8013c8:	88 10                	mov    %dl,(%eax)
}
  8013ca:	90                   	nop
  8013cb:	5d                   	pop    %ebp
  8013cc:	c3                   	ret    

008013cd <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013cd:	55                   	push   %ebp
  8013ce:	89 e5                	mov    %esp,%ebp
  8013d0:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8013d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8013d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013dc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013df:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e2:	01 d0                	add    %edx,%eax
  8013e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013e7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013ee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013f2:	74 06                	je     8013fa <vsnprintf+0x2d>
  8013f4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013f8:	7f 07                	jg     801401 <vsnprintf+0x34>
		return -E_INVAL;
  8013fa:	b8 03 00 00 00       	mov    $0x3,%eax
  8013ff:	eb 20                	jmp    801421 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801401:	ff 75 14             	pushl  0x14(%ebp)
  801404:	ff 75 10             	pushl  0x10(%ebp)
  801407:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80140a:	50                   	push   %eax
  80140b:	68 97 13 80 00       	push   $0x801397
  801410:	e8 80 fb ff ff       	call   800f95 <vprintfmt>
  801415:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801418:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80141b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80141e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801421:	c9                   	leave  
  801422:	c3                   	ret    

00801423 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801423:	55                   	push   %ebp
  801424:	89 e5                	mov    %esp,%ebp
  801426:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801429:	8d 45 10             	lea    0x10(%ebp),%eax
  80142c:	83 c0 04             	add    $0x4,%eax
  80142f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801432:	8b 45 10             	mov    0x10(%ebp),%eax
  801435:	ff 75 f4             	pushl  -0xc(%ebp)
  801438:	50                   	push   %eax
  801439:	ff 75 0c             	pushl  0xc(%ebp)
  80143c:	ff 75 08             	pushl  0x8(%ebp)
  80143f:	e8 89 ff ff ff       	call   8013cd <vsnprintf>
  801444:	83 c4 10             	add    $0x10,%esp
  801447:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80144a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80144d:	c9                   	leave  
  80144e:	c3                   	ret    

0080144f <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  80144f:	55                   	push   %ebp
  801450:	89 e5                	mov    %esp,%ebp
  801452:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801455:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801459:	74 13                	je     80146e <readline+0x1f>
		cprintf("%s", prompt);
  80145b:	83 ec 08             	sub    $0x8,%esp
  80145e:	ff 75 08             	pushl  0x8(%ebp)
  801461:	68 68 3e 80 00       	push   $0x803e68
  801466:	e8 0b f9 ff ff       	call   800d76 <cprintf>
  80146b:	83 c4 10             	add    $0x10,%esp

	i = 0;
  80146e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801475:	83 ec 0c             	sub    $0xc,%esp
  801478:	6a 00                	push   $0x0
  80147a:	e8 91 f5 ff ff       	call   800a10 <iscons>
  80147f:	83 c4 10             	add    $0x10,%esp
  801482:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801485:	e8 6d f5 ff ff       	call   8009f7 <getchar>
  80148a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  80148d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801491:	79 22                	jns    8014b5 <readline+0x66>
			if (c != -E_EOF)
  801493:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801497:	0f 84 ad 00 00 00    	je     80154a <readline+0xfb>
				cprintf("read error: %e\n", c);
  80149d:	83 ec 08             	sub    $0x8,%esp
  8014a0:	ff 75 ec             	pushl  -0x14(%ebp)
  8014a3:	68 6b 3e 80 00       	push   $0x803e6b
  8014a8:	e8 c9 f8 ff ff       	call   800d76 <cprintf>
  8014ad:	83 c4 10             	add    $0x10,%esp
			break;
  8014b0:	e9 95 00 00 00       	jmp    80154a <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  8014b5:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8014b9:	7e 34                	jle    8014ef <readline+0xa0>
  8014bb:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8014c2:	7f 2b                	jg     8014ef <readline+0xa0>
			if (echoing)
  8014c4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014c8:	74 0e                	je     8014d8 <readline+0x89>
				cputchar(c);
  8014ca:	83 ec 0c             	sub    $0xc,%esp
  8014cd:	ff 75 ec             	pushl  -0x14(%ebp)
  8014d0:	e8 03 f5 ff ff       	call   8009d8 <cputchar>
  8014d5:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8014d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014db:	8d 50 01             	lea    0x1(%eax),%edx
  8014de:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8014e1:	89 c2                	mov    %eax,%edx
  8014e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e6:	01 d0                	add    %edx,%eax
  8014e8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014eb:	88 10                	mov    %dl,(%eax)
  8014ed:	eb 56                	jmp    801545 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8014ef:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8014f3:	75 1f                	jne    801514 <readline+0xc5>
  8014f5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8014f9:	7e 19                	jle    801514 <readline+0xc5>
			if (echoing)
  8014fb:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014ff:	74 0e                	je     80150f <readline+0xc0>
				cputchar(c);
  801501:	83 ec 0c             	sub    $0xc,%esp
  801504:	ff 75 ec             	pushl  -0x14(%ebp)
  801507:	e8 cc f4 ff ff       	call   8009d8 <cputchar>
  80150c:	83 c4 10             	add    $0x10,%esp

			i--;
  80150f:	ff 4d f4             	decl   -0xc(%ebp)
  801512:	eb 31                	jmp    801545 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  801514:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801518:	74 0a                	je     801524 <readline+0xd5>
  80151a:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  80151e:	0f 85 61 ff ff ff    	jne    801485 <readline+0x36>
			if (echoing)
  801524:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801528:	74 0e                	je     801538 <readline+0xe9>
				cputchar(c);
  80152a:	83 ec 0c             	sub    $0xc,%esp
  80152d:	ff 75 ec             	pushl  -0x14(%ebp)
  801530:	e8 a3 f4 ff ff       	call   8009d8 <cputchar>
  801535:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801538:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80153b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153e:	01 d0                	add    %edx,%eax
  801540:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801543:	eb 06                	jmp    80154b <readline+0xfc>
		}
	}
  801545:	e9 3b ff ff ff       	jmp    801485 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  80154a:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  80154b:	90                   	nop
  80154c:	c9                   	leave  
  80154d:	c3                   	ret    

0080154e <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  80154e:	55                   	push   %ebp
  80154f:	89 e5                	mov    %esp,%ebp
  801551:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801554:	e8 02 11 00 00       	call   80265b <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801559:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80155d:	74 13                	je     801572 <atomic_readline+0x24>
			cprintf("%s", prompt);
  80155f:	83 ec 08             	sub    $0x8,%esp
  801562:	ff 75 08             	pushl  0x8(%ebp)
  801565:	68 68 3e 80 00       	push   $0x803e68
  80156a:	e8 07 f8 ff ff       	call   800d76 <cprintf>
  80156f:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801572:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801579:	83 ec 0c             	sub    $0xc,%esp
  80157c:	6a 00                	push   $0x0
  80157e:	e8 8d f4 ff ff       	call   800a10 <iscons>
  801583:	83 c4 10             	add    $0x10,%esp
  801586:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801589:	e8 69 f4 ff ff       	call   8009f7 <getchar>
  80158e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801591:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801595:	79 22                	jns    8015b9 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801597:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80159b:	0f 84 ad 00 00 00    	je     80164e <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  8015a1:	83 ec 08             	sub    $0x8,%esp
  8015a4:	ff 75 ec             	pushl  -0x14(%ebp)
  8015a7:	68 6b 3e 80 00       	push   $0x803e6b
  8015ac:	e8 c5 f7 ff ff       	call   800d76 <cprintf>
  8015b1:	83 c4 10             	add    $0x10,%esp
				break;
  8015b4:	e9 95 00 00 00       	jmp    80164e <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  8015b9:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8015bd:	7e 34                	jle    8015f3 <atomic_readline+0xa5>
  8015bf:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8015c6:	7f 2b                	jg     8015f3 <atomic_readline+0xa5>
				if (echoing)
  8015c8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015cc:	74 0e                	je     8015dc <atomic_readline+0x8e>
					cputchar(c);
  8015ce:	83 ec 0c             	sub    $0xc,%esp
  8015d1:	ff 75 ec             	pushl  -0x14(%ebp)
  8015d4:	e8 ff f3 ff ff       	call   8009d8 <cputchar>
  8015d9:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8015dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015df:	8d 50 01             	lea    0x1(%eax),%edx
  8015e2:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8015e5:	89 c2                	mov    %eax,%edx
  8015e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ea:	01 d0                	add    %edx,%eax
  8015ec:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8015ef:	88 10                	mov    %dl,(%eax)
  8015f1:	eb 56                	jmp    801649 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8015f3:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8015f7:	75 1f                	jne    801618 <atomic_readline+0xca>
  8015f9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015fd:	7e 19                	jle    801618 <atomic_readline+0xca>
				if (echoing)
  8015ff:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801603:	74 0e                	je     801613 <atomic_readline+0xc5>
					cputchar(c);
  801605:	83 ec 0c             	sub    $0xc,%esp
  801608:	ff 75 ec             	pushl  -0x14(%ebp)
  80160b:	e8 c8 f3 ff ff       	call   8009d8 <cputchar>
  801610:	83 c4 10             	add    $0x10,%esp
				i--;
  801613:	ff 4d f4             	decl   -0xc(%ebp)
  801616:	eb 31                	jmp    801649 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  801618:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  80161c:	74 0a                	je     801628 <atomic_readline+0xda>
  80161e:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801622:	0f 85 61 ff ff ff    	jne    801589 <atomic_readline+0x3b>
				if (echoing)
  801628:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80162c:	74 0e                	je     80163c <atomic_readline+0xee>
					cputchar(c);
  80162e:	83 ec 0c             	sub    $0xc,%esp
  801631:	ff 75 ec             	pushl  -0x14(%ebp)
  801634:	e8 9f f3 ff ff       	call   8009d8 <cputchar>
  801639:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  80163c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80163f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801642:	01 d0                	add    %edx,%eax
  801644:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801647:	eb 06                	jmp    80164f <atomic_readline+0x101>
			}
		}
  801649:	e9 3b ff ff ff       	jmp    801589 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  80164e:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  80164f:	e8 21 10 00 00       	call   802675 <sys_unlock_cons>
}
  801654:	90                   	nop
  801655:	c9                   	leave  
  801656:	c3                   	ret    

00801657 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801657:	55                   	push   %ebp
  801658:	89 e5                	mov    %esp,%ebp
  80165a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80165d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801664:	eb 06                	jmp    80166c <strlen+0x15>
		n++;
  801666:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801669:	ff 45 08             	incl   0x8(%ebp)
  80166c:	8b 45 08             	mov    0x8(%ebp),%eax
  80166f:	8a 00                	mov    (%eax),%al
  801671:	84 c0                	test   %al,%al
  801673:	75 f1                	jne    801666 <strlen+0xf>
		n++;
	return n;
  801675:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801678:	c9                   	leave  
  801679:	c3                   	ret    

0080167a <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80167a:	55                   	push   %ebp
  80167b:	89 e5                	mov    %esp,%ebp
  80167d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801680:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801687:	eb 09                	jmp    801692 <strnlen+0x18>
		n++;
  801689:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80168c:	ff 45 08             	incl   0x8(%ebp)
  80168f:	ff 4d 0c             	decl   0xc(%ebp)
  801692:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801696:	74 09                	je     8016a1 <strnlen+0x27>
  801698:	8b 45 08             	mov    0x8(%ebp),%eax
  80169b:	8a 00                	mov    (%eax),%al
  80169d:	84 c0                	test   %al,%al
  80169f:	75 e8                	jne    801689 <strnlen+0xf>
		n++;
	return n;
  8016a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016a4:	c9                   	leave  
  8016a5:	c3                   	ret    

008016a6 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8016a6:	55                   	push   %ebp
  8016a7:	89 e5                	mov    %esp,%ebp
  8016a9:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8016ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8016af:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8016b2:	90                   	nop
  8016b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b6:	8d 50 01             	lea    0x1(%eax),%edx
  8016b9:	89 55 08             	mov    %edx,0x8(%ebp)
  8016bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016bf:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016c2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016c5:	8a 12                	mov    (%edx),%dl
  8016c7:	88 10                	mov    %dl,(%eax)
  8016c9:	8a 00                	mov    (%eax),%al
  8016cb:	84 c0                	test   %al,%al
  8016cd:	75 e4                	jne    8016b3 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8016cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016d2:	c9                   	leave  
  8016d3:	c3                   	ret    

008016d4 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8016d4:	55                   	push   %ebp
  8016d5:	89 e5                	mov    %esp,%ebp
  8016d7:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8016da:	8b 45 08             	mov    0x8(%ebp),%eax
  8016dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8016e0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016e7:	eb 1f                	jmp    801708 <strncpy+0x34>
		*dst++ = *src;
  8016e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ec:	8d 50 01             	lea    0x1(%eax),%edx
  8016ef:	89 55 08             	mov    %edx,0x8(%ebp)
  8016f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f5:	8a 12                	mov    (%edx),%dl
  8016f7:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8016f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016fc:	8a 00                	mov    (%eax),%al
  8016fe:	84 c0                	test   %al,%al
  801700:	74 03                	je     801705 <strncpy+0x31>
			src++;
  801702:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801705:	ff 45 fc             	incl   -0x4(%ebp)
  801708:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80170b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80170e:	72 d9                	jb     8016e9 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801710:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801713:	c9                   	leave  
  801714:	c3                   	ret    

00801715 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801715:	55                   	push   %ebp
  801716:	89 e5                	mov    %esp,%ebp
  801718:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80171b:	8b 45 08             	mov    0x8(%ebp),%eax
  80171e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801721:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801725:	74 30                	je     801757 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801727:	eb 16                	jmp    80173f <strlcpy+0x2a>
			*dst++ = *src++;
  801729:	8b 45 08             	mov    0x8(%ebp),%eax
  80172c:	8d 50 01             	lea    0x1(%eax),%edx
  80172f:	89 55 08             	mov    %edx,0x8(%ebp)
  801732:	8b 55 0c             	mov    0xc(%ebp),%edx
  801735:	8d 4a 01             	lea    0x1(%edx),%ecx
  801738:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80173b:	8a 12                	mov    (%edx),%dl
  80173d:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80173f:	ff 4d 10             	decl   0x10(%ebp)
  801742:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801746:	74 09                	je     801751 <strlcpy+0x3c>
  801748:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174b:	8a 00                	mov    (%eax),%al
  80174d:	84 c0                	test   %al,%al
  80174f:	75 d8                	jne    801729 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801751:	8b 45 08             	mov    0x8(%ebp),%eax
  801754:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801757:	8b 55 08             	mov    0x8(%ebp),%edx
  80175a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80175d:	29 c2                	sub    %eax,%edx
  80175f:	89 d0                	mov    %edx,%eax
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801766:	eb 06                	jmp    80176e <strcmp+0xb>
		p++, q++;
  801768:	ff 45 08             	incl   0x8(%ebp)
  80176b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80176e:	8b 45 08             	mov    0x8(%ebp),%eax
  801771:	8a 00                	mov    (%eax),%al
  801773:	84 c0                	test   %al,%al
  801775:	74 0e                	je     801785 <strcmp+0x22>
  801777:	8b 45 08             	mov    0x8(%ebp),%eax
  80177a:	8a 10                	mov    (%eax),%dl
  80177c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80177f:	8a 00                	mov    (%eax),%al
  801781:	38 c2                	cmp    %al,%dl
  801783:	74 e3                	je     801768 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801785:	8b 45 08             	mov    0x8(%ebp),%eax
  801788:	8a 00                	mov    (%eax),%al
  80178a:	0f b6 d0             	movzbl %al,%edx
  80178d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801790:	8a 00                	mov    (%eax),%al
  801792:	0f b6 c0             	movzbl %al,%eax
  801795:	29 c2                	sub    %eax,%edx
  801797:	89 d0                	mov    %edx,%eax
}
  801799:	5d                   	pop    %ebp
  80179a:	c3                   	ret    

0080179b <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80179b:	55                   	push   %ebp
  80179c:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80179e:	eb 09                	jmp    8017a9 <strncmp+0xe>
		n--, p++, q++;
  8017a0:	ff 4d 10             	decl   0x10(%ebp)
  8017a3:	ff 45 08             	incl   0x8(%ebp)
  8017a6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8017a9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ad:	74 17                	je     8017c6 <strncmp+0x2b>
  8017af:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b2:	8a 00                	mov    (%eax),%al
  8017b4:	84 c0                	test   %al,%al
  8017b6:	74 0e                	je     8017c6 <strncmp+0x2b>
  8017b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bb:	8a 10                	mov    (%eax),%dl
  8017bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c0:	8a 00                	mov    (%eax),%al
  8017c2:	38 c2                	cmp    %al,%dl
  8017c4:	74 da                	je     8017a0 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8017c6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ca:	75 07                	jne    8017d3 <strncmp+0x38>
		return 0;
  8017cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d1:	eb 14                	jmp    8017e7 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8017d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d6:	8a 00                	mov    (%eax),%al
  8017d8:	0f b6 d0             	movzbl %al,%edx
  8017db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017de:	8a 00                	mov    (%eax),%al
  8017e0:	0f b6 c0             	movzbl %al,%eax
  8017e3:	29 c2                	sub    %eax,%edx
  8017e5:	89 d0                	mov    %edx,%eax
}
  8017e7:	5d                   	pop    %ebp
  8017e8:	c3                   	ret    

008017e9 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
  8017ec:	83 ec 04             	sub    $0x4,%esp
  8017ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f2:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017f5:	eb 12                	jmp    801809 <strchr+0x20>
		if (*s == c)
  8017f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fa:	8a 00                	mov    (%eax),%al
  8017fc:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017ff:	75 05                	jne    801806 <strchr+0x1d>
			return (char *) s;
  801801:	8b 45 08             	mov    0x8(%ebp),%eax
  801804:	eb 11                	jmp    801817 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801806:	ff 45 08             	incl   0x8(%ebp)
  801809:	8b 45 08             	mov    0x8(%ebp),%eax
  80180c:	8a 00                	mov    (%eax),%al
  80180e:	84 c0                	test   %al,%al
  801810:	75 e5                	jne    8017f7 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801812:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801817:	c9                   	leave  
  801818:	c3                   	ret    

00801819 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801819:	55                   	push   %ebp
  80181a:	89 e5                	mov    %esp,%ebp
  80181c:	83 ec 04             	sub    $0x4,%esp
  80181f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801822:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801825:	eb 0d                	jmp    801834 <strfind+0x1b>
		if (*s == c)
  801827:	8b 45 08             	mov    0x8(%ebp),%eax
  80182a:	8a 00                	mov    (%eax),%al
  80182c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80182f:	74 0e                	je     80183f <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801831:	ff 45 08             	incl   0x8(%ebp)
  801834:	8b 45 08             	mov    0x8(%ebp),%eax
  801837:	8a 00                	mov    (%eax),%al
  801839:	84 c0                	test   %al,%al
  80183b:	75 ea                	jne    801827 <strfind+0xe>
  80183d:	eb 01                	jmp    801840 <strfind+0x27>
		if (*s == c)
			break;
  80183f:	90                   	nop
	return (char *) s;
  801840:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801843:	c9                   	leave  
  801844:	c3                   	ret    

00801845 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801845:	55                   	push   %ebp
  801846:	89 e5                	mov    %esp,%ebp
  801848:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80184b:	8b 45 08             	mov    0x8(%ebp),%eax
  80184e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801851:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801855:	76 63                	jbe    8018ba <memset+0x75>
		uint64 data_block = c;
  801857:	8b 45 0c             	mov    0xc(%ebp),%eax
  80185a:	99                   	cltd   
  80185b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80185e:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801861:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801864:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801867:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80186b:	c1 e0 08             	shl    $0x8,%eax
  80186e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801871:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801874:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801877:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80187a:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80187e:	c1 e0 10             	shl    $0x10,%eax
  801881:	09 45 f0             	or     %eax,-0x10(%ebp)
  801884:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801887:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80188a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80188d:	89 c2                	mov    %eax,%edx
  80188f:	b8 00 00 00 00       	mov    $0x0,%eax
  801894:	09 45 f0             	or     %eax,-0x10(%ebp)
  801897:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80189a:	eb 18                	jmp    8018b4 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80189c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80189f:	8d 41 08             	lea    0x8(%ecx),%eax
  8018a2:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8018a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018ab:	89 01                	mov    %eax,(%ecx)
  8018ad:	89 51 04             	mov    %edx,0x4(%ecx)
  8018b0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8018b4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018b8:	77 e2                	ja     80189c <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8018ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018be:	74 23                	je     8018e3 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8018c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018c3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018c6:	eb 0e                	jmp    8018d6 <memset+0x91>
			*p8++ = (uint8)c;
  8018c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018cb:	8d 50 01             	lea    0x1(%eax),%edx
  8018ce:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018d4:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8018d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018dc:	89 55 10             	mov    %edx,0x10(%ebp)
  8018df:	85 c0                	test   %eax,%eax
  8018e1:	75 e5                	jne    8018c8 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8018e3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018e6:	c9                   	leave  
  8018e7:	c3                   	ret    

008018e8 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018e8:	55                   	push   %ebp
  8018e9:	89 e5                	mov    %esp,%ebp
  8018eb:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8018fa:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018fe:	76 24                	jbe    801924 <memcpy+0x3c>
		while(n >= 8){
  801900:	eb 1c                	jmp    80191e <memcpy+0x36>
			*d64 = *s64;
  801902:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801905:	8b 50 04             	mov    0x4(%eax),%edx
  801908:	8b 00                	mov    (%eax),%eax
  80190a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80190d:	89 01                	mov    %eax,(%ecx)
  80190f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801912:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801916:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80191a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80191e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801922:	77 de                	ja     801902 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801924:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801928:	74 31                	je     80195b <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80192a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80192d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801930:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801933:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801936:	eb 16                	jmp    80194e <memcpy+0x66>
			*d8++ = *s8++;
  801938:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193b:	8d 50 01             	lea    0x1(%eax),%edx
  80193e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801941:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801944:	8d 4a 01             	lea    0x1(%edx),%ecx
  801947:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80194a:	8a 12                	mov    (%edx),%dl
  80194c:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80194e:	8b 45 10             	mov    0x10(%ebp),%eax
  801951:	8d 50 ff             	lea    -0x1(%eax),%edx
  801954:	89 55 10             	mov    %edx,0x10(%ebp)
  801957:	85 c0                	test   %eax,%eax
  801959:	75 dd                	jne    801938 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80195b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80195e:	c9                   	leave  
  80195f:	c3                   	ret    

00801960 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801960:	55                   	push   %ebp
  801961:	89 e5                	mov    %esp,%ebp
  801963:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801966:	8b 45 0c             	mov    0xc(%ebp),%eax
  801969:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80196c:	8b 45 08             	mov    0x8(%ebp),%eax
  80196f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801972:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801975:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801978:	73 50                	jae    8019ca <memmove+0x6a>
  80197a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80197d:	8b 45 10             	mov    0x10(%ebp),%eax
  801980:	01 d0                	add    %edx,%eax
  801982:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801985:	76 43                	jbe    8019ca <memmove+0x6a>
		s += n;
  801987:	8b 45 10             	mov    0x10(%ebp),%eax
  80198a:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80198d:	8b 45 10             	mov    0x10(%ebp),%eax
  801990:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801993:	eb 10                	jmp    8019a5 <memmove+0x45>
			*--d = *--s;
  801995:	ff 4d f8             	decl   -0x8(%ebp)
  801998:	ff 4d fc             	decl   -0x4(%ebp)
  80199b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80199e:	8a 10                	mov    (%eax),%dl
  8019a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a3:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8019a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8019a8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019ab:	89 55 10             	mov    %edx,0x10(%ebp)
  8019ae:	85 c0                	test   %eax,%eax
  8019b0:	75 e3                	jne    801995 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8019b2:	eb 23                	jmp    8019d7 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8019b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019b7:	8d 50 01             	lea    0x1(%eax),%edx
  8019ba:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8019c3:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8019c6:	8a 12                	mov    (%edx),%dl
  8019c8:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8019ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8019cd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019d0:	89 55 10             	mov    %edx,0x10(%ebp)
  8019d3:	85 c0                	test   %eax,%eax
  8019d5:	75 dd                	jne    8019b4 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8019d7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019da:	c9                   	leave  
  8019db:	c3                   	ret    

008019dc <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8019dc:	55                   	push   %ebp
  8019dd:	89 e5                	mov    %esp,%ebp
  8019df:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8019e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019eb:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019ee:	eb 2a                	jmp    801a1a <memcmp+0x3e>
		if (*s1 != *s2)
  8019f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f3:	8a 10                	mov    (%eax),%dl
  8019f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f8:	8a 00                	mov    (%eax),%al
  8019fa:	38 c2                	cmp    %al,%dl
  8019fc:	74 16                	je     801a14 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8019fe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a01:	8a 00                	mov    (%eax),%al
  801a03:	0f b6 d0             	movzbl %al,%edx
  801a06:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a09:	8a 00                	mov    (%eax),%al
  801a0b:	0f b6 c0             	movzbl %al,%eax
  801a0e:	29 c2                	sub    %eax,%edx
  801a10:	89 d0                	mov    %edx,%eax
  801a12:	eb 18                	jmp    801a2c <memcmp+0x50>
		s1++, s2++;
  801a14:	ff 45 fc             	incl   -0x4(%ebp)
  801a17:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801a1a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a20:	89 55 10             	mov    %edx,0x10(%ebp)
  801a23:	85 c0                	test   %eax,%eax
  801a25:	75 c9                	jne    8019f0 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a27:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a2c:	c9                   	leave  
  801a2d:	c3                   	ret    

00801a2e <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a2e:	55                   	push   %ebp
  801a2f:	89 e5                	mov    %esp,%ebp
  801a31:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a34:	8b 55 08             	mov    0x8(%ebp),%edx
  801a37:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3a:	01 d0                	add    %edx,%eax
  801a3c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a3f:	eb 15                	jmp    801a56 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a41:	8b 45 08             	mov    0x8(%ebp),%eax
  801a44:	8a 00                	mov    (%eax),%al
  801a46:	0f b6 d0             	movzbl %al,%edx
  801a49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4c:	0f b6 c0             	movzbl %al,%eax
  801a4f:	39 c2                	cmp    %eax,%edx
  801a51:	74 0d                	je     801a60 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a53:	ff 45 08             	incl   0x8(%ebp)
  801a56:	8b 45 08             	mov    0x8(%ebp),%eax
  801a59:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a5c:	72 e3                	jb     801a41 <memfind+0x13>
  801a5e:	eb 01                	jmp    801a61 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a60:	90                   	nop
	return (void *) s;
  801a61:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a64:	c9                   	leave  
  801a65:	c3                   	ret    

00801a66 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a66:	55                   	push   %ebp
  801a67:	89 e5                	mov    %esp,%ebp
  801a69:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a6c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a73:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a7a:	eb 03                	jmp    801a7f <strtol+0x19>
		s++;
  801a7c:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a82:	8a 00                	mov    (%eax),%al
  801a84:	3c 20                	cmp    $0x20,%al
  801a86:	74 f4                	je     801a7c <strtol+0x16>
  801a88:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8b:	8a 00                	mov    (%eax),%al
  801a8d:	3c 09                	cmp    $0x9,%al
  801a8f:	74 eb                	je     801a7c <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a91:	8b 45 08             	mov    0x8(%ebp),%eax
  801a94:	8a 00                	mov    (%eax),%al
  801a96:	3c 2b                	cmp    $0x2b,%al
  801a98:	75 05                	jne    801a9f <strtol+0x39>
		s++;
  801a9a:	ff 45 08             	incl   0x8(%ebp)
  801a9d:	eb 13                	jmp    801ab2 <strtol+0x4c>
	else if (*s == '-')
  801a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa2:	8a 00                	mov    (%eax),%al
  801aa4:	3c 2d                	cmp    $0x2d,%al
  801aa6:	75 0a                	jne    801ab2 <strtol+0x4c>
		s++, neg = 1;
  801aa8:	ff 45 08             	incl   0x8(%ebp)
  801aab:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801ab2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ab6:	74 06                	je     801abe <strtol+0x58>
  801ab8:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801abc:	75 20                	jne    801ade <strtol+0x78>
  801abe:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac1:	8a 00                	mov    (%eax),%al
  801ac3:	3c 30                	cmp    $0x30,%al
  801ac5:	75 17                	jne    801ade <strtol+0x78>
  801ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aca:	40                   	inc    %eax
  801acb:	8a 00                	mov    (%eax),%al
  801acd:	3c 78                	cmp    $0x78,%al
  801acf:	75 0d                	jne    801ade <strtol+0x78>
		s += 2, base = 16;
  801ad1:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801ad5:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801adc:	eb 28                	jmp    801b06 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801ade:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ae2:	75 15                	jne    801af9 <strtol+0x93>
  801ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae7:	8a 00                	mov    (%eax),%al
  801ae9:	3c 30                	cmp    $0x30,%al
  801aeb:	75 0c                	jne    801af9 <strtol+0x93>
		s++, base = 8;
  801aed:	ff 45 08             	incl   0x8(%ebp)
  801af0:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801af7:	eb 0d                	jmp    801b06 <strtol+0xa0>
	else if (base == 0)
  801af9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801afd:	75 07                	jne    801b06 <strtol+0xa0>
		base = 10;
  801aff:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801b06:	8b 45 08             	mov    0x8(%ebp),%eax
  801b09:	8a 00                	mov    (%eax),%al
  801b0b:	3c 2f                	cmp    $0x2f,%al
  801b0d:	7e 19                	jle    801b28 <strtol+0xc2>
  801b0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b12:	8a 00                	mov    (%eax),%al
  801b14:	3c 39                	cmp    $0x39,%al
  801b16:	7f 10                	jg     801b28 <strtol+0xc2>
			dig = *s - '0';
  801b18:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1b:	8a 00                	mov    (%eax),%al
  801b1d:	0f be c0             	movsbl %al,%eax
  801b20:	83 e8 30             	sub    $0x30,%eax
  801b23:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b26:	eb 42                	jmp    801b6a <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b28:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2b:	8a 00                	mov    (%eax),%al
  801b2d:	3c 60                	cmp    $0x60,%al
  801b2f:	7e 19                	jle    801b4a <strtol+0xe4>
  801b31:	8b 45 08             	mov    0x8(%ebp),%eax
  801b34:	8a 00                	mov    (%eax),%al
  801b36:	3c 7a                	cmp    $0x7a,%al
  801b38:	7f 10                	jg     801b4a <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3d:	8a 00                	mov    (%eax),%al
  801b3f:	0f be c0             	movsbl %al,%eax
  801b42:	83 e8 57             	sub    $0x57,%eax
  801b45:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b48:	eb 20                	jmp    801b6a <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4d:	8a 00                	mov    (%eax),%al
  801b4f:	3c 40                	cmp    $0x40,%al
  801b51:	7e 39                	jle    801b8c <strtol+0x126>
  801b53:	8b 45 08             	mov    0x8(%ebp),%eax
  801b56:	8a 00                	mov    (%eax),%al
  801b58:	3c 5a                	cmp    $0x5a,%al
  801b5a:	7f 30                	jg     801b8c <strtol+0x126>
			dig = *s - 'A' + 10;
  801b5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5f:	8a 00                	mov    (%eax),%al
  801b61:	0f be c0             	movsbl %al,%eax
  801b64:	83 e8 37             	sub    $0x37,%eax
  801b67:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b6a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b6d:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b70:	7d 19                	jge    801b8b <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b72:	ff 45 08             	incl   0x8(%ebp)
  801b75:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b78:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b7c:	89 c2                	mov    %eax,%edx
  801b7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b81:	01 d0                	add    %edx,%eax
  801b83:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b86:	e9 7b ff ff ff       	jmp    801b06 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b8b:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b8c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b90:	74 08                	je     801b9a <strtol+0x134>
		*endptr = (char *) s;
  801b92:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b95:	8b 55 08             	mov    0x8(%ebp),%edx
  801b98:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b9a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b9e:	74 07                	je     801ba7 <strtol+0x141>
  801ba0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ba3:	f7 d8                	neg    %eax
  801ba5:	eb 03                	jmp    801baa <strtol+0x144>
  801ba7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801baa:	c9                   	leave  
  801bab:	c3                   	ret    

00801bac <ltostr>:

void
ltostr(long value, char *str)
{
  801bac:	55                   	push   %ebp
  801bad:	89 e5                	mov    %esp,%ebp
  801baf:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801bb2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801bb9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801bc0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bc4:	79 13                	jns    801bd9 <ltostr+0x2d>
	{
		neg = 1;
  801bc6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801bcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bd0:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801bd3:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801bd6:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801bd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdc:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801be1:	99                   	cltd   
  801be2:	f7 f9                	idiv   %ecx
  801be4:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801be7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bea:	8d 50 01             	lea    0x1(%eax),%edx
  801bed:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801bf0:	89 c2                	mov    %eax,%edx
  801bf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf5:	01 d0                	add    %edx,%eax
  801bf7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bfa:	83 c2 30             	add    $0x30,%edx
  801bfd:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801bff:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801c02:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801c07:	f7 e9                	imul   %ecx
  801c09:	c1 fa 02             	sar    $0x2,%edx
  801c0c:	89 c8                	mov    %ecx,%eax
  801c0e:	c1 f8 1f             	sar    $0x1f,%eax
  801c11:	29 c2                	sub    %eax,%edx
  801c13:	89 d0                	mov    %edx,%eax
  801c15:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801c18:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c1c:	75 bb                	jne    801bd9 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c1e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c25:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c28:	48                   	dec    %eax
  801c29:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c2c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c30:	74 3d                	je     801c6f <ltostr+0xc3>
		start = 1 ;
  801c32:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c39:	eb 34                	jmp    801c6f <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c41:	01 d0                	add    %edx,%eax
  801c43:	8a 00                	mov    (%eax),%al
  801c45:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c48:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c4e:	01 c2                	add    %eax,%edx
  801c50:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c53:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c56:	01 c8                	add    %ecx,%eax
  801c58:	8a 00                	mov    (%eax),%al
  801c5a:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c5c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c62:	01 c2                	add    %eax,%edx
  801c64:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c67:	88 02                	mov    %al,(%edx)
		start++ ;
  801c69:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c6c:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c6f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c72:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c75:	7c c4                	jl     801c3b <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c77:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7d:	01 d0                	add    %edx,%eax
  801c7f:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c82:	90                   	nop
  801c83:	c9                   	leave  
  801c84:	c3                   	ret    

00801c85 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c85:	55                   	push   %ebp
  801c86:	89 e5                	mov    %esp,%ebp
  801c88:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c8b:	ff 75 08             	pushl  0x8(%ebp)
  801c8e:	e8 c4 f9 ff ff       	call   801657 <strlen>
  801c93:	83 c4 04             	add    $0x4,%esp
  801c96:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c99:	ff 75 0c             	pushl  0xc(%ebp)
  801c9c:	e8 b6 f9 ff ff       	call   801657 <strlen>
  801ca1:	83 c4 04             	add    $0x4,%esp
  801ca4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801ca7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801cae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801cb5:	eb 17                	jmp    801cce <strcconcat+0x49>
		final[s] = str1[s] ;
  801cb7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cba:	8b 45 10             	mov    0x10(%ebp),%eax
  801cbd:	01 c2                	add    %eax,%edx
  801cbf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc5:	01 c8                	add    %ecx,%eax
  801cc7:	8a 00                	mov    (%eax),%al
  801cc9:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801ccb:	ff 45 fc             	incl   -0x4(%ebp)
  801cce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cd1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cd4:	7c e1                	jl     801cb7 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801cd6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801cdd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801ce4:	eb 1f                	jmp    801d05 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ce6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ce9:	8d 50 01             	lea    0x1(%eax),%edx
  801cec:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801cef:	89 c2                	mov    %eax,%edx
  801cf1:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf4:	01 c2                	add    %eax,%edx
  801cf6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801cf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfc:	01 c8                	add    %ecx,%eax
  801cfe:	8a 00                	mov    (%eax),%al
  801d00:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801d02:	ff 45 f8             	incl   -0x8(%ebp)
  801d05:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d08:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801d0b:	7c d9                	jl     801ce6 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801d0d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d10:	8b 45 10             	mov    0x10(%ebp),%eax
  801d13:	01 d0                	add    %edx,%eax
  801d15:	c6 00 00             	movb   $0x0,(%eax)
}
  801d18:	90                   	nop
  801d19:	c9                   	leave  
  801d1a:	c3                   	ret    

00801d1b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801d1b:	55                   	push   %ebp
  801d1c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d1e:	8b 45 14             	mov    0x14(%ebp),%eax
  801d21:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d27:	8b 45 14             	mov    0x14(%ebp),%eax
  801d2a:	8b 00                	mov    (%eax),%eax
  801d2c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d33:	8b 45 10             	mov    0x10(%ebp),%eax
  801d36:	01 d0                	add    %edx,%eax
  801d38:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d3e:	eb 0c                	jmp    801d4c <strsplit+0x31>
			*string++ = 0;
  801d40:	8b 45 08             	mov    0x8(%ebp),%eax
  801d43:	8d 50 01             	lea    0x1(%eax),%edx
  801d46:	89 55 08             	mov    %edx,0x8(%ebp)
  801d49:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4f:	8a 00                	mov    (%eax),%al
  801d51:	84 c0                	test   %al,%al
  801d53:	74 18                	je     801d6d <strsplit+0x52>
  801d55:	8b 45 08             	mov    0x8(%ebp),%eax
  801d58:	8a 00                	mov    (%eax),%al
  801d5a:	0f be c0             	movsbl %al,%eax
  801d5d:	50                   	push   %eax
  801d5e:	ff 75 0c             	pushl  0xc(%ebp)
  801d61:	e8 83 fa ff ff       	call   8017e9 <strchr>
  801d66:	83 c4 08             	add    $0x8,%esp
  801d69:	85 c0                	test   %eax,%eax
  801d6b:	75 d3                	jne    801d40 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d70:	8a 00                	mov    (%eax),%al
  801d72:	84 c0                	test   %al,%al
  801d74:	74 5a                	je     801dd0 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d76:	8b 45 14             	mov    0x14(%ebp),%eax
  801d79:	8b 00                	mov    (%eax),%eax
  801d7b:	83 f8 0f             	cmp    $0xf,%eax
  801d7e:	75 07                	jne    801d87 <strsplit+0x6c>
		{
			return 0;
  801d80:	b8 00 00 00 00       	mov    $0x0,%eax
  801d85:	eb 66                	jmp    801ded <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d87:	8b 45 14             	mov    0x14(%ebp),%eax
  801d8a:	8b 00                	mov    (%eax),%eax
  801d8c:	8d 48 01             	lea    0x1(%eax),%ecx
  801d8f:	8b 55 14             	mov    0x14(%ebp),%edx
  801d92:	89 0a                	mov    %ecx,(%edx)
  801d94:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d9b:	8b 45 10             	mov    0x10(%ebp),%eax
  801d9e:	01 c2                	add    %eax,%edx
  801da0:	8b 45 08             	mov    0x8(%ebp),%eax
  801da3:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801da5:	eb 03                	jmp    801daa <strsplit+0x8f>
			string++;
  801da7:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801daa:	8b 45 08             	mov    0x8(%ebp),%eax
  801dad:	8a 00                	mov    (%eax),%al
  801daf:	84 c0                	test   %al,%al
  801db1:	74 8b                	je     801d3e <strsplit+0x23>
  801db3:	8b 45 08             	mov    0x8(%ebp),%eax
  801db6:	8a 00                	mov    (%eax),%al
  801db8:	0f be c0             	movsbl %al,%eax
  801dbb:	50                   	push   %eax
  801dbc:	ff 75 0c             	pushl  0xc(%ebp)
  801dbf:	e8 25 fa ff ff       	call   8017e9 <strchr>
  801dc4:	83 c4 08             	add    $0x8,%esp
  801dc7:	85 c0                	test   %eax,%eax
  801dc9:	74 dc                	je     801da7 <strsplit+0x8c>
			string++;
	}
  801dcb:	e9 6e ff ff ff       	jmp    801d3e <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801dd0:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801dd1:	8b 45 14             	mov    0x14(%ebp),%eax
  801dd4:	8b 00                	mov    (%eax),%eax
  801dd6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ddd:	8b 45 10             	mov    0x10(%ebp),%eax
  801de0:	01 d0                	add    %edx,%eax
  801de2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801de8:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801ded:	c9                   	leave  
  801dee:	c3                   	ret    

00801def <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801def:	55                   	push   %ebp
  801df0:	89 e5                	mov    %esp,%ebp
  801df2:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801df5:	8b 45 08             	mov    0x8(%ebp),%eax
  801df8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801dfb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801e02:	eb 4a                	jmp    801e4e <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801e04:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e07:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0a:	01 c2                	add    %eax,%edx
  801e0c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e12:	01 c8                	add    %ecx,%eax
  801e14:	8a 00                	mov    (%eax),%al
  801e16:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801e18:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1e:	01 d0                	add    %edx,%eax
  801e20:	8a 00                	mov    (%eax),%al
  801e22:	3c 40                	cmp    $0x40,%al
  801e24:	7e 25                	jle    801e4b <str2lower+0x5c>
  801e26:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e2c:	01 d0                	add    %edx,%eax
  801e2e:	8a 00                	mov    (%eax),%al
  801e30:	3c 5a                	cmp    $0x5a,%al
  801e32:	7f 17                	jg     801e4b <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e34:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e37:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3a:	01 d0                	add    %edx,%eax
  801e3c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e3f:	8b 55 08             	mov    0x8(%ebp),%edx
  801e42:	01 ca                	add    %ecx,%edx
  801e44:	8a 12                	mov    (%edx),%dl
  801e46:	83 c2 20             	add    $0x20,%edx
  801e49:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e4b:	ff 45 fc             	incl   -0x4(%ebp)
  801e4e:	ff 75 0c             	pushl  0xc(%ebp)
  801e51:	e8 01 f8 ff ff       	call   801657 <strlen>
  801e56:	83 c4 04             	add    $0x4,%esp
  801e59:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e5c:	7f a6                	jg     801e04 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e5e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e61:	c9                   	leave  
  801e62:	c3                   	ret    

00801e63 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e63:	55                   	push   %ebp
  801e64:	89 e5                	mov    %esp,%ebp
  801e66:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e69:	a1 08 50 80 00       	mov    0x805008,%eax
  801e6e:	85 c0                	test   %eax,%eax
  801e70:	74 2d                	je     801e9f <uheap_init+0x3c>
	{
		buddy_init();
  801e72:	e8 e8 0c 00 00       	call   802b5f <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e77:	e8 92 0b 00 00       	call   802a0e <sys_get_uheap_strategy>
  801e7c:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801e81:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801e88:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e8b:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801e92:	00 00 80 
		__firstTimeFlag = 0;
  801e95:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801e9c:	00 00 00 
	}
}
  801e9f:	90                   	nop
  801ea0:	c9                   	leave  
  801ea1:	c3                   	ret    

00801ea2 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801ea2:	55                   	push   %ebp
  801ea3:	89 e5                	mov    %esp,%ebp
  801ea5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801ea8:	83 ec 0c             	sub    $0xc,%esp
  801eab:	68 00 10 00 00       	push   $0x1000
  801eb0:	e8 52 01 00 00       	call   802007 <malloc>
  801eb5:	83 c4 10             	add    $0x10,%esp
  801eb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801ebb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ebf:	75 0a                	jne    801ecb <create_buddy_space+0x29>
			return NULL;
  801ec1:	b8 00 00 00 00       	mov    $0x0,%eax
  801ec6:	e9 9f 00 00 00       	jmp    801f6a <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801ecb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ece:	a1 20 51 80 00       	mov    0x805120,%eax
  801ed3:	29 c2                	sub    %eax,%edx
  801ed5:	89 d0                	mov    %edx,%eax
  801ed7:	c1 e8 0c             	shr    $0xc,%eax
  801eda:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801edd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee0:	01 c0                	add    %eax,%eax
  801ee2:	c7 04 85 40 51 80 00 	movl   $0x20000001,0x805140(,%eax,4)
  801ee9:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801eed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef0:	05 00 08 00 00       	add    $0x800,%eax
  801ef5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801ef8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801efb:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801efe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f01:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801f05:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f09:	75 14                	jne    801f1f <create_buddy_space+0x7d>
  801f0b:	83 ec 04             	sub    $0x4,%esp
  801f0e:	68 7c 3e 80 00       	push   $0x803e7c
  801f13:	6a 2f                	push   $0x2f
  801f15:	68 9f 3e 80 00       	push   $0x803e9f
  801f1a:	e8 6b 13 00 00       	call   80328a <_panic>
  801f1f:	8b 15 10 51 80 00    	mov    0x805110,%edx
  801f25:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f28:	89 50 02             	mov    %edx,0x2(%eax)
  801f2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f2e:	8b 40 02             	mov    0x2(%eax),%eax
  801f31:	85 c0                	test   %eax,%eax
  801f33:	74 0d                	je     801f42 <create_buddy_space+0xa0>
  801f35:	a1 10 51 80 00       	mov    0x805110,%eax
  801f3a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801f3d:	89 50 06             	mov    %edx,0x6(%eax)
  801f40:	eb 08                	jmp    801f4a <create_buddy_space+0xa8>
  801f42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f45:	a3 14 51 80 00       	mov    %eax,0x805114
  801f4a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f4d:	a3 10 51 80 00       	mov    %eax,0x805110
  801f52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f55:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801f5c:	a1 1c 51 80 00       	mov    0x80511c,%eax
  801f61:	40                   	inc    %eax
  801f62:	a3 1c 51 80 00       	mov    %eax,0x80511c
		return p;
  801f67:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801f6a:	c9                   	leave  
  801f6b:	c3                   	ret    

00801f6c <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801f6c:	55                   	push   %ebp
  801f6d:	89 e5                	mov    %esp,%ebp
  801f6f:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801f72:	8b 45 08             	mov    0x8(%ebp),%eax
  801f75:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801f78:	a1 20 51 80 00       	mov    0x805120,%eax
  801f7d:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801f80:	72 16                	jb     801f98 <delete_buddy_space+0x2c>
  801f82:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f87:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801f8a:	73 0c                	jae    801f98 <delete_buddy_space+0x2c>
  801f8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f8f:	25 ff 0f 00 00       	and    $0xfff,%eax
  801f94:	85 c0                	test   %eax,%eax
  801f96:	74 14                	je     801fac <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801f98:	ff 75 f4             	pushl  -0xc(%ebp)
  801f9b:	68 ac 3e 80 00       	push   $0x803eac
  801fa0:	6a 3e                	push   $0x3e
  801fa2:	68 9f 3e 80 00       	push   $0x803e9f
  801fa7:	e8 de 12 00 00       	call   80328a <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801fac:	a1 20 51 80 00       	mov    0x805120,%eax
  801fb1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fb4:	29 c2                	sub    %eax,%edx
  801fb6:	89 d0                	mov    %edx,%eax
  801fb8:	c1 e8 0c             	shr    $0xc,%eax
  801fbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801fbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc1:	01 c0                	add    %eax,%eax
  801fc3:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801fca:	c1 e8 1c             	shr    $0x1c,%eax
  801fcd:	83 f8 02             	cmp    $0x2,%eax
  801fd0:	74 14                	je     801fe6 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801fd2:	ff 75 f4             	pushl  -0xc(%ebp)
  801fd5:	68 d8 3e 80 00       	push   $0x803ed8
  801fda:	6a 41                	push   $0x41
  801fdc:	68 9f 3e 80 00       	push   $0x803e9f
  801fe1:	e8 a4 12 00 00       	call   80328a <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801fe6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fe9:	01 c0                	add    %eax,%eax
  801feb:	c7 04 85 40 51 80 00 	movl   $0x10000001,0x805140(,%eax,4)
  801ff2:	01 00 00 10 
		free(va);
  801ff6:	83 ec 0c             	sub    $0xc,%esp
  801ff9:	ff 75 08             	pushl  0x8(%ebp)
  801ffc:	e8 8e 02 00 00       	call   80228f <free>
  802001:	83 c4 10             	add    $0x10,%esp
}
  802004:	90                   	nop
  802005:	c9                   	leave  
  802006:	c3                   	ret    

00802007 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802007:	55                   	push   %ebp
  802008:	89 e5                	mov    %esp,%ebp
  80200a:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80200d:	e8 51 fe ff ff       	call   801e63 <uheap_init>
	if (size == 0) return NULL ;
  802012:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802016:	75 0a                	jne    802022 <malloc+0x1b>
  802018:	b8 00 00 00 00       	mov    $0x0,%eax
  80201d:	e9 6b 02 00 00       	jmp    80228d <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  802022:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802029:	77 13                	ja     80203e <malloc+0x37>
			return alloc_block(size);
  80202b:	83 ec 0c             	sub    $0xc,%esp
  80202e:	ff 75 08             	pushl  0x8(%ebp)
  802031:	e8 e4 0b 00 00       	call   802c1a <alloc_block>
  802036:	83 c4 10             	add    $0x10,%esp
  802039:	e9 4f 02 00 00       	jmp    80228d <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  80203e:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802045:	76 0a                	jbe    802051 <malloc+0x4a>
			return NULL;
  802047:	b8 00 00 00 00       	mov    $0x0,%eax
  80204c:	e9 3c 02 00 00       	jmp    80228d <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802051:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  802058:	8b 55 08             	mov    0x8(%ebp),%edx
  80205b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80205e:	01 d0                	add    %edx,%eax
  802060:	48                   	dec    %eax
  802061:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802064:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802067:	ba 00 00 00 00       	mov    $0x0,%edx
  80206c:	f7 75 d4             	divl   -0x2c(%ebp)
  80206f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802072:	29 d0                	sub    %edx,%eax
  802074:	c1 e8 0c             	shr    $0xc,%eax
  802077:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  80207a:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  802081:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802084:	01 c0                	add    %eax,%eax
  802086:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  802089:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80208c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802093:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802096:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  80209d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8020a4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8020ab:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8020b2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8020b9:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  8020c0:	eb 64                	jmp    802126 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8020c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c5:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8020ca:	01 c0                	add    %eax,%eax
  8020cc:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8020d3:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8020d8:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  8020db:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8020de:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8020e1:	75 0e                	jne    8020f1 <malloc+0xea>
			{
				exLink = cur;
  8020e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  8020e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ec:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  8020ef:	eb 3b                	jmp    80212c <malloc+0x125>
			}
			if (len > wLen)
  8020f1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8020f4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020f7:	76 12                	jbe    80210b <malloc+0x104>
			{
				wLen = len;
  8020f9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8020fc:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  8020ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802102:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  802105:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802108:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  80210b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80210e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  802111:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802114:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802119:	01 c0                	add    %eax,%eax
  80211b:	40                   	inc    %eax
  80211c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802123:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  802126:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80212a:	75 96                	jne    8020c2 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  80212c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802130:	74 4f                	je     802181 <malloc+0x17a>
		{
			idx = exLink - 1;
  802132:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802135:	48                   	dec    %eax
  802136:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  802139:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80213d:	75 1c                	jne    80215b <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  80213f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802142:	01 c0                	add    %eax,%eax
  802144:	40                   	inc    %eax
  802145:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  80214c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80214f:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
  802156:	e9 e2 00 00 00       	jmp    80223d <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  80215b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80215e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802163:	01 c0                	add    %eax,%eax
  802165:	8d 50 01             	lea    0x1(%eax),%edx
  802168:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80216b:	01 c0                	add    %eax,%eax
  80216d:	40                   	inc    %eax
  80216e:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802175:	89 04 95 40 51 80 00 	mov    %eax,0x805140(,%edx,4)
  80217c:	e9 bc 00 00 00       	jmp    80223d <malloc+0x236>
		}
		else if (wLen > need)
  802181:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802184:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802187:	76 77                	jbe    802200 <malloc+0x1f9>
		{
			idx = wLink - 1;
  802189:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80218c:	48                   	dec    %eax
  80218d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  802190:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802193:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802196:	01 d0                	add    %edx,%eax
  802198:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  80219b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80219e:	01 c0                	add    %eax,%eax
  8021a0:	89 c2                	mov    %eax,%edx
  8021a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021a5:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8021a8:	0d 00 00 00 30       	or     $0x30000000,%eax
  8021ad:	89 04 95 40 51 80 00 	mov    %eax,0x805140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8021b4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021b7:	01 c0                	add    %eax,%eax
  8021b9:	8d 50 01             	lea    0x1(%eax),%edx
  8021bc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021bf:	01 c0                	add    %eax,%eax
  8021c1:	40                   	inc    %eax
  8021c2:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021c9:	89 04 95 40 51 80 00 	mov    %eax,0x805140(,%edx,4)
			if (wPrv == 0)
  8021d0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8021d4:	75 12                	jne    8021e8 <malloc+0x1e1>
				__uhm[head] = r + 1;
  8021d6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021d9:	8d 50 01             	lea    0x1(%eax),%edx
  8021dc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8021df:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
  8021e6:	eb 55                	jmp    80223d <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  8021e8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021eb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021f0:	01 c0                	add    %eax,%eax
  8021f2:	40                   	inc    %eax
  8021f3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8021f6:	42                   	inc    %edx
  8021f7:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
  8021fe:	eb 3d                	jmp    80223d <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  802200:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802206:	a1 20 51 80 00       	mov    0x805120,%eax
  80220b:	29 c2                	sub    %eax,%edx
  80220d:	89 d0                	mov    %edx,%eax
  80220f:	c1 e8 0c             	shr    $0xc,%eax
  802212:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  802215:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802218:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80221b:	01 d0                	add    %edx,%eax
  80221d:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802220:	76 07                	jbe    802229 <malloc+0x222>
				return NULL;
  802222:	b8 00 00 00 00       	mov    $0x0,%eax
  802227:	eb 64                	jmp    80228d <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  802229:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80222c:	c1 e0 0c             	shl    $0xc,%eax
  80222f:	89 c2                	mov    %eax,%edx
  802231:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802236:	01 d0                	add    %edx,%eax
  802238:	a3 4c 50 80 00       	mov    %eax,0x80504c
		}

		__uhm[2 * idx] = need | (1u << 28);
  80223d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802240:	01 c0                	add    %eax,%eax
  802242:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802245:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  80224b:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  802252:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802255:	01 c0                	add    %eax,%eax
  802257:	40                   	inc    %eax
  802258:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80225f:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  802263:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802266:	c1 e0 0c             	shl    $0xc,%eax
  802269:	89 c2                	mov    %eax,%edx
  80226b:	a1 20 51 80 00       	mov    0x805120,%eax
  802270:	01 d0                	add    %edx,%eax
  802272:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  802275:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802278:	c1 e0 0c             	shl    $0xc,%eax
  80227b:	83 ec 08             	sub    $0x8,%esp
  80227e:	50                   	push   %eax
  80227f:	ff 75 b8             	pushl  -0x48(%ebp)
  802282:	e8 bc 08 00 00       	call   802b43 <sys_allocate_user_mem>
  802287:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  80228a:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80228d:	c9                   	leave  
  80228e:	c3                   	ret    

0080228f <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80228f:	55                   	push   %ebp
  802290:	89 e5                	mov    %esp,%ebp
  802292:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  802295:	8b 45 08             	mov    0x8(%ebp),%eax
  802298:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  80229b:	a1 20 51 80 00       	mov    0x805120,%eax
  8022a0:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8022a3:	72 0a                	jb     8022af <free+0x20>
  8022a5:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022aa:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8022ad:	72 17                	jb     8022c6 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8022af:	ff 75 d4             	pushl  -0x2c(%ebp)
  8022b2:	68 0c 3f 80 00       	push   $0x803f0c
  8022b7:	68 a8 00 00 00       	push   $0xa8
  8022bc:	68 9f 3e 80 00       	push   $0x803e9f
  8022c1:	e8 c4 0f 00 00       	call   80328a <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8022c6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022c9:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8022cc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8022cf:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8022d4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8022d7:	a1 20 51 80 00       	mov    0x805120,%eax
  8022dc:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8022df:	29 c2                	sub    %eax,%edx
  8022e1:	89 d0                	mov    %edx,%eax
  8022e3:	c1 e8 0c             	shr    $0xc,%eax
  8022e6:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  8022e9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8022ec:	01 c0                	add    %eax,%eax
  8022ee:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8022f5:	c1 e8 1c             	shr    $0x1c,%eax
  8022f8:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  8022fb:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  8022ff:	75 1b                	jne    80231c <free+0x8d>
  802301:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802304:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802307:	74 13                	je     80231c <free+0x8d>
		{
			free_block(virtual_address);
  802309:	83 ec 0c             	sub    $0xc,%esp
  80230c:	ff 75 08             	pushl  0x8(%ebp)
  80230f:	e8 d5 0b 00 00       	call   802ee9 <free_block>
  802314:	83 c4 10             	add    $0x10,%esp
			return;
  802317:	e9 58 02 00 00       	jmp    802574 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  80231c:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  802320:	75 08                	jne    80232a <free+0x9b>
  802322:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802325:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802328:	74 17                	je     802341 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  80232a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80232d:	68 0c 3f 80 00       	push   $0x803f0c
  802332:	68 b4 00 00 00       	push   $0xb4
  802337:	68 9f 3e 80 00       	push   $0x803e9f
  80233c:	e8 49 0f 00 00       	call   80328a <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  802341:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802344:	01 c0                	add    %eax,%eax
  802346:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80234d:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802352:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  802355:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802358:	c1 e0 0c             	shl    $0xc,%eax
  80235b:	83 ec 08             	sub    $0x8,%esp
  80235e:	50                   	push   %eax
  80235f:	ff 75 d4             	pushl  -0x2c(%ebp)
  802362:	e8 c0 07 00 00       	call   802b27 <sys_free_user_mem>
  802367:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  80236a:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  802371:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802374:	01 c0                	add    %eax,%eax
  802376:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  802379:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  80237f:	a1 20 51 80 00       	mov    0x805120,%eax
  802384:	29 c2                	sub    %eax,%edx
  802386:	89 d0                	mov    %edx,%eax
  802388:	c1 e8 0c             	shr    $0xc,%eax
  80238b:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  80238e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  802395:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80239c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80239f:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023a6:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8023a9:	eb 21                	jmp    8023cc <free+0x13d>
		{
			pp = prv;
  8023ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8023b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8023b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023ba:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8023bf:	01 c0                	add    %eax,%eax
  8023c1:	40                   	inc    %eax
  8023c2:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023c9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8023cc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023d0:	74 09                	je     8023db <free+0x14c>
  8023d2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023d5:	48                   	dec    %eax
  8023d6:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8023d9:	72 d0                	jb     8023ab <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8023db:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023de:	01 c0                	add    %eax,%eax
  8023e0:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023e7:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  8023eb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023ee:	01 c0                	add    %eax,%eax
  8023f0:	40                   	inc    %eax
  8023f1:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023f8:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  8023fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023ff:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802402:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802405:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802408:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80240b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80240e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802411:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  802414:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802418:	74 6b                	je     802485 <free+0x1f6>
  80241a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80241d:	8d 48 ff             	lea    -0x1(%eax),%ecx
  802420:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802423:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802426:	01 d0                	add    %edx,%eax
  802428:	39 c1                	cmp    %eax,%ecx
  80242a:	75 59                	jne    802485 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80242c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80242f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802434:	01 c0                	add    %eax,%eax
  802436:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80243d:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802442:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  802445:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802448:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80244d:	01 c0                	add    %eax,%eax
  80244f:	40                   	inc    %eax
  802450:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802457:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  80245a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80245d:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802462:	01 c0                	add    %eax,%eax
  802464:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80246b:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  80246f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802472:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802477:	01 c0                	add    %eax,%eax
  802479:	40                   	inc    %eax
  80247a:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802481:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  802485:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802489:	74 44                	je     8024cf <free+0x240>
  80248b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80248e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802493:	01 c0                	add    %eax,%eax
  802495:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80249c:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8024a1:	89 c2                	mov    %eax,%edx
  8024a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a6:	01 d0                	add    %edx,%eax
  8024a8:	48                   	dec    %eax
  8024a9:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8024ac:	75 21                	jne    8024cf <free+0x240>
		{
			start = prv - 1;
  8024ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b1:	48                   	dec    %eax
  8024b2:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8024b5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024b8:	01 c0                	add    %eax,%eax
  8024ba:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8024c1:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8024c6:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  8024c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024cc:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8024cf:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8024d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024d5:	01 d0                	add    %edx,%eax
  8024d7:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  8024da:	75 3e                	jne    80251a <free+0x28b>
		{
			__uhm[2 * start] = 0;
  8024dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024df:	01 c0                	add    %eax,%eax
  8024e1:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8024e8:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  8024ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024ef:	01 c0                	add    %eax,%eax
  8024f1:	40                   	inc    %eax
  8024f2:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8024f9:	00 00 00 00 
			link = 0;
  8024fd:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  802504:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802507:	c1 e0 0c             	shl    $0xc,%eax
  80250a:	89 c2                	mov    %eax,%edx
  80250c:	a1 20 51 80 00       	mov    0x805120,%eax
  802511:	01 d0                	add    %edx,%eax
  802513:	a3 4c 50 80 00       	mov    %eax,0x80504c
  802518:	eb 2e                	jmp    802548 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  80251a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80251d:	01 c0                	add    %eax,%eax
  80251f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802522:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  802528:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  80252f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802532:	01 c0                	add    %eax,%eax
  802534:	8d 50 01             	lea    0x1(%eax),%edx
  802537:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80253a:	89 04 95 40 51 80 00 	mov    %eax,0x805140(,%edx,4)
			link = start + 1;
  802541:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802544:	40                   	inc    %eax
  802545:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  802548:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80254c:	75 0f                	jne    80255d <free+0x2ce>
			__uhm[head] = link;
  80254e:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802551:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802554:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
  80255b:	eb 17                	jmp    802574 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  80255d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802560:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802565:	01 c0                	add    %eax,%eax
  802567:	8d 50 01             	lea    0x1(%eax),%edx
  80256a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80256d:	89 04 95 40 51 80 00 	mov    %eax,0x805140(,%edx,4)
}
  802574:	c9                   	leave  
  802575:	c3                   	ret    

00802576 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802576:	55                   	push   %ebp
  802577:	89 e5                	mov    %esp,%ebp
  802579:	83 ec 18             	sub    $0x18,%esp
  80257c:	8b 45 10             	mov    0x10(%ebp),%eax
  80257f:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802582:	e8 dc f8 ff ff       	call   801e63 <uheap_init>
	if (size == 0) return NULL ;
  802587:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80258b:	75 07                	jne    802594 <smalloc+0x1e>
  80258d:	b8 00 00 00 00       	mov    $0x0,%eax
  802592:	eb 17                	jmp    8025ab <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  802594:	83 ec 04             	sub    $0x4,%esp
  802597:	68 30 3f 80 00       	push   $0x803f30
  80259c:	68 fa 00 00 00       	push   $0xfa
  8025a1:	68 9f 3e 80 00       	push   $0x803e9f
  8025a6:	e8 df 0c 00 00       	call   80328a <_panic>
}
  8025ab:	c9                   	leave  
  8025ac:	c3                   	ret    

008025ad <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8025ad:	55                   	push   %ebp
  8025ae:	89 e5                	mov    %esp,%ebp
  8025b0:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8025b3:	e8 ab f8 ff ff       	call   801e63 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8025b8:	83 ec 04             	sub    $0x4,%esp
  8025bb:	68 58 3f 80 00       	push   $0x803f58
  8025c0:	68 0a 01 00 00       	push   $0x10a
  8025c5:	68 9f 3e 80 00       	push   $0x803e9f
  8025ca:	e8 bb 0c 00 00       	call   80328a <_panic>

008025cf <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8025cf:	55                   	push   %ebp
  8025d0:	89 e5                	mov    %esp,%ebp
  8025d2:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8025d5:	83 ec 04             	sub    $0x4,%esp
  8025d8:	68 7c 3f 80 00       	push   $0x803f7c
  8025dd:	68 19 01 00 00       	push   $0x119
  8025e2:	68 9f 3e 80 00       	push   $0x803e9f
  8025e7:	e8 9e 0c 00 00       	call   80328a <_panic>

008025ec <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8025ec:	55                   	push   %ebp
  8025ed:	89 e5                	mov    %esp,%ebp
  8025ef:	57                   	push   %edi
  8025f0:	56                   	push   %esi
  8025f1:	53                   	push   %ebx
  8025f2:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8025f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025fb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025fe:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802601:	8b 7d 18             	mov    0x18(%ebp),%edi
  802604:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802607:	cd 30                	int    $0x30
  802609:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80260c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80260f:	83 c4 10             	add    $0x10,%esp
  802612:	5b                   	pop    %ebx
  802613:	5e                   	pop    %esi
  802614:	5f                   	pop    %edi
  802615:	5d                   	pop    %ebp
  802616:	c3                   	ret    

00802617 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802617:	55                   	push   %ebp
  802618:	89 e5                	mov    %esp,%ebp
  80261a:	83 ec 04             	sub    $0x4,%esp
  80261d:	8b 45 10             	mov    0x10(%ebp),%eax
  802620:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802623:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802626:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80262a:	8b 45 08             	mov    0x8(%ebp),%eax
  80262d:	6a 00                	push   $0x0
  80262f:	51                   	push   %ecx
  802630:	52                   	push   %edx
  802631:	ff 75 0c             	pushl  0xc(%ebp)
  802634:	50                   	push   %eax
  802635:	6a 00                	push   $0x0
  802637:	e8 b0 ff ff ff       	call   8025ec <syscall>
  80263c:	83 c4 18             	add    $0x18,%esp
}
  80263f:	90                   	nop
  802640:	c9                   	leave  
  802641:	c3                   	ret    

00802642 <sys_cgetc>:

int
sys_cgetc(void)
{
  802642:	55                   	push   %ebp
  802643:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802645:	6a 00                	push   $0x0
  802647:	6a 00                	push   $0x0
  802649:	6a 00                	push   $0x0
  80264b:	6a 00                	push   $0x0
  80264d:	6a 00                	push   $0x0
  80264f:	6a 02                	push   $0x2
  802651:	e8 96 ff ff ff       	call   8025ec <syscall>
  802656:	83 c4 18             	add    $0x18,%esp
}
  802659:	c9                   	leave  
  80265a:	c3                   	ret    

0080265b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80265b:	55                   	push   %ebp
  80265c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80265e:	6a 00                	push   $0x0
  802660:	6a 00                	push   $0x0
  802662:	6a 00                	push   $0x0
  802664:	6a 00                	push   $0x0
  802666:	6a 00                	push   $0x0
  802668:	6a 03                	push   $0x3
  80266a:	e8 7d ff ff ff       	call   8025ec <syscall>
  80266f:	83 c4 18             	add    $0x18,%esp
}
  802672:	90                   	nop
  802673:	c9                   	leave  
  802674:	c3                   	ret    

00802675 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802675:	55                   	push   %ebp
  802676:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802678:	6a 00                	push   $0x0
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	6a 00                	push   $0x0
  802680:	6a 00                	push   $0x0
  802682:	6a 04                	push   $0x4
  802684:	e8 63 ff ff ff       	call   8025ec <syscall>
  802689:	83 c4 18             	add    $0x18,%esp
}
  80268c:	90                   	nop
  80268d:	c9                   	leave  
  80268e:	c3                   	ret    

0080268f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80268f:	55                   	push   %ebp
  802690:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802692:	8b 55 0c             	mov    0xc(%ebp),%edx
  802695:	8b 45 08             	mov    0x8(%ebp),%eax
  802698:	6a 00                	push   $0x0
  80269a:	6a 00                	push   $0x0
  80269c:	6a 00                	push   $0x0
  80269e:	52                   	push   %edx
  80269f:	50                   	push   %eax
  8026a0:	6a 08                	push   $0x8
  8026a2:	e8 45 ff ff ff       	call   8025ec <syscall>
  8026a7:	83 c4 18             	add    $0x18,%esp
}
  8026aa:	c9                   	leave  
  8026ab:	c3                   	ret    

008026ac <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8026ac:	55                   	push   %ebp
  8026ad:	89 e5                	mov    %esp,%ebp
  8026af:	56                   	push   %esi
  8026b0:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8026b1:	8b 75 18             	mov    0x18(%ebp),%esi
  8026b4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026b7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c0:	56                   	push   %esi
  8026c1:	53                   	push   %ebx
  8026c2:	51                   	push   %ecx
  8026c3:	52                   	push   %edx
  8026c4:	50                   	push   %eax
  8026c5:	6a 09                	push   $0x9
  8026c7:	e8 20 ff ff ff       	call   8025ec <syscall>
  8026cc:	83 c4 18             	add    $0x18,%esp
}
  8026cf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8026d2:	5b                   	pop    %ebx
  8026d3:	5e                   	pop    %esi
  8026d4:	5d                   	pop    %ebp
  8026d5:	c3                   	ret    

008026d6 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8026d6:	55                   	push   %ebp
  8026d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 00                	push   $0x0
  8026e1:	ff 75 08             	pushl  0x8(%ebp)
  8026e4:	6a 0a                	push   $0xa
  8026e6:	e8 01 ff ff ff       	call   8025ec <syscall>
  8026eb:	83 c4 18             	add    $0x18,%esp
}
  8026ee:	c9                   	leave  
  8026ef:	c3                   	ret    

008026f0 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8026f0:	55                   	push   %ebp
  8026f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8026f3:	6a 00                	push   $0x0
  8026f5:	6a 00                	push   $0x0
  8026f7:	6a 00                	push   $0x0
  8026f9:	ff 75 0c             	pushl  0xc(%ebp)
  8026fc:	ff 75 08             	pushl  0x8(%ebp)
  8026ff:	6a 0b                	push   $0xb
  802701:	e8 e6 fe ff ff       	call   8025ec <syscall>
  802706:	83 c4 18             	add    $0x18,%esp
}
  802709:	c9                   	leave  
  80270a:	c3                   	ret    

0080270b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80270b:	55                   	push   %ebp
  80270c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80270e:	6a 00                	push   $0x0
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	6a 00                	push   $0x0
  802716:	6a 00                	push   $0x0
  802718:	6a 0c                	push   $0xc
  80271a:	e8 cd fe ff ff       	call   8025ec <syscall>
  80271f:	83 c4 18             	add    $0x18,%esp
}
  802722:	c9                   	leave  
  802723:	c3                   	ret    

00802724 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802724:	55                   	push   %ebp
  802725:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802727:	6a 00                	push   $0x0
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	6a 00                	push   $0x0
  80272f:	6a 00                	push   $0x0
  802731:	6a 0d                	push   $0xd
  802733:	e8 b4 fe ff ff       	call   8025ec <syscall>
  802738:	83 c4 18             	add    $0x18,%esp
}
  80273b:	c9                   	leave  
  80273c:	c3                   	ret    

0080273d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80273d:	55                   	push   %ebp
  80273e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802740:	6a 00                	push   $0x0
  802742:	6a 00                	push   $0x0
  802744:	6a 00                	push   $0x0
  802746:	6a 00                	push   $0x0
  802748:	6a 00                	push   $0x0
  80274a:	6a 0e                	push   $0xe
  80274c:	e8 9b fe ff ff       	call   8025ec <syscall>
  802751:	83 c4 18             	add    $0x18,%esp
}
  802754:	c9                   	leave  
  802755:	c3                   	ret    

00802756 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802756:	55                   	push   %ebp
  802757:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802759:	6a 00                	push   $0x0
  80275b:	6a 00                	push   $0x0
  80275d:	6a 00                	push   $0x0
  80275f:	6a 00                	push   $0x0
  802761:	6a 00                	push   $0x0
  802763:	6a 0f                	push   $0xf
  802765:	e8 82 fe ff ff       	call   8025ec <syscall>
  80276a:	83 c4 18             	add    $0x18,%esp
}
  80276d:	c9                   	leave  
  80276e:	c3                   	ret    

0080276f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80276f:	55                   	push   %ebp
  802770:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802772:	6a 00                	push   $0x0
  802774:	6a 00                	push   $0x0
  802776:	6a 00                	push   $0x0
  802778:	6a 00                	push   $0x0
  80277a:	ff 75 08             	pushl  0x8(%ebp)
  80277d:	6a 10                	push   $0x10
  80277f:	e8 68 fe ff ff       	call   8025ec <syscall>
  802784:	83 c4 18             	add    $0x18,%esp
}
  802787:	c9                   	leave  
  802788:	c3                   	ret    

00802789 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802789:	55                   	push   %ebp
  80278a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80278c:	6a 00                	push   $0x0
  80278e:	6a 00                	push   $0x0
  802790:	6a 00                	push   $0x0
  802792:	6a 00                	push   $0x0
  802794:	6a 00                	push   $0x0
  802796:	6a 11                	push   $0x11
  802798:	e8 4f fe ff ff       	call   8025ec <syscall>
  80279d:	83 c4 18             	add    $0x18,%esp
}
  8027a0:	90                   	nop
  8027a1:	c9                   	leave  
  8027a2:	c3                   	ret    

008027a3 <sys_cputc>:

void
sys_cputc(const char c)
{
  8027a3:	55                   	push   %ebp
  8027a4:	89 e5                	mov    %esp,%ebp
  8027a6:	83 ec 04             	sub    $0x4,%esp
  8027a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8027af:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027b3:	6a 00                	push   $0x0
  8027b5:	6a 00                	push   $0x0
  8027b7:	6a 00                	push   $0x0
  8027b9:	6a 00                	push   $0x0
  8027bb:	50                   	push   %eax
  8027bc:	6a 01                	push   $0x1
  8027be:	e8 29 fe ff ff       	call   8025ec <syscall>
  8027c3:	83 c4 18             	add    $0x18,%esp
}
  8027c6:	90                   	nop
  8027c7:	c9                   	leave  
  8027c8:	c3                   	ret    

008027c9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8027c9:	55                   	push   %ebp
  8027ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8027cc:	6a 00                	push   $0x0
  8027ce:	6a 00                	push   $0x0
  8027d0:	6a 00                	push   $0x0
  8027d2:	6a 00                	push   $0x0
  8027d4:	6a 00                	push   $0x0
  8027d6:	6a 14                	push   $0x14
  8027d8:	e8 0f fe ff ff       	call   8025ec <syscall>
  8027dd:	83 c4 18             	add    $0x18,%esp
}
  8027e0:	90                   	nop
  8027e1:	c9                   	leave  
  8027e2:	c3                   	ret    

008027e3 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8027e3:	55                   	push   %ebp
  8027e4:	89 e5                	mov    %esp,%ebp
  8027e6:	83 ec 04             	sub    $0x4,%esp
  8027e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ec:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8027ef:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027f2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8027f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f9:	6a 00                	push   $0x0
  8027fb:	51                   	push   %ecx
  8027fc:	52                   	push   %edx
  8027fd:	ff 75 0c             	pushl  0xc(%ebp)
  802800:	50                   	push   %eax
  802801:	6a 15                	push   $0x15
  802803:	e8 e4 fd ff ff       	call   8025ec <syscall>
  802808:	83 c4 18             	add    $0x18,%esp
}
  80280b:	c9                   	leave  
  80280c:	c3                   	ret    

0080280d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80280d:	55                   	push   %ebp
  80280e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802810:	8b 55 10             	mov    0x10(%ebp),%edx
  802813:	8b 45 0c             	mov    0xc(%ebp),%eax
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	52                   	push   %edx
  80281b:	50                   	push   %eax
  80281c:	ff 75 08             	pushl  0x8(%ebp)
  80281f:	6a 16                	push   $0x16
  802821:	e8 c6 fd ff ff       	call   8025ec <syscall>
  802826:	83 c4 18             	add    $0x18,%esp
}
  802829:	c9                   	leave  
  80282a:	c3                   	ret    

0080282b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80282b:	55                   	push   %ebp
  80282c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80282e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802831:	8b 45 08             	mov    0x8(%ebp),%eax
  802834:	6a 00                	push   $0x0
  802836:	6a 00                	push   $0x0
  802838:	6a 00                	push   $0x0
  80283a:	52                   	push   %edx
  80283b:	50                   	push   %eax
  80283c:	6a 17                	push   $0x17
  80283e:	e8 a9 fd ff ff       	call   8025ec <syscall>
  802843:	83 c4 18             	add    $0x18,%esp
}
  802846:	c9                   	leave  
  802847:	c3                   	ret    

00802848 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802848:	55                   	push   %ebp
  802849:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80284b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80284e:	8b 45 08             	mov    0x8(%ebp),%eax
  802851:	6a 00                	push   $0x0
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	52                   	push   %edx
  802858:	50                   	push   %eax
  802859:	6a 18                	push   $0x18
  80285b:	e8 8c fd ff ff       	call   8025ec <syscall>
  802860:	83 c4 18             	add    $0x18,%esp
}
  802863:	c9                   	leave  
  802864:	c3                   	ret    

00802865 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802865:	55                   	push   %ebp
  802866:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802868:	8b 45 08             	mov    0x8(%ebp),%eax
  80286b:	6a 00                	push   $0x0
  80286d:	ff 75 14             	pushl  0x14(%ebp)
  802870:	ff 75 10             	pushl  0x10(%ebp)
  802873:	ff 75 0c             	pushl  0xc(%ebp)
  802876:	50                   	push   %eax
  802877:	6a 19                	push   $0x19
  802879:	e8 6e fd ff ff       	call   8025ec <syscall>
  80287e:	83 c4 18             	add    $0x18,%esp
}
  802881:	c9                   	leave  
  802882:	c3                   	ret    

00802883 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802883:	55                   	push   %ebp
  802884:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802886:	8b 45 08             	mov    0x8(%ebp),%eax
  802889:	6a 00                	push   $0x0
  80288b:	6a 00                	push   $0x0
  80288d:	6a 00                	push   $0x0
  80288f:	6a 00                	push   $0x0
  802891:	50                   	push   %eax
  802892:	6a 1a                	push   $0x1a
  802894:	e8 53 fd ff ff       	call   8025ec <syscall>
  802899:	83 c4 18             	add    $0x18,%esp
}
  80289c:	90                   	nop
  80289d:	c9                   	leave  
  80289e:	c3                   	ret    

0080289f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80289f:	55                   	push   %ebp
  8028a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8028a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a5:	6a 00                	push   $0x0
  8028a7:	6a 00                	push   $0x0
  8028a9:	6a 00                	push   $0x0
  8028ab:	6a 00                	push   $0x0
  8028ad:	50                   	push   %eax
  8028ae:	6a 1b                	push   $0x1b
  8028b0:	e8 37 fd ff ff       	call   8025ec <syscall>
  8028b5:	83 c4 18             	add    $0x18,%esp
}
  8028b8:	c9                   	leave  
  8028b9:	c3                   	ret    

008028ba <sys_getenvid>:

int32 sys_getenvid(void)
{
  8028ba:	55                   	push   %ebp
  8028bb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8028bd:	6a 00                	push   $0x0
  8028bf:	6a 00                	push   $0x0
  8028c1:	6a 00                	push   $0x0
  8028c3:	6a 00                	push   $0x0
  8028c5:	6a 00                	push   $0x0
  8028c7:	6a 05                	push   $0x5
  8028c9:	e8 1e fd ff ff       	call   8025ec <syscall>
  8028ce:	83 c4 18             	add    $0x18,%esp
}
  8028d1:	c9                   	leave  
  8028d2:	c3                   	ret    

008028d3 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8028d3:	55                   	push   %ebp
  8028d4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8028d6:	6a 00                	push   $0x0
  8028d8:	6a 00                	push   $0x0
  8028da:	6a 00                	push   $0x0
  8028dc:	6a 00                	push   $0x0
  8028de:	6a 00                	push   $0x0
  8028e0:	6a 06                	push   $0x6
  8028e2:	e8 05 fd ff ff       	call   8025ec <syscall>
  8028e7:	83 c4 18             	add    $0x18,%esp
}
  8028ea:	c9                   	leave  
  8028eb:	c3                   	ret    

008028ec <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8028ec:	55                   	push   %ebp
  8028ed:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8028ef:	6a 00                	push   $0x0
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 00                	push   $0x0
  8028f7:	6a 00                	push   $0x0
  8028f9:	6a 07                	push   $0x7
  8028fb:	e8 ec fc ff ff       	call   8025ec <syscall>
  802900:	83 c4 18             	add    $0x18,%esp
}
  802903:	c9                   	leave  
  802904:	c3                   	ret    

00802905 <sys_exit_env>:


void sys_exit_env(void)
{
  802905:	55                   	push   %ebp
  802906:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802908:	6a 00                	push   $0x0
  80290a:	6a 00                	push   $0x0
  80290c:	6a 00                	push   $0x0
  80290e:	6a 00                	push   $0x0
  802910:	6a 00                	push   $0x0
  802912:	6a 1c                	push   $0x1c
  802914:	e8 d3 fc ff ff       	call   8025ec <syscall>
  802919:	83 c4 18             	add    $0x18,%esp
}
  80291c:	90                   	nop
  80291d:	c9                   	leave  
  80291e:	c3                   	ret    

0080291f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80291f:	55                   	push   %ebp
  802920:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802922:	6a 00                	push   $0x0
  802924:	6a 00                	push   $0x0
  802926:	ff 75 10             	pushl  0x10(%ebp)
  802929:	ff 75 0c             	pushl  0xc(%ebp)
  80292c:	ff 75 08             	pushl  0x8(%ebp)
  80292f:	6a 13                	push   $0x13
  802931:	e8 b6 fc ff ff       	call   8025ec <syscall>
  802936:	83 c4 18             	add    $0x18,%esp
	return ;
  802939:	90                   	nop
}
  80293a:	c9                   	leave  
  80293b:	c3                   	ret    

0080293c <sys_rcr2>:
uint32 sys_rcr2()
{
  80293c:	55                   	push   %ebp
  80293d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80293f:	6a 00                	push   $0x0
  802941:	6a 00                	push   $0x0
  802943:	6a 00                	push   $0x0
  802945:	6a 00                	push   $0x0
  802947:	6a 00                	push   $0x0
  802949:	6a 1e                	push   $0x1e
  80294b:	e8 9c fc ff ff       	call   8025ec <syscall>
  802950:	83 c4 18             	add    $0x18,%esp
}
  802953:	c9                   	leave  
  802954:	c3                   	ret    

00802955 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802955:	55                   	push   %ebp
  802956:	89 e5                	mov    %esp,%ebp
  802958:	83 ec 04             	sub    $0x4,%esp
  80295b:	8b 45 08             	mov    0x8(%ebp),%eax
  80295e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802961:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802965:	6a 00                	push   $0x0
  802967:	6a 00                	push   $0x0
  802969:	6a 00                	push   $0x0
  80296b:	6a 00                	push   $0x0
  80296d:	50                   	push   %eax
  80296e:	6a 1f                	push   $0x1f
  802970:	e8 77 fc ff ff       	call   8025ec <syscall>
  802975:	83 c4 18             	add    $0x18,%esp
	return ;
  802978:	90                   	nop
}
  802979:	c9                   	leave  
  80297a:	c3                   	ret    

0080297b <rsttst>:
void rsttst()
{
  80297b:	55                   	push   %ebp
  80297c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80297e:	6a 00                	push   $0x0
  802980:	6a 00                	push   $0x0
  802982:	6a 00                	push   $0x0
  802984:	6a 00                	push   $0x0
  802986:	6a 00                	push   $0x0
  802988:	6a 21                	push   $0x21
  80298a:	e8 5d fc ff ff       	call   8025ec <syscall>
  80298f:	83 c4 18             	add    $0x18,%esp
	return ;
  802992:	90                   	nop
}
  802993:	c9                   	leave  
  802994:	c3                   	ret    

00802995 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802995:	55                   	push   %ebp
  802996:	89 e5                	mov    %esp,%ebp
  802998:	83 ec 04             	sub    $0x4,%esp
  80299b:	8b 45 14             	mov    0x14(%ebp),%eax
  80299e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8029a1:	8b 55 18             	mov    0x18(%ebp),%edx
  8029a4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029a8:	52                   	push   %edx
  8029a9:	50                   	push   %eax
  8029aa:	ff 75 10             	pushl  0x10(%ebp)
  8029ad:	ff 75 0c             	pushl  0xc(%ebp)
  8029b0:	ff 75 08             	pushl  0x8(%ebp)
  8029b3:	6a 20                	push   $0x20
  8029b5:	e8 32 fc ff ff       	call   8025ec <syscall>
  8029ba:	83 c4 18             	add    $0x18,%esp
	return ;
  8029bd:	90                   	nop
}
  8029be:	c9                   	leave  
  8029bf:	c3                   	ret    

008029c0 <chktst>:
void chktst(uint32 n)
{
  8029c0:	55                   	push   %ebp
  8029c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8029c3:	6a 00                	push   $0x0
  8029c5:	6a 00                	push   $0x0
  8029c7:	6a 00                	push   $0x0
  8029c9:	6a 00                	push   $0x0
  8029cb:	ff 75 08             	pushl  0x8(%ebp)
  8029ce:	6a 22                	push   $0x22
  8029d0:	e8 17 fc ff ff       	call   8025ec <syscall>
  8029d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8029d8:	90                   	nop
}
  8029d9:	c9                   	leave  
  8029da:	c3                   	ret    

008029db <inctst>:

void inctst()
{
  8029db:	55                   	push   %ebp
  8029dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8029de:	6a 00                	push   $0x0
  8029e0:	6a 00                	push   $0x0
  8029e2:	6a 00                	push   $0x0
  8029e4:	6a 00                	push   $0x0
  8029e6:	6a 00                	push   $0x0
  8029e8:	6a 23                	push   $0x23
  8029ea:	e8 fd fb ff ff       	call   8025ec <syscall>
  8029ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8029f2:	90                   	nop
}
  8029f3:	c9                   	leave  
  8029f4:	c3                   	ret    

008029f5 <gettst>:
uint32 gettst()
{
  8029f5:	55                   	push   %ebp
  8029f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8029f8:	6a 00                	push   $0x0
  8029fa:	6a 00                	push   $0x0
  8029fc:	6a 00                	push   $0x0
  8029fe:	6a 00                	push   $0x0
  802a00:	6a 00                	push   $0x0
  802a02:	6a 24                	push   $0x24
  802a04:	e8 e3 fb ff ff       	call   8025ec <syscall>
  802a09:	83 c4 18             	add    $0x18,%esp
}
  802a0c:	c9                   	leave  
  802a0d:	c3                   	ret    

00802a0e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802a0e:	55                   	push   %ebp
  802a0f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802a11:	6a 00                	push   $0x0
  802a13:	6a 00                	push   $0x0
  802a15:	6a 00                	push   $0x0
  802a17:	6a 00                	push   $0x0
  802a19:	6a 00                	push   $0x0
  802a1b:	6a 25                	push   $0x25
  802a1d:	e8 ca fb ff ff       	call   8025ec <syscall>
  802a22:	83 c4 18             	add    $0x18,%esp
  802a25:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802a2a:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802a2f:	c9                   	leave  
  802a30:	c3                   	ret    

00802a31 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802a31:	55                   	push   %ebp
  802a32:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802a34:	8b 45 08             	mov    0x8(%ebp),%eax
  802a37:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802a3c:	6a 00                	push   $0x0
  802a3e:	6a 00                	push   $0x0
  802a40:	6a 00                	push   $0x0
  802a42:	6a 00                	push   $0x0
  802a44:	ff 75 08             	pushl  0x8(%ebp)
  802a47:	6a 26                	push   $0x26
  802a49:	e8 9e fb ff ff       	call   8025ec <syscall>
  802a4e:	83 c4 18             	add    $0x18,%esp
	return ;
  802a51:	90                   	nop
}
  802a52:	c9                   	leave  
  802a53:	c3                   	ret    

00802a54 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802a54:	55                   	push   %ebp
  802a55:	89 e5                	mov    %esp,%ebp
  802a57:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802a58:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a5b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a5e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a61:	8b 45 08             	mov    0x8(%ebp),%eax
  802a64:	6a 00                	push   $0x0
  802a66:	53                   	push   %ebx
  802a67:	51                   	push   %ecx
  802a68:	52                   	push   %edx
  802a69:	50                   	push   %eax
  802a6a:	6a 27                	push   $0x27
  802a6c:	e8 7b fb ff ff       	call   8025ec <syscall>
  802a71:	83 c4 18             	add    $0x18,%esp
}
  802a74:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802a77:	c9                   	leave  
  802a78:	c3                   	ret    

00802a79 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802a79:	55                   	push   %ebp
  802a7a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802a7c:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a82:	6a 00                	push   $0x0
  802a84:	6a 00                	push   $0x0
  802a86:	6a 00                	push   $0x0
  802a88:	52                   	push   %edx
  802a89:	50                   	push   %eax
  802a8a:	6a 28                	push   $0x28
  802a8c:	e8 5b fb ff ff       	call   8025ec <syscall>
  802a91:	83 c4 18             	add    $0x18,%esp
}
  802a94:	c9                   	leave  
  802a95:	c3                   	ret    

00802a96 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802a96:	55                   	push   %ebp
  802a97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802a99:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802a9c:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa2:	6a 00                	push   $0x0
  802aa4:	51                   	push   %ecx
  802aa5:	ff 75 10             	pushl  0x10(%ebp)
  802aa8:	52                   	push   %edx
  802aa9:	50                   	push   %eax
  802aaa:	6a 29                	push   $0x29
  802aac:	e8 3b fb ff ff       	call   8025ec <syscall>
  802ab1:	83 c4 18             	add    $0x18,%esp
}
  802ab4:	c9                   	leave  
  802ab5:	c3                   	ret    

00802ab6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802ab6:	55                   	push   %ebp
  802ab7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802ab9:	6a 00                	push   $0x0
  802abb:	6a 00                	push   $0x0
  802abd:	ff 75 10             	pushl  0x10(%ebp)
  802ac0:	ff 75 0c             	pushl  0xc(%ebp)
  802ac3:	ff 75 08             	pushl  0x8(%ebp)
  802ac6:	6a 12                	push   $0x12
  802ac8:	e8 1f fb ff ff       	call   8025ec <syscall>
  802acd:	83 c4 18             	add    $0x18,%esp
	return ;
  802ad0:	90                   	nop
}
  802ad1:	c9                   	leave  
  802ad2:	c3                   	ret    

00802ad3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802ad3:	55                   	push   %ebp
  802ad4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802ad6:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ad9:	8b 45 08             	mov    0x8(%ebp),%eax
  802adc:	6a 00                	push   $0x0
  802ade:	6a 00                	push   $0x0
  802ae0:	6a 00                	push   $0x0
  802ae2:	52                   	push   %edx
  802ae3:	50                   	push   %eax
  802ae4:	6a 2a                	push   $0x2a
  802ae6:	e8 01 fb ff ff       	call   8025ec <syscall>
  802aeb:	83 c4 18             	add    $0x18,%esp
	return;
  802aee:	90                   	nop
}
  802aef:	c9                   	leave  
  802af0:	c3                   	ret    

00802af1 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802af1:	55                   	push   %ebp
  802af2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802af4:	6a 00                	push   $0x0
  802af6:	6a 00                	push   $0x0
  802af8:	6a 00                	push   $0x0
  802afa:	6a 00                	push   $0x0
  802afc:	6a 00                	push   $0x0
  802afe:	6a 2b                	push   $0x2b
  802b00:	e8 e7 fa ff ff       	call   8025ec <syscall>
  802b05:	83 c4 18             	add    $0x18,%esp
}
  802b08:	c9                   	leave  
  802b09:	c3                   	ret    

00802b0a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802b0a:	55                   	push   %ebp
  802b0b:	89 e5                	mov    %esp,%ebp
  802b0d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802b10:	83 ec 04             	sub    $0x4,%esp
  802b13:	68 a0 3f 80 00       	push   $0x803fa0
  802b18:	68 0a 01 00 00       	push   $0x10a
  802b1d:	68 b0 3f 80 00       	push   $0x803fb0
  802b22:	e8 63 07 00 00       	call   80328a <_panic>

00802b27 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802b27:	55                   	push   %ebp
  802b28:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802b2a:	6a 00                	push   $0x0
  802b2c:	6a 00                	push   $0x0
  802b2e:	6a 00                	push   $0x0
  802b30:	ff 75 0c             	pushl  0xc(%ebp)
  802b33:	ff 75 08             	pushl  0x8(%ebp)
  802b36:	6a 33                	push   $0x33
  802b38:	e8 af fa ff ff       	call   8025ec <syscall>
  802b3d:	83 c4 18             	add    $0x18,%esp
	return;
  802b40:	90                   	nop
}
  802b41:	c9                   	leave  
  802b42:	c3                   	ret    

00802b43 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802b43:	55                   	push   %ebp
  802b44:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802b46:	6a 00                	push   $0x0
  802b48:	6a 00                	push   $0x0
  802b4a:	6a 00                	push   $0x0
  802b4c:	ff 75 0c             	pushl  0xc(%ebp)
  802b4f:	ff 75 08             	pushl  0x8(%ebp)
  802b52:	6a 34                	push   $0x34
  802b54:	e8 93 fa ff ff       	call   8025ec <syscall>
  802b59:	83 c4 18             	add    $0x18,%esp
	return ;
  802b5c:	90                   	nop
}
  802b5d:	c9                   	leave  
  802b5e:	c3                   	ret    

00802b5f <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802b5f:	55                   	push   %ebp
  802b60:	89 e5                	mov    %esp,%ebp
  802b62:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b65:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802b6c:	eb 36                	jmp    802ba4 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802b6e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b71:	c1 e0 04             	shl    $0x4,%eax
  802b74:	05 60 50 80 00       	add    $0x805060,%eax
  802b79:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802b7f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b82:	c1 e0 04             	shl    $0x4,%eax
  802b85:	05 64 50 80 00       	add    $0x805064,%eax
  802b8a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802b90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b93:	c1 e0 04             	shl    $0x4,%eax
  802b96:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b9b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802ba1:	ff 45 fc             	incl   -0x4(%ebp)
  802ba4:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802ba8:	7e c4                	jle    802b6e <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802baa:	90                   	nop
  802bab:	c9                   	leave  
  802bac:	c3                   	ret    

00802bad <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802bad:	55                   	push   %ebp
  802bae:	89 e5                	mov    %esp,%ebp
  802bb0:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802bb3:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802bba:	eb 24                	jmp    802be0 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802bbc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bbf:	c1 e0 04             	shl    $0x4,%eax
  802bc2:	05 6c 50 80 00       	add    $0x80506c,%eax
  802bc7:	8b 00                	mov    (%eax),%eax
  802bc9:	83 ec 04             	sub    $0x4,%esp
  802bcc:	50                   	push   %eax
  802bcd:	ff 75 f4             	pushl  -0xc(%ebp)
  802bd0:	68 c0 3f 80 00       	push   $0x803fc0
  802bd5:	e8 9c e1 ff ff       	call   800d76 <cprintf>
  802bda:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802bdd:	ff 45 f4             	incl   -0xc(%ebp)
  802be0:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802be4:	7e d6                	jle    802bbc <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802be6:	90                   	nop
  802be7:	c9                   	leave  
  802be8:	c3                   	ret    

00802be9 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802be9:	55                   	push   %ebp
  802bea:	89 e5                	mov    %esp,%ebp
  802bec:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802bef:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bf3:	75 07                	jne    802bfc <get_block_size+0x13>
			return 0;
  802bf5:	b8 00 00 00 00       	mov    $0x0,%eax
  802bfa:	eb 1c                	jmp    802c18 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802bfc:	8b 45 08             	mov    0x8(%ebp),%eax
  802bff:	83 e8 0a             	sub    $0xa,%eax
  802c02:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802c05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c08:	8a 00                	mov    (%eax),%al
  802c0a:	0f b6 c0             	movzbl %al,%eax
  802c0d:	ba 01 00 00 00       	mov    $0x1,%edx
  802c12:	88 c1                	mov    %al,%cl
  802c14:	d3 e2                	shl    %cl,%edx
  802c16:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802c18:	c9                   	leave  
  802c19:	c3                   	ret    

00802c1a <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802c1a:	55                   	push   %ebp
  802c1b:	89 e5                	mov    %esp,%ebp
  802c1d:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802c20:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c24:	75 0a                	jne    802c30 <alloc_block+0x16>
			return NULL;
  802c26:	b8 00 00 00 00       	mov    $0x0,%eax
  802c2b:	e9 b7 02 00 00       	jmp    802ee7 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802c30:	8b 45 08             	mov    0x8(%ebp),%eax
  802c33:	83 c0 0a             	add    $0xa,%eax
  802c36:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802c39:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802c40:	eb 03                	jmp    802c45 <alloc_block+0x2b>
		{
			target_level++;
  802c42:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802c45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c48:	ba 01 00 00 00       	mov    $0x1,%edx
  802c4d:	88 c1                	mov    %al,%cl
  802c4f:	d3 e2                	shl    %cl,%edx
  802c51:	89 d0                	mov    %edx,%eax
  802c53:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c56:	72 ea                	jb     802c42 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  802c58:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c5c:	7e 0a                	jle    802c68 <alloc_block+0x4e>
			return NULL;
  802c5e:	b8 00 00 00 00       	mov    $0x0,%eax
  802c63:	e9 7f 02 00 00       	jmp    802ee7 <alloc_block+0x2cd>

		int current_level = target_level;
  802c68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c6b:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802c6e:	eb 03                	jmp    802c73 <alloc_block+0x59>
		{
			current_level++;
  802c70:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802c73:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c77:	7f 11                	jg     802c8a <alloc_block+0x70>
  802c79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c7c:	c1 e0 04             	shl    $0x4,%eax
  802c7f:	05 60 50 80 00       	add    $0x805060,%eax
  802c84:	8b 00                	mov    (%eax),%eax
  802c86:	85 c0                	test   %eax,%eax
  802c88:	74 e6                	je     802c70 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802c8a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c8e:	0f 8e 94 00 00 00    	jle    802d28 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802c94:	e8 09 f2 ff ff       	call   801ea2 <create_buddy_space>
  802c99:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802c9c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ca0:	75 0a                	jne    802cac <alloc_block+0x92>
				return NULL;
  802ca2:	b8 00 00 00 00       	mov    $0x0,%eax
  802ca7:	e9 3b 02 00 00       	jmp    802ee7 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802cac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802caf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802cb2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cb5:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802cb8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cbb:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802cbf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802cc3:	75 14                	jne    802cd9 <alloc_block+0xbf>
  802cc5:	83 ec 04             	sub    $0x4,%esp
  802cc8:	68 d0 3f 80 00       	push   $0x803fd0
  802ccd:	6a 5b                	push   $0x5b
  802ccf:	68 f3 3f 80 00       	push   $0x803ff3
  802cd4:	e8 b1 05 00 00       	call   80328a <_panic>
  802cd9:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802cdf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ce2:	89 50 02             	mov    %edx,0x2(%eax)
  802ce5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ce8:	8b 40 02             	mov    0x2(%eax),%eax
  802ceb:	85 c0                	test   %eax,%eax
  802ced:	74 0d                	je     802cfc <alloc_block+0xe2>
  802cef:	a1 10 51 80 00       	mov    0x805110,%eax
  802cf4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802cf7:	89 50 06             	mov    %edx,0x6(%eax)
  802cfa:	eb 08                	jmp    802d04 <alloc_block+0xea>
  802cfc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cff:	a3 14 51 80 00       	mov    %eax,0x805114
  802d04:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d07:	a3 10 51 80 00       	mov    %eax,0x805110
  802d0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d0f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d16:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802d1b:	40                   	inc    %eax
  802d1c:	a3 1c 51 80 00       	mov    %eax,0x80511c
			current_level = BUDDY_UPPER_LEVEL;
  802d21:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802d28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d2b:	c1 e0 04             	shl    $0x4,%eax
  802d2e:	05 60 50 80 00       	add    $0x805060,%eax
  802d33:	8b 00                	mov    (%eax),%eax
  802d35:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802d38:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802d3c:	75 14                	jne    802d52 <alloc_block+0x138>
  802d3e:	83 ec 04             	sub    $0x4,%esp
  802d41:	68 0b 40 80 00       	push   $0x80400b
  802d46:	6a 60                	push   $0x60
  802d48:	68 f3 3f 80 00       	push   $0x803ff3
  802d4d:	e8 38 05 00 00       	call   80328a <_panic>
  802d52:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d55:	8b 40 02             	mov    0x2(%eax),%eax
  802d58:	85 c0                	test   %eax,%eax
  802d5a:	74 11                	je     802d6d <alloc_block+0x153>
  802d5c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d5f:	8b 40 02             	mov    0x2(%eax),%eax
  802d62:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d65:	8b 52 06             	mov    0x6(%edx),%edx
  802d68:	89 50 06             	mov    %edx,0x6(%eax)
  802d6b:	eb 14                	jmp    802d81 <alloc_block+0x167>
  802d6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d70:	8b 40 06             	mov    0x6(%eax),%eax
  802d73:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d76:	c1 e2 04             	shl    $0x4,%edx
  802d79:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802d7f:	89 02                	mov    %eax,(%edx)
  802d81:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d84:	8b 40 06             	mov    0x6(%eax),%eax
  802d87:	85 c0                	test   %eax,%eax
  802d89:	74 11                	je     802d9c <alloc_block+0x182>
  802d8b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d8e:	8b 40 06             	mov    0x6(%eax),%eax
  802d91:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d94:	8b 52 02             	mov    0x2(%edx),%edx
  802d97:	89 50 02             	mov    %edx,0x2(%eax)
  802d9a:	eb 14                	jmp    802db0 <alloc_block+0x196>
  802d9c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d9f:	8b 40 02             	mov    0x2(%eax),%eax
  802da2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802da5:	c1 e2 04             	shl    $0x4,%edx
  802da8:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802dae:	89 02                	mov    %eax,(%edx)
  802db0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802db3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dbd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dc7:	c1 e0 04             	shl    $0x4,%eax
  802dca:	05 6c 50 80 00       	add    $0x80506c,%eax
  802dcf:	8b 00                	mov    (%eax),%eax
  802dd1:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dd4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dd7:	c1 e0 04             	shl    $0x4,%eax
  802dda:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ddf:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802de1:	e9 de 00 00 00       	jmp    802ec4 <alloc_block+0x2aa>
		{
			current_level--;
  802de6:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802de9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dec:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802def:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802df2:	ba 01 00 00 00       	mov    $0x1,%edx
  802df7:	88 c1                	mov    %al,%cl
  802df9:	d3 e2                	shl    %cl,%edx
  802dfb:	89 d0                	mov    %edx,%eax
  802dfd:	89 c2                	mov    %eax,%edx
  802dff:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802e02:	01 d0                	add    %edx,%eax
  802e04:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802e07:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802e0a:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802e0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e10:	88 c2                	mov    %al,%dl
  802e12:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e15:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802e17:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e1a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802e1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e21:	88 c2                	mov    %al,%dl
  802e23:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e26:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802e28:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e2b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802e2f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802e33:	75 14                	jne    802e49 <alloc_block+0x22f>
  802e35:	83 ec 04             	sub    $0x4,%esp
  802e38:	68 d0 3f 80 00       	push   $0x803fd0
  802e3d:	6a 70                	push   $0x70
  802e3f:	68 f3 3f 80 00       	push   $0x803ff3
  802e44:	e8 41 04 00 00       	call   80328a <_panic>
  802e49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e4c:	c1 e0 04             	shl    $0x4,%eax
  802e4f:	05 60 50 80 00       	add    $0x805060,%eax
  802e54:	8b 10                	mov    (%eax),%edx
  802e56:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e59:	89 50 02             	mov    %edx,0x2(%eax)
  802e5c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e5f:	8b 40 02             	mov    0x2(%eax),%eax
  802e62:	85 c0                	test   %eax,%eax
  802e64:	74 15                	je     802e7b <alloc_block+0x261>
  802e66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e69:	c1 e0 04             	shl    $0x4,%eax
  802e6c:	05 60 50 80 00       	add    $0x805060,%eax
  802e71:	8b 00                	mov    (%eax),%eax
  802e73:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e76:	89 50 06             	mov    %edx,0x6(%eax)
  802e79:	eb 11                	jmp    802e8c <alloc_block+0x272>
  802e7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e7e:	c1 e0 04             	shl    $0x4,%eax
  802e81:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802e87:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e8a:	89 02                	mov    %eax,(%edx)
  802e8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e8f:	c1 e0 04             	shl    $0x4,%eax
  802e92:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e98:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e9b:	89 02                	mov    %eax,(%edx)
  802e9d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ea0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ea7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eaa:	c1 e0 04             	shl    $0x4,%eax
  802ead:	05 6c 50 80 00       	add    $0x80506c,%eax
  802eb2:	8b 00                	mov    (%eax),%eax
  802eb4:	8d 50 01             	lea    0x1(%eax),%edx
  802eb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eba:	c1 e0 04             	shl    $0x4,%eax
  802ebd:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ec2:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802ec4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802eca:	0f 8f 16 ff ff ff    	jg     802de6 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802ed0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed3:	88 c2                	mov    %al,%dl
  802ed5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ed8:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802eda:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802edd:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802ee1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ee4:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802ee7:	c9                   	leave  
  802ee8:	c3                   	ret    

00802ee9 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ee9:	55                   	push   %ebp
  802eea:	89 e5                	mov    %esp,%ebp
  802eec:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802eef:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ef3:	0f 84 6e 03 00 00    	je     803267 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  802efc:	83 e8 0a             	sub    $0xa,%eax
  802eff:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802f02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f05:	8a 40 01             	mov    0x1(%eax),%al
  802f08:	84 c0                	test   %al,%al
  802f0a:	0f 85 5a 03 00 00    	jne    80326a <free_block+0x381>
			return;

		int current_level = block->level;
  802f10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f13:	8a 00                	mov    (%eax),%al
  802f15:	0f b6 c0             	movzbl %al,%eax
  802f18:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802f1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f1e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802f22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f25:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802f28:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f2b:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802f2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f31:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802f36:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802f39:	e9 34 01 00 00       	jmp    803072 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802f3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f41:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802f44:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802f47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4a:	ba 01 00 00 00       	mov    $0x1,%edx
  802f4f:	88 c1                	mov    %al,%cl
  802f51:	d3 e2                	shl    %cl,%edx
  802f53:	89 d0                	mov    %edx,%eax
  802f55:	33 45 e0             	xor    -0x20(%ebp),%eax
  802f58:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802f5b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f5e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802f61:	01 d0                	add    %edx,%eax
  802f63:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802f66:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f69:	05 00 10 00 00       	add    $0x1000,%eax
  802f6e:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802f71:	0f 86 07 01 00 00    	jbe    80307e <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802f77:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f7a:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802f7d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f80:	8a 40 01             	mov    0x1(%eax),%al
  802f83:	84 c0                	test   %al,%al
  802f85:	0f 84 f4 00 00 00    	je     80307f <free_block+0x196>
  802f8b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f8e:	8a 00                	mov    (%eax),%al
  802f90:	0f b6 c0             	movzbl %al,%eax
  802f93:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f96:	0f 85 e3 00 00 00    	jne    80307f <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802f9c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802fa0:	75 17                	jne    802fb9 <free_block+0xd0>
  802fa2:	83 ec 04             	sub    $0x4,%esp
  802fa5:	68 0b 40 80 00       	push   $0x80400b
  802faa:	68 9f 00 00 00       	push   $0x9f
  802faf:	68 f3 3f 80 00       	push   $0x803ff3
  802fb4:	e8 d1 02 00 00       	call   80328a <_panic>
  802fb9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fbc:	8b 40 02             	mov    0x2(%eax),%eax
  802fbf:	85 c0                	test   %eax,%eax
  802fc1:	74 11                	je     802fd4 <free_block+0xeb>
  802fc3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fc6:	8b 40 02             	mov    0x2(%eax),%eax
  802fc9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802fcc:	8b 52 06             	mov    0x6(%edx),%edx
  802fcf:	89 50 06             	mov    %edx,0x6(%eax)
  802fd2:	eb 14                	jmp    802fe8 <free_block+0xff>
  802fd4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802fd7:	8b 40 06             	mov    0x6(%eax),%eax
  802fda:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fdd:	c1 e2 04             	shl    $0x4,%edx
  802fe0:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802fe6:	89 02                	mov    %eax,(%edx)
  802fe8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802feb:	8b 40 06             	mov    0x6(%eax),%eax
  802fee:	85 c0                	test   %eax,%eax
  802ff0:	74 11                	je     803003 <free_block+0x11a>
  802ff2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ff5:	8b 40 06             	mov    0x6(%eax),%eax
  802ff8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ffb:	8b 52 02             	mov    0x2(%edx),%edx
  802ffe:	89 50 02             	mov    %edx,0x2(%eax)
  803001:	eb 14                	jmp    803017 <free_block+0x12e>
  803003:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803006:	8b 40 02             	mov    0x2(%eax),%eax
  803009:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80300c:	c1 e2 04             	shl    $0x4,%edx
  80300f:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803015:	89 02                	mov    %eax,(%edx)
  803017:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80301a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803021:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803024:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80302b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302e:	c1 e0 04             	shl    $0x4,%eax
  803031:	05 6c 50 80 00       	add    $0x80506c,%eax
  803036:	8b 00                	mov    (%eax),%eax
  803038:	8d 50 ff             	lea    -0x1(%eax),%edx
  80303b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80303e:	c1 e0 04             	shl    $0x4,%eax
  803041:	05 6c 50 80 00       	add    $0x80506c,%eax
  803046:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  803048:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80304b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80304e:	39 c2                	cmp    %eax,%edx
  803050:	73 06                	jae    803058 <free_block+0x16f>
				{
					block = buddy;
  803052:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803055:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  803058:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  80305b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80305e:	88 c2                	mov    %al,%dl
  803060:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803063:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  803065:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803068:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  80306c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80306f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  803072:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  803076:	0f 8e c2 fe ff ff    	jle    802f3e <free_block+0x55>
  80307c:	eb 01                	jmp    80307f <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80307e:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  80307f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803083:	0f 85 44 01 00 00    	jne    8031cd <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  803089:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80308c:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80308f:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803092:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803095:	80 f4 08             	xor    $0x8,%ah
  803098:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80309b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80309e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030a1:	01 d0                	add    %edx,%eax
  8030a3:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8030a6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030a9:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8030ac:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030af:	8a 40 01             	mov    0x1(%eax),%al
  8030b2:	84 c0                	test   %al,%al
  8030b4:	0f 84 a9 00 00 00    	je     803163 <free_block+0x27a>
  8030ba:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030bd:	8a 00                	mov    (%eax),%al
  8030bf:	3c 0b                	cmp    $0xb,%al
  8030c1:	0f 85 9c 00 00 00    	jne    803163 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8030c7:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8030cb:	75 17                	jne    8030e4 <free_block+0x1fb>
  8030cd:	83 ec 04             	sub    $0x4,%esp
  8030d0:	68 0b 40 80 00       	push   $0x80400b
  8030d5:	68 bb 00 00 00       	push   $0xbb
  8030da:	68 f3 3f 80 00       	push   $0x803ff3
  8030df:	e8 a6 01 00 00       	call   80328a <_panic>
  8030e4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030e7:	8b 40 02             	mov    0x2(%eax),%eax
  8030ea:	85 c0                	test   %eax,%eax
  8030ec:	74 11                	je     8030ff <free_block+0x216>
  8030ee:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030f1:	8b 40 02             	mov    0x2(%eax),%eax
  8030f4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8030f7:	8b 52 06             	mov    0x6(%edx),%edx
  8030fa:	89 50 06             	mov    %edx,0x6(%eax)
  8030fd:	eb 0b                	jmp    80310a <free_block+0x221>
  8030ff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803102:	8b 40 06             	mov    0x6(%eax),%eax
  803105:	a3 14 51 80 00       	mov    %eax,0x805114
  80310a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80310d:	8b 40 06             	mov    0x6(%eax),%eax
  803110:	85 c0                	test   %eax,%eax
  803112:	74 11                	je     803125 <free_block+0x23c>
  803114:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803117:	8b 40 06             	mov    0x6(%eax),%eax
  80311a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80311d:	8b 52 02             	mov    0x2(%edx),%edx
  803120:	89 50 02             	mov    %edx,0x2(%eax)
  803123:	eb 0b                	jmp    803130 <free_block+0x247>
  803125:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803128:	8b 40 02             	mov    0x2(%eax),%eax
  80312b:	a3 10 51 80 00       	mov    %eax,0x805110
  803130:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803133:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80313a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80313d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803144:	a1 1c 51 80 00       	mov    0x80511c,%eax
  803149:	48                   	dec    %eax
  80314a:	a3 1c 51 80 00       	mov    %eax,0x80511c
				delete_buddy_space((void *)page_start_va);
  80314f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803152:	83 ec 0c             	sub    $0xc,%esp
  803155:	50                   	push   %eax
  803156:	e8 11 ee ff ff       	call   801f6c <delete_buddy_space>
  80315b:	83 c4 10             	add    $0x10,%esp
  80315e:	e9 08 01 00 00       	jmp    80326b <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  803163:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803167:	75 17                	jne    803180 <free_block+0x297>
  803169:	83 ec 04             	sub    $0x4,%esp
  80316c:	68 2c 40 80 00       	push   $0x80402c
  803171:	68 c0 00 00 00       	push   $0xc0
  803176:	68 f3 3f 80 00       	push   $0x803ff3
  80317b:	e8 0a 01 00 00       	call   80328a <_panic>
  803180:	8b 15 14 51 80 00    	mov    0x805114,%edx
  803186:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803189:	89 50 06             	mov    %edx,0x6(%eax)
  80318c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80318f:	8b 40 06             	mov    0x6(%eax),%eax
  803192:	85 c0                	test   %eax,%eax
  803194:	74 0d                	je     8031a3 <free_block+0x2ba>
  803196:	a1 14 51 80 00       	mov    0x805114,%eax
  80319b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80319e:	89 50 02             	mov    %edx,0x2(%eax)
  8031a1:	eb 08                	jmp    8031ab <free_block+0x2c2>
  8031a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a6:	a3 10 51 80 00       	mov    %eax,0x805110
  8031ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ae:	a3 14 51 80 00       	mov    %eax,0x805114
  8031b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031b6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8031bd:	a1 1c 51 80 00       	mov    0x80511c,%eax
  8031c2:	40                   	inc    %eax
  8031c3:	a3 1c 51 80 00       	mov    %eax,0x80511c
  8031c8:	e9 9e 00 00 00       	jmp    80326b <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8031cd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8031d1:	75 17                	jne    8031ea <free_block+0x301>
  8031d3:	83 ec 04             	sub    $0x4,%esp
  8031d6:	68 2c 40 80 00       	push   $0x80402c
  8031db:	68 c5 00 00 00       	push   $0xc5
  8031e0:	68 f3 3f 80 00       	push   $0x803ff3
  8031e5:	e8 a0 00 00 00       	call   80328a <_panic>
  8031ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ed:	c1 e0 04             	shl    $0x4,%eax
  8031f0:	05 64 50 80 00       	add    $0x805064,%eax
  8031f5:	8b 10                	mov    (%eax),%edx
  8031f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031fa:	89 50 06             	mov    %edx,0x6(%eax)
  8031fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803200:	8b 40 06             	mov    0x6(%eax),%eax
  803203:	85 c0                	test   %eax,%eax
  803205:	74 15                	je     80321c <free_block+0x333>
  803207:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80320a:	c1 e0 04             	shl    $0x4,%eax
  80320d:	05 64 50 80 00       	add    $0x805064,%eax
  803212:	8b 00                	mov    (%eax),%eax
  803214:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803217:	89 50 02             	mov    %edx,0x2(%eax)
  80321a:	eb 11                	jmp    80322d <free_block+0x344>
  80321c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80321f:	c1 e0 04             	shl    $0x4,%eax
  803222:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803228:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80322b:	89 02                	mov    %eax,(%edx)
  80322d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803230:	c1 e0 04             	shl    $0x4,%eax
  803233:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803239:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80323c:	89 02                	mov    %eax,(%edx)
  80323e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803241:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803248:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80324b:	c1 e0 04             	shl    $0x4,%eax
  80324e:	05 6c 50 80 00       	add    $0x80506c,%eax
  803253:	8b 00                	mov    (%eax),%eax
  803255:	8d 50 01             	lea    0x1(%eax),%edx
  803258:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80325b:	c1 e0 04             	shl    $0x4,%eax
  80325e:	05 6c 50 80 00       	add    $0x80506c,%eax
  803263:	89 10                	mov    %edx,(%eax)
  803265:	eb 04                	jmp    80326b <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  803267:	90                   	nop
  803268:	eb 01                	jmp    80326b <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  80326a:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  80326b:	c9                   	leave  
  80326c:	c3                   	ret    

0080326d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80326d:	55                   	push   %ebp
  80326e:	89 e5                	mov    %esp,%ebp
  803270:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803273:	83 ec 04             	sub    $0x4,%esp
  803276:	68 50 40 80 00       	push   $0x804050
  80327b:	68 d6 00 00 00       	push   $0xd6
  803280:	68 f3 3f 80 00       	push   $0x803ff3
  803285:	e8 00 00 00 00       	call   80328a <_panic>

0080328a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80328a:	55                   	push   %ebp
  80328b:	89 e5                	mov    %esp,%ebp
  80328d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803290:	8d 45 10             	lea    0x10(%ebp),%eax
  803293:	83 c0 04             	add    $0x4,%eax
  803296:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  803299:	a1 48 51 90 00       	mov    0x905148,%eax
  80329e:	85 c0                	test   %eax,%eax
  8032a0:	74 16                	je     8032b8 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8032a2:	a1 48 51 90 00       	mov    0x905148,%eax
  8032a7:	83 ec 08             	sub    $0x8,%esp
  8032aa:	50                   	push   %eax
  8032ab:	68 74 40 80 00       	push   $0x804074
  8032b0:	e8 c1 da ff ff       	call   800d76 <cprintf>
  8032b5:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8032b8:	a1 04 50 80 00       	mov    0x805004,%eax
  8032bd:	83 ec 0c             	sub    $0xc,%esp
  8032c0:	ff 75 0c             	pushl  0xc(%ebp)
  8032c3:	ff 75 08             	pushl  0x8(%ebp)
  8032c6:	50                   	push   %eax
  8032c7:	68 7c 40 80 00       	push   $0x80407c
  8032cc:	6a 74                	push   $0x74
  8032ce:	e8 d0 da ff ff       	call   800da3 <cprintf_colored>
  8032d3:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8032d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8032d9:	83 ec 08             	sub    $0x8,%esp
  8032dc:	ff 75 f4             	pushl  -0xc(%ebp)
  8032df:	50                   	push   %eax
  8032e0:	e8 22 da ff ff       	call   800d07 <vcprintf>
  8032e5:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8032e8:	83 ec 08             	sub    $0x8,%esp
  8032eb:	6a 00                	push   $0x0
  8032ed:	68 a4 40 80 00       	push   $0x8040a4
  8032f2:	e8 10 da ff ff       	call   800d07 <vcprintf>
  8032f7:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8032fa:	e8 89 d9 ff ff       	call   800c88 <exit>

	// should not return here
	while (1) ;
  8032ff:	eb fe                	jmp    8032ff <_panic+0x75>

00803301 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  803301:	55                   	push   %ebp
  803302:	89 e5                	mov    %esp,%ebp
  803304:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803307:	a1 20 50 80 00       	mov    0x805020,%eax
  80330c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803312:	8b 45 0c             	mov    0xc(%ebp),%eax
  803315:	39 c2                	cmp    %eax,%edx
  803317:	74 14                	je     80332d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803319:	83 ec 04             	sub    $0x4,%esp
  80331c:	68 a8 40 80 00       	push   $0x8040a8
  803321:	6a 26                	push   $0x26
  803323:	68 f4 40 80 00       	push   $0x8040f4
  803328:	e8 5d ff ff ff       	call   80328a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80332d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  803334:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80333b:	e9 c5 00 00 00       	jmp    803405 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  803340:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803343:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80334a:	8b 45 08             	mov    0x8(%ebp),%eax
  80334d:	01 d0                	add    %edx,%eax
  80334f:	8b 00                	mov    (%eax),%eax
  803351:	85 c0                	test   %eax,%eax
  803353:	75 08                	jne    80335d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803355:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803358:	e9 a5 00 00 00       	jmp    803402 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80335d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803364:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80336b:	eb 69                	jmp    8033d6 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80336d:	a1 20 50 80 00       	mov    0x805020,%eax
  803372:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803378:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80337b:	89 d0                	mov    %edx,%eax
  80337d:	01 c0                	add    %eax,%eax
  80337f:	01 d0                	add    %edx,%eax
  803381:	c1 e0 03             	shl    $0x3,%eax
  803384:	01 c8                	add    %ecx,%eax
  803386:	8a 40 04             	mov    0x4(%eax),%al
  803389:	84 c0                	test   %al,%al
  80338b:	75 46                	jne    8033d3 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80338d:	a1 20 50 80 00       	mov    0x805020,%eax
  803392:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803398:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80339b:	89 d0                	mov    %edx,%eax
  80339d:	01 c0                	add    %eax,%eax
  80339f:	01 d0                	add    %edx,%eax
  8033a1:	c1 e0 03             	shl    $0x3,%eax
  8033a4:	01 c8                	add    %ecx,%eax
  8033a6:	8b 00                	mov    (%eax),%eax
  8033a8:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8033ab:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033ae:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8033b3:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8033b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8033bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8033c2:	01 c8                	add    %ecx,%eax
  8033c4:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8033c6:	39 c2                	cmp    %eax,%edx
  8033c8:	75 09                	jne    8033d3 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8033ca:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8033d1:	eb 15                	jmp    8033e8 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8033d3:	ff 45 e8             	incl   -0x18(%ebp)
  8033d6:	a1 20 50 80 00       	mov    0x805020,%eax
  8033db:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8033e1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033e4:	39 c2                	cmp    %eax,%edx
  8033e6:	77 85                	ja     80336d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8033e8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8033ec:	75 14                	jne    803402 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8033ee:	83 ec 04             	sub    $0x4,%esp
  8033f1:	68 00 41 80 00       	push   $0x804100
  8033f6:	6a 3a                	push   $0x3a
  8033f8:	68 f4 40 80 00       	push   $0x8040f4
  8033fd:	e8 88 fe ff ff       	call   80328a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  803402:	ff 45 f0             	incl   -0x10(%ebp)
  803405:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803408:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80340b:	0f 8c 2f ff ff ff    	jl     803340 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  803411:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803418:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80341f:	eb 26                	jmp    803447 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  803421:	a1 20 50 80 00       	mov    0x805020,%eax
  803426:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80342c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80342f:	89 d0                	mov    %edx,%eax
  803431:	01 c0                	add    %eax,%eax
  803433:	01 d0                	add    %edx,%eax
  803435:	c1 e0 03             	shl    $0x3,%eax
  803438:	01 c8                	add    %ecx,%eax
  80343a:	8a 40 04             	mov    0x4(%eax),%al
  80343d:	3c 01                	cmp    $0x1,%al
  80343f:	75 03                	jne    803444 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  803441:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803444:	ff 45 e0             	incl   -0x20(%ebp)
  803447:	a1 20 50 80 00       	mov    0x805020,%eax
  80344c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803452:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803455:	39 c2                	cmp    %eax,%edx
  803457:	77 c8                	ja     803421 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803459:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80345c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80345f:	74 14                	je     803475 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803461:	83 ec 04             	sub    $0x4,%esp
  803464:	68 54 41 80 00       	push   $0x804154
  803469:	6a 44                	push   $0x44
  80346b:	68 f4 40 80 00       	push   $0x8040f4
  803470:	e8 15 fe ff ff       	call   80328a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803475:	90                   	nop
  803476:	c9                   	leave  
  803477:	c3                   	ret    

00803478 <__udivdi3>:
  803478:	55                   	push   %ebp
  803479:	57                   	push   %edi
  80347a:	56                   	push   %esi
  80347b:	53                   	push   %ebx
  80347c:	83 ec 1c             	sub    $0x1c,%esp
  80347f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803483:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803487:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80348b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80348f:	89 ca                	mov    %ecx,%edx
  803491:	89 f8                	mov    %edi,%eax
  803493:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803497:	85 f6                	test   %esi,%esi
  803499:	75 2d                	jne    8034c8 <__udivdi3+0x50>
  80349b:	39 cf                	cmp    %ecx,%edi
  80349d:	77 65                	ja     803504 <__udivdi3+0x8c>
  80349f:	89 fd                	mov    %edi,%ebp
  8034a1:	85 ff                	test   %edi,%edi
  8034a3:	75 0b                	jne    8034b0 <__udivdi3+0x38>
  8034a5:	b8 01 00 00 00       	mov    $0x1,%eax
  8034aa:	31 d2                	xor    %edx,%edx
  8034ac:	f7 f7                	div    %edi
  8034ae:	89 c5                	mov    %eax,%ebp
  8034b0:	31 d2                	xor    %edx,%edx
  8034b2:	89 c8                	mov    %ecx,%eax
  8034b4:	f7 f5                	div    %ebp
  8034b6:	89 c1                	mov    %eax,%ecx
  8034b8:	89 d8                	mov    %ebx,%eax
  8034ba:	f7 f5                	div    %ebp
  8034bc:	89 cf                	mov    %ecx,%edi
  8034be:	89 fa                	mov    %edi,%edx
  8034c0:	83 c4 1c             	add    $0x1c,%esp
  8034c3:	5b                   	pop    %ebx
  8034c4:	5e                   	pop    %esi
  8034c5:	5f                   	pop    %edi
  8034c6:	5d                   	pop    %ebp
  8034c7:	c3                   	ret    
  8034c8:	39 ce                	cmp    %ecx,%esi
  8034ca:	77 28                	ja     8034f4 <__udivdi3+0x7c>
  8034cc:	0f bd fe             	bsr    %esi,%edi
  8034cf:	83 f7 1f             	xor    $0x1f,%edi
  8034d2:	75 40                	jne    803514 <__udivdi3+0x9c>
  8034d4:	39 ce                	cmp    %ecx,%esi
  8034d6:	72 0a                	jb     8034e2 <__udivdi3+0x6a>
  8034d8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8034dc:	0f 87 9e 00 00 00    	ja     803580 <__udivdi3+0x108>
  8034e2:	b8 01 00 00 00       	mov    $0x1,%eax
  8034e7:	89 fa                	mov    %edi,%edx
  8034e9:	83 c4 1c             	add    $0x1c,%esp
  8034ec:	5b                   	pop    %ebx
  8034ed:	5e                   	pop    %esi
  8034ee:	5f                   	pop    %edi
  8034ef:	5d                   	pop    %ebp
  8034f0:	c3                   	ret    
  8034f1:	8d 76 00             	lea    0x0(%esi),%esi
  8034f4:	31 ff                	xor    %edi,%edi
  8034f6:	31 c0                	xor    %eax,%eax
  8034f8:	89 fa                	mov    %edi,%edx
  8034fa:	83 c4 1c             	add    $0x1c,%esp
  8034fd:	5b                   	pop    %ebx
  8034fe:	5e                   	pop    %esi
  8034ff:	5f                   	pop    %edi
  803500:	5d                   	pop    %ebp
  803501:	c3                   	ret    
  803502:	66 90                	xchg   %ax,%ax
  803504:	89 d8                	mov    %ebx,%eax
  803506:	f7 f7                	div    %edi
  803508:	31 ff                	xor    %edi,%edi
  80350a:	89 fa                	mov    %edi,%edx
  80350c:	83 c4 1c             	add    $0x1c,%esp
  80350f:	5b                   	pop    %ebx
  803510:	5e                   	pop    %esi
  803511:	5f                   	pop    %edi
  803512:	5d                   	pop    %ebp
  803513:	c3                   	ret    
  803514:	bd 20 00 00 00       	mov    $0x20,%ebp
  803519:	89 eb                	mov    %ebp,%ebx
  80351b:	29 fb                	sub    %edi,%ebx
  80351d:	89 f9                	mov    %edi,%ecx
  80351f:	d3 e6                	shl    %cl,%esi
  803521:	89 c5                	mov    %eax,%ebp
  803523:	88 d9                	mov    %bl,%cl
  803525:	d3 ed                	shr    %cl,%ebp
  803527:	89 e9                	mov    %ebp,%ecx
  803529:	09 f1                	or     %esi,%ecx
  80352b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80352f:	89 f9                	mov    %edi,%ecx
  803531:	d3 e0                	shl    %cl,%eax
  803533:	89 c5                	mov    %eax,%ebp
  803535:	89 d6                	mov    %edx,%esi
  803537:	88 d9                	mov    %bl,%cl
  803539:	d3 ee                	shr    %cl,%esi
  80353b:	89 f9                	mov    %edi,%ecx
  80353d:	d3 e2                	shl    %cl,%edx
  80353f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803543:	88 d9                	mov    %bl,%cl
  803545:	d3 e8                	shr    %cl,%eax
  803547:	09 c2                	or     %eax,%edx
  803549:	89 d0                	mov    %edx,%eax
  80354b:	89 f2                	mov    %esi,%edx
  80354d:	f7 74 24 0c          	divl   0xc(%esp)
  803551:	89 d6                	mov    %edx,%esi
  803553:	89 c3                	mov    %eax,%ebx
  803555:	f7 e5                	mul    %ebp
  803557:	39 d6                	cmp    %edx,%esi
  803559:	72 19                	jb     803574 <__udivdi3+0xfc>
  80355b:	74 0b                	je     803568 <__udivdi3+0xf0>
  80355d:	89 d8                	mov    %ebx,%eax
  80355f:	31 ff                	xor    %edi,%edi
  803561:	e9 58 ff ff ff       	jmp    8034be <__udivdi3+0x46>
  803566:	66 90                	xchg   %ax,%ax
  803568:	8b 54 24 08          	mov    0x8(%esp),%edx
  80356c:	89 f9                	mov    %edi,%ecx
  80356e:	d3 e2                	shl    %cl,%edx
  803570:	39 c2                	cmp    %eax,%edx
  803572:	73 e9                	jae    80355d <__udivdi3+0xe5>
  803574:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803577:	31 ff                	xor    %edi,%edi
  803579:	e9 40 ff ff ff       	jmp    8034be <__udivdi3+0x46>
  80357e:	66 90                	xchg   %ax,%ax
  803580:	31 c0                	xor    %eax,%eax
  803582:	e9 37 ff ff ff       	jmp    8034be <__udivdi3+0x46>
  803587:	90                   	nop

00803588 <__umoddi3>:
  803588:	55                   	push   %ebp
  803589:	57                   	push   %edi
  80358a:	56                   	push   %esi
  80358b:	53                   	push   %ebx
  80358c:	83 ec 1c             	sub    $0x1c,%esp
  80358f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803593:	8b 74 24 34          	mov    0x34(%esp),%esi
  803597:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80359b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80359f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8035a3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8035a7:	89 f3                	mov    %esi,%ebx
  8035a9:	89 fa                	mov    %edi,%edx
  8035ab:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8035af:	89 34 24             	mov    %esi,(%esp)
  8035b2:	85 c0                	test   %eax,%eax
  8035b4:	75 1a                	jne    8035d0 <__umoddi3+0x48>
  8035b6:	39 f7                	cmp    %esi,%edi
  8035b8:	0f 86 a2 00 00 00    	jbe    803660 <__umoddi3+0xd8>
  8035be:	89 c8                	mov    %ecx,%eax
  8035c0:	89 f2                	mov    %esi,%edx
  8035c2:	f7 f7                	div    %edi
  8035c4:	89 d0                	mov    %edx,%eax
  8035c6:	31 d2                	xor    %edx,%edx
  8035c8:	83 c4 1c             	add    $0x1c,%esp
  8035cb:	5b                   	pop    %ebx
  8035cc:	5e                   	pop    %esi
  8035cd:	5f                   	pop    %edi
  8035ce:	5d                   	pop    %ebp
  8035cf:	c3                   	ret    
  8035d0:	39 f0                	cmp    %esi,%eax
  8035d2:	0f 87 ac 00 00 00    	ja     803684 <__umoddi3+0xfc>
  8035d8:	0f bd e8             	bsr    %eax,%ebp
  8035db:	83 f5 1f             	xor    $0x1f,%ebp
  8035de:	0f 84 ac 00 00 00    	je     803690 <__umoddi3+0x108>
  8035e4:	bf 20 00 00 00       	mov    $0x20,%edi
  8035e9:	29 ef                	sub    %ebp,%edi
  8035eb:	89 fe                	mov    %edi,%esi
  8035ed:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8035f1:	89 e9                	mov    %ebp,%ecx
  8035f3:	d3 e0                	shl    %cl,%eax
  8035f5:	89 d7                	mov    %edx,%edi
  8035f7:	89 f1                	mov    %esi,%ecx
  8035f9:	d3 ef                	shr    %cl,%edi
  8035fb:	09 c7                	or     %eax,%edi
  8035fd:	89 e9                	mov    %ebp,%ecx
  8035ff:	d3 e2                	shl    %cl,%edx
  803601:	89 14 24             	mov    %edx,(%esp)
  803604:	89 d8                	mov    %ebx,%eax
  803606:	d3 e0                	shl    %cl,%eax
  803608:	89 c2                	mov    %eax,%edx
  80360a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80360e:	d3 e0                	shl    %cl,%eax
  803610:	89 44 24 04          	mov    %eax,0x4(%esp)
  803614:	8b 44 24 08          	mov    0x8(%esp),%eax
  803618:	89 f1                	mov    %esi,%ecx
  80361a:	d3 e8                	shr    %cl,%eax
  80361c:	09 d0                	or     %edx,%eax
  80361e:	d3 eb                	shr    %cl,%ebx
  803620:	89 da                	mov    %ebx,%edx
  803622:	f7 f7                	div    %edi
  803624:	89 d3                	mov    %edx,%ebx
  803626:	f7 24 24             	mull   (%esp)
  803629:	89 c6                	mov    %eax,%esi
  80362b:	89 d1                	mov    %edx,%ecx
  80362d:	39 d3                	cmp    %edx,%ebx
  80362f:	0f 82 87 00 00 00    	jb     8036bc <__umoddi3+0x134>
  803635:	0f 84 91 00 00 00    	je     8036cc <__umoddi3+0x144>
  80363b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80363f:	29 f2                	sub    %esi,%edx
  803641:	19 cb                	sbb    %ecx,%ebx
  803643:	89 d8                	mov    %ebx,%eax
  803645:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803649:	d3 e0                	shl    %cl,%eax
  80364b:	89 e9                	mov    %ebp,%ecx
  80364d:	d3 ea                	shr    %cl,%edx
  80364f:	09 d0                	or     %edx,%eax
  803651:	89 e9                	mov    %ebp,%ecx
  803653:	d3 eb                	shr    %cl,%ebx
  803655:	89 da                	mov    %ebx,%edx
  803657:	83 c4 1c             	add    $0x1c,%esp
  80365a:	5b                   	pop    %ebx
  80365b:	5e                   	pop    %esi
  80365c:	5f                   	pop    %edi
  80365d:	5d                   	pop    %ebp
  80365e:	c3                   	ret    
  80365f:	90                   	nop
  803660:	89 fd                	mov    %edi,%ebp
  803662:	85 ff                	test   %edi,%edi
  803664:	75 0b                	jne    803671 <__umoddi3+0xe9>
  803666:	b8 01 00 00 00       	mov    $0x1,%eax
  80366b:	31 d2                	xor    %edx,%edx
  80366d:	f7 f7                	div    %edi
  80366f:	89 c5                	mov    %eax,%ebp
  803671:	89 f0                	mov    %esi,%eax
  803673:	31 d2                	xor    %edx,%edx
  803675:	f7 f5                	div    %ebp
  803677:	89 c8                	mov    %ecx,%eax
  803679:	f7 f5                	div    %ebp
  80367b:	89 d0                	mov    %edx,%eax
  80367d:	e9 44 ff ff ff       	jmp    8035c6 <__umoddi3+0x3e>
  803682:	66 90                	xchg   %ax,%ax
  803684:	89 c8                	mov    %ecx,%eax
  803686:	89 f2                	mov    %esi,%edx
  803688:	83 c4 1c             	add    $0x1c,%esp
  80368b:	5b                   	pop    %ebx
  80368c:	5e                   	pop    %esi
  80368d:	5f                   	pop    %edi
  80368e:	5d                   	pop    %ebp
  80368f:	c3                   	ret    
  803690:	3b 04 24             	cmp    (%esp),%eax
  803693:	72 06                	jb     80369b <__umoddi3+0x113>
  803695:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803699:	77 0f                	ja     8036aa <__umoddi3+0x122>
  80369b:	89 f2                	mov    %esi,%edx
  80369d:	29 f9                	sub    %edi,%ecx
  80369f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8036a3:	89 14 24             	mov    %edx,(%esp)
  8036a6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036aa:	8b 44 24 04          	mov    0x4(%esp),%eax
  8036ae:	8b 14 24             	mov    (%esp),%edx
  8036b1:	83 c4 1c             	add    $0x1c,%esp
  8036b4:	5b                   	pop    %ebx
  8036b5:	5e                   	pop    %esi
  8036b6:	5f                   	pop    %edi
  8036b7:	5d                   	pop    %ebp
  8036b8:	c3                   	ret    
  8036b9:	8d 76 00             	lea    0x0(%esi),%esi
  8036bc:	2b 04 24             	sub    (%esp),%eax
  8036bf:	19 fa                	sbb    %edi,%edx
  8036c1:	89 d1                	mov    %edx,%ecx
  8036c3:	89 c6                	mov    %eax,%esi
  8036c5:	e9 71 ff ff ff       	jmp    80363b <__umoddi3+0xb3>
  8036ca:	66 90                	xchg   %ax,%ax
  8036cc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8036d0:	72 ea                	jb     8036bc <__umoddi3+0x134>
  8036d2:	89 d9                	mov    %ebx,%ecx
  8036d4:	e9 62 ff ff ff       	jmp    80363b <__umoddi3+0xb3>
