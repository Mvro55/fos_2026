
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
  80005e:	e8 97 1f 00 00       	call   801ffa <sys_lock_cons>
		cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 80 30 80 00       	push   $0x803080
  80006b:	e8 06 0d 00 00       	call   800d76 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 84 30 80 00       	push   $0x803084
  80007b:	e8 f6 0c 00 00       	call   800d76 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 a8 30 80 00       	push   $0x8030a8
  80008b:	e8 e6 0c 00 00       	call   800d76 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 84 30 80 00       	push   $0x803084
  80009b:	e8 d6 0c 00 00       	call   800d76 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 80 30 80 00       	push   $0x803080
  8000ab:	e8 c6 0c 00 00       	call   800d76 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

		readline("Enter the number of elements: ", Line);
  8000b3:	83 ec 08             	sub    $0x8,%esp
  8000b6:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000bc:	50                   	push   %eax
  8000bd:	68 cc 30 80 00       	push   $0x8030cc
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
  8000e6:	68 ec 30 80 00       	push   $0x8030ec
  8000eb:	e8 86 0c 00 00       	call   800d76 <cprintf>
  8000f0:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000f3:	83 ec 0c             	sub    $0xc,%esp
  8000f6:	68 0e 31 80 00       	push   $0x80310e
  8000fb:	e8 76 0c 00 00       	call   800d76 <cprintf>
  800100:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Identical\n") ;
  800103:	83 ec 0c             	sub    $0xc,%esp
  800106:	68 1c 31 80 00       	push   $0x80311c
  80010b:	e8 66 0c 00 00       	call   800d76 <cprintf>
  800110:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 2a 31 80 00       	push   $0x80312a
  80011b:	e8 56 0c 00 00       	call   800d76 <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	68 3a 31 80 00       	push   $0x80313a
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
  80017a:	68 44 31 80 00       	push   $0x803144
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
  8001a0:	e8 6f 1e 00 00       	call   802014 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  8001a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001a8:	c1 e0 02             	shl    $0x2,%eax
  8001ab:	83 ec 0c             	sub    $0xc,%esp
  8001ae:	50                   	push   %eax
  8001af:	e8 22 1d 00 00       	call   801ed6 <malloc>
  8001b4:	83 c4 10             	add    $0x10,%esp
  8001b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  8001ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001bd:	c1 e0 02             	shl    $0x2,%eax
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	50                   	push   %eax
  8001c4:	e8 0d 1d 00 00       	call   801ed6 <malloc>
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
  8001f2:	e8 df 1c 00 00       	call   801ed6 <malloc>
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
  800216:	e8 bb 1c 00 00       	call   801ed6 <malloc>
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
  8002d2:	e8 23 1d 00 00       	call   801ffa <sys_lock_cons>
		cprintf("Chose the desired operation:\n") ;
  8002d7:	83 ec 0c             	sub    $0xc,%esp
  8002da:	68 68 31 80 00       	push   $0x803168
  8002df:	e8 92 0a 00 00       	call   800d76 <cprintf>
  8002e4:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Addition       (+)\n") ;
  8002e7:	83 ec 0c             	sub    $0xc,%esp
  8002ea:	68 86 31 80 00       	push   $0x803186
  8002ef:	e8 82 0a 00 00       	call   800d76 <cprintf>
  8002f4:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Subtraction    (-)\n") ;
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 9d 31 80 00       	push   $0x80319d
  8002ff:	e8 72 0a 00 00       	call   800d76 <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Multiplication (x)\n");
  800307:	83 ec 0c             	sub    $0xc,%esp
  80030a:	68 b4 31 80 00       	push   $0x8031b4
  80030f:	e8 62 0a 00 00       	call   800d76 <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800317:	83 ec 0c             	sub    $0xc,%esp
  80031a:	68 3a 31 80 00       	push   $0x80313a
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
  80035e:	e8 b1 1c 00 00       	call   802014 <sys_unlock_cons>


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
  8003df:	e8 16 1c 00 00       	call   801ffa <sys_lock_cons>
		cprintf("Operation is COMPLETED.\n");
  8003e4:	83 ec 0c             	sub    $0xc,%esp
  8003e7:	68 cb 31 80 00       	push   $0x8031cb
  8003ec:	e8 85 09 00 00       	call   800d76 <cprintf>
  8003f1:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8003f4:	e8 1b 1c 00 00       	call   802014 <sys_unlock_cons>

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
  800417:	e8 e8 1a 00 00       	call   801f04 <free>
  80041c:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  80041f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800422:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800429:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80042c:	01 d0                	add    %edx,%eax
  80042e:	8b 00                	mov    (%eax),%eax
  800430:	83 ec 0c             	sub    $0xc,%esp
  800433:	50                   	push   %eax
  800434:	e8 cb 1a 00 00       	call   801f04 <free>
  800439:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80043c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80043f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800446:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800449:	01 d0                	add    %edx,%eax
  80044b:	8b 00                	mov    (%eax),%eax
  80044d:	83 ec 0c             	sub    $0xc,%esp
  800450:	50                   	push   %eax
  800451:	e8 ae 1a 00 00       	call   801f04 <free>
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
  80046a:	e8 95 1a 00 00       	call   801f04 <free>
  80046f:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800472:	83 ec 0c             	sub    $0xc,%esp
  800475:	ff 75 d8             	pushl  -0x28(%ebp)
  800478:	e8 87 1a 00 00       	call   801f04 <free>
  80047d:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800480:	83 ec 0c             	sub    $0xc,%esp
  800483:	ff 75 ec             	pushl  -0x14(%ebp)
  800486:	e8 79 1a 00 00       	call   801f04 <free>
  80048b:	83 c4 10             	add    $0x10,%esp


		sys_lock_cons();
  80048e:	e8 67 1b 00 00       	call   801ffa <sys_lock_cons>
		cprintf("Do you want to repeat (y/n): ") ;
  800493:	83 ec 0c             	sub    $0xc,%esp
  800496:	68 e4 31 80 00       	push   $0x8031e4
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
  8004c8:	e8 47 1b 00 00       	call   802014 <sys_unlock_cons>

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
  8004f0:	e8 e1 19 00 00       	call   801ed6 <malloc>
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
  80051e:	e8 b3 19 00 00       	call   801ed6 <malloc>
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
  80063e:	e8 93 18 00 00       	call   801ed6 <malloc>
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
  80066c:	e8 65 18 00 00       	call   801ed6 <malloc>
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
  80071a:	e8 b7 17 00 00       	call   801ed6 <malloc>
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
  800748:	e8 89 17 00 00       	call   801ed6 <malloc>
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
  800931:	68 02 32 80 00       	push   $0x803202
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
  80094c:	68 09 32 80 00       	push   $0x803209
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
  8009a2:	68 0d 32 80 00       	push   $0x80320d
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
  8009bd:	68 09 32 80 00       	push   $0x803209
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
  8009ec:	e8 51 17 00 00       	call   802142 <sys_cputc>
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
  8009fd:	e8 df 15 00 00       	call   801fe1 <sys_cgetc>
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
  800a26:	e8 47 18 00 00       	call   802272 <sys_getenvindex>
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
  800a45:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a4a:	a1 20 40 80 00       	mov    0x804020,%eax
  800a4f:	8a 40 10             	mov    0x10(%eax),%al
  800a52:	84 c0                	test   %al,%al
  800a54:	74 0d                	je     800a63 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a56:	a1 20 40 80 00       	mov    0x804020,%eax
  800a5b:	83 c0 10             	add    $0x10,%eax
  800a5e:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a63:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a67:	7e 0a                	jle    800a73 <libmain+0x59>
		binaryname = argv[0];
  800a69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6c:	8b 00                	mov    (%eax),%eax
  800a6e:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800a73:	83 ec 08             	sub    $0x8,%esp
  800a76:	ff 75 0c             	pushl  0xc(%ebp)
  800a79:	ff 75 08             	pushl  0x8(%ebp)
  800a7c:	e8 b7 f5 ff ff       	call   800038 <_main>
  800a81:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a84:	a1 00 40 80 00       	mov    0x804000,%eax
  800a89:	85 c0                	test   %eax,%eax
  800a8b:	0f 84 d3 01 00 00    	je     800c64 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a91:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a97:	bb 93 33 80 00       	mov    $0x803393,%ebx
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
  800acf:	e8 9e 19 00 00       	call   802472 <sys_utilities>
  800ad4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800ad7:	e8 1e 15 00 00       	call   801ffa <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800adc:	83 ec 0c             	sub    $0xc,%esp
  800adf:	68 30 32 80 00       	push   $0x803230
  800ae4:	e8 8d 02 00 00       	call   800d76 <cprintf>
  800ae9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800aef:	85 c0                	test   %eax,%eax
  800af1:	74 58                	je     800b4b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af3:	e8 98 19 00 00       	call   802490 <sys_get_optimal_num_faults>
  800af8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800afb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b01:	bb f7 33 80 00       	mov    $0x8033f7,%ebx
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
  800b2e:	e8 3f 19 00 00       	call   802472 <sys_utilities>
  800b33:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 dc             	pushl  -0x24(%ebp)
  800b3c:	68 58 32 80 00       	push   $0x803258
  800b41:	e8 30 02 00 00       	call   800d76 <cprintf>
  800b46:	83 c4 10             	add    $0x10,%esp
  800b49:	eb 59                	jmp    800ba4 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b4b:	a1 20 40 80 00       	mov    0x804020,%eax
  800b50:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800b56:	a1 20 40 80 00       	mov    0x804020,%eax
  800b5b:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b61:	83 ec 04             	sub    $0x4,%esp
  800b64:	52                   	push   %edx
  800b65:	50                   	push   %eax
  800b66:	68 7c 32 80 00       	push   $0x80327c
  800b6b:	e8 06 02 00 00       	call   800d76 <cprintf>
  800b70:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b73:	a1 20 40 80 00       	mov    0x804020,%eax
  800b78:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800b7e:	a1 20 40 80 00       	mov    0x804020,%eax
  800b83:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800b89:	a1 20 40 80 00       	mov    0x804020,%eax
  800b8e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800b94:	51                   	push   %ecx
  800b95:	52                   	push   %edx
  800b96:	50                   	push   %eax
  800b97:	68 a8 32 80 00       	push   $0x8032a8
  800b9c:	e8 d5 01 00 00       	call   800d76 <cprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba4:	a1 20 40 80 00       	mov    0x804020,%eax
  800ba9:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800baf:	83 ec 08             	sub    $0x8,%esp
  800bb2:	50                   	push   %eax
  800bb3:	68 05 33 80 00       	push   $0x803305
  800bb8:	e8 b9 01 00 00       	call   800d76 <cprintf>
  800bbd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc0:	83 ec 0c             	sub    $0xc,%esp
  800bc3:	68 1e 33 80 00       	push   $0x80331e
  800bc8:	e8 a9 01 00 00       	call   800d76 <cprintf>
  800bcd:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bd0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bd7:	eb 28                	jmp    800c01 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bd9:	a1 20 40 80 00       	mov    0x804020,%eax
  800bde:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800be1:	81 c2 74 04 00 00    	add    $0x474,%edx
  800be7:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800bea:	83 ec 04             	sub    $0x4,%esp
  800bed:	50                   	push   %eax
  800bee:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf1:	68 3a 33 80 00       	push   $0x80333a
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
  800c0a:	68 49 33 80 00       	push   $0x803349
  800c0f:	e8 62 01 00 00       	call   800d76 <cprintf>
  800c14:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c17:	a1 20 40 80 00       	mov    0x804020,%eax
  800c1c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800c22:	83 ec 08             	sub    $0x8,%esp
  800c25:	50                   	push   %eax
  800c26:	68 50 33 80 00       	push   $0x803350
  800c2b:	e8 46 01 00 00       	call   800d76 <cprintf>
  800c30:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c33:	a1 20 40 80 00       	mov    0x804020,%eax
  800c38:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800c3e:	83 ec 08             	sub    $0x8,%esp
  800c41:	50                   	push   %eax
  800c42:	68 70 33 80 00       	push   $0x803370
  800c47:	e8 2a 01 00 00       	call   800d76 <cprintf>
  800c4c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c4f:	83 ec 0c             	sub    $0xc,%esp
  800c52:	68 30 32 80 00       	push   $0x803230
  800c57:	e8 1a 01 00 00       	call   800d76 <cprintf>
  800c5c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c5f:	e8 b0 13 00 00       	call   802014 <sys_unlock_cons>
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
  800c7d:	e8 bc 15 00 00       	call   80223e <sys_destroy_env>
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
  800c8e:	e8 11 16 00 00       	call   8022a4 <sys_exit_env>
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
  800cc2:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800cc8:	a0 40 40 80 00       	mov    0x804040,%al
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
  800ce1:	e8 d0 12 00 00       	call   801fb6 <sys_cputs>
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
  800d3e:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800d44:	a0 40 40 80 00       	mov    0x804040,%al
  800d49:	0f b6 c0             	movzbl %al,%eax
  800d4c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d52:	52                   	push   %edx
  800d53:	50                   	push   %eax
  800d54:	51                   	push   %ecx
  800d55:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d5b:	83 c0 08             	add    $0x8,%eax
  800d5e:	50                   	push   %eax
  800d5f:	e8 52 12 00 00       	call   801fb6 <sys_cputs>
  800d64:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d67:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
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
  800d7c:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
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
  800da9:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800db0:	8b 45 08             	mov    0x8(%ebp),%eax
  800db3:	c1 e0 08             	shl    $0x8,%eax
  800db6:	a3 28 41 80 00       	mov    %eax,0x804128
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
  800dd9:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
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
  800dee:	e8 07 12 00 00       	call   801ffa <sys_lock_cons>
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
  800e0e:	e8 01 12 00 00       	call   802014 <sys_unlock_cons>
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
  800e58:	e8 bb 1f 00 00       	call   802e18 <__udivdi3>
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
  800ea8:	e8 7b 20 00 00       	call   802f28 <__umoddi3>
  800ead:	83 c4 10             	add    $0x10,%esp
  800eb0:	05 74 36 80 00       	add    $0x803674,%eax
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
  801003:	8b 04 85 98 36 80 00 	mov    0x803698(,%eax,4),%eax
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
  8010e4:	8b 34 9d e0 34 80 00 	mov    0x8034e0(,%ebx,4),%esi
  8010eb:	85 f6                	test   %esi,%esi
  8010ed:	75 19                	jne    801108 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010ef:	53                   	push   %ebx
  8010f0:	68 85 36 80 00       	push   $0x803685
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
  801109:	68 8e 36 80 00       	push   $0x80368e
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
  801136:	be 91 36 80 00       	mov    $0x803691,%esi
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
  80132e:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801335:	eb 2c                	jmp    801363 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801337:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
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
  801461:	68 08 38 80 00       	push   $0x803808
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
  8014a3:	68 0b 38 80 00       	push   $0x80380b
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
  801554:	e8 a1 0a 00 00       	call   801ffa <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801559:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80155d:	74 13                	je     801572 <atomic_readline+0x24>
			cprintf("%s", prompt);
  80155f:	83 ec 08             	sub    $0x8,%esp
  801562:	ff 75 08             	pushl  0x8(%ebp)
  801565:	68 08 38 80 00       	push   $0x803808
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
  8015a7:	68 0b 38 80 00       	push   $0x80380b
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
  80164f:	e8 c0 09 00 00       	call   802014 <sys_unlock_cons>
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
  801e69:	a1 08 40 80 00       	mov    0x804008,%eax
  801e6e:	85 c0                	test   %eax,%eax
  801e70:	74 2d                	je     801e9f <uheap_init+0x3c>
	{
		buddy_init();
  801e72:	e8 87 06 00 00       	call   8024fe <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e77:	e8 31 05 00 00       	call   8023ad <sys_get_uheap_strategy>
  801e7c:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801e81:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801e88:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e8b:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801e92:	00 00 80 
		__firstTimeFlag = 0;
  801e95:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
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
  801ea5:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  801ea8:	83 ec 04             	sub    $0x4,%esp
  801eab:	68 1c 38 80 00       	push   $0x80381c
  801eb0:	6a 25                	push   $0x25
  801eb2:	68 4d 38 80 00       	push   $0x80384d
  801eb7:	e8 6d 0d 00 00       	call   802c29 <_panic>

00801ebc <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801ebc:	55                   	push   %ebp
  801ebd:	89 e5                	mov    %esp,%ebp
  801ebf:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  801ec2:	83 ec 04             	sub    $0x4,%esp
  801ec5:	68 5c 38 80 00       	push   $0x80385c
  801eca:	6a 2f                	push   $0x2f
  801ecc:	68 4d 38 80 00       	push   $0x80384d
  801ed1:	e8 53 0d 00 00       	call   802c29 <_panic>

00801ed6 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801ed6:	55                   	push   %ebp
  801ed7:	89 e5                	mov    %esp,%ebp
  801ed9:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801edc:	e8 82 ff ff ff       	call   801e63 <uheap_init>
	if (size == 0) return NULL ;
  801ee1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ee5:	75 07                	jne    801eee <malloc+0x18>
  801ee7:	b8 00 00 00 00       	mov    $0x0,%eax
  801eec:	eb 14                	jmp    801f02 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  801eee:	83 ec 04             	sub    $0x4,%esp
  801ef1:	68 90 38 80 00       	push   $0x803890
  801ef6:	6a 43                	push   $0x43
  801ef8:	68 4d 38 80 00       	push   $0x80384d
  801efd:	e8 27 0d 00 00       	call   802c29 <_panic>
}
  801f02:	c9                   	leave  
  801f03:	c3                   	ret    

00801f04 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801f04:	55                   	push   %ebp
  801f05:	89 e5                	mov    %esp,%ebp
  801f07:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  801f0a:	83 ec 04             	sub    $0x4,%esp
  801f0d:	68 b8 38 80 00       	push   $0x8038b8
  801f12:	6a 4e                	push   $0x4e
  801f14:	68 4d 38 80 00       	push   $0x80384d
  801f19:	e8 0b 0d 00 00       	call   802c29 <_panic>

00801f1e <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801f1e:	55                   	push   %ebp
  801f1f:	89 e5                	mov    %esp,%ebp
  801f21:	83 ec 18             	sub    $0x18,%esp
  801f24:	8b 45 10             	mov    0x10(%ebp),%eax
  801f27:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f2a:	e8 34 ff ff ff       	call   801e63 <uheap_init>
	if (size == 0) return NULL ;
  801f2f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f33:	75 07                	jne    801f3c <smalloc+0x1e>
  801f35:	b8 00 00 00 00       	mov    $0x0,%eax
  801f3a:	eb 14                	jmp    801f50 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801f3c:	83 ec 04             	sub    $0x4,%esp
  801f3f:	68 dc 38 80 00       	push   $0x8038dc
  801f44:	6a 5f                	push   $0x5f
  801f46:	68 4d 38 80 00       	push   $0x80384d
  801f4b:	e8 d9 0c 00 00       	call   802c29 <_panic>
}
  801f50:	c9                   	leave  
  801f51:	c3                   	ret    

00801f52 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801f52:	55                   	push   %ebp
  801f53:	89 e5                	mov    %esp,%ebp
  801f55:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f58:	e8 06 ff ff ff       	call   801e63 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801f5d:	83 ec 04             	sub    $0x4,%esp
  801f60:	68 04 39 80 00       	push   $0x803904
  801f65:	6a 6f                	push   $0x6f
  801f67:	68 4d 38 80 00       	push   $0x80384d
  801f6c:	e8 b8 0c 00 00       	call   802c29 <_panic>

00801f71 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801f71:	55                   	push   %ebp
  801f72:	89 e5                	mov    %esp,%ebp
  801f74:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801f77:	83 ec 04             	sub    $0x4,%esp
  801f7a:	68 28 39 80 00       	push   $0x803928
  801f7f:	6a 7e                	push   $0x7e
  801f81:	68 4d 38 80 00       	push   $0x80384d
  801f86:	e8 9e 0c 00 00       	call   802c29 <_panic>

00801f8b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801f8b:	55                   	push   %ebp
  801f8c:	89 e5                	mov    %esp,%ebp
  801f8e:	57                   	push   %edi
  801f8f:	56                   	push   %esi
  801f90:	53                   	push   %ebx
  801f91:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801f94:	8b 45 08             	mov    0x8(%ebp),%eax
  801f97:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f9a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f9d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801fa0:	8b 7d 18             	mov    0x18(%ebp),%edi
  801fa3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801fa6:	cd 30                	int    $0x30
  801fa8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801fab:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fae:	83 c4 10             	add    $0x10,%esp
  801fb1:	5b                   	pop    %ebx
  801fb2:	5e                   	pop    %esi
  801fb3:	5f                   	pop    %edi
  801fb4:	5d                   	pop    %ebp
  801fb5:	c3                   	ret    

00801fb6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801fb6:	55                   	push   %ebp
  801fb7:	89 e5                	mov    %esp,%ebp
  801fb9:	83 ec 04             	sub    $0x4,%esp
  801fbc:	8b 45 10             	mov    0x10(%ebp),%eax
  801fbf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801fc2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fc5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fc9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcc:	6a 00                	push   $0x0
  801fce:	51                   	push   %ecx
  801fcf:	52                   	push   %edx
  801fd0:	ff 75 0c             	pushl  0xc(%ebp)
  801fd3:	50                   	push   %eax
  801fd4:	6a 00                	push   $0x0
  801fd6:	e8 b0 ff ff ff       	call   801f8b <syscall>
  801fdb:	83 c4 18             	add    $0x18,%esp
}
  801fde:	90                   	nop
  801fdf:	c9                   	leave  
  801fe0:	c3                   	ret    

00801fe1 <sys_cgetc>:

int
sys_cgetc(void)
{
  801fe1:	55                   	push   %ebp
  801fe2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801fe4:	6a 00                	push   $0x0
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 00                	push   $0x0
  801fea:	6a 00                	push   $0x0
  801fec:	6a 00                	push   $0x0
  801fee:	6a 02                	push   $0x2
  801ff0:	e8 96 ff ff ff       	call   801f8b <syscall>
  801ff5:	83 c4 18             	add    $0x18,%esp
}
  801ff8:	c9                   	leave  
  801ff9:	c3                   	ret    

00801ffa <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ffa:	55                   	push   %ebp
  801ffb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	6a 03                	push   $0x3
  802009:	e8 7d ff ff ff       	call   801f8b <syscall>
  80200e:	83 c4 18             	add    $0x18,%esp
}
  802011:	90                   	nop
  802012:	c9                   	leave  
  802013:	c3                   	ret    

00802014 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802014:	55                   	push   %ebp
  802015:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802017:	6a 00                	push   $0x0
  802019:	6a 00                	push   $0x0
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	6a 00                	push   $0x0
  802021:	6a 04                	push   $0x4
  802023:	e8 63 ff ff ff       	call   801f8b <syscall>
  802028:	83 c4 18             	add    $0x18,%esp
}
  80202b:	90                   	nop
  80202c:	c9                   	leave  
  80202d:	c3                   	ret    

0080202e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80202e:	55                   	push   %ebp
  80202f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802031:	8b 55 0c             	mov    0xc(%ebp),%edx
  802034:	8b 45 08             	mov    0x8(%ebp),%eax
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 00                	push   $0x0
  80203d:	52                   	push   %edx
  80203e:	50                   	push   %eax
  80203f:	6a 08                	push   $0x8
  802041:	e8 45 ff ff ff       	call   801f8b <syscall>
  802046:	83 c4 18             	add    $0x18,%esp
}
  802049:	c9                   	leave  
  80204a:	c3                   	ret    

0080204b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80204b:	55                   	push   %ebp
  80204c:	89 e5                	mov    %esp,%ebp
  80204e:	56                   	push   %esi
  80204f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802050:	8b 75 18             	mov    0x18(%ebp),%esi
  802053:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802056:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802059:	8b 55 0c             	mov    0xc(%ebp),%edx
  80205c:	8b 45 08             	mov    0x8(%ebp),%eax
  80205f:	56                   	push   %esi
  802060:	53                   	push   %ebx
  802061:	51                   	push   %ecx
  802062:	52                   	push   %edx
  802063:	50                   	push   %eax
  802064:	6a 09                	push   $0x9
  802066:	e8 20 ff ff ff       	call   801f8b <syscall>
  80206b:	83 c4 18             	add    $0x18,%esp
}
  80206e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802071:	5b                   	pop    %ebx
  802072:	5e                   	pop    %esi
  802073:	5d                   	pop    %ebp
  802074:	c3                   	ret    

00802075 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802075:	55                   	push   %ebp
  802076:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802078:	6a 00                	push   $0x0
  80207a:	6a 00                	push   $0x0
  80207c:	6a 00                	push   $0x0
  80207e:	6a 00                	push   $0x0
  802080:	ff 75 08             	pushl  0x8(%ebp)
  802083:	6a 0a                	push   $0xa
  802085:	e8 01 ff ff ff       	call   801f8b <syscall>
  80208a:	83 c4 18             	add    $0x18,%esp
}
  80208d:	c9                   	leave  
  80208e:	c3                   	ret    

0080208f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80208f:	55                   	push   %ebp
  802090:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802092:	6a 00                	push   $0x0
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	ff 75 0c             	pushl  0xc(%ebp)
  80209b:	ff 75 08             	pushl  0x8(%ebp)
  80209e:	6a 0b                	push   $0xb
  8020a0:	e8 e6 fe ff ff       	call   801f8b <syscall>
  8020a5:	83 c4 18             	add    $0x18,%esp
}
  8020a8:	c9                   	leave  
  8020a9:	c3                   	ret    

008020aa <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8020aa:	55                   	push   %ebp
  8020ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8020ad:	6a 00                	push   $0x0
  8020af:	6a 00                	push   $0x0
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 0c                	push   $0xc
  8020b9:	e8 cd fe ff ff       	call   801f8b <syscall>
  8020be:	83 c4 18             	add    $0x18,%esp
}
  8020c1:	c9                   	leave  
  8020c2:	c3                   	ret    

008020c3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8020c3:	55                   	push   %ebp
  8020c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8020c6:	6a 00                	push   $0x0
  8020c8:	6a 00                	push   $0x0
  8020ca:	6a 00                	push   $0x0
  8020cc:	6a 00                	push   $0x0
  8020ce:	6a 00                	push   $0x0
  8020d0:	6a 0d                	push   $0xd
  8020d2:	e8 b4 fe ff ff       	call   801f8b <syscall>
  8020d7:	83 c4 18             	add    $0x18,%esp
}
  8020da:	c9                   	leave  
  8020db:	c3                   	ret    

008020dc <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8020dc:	55                   	push   %ebp
  8020dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8020df:	6a 00                	push   $0x0
  8020e1:	6a 00                	push   $0x0
  8020e3:	6a 00                	push   $0x0
  8020e5:	6a 00                	push   $0x0
  8020e7:	6a 00                	push   $0x0
  8020e9:	6a 0e                	push   $0xe
  8020eb:	e8 9b fe ff ff       	call   801f8b <syscall>
  8020f0:	83 c4 18             	add    $0x18,%esp
}
  8020f3:	c9                   	leave  
  8020f4:	c3                   	ret    

008020f5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8020f5:	55                   	push   %ebp
  8020f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8020f8:	6a 00                	push   $0x0
  8020fa:	6a 00                	push   $0x0
  8020fc:	6a 00                	push   $0x0
  8020fe:	6a 00                	push   $0x0
  802100:	6a 00                	push   $0x0
  802102:	6a 0f                	push   $0xf
  802104:	e8 82 fe ff ff       	call   801f8b <syscall>
  802109:	83 c4 18             	add    $0x18,%esp
}
  80210c:	c9                   	leave  
  80210d:	c3                   	ret    

0080210e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80210e:	55                   	push   %ebp
  80210f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802111:	6a 00                	push   $0x0
  802113:	6a 00                	push   $0x0
  802115:	6a 00                	push   $0x0
  802117:	6a 00                	push   $0x0
  802119:	ff 75 08             	pushl  0x8(%ebp)
  80211c:	6a 10                	push   $0x10
  80211e:	e8 68 fe ff ff       	call   801f8b <syscall>
  802123:	83 c4 18             	add    $0x18,%esp
}
  802126:	c9                   	leave  
  802127:	c3                   	ret    

00802128 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802128:	55                   	push   %ebp
  802129:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80212b:	6a 00                	push   $0x0
  80212d:	6a 00                	push   $0x0
  80212f:	6a 00                	push   $0x0
  802131:	6a 00                	push   $0x0
  802133:	6a 00                	push   $0x0
  802135:	6a 11                	push   $0x11
  802137:	e8 4f fe ff ff       	call   801f8b <syscall>
  80213c:	83 c4 18             	add    $0x18,%esp
}
  80213f:	90                   	nop
  802140:	c9                   	leave  
  802141:	c3                   	ret    

00802142 <sys_cputc>:

void
sys_cputc(const char c)
{
  802142:	55                   	push   %ebp
  802143:	89 e5                	mov    %esp,%ebp
  802145:	83 ec 04             	sub    $0x4,%esp
  802148:	8b 45 08             	mov    0x8(%ebp),%eax
  80214b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80214e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802152:	6a 00                	push   $0x0
  802154:	6a 00                	push   $0x0
  802156:	6a 00                	push   $0x0
  802158:	6a 00                	push   $0x0
  80215a:	50                   	push   %eax
  80215b:	6a 01                	push   $0x1
  80215d:	e8 29 fe ff ff       	call   801f8b <syscall>
  802162:	83 c4 18             	add    $0x18,%esp
}
  802165:	90                   	nop
  802166:	c9                   	leave  
  802167:	c3                   	ret    

00802168 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802168:	55                   	push   %ebp
  802169:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80216b:	6a 00                	push   $0x0
  80216d:	6a 00                	push   $0x0
  80216f:	6a 00                	push   $0x0
  802171:	6a 00                	push   $0x0
  802173:	6a 00                	push   $0x0
  802175:	6a 14                	push   $0x14
  802177:	e8 0f fe ff ff       	call   801f8b <syscall>
  80217c:	83 c4 18             	add    $0x18,%esp
}
  80217f:	90                   	nop
  802180:	c9                   	leave  
  802181:	c3                   	ret    

00802182 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802182:	55                   	push   %ebp
  802183:	89 e5                	mov    %esp,%ebp
  802185:	83 ec 04             	sub    $0x4,%esp
  802188:	8b 45 10             	mov    0x10(%ebp),%eax
  80218b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80218e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802191:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802195:	8b 45 08             	mov    0x8(%ebp),%eax
  802198:	6a 00                	push   $0x0
  80219a:	51                   	push   %ecx
  80219b:	52                   	push   %edx
  80219c:	ff 75 0c             	pushl  0xc(%ebp)
  80219f:	50                   	push   %eax
  8021a0:	6a 15                	push   $0x15
  8021a2:	e8 e4 fd ff ff       	call   801f8b <syscall>
  8021a7:	83 c4 18             	add    $0x18,%esp
}
  8021aa:	c9                   	leave  
  8021ab:	c3                   	ret    

008021ac <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8021ac:	55                   	push   %ebp
  8021ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8021af:	8b 55 10             	mov    0x10(%ebp),%edx
  8021b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021b5:	6a 00                	push   $0x0
  8021b7:	6a 00                	push   $0x0
  8021b9:	52                   	push   %edx
  8021ba:	50                   	push   %eax
  8021bb:	ff 75 08             	pushl  0x8(%ebp)
  8021be:	6a 16                	push   $0x16
  8021c0:	e8 c6 fd ff ff       	call   801f8b <syscall>
  8021c5:	83 c4 18             	add    $0x18,%esp
}
  8021c8:	c9                   	leave  
  8021c9:	c3                   	ret    

008021ca <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8021ca:	55                   	push   %ebp
  8021cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8021cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d3:	6a 00                	push   $0x0
  8021d5:	6a 00                	push   $0x0
  8021d7:	6a 00                	push   $0x0
  8021d9:	52                   	push   %edx
  8021da:	50                   	push   %eax
  8021db:	6a 17                	push   $0x17
  8021dd:	e8 a9 fd ff ff       	call   801f8b <syscall>
  8021e2:	83 c4 18             	add    $0x18,%esp
}
  8021e5:	c9                   	leave  
  8021e6:	c3                   	ret    

008021e7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8021e7:	55                   	push   %ebp
  8021e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8021ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f0:	6a 00                	push   $0x0
  8021f2:	6a 00                	push   $0x0
  8021f4:	6a 00                	push   $0x0
  8021f6:	52                   	push   %edx
  8021f7:	50                   	push   %eax
  8021f8:	6a 18                	push   $0x18
  8021fa:	e8 8c fd ff ff       	call   801f8b <syscall>
  8021ff:	83 c4 18             	add    $0x18,%esp
}
  802202:	c9                   	leave  
  802203:	c3                   	ret    

00802204 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802204:	55                   	push   %ebp
  802205:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802207:	8b 45 08             	mov    0x8(%ebp),%eax
  80220a:	6a 00                	push   $0x0
  80220c:	ff 75 14             	pushl  0x14(%ebp)
  80220f:	ff 75 10             	pushl  0x10(%ebp)
  802212:	ff 75 0c             	pushl  0xc(%ebp)
  802215:	50                   	push   %eax
  802216:	6a 19                	push   $0x19
  802218:	e8 6e fd ff ff       	call   801f8b <syscall>
  80221d:	83 c4 18             	add    $0x18,%esp
}
  802220:	c9                   	leave  
  802221:	c3                   	ret    

00802222 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802222:	55                   	push   %ebp
  802223:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802225:	8b 45 08             	mov    0x8(%ebp),%eax
  802228:	6a 00                	push   $0x0
  80222a:	6a 00                	push   $0x0
  80222c:	6a 00                	push   $0x0
  80222e:	6a 00                	push   $0x0
  802230:	50                   	push   %eax
  802231:	6a 1a                	push   $0x1a
  802233:	e8 53 fd ff ff       	call   801f8b <syscall>
  802238:	83 c4 18             	add    $0x18,%esp
}
  80223b:	90                   	nop
  80223c:	c9                   	leave  
  80223d:	c3                   	ret    

0080223e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80223e:	55                   	push   %ebp
  80223f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802241:	8b 45 08             	mov    0x8(%ebp),%eax
  802244:	6a 00                	push   $0x0
  802246:	6a 00                	push   $0x0
  802248:	6a 00                	push   $0x0
  80224a:	6a 00                	push   $0x0
  80224c:	50                   	push   %eax
  80224d:	6a 1b                	push   $0x1b
  80224f:	e8 37 fd ff ff       	call   801f8b <syscall>
  802254:	83 c4 18             	add    $0x18,%esp
}
  802257:	c9                   	leave  
  802258:	c3                   	ret    

00802259 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802259:	55                   	push   %ebp
  80225a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80225c:	6a 00                	push   $0x0
  80225e:	6a 00                	push   $0x0
  802260:	6a 00                	push   $0x0
  802262:	6a 00                	push   $0x0
  802264:	6a 00                	push   $0x0
  802266:	6a 05                	push   $0x5
  802268:	e8 1e fd ff ff       	call   801f8b <syscall>
  80226d:	83 c4 18             	add    $0x18,%esp
}
  802270:	c9                   	leave  
  802271:	c3                   	ret    

00802272 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802272:	55                   	push   %ebp
  802273:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802275:	6a 00                	push   $0x0
  802277:	6a 00                	push   $0x0
  802279:	6a 00                	push   $0x0
  80227b:	6a 00                	push   $0x0
  80227d:	6a 00                	push   $0x0
  80227f:	6a 06                	push   $0x6
  802281:	e8 05 fd ff ff       	call   801f8b <syscall>
  802286:	83 c4 18             	add    $0x18,%esp
}
  802289:	c9                   	leave  
  80228a:	c3                   	ret    

0080228b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80228b:	55                   	push   %ebp
  80228c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80228e:	6a 00                	push   $0x0
  802290:	6a 00                	push   $0x0
  802292:	6a 00                	push   $0x0
  802294:	6a 00                	push   $0x0
  802296:	6a 00                	push   $0x0
  802298:	6a 07                	push   $0x7
  80229a:	e8 ec fc ff ff       	call   801f8b <syscall>
  80229f:	83 c4 18             	add    $0x18,%esp
}
  8022a2:	c9                   	leave  
  8022a3:	c3                   	ret    

008022a4 <sys_exit_env>:


void sys_exit_env(void)
{
  8022a4:	55                   	push   %ebp
  8022a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8022a7:	6a 00                	push   $0x0
  8022a9:	6a 00                	push   $0x0
  8022ab:	6a 00                	push   $0x0
  8022ad:	6a 00                	push   $0x0
  8022af:	6a 00                	push   $0x0
  8022b1:	6a 1c                	push   $0x1c
  8022b3:	e8 d3 fc ff ff       	call   801f8b <syscall>
  8022b8:	83 c4 18             	add    $0x18,%esp
}
  8022bb:	90                   	nop
  8022bc:	c9                   	leave  
  8022bd:	c3                   	ret    

008022be <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8022be:	55                   	push   %ebp
  8022bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8022c1:	6a 00                	push   $0x0
  8022c3:	6a 00                	push   $0x0
  8022c5:	ff 75 10             	pushl  0x10(%ebp)
  8022c8:	ff 75 0c             	pushl  0xc(%ebp)
  8022cb:	ff 75 08             	pushl  0x8(%ebp)
  8022ce:	6a 13                	push   $0x13
  8022d0:	e8 b6 fc ff ff       	call   801f8b <syscall>
  8022d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8022d8:	90                   	nop
}
  8022d9:	c9                   	leave  
  8022da:	c3                   	ret    

008022db <sys_rcr2>:
uint32 sys_rcr2()
{
  8022db:	55                   	push   %ebp
  8022dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8022de:	6a 00                	push   $0x0
  8022e0:	6a 00                	push   $0x0
  8022e2:	6a 00                	push   $0x0
  8022e4:	6a 00                	push   $0x0
  8022e6:	6a 00                	push   $0x0
  8022e8:	6a 1e                	push   $0x1e
  8022ea:	e8 9c fc ff ff       	call   801f8b <syscall>
  8022ef:	83 c4 18             	add    $0x18,%esp
}
  8022f2:	c9                   	leave  
  8022f3:	c3                   	ret    

008022f4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8022f4:	55                   	push   %ebp
  8022f5:	89 e5                	mov    %esp,%ebp
  8022f7:	83 ec 04             	sub    $0x4,%esp
  8022fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802300:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802304:	6a 00                	push   $0x0
  802306:	6a 00                	push   $0x0
  802308:	6a 00                	push   $0x0
  80230a:	6a 00                	push   $0x0
  80230c:	50                   	push   %eax
  80230d:	6a 1f                	push   $0x1f
  80230f:	e8 77 fc ff ff       	call   801f8b <syscall>
  802314:	83 c4 18             	add    $0x18,%esp
	return ;
  802317:	90                   	nop
}
  802318:	c9                   	leave  
  802319:	c3                   	ret    

0080231a <rsttst>:
void rsttst()
{
  80231a:	55                   	push   %ebp
  80231b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80231d:	6a 00                	push   $0x0
  80231f:	6a 00                	push   $0x0
  802321:	6a 00                	push   $0x0
  802323:	6a 00                	push   $0x0
  802325:	6a 00                	push   $0x0
  802327:	6a 21                	push   $0x21
  802329:	e8 5d fc ff ff       	call   801f8b <syscall>
  80232e:	83 c4 18             	add    $0x18,%esp
	return ;
  802331:	90                   	nop
}
  802332:	c9                   	leave  
  802333:	c3                   	ret    

00802334 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802334:	55                   	push   %ebp
  802335:	89 e5                	mov    %esp,%ebp
  802337:	83 ec 04             	sub    $0x4,%esp
  80233a:	8b 45 14             	mov    0x14(%ebp),%eax
  80233d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802340:	8b 55 18             	mov    0x18(%ebp),%edx
  802343:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802347:	52                   	push   %edx
  802348:	50                   	push   %eax
  802349:	ff 75 10             	pushl  0x10(%ebp)
  80234c:	ff 75 0c             	pushl  0xc(%ebp)
  80234f:	ff 75 08             	pushl  0x8(%ebp)
  802352:	6a 20                	push   $0x20
  802354:	e8 32 fc ff ff       	call   801f8b <syscall>
  802359:	83 c4 18             	add    $0x18,%esp
	return ;
  80235c:	90                   	nop
}
  80235d:	c9                   	leave  
  80235e:	c3                   	ret    

0080235f <chktst>:
void chktst(uint32 n)
{
  80235f:	55                   	push   %ebp
  802360:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802362:	6a 00                	push   $0x0
  802364:	6a 00                	push   $0x0
  802366:	6a 00                	push   $0x0
  802368:	6a 00                	push   $0x0
  80236a:	ff 75 08             	pushl  0x8(%ebp)
  80236d:	6a 22                	push   $0x22
  80236f:	e8 17 fc ff ff       	call   801f8b <syscall>
  802374:	83 c4 18             	add    $0x18,%esp
	return ;
  802377:	90                   	nop
}
  802378:	c9                   	leave  
  802379:	c3                   	ret    

0080237a <inctst>:

void inctst()
{
  80237a:	55                   	push   %ebp
  80237b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80237d:	6a 00                	push   $0x0
  80237f:	6a 00                	push   $0x0
  802381:	6a 00                	push   $0x0
  802383:	6a 00                	push   $0x0
  802385:	6a 00                	push   $0x0
  802387:	6a 23                	push   $0x23
  802389:	e8 fd fb ff ff       	call   801f8b <syscall>
  80238e:	83 c4 18             	add    $0x18,%esp
	return ;
  802391:	90                   	nop
}
  802392:	c9                   	leave  
  802393:	c3                   	ret    

00802394 <gettst>:
uint32 gettst()
{
  802394:	55                   	push   %ebp
  802395:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802397:	6a 00                	push   $0x0
  802399:	6a 00                	push   $0x0
  80239b:	6a 00                	push   $0x0
  80239d:	6a 00                	push   $0x0
  80239f:	6a 00                	push   $0x0
  8023a1:	6a 24                	push   $0x24
  8023a3:	e8 e3 fb ff ff       	call   801f8b <syscall>
  8023a8:	83 c4 18             	add    $0x18,%esp
}
  8023ab:	c9                   	leave  
  8023ac:	c3                   	ret    

008023ad <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8023ad:	55                   	push   %ebp
  8023ae:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8023b0:	6a 00                	push   $0x0
  8023b2:	6a 00                	push   $0x0
  8023b4:	6a 00                	push   $0x0
  8023b6:	6a 00                	push   $0x0
  8023b8:	6a 00                	push   $0x0
  8023ba:	6a 25                	push   $0x25
  8023bc:	e8 ca fb ff ff       	call   801f8b <syscall>
  8023c1:	83 c4 18             	add    $0x18,%esp
  8023c4:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8023c9:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8023ce:	c9                   	leave  
  8023cf:	c3                   	ret    

008023d0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8023d0:	55                   	push   %ebp
  8023d1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8023d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d6:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8023db:	6a 00                	push   $0x0
  8023dd:	6a 00                	push   $0x0
  8023df:	6a 00                	push   $0x0
  8023e1:	6a 00                	push   $0x0
  8023e3:	ff 75 08             	pushl  0x8(%ebp)
  8023e6:	6a 26                	push   $0x26
  8023e8:	e8 9e fb ff ff       	call   801f8b <syscall>
  8023ed:	83 c4 18             	add    $0x18,%esp
	return ;
  8023f0:	90                   	nop
}
  8023f1:	c9                   	leave  
  8023f2:	c3                   	ret    

008023f3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8023f3:	55                   	push   %ebp
  8023f4:	89 e5                	mov    %esp,%ebp
  8023f6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8023f7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023fa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802400:	8b 45 08             	mov    0x8(%ebp),%eax
  802403:	6a 00                	push   $0x0
  802405:	53                   	push   %ebx
  802406:	51                   	push   %ecx
  802407:	52                   	push   %edx
  802408:	50                   	push   %eax
  802409:	6a 27                	push   $0x27
  80240b:	e8 7b fb ff ff       	call   801f8b <syscall>
  802410:	83 c4 18             	add    $0x18,%esp
}
  802413:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802416:	c9                   	leave  
  802417:	c3                   	ret    

00802418 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802418:	55                   	push   %ebp
  802419:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80241b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80241e:	8b 45 08             	mov    0x8(%ebp),%eax
  802421:	6a 00                	push   $0x0
  802423:	6a 00                	push   $0x0
  802425:	6a 00                	push   $0x0
  802427:	52                   	push   %edx
  802428:	50                   	push   %eax
  802429:	6a 28                	push   $0x28
  80242b:	e8 5b fb ff ff       	call   801f8b <syscall>
  802430:	83 c4 18             	add    $0x18,%esp
}
  802433:	c9                   	leave  
  802434:	c3                   	ret    

00802435 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802435:	55                   	push   %ebp
  802436:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802438:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80243b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80243e:	8b 45 08             	mov    0x8(%ebp),%eax
  802441:	6a 00                	push   $0x0
  802443:	51                   	push   %ecx
  802444:	ff 75 10             	pushl  0x10(%ebp)
  802447:	52                   	push   %edx
  802448:	50                   	push   %eax
  802449:	6a 29                	push   $0x29
  80244b:	e8 3b fb ff ff       	call   801f8b <syscall>
  802450:	83 c4 18             	add    $0x18,%esp
}
  802453:	c9                   	leave  
  802454:	c3                   	ret    

00802455 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802455:	55                   	push   %ebp
  802456:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802458:	6a 00                	push   $0x0
  80245a:	6a 00                	push   $0x0
  80245c:	ff 75 10             	pushl  0x10(%ebp)
  80245f:	ff 75 0c             	pushl  0xc(%ebp)
  802462:	ff 75 08             	pushl  0x8(%ebp)
  802465:	6a 12                	push   $0x12
  802467:	e8 1f fb ff ff       	call   801f8b <syscall>
  80246c:	83 c4 18             	add    $0x18,%esp
	return ;
  80246f:	90                   	nop
}
  802470:	c9                   	leave  
  802471:	c3                   	ret    

00802472 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802472:	55                   	push   %ebp
  802473:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802475:	8b 55 0c             	mov    0xc(%ebp),%edx
  802478:	8b 45 08             	mov    0x8(%ebp),%eax
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 00                	push   $0x0
  802481:	52                   	push   %edx
  802482:	50                   	push   %eax
  802483:	6a 2a                	push   $0x2a
  802485:	e8 01 fb ff ff       	call   801f8b <syscall>
  80248a:	83 c4 18             	add    $0x18,%esp
	return;
  80248d:	90                   	nop
}
  80248e:	c9                   	leave  
  80248f:	c3                   	ret    

00802490 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802490:	55                   	push   %ebp
  802491:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802493:	6a 00                	push   $0x0
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 2b                	push   $0x2b
  80249f:	e8 e7 fa ff ff       	call   801f8b <syscall>
  8024a4:	83 c4 18             	add    $0x18,%esp
}
  8024a7:	c9                   	leave  
  8024a8:	c3                   	ret    

008024a9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8024a9:	55                   	push   %ebp
  8024aa:	89 e5                	mov    %esp,%ebp
  8024ac:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8024af:	83 ec 04             	sub    $0x4,%esp
  8024b2:	68 4c 39 80 00       	push   $0x80394c
  8024b7:	68 0a 01 00 00       	push   $0x10a
  8024bc:	68 5c 39 80 00       	push   $0x80395c
  8024c1:	e8 63 07 00 00       	call   802c29 <_panic>

008024c6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8024c6:	55                   	push   %ebp
  8024c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8024c9:	6a 00                	push   $0x0
  8024cb:	6a 00                	push   $0x0
  8024cd:	6a 00                	push   $0x0
  8024cf:	ff 75 0c             	pushl  0xc(%ebp)
  8024d2:	ff 75 08             	pushl  0x8(%ebp)
  8024d5:	6a 33                	push   $0x33
  8024d7:	e8 af fa ff ff       	call   801f8b <syscall>
  8024dc:	83 c4 18             	add    $0x18,%esp
	return;
  8024df:	90                   	nop
}
  8024e0:	c9                   	leave  
  8024e1:	c3                   	ret    

008024e2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8024e2:	55                   	push   %ebp
  8024e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8024e5:	6a 00                	push   $0x0
  8024e7:	6a 00                	push   $0x0
  8024e9:	6a 00                	push   $0x0
  8024eb:	ff 75 0c             	pushl  0xc(%ebp)
  8024ee:	ff 75 08             	pushl  0x8(%ebp)
  8024f1:	6a 34                	push   $0x34
  8024f3:	e8 93 fa ff ff       	call   801f8b <syscall>
  8024f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8024fb:	90                   	nop
}
  8024fc:	c9                   	leave  
  8024fd:	c3                   	ret    

008024fe <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8024fe:	55                   	push   %ebp
  8024ff:	89 e5                	mov    %esp,%ebp
  802501:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802504:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80250b:	eb 36                	jmp    802543 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80250d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802510:	c1 e0 04             	shl    $0x4,%eax
  802513:	05 60 40 80 00       	add    $0x804060,%eax
  802518:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80251e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802521:	c1 e0 04             	shl    $0x4,%eax
  802524:	05 64 40 80 00       	add    $0x804064,%eax
  802529:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80252f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802532:	c1 e0 04             	shl    $0x4,%eax
  802535:	05 6c 40 80 00       	add    $0x80406c,%eax
  80253a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802540:	ff 45 fc             	incl   -0x4(%ebp)
  802543:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802547:	7e c4                	jle    80250d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802549:	90                   	nop
  80254a:	c9                   	leave  
  80254b:	c3                   	ret    

0080254c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80254c:	55                   	push   %ebp
  80254d:	89 e5                	mov    %esp,%ebp
  80254f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802552:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802559:	eb 24                	jmp    80257f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80255b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80255e:	c1 e0 04             	shl    $0x4,%eax
  802561:	05 6c 40 80 00       	add    $0x80406c,%eax
  802566:	8b 00                	mov    (%eax),%eax
  802568:	83 ec 04             	sub    $0x4,%esp
  80256b:	50                   	push   %eax
  80256c:	ff 75 f4             	pushl  -0xc(%ebp)
  80256f:	68 6c 39 80 00       	push   $0x80396c
  802574:	e8 fd e7 ff ff       	call   800d76 <cprintf>
  802579:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80257c:	ff 45 f4             	incl   -0xc(%ebp)
  80257f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802583:	7e d6                	jle    80255b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802585:	90                   	nop
  802586:	c9                   	leave  
  802587:	c3                   	ret    

00802588 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802588:	55                   	push   %ebp
  802589:	89 e5                	mov    %esp,%ebp
  80258b:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80258e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802592:	75 07                	jne    80259b <get_block_size+0x13>
			return 0;
  802594:	b8 00 00 00 00       	mov    $0x0,%eax
  802599:	eb 1c                	jmp    8025b7 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80259b:	8b 45 08             	mov    0x8(%ebp),%eax
  80259e:	83 e8 0a             	sub    $0xa,%eax
  8025a1:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8025a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8025a7:	8a 00                	mov    (%eax),%al
  8025a9:	0f b6 c0             	movzbl %al,%eax
  8025ac:	ba 01 00 00 00       	mov    $0x1,%edx
  8025b1:	88 c1                	mov    %al,%cl
  8025b3:	d3 e2                	shl    %cl,%edx
  8025b5:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  8025b7:	c9                   	leave  
  8025b8:	c3                   	ret    

008025b9 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8025b9:	55                   	push   %ebp
  8025ba:	89 e5                	mov    %esp,%ebp
  8025bc:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8025bf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8025c3:	75 0a                	jne    8025cf <alloc_block+0x16>
			return NULL;
  8025c5:	b8 00 00 00 00       	mov    $0x0,%eax
  8025ca:	e9 b7 02 00 00       	jmp    802886 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8025cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d2:	83 c0 0a             	add    $0xa,%eax
  8025d5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8025d8:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8025df:	eb 03                	jmp    8025e4 <alloc_block+0x2b>
		{
			target_level++;
  8025e1:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  8025e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025e7:	ba 01 00 00 00       	mov    $0x1,%edx
  8025ec:	88 c1                	mov    %al,%cl
  8025ee:	d3 e2                	shl    %cl,%edx
  8025f0:	89 d0                	mov    %edx,%eax
  8025f2:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8025f5:	72 ea                	jb     8025e1 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  8025f7:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8025fb:	7e 0a                	jle    802607 <alloc_block+0x4e>
			return NULL;
  8025fd:	b8 00 00 00 00       	mov    $0x0,%eax
  802602:	e9 7f 02 00 00       	jmp    802886 <alloc_block+0x2cd>

		int current_level = target_level;
  802607:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80260a:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80260d:	eb 03                	jmp    802612 <alloc_block+0x59>
		{
			current_level++;
  80260f:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802612:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802616:	7f 11                	jg     802629 <alloc_block+0x70>
  802618:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80261b:	c1 e0 04             	shl    $0x4,%eax
  80261e:	05 60 40 80 00       	add    $0x804060,%eax
  802623:	8b 00                	mov    (%eax),%eax
  802625:	85 c0                	test   %eax,%eax
  802627:	74 e6                	je     80260f <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802629:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80262d:	0f 8e 94 00 00 00    	jle    8026c7 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802633:	e8 6a f8 ff ff       	call   801ea2 <create_buddy_space>
  802638:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  80263b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80263f:	75 0a                	jne    80264b <alloc_block+0x92>
				return NULL;
  802641:	b8 00 00 00 00       	mov    $0x0,%eax
  802646:	e9 3b 02 00 00       	jmp    802886 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  80264b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80264e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802651:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802654:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802657:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80265a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  80265e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802662:	75 14                	jne    802678 <alloc_block+0xbf>
  802664:	83 ec 04             	sub    $0x4,%esp
  802667:	68 7c 39 80 00       	push   $0x80397c
  80266c:	6a 5b                	push   $0x5b
  80266e:	68 9f 39 80 00       	push   $0x80399f
  802673:	e8 b1 05 00 00       	call   802c29 <_panic>
  802678:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80267e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802681:	89 50 02             	mov    %edx,0x2(%eax)
  802684:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802687:	8b 40 02             	mov    0x2(%eax),%eax
  80268a:	85 c0                	test   %eax,%eax
  80268c:	74 0d                	je     80269b <alloc_block+0xe2>
  80268e:	a1 10 41 80 00       	mov    0x804110,%eax
  802693:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802696:	89 50 06             	mov    %edx,0x6(%eax)
  802699:	eb 08                	jmp    8026a3 <alloc_block+0xea>
  80269b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80269e:	a3 14 41 80 00       	mov    %eax,0x804114
  8026a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026a6:	a3 10 41 80 00       	mov    %eax,0x804110
  8026ab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026ae:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026b5:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8026ba:	40                   	inc    %eax
  8026bb:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  8026c0:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8026c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ca:	c1 e0 04             	shl    $0x4,%eax
  8026cd:	05 60 40 80 00       	add    $0x804060,%eax
  8026d2:	8b 00                	mov    (%eax),%eax
  8026d4:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8026d7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026db:	75 14                	jne    8026f1 <alloc_block+0x138>
  8026dd:	83 ec 04             	sub    $0x4,%esp
  8026e0:	68 b7 39 80 00       	push   $0x8039b7
  8026e5:	6a 60                	push   $0x60
  8026e7:	68 9f 39 80 00       	push   $0x80399f
  8026ec:	e8 38 05 00 00       	call   802c29 <_panic>
  8026f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026f4:	8b 40 02             	mov    0x2(%eax),%eax
  8026f7:	85 c0                	test   %eax,%eax
  8026f9:	74 11                	je     80270c <alloc_block+0x153>
  8026fb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026fe:	8b 40 02             	mov    0x2(%eax),%eax
  802701:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802704:	8b 52 06             	mov    0x6(%edx),%edx
  802707:	89 50 06             	mov    %edx,0x6(%eax)
  80270a:	eb 14                	jmp    802720 <alloc_block+0x167>
  80270c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80270f:	8b 40 06             	mov    0x6(%eax),%eax
  802712:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802715:	c1 e2 04             	shl    $0x4,%edx
  802718:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80271e:	89 02                	mov    %eax,(%edx)
  802720:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802723:	8b 40 06             	mov    0x6(%eax),%eax
  802726:	85 c0                	test   %eax,%eax
  802728:	74 11                	je     80273b <alloc_block+0x182>
  80272a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80272d:	8b 40 06             	mov    0x6(%eax),%eax
  802730:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802733:	8b 52 02             	mov    0x2(%edx),%edx
  802736:	89 50 02             	mov    %edx,0x2(%eax)
  802739:	eb 14                	jmp    80274f <alloc_block+0x196>
  80273b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80273e:	8b 40 02             	mov    0x2(%eax),%eax
  802741:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802744:	c1 e2 04             	shl    $0x4,%edx
  802747:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80274d:	89 02                	mov    %eax,(%edx)
  80274f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802752:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802759:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80275c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802763:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802766:	c1 e0 04             	shl    $0x4,%eax
  802769:	05 6c 40 80 00       	add    $0x80406c,%eax
  80276e:	8b 00                	mov    (%eax),%eax
  802770:	8d 50 ff             	lea    -0x1(%eax),%edx
  802773:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802776:	c1 e0 04             	shl    $0x4,%eax
  802779:	05 6c 40 80 00       	add    $0x80406c,%eax
  80277e:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802780:	e9 de 00 00 00       	jmp    802863 <alloc_block+0x2aa>
		{
			current_level--;
  802785:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802788:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80278b:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  80278e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802791:	ba 01 00 00 00       	mov    $0x1,%edx
  802796:	88 c1                	mov    %al,%cl
  802798:	d3 e2                	shl    %cl,%edx
  80279a:	89 d0                	mov    %edx,%eax
  80279c:	89 c2                	mov    %eax,%edx
  80279e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027a1:	01 d0                	add    %edx,%eax
  8027a3:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8027a6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8027a9:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8027ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027af:	88 c2                	mov    %al,%dl
  8027b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8027b4:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  8027b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8027b9:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  8027bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c0:	88 c2                	mov    %al,%dl
  8027c2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027c5:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8027c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027ca:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8027ce:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8027d2:	75 14                	jne    8027e8 <alloc_block+0x22f>
  8027d4:	83 ec 04             	sub    $0x4,%esp
  8027d7:	68 7c 39 80 00       	push   $0x80397c
  8027dc:	6a 70                	push   $0x70
  8027de:	68 9f 39 80 00       	push   $0x80399f
  8027e3:	e8 41 04 00 00       	call   802c29 <_panic>
  8027e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027eb:	c1 e0 04             	shl    $0x4,%eax
  8027ee:	05 60 40 80 00       	add    $0x804060,%eax
  8027f3:	8b 10                	mov    (%eax),%edx
  8027f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027f8:	89 50 02             	mov    %edx,0x2(%eax)
  8027fb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8027fe:	8b 40 02             	mov    0x2(%eax),%eax
  802801:	85 c0                	test   %eax,%eax
  802803:	74 15                	je     80281a <alloc_block+0x261>
  802805:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802808:	c1 e0 04             	shl    $0x4,%eax
  80280b:	05 60 40 80 00       	add    $0x804060,%eax
  802810:	8b 00                	mov    (%eax),%eax
  802812:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802815:	89 50 06             	mov    %edx,0x6(%eax)
  802818:	eb 11                	jmp    80282b <alloc_block+0x272>
  80281a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80281d:	c1 e0 04             	shl    $0x4,%eax
  802820:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802826:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802829:	89 02                	mov    %eax,(%edx)
  80282b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80282e:	c1 e0 04             	shl    $0x4,%eax
  802831:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802837:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80283a:	89 02                	mov    %eax,(%edx)
  80283c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80283f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802846:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802849:	c1 e0 04             	shl    $0x4,%eax
  80284c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802851:	8b 00                	mov    (%eax),%eax
  802853:	8d 50 01             	lea    0x1(%eax),%edx
  802856:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802859:	c1 e0 04             	shl    $0x4,%eax
  80285c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802861:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802863:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802866:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802869:	0f 8f 16 ff ff ff    	jg     802785 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  80286f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802872:	88 c2                	mov    %al,%dl
  802874:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802877:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802879:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80287c:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802880:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802883:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802886:	c9                   	leave  
  802887:	c3                   	ret    

00802888 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802888:	55                   	push   %ebp
  802889:	89 e5                	mov    %esp,%ebp
  80288b:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80288e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802892:	0f 84 6e 03 00 00    	je     802c06 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802898:	8b 45 08             	mov    0x8(%ebp),%eax
  80289b:	83 e8 0a             	sub    $0xa,%eax
  80289e:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  8028a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a4:	8a 40 01             	mov    0x1(%eax),%al
  8028a7:	84 c0                	test   %al,%al
  8028a9:	0f 85 5a 03 00 00    	jne    802c09 <free_block+0x381>
			return;

		int current_level = block->level;
  8028af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b2:	8a 00                	mov    (%eax),%al
  8028b4:	0f b6 c0             	movzbl %al,%eax
  8028b7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  8028ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028bd:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8028c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8028c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028ca:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8028cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028d0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8028d5:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8028d8:	e9 34 01 00 00       	jmp    802a11 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8028dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028e0:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8028e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8028e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028e9:	ba 01 00 00 00       	mov    $0x1,%edx
  8028ee:	88 c1                	mov    %al,%cl
  8028f0:	d3 e2                	shl    %cl,%edx
  8028f2:	89 d0                	mov    %edx,%eax
  8028f4:	33 45 e0             	xor    -0x20(%ebp),%eax
  8028f7:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8028fa:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028fd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802900:	01 d0                	add    %edx,%eax
  802902:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802905:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802908:	05 00 10 00 00       	add    $0x1000,%eax
  80290d:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802910:	0f 86 07 01 00 00    	jbe    802a1d <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802916:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802919:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  80291c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80291f:	8a 40 01             	mov    0x1(%eax),%al
  802922:	84 c0                	test   %al,%al
  802924:	0f 84 f4 00 00 00    	je     802a1e <free_block+0x196>
  80292a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80292d:	8a 00                	mov    (%eax),%al
  80292f:	0f b6 c0             	movzbl %al,%eax
  802932:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802935:	0f 85 e3 00 00 00    	jne    802a1e <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  80293b:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80293f:	75 17                	jne    802958 <free_block+0xd0>
  802941:	83 ec 04             	sub    $0x4,%esp
  802944:	68 b7 39 80 00       	push   $0x8039b7
  802949:	68 9f 00 00 00       	push   $0x9f
  80294e:	68 9f 39 80 00       	push   $0x80399f
  802953:	e8 d1 02 00 00       	call   802c29 <_panic>
  802958:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80295b:	8b 40 02             	mov    0x2(%eax),%eax
  80295e:	85 c0                	test   %eax,%eax
  802960:	74 11                	je     802973 <free_block+0xeb>
  802962:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802965:	8b 40 02             	mov    0x2(%eax),%eax
  802968:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80296b:	8b 52 06             	mov    0x6(%edx),%edx
  80296e:	89 50 06             	mov    %edx,0x6(%eax)
  802971:	eb 14                	jmp    802987 <free_block+0xff>
  802973:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802976:	8b 40 06             	mov    0x6(%eax),%eax
  802979:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80297c:	c1 e2 04             	shl    $0x4,%edx
  80297f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802985:	89 02                	mov    %eax,(%edx)
  802987:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80298a:	8b 40 06             	mov    0x6(%eax),%eax
  80298d:	85 c0                	test   %eax,%eax
  80298f:	74 11                	je     8029a2 <free_block+0x11a>
  802991:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802994:	8b 40 06             	mov    0x6(%eax),%eax
  802997:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80299a:	8b 52 02             	mov    0x2(%edx),%edx
  80299d:	89 50 02             	mov    %edx,0x2(%eax)
  8029a0:	eb 14                	jmp    8029b6 <free_block+0x12e>
  8029a2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029a5:	8b 40 02             	mov    0x2(%eax),%eax
  8029a8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8029ab:	c1 e2 04             	shl    $0x4,%edx
  8029ae:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8029b4:	89 02                	mov    %eax,(%edx)
  8029b6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029b9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029c3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029cd:	c1 e0 04             	shl    $0x4,%eax
  8029d0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029d5:	8b 00                	mov    (%eax),%eax
  8029d7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029dd:	c1 e0 04             	shl    $0x4,%eax
  8029e0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029e5:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8029e7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8029ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ed:	39 c2                	cmp    %eax,%edx
  8029ef:	73 06                	jae    8029f7 <free_block+0x16f>
				{
					block = buddy;
  8029f1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8029f7:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8029fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fd:	88 c2                	mov    %al,%dl
  8029ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a02:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802a04:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a07:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802a0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a0e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802a11:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802a15:	0f 8e c2 fe ff ff    	jle    8028dd <free_block+0x55>
  802a1b:	eb 01                	jmp    802a1e <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802a1d:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802a1e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a22:	0f 85 44 01 00 00    	jne    802b6c <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802a28:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a2b:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802a2e:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a31:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a34:	80 f4 08             	xor    $0x8,%ah
  802a37:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802a3a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a3d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a40:	01 d0                	add    %edx,%eax
  802a42:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802a45:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a48:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802a4b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a4e:	8a 40 01             	mov    0x1(%eax),%al
  802a51:	84 c0                	test   %al,%al
  802a53:	0f 84 a9 00 00 00    	je     802b02 <free_block+0x27a>
  802a59:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a5c:	8a 00                	mov    (%eax),%al
  802a5e:	3c 0b                	cmp    $0xb,%al
  802a60:	0f 85 9c 00 00 00    	jne    802b02 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802a66:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802a6a:	75 17                	jne    802a83 <free_block+0x1fb>
  802a6c:	83 ec 04             	sub    $0x4,%esp
  802a6f:	68 b7 39 80 00       	push   $0x8039b7
  802a74:	68 bb 00 00 00       	push   $0xbb
  802a79:	68 9f 39 80 00       	push   $0x80399f
  802a7e:	e8 a6 01 00 00       	call   802c29 <_panic>
  802a83:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a86:	8b 40 02             	mov    0x2(%eax),%eax
  802a89:	85 c0                	test   %eax,%eax
  802a8b:	74 11                	je     802a9e <free_block+0x216>
  802a8d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802a90:	8b 40 02             	mov    0x2(%eax),%eax
  802a93:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802a96:	8b 52 06             	mov    0x6(%edx),%edx
  802a99:	89 50 06             	mov    %edx,0x6(%eax)
  802a9c:	eb 0b                	jmp    802aa9 <free_block+0x221>
  802a9e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802aa1:	8b 40 06             	mov    0x6(%eax),%eax
  802aa4:	a3 14 41 80 00       	mov    %eax,0x804114
  802aa9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802aac:	8b 40 06             	mov    0x6(%eax),%eax
  802aaf:	85 c0                	test   %eax,%eax
  802ab1:	74 11                	je     802ac4 <free_block+0x23c>
  802ab3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ab6:	8b 40 06             	mov    0x6(%eax),%eax
  802ab9:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802abc:	8b 52 02             	mov    0x2(%edx),%edx
  802abf:	89 50 02             	mov    %edx,0x2(%eax)
  802ac2:	eb 0b                	jmp    802acf <free_block+0x247>
  802ac4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ac7:	8b 40 02             	mov    0x2(%eax),%eax
  802aca:	a3 10 41 80 00       	mov    %eax,0x804110
  802acf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ad2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ad9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802adc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ae3:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802ae8:	48                   	dec    %eax
  802ae9:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802aee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802af1:	83 ec 0c             	sub    $0xc,%esp
  802af4:	50                   	push   %eax
  802af5:	e8 c2 f3 ff ff       	call   801ebc <delete_buddy_space>
  802afa:	83 c4 10             	add    $0x10,%esp
  802afd:	e9 08 01 00 00       	jmp    802c0a <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802b02:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802b06:	75 17                	jne    802b1f <free_block+0x297>
  802b08:	83 ec 04             	sub    $0x4,%esp
  802b0b:	68 d8 39 80 00       	push   $0x8039d8
  802b10:	68 c0 00 00 00       	push   $0xc0
  802b15:	68 9f 39 80 00       	push   $0x80399f
  802b1a:	e8 0a 01 00 00       	call   802c29 <_panic>
  802b1f:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802b25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b28:	89 50 06             	mov    %edx,0x6(%eax)
  802b2b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b2e:	8b 40 06             	mov    0x6(%eax),%eax
  802b31:	85 c0                	test   %eax,%eax
  802b33:	74 0d                	je     802b42 <free_block+0x2ba>
  802b35:	a1 14 41 80 00       	mov    0x804114,%eax
  802b3a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b3d:	89 50 02             	mov    %edx,0x2(%eax)
  802b40:	eb 08                	jmp    802b4a <free_block+0x2c2>
  802b42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b45:	a3 10 41 80 00       	mov    %eax,0x804110
  802b4a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b4d:	a3 14 41 80 00       	mov    %eax,0x804114
  802b52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b55:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b5c:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802b61:	40                   	inc    %eax
  802b62:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802b67:	e9 9e 00 00 00       	jmp    802c0a <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802b6c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802b70:	75 17                	jne    802b89 <free_block+0x301>
  802b72:	83 ec 04             	sub    $0x4,%esp
  802b75:	68 d8 39 80 00       	push   $0x8039d8
  802b7a:	68 c5 00 00 00       	push   $0xc5
  802b7f:	68 9f 39 80 00       	push   $0x80399f
  802b84:	e8 a0 00 00 00       	call   802c29 <_panic>
  802b89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b8c:	c1 e0 04             	shl    $0x4,%eax
  802b8f:	05 64 40 80 00       	add    $0x804064,%eax
  802b94:	8b 10                	mov    (%eax),%edx
  802b96:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b99:	89 50 06             	mov    %edx,0x6(%eax)
  802b9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b9f:	8b 40 06             	mov    0x6(%eax),%eax
  802ba2:	85 c0                	test   %eax,%eax
  802ba4:	74 15                	je     802bbb <free_block+0x333>
  802ba6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba9:	c1 e0 04             	shl    $0x4,%eax
  802bac:	05 64 40 80 00       	add    $0x804064,%eax
  802bb1:	8b 00                	mov    (%eax),%eax
  802bb3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bb6:	89 50 02             	mov    %edx,0x2(%eax)
  802bb9:	eb 11                	jmp    802bcc <free_block+0x344>
  802bbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bbe:	c1 e0 04             	shl    $0x4,%eax
  802bc1:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bca:	89 02                	mov    %eax,(%edx)
  802bcc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bcf:	c1 e0 04             	shl    $0x4,%eax
  802bd2:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bd8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bdb:	89 02                	mov    %eax,(%edx)
  802bdd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802be0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802be7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bea:	c1 e0 04             	shl    $0x4,%eax
  802bed:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bf2:	8b 00                	mov    (%eax),%eax
  802bf4:	8d 50 01             	lea    0x1(%eax),%edx
  802bf7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bfa:	c1 e0 04             	shl    $0x4,%eax
  802bfd:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c02:	89 10                	mov    %edx,(%eax)
  802c04:	eb 04                	jmp    802c0a <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802c06:	90                   	nop
  802c07:	eb 01                	jmp    802c0a <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802c09:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802c0a:	c9                   	leave  
  802c0b:	c3                   	ret    

00802c0c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802c0c:	55                   	push   %ebp
  802c0d:	89 e5                	mov    %esp,%ebp
  802c0f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802c12:	83 ec 04             	sub    $0x4,%esp
  802c15:	68 fc 39 80 00       	push   $0x8039fc
  802c1a:	68 d6 00 00 00       	push   $0xd6
  802c1f:	68 9f 39 80 00       	push   $0x80399f
  802c24:	e8 00 00 00 00       	call   802c29 <_panic>

00802c29 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802c29:	55                   	push   %ebp
  802c2a:	89 e5                	mov    %esp,%ebp
  802c2c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802c2f:	8d 45 10             	lea    0x10(%ebp),%eax
  802c32:	83 c0 04             	add    $0x4,%eax
  802c35:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802c38:	a1 2c 41 80 00       	mov    0x80412c,%eax
  802c3d:	85 c0                	test   %eax,%eax
  802c3f:	74 16                	je     802c57 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802c41:	a1 2c 41 80 00       	mov    0x80412c,%eax
  802c46:	83 ec 08             	sub    $0x8,%esp
  802c49:	50                   	push   %eax
  802c4a:	68 20 3a 80 00       	push   $0x803a20
  802c4f:	e8 22 e1 ff ff       	call   800d76 <cprintf>
  802c54:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802c57:	a1 04 40 80 00       	mov    0x804004,%eax
  802c5c:	83 ec 0c             	sub    $0xc,%esp
  802c5f:	ff 75 0c             	pushl  0xc(%ebp)
  802c62:	ff 75 08             	pushl  0x8(%ebp)
  802c65:	50                   	push   %eax
  802c66:	68 28 3a 80 00       	push   $0x803a28
  802c6b:	6a 74                	push   $0x74
  802c6d:	e8 31 e1 ff ff       	call   800da3 <cprintf_colored>
  802c72:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802c75:	8b 45 10             	mov    0x10(%ebp),%eax
  802c78:	83 ec 08             	sub    $0x8,%esp
  802c7b:	ff 75 f4             	pushl  -0xc(%ebp)
  802c7e:	50                   	push   %eax
  802c7f:	e8 83 e0 ff ff       	call   800d07 <vcprintf>
  802c84:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802c87:	83 ec 08             	sub    $0x8,%esp
  802c8a:	6a 00                	push   $0x0
  802c8c:	68 50 3a 80 00       	push   $0x803a50
  802c91:	e8 71 e0 ff ff       	call   800d07 <vcprintf>
  802c96:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802c99:	e8 ea df ff ff       	call   800c88 <exit>

	// should not return here
	while (1) ;
  802c9e:	eb fe                	jmp    802c9e <_panic+0x75>

00802ca0 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802ca0:	55                   	push   %ebp
  802ca1:	89 e5                	mov    %esp,%ebp
  802ca3:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802ca6:	a1 20 40 80 00       	mov    0x804020,%eax
  802cab:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802cb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cb4:	39 c2                	cmp    %eax,%edx
  802cb6:	74 14                	je     802ccc <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802cb8:	83 ec 04             	sub    $0x4,%esp
  802cbb:	68 54 3a 80 00       	push   $0x803a54
  802cc0:	6a 26                	push   $0x26
  802cc2:	68 a0 3a 80 00       	push   $0x803aa0
  802cc7:	e8 5d ff ff ff       	call   802c29 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802ccc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802cd3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802cda:	e9 c5 00 00 00       	jmp    802da4 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802cdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ce2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  802cec:	01 d0                	add    %edx,%eax
  802cee:	8b 00                	mov    (%eax),%eax
  802cf0:	85 c0                	test   %eax,%eax
  802cf2:	75 08                	jne    802cfc <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802cf4:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802cf7:	e9 a5 00 00 00       	jmp    802da1 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802cfc:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d03:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802d0a:	eb 69                	jmp    802d75 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802d0c:	a1 20 40 80 00       	mov    0x804020,%eax
  802d11:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802d17:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802d1a:	89 d0                	mov    %edx,%eax
  802d1c:	01 c0                	add    %eax,%eax
  802d1e:	01 d0                	add    %edx,%eax
  802d20:	c1 e0 03             	shl    $0x3,%eax
  802d23:	01 c8                	add    %ecx,%eax
  802d25:	8a 40 04             	mov    0x4(%eax),%al
  802d28:	84 c0                	test   %al,%al
  802d2a:	75 46                	jne    802d72 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802d2c:	a1 20 40 80 00       	mov    0x804020,%eax
  802d31:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802d37:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802d3a:	89 d0                	mov    %edx,%eax
  802d3c:	01 c0                	add    %eax,%eax
  802d3e:	01 d0                	add    %edx,%eax
  802d40:	c1 e0 03             	shl    $0x3,%eax
  802d43:	01 c8                	add    %ecx,%eax
  802d45:	8b 00                	mov    (%eax),%eax
  802d47:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802d4a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d4d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802d52:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802d54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d57:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802d5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d61:	01 c8                	add    %ecx,%eax
  802d63:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802d65:	39 c2                	cmp    %eax,%edx
  802d67:	75 09                	jne    802d72 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802d69:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802d70:	eb 15                	jmp    802d87 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d72:	ff 45 e8             	incl   -0x18(%ebp)
  802d75:	a1 20 40 80 00       	mov    0x804020,%eax
  802d7a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802d80:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d83:	39 c2                	cmp    %eax,%edx
  802d85:	77 85                	ja     802d0c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802d87:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802d8b:	75 14                	jne    802da1 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802d8d:	83 ec 04             	sub    $0x4,%esp
  802d90:	68 ac 3a 80 00       	push   $0x803aac
  802d95:	6a 3a                	push   $0x3a
  802d97:	68 a0 3a 80 00       	push   $0x803aa0
  802d9c:	e8 88 fe ff ff       	call   802c29 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802da1:	ff 45 f0             	incl   -0x10(%ebp)
  802da4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802da7:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802daa:	0f 8c 2f ff ff ff    	jl     802cdf <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802db0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802db7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802dbe:	eb 26                	jmp    802de6 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802dc0:	a1 20 40 80 00       	mov    0x804020,%eax
  802dc5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802dcb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802dce:	89 d0                	mov    %edx,%eax
  802dd0:	01 c0                	add    %eax,%eax
  802dd2:	01 d0                	add    %edx,%eax
  802dd4:	c1 e0 03             	shl    $0x3,%eax
  802dd7:	01 c8                	add    %ecx,%eax
  802dd9:	8a 40 04             	mov    0x4(%eax),%al
  802ddc:	3c 01                	cmp    $0x1,%al
  802dde:	75 03                	jne    802de3 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802de0:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802de3:	ff 45 e0             	incl   -0x20(%ebp)
  802de6:	a1 20 40 80 00       	mov    0x804020,%eax
  802deb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802df1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802df4:	39 c2                	cmp    %eax,%edx
  802df6:	77 c8                	ja     802dc0 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802df8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dfb:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802dfe:	74 14                	je     802e14 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802e00:	83 ec 04             	sub    $0x4,%esp
  802e03:	68 00 3b 80 00       	push   $0x803b00
  802e08:	6a 44                	push   $0x44
  802e0a:	68 a0 3a 80 00       	push   $0x803aa0
  802e0f:	e8 15 fe ff ff       	call   802c29 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802e14:	90                   	nop
  802e15:	c9                   	leave  
  802e16:	c3                   	ret    
  802e17:	90                   	nop

00802e18 <__udivdi3>:
  802e18:	55                   	push   %ebp
  802e19:	57                   	push   %edi
  802e1a:	56                   	push   %esi
  802e1b:	53                   	push   %ebx
  802e1c:	83 ec 1c             	sub    $0x1c,%esp
  802e1f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802e23:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802e27:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e2b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802e2f:	89 ca                	mov    %ecx,%edx
  802e31:	89 f8                	mov    %edi,%eax
  802e33:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802e37:	85 f6                	test   %esi,%esi
  802e39:	75 2d                	jne    802e68 <__udivdi3+0x50>
  802e3b:	39 cf                	cmp    %ecx,%edi
  802e3d:	77 65                	ja     802ea4 <__udivdi3+0x8c>
  802e3f:	89 fd                	mov    %edi,%ebp
  802e41:	85 ff                	test   %edi,%edi
  802e43:	75 0b                	jne    802e50 <__udivdi3+0x38>
  802e45:	b8 01 00 00 00       	mov    $0x1,%eax
  802e4a:	31 d2                	xor    %edx,%edx
  802e4c:	f7 f7                	div    %edi
  802e4e:	89 c5                	mov    %eax,%ebp
  802e50:	31 d2                	xor    %edx,%edx
  802e52:	89 c8                	mov    %ecx,%eax
  802e54:	f7 f5                	div    %ebp
  802e56:	89 c1                	mov    %eax,%ecx
  802e58:	89 d8                	mov    %ebx,%eax
  802e5a:	f7 f5                	div    %ebp
  802e5c:	89 cf                	mov    %ecx,%edi
  802e5e:	89 fa                	mov    %edi,%edx
  802e60:	83 c4 1c             	add    $0x1c,%esp
  802e63:	5b                   	pop    %ebx
  802e64:	5e                   	pop    %esi
  802e65:	5f                   	pop    %edi
  802e66:	5d                   	pop    %ebp
  802e67:	c3                   	ret    
  802e68:	39 ce                	cmp    %ecx,%esi
  802e6a:	77 28                	ja     802e94 <__udivdi3+0x7c>
  802e6c:	0f bd fe             	bsr    %esi,%edi
  802e6f:	83 f7 1f             	xor    $0x1f,%edi
  802e72:	75 40                	jne    802eb4 <__udivdi3+0x9c>
  802e74:	39 ce                	cmp    %ecx,%esi
  802e76:	72 0a                	jb     802e82 <__udivdi3+0x6a>
  802e78:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802e7c:	0f 87 9e 00 00 00    	ja     802f20 <__udivdi3+0x108>
  802e82:	b8 01 00 00 00       	mov    $0x1,%eax
  802e87:	89 fa                	mov    %edi,%edx
  802e89:	83 c4 1c             	add    $0x1c,%esp
  802e8c:	5b                   	pop    %ebx
  802e8d:	5e                   	pop    %esi
  802e8e:	5f                   	pop    %edi
  802e8f:	5d                   	pop    %ebp
  802e90:	c3                   	ret    
  802e91:	8d 76 00             	lea    0x0(%esi),%esi
  802e94:	31 ff                	xor    %edi,%edi
  802e96:	31 c0                	xor    %eax,%eax
  802e98:	89 fa                	mov    %edi,%edx
  802e9a:	83 c4 1c             	add    $0x1c,%esp
  802e9d:	5b                   	pop    %ebx
  802e9e:	5e                   	pop    %esi
  802e9f:	5f                   	pop    %edi
  802ea0:	5d                   	pop    %ebp
  802ea1:	c3                   	ret    
  802ea2:	66 90                	xchg   %ax,%ax
  802ea4:	89 d8                	mov    %ebx,%eax
  802ea6:	f7 f7                	div    %edi
  802ea8:	31 ff                	xor    %edi,%edi
  802eaa:	89 fa                	mov    %edi,%edx
  802eac:	83 c4 1c             	add    $0x1c,%esp
  802eaf:	5b                   	pop    %ebx
  802eb0:	5e                   	pop    %esi
  802eb1:	5f                   	pop    %edi
  802eb2:	5d                   	pop    %ebp
  802eb3:	c3                   	ret    
  802eb4:	bd 20 00 00 00       	mov    $0x20,%ebp
  802eb9:	89 eb                	mov    %ebp,%ebx
  802ebb:	29 fb                	sub    %edi,%ebx
  802ebd:	89 f9                	mov    %edi,%ecx
  802ebf:	d3 e6                	shl    %cl,%esi
  802ec1:	89 c5                	mov    %eax,%ebp
  802ec3:	88 d9                	mov    %bl,%cl
  802ec5:	d3 ed                	shr    %cl,%ebp
  802ec7:	89 e9                	mov    %ebp,%ecx
  802ec9:	09 f1                	or     %esi,%ecx
  802ecb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802ecf:	89 f9                	mov    %edi,%ecx
  802ed1:	d3 e0                	shl    %cl,%eax
  802ed3:	89 c5                	mov    %eax,%ebp
  802ed5:	89 d6                	mov    %edx,%esi
  802ed7:	88 d9                	mov    %bl,%cl
  802ed9:	d3 ee                	shr    %cl,%esi
  802edb:	89 f9                	mov    %edi,%ecx
  802edd:	d3 e2                	shl    %cl,%edx
  802edf:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ee3:	88 d9                	mov    %bl,%cl
  802ee5:	d3 e8                	shr    %cl,%eax
  802ee7:	09 c2                	or     %eax,%edx
  802ee9:	89 d0                	mov    %edx,%eax
  802eeb:	89 f2                	mov    %esi,%edx
  802eed:	f7 74 24 0c          	divl   0xc(%esp)
  802ef1:	89 d6                	mov    %edx,%esi
  802ef3:	89 c3                	mov    %eax,%ebx
  802ef5:	f7 e5                	mul    %ebp
  802ef7:	39 d6                	cmp    %edx,%esi
  802ef9:	72 19                	jb     802f14 <__udivdi3+0xfc>
  802efb:	74 0b                	je     802f08 <__udivdi3+0xf0>
  802efd:	89 d8                	mov    %ebx,%eax
  802eff:	31 ff                	xor    %edi,%edi
  802f01:	e9 58 ff ff ff       	jmp    802e5e <__udivdi3+0x46>
  802f06:	66 90                	xchg   %ax,%ax
  802f08:	8b 54 24 08          	mov    0x8(%esp),%edx
  802f0c:	89 f9                	mov    %edi,%ecx
  802f0e:	d3 e2                	shl    %cl,%edx
  802f10:	39 c2                	cmp    %eax,%edx
  802f12:	73 e9                	jae    802efd <__udivdi3+0xe5>
  802f14:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802f17:	31 ff                	xor    %edi,%edi
  802f19:	e9 40 ff ff ff       	jmp    802e5e <__udivdi3+0x46>
  802f1e:	66 90                	xchg   %ax,%ax
  802f20:	31 c0                	xor    %eax,%eax
  802f22:	e9 37 ff ff ff       	jmp    802e5e <__udivdi3+0x46>
  802f27:	90                   	nop

00802f28 <__umoddi3>:
  802f28:	55                   	push   %ebp
  802f29:	57                   	push   %edi
  802f2a:	56                   	push   %esi
  802f2b:	53                   	push   %ebx
  802f2c:	83 ec 1c             	sub    $0x1c,%esp
  802f2f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802f33:	8b 74 24 34          	mov    0x34(%esp),%esi
  802f37:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f3b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802f3f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802f43:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802f47:	89 f3                	mov    %esi,%ebx
  802f49:	89 fa                	mov    %edi,%edx
  802f4b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f4f:	89 34 24             	mov    %esi,(%esp)
  802f52:	85 c0                	test   %eax,%eax
  802f54:	75 1a                	jne    802f70 <__umoddi3+0x48>
  802f56:	39 f7                	cmp    %esi,%edi
  802f58:	0f 86 a2 00 00 00    	jbe    803000 <__umoddi3+0xd8>
  802f5e:	89 c8                	mov    %ecx,%eax
  802f60:	89 f2                	mov    %esi,%edx
  802f62:	f7 f7                	div    %edi
  802f64:	89 d0                	mov    %edx,%eax
  802f66:	31 d2                	xor    %edx,%edx
  802f68:	83 c4 1c             	add    $0x1c,%esp
  802f6b:	5b                   	pop    %ebx
  802f6c:	5e                   	pop    %esi
  802f6d:	5f                   	pop    %edi
  802f6e:	5d                   	pop    %ebp
  802f6f:	c3                   	ret    
  802f70:	39 f0                	cmp    %esi,%eax
  802f72:	0f 87 ac 00 00 00    	ja     803024 <__umoddi3+0xfc>
  802f78:	0f bd e8             	bsr    %eax,%ebp
  802f7b:	83 f5 1f             	xor    $0x1f,%ebp
  802f7e:	0f 84 ac 00 00 00    	je     803030 <__umoddi3+0x108>
  802f84:	bf 20 00 00 00       	mov    $0x20,%edi
  802f89:	29 ef                	sub    %ebp,%edi
  802f8b:	89 fe                	mov    %edi,%esi
  802f8d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802f91:	89 e9                	mov    %ebp,%ecx
  802f93:	d3 e0                	shl    %cl,%eax
  802f95:	89 d7                	mov    %edx,%edi
  802f97:	89 f1                	mov    %esi,%ecx
  802f99:	d3 ef                	shr    %cl,%edi
  802f9b:	09 c7                	or     %eax,%edi
  802f9d:	89 e9                	mov    %ebp,%ecx
  802f9f:	d3 e2                	shl    %cl,%edx
  802fa1:	89 14 24             	mov    %edx,(%esp)
  802fa4:	89 d8                	mov    %ebx,%eax
  802fa6:	d3 e0                	shl    %cl,%eax
  802fa8:	89 c2                	mov    %eax,%edx
  802faa:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fae:	d3 e0                	shl    %cl,%eax
  802fb0:	89 44 24 04          	mov    %eax,0x4(%esp)
  802fb4:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fb8:	89 f1                	mov    %esi,%ecx
  802fba:	d3 e8                	shr    %cl,%eax
  802fbc:	09 d0                	or     %edx,%eax
  802fbe:	d3 eb                	shr    %cl,%ebx
  802fc0:	89 da                	mov    %ebx,%edx
  802fc2:	f7 f7                	div    %edi
  802fc4:	89 d3                	mov    %edx,%ebx
  802fc6:	f7 24 24             	mull   (%esp)
  802fc9:	89 c6                	mov    %eax,%esi
  802fcb:	89 d1                	mov    %edx,%ecx
  802fcd:	39 d3                	cmp    %edx,%ebx
  802fcf:	0f 82 87 00 00 00    	jb     80305c <__umoddi3+0x134>
  802fd5:	0f 84 91 00 00 00    	je     80306c <__umoddi3+0x144>
  802fdb:	8b 54 24 04          	mov    0x4(%esp),%edx
  802fdf:	29 f2                	sub    %esi,%edx
  802fe1:	19 cb                	sbb    %ecx,%ebx
  802fe3:	89 d8                	mov    %ebx,%eax
  802fe5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802fe9:	d3 e0                	shl    %cl,%eax
  802feb:	89 e9                	mov    %ebp,%ecx
  802fed:	d3 ea                	shr    %cl,%edx
  802fef:	09 d0                	or     %edx,%eax
  802ff1:	89 e9                	mov    %ebp,%ecx
  802ff3:	d3 eb                	shr    %cl,%ebx
  802ff5:	89 da                	mov    %ebx,%edx
  802ff7:	83 c4 1c             	add    $0x1c,%esp
  802ffa:	5b                   	pop    %ebx
  802ffb:	5e                   	pop    %esi
  802ffc:	5f                   	pop    %edi
  802ffd:	5d                   	pop    %ebp
  802ffe:	c3                   	ret    
  802fff:	90                   	nop
  803000:	89 fd                	mov    %edi,%ebp
  803002:	85 ff                	test   %edi,%edi
  803004:	75 0b                	jne    803011 <__umoddi3+0xe9>
  803006:	b8 01 00 00 00       	mov    $0x1,%eax
  80300b:	31 d2                	xor    %edx,%edx
  80300d:	f7 f7                	div    %edi
  80300f:	89 c5                	mov    %eax,%ebp
  803011:	89 f0                	mov    %esi,%eax
  803013:	31 d2                	xor    %edx,%edx
  803015:	f7 f5                	div    %ebp
  803017:	89 c8                	mov    %ecx,%eax
  803019:	f7 f5                	div    %ebp
  80301b:	89 d0                	mov    %edx,%eax
  80301d:	e9 44 ff ff ff       	jmp    802f66 <__umoddi3+0x3e>
  803022:	66 90                	xchg   %ax,%ax
  803024:	89 c8                	mov    %ecx,%eax
  803026:	89 f2                	mov    %esi,%edx
  803028:	83 c4 1c             	add    $0x1c,%esp
  80302b:	5b                   	pop    %ebx
  80302c:	5e                   	pop    %esi
  80302d:	5f                   	pop    %edi
  80302e:	5d                   	pop    %ebp
  80302f:	c3                   	ret    
  803030:	3b 04 24             	cmp    (%esp),%eax
  803033:	72 06                	jb     80303b <__umoddi3+0x113>
  803035:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803039:	77 0f                	ja     80304a <__umoddi3+0x122>
  80303b:	89 f2                	mov    %esi,%edx
  80303d:	29 f9                	sub    %edi,%ecx
  80303f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803043:	89 14 24             	mov    %edx,(%esp)
  803046:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80304a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80304e:	8b 14 24             	mov    (%esp),%edx
  803051:	83 c4 1c             	add    $0x1c,%esp
  803054:	5b                   	pop    %ebx
  803055:	5e                   	pop    %esi
  803056:	5f                   	pop    %edi
  803057:	5d                   	pop    %ebp
  803058:	c3                   	ret    
  803059:	8d 76 00             	lea    0x0(%esi),%esi
  80305c:	2b 04 24             	sub    (%esp),%eax
  80305f:	19 fa                	sbb    %edi,%edx
  803061:	89 d1                	mov    %edx,%ecx
  803063:	89 c6                	mov    %eax,%esi
  803065:	e9 71 ff ff ff       	jmp    802fdb <__umoddi3+0xb3>
  80306a:	66 90                	xchg   %ax,%ax
  80306c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803070:	72 ea                	jb     80305c <__umoddi3+0x134>
  803072:	89 d9                	mov    %ebx,%ecx
  803074:	e9 62 ff ff ff       	jmp    802fdb <__umoddi3+0xb3>
